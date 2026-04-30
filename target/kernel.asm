
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	00011117          	auipc	sp,0x11
    8020000a:	eba13103          	ld	sp,-326(sp) # 80210ec0 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    80200034:	0000b617          	auipc	a2,0xb
    80200038:	e1c60613          	addi	a2,a2,-484 # 8020ae50 <digits>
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
    80200096:	00008097          	auipc	ra,0x8
    8020009a:	b48080e7          	jalr	-1208(ra) # 80207bde <consputc>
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
    802000cc:	00008097          	auipc	ra,0x8
    802000d0:	b12080e7          	jalr	-1262(ra) # 80207bde <consputc>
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
    80200100:	0000a517          	auipc	a0,0xa
    80200104:	f0050513          	addi	a0,a0,-256 # 8020a000 <etext>
    80200108:	00000097          	auipc	ra,0x0
    8020010c:	086080e7          	jalr	134(ra) # 8020018e <printf>
  while (fp < bottom) {
    80200110:	0324f463          	bgeu	s1,s2,80200138 <backtrace+0x54>
    80200114:	e44e                	sd	s3,8(sp)
    uint64 ra = *(fp - 1);
    printf("%p\n", ra - 4);
    80200116:	0000a997          	auipc	s3,0xa
    8020011a:	efa98993          	addi	s3,s3,-262 # 8020a010 <etext+0x10>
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
    80200150:	0000a517          	auipc	a0,0xa
    80200154:	ec850513          	addi	a0,a0,-312 # 8020a018 <etext+0x18>
    80200158:	00000097          	auipc	ra,0x0
    8020015c:	036080e7          	jalr	54(ra) # 8020018e <printf>
  printf(s);
    80200160:	8526                	mv	a0,s1
    80200162:	00000097          	auipc	ra,0x0
    80200166:	02c080e7          	jalr	44(ra) # 8020018e <printf>
  printf("\n");
    8020016a:	0000a517          	auipc	a0,0xa
    8020016e:	eb650513          	addi	a0,a0,-330 # 8020a020 <etext+0x20>
    80200172:	00000097          	auipc	ra,0x0
    80200176:	01c080e7          	jalr	28(ra) # 8020018e <printf>
  backtrace();
    8020017a:	00000097          	auipc	ra,0x0
    8020017e:	f6a080e7          	jalr	-150(ra) # 802000e4 <backtrace>
  panicked = 1; // freeze uart output from other CPUs
    80200182:	4785                	li	a5,1
    80200184:	00019717          	auipc	a4,0x19
    80200188:	e6f72e23          	sw	a5,-388(a4) # 80219000 <panicked>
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
    802001ae:	00019d17          	auipc	s10,0x19
    802001b2:	e72d2d03          	lw	s10,-398(s10) # 80219020 <pr+0x18>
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
    802001ec:	0000ba97          	auipc	s5,0xb
    802001f0:	c64a8a93          	addi	s5,s5,-924 # 8020ae50 <digits>
    switch(c){
    802001f4:	07300c13          	li	s8,115
    802001f8:	06400d93          	li	s11,100
    802001fc:	a0b1                	j	80200248 <printf+0xba>
    acquire(&pr.lock);
    802001fe:	00019517          	auipc	a0,0x19
    80200202:	e0a50513          	addi	a0,a0,-502 # 80219008 <pr>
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
    80200222:	0000a517          	auipc	a0,0xa
    80200226:	e0e50513          	addi	a0,a0,-498 # 8020a030 <etext+0x30>
    8020022a:	00000097          	auipc	ra,0x0
    8020022e:	f1a080e7          	jalr	-230(ra) # 80200144 <panic>
      consputc(c);
    80200232:	00008097          	auipc	ra,0x8
    80200236:	9ac080e7          	jalr	-1620(ra) # 80207bde <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    8020023a:	2985                	addiw	s3,s3,1
    8020023c:	013a07b3          	add	a5,s4,s3
    80200240:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdca000>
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
    802002c6:	00008097          	auipc	ra,0x8
    802002ca:	918080e7          	jalr	-1768(ra) # 80207bde <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	90c080e7          	jalr	-1780(ra) # 80207bde <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00008097          	auipc	ra,0x8
    802002ea:	8f8080e7          	jalr	-1800(ra) # 80207bde <consputc>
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
    8020030c:	00008097          	auipc	ra,0x8
    80200310:	8d2080e7          	jalr	-1838(ra) # 80207bde <consputc>
      for(; *s; s++)
    80200314:	0485                	addi	s1,s1,1
    80200316:	0004c503          	lbu	a0,0(s1)
    8020031a:	f96d                	bnez	a0,8020030c <printf+0x17e>
    8020031c:	bf39                	j	8020023a <printf+0xac>
        s = "(null)";
    8020031e:	0000a497          	auipc	s1,0xa
    80200322:	d0a48493          	addi	s1,s1,-758 # 8020a028 <etext+0x28>
      for(; *s; s++)
    80200326:	02800513          	li	a0,40
    8020032a:	b7cd                	j	8020030c <printf+0x17e>
      consputc('%');
    8020032c:	855a                	mv	a0,s6
    8020032e:	00008097          	auipc	ra,0x8
    80200332:	8b0080e7          	jalr	-1872(ra) # 80207bde <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00008097          	auipc	ra,0x8
    8020033e:	8a4080e7          	jalr	-1884(ra) # 80207bde <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00008097          	auipc	ra,0x8
    80200348:	89a080e7          	jalr	-1894(ra) # 80207bde <consputc>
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
    80200384:	00019517          	auipc	a0,0x19
    80200388:	c8450513          	addi	a0,a0,-892 # 80219008 <pr>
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
    8020039e:	0000a597          	auipc	a1,0xa
    802003a2:	ca258593          	addi	a1,a1,-862 # 8020a040 <etext+0x40>
    802003a6:	00019517          	auipc	a0,0x19
    802003aa:	c6250513          	addi	a0,a0,-926 # 80219008 <pr>
    802003ae:	00000097          	auipc	ra,0x0
    802003b2:	2fc080e7          	jalr	764(ra) # 802006aa <initlock>
  pr.locking = 1;   // changed, used to be 1
    802003b6:	4785                	li	a5,1
    802003b8:	00019717          	auipc	a4,0x19
    802003bc:	c6f72423          	sw	a5,-920(a4) # 80219020 <pr+0x18>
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
    802003d0:	0000a517          	auipc	a0,0xa
    802003d4:	c7850513          	addi	a0,a0,-904 # 8020a048 <etext+0x48>
    802003d8:	00000097          	auipc	ra,0x0
    802003dc:	db6080e7          	jalr	-586(ra) # 8020018e <printf>
    printf(" ( OO ).        _(OO  )_                        .(  OO)    _(  OO)  ( '.( OO )_ \n");
    802003e0:	0000a517          	auipc	a0,0xa
    802003e4:	cb850513          	addi	a0,a0,-840 # 8020a098 <etext+0x98>
    802003e8:	00000097          	auipc	ra,0x0
    802003ec:	da6080e7          	jalr	-602(ra) # 8020018e <printf>
    printf("(_/.  \\_)-. ,--(_/   ,. \\  ,--.                (_)---\\_)  (,------.  ,--.   ,--.) ,--. ,--.  \n");
    802003f0:	0000a517          	auipc	a0,0xa
    802003f4:	d0050513          	addi	a0,a0,-768 # 8020a0f0 <etext+0xf0>
    802003f8:	00000097          	auipc	ra,0x0
    802003fc:	d96080e7          	jalr	-618(ra) # 8020018e <printf>
    printf(" \\  `.'  /  \\   \\   /(__/ /  .'       .-')     '  .-.  '   |  .---'  |   `.'   |  |  | |  |   \n");
    80200400:	0000a517          	auipc	a0,0xa
    80200404:	d5050513          	addi	a0,a0,-688 # 8020a150 <etext+0x150>
    80200408:	00000097          	auipc	ra,0x0
    8020040c:	d86080e7          	jalr	-634(ra) # 8020018e <printf>
    printf("  \\     /\\   \\   \\ /   / .  / -.    _(  OO)   ,|  | |  |   |  |      |         |  |  | | .-')\n");
    80200410:	0000a517          	auipc	a0,0xa
    80200414:	da050513          	addi	a0,a0,-608 # 8020a1b0 <etext+0x1b0>
    80200418:	00000097          	auipc	ra,0x0
    8020041c:	d76080e7          	jalr	-650(ra) # 8020018e <printf>
    printf("   \\   \\ |    \\   '   /, | .-.  '  (,------. (_|  | |  |  (|  '--.   |  |'.'|  |  |  |_|( OO )\n");
    80200420:	0000a517          	auipc	a0,0xa
    80200424:	df050513          	addi	a0,a0,-528 # 8020a210 <etext+0x210>
    80200428:	00000097          	auipc	ra,0x0
    8020042c:	d66080e7          	jalr	-666(ra) # 8020018e <printf>
    printf("  .'    \\_)    \\     /__)' \\  |  |  '------'   |  | |  |   |  .--'   |  |   |  |  |  | | `-' /\n");
    80200430:	0000a517          	auipc	a0,0xa
    80200434:	e4050513          	addi	a0,a0,-448 # 8020a270 <etext+0x270>
    80200438:	00000097          	auipc	ra,0x0
    8020043c:	d56080e7          	jalr	-682(ra) # 8020018e <printf>
    printf(" /  .'.  \\      \\   /    \\  `'  /              '  '-'  '-. |  `---.  |  |   |  | ('  '-'(_.-'\n");
    80200440:	0000a517          	auipc	a0,0xa
    80200444:	e9050513          	addi	a0,a0,-368 # 8020a2d0 <etext+0x2d0>
    80200448:	00000097          	auipc	ra,0x0
    8020044c:	d46080e7          	jalr	-698(ra) # 8020018e <printf>
    printf("'--'   '--'      `-'      `----'                `-----'--' `------'  `--'   `--'   `-----'\n");
    80200450:	0000a517          	auipc	a0,0xa
    80200454:	ee050513          	addi	a0,a0,-288 # 8020a330 <etext+0x330>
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
    8020047c:	00011797          	auipc	a5,0x11
    80200480:	a1c7b783          	ld	a5,-1508(a5) # 80210e98 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020049e:	00019917          	auipc	s2,0x19
    802004a2:	b8a90913          	addi	s2,s2,-1142 # 80219028 <kmem>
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
    802004da:	0000a517          	auipc	a0,0xa
    802004de:	eb650513          	addi	a0,a0,-330 # 8020a390 <etext+0x390>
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
    80200540:	00019497          	auipc	s1,0x19
    80200544:	ae848493          	addi	s1,s1,-1304 # 80219028 <kmem>
    80200548:	0000a597          	auipc	a1,0xa
    8020054c:	e5058593          	addi	a1,a1,-432 # 8020a398 <etext+0x398>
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
    80200568:	00011517          	auipc	a0,0x11
    8020056c:	93053503          	ld	a0,-1744(a0) # 80210e98 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020058c:	00019497          	auipc	s1,0x19
    80200590:	a9c48493          	addi	s1,s1,-1380 # 80219028 <kmem>
    80200594:	8526                	mv	a0,s1
    80200596:	00000097          	auipc	ra,0x0
    8020059a:	158080e7          	jalr	344(ra) # 802006ee <acquire>
  r = kmem.freelist;
    8020059e:	6c84                	ld	s1,24(s1)
  if(r) {
    802005a0:	c89d                	beqz	s1,802005d6 <kalloc+0x54>
    kmem.freelist = r->next;
    802005a2:	609c                	ld	a5,0(s1)
    802005a4:	00019517          	auipc	a0,0x19
    802005a8:	a8450513          	addi	a0,a0,-1404 # 80219028 <kmem>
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
    802005d6:	00019517          	auipc	a0,0x19
    802005da:	a5250513          	addi	a0,a0,-1454 # 80219028 <kmem>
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
    802005ee:	00019517          	auipc	a0,0x19
    802005f2:	a5a53503          	ld	a0,-1446(a0) # 80219048 <kmem+0x20>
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
    8020061a:	5d6080e7          	jalr	1494(ra) # 80201bec <mycpu>
    8020061e:	5d3c                	lw	a5,120(a0)
    80200620:	cf89                	beqz	a5,8020063a <push_off+0x3c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80200622:	00001097          	auipc	ra,0x1
    80200626:	5ca080e7          	jalr	1482(ra) # 80201bec <mycpu>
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
    8020063e:	5b2080e7          	jalr	1458(ra) # 80201bec <mycpu>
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
    80200656:	59a080e7          	jalr	1434(ra) # 80201bec <mycpu>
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
    8020068a:	0000a517          	auipc	a0,0xa
    8020068e:	d1650513          	addi	a0,a0,-746 # 8020a3a0 <etext+0x3a0>
    80200692:	00000097          	auipc	ra,0x0
    80200696:	ab2080e7          	jalr	-1358(ra) # 80200144 <panic>
    panic("pop_off");
    8020069a:	0000a517          	auipc	a0,0xa
    8020069e:	d1e50513          	addi	a0,a0,-738 # 8020a3b8 <etext+0x3b8>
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
    802006d8:	518080e7          	jalr	1304(ra) # 80201bec <mycpu>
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
    80200722:	4ce080e7          	jalr	1230(ra) # 80201bec <mycpu>
    80200726:	e888                	sd	a0,16(s1)
}
    80200728:	60e2                	ld	ra,24(sp)
    8020072a:	6442                	ld	s0,16(sp)
    8020072c:	64a2                	ld	s1,8(sp)
    8020072e:	6105                	addi	sp,sp,32
    80200730:	8082                	ret
    panic("acquire");
    80200732:	0000a517          	auipc	a0,0xa
    80200736:	c8e50513          	addi	a0,a0,-882 # 8020a3c0 <etext+0x3c0>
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
    8020077a:	0000a517          	auipc	a0,0xa
    8020077e:	c4e50513          	addi	a0,a0,-946 # 8020a3c8 <etext+0x3c8>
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
    8020083a:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc9fff>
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
    80200a12:	00018717          	auipc	a4,0x18
    80200a16:	63e70713          	addi	a4,a4,1598 # 80219050 <started>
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
    80200a32:	02e080e7          	jalr	46(ra) # 80202a5c <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00007097          	auipc	ra,0x7
    80200a3a:	f58080e7          	jalr	-168(ra) # 8020798e <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	0000a517          	auipc	a0,0xa
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 8020a3e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	7c2080e7          	jalr	1986(ra) # 80202210 <scheduler>
    consoleinit();
    80200a56:	00007097          	auipc	ra,0x7
    80200a5a:	360080e7          	jalr	864(ra) # 80207db6 <consoleinit>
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
    80200a8a:	3c8080e7          	jalr	968(ra) # 80205e4e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	fce080e7          	jalr	-50(ra) # 80202a5c <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	0d0080e7          	jalr	208(ra) # 80201b66 <procinit>
    plicinit();
    80200a9e:	00007097          	auipc	ra,0x7
    80200aa2:	ed2080e7          	jalr	-302(ra) # 80207970 <plicinit>
    plicinithart();
    80200aa6:	00007097          	auipc	ra,0x7
    80200aaa:	ee8080e7          	jalr	-280(ra) # 8020798e <plicinithart>
    disk_init();
    80200aae:	00005097          	auipc	ra,0x5
    80200ab2:	43c080e7          	jalr	1084(ra) # 80205eea <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	276080e7          	jalr	630(ra) # 80203d2c <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	678080e7          	jalr	1656(ra) # 80204136 <fileinit>
    userinit();      // first user process
    80200ac6:	00001097          	auipc	ra,0x1
    80200aca:	464080e7          	jalr	1124(ra) # 80201f2a <userinit>
    printf("hart 0 init done\n");
    80200ace:	0000a517          	auipc	a0,0xa
    80200ad2:	90250513          	addi	a0,a0,-1790 # 8020a3d0 <etext+0x3d0>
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
    80200afa:	00018717          	auipc	a4,0x18
    80200afe:	54f72b23          	sw	a5,1366(a4) # 80219050 <started>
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
    80200b0a:	00018797          	auipc	a5,0x18
    80200b0e:	54e7b783          	ld	a5,1358(a5) # 80219058 <kernel_pagetable>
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
    80200b4e:	0000a517          	auipc	a0,0xa
    80200b52:	8b250513          	addi	a0,a0,-1870 # 8020a400 <etext+0x400>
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
    80200b88:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdc9ff7>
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
    80200c46:	00009517          	auipc	a0,0x9
    80200c4a:	7c250513          	addi	a0,a0,1986 # 8020a408 <etext+0x408>
    80200c4e:	fffff097          	auipc	ra,0xfffff
    80200c52:	4f6080e7          	jalr	1270(ra) # 80200144 <panic>
    panic("kvmpa");
    80200c56:	00009517          	auipc	a0,0x9
    80200c5a:	7b250513          	addi	a0,a0,1970 # 8020a408 <etext+0x408>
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
    80200c70:	00018517          	auipc	a0,0x18
    80200c74:	3e853503          	ld	a0,1000(a0) # 80219058 <kernel_pagetable>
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
    80200cea:	00009517          	auipc	a0,0x9
    80200cee:	72650513          	addi	a0,a0,1830 # 8020a410 <etext+0x410>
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
    80200d24:	00018517          	auipc	a0,0x18
    80200d28:	33453503          	ld	a0,820(a0) # 80219058 <kernel_pagetable>
    80200d2c:	00000097          	auipc	ra,0x0
    80200d30:	f5c080e7          	jalr	-164(ra) # 80200c88 <mappages>
    80200d34:	e509                	bnez	a0,80200d3e <kvmmap+0x28>
}
    80200d36:	60a2                	ld	ra,8(sp)
    80200d38:	6402                	ld	s0,0(sp)
    80200d3a:	0141                	addi	sp,sp,16
    80200d3c:	8082                	ret
    panic("kvmmap");
    80200d3e:	00009517          	auipc	a0,0x9
    80200d42:	6da50513          	addi	a0,a0,1754 # 8020a418 <etext+0x418>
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
    80200d60:	00018717          	auipc	a4,0x18
    80200d64:	2ea73c23          	sd	a0,760(a4) # 80219058 <kernel_pagetable>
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
    80200de4:	00010497          	auipc	s1,0x10
    80200de8:	0ac4b483          	ld	s1,172(s1) # 80210e90 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e20:	00010597          	auipc	a1,0x10
    80200e24:	0585b583          	ld	a1,88(a1) # 80210e78 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80200e50:	fc26                	sd	s1,56(sp)
    80200e52:	f44e                	sd	s3,40(sp)
    80200e54:	f052                	sd	s4,32(sp)
    80200e56:	ec56                	sd	s5,24(sp)
    80200e58:	e85a                	sd	s6,16(sp)
    80200e5a:	e45e                	sd	s7,8(sp)
    80200e5c:	89aa                	mv	s3,a0
    80200e5e:	84ae                	mv	s1,a1
    80200e60:	8b36                	mv	s6,a3
    panic("vmunmap: not aligned");

  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e62:	0632                	slli	a2,a2,0xc
    80200e64:	00b60a33          	add	s4,a2,a1
    if (pte == 0 || (*pte & PTE_V) == 0) continue;
    if((pte = walk(pagetable, a, 0)) == 0)
      panic("vmunmap: walk");
    if((*pte & PTE_V) == 0)
      panic("vmunmap: not mapped");
    if(PTE_FLAGS(*pte) == PTE_V)
    80200e68:	4b85                	li	s7,1
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200e6a:	6a85                	lui	s5,0x1
    80200e6c:	0b45f663          	bgeu	a1,s4,80200f18 <vmunmap+0xd6>
    80200e70:	f84a                	sd	s2,48(sp)
    80200e72:	a8a9                	j	80200ecc <vmunmap+0x8a>
    80200e74:	fc26                	sd	s1,56(sp)
    80200e76:	f84a                	sd	s2,48(sp)
    80200e78:	f44e                	sd	s3,40(sp)
    80200e7a:	f052                	sd	s4,32(sp)
    80200e7c:	ec56                	sd	s5,24(sp)
    80200e7e:	e85a                	sd	s6,16(sp)
    80200e80:	e45e                	sd	s7,8(sp)
    panic("vmunmap: not aligned");
    80200e82:	00009517          	auipc	a0,0x9
    80200e86:	59e50513          	addi	a0,a0,1438 # 8020a420 <etext+0x420>
    80200e8a:	fffff097          	auipc	ra,0xfffff
    80200e8e:	2ba080e7          	jalr	698(ra) # 80200144 <panic>
      panic("vmunmap: walk");
    80200e92:	00009517          	auipc	a0,0x9
    80200e96:	5a650513          	addi	a0,a0,1446 # 8020a438 <etext+0x438>
    80200e9a:	fffff097          	auipc	ra,0xfffff
    80200e9e:	2aa080e7          	jalr	682(ra) # 80200144 <panic>
      panic("vmunmap: not mapped");
    80200ea2:	00009517          	auipc	a0,0x9
    80200ea6:	5a650513          	addi	a0,a0,1446 # 8020a448 <etext+0x448>
    80200eaa:	fffff097          	auipc	ra,0xfffff
    80200eae:	29a080e7          	jalr	666(ra) # 80200144 <panic>
      panic("vmunmap: not a leaf");
    80200eb2:	00009517          	auipc	a0,0x9
    80200eb6:	5ae50513          	addi	a0,a0,1454 # 8020a460 <etext+0x460>
    80200eba:	fffff097          	auipc	ra,0xfffff
    80200ebe:	28a080e7          	jalr	650(ra) # 80200144 <panic>
    if(do_free){
      uint64 pa = PTE2PA(*pte);
      kfree((void*)pa);
    }
    *pte = 0;
    80200ec2:	00093023          	sd	zero,0(s2)
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80200ec6:	94d6                	add	s1,s1,s5
    80200ec8:	0544f763          	bgeu	s1,s4,80200f16 <vmunmap+0xd4>
    pte = walk(pagetable, a, 0);
    80200ecc:	4601                	li	a2,0
    80200ece:	85a6                	mv	a1,s1
    80200ed0:	854e                	mv	a0,s3
    80200ed2:	00000097          	auipc	ra,0x0
    80200ed6:	c56080e7          	jalr	-938(ra) # 80200b28 <walk>
    if (pte == 0 || (*pte & PTE_V) == 0) continue;
    80200eda:	d575                	beqz	a0,80200ec6 <vmunmap+0x84>
    80200edc:	611c                	ld	a5,0(a0)
    80200ede:	8b85                	andi	a5,a5,1
    80200ee0:	d3fd                	beqz	a5,80200ec6 <vmunmap+0x84>
    if((pte = walk(pagetable, a, 0)) == 0)
    80200ee2:	4601                	li	a2,0
    80200ee4:	85a6                	mv	a1,s1
    80200ee6:	854e                	mv	a0,s3
    80200ee8:	00000097          	auipc	ra,0x0
    80200eec:	c40080e7          	jalr	-960(ra) # 80200b28 <walk>
    80200ef0:	892a                	mv	s2,a0
    80200ef2:	d145                	beqz	a0,80200e92 <vmunmap+0x50>
    if((*pte & PTE_V) == 0)
    80200ef4:	6108                	ld	a0,0(a0)
    80200ef6:	00157793          	andi	a5,a0,1
    80200efa:	d7c5                	beqz	a5,80200ea2 <vmunmap+0x60>
    if(PTE_FLAGS(*pte) == PTE_V)
    80200efc:	3ff57793          	andi	a5,a0,1023
    80200f00:	fb7789e3          	beq	a5,s7,80200eb2 <vmunmap+0x70>
    if(do_free){
    80200f04:	fa0b0fe3          	beqz	s6,80200ec2 <vmunmap+0x80>
      uint64 pa = PTE2PA(*pte);
    80200f08:	8129                	srli	a0,a0,0xa
      kfree((void*)pa);
    80200f0a:	0532                	slli	a0,a0,0xc
    80200f0c:	fffff097          	auipc	ra,0xfffff
    80200f10:	55c080e7          	jalr	1372(ra) # 80200468 <kfree>
    80200f14:	b77d                	j	80200ec2 <vmunmap+0x80>
    80200f16:	7942                	ld	s2,48(sp)
    80200f18:	74e2                	ld	s1,56(sp)
    80200f1a:	79a2                	ld	s3,40(sp)
    80200f1c:	7a02                	ld	s4,32(sp)
    80200f1e:	6ae2                	ld	s5,24(sp)
    80200f20:	6b42                	ld	s6,16(sp)
    80200f22:	6ba2                	ld	s7,8(sp)
  }
}
    80200f24:	60a6                	ld	ra,72(sp)
    80200f26:	6406                	ld	s0,64(sp)
    80200f28:	6161                	addi	sp,sp,80
    80200f2a:	8082                	ret

0000000080200f2c <uvmcreate>:

// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    80200f2c:	1101                	addi	sp,sp,-32
    80200f2e:	ec06                	sd	ra,24(sp)
    80200f30:	e822                	sd	s0,16(sp)
    80200f32:	e426                	sd	s1,8(sp)
    80200f34:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t) kalloc();
    80200f36:	fffff097          	auipc	ra,0xfffff
    80200f3a:	64c080e7          	jalr	1612(ra) # 80200582 <kalloc>
    80200f3e:	84aa                	mv	s1,a0
  if(pagetable == NULL)
    80200f40:	c519                	beqz	a0,80200f4e <uvmcreate+0x22>
    return NULL;
  memset(pagetable, 0, PGSIZE);
    80200f42:	6605                	lui	a2,0x1
    80200f44:	4581                	li	a1,0
    80200f46:	00000097          	auipc	ra,0x0
    80200f4a:	844080e7          	jalr	-1980(ra) # 8020078a <memset>
  return pagetable;
}
    80200f4e:	8526                	mv	a0,s1
    80200f50:	60e2                	ld	ra,24(sp)
    80200f52:	6442                	ld	s0,16(sp)
    80200f54:	64a2                	ld	s1,8(sp)
    80200f56:	6105                	addi	sp,sp,32
    80200f58:	8082                	ret

0000000080200f5a <uvminit>:
// Load the user initcode into address 0 of pagetable,
// for the very first process.
// sz must be less than a page.
void
uvminit(pagetable_t pagetable, pagetable_t kpagetable, uchar *src, uint sz)
{
    80200f5a:	7139                	addi	sp,sp,-64
    80200f5c:	fc06                	sd	ra,56(sp)
    80200f5e:	f822                	sd	s0,48(sp)
    80200f60:	f426                	sd	s1,40(sp)
    80200f62:	f04a                	sd	s2,32(sp)
    80200f64:	ec4e                	sd	s3,24(sp)
    80200f66:	e852                	sd	s4,16(sp)
    80200f68:	e456                	sd	s5,8(sp)
    80200f6a:	0080                	addi	s0,sp,64
  char *mem;

  if(sz >= PGSIZE)
    80200f6c:	6785                	lui	a5,0x1
    80200f6e:	06f6f363          	bgeu	a3,a5,80200fd4 <uvminit+0x7a>
    80200f72:	8aaa                	mv	s5,a0
    80200f74:	8a2e                	mv	s4,a1
    80200f76:	89b2                	mv	s3,a2
    80200f78:	8936                	mv	s2,a3
    panic("inituvm: more than a page");
  mem = kalloc();
    80200f7a:	fffff097          	auipc	ra,0xfffff
    80200f7e:	608080e7          	jalr	1544(ra) # 80200582 <kalloc>
    80200f82:	84aa                	mv	s1,a0
  // printf("[uvminit]kalloc: %p\n", mem);
  memset(mem, 0, PGSIZE);
    80200f84:	6605                	lui	a2,0x1
    80200f86:	4581                	li	a1,0
    80200f88:	00000097          	auipc	ra,0x0
    80200f8c:	802080e7          	jalr	-2046(ra) # 8020078a <memset>
  mappages(pagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X|PTE_U);
    80200f90:	4779                	li	a4,30
    80200f92:	86a6                	mv	a3,s1
    80200f94:	6605                	lui	a2,0x1
    80200f96:	4581                	li	a1,0
    80200f98:	8556                	mv	a0,s5
    80200f9a:	00000097          	auipc	ra,0x0
    80200f9e:	cee080e7          	jalr	-786(ra) # 80200c88 <mappages>
  mappages(kpagetable, 0, PGSIZE, (uint64)mem, PTE_W|PTE_R|PTE_X);
    80200fa2:	4739                	li	a4,14
    80200fa4:	86a6                	mv	a3,s1
    80200fa6:	6605                	lui	a2,0x1
    80200fa8:	4581                	li	a1,0
    80200faa:	8552                	mv	a0,s4
    80200fac:	00000097          	auipc	ra,0x0
    80200fb0:	cdc080e7          	jalr	-804(ra) # 80200c88 <mappages>
  memmove(mem, src, sz);
    80200fb4:	864a                	mv	a2,s2
    80200fb6:	85ce                	mv	a1,s3
    80200fb8:	8526                	mv	a0,s1
    80200fba:	00000097          	auipc	ra,0x0
    80200fbe:	82c080e7          	jalr	-2004(ra) # 802007e6 <memmove>
  // for (int i = 0; i < sz; i ++) {
  //   printf("[uvminit]mem: %p, %x\n", mem + i, mem[i]);
  // }
}
    80200fc2:	70e2                	ld	ra,56(sp)
    80200fc4:	7442                	ld	s0,48(sp)
    80200fc6:	74a2                	ld	s1,40(sp)
    80200fc8:	7902                	ld	s2,32(sp)
    80200fca:	69e2                	ld	s3,24(sp)
    80200fcc:	6a42                	ld	s4,16(sp)
    80200fce:	6aa2                	ld	s5,8(sp)
    80200fd0:	6121                	addi	sp,sp,64
    80200fd2:	8082                	ret
    panic("inituvm: more than a page");
    80200fd4:	00009517          	auipc	a0,0x9
    80200fd8:	4a450513          	addi	a0,a0,1188 # 8020a478 <etext+0x478>
    80200fdc:	fffff097          	auipc	ra,0xfffff
    80200fe0:	168080e7          	jalr	360(ra) # 80200144 <panic>

0000000080200fe4 <uvmdealloc>:
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, pagetable_t kpagetable, uint64 oldsz, uint64 newsz)
{
    80200fe4:	7179                	addi	sp,sp,-48
    80200fe6:	f406                	sd	ra,40(sp)
    80200fe8:	f022                	sd	s0,32(sp)
    80200fea:	e84a                	sd	s2,16(sp)
    80200fec:	1800                	addi	s0,sp,48
  if(newsz >= oldsz)
    return oldsz;
    80200fee:	8932                	mv	s2,a2
  if(newsz >= oldsz)
    80200ff0:	02c6f463          	bgeu	a3,a2,80201018 <uvmdealloc+0x34>
    80200ff4:	e44e                	sd	s3,8(sp)
    80200ff6:	e052                	sd	s4,0(sp)
    80200ff8:	89aa                	mv	s3,a0
    80200ffa:	852e                	mv	a0,a1
    80200ffc:	8936                	mv	s2,a3

  if(PGROUNDUP(newsz) < PGROUNDUP(oldsz)){
    80200ffe:	6785                	lui	a5,0x1
    80201000:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80201002:	00f68a33          	add	s4,a3,a5
    80201006:	777d                	lui	a4,0xfffff
    80201008:	00ea7a33          	and	s4,s4,a4
    8020100c:	963e                	add	a2,a2,a5
    8020100e:	8e79                	and	a2,a2,a4
    80201010:	00ca6a63          	bltu	s4,a2,80201024 <uvmdealloc+0x40>
    80201014:	69a2                	ld	s3,8(sp)
    80201016:	6a02                	ld	s4,0(sp)
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
}
    80201018:	854a                	mv	a0,s2
    8020101a:	70a2                	ld	ra,40(sp)
    8020101c:	7402                	ld	s0,32(sp)
    8020101e:	6942                	ld	s2,16(sp)
    80201020:	6145                	addi	sp,sp,48
    80201022:	8082                	ret
    80201024:	ec26                	sd	s1,24(sp)
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    80201026:	414604b3          	sub	s1,a2,s4
    8020102a:	80b1                	srli	s1,s1,0xc
    vmunmap(kpagetable, PGROUNDUP(newsz), npages, 0);
    8020102c:	2481                	sext.w	s1,s1
    8020102e:	4681                	li	a3,0
    80201030:	8626                	mv	a2,s1
    80201032:	85d2                	mv	a1,s4
    80201034:	00000097          	auipc	ra,0x0
    80201038:	e0e080e7          	jalr	-498(ra) # 80200e42 <vmunmap>
    vmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    8020103c:	4685                	li	a3,1
    8020103e:	8626                	mv	a2,s1
    80201040:	85d2                	mv	a1,s4
    80201042:	854e                	mv	a0,s3
    80201044:	00000097          	auipc	ra,0x0
    80201048:	dfe080e7          	jalr	-514(ra) # 80200e42 <vmunmap>
    8020104c:	64e2                	ld	s1,24(sp)
    8020104e:	69a2                	ld	s3,8(sp)
    80201050:	6a02                	ld	s4,0(sp)
    80201052:	b7d9                	j	80201018 <uvmdealloc+0x34>

0000000080201054 <uvmalloc>:
  if(newsz < oldsz)
    80201054:	0ec6ed63          	bltu	a3,a2,8020114e <uvmalloc+0xfa>
{
    80201058:	7139                	addi	sp,sp,-64
    8020105a:	fc06                	sd	ra,56(sp)
    8020105c:	f822                	sd	s0,48(sp)
    8020105e:	ec4e                	sd	s3,24(sp)
    80201060:	e852                	sd	s4,16(sp)
    80201062:	e456                	sd	s5,8(sp)
    80201064:	e05a                	sd	s6,0(sp)
    80201066:	0080                	addi	s0,sp,64
    80201068:	8a2a                	mv	s4,a0
    8020106a:	8aae                	mv	s5,a1
    8020106c:	8b36                	mv	s6,a3
  oldsz = PGROUNDUP(oldsz);
    8020106e:	6785                	lui	a5,0x1
    80201070:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    80201072:	963e                	add	a2,a2,a5
    80201074:	77fd                	lui	a5,0xfffff
    80201076:	00f679b3          	and	s3,a2,a5
  for(a = oldsz; a < newsz; a += PGSIZE){
    8020107a:	0cd9fc63          	bgeu	s3,a3,80201152 <uvmalloc+0xfe>
    8020107e:	f426                	sd	s1,40(sp)
    80201080:	f04a                	sd	s2,32(sp)
    80201082:	894e                	mv	s2,s3
    mem = kalloc();
    80201084:	fffff097          	auipc	ra,0xfffff
    80201088:	4fe080e7          	jalr	1278(ra) # 80200582 <kalloc>
    8020108c:	84aa                	mv	s1,a0
    if(mem == NULL){
    8020108e:	c139                	beqz	a0,802010d4 <uvmalloc+0x80>
    memset(mem, 0, PGSIZE);
    80201090:	6605                	lui	a2,0x1
    80201092:	4581                	li	a1,0
    80201094:	fffff097          	auipc	ra,0xfffff
    80201098:	6f6080e7          	jalr	1782(ra) # 8020078a <memset>
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R|PTE_U) != 0) {
    8020109c:	4779                	li	a4,30
    8020109e:	86a6                	mv	a3,s1
    802010a0:	6605                	lui	a2,0x1
    802010a2:	85ca                	mv	a1,s2
    802010a4:	8552                	mv	a0,s4
    802010a6:	00000097          	auipc	ra,0x0
    802010aa:	be2080e7          	jalr	-1054(ra) # 80200c88 <mappages>
    802010ae:	e531                	bnez	a0,802010fa <uvmalloc+0xa6>
    if (mappages(kpagetable, a, PGSIZE, (uint64)mem, PTE_W|PTE_X|PTE_R) != 0){
    802010b0:	4739                	li	a4,14
    802010b2:	86a6                	mv	a3,s1
    802010b4:	6605                	lui	a2,0x1
    802010b6:	85ca                	mv	a1,s2
    802010b8:	8556                	mv	a0,s5
    802010ba:	00000097          	auipc	ra,0x0
    802010be:	bce080e7          	jalr	-1074(ra) # 80200c88 <mappages>
    802010c2:	ed29                	bnez	a0,8020111c <uvmalloc+0xc8>
  for(a = oldsz; a < newsz; a += PGSIZE){
    802010c4:	6785                	lui	a5,0x1
    802010c6:	993e                	add	s2,s2,a5
    802010c8:	fb696ee3          	bltu	s2,s6,80201084 <uvmalloc+0x30>
  return newsz;
    802010cc:	855a                	mv	a0,s6
    802010ce:	74a2                	ld	s1,40(sp)
    802010d0:	7902                	ld	s2,32(sp)
    802010d2:	a821                	j	802010ea <uvmalloc+0x96>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    802010d4:	86ce                	mv	a3,s3
    802010d6:	864a                	mv	a2,s2
    802010d8:	85d6                	mv	a1,s5
    802010da:	8552                	mv	a0,s4
    802010dc:	00000097          	auipc	ra,0x0
    802010e0:	f08080e7          	jalr	-248(ra) # 80200fe4 <uvmdealloc>
      return 0;
    802010e4:	4501                	li	a0,0
    802010e6:	74a2                	ld	s1,40(sp)
    802010e8:	7902                	ld	s2,32(sp)
}
    802010ea:	70e2                	ld	ra,56(sp)
    802010ec:	7442                	ld	s0,48(sp)
    802010ee:	69e2                	ld	s3,24(sp)
    802010f0:	6a42                	ld	s4,16(sp)
    802010f2:	6aa2                	ld	s5,8(sp)
    802010f4:	6b02                	ld	s6,0(sp)
    802010f6:	6121                	addi	sp,sp,64
    802010f8:	8082                	ret
      kfree(mem);
    802010fa:	8526                	mv	a0,s1
    802010fc:	fffff097          	auipc	ra,0xfffff
    80201100:	36c080e7          	jalr	876(ra) # 80200468 <kfree>
      uvmdealloc(pagetable, kpagetable, a, oldsz);
    80201104:	86ce                	mv	a3,s3
    80201106:	864a                	mv	a2,s2
    80201108:	85d6                	mv	a1,s5
    8020110a:	8552                	mv	a0,s4
    8020110c:	00000097          	auipc	ra,0x0
    80201110:	ed8080e7          	jalr	-296(ra) # 80200fe4 <uvmdealloc>
      return 0;
    80201114:	4501                	li	a0,0
    80201116:	74a2                	ld	s1,40(sp)
    80201118:	7902                	ld	s2,32(sp)
    8020111a:	bfc1                	j	802010ea <uvmalloc+0x96>
      int npages = (a - oldsz) / PGSIZE;
    8020111c:	41390633          	sub	a2,s2,s3
    80201120:	8231                	srli	a2,a2,0xc
    80201122:	0006049b          	sext.w	s1,a2
      vmunmap(pagetable, oldsz, npages + 1, 1);   // plus the page allocated above.
    80201126:	4685                	li	a3,1
    80201128:	2605                	addiw	a2,a2,1 # 1001 <_entry-0x801fefff>
    8020112a:	85ce                	mv	a1,s3
    8020112c:	8552                	mv	a0,s4
    8020112e:	00000097          	auipc	ra,0x0
    80201132:	d14080e7          	jalr	-748(ra) # 80200e42 <vmunmap>
      vmunmap(kpagetable, oldsz, npages, 0);
    80201136:	4681                	li	a3,0
    80201138:	8626                	mv	a2,s1
    8020113a:	85ce                	mv	a1,s3
    8020113c:	8556                	mv	a0,s5
    8020113e:	00000097          	auipc	ra,0x0
    80201142:	d04080e7          	jalr	-764(ra) # 80200e42 <vmunmap>
      return 0;
    80201146:	4501                	li	a0,0
    80201148:	74a2                	ld	s1,40(sp)
    8020114a:	7902                	ld	s2,32(sp)
    8020114c:	bf79                	j	802010ea <uvmalloc+0x96>
    return oldsz;
    8020114e:	8532                	mv	a0,a2
}
    80201150:	8082                	ret
  return newsz;
    80201152:	8536                	mv	a0,a3
    80201154:	bf59                	j	802010ea <uvmalloc+0x96>

0000000080201156 <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    80201156:	7179                	addi	sp,sp,-48
    80201158:	f406                	sd	ra,40(sp)
    8020115a:	f022                	sd	s0,32(sp)
    8020115c:	ec26                	sd	s1,24(sp)
    8020115e:	e84a                	sd	s2,16(sp)
    80201160:	e44e                	sd	s3,8(sp)
    80201162:	e052                	sd	s4,0(sp)
    80201164:	1800                	addi	s0,sp,48
    80201166:	8a2a                	mv	s4,a0
  // there are 2^9 = 512 PTEs in a page table.
  for(int i = 0; i < 512; i++){
    80201168:	84aa                	mv	s1,a0
    8020116a:	6905                	lui	s2,0x1
    8020116c:	992a                	add	s2,s2,a0
    pte_t pte = pagetable[i];
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    8020116e:	4985                	li	s3,1
    80201170:	a829                	j	8020118a <freewalk+0x34>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
    80201172:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    80201174:	00c79513          	slli	a0,a5,0xc
    80201178:	00000097          	auipc	ra,0x0
    8020117c:	fde080e7          	jalr	-34(ra) # 80201156 <freewalk>
      pagetable[i] = 0;
    80201180:	0004b023          	sd	zero,0(s1)
  for(int i = 0; i < 512; i++){
    80201184:	04a1                	addi	s1,s1,8
    80201186:	03248163          	beq	s1,s2,802011a8 <freewalk+0x52>
    pte_t pte = pagetable[i];
    8020118a:	609c                	ld	a5,0(s1)
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    8020118c:	00f7f713          	andi	a4,a5,15
    80201190:	ff3701e3          	beq	a4,s3,80201172 <freewalk+0x1c>
    } else if(pte & PTE_V){
    80201194:	8b85                	andi	a5,a5,1
    80201196:	d7fd                	beqz	a5,80201184 <freewalk+0x2e>
      panic("freewalk: leaf");
    80201198:	00009517          	auipc	a0,0x9
    8020119c:	30050513          	addi	a0,a0,768 # 8020a498 <etext+0x498>
    802011a0:	fffff097          	auipc	ra,0xfffff
    802011a4:	fa4080e7          	jalr	-92(ra) # 80200144 <panic>
    }
  }
  kfree((void*)pagetable);
    802011a8:	8552                	mv	a0,s4
    802011aa:	fffff097          	auipc	ra,0xfffff
    802011ae:	2be080e7          	jalr	702(ra) # 80200468 <kfree>
}
    802011b2:	70a2                	ld	ra,40(sp)
    802011b4:	7402                	ld	s0,32(sp)
    802011b6:	64e2                	ld	s1,24(sp)
    802011b8:	6942                	ld	s2,16(sp)
    802011ba:	69a2                	ld	s3,8(sp)
    802011bc:	6a02                	ld	s4,0(sp)
    802011be:	6145                	addi	sp,sp,48
    802011c0:	8082                	ret

00000000802011c2 <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    802011c2:	1101                	addi	sp,sp,-32
    802011c4:	ec06                	sd	ra,24(sp)
    802011c6:	e822                	sd	s0,16(sp)
    802011c8:	e426                	sd	s1,8(sp)
    802011ca:	1000                	addi	s0,sp,32
    802011cc:	84aa                	mv	s1,a0
  if(sz > 0)
    802011ce:	e999                	bnez	a1,802011e4 <uvmfree+0x22>
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
  freewalk(pagetable);
    802011d0:	8526                	mv	a0,s1
    802011d2:	00000097          	auipc	ra,0x0
    802011d6:	f84080e7          	jalr	-124(ra) # 80201156 <freewalk>
}
    802011da:	60e2                	ld	ra,24(sp)
    802011dc:	6442                	ld	s0,16(sp)
    802011de:	64a2                	ld	s1,8(sp)
    802011e0:	6105                	addi	sp,sp,32
    802011e2:	8082                	ret
    vmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
    802011e4:	6785                	lui	a5,0x1
    802011e6:	17fd                	addi	a5,a5,-1 # fff <_entry-0x801ff001>
    802011e8:	95be                	add	a1,a1,a5
    802011ea:	4685                	li	a3,1
    802011ec:	00c5d613          	srli	a2,a1,0xc
    802011f0:	4581                	li	a1,0
    802011f2:	00000097          	auipc	ra,0x0
    802011f6:	c50080e7          	jalr	-944(ra) # 80200e42 <vmunmap>
    802011fa:	bfd9                	j	802011d0 <uvmfree+0xe>

00000000802011fc <uvmcopy>:
  pte_t *pte;
  uint64 pa, i = 0, ki = 0;
  uint flags;
  char *mem;

  while (i < sz){
    802011fc:	10068863          	beqz	a3,8020130c <uvmcopy+0x110>
{
    80201200:	711d                	addi	sp,sp,-96
    80201202:	ec86                	sd	ra,88(sp)
    80201204:	e8a2                	sd	s0,80(sp)
    80201206:	e4a6                	sd	s1,72(sp)
    80201208:	e0ca                	sd	s2,64(sp)
    8020120a:	fc4e                	sd	s3,56(sp)
    8020120c:	f852                	sd	s4,48(sp)
    8020120e:	f456                	sd	s5,40(sp)
    80201210:	f05a                	sd	s6,32(sp)
    80201212:	ec5e                	sd	s7,24(sp)
    80201214:	e862                	sd	s8,16(sp)
    80201216:	e466                	sd	s9,8(sp)
    80201218:	1080                	addi	s0,sp,96
    8020121a:	8baa                	mv	s7,a0
    8020121c:	8a2e                	mv	s4,a1
    8020121e:	8b32                	mv	s6,a2
    80201220:	8ab6                	mv	s5,a3
  uint64 pa, i = 0, ki = 0;
    80201222:	4981                	li	s3,0
    80201224:	a011                	j	80201228 <uvmcopy+0x2c>
    80201226:	89a6                	mv	s3,s1
    if((pte = walk(old, i, 0)) == NULL)
    80201228:	4601                	li	a2,0
    8020122a:	85ce                	mv	a1,s3
    8020122c:	855e                	mv	a0,s7
    8020122e:	00000097          	auipc	ra,0x0
    80201232:	8fa080e7          	jalr	-1798(ra) # 80200b28 <walk>
    80201236:	c13d                	beqz	a0,8020129c <uvmcopy+0xa0>
      panic("uvmcopy: pte should exist");
    if((*pte & PTE_V) == 0)
    80201238:	6118                	ld	a4,0(a0)
    8020123a:	00177793          	andi	a5,a4,1
    8020123e:	c7bd                	beqz	a5,802012ac <uvmcopy+0xb0>
      panic("uvmcopy: page not present");
    pa = PTE2PA(*pte);
    80201240:	00a75593          	srli	a1,a4,0xa
    80201244:	00c59c93          	slli	s9,a1,0xc
    flags = PTE_FLAGS(*pte);
    80201248:	00070c1b          	sext.w	s8,a4
    8020124c:	3ff77493          	andi	s1,a4,1023
    if((mem = kalloc()) == NULL)
    80201250:	fffff097          	auipc	ra,0xfffff
    80201254:	332080e7          	jalr	818(ra) # 80200582 <kalloc>
    80201258:	892a                	mv	s2,a0
    8020125a:	c925                	beqz	a0,802012ca <uvmcopy+0xce>
      goto err;
    memmove(mem, (char*)pa, PGSIZE);
    8020125c:	6605                	lui	a2,0x1
    8020125e:	85e6                	mv	a1,s9
    80201260:	fffff097          	auipc	ra,0xfffff
    80201264:	586080e7          	jalr	1414(ra) # 802007e6 <memmove>
    if(mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    80201268:	8726                	mv	a4,s1
    8020126a:	86ca                	mv	a3,s2
    8020126c:	6605                	lui	a2,0x1
    8020126e:	85ce                	mv	a1,s3
    80201270:	8552                	mv	a0,s4
    80201272:	00000097          	auipc	ra,0x0
    80201276:	a16080e7          	jalr	-1514(ra) # 80200c88 <mappages>
    8020127a:	e129                	bnez	a0,802012bc <uvmcopy+0xc0>
      kfree(mem);
      goto err;
    }
    i += PGSIZE;
    8020127c:	6485                	lui	s1,0x1
    8020127e:	94ce                	add	s1,s1,s3
    if(mappages(knew, ki, PGSIZE, (uint64)mem, flags & ~PTE_U) != 0){
    80201280:	3efc7713          	andi	a4,s8,1007
    80201284:	86ca                	mv	a3,s2
    80201286:	6605                	lui	a2,0x1
    80201288:	85ce                	mv	a1,s3
    8020128a:	855a                	mv	a0,s6
    8020128c:	00000097          	auipc	ra,0x0
    80201290:	9fc080e7          	jalr	-1540(ra) # 80200c88 <mappages>
    80201294:	ed05                	bnez	a0,802012cc <uvmcopy+0xd0>
  while (i < sz){
    80201296:	f954e8e3          	bltu	s1,s5,80201226 <uvmcopy+0x2a>
    8020129a:	a8a1                	j	802012f2 <uvmcopy+0xf6>
      panic("uvmcopy: pte should exist");
    8020129c:	00009517          	auipc	a0,0x9
    802012a0:	20c50513          	addi	a0,a0,524 # 8020a4a8 <etext+0x4a8>
    802012a4:	fffff097          	auipc	ra,0xfffff
    802012a8:	ea0080e7          	jalr	-352(ra) # 80200144 <panic>
      panic("uvmcopy: page not present");
    802012ac:	00009517          	auipc	a0,0x9
    802012b0:	21c50513          	addi	a0,a0,540 # 8020a4c8 <etext+0x4c8>
    802012b4:	fffff097          	auipc	ra,0xfffff
    802012b8:	e90080e7          	jalr	-368(ra) # 80200144 <panic>
      kfree(mem);
    802012bc:	854a                	mv	a0,s2
    802012be:	fffff097          	auipc	ra,0xfffff
    802012c2:	1aa080e7          	jalr	426(ra) # 80200468 <kfree>
      goto err;
    802012c6:	84ce                	mv	s1,s3
    802012c8:	a011                	j	802012cc <uvmcopy+0xd0>
    802012ca:	84ce                	mv	s1,s3
    ki += PGSIZE;
  }
  return 0;

 err:
  vmunmap(knew, 0, ki / PGSIZE, 0);
    802012cc:	4681                	li	a3,0
    802012ce:	00c9d613          	srli	a2,s3,0xc
    802012d2:	4581                	li	a1,0
    802012d4:	855a                	mv	a0,s6
    802012d6:	00000097          	auipc	ra,0x0
    802012da:	b6c080e7          	jalr	-1172(ra) # 80200e42 <vmunmap>
  vmunmap(new, 0, i / PGSIZE, 1);
    802012de:	4685                	li	a3,1
    802012e0:	00c4d613          	srli	a2,s1,0xc
    802012e4:	4581                	li	a1,0
    802012e6:	8552                	mv	a0,s4
    802012e8:	00000097          	auipc	ra,0x0
    802012ec:	b5a080e7          	jalr	-1190(ra) # 80200e42 <vmunmap>
  return -1;
    802012f0:	557d                	li	a0,-1
}
    802012f2:	60e6                	ld	ra,88(sp)
    802012f4:	6446                	ld	s0,80(sp)
    802012f6:	64a6                	ld	s1,72(sp)
    802012f8:	6906                	ld	s2,64(sp)
    802012fa:	79e2                	ld	s3,56(sp)
    802012fc:	7a42                	ld	s4,48(sp)
    802012fe:	7aa2                	ld	s5,40(sp)
    80201300:	7b02                	ld	s6,32(sp)
    80201302:	6be2                	ld	s7,24(sp)
    80201304:	6c42                	ld	s8,16(sp)
    80201306:	6ca2                	ld	s9,8(sp)
    80201308:	6125                	addi	sp,sp,96
    8020130a:	8082                	ret
  return 0;
    8020130c:	4501                	li	a0,0
}
    8020130e:	8082                	ret

0000000080201310 <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    80201310:	1141                	addi	sp,sp,-16
    80201312:	e406                	sd	ra,8(sp)
    80201314:	e022                	sd	s0,0(sp)
    80201316:	0800                	addi	s0,sp,16
  pte_t *pte;
  
  pte = walk(pagetable, va, 0);
    80201318:	4601                	li	a2,0
    8020131a:	00000097          	auipc	ra,0x0
    8020131e:	80e080e7          	jalr	-2034(ra) # 80200b28 <walk>
  if(pte == NULL)
    80201322:	c901                	beqz	a0,80201332 <uvmclear+0x22>
    panic("uvmclear");
  *pte &= ~PTE_U;
    80201324:	611c                	ld	a5,0(a0)
    80201326:	9bbd                	andi	a5,a5,-17
    80201328:	e11c                	sd	a5,0(a0)
}
    8020132a:	60a2                	ld	ra,8(sp)
    8020132c:	6402                	ld	s0,0(sp)
    8020132e:	0141                	addi	sp,sp,16
    80201330:	8082                	ret
    panic("uvmclear");
    80201332:	00009517          	auipc	a0,0x9
    80201336:	1b650513          	addi	a0,a0,438 # 8020a4e8 <etext+0x4e8>
    8020133a:	fffff097          	auipc	ra,0xfffff
    8020133e:	e0a080e7          	jalr	-502(ra) # 80200144 <panic>

0000000080201342 <copyout>:
int
copyout(pagetable_t pagetable, uint64 dstva, char *src, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    80201342:	c6bd                	beqz	a3,802013b0 <copyout+0x6e>
{
    80201344:	715d                	addi	sp,sp,-80
    80201346:	e486                	sd	ra,72(sp)
    80201348:	e0a2                	sd	s0,64(sp)
    8020134a:	fc26                	sd	s1,56(sp)
    8020134c:	f84a                	sd	s2,48(sp)
    8020134e:	f44e                	sd	s3,40(sp)
    80201350:	f052                	sd	s4,32(sp)
    80201352:	ec56                	sd	s5,24(sp)
    80201354:	e85a                	sd	s6,16(sp)
    80201356:	e45e                	sd	s7,8(sp)
    80201358:	e062                	sd	s8,0(sp)
    8020135a:	0880                	addi	s0,sp,80
    8020135c:	8b2a                	mv	s6,a0
    8020135e:	8c2e                	mv	s8,a1
    80201360:	8a32                	mv	s4,a2
    80201362:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(dstva);
    80201364:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (dstva - va0);
    80201366:	6a85                	lui	s5,0x1
    80201368:	a015                	j	8020138c <copyout+0x4a>
    if(n > len)
      n = len;
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    8020136a:	9562                	add	a0,a0,s8
    8020136c:	0004861b          	sext.w	a2,s1
    80201370:	85d2                	mv	a1,s4
    80201372:	41250533          	sub	a0,a0,s2
    80201376:	fffff097          	auipc	ra,0xfffff
    8020137a:	470080e7          	jalr	1136(ra) # 802007e6 <memmove>

    len -= n;
    8020137e:	409989b3          	sub	s3,s3,s1
    src += n;
    80201382:	9a26                	add	s4,s4,s1
    dstva = va0 + PGSIZE;
    80201384:	01590c33          	add	s8,s2,s5
  while(len > 0){
    80201388:	02098263          	beqz	s3,802013ac <copyout+0x6a>
    va0 = PGROUNDDOWN(dstva);
    8020138c:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    80201390:	85ca                	mv	a1,s2
    80201392:	855a                	mv	a0,s6
    80201394:	00000097          	auipc	ra,0x0
    80201398:	83a080e7          	jalr	-1990(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    8020139c:	cd01                	beqz	a0,802013b4 <copyout+0x72>
    n = PGSIZE - (dstva - va0);
    8020139e:	418904b3          	sub	s1,s2,s8
    802013a2:	94d6                	add	s1,s1,s5
    if(n > len)
    802013a4:	fc99f3e3          	bgeu	s3,s1,8020136a <copyout+0x28>
    802013a8:	84ce                	mv	s1,s3
    802013aa:	b7c1                	j	8020136a <copyout+0x28>
  }
  return 0;
    802013ac:	4501                	li	a0,0
    802013ae:	a021                	j	802013b6 <copyout+0x74>
    802013b0:	4501                	li	a0,0
}
    802013b2:	8082                	ret
      return -1;
    802013b4:	557d                	li	a0,-1
}
    802013b6:	60a6                	ld	ra,72(sp)
    802013b8:	6406                	ld	s0,64(sp)
    802013ba:	74e2                	ld	s1,56(sp)
    802013bc:	7942                	ld	s2,48(sp)
    802013be:	79a2                	ld	s3,40(sp)
    802013c0:	7a02                	ld	s4,32(sp)
    802013c2:	6ae2                	ld	s5,24(sp)
    802013c4:	6b42                	ld	s6,16(sp)
    802013c6:	6ba2                	ld	s7,8(sp)
    802013c8:	6c02                	ld	s8,0(sp)
    802013ca:	6161                	addi	sp,sp,80
    802013cc:	8082                	ret

00000000802013ce <copyout2>:

int
copyout2(uint64 dstva, char *src, uint64 len)
{
    802013ce:	7179                	addi	sp,sp,-48
    802013d0:	f406                	sd	ra,40(sp)
    802013d2:	f022                	sd	s0,32(sp)
    802013d4:	ec26                	sd	s1,24(sp)
    802013d6:	e84a                	sd	s2,16(sp)
    802013d8:	e44e                	sd	s3,8(sp)
    802013da:	1800                	addi	s0,sp,48
    802013dc:	84aa                	mv	s1,a0
    802013de:	892e                	mv	s2,a1
    802013e0:	89b2                	mv	s3,a2
  struct proc *p = myproc();
    802013e2:	00001097          	auipc	ra,0x1
    802013e6:	826080e7          	jalr	-2010(ra) # 80201c08 <myproc>
  
  if (copyout(p->pagetable, dstva, src, len) < 0) {
    802013ea:	86ce                	mv	a3,s3
    802013ec:	864a                	mv	a2,s2
    802013ee:	85a6                	mv	a1,s1
    802013f0:	6928                	ld	a0,80(a0)
    802013f2:	00000097          	auipc	ra,0x0
    802013f6:	f50080e7          	jalr	-176(ra) # 80201342 <copyout>
    return -1;
  }
  
  return 0;
}
    802013fa:	41f5551b          	sraiw	a0,a0,0x1f
    802013fe:	70a2                	ld	ra,40(sp)
    80201400:	7402                	ld	s0,32(sp)
    80201402:	64e2                	ld	s1,24(sp)
    80201404:	6942                	ld	s2,16(sp)
    80201406:	69a2                	ld	s3,8(sp)
    80201408:	6145                	addi	sp,sp,48
    8020140a:	8082                	ret

000000008020140c <copyin>:
int
copyin(pagetable_t pagetable, char *dst, uint64 srcva, uint64 len)
{
  uint64 n, va0, pa0;

  while(len > 0){
    8020140c:	caa5                	beqz	a3,8020147c <copyin+0x70>
{
    8020140e:	715d                	addi	sp,sp,-80
    80201410:	e486                	sd	ra,72(sp)
    80201412:	e0a2                	sd	s0,64(sp)
    80201414:	fc26                	sd	s1,56(sp)
    80201416:	f84a                	sd	s2,48(sp)
    80201418:	f44e                	sd	s3,40(sp)
    8020141a:	f052                	sd	s4,32(sp)
    8020141c:	ec56                	sd	s5,24(sp)
    8020141e:	e85a                	sd	s6,16(sp)
    80201420:	e45e                	sd	s7,8(sp)
    80201422:	e062                	sd	s8,0(sp)
    80201424:	0880                	addi	s0,sp,80
    80201426:	8b2a                	mv	s6,a0
    80201428:	8a2e                	mv	s4,a1
    8020142a:	8c32                	mv	s8,a2
    8020142c:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(srcva);
    8020142e:	7bfd                	lui	s7,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    80201430:	6a85                	lui	s5,0x1
    80201432:	a01d                	j	80201458 <copyin+0x4c>
    if(n > len)
      n = len;
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    80201434:	018505b3          	add	a1,a0,s8
    80201438:	0004861b          	sext.w	a2,s1
    8020143c:	412585b3          	sub	a1,a1,s2
    80201440:	8552                	mv	a0,s4
    80201442:	fffff097          	auipc	ra,0xfffff
    80201446:	3a4080e7          	jalr	932(ra) # 802007e6 <memmove>

    len -= n;
    8020144a:	409989b3          	sub	s3,s3,s1
    dst += n;
    8020144e:	9a26                	add	s4,s4,s1
    srcva = va0 + PGSIZE;
    80201450:	01590c33          	add	s8,s2,s5
  while(len > 0){
    80201454:	02098263          	beqz	s3,80201478 <copyin+0x6c>
    va0 = PGROUNDDOWN(srcva);
    80201458:	017c7933          	and	s2,s8,s7
    pa0 = walkaddr(pagetable, va0);
    8020145c:	85ca                	mv	a1,s2
    8020145e:	855a                	mv	a0,s6
    80201460:	fffff097          	auipc	ra,0xfffff
    80201464:	76e080e7          	jalr	1902(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    80201468:	cd01                	beqz	a0,80201480 <copyin+0x74>
    n = PGSIZE - (srcva - va0);
    8020146a:	418904b3          	sub	s1,s2,s8
    8020146e:	94d6                	add	s1,s1,s5
    if(n > len)
    80201470:	fc99f2e3          	bgeu	s3,s1,80201434 <copyin+0x28>
    80201474:	84ce                	mv	s1,s3
    80201476:	bf7d                	j	80201434 <copyin+0x28>
  }
  return 0;
    80201478:	4501                	li	a0,0
    8020147a:	a021                	j	80201482 <copyin+0x76>
    8020147c:	4501                	li	a0,0
}
    8020147e:	8082                	ret
      return -1;
    80201480:	557d                	li	a0,-1
}
    80201482:	60a6                	ld	ra,72(sp)
    80201484:	6406                	ld	s0,64(sp)
    80201486:	74e2                	ld	s1,56(sp)
    80201488:	7942                	ld	s2,48(sp)
    8020148a:	79a2                	ld	s3,40(sp)
    8020148c:	7a02                	ld	s4,32(sp)
    8020148e:	6ae2                	ld	s5,24(sp)
    80201490:	6b42                	ld	s6,16(sp)
    80201492:	6ba2                	ld	s7,8(sp)
    80201494:	6c02                	ld	s8,0(sp)
    80201496:	6161                	addi	sp,sp,80
    80201498:	8082                	ret

000000008020149a <copyin2>:

int
copyin2(char *dst, uint64 srcva, uint64 len)
{
    8020149a:	7179                	addi	sp,sp,-48
    8020149c:	f406                	sd	ra,40(sp)
    8020149e:	f022                	sd	s0,32(sp)
    802014a0:	ec26                	sd	s1,24(sp)
    802014a2:	e84a                	sd	s2,16(sp)
    802014a4:	e44e                	sd	s3,8(sp)
    802014a6:	1800                	addi	s0,sp,48
    802014a8:	89aa                	mv	s3,a0
    802014aa:	84ae                	mv	s1,a1
    802014ac:	8932                	mv	s2,a2
  uint64 sz = myproc()->sz;
    802014ae:	00000097          	auipc	ra,0x0
    802014b2:	75a080e7          	jalr	1882(ra) # 80201c08 <myproc>
    802014b6:	653c                	ld	a5,72(a0)
  if (srcva + len > sz || srcva >= sz) {
    802014b8:	01248733          	add	a4,s1,s2
    802014bc:	02e7e463          	bltu	a5,a4,802014e4 <copyin2+0x4a>
    802014c0:	02f4f463          	bgeu	s1,a5,802014e8 <copyin2+0x4e>
    return -1;
  }
  memmove(dst, (void *)srcva, len);
    802014c4:	0009061b          	sext.w	a2,s2
    802014c8:	85a6                	mv	a1,s1
    802014ca:	854e                	mv	a0,s3
    802014cc:	fffff097          	auipc	ra,0xfffff
    802014d0:	31a080e7          	jalr	794(ra) # 802007e6 <memmove>
  return 0;
    802014d4:	4501                	li	a0,0
}
    802014d6:	70a2                	ld	ra,40(sp)
    802014d8:	7402                	ld	s0,32(sp)
    802014da:	64e2                	ld	s1,24(sp)
    802014dc:	6942                	ld	s2,16(sp)
    802014de:	69a2                	ld	s3,8(sp)
    802014e0:	6145                	addi	sp,sp,48
    802014e2:	8082                	ret
    return -1;
    802014e4:	557d                	li	a0,-1
    802014e6:	bfc5                	j	802014d6 <copyin2+0x3c>
    802014e8:	557d                	li	a0,-1
    802014ea:	b7f5                	j	802014d6 <copyin2+0x3c>

00000000802014ec <copyinstr>:
copyinstr(pagetable_t pagetable, char *dst, uint64 srcva, uint64 max)
{
  uint64 n, va0, pa0;
  int got_null = 0;

  while(got_null == 0 && max > 0){
    802014ec:	cacd                	beqz	a3,8020159e <copyinstr+0xb2>
{
    802014ee:	715d                	addi	sp,sp,-80
    802014f0:	e486                	sd	ra,72(sp)
    802014f2:	e0a2                	sd	s0,64(sp)
    802014f4:	fc26                	sd	s1,56(sp)
    802014f6:	f84a                	sd	s2,48(sp)
    802014f8:	f44e                	sd	s3,40(sp)
    802014fa:	f052                	sd	s4,32(sp)
    802014fc:	ec56                	sd	s5,24(sp)
    802014fe:	e85a                	sd	s6,16(sp)
    80201500:	e45e                	sd	s7,8(sp)
    80201502:	0880                	addi	s0,sp,80
    80201504:	8a2a                	mv	s4,a0
    80201506:	8b2e                	mv	s6,a1
    80201508:	8bb2                	mv	s7,a2
    8020150a:	8936                	mv	s2,a3
    va0 = PGROUNDDOWN(srcva);
    8020150c:	7afd                	lui	s5,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == NULL)
      return -1;
    n = PGSIZE - (srcva - va0);
    8020150e:	6985                	lui	s3,0x1
    80201510:	a825                	j	80201548 <copyinstr+0x5c>
      n = max;

    char *p = (char *) (pa0 + (srcva - va0));
    while(n > 0){
      if(*p == '\0'){
        *dst = '\0';
    80201512:	00078023          	sb	zero,0(a5)
    80201516:	4785                	li	a5,1
      dst++;
    }

    srcva = va0 + PGSIZE;
  }
  if(got_null){
    80201518:	37fd                	addiw	a5,a5,-1
    8020151a:	0007851b          	sext.w	a0,a5
    return 0;
  } else {
    return -1;
  }
}
    8020151e:	60a6                	ld	ra,72(sp)
    80201520:	6406                	ld	s0,64(sp)
    80201522:	74e2                	ld	s1,56(sp)
    80201524:	7942                	ld	s2,48(sp)
    80201526:	79a2                	ld	s3,40(sp)
    80201528:	7a02                	ld	s4,32(sp)
    8020152a:	6ae2                	ld	s5,24(sp)
    8020152c:	6b42                	ld	s6,16(sp)
    8020152e:	6ba2                	ld	s7,8(sp)
    80201530:	6161                	addi	sp,sp,80
    80201532:	8082                	ret
    80201534:	fff90713          	addi	a4,s2,-1 # fff <_entry-0x801ff001>
    80201538:	9742                	add	a4,a4,a6
      --max;
    8020153a:	40b70933          	sub	s2,a4,a1
    srcva = va0 + PGSIZE;
    8020153e:	01348bb3          	add	s7,s1,s3
  while(got_null == 0 && max > 0){
    80201542:	04e58663          	beq	a1,a4,8020158e <copyinstr+0xa2>
{
    80201546:	8b3e                	mv	s6,a5
    va0 = PGROUNDDOWN(srcva);
    80201548:	015bf4b3          	and	s1,s7,s5
    pa0 = walkaddr(pagetable, va0);
    8020154c:	85a6                	mv	a1,s1
    8020154e:	8552                	mv	a0,s4
    80201550:	fffff097          	auipc	ra,0xfffff
    80201554:	67e080e7          	jalr	1662(ra) # 80200bce <walkaddr>
    if(pa0 == NULL)
    80201558:	cd0d                	beqz	a0,80201592 <copyinstr+0xa6>
    n = PGSIZE - (srcva - va0);
    8020155a:	417486b3          	sub	a3,s1,s7
    8020155e:	96ce                	add	a3,a3,s3
    if(n > max)
    80201560:	00d97363          	bgeu	s2,a3,80201566 <copyinstr+0x7a>
    80201564:	86ca                	mv	a3,s2
    char *p = (char *) (pa0 + (srcva - va0));
    80201566:	955e                	add	a0,a0,s7
    80201568:	8d05                	sub	a0,a0,s1
    while(n > 0){
    8020156a:	c695                	beqz	a3,80201596 <copyinstr+0xaa>
    8020156c:	87da                	mv	a5,s6
    8020156e:	885a                	mv	a6,s6
      if(*p == '\0'){
    80201570:	41650633          	sub	a2,a0,s6
    while(n > 0){
    80201574:	96da                	add	a3,a3,s6
    80201576:	85be                	mv	a1,a5
      if(*p == '\0'){
    80201578:	00f60733          	add	a4,a2,a5
    8020157c:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdca000>
    80201580:	db49                	beqz	a4,80201512 <copyinstr+0x26>
        *dst = *p;
    80201582:	00e78023          	sb	a4,0(a5)
      dst++;
    80201586:	0785                	addi	a5,a5,1
    while(n > 0){
    80201588:	fed797e3          	bne	a5,a3,80201576 <copyinstr+0x8a>
    8020158c:	b765                	j	80201534 <copyinstr+0x48>
    8020158e:	4781                	li	a5,0
    80201590:	b761                	j	80201518 <copyinstr+0x2c>
      return -1;
    80201592:	557d                	li	a0,-1
    80201594:	b769                	j	8020151e <copyinstr+0x32>
    srcva = va0 + PGSIZE;
    80201596:	6b85                	lui	s7,0x1
    80201598:	9ba6                	add	s7,s7,s1
    8020159a:	87da                	mv	a5,s6
    8020159c:	b76d                	j	80201546 <copyinstr+0x5a>
  int got_null = 0;
    8020159e:	4781                	li	a5,0
  if(got_null){
    802015a0:	37fd                	addiw	a5,a5,-1
    802015a2:	0007851b          	sext.w	a0,a5
}
    802015a6:	8082                	ret

00000000802015a8 <copyinstr2>:

int
copyinstr2(char *dst, uint64 srcva, uint64 max)
{
    802015a8:	7179                	addi	sp,sp,-48
    802015aa:	f406                	sd	ra,40(sp)
    802015ac:	f022                	sd	s0,32(sp)
    802015ae:	ec26                	sd	s1,24(sp)
    802015b0:	e84a                	sd	s2,16(sp)
    802015b2:	e44e                	sd	s3,8(sp)
    802015b4:	1800                	addi	s0,sp,48
    802015b6:	89aa                	mv	s3,a0
    802015b8:	84ae                	mv	s1,a1
    802015ba:	8932                	mv	s2,a2
  int got_null = 0;
  uint64 sz = myproc()->sz;
    802015bc:	00000097          	auipc	ra,0x0
    802015c0:	64c080e7          	jalr	1612(ra) # 80201c08 <myproc>
    802015c4:	6534                	ld	a3,72(a0)
  while(srcva < sz && max > 0){
    802015c6:	04d4f363          	bgeu	s1,a3,8020160c <copyinstr2+0x64>
    802015ca:	04090363          	beqz	s2,80201610 <copyinstr2+0x68>
    802015ce:	01298633          	add	a2,s3,s2
    802015d2:	8e85                	sub	a3,a3,s1
    802015d4:	96ce                	add	a3,a3,s3
    802015d6:	87ce                	mv	a5,s3
    char *p = (char *)srcva;
    802015d8:	413485b3          	sub	a1,s1,s3
    if(*p == '\0'){
    802015dc:	00b78733          	add	a4,a5,a1
    802015e0:	00074703          	lbu	a4,0(a4)
    802015e4:	cb11                	beqz	a4,802015f8 <copyinstr2+0x50>
      *dst = '\0';
      got_null = 1;
      break;
    } else {
      *dst = *p;
    802015e6:	00e78023          	sb	a4,0(a5)
    }
    --max;
    srcva++;
    dst++;
    802015ea:	0785                	addi	a5,a5,1
  while(srcva < sz && max > 0){
    802015ec:	02d78463          	beq	a5,a3,80201614 <copyinstr2+0x6c>
    802015f0:	fec796e3          	bne	a5,a2,802015dc <copyinstr2+0x34>
  }
  if(got_null){
    return 0;
  } else {
    return -1;
    802015f4:	557d                	li	a0,-1
    802015f6:	a021                	j	802015fe <copyinstr2+0x56>
      *dst = '\0';
    802015f8:	00078023          	sb	zero,0(a5)
    return 0;
    802015fc:	4501                	li	a0,0
  }
}
    802015fe:	70a2                	ld	ra,40(sp)
    80201600:	7402                	ld	s0,32(sp)
    80201602:	64e2                	ld	s1,24(sp)
    80201604:	6942                	ld	s2,16(sp)
    80201606:	69a2                	ld	s3,8(sp)
    80201608:	6145                	addi	sp,sp,48
    8020160a:	8082                	ret
    return -1;
    8020160c:	557d                	li	a0,-1
    8020160e:	bfc5                	j	802015fe <copyinstr2+0x56>
    80201610:	557d                	li	a0,-1
    80201612:	b7f5                	j	802015fe <copyinstr2+0x56>
    80201614:	557d                	li	a0,-1
    80201616:	b7e5                	j	802015fe <copyinstr2+0x56>

0000000080201618 <kfreewalk>:
}

// only free page table, not physical pages
void
kfreewalk(pagetable_t kpt)
{
    80201618:	7179                	addi	sp,sp,-48
    8020161a:	f406                	sd	ra,40(sp)
    8020161c:	f022                	sd	s0,32(sp)
    8020161e:	ec26                	sd	s1,24(sp)
    80201620:	e84a                	sd	s2,16(sp)
    80201622:	e44e                	sd	s3,8(sp)
    80201624:	e052                	sd	s4,0(sp)
    80201626:	1800                	addi	s0,sp,48
    80201628:	8a2a                	mv	s4,a0
  for (int i = 0; i < 512; i++) {
    8020162a:	84aa                	mv	s1,a0
    8020162c:	6905                	lui	s2,0x1
    8020162e:	992a                	add	s2,s2,a0
    pte_t pte = kpt[i];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201630:	4985                	li	s3,1
    80201632:	a829                	j	8020164c <kfreewalk+0x34>
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201634:	83a9                	srli	a5,a5,0xa
    80201636:	00c79513          	slli	a0,a5,0xc
    8020163a:	00000097          	auipc	ra,0x0
    8020163e:	fde080e7          	jalr	-34(ra) # 80201618 <kfreewalk>
      kpt[i] = 0;
    80201642:	0004b023          	sd	zero,0(s1) # 1000 <_entry-0x801ff000>
  for (int i = 0; i < 512; i++) {
    80201646:	04a1                	addi	s1,s1,8
    80201648:	01248963          	beq	s1,s2,8020165a <kfreewalk+0x42>
    pte_t pte = kpt[i];
    8020164c:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020164e:	00f7f713          	andi	a4,a5,15
    80201652:	ff3701e3          	beq	a4,s3,80201634 <kfreewalk+0x1c>
    } else if (pte & PTE_V) {
    80201656:	8b85                	andi	a5,a5,1
    80201658:	d7fd                	beqz	a5,80201646 <kfreewalk+0x2e>
      break;
    }
  }
  kfree((void *) kpt);
    8020165a:	8552                	mv	a0,s4
    8020165c:	fffff097          	auipc	ra,0xfffff
    80201660:	e0c080e7          	jalr	-500(ra) # 80200468 <kfree>
}
    80201664:	70a2                	ld	ra,40(sp)
    80201666:	7402                	ld	s0,32(sp)
    80201668:	64e2                	ld	s1,24(sp)
    8020166a:	6942                	ld	s2,16(sp)
    8020166c:	69a2                	ld	s3,8(sp)
    8020166e:	6a02                	ld	s4,0(sp)
    80201670:	6145                	addi	sp,sp,48
    80201672:	8082                	ret

0000000080201674 <kvmfreeusr>:

void
kvmfreeusr(pagetable_t kpt)
{
    80201674:	1101                	addi	sp,sp,-32
    80201676:	ec06                	sd	ra,24(sp)
    80201678:	e822                	sd	s0,16(sp)
    8020167a:	e426                	sd	s1,8(sp)
    8020167c:	1000                	addi	s0,sp,32
    8020167e:	84aa                	mv	s1,a0
  pte_t pte;
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    pte = kpt[i];
    80201680:	6108                	ld	a0,0(a0)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201682:	00f57713          	andi	a4,a0,15
    80201686:	4785                	li	a5,1
    80201688:	00f70d63          	beq	a4,a5,802016a2 <kvmfreeusr+0x2e>
    pte = kpt[i];
    8020168c:	6488                	ld	a0,8(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    8020168e:	00f57713          	andi	a4,a0,15
    80201692:	4785                	li	a5,1
    80201694:	02f70063          	beq	a4,a5,802016b4 <kvmfreeusr+0x40>
      kfreewalk((pagetable_t) PTE2PA(pte));
      kpt[i] = 0;
    }
  }
}
    80201698:	60e2                	ld	ra,24(sp)
    8020169a:	6442                	ld	s0,16(sp)
    8020169c:	64a2                	ld	s1,8(sp)
    8020169e:	6105                	addi	sp,sp,32
    802016a0:	8082                	ret
      kfreewalk((pagetable_t) PTE2PA(pte));
    802016a2:	8129                	srli	a0,a0,0xa
    802016a4:	0532                	slli	a0,a0,0xc
    802016a6:	00000097          	auipc	ra,0x0
    802016aa:	f72080e7          	jalr	-142(ra) # 80201618 <kfreewalk>
      kpt[i] = 0;
    802016ae:	0004b023          	sd	zero,0(s1)
    802016b2:	bfe9                	j	8020168c <kvmfreeusr+0x18>
      kfreewalk((pagetable_t) PTE2PA(pte));
    802016b4:	8129                	srli	a0,a0,0xa
    802016b6:	0532                	slli	a0,a0,0xc
    802016b8:	00000097          	auipc	ra,0x0
    802016bc:	f60080e7          	jalr	-160(ra) # 80201618 <kfreewalk>
      kpt[i] = 0;
    802016c0:	0004b423          	sd	zero,8(s1)
}
    802016c4:	bfd1                	j	80201698 <kvmfreeusr+0x24>

00000000802016c6 <kvmfree>:

void
kvmfree(pagetable_t kpt, int stack_free)
{
    802016c6:	1101                	addi	sp,sp,-32
    802016c8:	ec06                	sd	ra,24(sp)
    802016ca:	e822                	sd	s0,16(sp)
    802016cc:	e426                	sd	s1,8(sp)
    802016ce:	1000                	addi	s0,sp,32
    802016d0:	84aa                	mv	s1,a0
  if (stack_free) {
    802016d2:	e185                	bnez	a1,802016f2 <kvmfree+0x2c>
    pte_t pte = kpt[PX(2, VKSTACK)];
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
      kfreewalk((pagetable_t) PTE2PA(pte));
    }
  }
  kvmfreeusr(kpt);
    802016d4:	8526                	mv	a0,s1
    802016d6:	00000097          	auipc	ra,0x0
    802016da:	f9e080e7          	jalr	-98(ra) # 80201674 <kvmfreeusr>
  kfree(kpt);
    802016de:	8526                	mv	a0,s1
    802016e0:	fffff097          	auipc	ra,0xfffff
    802016e4:	d88080e7          	jalr	-632(ra) # 80200468 <kfree>
}
    802016e8:	60e2                	ld	ra,24(sp)
    802016ea:	6442                	ld	s0,16(sp)
    802016ec:	64a2                	ld	s1,8(sp)
    802016ee:	6105                	addi	sp,sp,32
    802016f0:	8082                	ret
    vmunmap(kpt, VKSTACK, 1, 1);
    802016f2:	4685                	li	a3,1
    802016f4:	4605                	li	a2,1
    802016f6:	0fb00593          	li	a1,251
    802016fa:	05fa                	slli	a1,a1,0x1e
    802016fc:	fffff097          	auipc	ra,0xfffff
    80201700:	746080e7          	jalr	1862(ra) # 80200e42 <vmunmap>
    pte_t pte = kpt[PX(2, VKSTACK)];
    80201704:	7d84b503          	ld	a0,2008(s1)
    if ((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0) {
    80201708:	00f57713          	andi	a4,a0,15
    8020170c:	4785                	li	a5,1
    8020170e:	fcf713e3          	bne	a4,a5,802016d4 <kvmfree+0xe>
      kfreewalk((pagetable_t) PTE2PA(pte));
    80201712:	8129                	srli	a0,a0,0xa
    80201714:	0532                	slli	a0,a0,0xc
    80201716:	00000097          	auipc	ra,0x0
    8020171a:	f02080e7          	jalr	-254(ra) # 80201618 <kfreewalk>
    8020171e:	bf5d                	j	802016d4 <kvmfree+0xe>

0000000080201720 <proc_kpagetable>:
{
    80201720:	1101                	addi	sp,sp,-32
    80201722:	ec06                	sd	ra,24(sp)
    80201724:	e822                	sd	s0,16(sp)
    80201726:	e426                	sd	s1,8(sp)
    80201728:	1000                	addi	s0,sp,32
  pagetable_t kpt = (pagetable_t) kalloc();
    8020172a:	fffff097          	auipc	ra,0xfffff
    8020172e:	e58080e7          	jalr	-424(ra) # 80200582 <kalloc>
    80201732:	84aa                	mv	s1,a0
  if (kpt == NULL)
    80201734:	c91d                	beqz	a0,8020176a <proc_kpagetable+0x4a>
  memmove(kpt, kernel_pagetable, PGSIZE);
    80201736:	6605                	lui	a2,0x1
    80201738:	00018597          	auipc	a1,0x18
    8020173c:	9205b583          	ld	a1,-1760(a1) # 80219058 <kernel_pagetable>
    80201740:	fffff097          	auipc	ra,0xfffff
    80201744:	0a6080e7          	jalr	166(ra) # 802007e6 <memmove>
  char *pstack = kalloc();
    80201748:	fffff097          	auipc	ra,0xfffff
    8020174c:	e3a080e7          	jalr	-454(ra) # 80200582 <kalloc>
    80201750:	86aa                	mv	a3,a0
  if(pstack == NULL)
    80201752:	c115                	beqz	a0,80201776 <proc_kpagetable+0x56>
  if (mappages(kpt, VKSTACK, PGSIZE, (uint64)pstack, PTE_R | PTE_W) != 0)
    80201754:	4719                	li	a4,6
    80201756:	6605                	lui	a2,0x1
    80201758:	0fb00593          	li	a1,251
    8020175c:	05fa                	slli	a1,a1,0x1e
    8020175e:	8526                	mv	a0,s1
    80201760:	fffff097          	auipc	ra,0xfffff
    80201764:	528080e7          	jalr	1320(ra) # 80200c88 <mappages>
    80201768:	e519                	bnez	a0,80201776 <proc_kpagetable+0x56>
}
    8020176a:	8526                	mv	a0,s1
    8020176c:	60e2                	ld	ra,24(sp)
    8020176e:	6442                	ld	s0,16(sp)
    80201770:	64a2                	ld	s1,8(sp)
    80201772:	6105                	addi	sp,sp,32
    80201774:	8082                	ret
  kvmfree(kpt, 1);
    80201776:	4585                	li	a1,1
    80201778:	8526                	mv	a0,s1
    8020177a:	00000097          	auipc	ra,0x0
    8020177e:	f4c080e7          	jalr	-180(ra) # 802016c6 <kvmfree>
  return NULL;
    80201782:	4481                	li	s1,0
    80201784:	b7dd                	j	8020176a <proc_kpagetable+0x4a>

0000000080201786 <vmprint>:

void vmprint(pagetable_t pagetable)
{
    80201786:	7119                	addi	sp,sp,-128
    80201788:	fc86                	sd	ra,120(sp)
    8020178a:	f8a2                	sd	s0,112(sp)
    8020178c:	f4a6                	sd	s1,104(sp)
    8020178e:	f0ca                	sd	s2,96(sp)
    80201790:	ecce                	sd	s3,88(sp)
    80201792:	e8d2                	sd	s4,80(sp)
    80201794:	e4d6                	sd	s5,72(sp)
    80201796:	e0da                	sd	s6,64(sp)
    80201798:	fc5e                	sd	s7,56(sp)
    8020179a:	f862                	sd	s8,48(sp)
    8020179c:	f466                	sd	s9,40(sp)
    8020179e:	f06a                	sd	s10,32(sp)
    802017a0:	ec6e                	sd	s11,24(sp)
    802017a2:	0100                	addi	s0,sp,128
    802017a4:	8baa                	mv	s7,a0
    802017a6:	f8a43423          	sd	a0,-120(s0)
  const int capacity = 512;
  printf("page table %p\n", pagetable);
    802017aa:	85aa                	mv	a1,a0
    802017ac:	00009517          	auipc	a0,0x9
    802017b0:	d4c50513          	addi	a0,a0,-692 # 8020a4f8 <etext+0x4f8>
    802017b4:	fffff097          	auipc	ra,0xfffff
    802017b8:	9da080e7          	jalr	-1574(ra) # 8020018e <printf>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    802017bc:	6d85                	lui	s11,0x1
    802017be:	9dde                	add	s11,s11,s7
    802017c0:	6c85                	lui	s9,0x1

      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
        if (*pte2 & PTE_V)
        {
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    802017c2:	00009d17          	auipc	s10,0x9
    802017c6:	d5ed0d13          	addi	s10,s10,-674 # 8020a520 <etext+0x520>

          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
            if (*pte3 & PTE_V)
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    802017ca:	00009a17          	auipc	s4,0x9
    802017ce:	d6ea0a13          	addi	s4,s4,-658 # 8020a538 <etext+0x538>
    802017d2:	a885                	j	80201842 <vmprint+0xbc>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    802017d4:	04a1                	addi	s1,s1,8
    802017d6:	197d                	addi	s2,s2,-1 # fff <_entry-0x801ff001>
    802017d8:	02090263          	beqz	s2,802017fc <vmprint+0x76>
            if (*pte3 & PTE_V)
    802017dc:	6090                	ld	a2,0(s1)
    802017de:	00167793          	andi	a5,a2,1
    802017e2:	dbed                	beqz	a5,802017d4 <vmprint+0x4e>
              printf(".. .. ..%d: pte %p pa %p\n", pte3 - pt3, *pte3, PTE2PA(*pte3));
    802017e4:	00a65693          	srli	a3,a2,0xa
    802017e8:	413485b3          	sub	a1,s1,s3
    802017ec:	06b2                	slli	a3,a3,0xc
    802017ee:	858d                	srai	a1,a1,0x3
    802017f0:	8552                	mv	a0,s4
    802017f2:	fffff097          	auipc	ra,0xfffff
    802017f6:	99c080e7          	jalr	-1636(ra) # 8020018e <printf>
    802017fa:	bfe9                	j	802017d4 <vmprint+0x4e>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    802017fc:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdca008>
    802017fe:	1b7d                	addi	s6,s6,-1
    80201800:	020b0e63          	beqz	s6,8020183c <vmprint+0xb6>
        if (*pte2 & PTE_V)
    80201804:	000ab603          	ld	a2,0(s5)
    80201808:	00167793          	andi	a5,a2,1
    8020180c:	dbe5                	beqz	a5,802017fc <vmprint+0x76>
          pagetable_t pt3 = (pagetable_t) PTE2PA(*pte2);
    8020180e:	00a65993          	srli	s3,a2,0xa
    80201812:	09b2                	slli	s3,s3,0xc
          printf(".. ..%d: pte %p pa %p\n", pte2 - pt2, *pte2, pt3);
    80201814:	418a85b3          	sub	a1,s5,s8
    80201818:	86ce                	mv	a3,s3
    8020181a:	858d                	srai	a1,a1,0x3
    8020181c:	856a                	mv	a0,s10
    8020181e:	fffff097          	auipc	ra,0xfffff
    80201822:	970080e7          	jalr	-1680(ra) # 8020018e <printf>
          for (pte_t *pte3 = (pte_t *) pt3; pte3 < pt3 + capacity; pte3++)
    80201826:	01998733          	add	a4,s3,s9
    8020182a:	00898793          	addi	a5,s3,8 # 1008 <_entry-0x801feff8>
    8020182e:	20000913          	li	s2,512
    80201832:	00f77363          	bgeu	a4,a5,80201838 <vmprint+0xb2>
    80201836:	4905                	li	s2,1
    80201838:	84ce                	mv	s1,s3
    8020183a:	b74d                	j	802017dc <vmprint+0x56>
  for (pte_t *pte = (pte_t *) pagetable; pte < pagetable + capacity; pte++) {
    8020183c:	0ba1                	addi	s7,s7,8 # 1008 <_entry-0x801feff8>
    8020183e:	05bb8463          	beq	s7,s11,80201886 <vmprint+0x100>
    if (*pte & PTE_V)
    80201842:	000bb603          	ld	a2,0(s7)
    80201846:	00167793          	andi	a5,a2,1
    8020184a:	dbed                	beqz	a5,8020183c <vmprint+0xb6>
      pagetable_t pt2 = (pagetable_t) PTE2PA(*pte); 
    8020184c:	00a65c13          	srli	s8,a2,0xa
    80201850:	0c32                	slli	s8,s8,0xc
      printf("..%d: pte %p pa %p\n", pte - pagetable, *pte, pt2);
    80201852:	f8843783          	ld	a5,-120(s0)
    80201856:	40fb87b3          	sub	a5,s7,a5
    8020185a:	86e2                	mv	a3,s8
    8020185c:	4037d593          	srai	a1,a5,0x3
    80201860:	00009517          	auipc	a0,0x9
    80201864:	ca850513          	addi	a0,a0,-856 # 8020a508 <etext+0x508>
    80201868:	fffff097          	auipc	ra,0xfffff
    8020186c:	926080e7          	jalr	-1754(ra) # 8020018e <printf>
      for (pte_t *pte2 = (pte_t *) pt2; pte2 < pt2 + capacity; pte2++) {
    80201870:	008c0713          	addi	a4,s8,8
    80201874:	019c07b3          	add	a5,s8,s9
    80201878:	20000b13          	li	s6,512
    8020187c:	00e7f363          	bgeu	a5,a4,80201882 <vmprint+0xfc>
    80201880:	4b05                	li	s6,1
    80201882:	8ae2                	mv	s5,s8
    80201884:	b741                	j	80201804 <vmprint+0x7e>
        }
      }
    }
  }
  return;
}
    80201886:	70e6                	ld	ra,120(sp)
    80201888:	7446                	ld	s0,112(sp)
    8020188a:	74a6                	ld	s1,104(sp)
    8020188c:	7906                	ld	s2,96(sp)
    8020188e:	69e6                	ld	s3,88(sp)
    80201890:	6a46                	ld	s4,80(sp)
    80201892:	6aa6                	ld	s5,72(sp)
    80201894:	6b06                	ld	s6,64(sp)
    80201896:	7be2                	ld	s7,56(sp)
    80201898:	7c42                	ld	s8,48(sp)
    8020189a:	7ca2                	ld	s9,40(sp)
    8020189c:	7d02                	ld	s10,32(sp)
    8020189e:	6de2                	ld	s11,24(sp)
    802018a0:	6109                	addi	sp,sp,128
    802018a2:	8082                	ret

00000000802018a4 <vma_writeback>:

void
vma_writeback(struct proc *p, struct vma *v)
{
  if (!v->valid || !(v->flags & MAP_SHARED) || !(v->prot & PROT_WRITE) || v->vm_file == 0)
    802018a4:	419c                	lw	a5,0(a1)
    802018a6:	c7cd                	beqz	a5,80201950 <vma_writeback+0xac>
{
    802018a8:	7139                	addi	sp,sp,-64
    802018aa:	fc06                	sd	ra,56(sp)
    802018ac:	f822                	sd	s0,48(sp)
    802018ae:	f426                	sd	s1,40(sp)
    802018b0:	e852                	sd	s4,16(sp)
    802018b2:	0080                	addi	s0,sp,64
    802018b4:	8a2a                	mv	s4,a0
    802018b6:	84ae                	mv	s1,a1
  if (!v->valid || !(v->flags & MAP_SHARED) || !(v->prot & PROT_WRITE) || v->vm_file == 0)
    802018b8:	6d98                	ld	a4,24(a1)
    802018ba:	4785                	li	a5,1
    802018bc:	1782                	slli	a5,a5,0x20
    802018be:	0789                	addi	a5,a5,2
    802018c0:	8f7d                	and	a4,a4,a5
    802018c2:	06f71f63          	bne	a4,a5,80201940 <vma_writeback+0x9c>
    802018c6:	719c                	ld	a5,32(a1)
    802018c8:	cfa5                	beqz	a5,80201940 <vma_writeback+0x9c>
    return;
  if (v->vm_file->writable == 0)
    802018ca:	0097c783          	lbu	a5,9(a5)
    802018ce:	cbad                	beqz	a5,80201940 <vma_writeback+0x9c>
    802018d0:	f04a                	sd	s2,32(sp)
    return;
  for (uint64 va = v->start; va < v->end; va += PGSIZE) {
    802018d2:	0085b903          	ld	s2,8(a1)
    802018d6:	699c                	ld	a5,16(a1)
    802018d8:	06f97a63          	bgeu	s2,a5,8020194c <vma_writeback+0xa8>
    802018dc:	ec4e                	sd	s3,24(sp)
    802018de:	e456                	sd	s5,8(sp)
    802018e0:	a031                	j	802018ec <vma_writeback+0x48>
    802018e2:	6785                	lui	a5,0x1
    802018e4:	993e                	add	s2,s2,a5
    802018e6:	689c                	ld	a5,16(s1)
    802018e8:	04f97963          	bgeu	s2,a5,8020193a <vma_writeback+0x96>
    uint64 pa = walkaddr(p->pagetable, va);
    802018ec:	85ca                	mv	a1,s2
    802018ee:	050a3503          	ld	a0,80(s4)
    802018f2:	fffff097          	auipc	ra,0xfffff
    802018f6:	2dc080e7          	jalr	732(ra) # 80200bce <walkaddr>
    802018fa:	89aa                	mv	s3,a0
    if (pa == 0) continue;
    802018fc:	d17d                	beqz	a0,802018e2 <vma_writeback+0x3e>
    uint64 off = v->offset + (va - v->start);
    802018fe:	0284ba83          	ld	s5,40(s1)
    80201902:	649c                	ld	a5,8(s1)
    80201904:	40fa8ab3          	sub	s5,s5,a5
    80201908:	9aca                	add	s5,s5,s2
    elock(v->vm_file->ep);
    8020190a:	709c                	ld	a5,32(s1)
    8020190c:	6f88                	ld	a0,24(a5)
    8020190e:	00006097          	auipc	ra,0x6
    80201912:	802080e7          	jalr	-2046(ra) # 80207110 <elock>
    ewrite(v->vm_file->ep, 0, pa, off, PGSIZE);
    80201916:	709c                	ld	a5,32(s1)
    80201918:	6705                	lui	a4,0x1
    8020191a:	000a869b          	sext.w	a3,s5
    8020191e:	864e                	mv	a2,s3
    80201920:	4581                	li	a1,0
    80201922:	6f88                	ld	a0,24(a5)
    80201924:	00005097          	auipc	ra,0x5
    80201928:	fc0080e7          	jalr	-64(ra) # 802068e4 <ewrite>
    eunlock(v->vm_file->ep);
    8020192c:	709c                	ld	a5,32(s1)
    8020192e:	6f88                	ld	a0,24(a5)
    80201930:	00006097          	auipc	ra,0x6
    80201934:	816080e7          	jalr	-2026(ra) # 80207146 <eunlock>
    80201938:	b76d                	j	802018e2 <vma_writeback+0x3e>
    8020193a:	7902                	ld	s2,32(sp)
    8020193c:	69e2                	ld	s3,24(sp)
    8020193e:	6aa2                	ld	s5,8(sp)
  }
}
    80201940:	70e2                	ld	ra,56(sp)
    80201942:	7442                	ld	s0,48(sp)
    80201944:	74a2                	ld	s1,40(sp)
    80201946:	6a42                	ld	s4,16(sp)
    80201948:	6121                	addi	sp,sp,64
    8020194a:	8082                	ret
    8020194c:	7902                	ld	s2,32(sp)
    8020194e:	bfcd                	j	80201940 <vma_writeback+0x9c>
    80201950:	8082                	ret

0000000080201952 <vma_free>:

void
vma_free(struct proc *p)
{
    80201952:	7179                	addi	sp,sp,-48
    80201954:	f406                	sd	ra,40(sp)
    80201956:	f022                	sd	s0,32(sp)
    80201958:	ec26                	sd	s1,24(sp)
    8020195a:	e84a                	sd	s2,16(sp)
    8020195c:	e44e                	sd	s3,8(sp)
    8020195e:	e052                	sd	s4,0(sp)
    80201960:	1800                	addi	s0,sp,48
    80201962:	89aa                	mv	s3,a0
  for (int i = 0; i < NVMA; i++) {
    80201964:	17850493          	addi	s1,a0,376
    80201968:	47850a13          	addi	s4,a0,1144
    8020196c:	a039                	j	8020197a <vma_free+0x28>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    if (v->vm_file) {
      fileclose(v->vm_file);
      v->vm_file = 0;
    }
    v->valid = 0;
    8020196e:	00092023          	sw	zero,0(s2)
  for (int i = 0; i < NVMA; i++) {
    80201972:	03048493          	addi	s1,s1,48
    80201976:	05448263          	beq	s1,s4,802019ba <vma_free+0x68>
    if (!v->valid) continue;
    8020197a:	8926                	mv	s2,s1
    8020197c:	409c                	lw	a5,0(s1)
    8020197e:	dbf5                	beqz	a5,80201972 <vma_free+0x20>
    vma_writeback(p, v);
    80201980:	85a6                	mv	a1,s1
    80201982:	854e                	mv	a0,s3
    80201984:	00000097          	auipc	ra,0x0
    80201988:	f20080e7          	jalr	-224(ra) # 802018a4 <vma_writeback>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    8020198c:	648c                	ld	a1,8(s1)
    int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    8020198e:	4cd4                	lw	a3,28(s1)
    80201990:	0016c693          	xori	a3,a3,1
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    80201994:	6890                	ld	a2,16(s1)
    80201996:	8e0d                	sub	a2,a2,a1
    80201998:	8a85                	andi	a3,a3,1
    8020199a:	8231                	srli	a2,a2,0xc
    8020199c:	0509b503          	ld	a0,80(s3)
    802019a0:	fffff097          	auipc	ra,0xfffff
    802019a4:	4a2080e7          	jalr	1186(ra) # 80200e42 <vmunmap>
    if (v->vm_file) {
    802019a8:	7088                	ld	a0,32(s1)
    802019aa:	d171                	beqz	a0,8020196e <vma_free+0x1c>
      fileclose(v->vm_file);
    802019ac:	00003097          	auipc	ra,0x3
    802019b0:	89e080e7          	jalr	-1890(ra) # 8020424a <fileclose>
      v->vm_file = 0;
    802019b4:	0204b023          	sd	zero,32(s1)
    802019b8:	bf5d                	j	8020196e <vma_free+0x1c>
  }
}
    802019ba:	70a2                	ld	ra,40(sp)
    802019bc:	7402                	ld	s0,32(sp)
    802019be:	64e2                	ld	s1,24(sp)
    802019c0:	6942                	ld	s2,16(sp)
    802019c2:	69a2                	ld	s3,8(sp)
    802019c4:	6a02                	ld	s4,0(sp)
    802019c6:	6145                	addi	sp,sp,48
    802019c8:	8082                	ret

00000000802019ca <mmap_find_addr>:

uint64
mmap_find_addr(struct proc *p, uint64 len)
{
    802019ca:	1141                	addi	sp,sp,-16
    802019cc:	e422                	sd	s0,8(sp)
    802019ce:	0800                	addi	s0,sp,16
  uint64 addr = MMAPBASE;
  if (len % PGSIZE != 0) return 0;
    802019d0:	03459793          	slli	a5,a1,0x34
    802019d4:	ef95                	bnez	a5,80201a10 <mmap_find_addr+0x46>
    802019d6:	882a                	mv	a6,a0
    802019d8:	0347d313          	srli	t1,a5,0x34
  while (1) {
    addr -= len;
    if (addr < p->sz) return 0;
    802019dc:	04853883          	ld	a7,72(a0)
  uint64 addr = MMAPBASE;
    802019e0:	60000737          	lui	a4,0x60000
    802019e4:	47850613          	addi	a2,a0,1144
    802019e8:	a829                	j	80201a02 <mmap_find_addr+0x38>
    int conflict = 0;
    for (int i = 0; i < NVMA; i++) {
    802019ea:	03078793          	addi	a5,a5,48 # 1030 <_entry-0x801fefd0>
    802019ee:	02c78263          	beq	a5,a2,80201a12 <mmap_find_addr+0x48>
      struct vma *v = &p->vmas[i];
      if (v->valid && v->start <= addr && v->end >= addr) {
    802019f2:	4398                	lw	a4,0(a5)
    802019f4:	db7d                	beqz	a4,802019ea <mmap_find_addr+0x20>
    802019f6:	6798                	ld	a4,8(a5)
    802019f8:	fee569e3          	bltu	a0,a4,802019ea <mmap_find_addr+0x20>
    802019fc:	6b94                	ld	a3,16(a5)
    802019fe:	fea6e6e3          	bltu	a3,a0,802019ea <mmap_find_addr+0x20>
    addr -= len;
    80201a02:	40b70533          	sub	a0,a4,a1
    if (addr < p->sz) return 0;
    80201a06:	01156963          	bltu	a0,a7,80201a18 <mmap_find_addr+0x4e>
    80201a0a:	17880793          	addi	a5,a6,376
    80201a0e:	b7d5                	j	802019f2 <mmap_find_addr+0x28>
  if (len % PGSIZE != 0) return 0;
    80201a10:	4501                	li	a0,0
        break;
      }
    }
    if (!conflict) return addr;
  }
    80201a12:	6422                	ld	s0,8(sp)
    80201a14:	0141                	addi	sp,sp,16
    80201a16:	8082                	ret
    if (addr < p->sz) return 0;
    80201a18:	851a                	mv	a0,t1
    80201a1a:	bfe5                	j	80201a12 <mmap_find_addr+0x48>

0000000080201a1c <wakeup1>:

// Wake up p if it is sleeping in wait(); used by exit().
// Caller must hold p->lock.
static void
wakeup1(struct proc *p)
{
    80201a1c:	1101                	addi	sp,sp,-32
    80201a1e:	ec06                	sd	ra,24(sp)
    80201a20:	e822                	sd	s0,16(sp)
    80201a22:	e426                	sd	s1,8(sp)
    80201a24:	1000                	addi	s0,sp,32
    80201a26:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80201a28:	fffff097          	auipc	ra,0xfffff
    80201a2c:	c98080e7          	jalr	-872(ra) # 802006c0 <holding>
    80201a30:	c909                	beqz	a0,80201a42 <wakeup1+0x26>
    panic("wakeup1");
  if(p->chan == p && p->state == SLEEPING) {
    80201a32:	749c                	ld	a5,40(s1)
    80201a34:	00978f63          	beq	a5,s1,80201a52 <wakeup1+0x36>
    p->state = RUNNABLE;
  }
}
    80201a38:	60e2                	ld	ra,24(sp)
    80201a3a:	6442                	ld	s0,16(sp)
    80201a3c:	64a2                	ld	s1,8(sp)
    80201a3e:	6105                	addi	sp,sp,32
    80201a40:	8082                	ret
    panic("wakeup1");
    80201a42:	00009517          	auipc	a0,0x9
    80201a46:	b1650513          	addi	a0,a0,-1258 # 8020a558 <etext+0x558>
    80201a4a:	ffffe097          	auipc	ra,0xffffe
    80201a4e:	6fa080e7          	jalr	1786(ra) # 80200144 <panic>
  if(p->chan == p && p->state == SLEEPING) {
    80201a52:	4c98                	lw	a4,24(s1)
    80201a54:	4785                	li	a5,1
    80201a56:	fef711e3          	bne	a4,a5,80201a38 <wakeup1+0x1c>
    p->state = RUNNABLE;
    80201a5a:	4789                	li	a5,2
    80201a5c:	cc9c                	sw	a5,24(s1)
}
    80201a5e:	bfe9                	j	80201a38 <wakeup1+0x1c>

0000000080201a60 <reg_info>:
void reg_info(void) {
    80201a60:	1141                	addi	sp,sp,-16
    80201a62:	e406                	sd	ra,8(sp)
    80201a64:	e022                	sd	s0,0(sp)
    80201a66:	0800                	addi	s0,sp,16
  printf("register info: {\n");
    80201a68:	00009517          	auipc	a0,0x9
    80201a6c:	af850513          	addi	a0,a0,-1288 # 8020a560 <etext+0x560>
    80201a70:	ffffe097          	auipc	ra,0xffffe
    80201a74:	71e080e7          	jalr	1822(ra) # 8020018e <printf>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80201a78:	100025f3          	csrr	a1,sstatus
  printf("sstatus: %p\n", r_sstatus());
    80201a7c:	00009517          	auipc	a0,0x9
    80201a80:	afc50513          	addi	a0,a0,-1284 # 8020a578 <etext+0x578>
    80201a84:	ffffe097          	auipc	ra,0xffffe
    80201a88:	70a080e7          	jalr	1802(ra) # 8020018e <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    80201a8c:	144025f3          	csrr	a1,sip
  printf("sip: %p\n", r_sip());
    80201a90:	00009517          	auipc	a0,0x9
    80201a94:	af850513          	addi	a0,a0,-1288 # 8020a588 <etext+0x588>
    80201a98:	ffffe097          	auipc	ra,0xffffe
    80201a9c:	6f6080e7          	jalr	1782(ra) # 8020018e <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    80201aa0:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    80201aa4:	00009517          	auipc	a0,0x9
    80201aa8:	af450513          	addi	a0,a0,-1292 # 8020a598 <etext+0x598>
    80201aac:	ffffe097          	auipc	ra,0xffffe
    80201ab0:	6e2080e7          	jalr	1762(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80201ab4:	141025f3          	csrr	a1,sepc
  printf("sepc: %p\n", r_sepc());
    80201ab8:	00009517          	auipc	a0,0x9
    80201abc:	af050513          	addi	a0,a0,-1296 # 8020a5a8 <etext+0x5a8>
    80201ac0:	ffffe097          	auipc	ra,0xffffe
    80201ac4:	6ce080e7          	jalr	1742(ra) # 8020018e <printf>
  asm volatile("csrr %0, stvec" : "=r" (x) );
    80201ac8:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80201acc:	00009517          	auipc	a0,0x9
    80201ad0:	aec50513          	addi	a0,a0,-1300 # 8020a5b8 <etext+0x5b8>
    80201ad4:	ffffe097          	auipc	ra,0xffffe
    80201ad8:	6ba080e7          	jalr	1722(ra) # 8020018e <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80201adc:	180025f3          	csrr	a1,satp
  printf("satp: %p\n", r_satp());
    80201ae0:	00009517          	auipc	a0,0x9
    80201ae4:	ae850513          	addi	a0,a0,-1304 # 8020a5c8 <etext+0x5c8>
    80201ae8:	ffffe097          	auipc	ra,0xffffe
    80201aec:	6a6080e7          	jalr	1702(ra) # 8020018e <printf>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80201af0:	142025f3          	csrr	a1,scause
  printf("scause: %p\n", r_scause());
    80201af4:	00009517          	auipc	a0,0x9
    80201af8:	ae450513          	addi	a0,a0,-1308 # 8020a5d8 <etext+0x5d8>
    80201afc:	ffffe097          	auipc	ra,0xffffe
    80201b00:	692080e7          	jalr	1682(ra) # 8020018e <printf>
  asm volatile("csrr %0, stval" : "=r" (x) );
    80201b04:	143025f3          	csrr	a1,stval
  printf("stval: %p\n", r_stval());
    80201b08:	00009517          	auipc	a0,0x9
    80201b0c:	ae050513          	addi	a0,a0,-1312 # 8020a5e8 <etext+0x5e8>
    80201b10:	ffffe097          	auipc	ra,0xffffe
    80201b14:	67e080e7          	jalr	1662(ra) # 8020018e <printf>
  asm volatile("mv %0, sp" : "=r" (x) );
    80201b18:	858a                	mv	a1,sp
  printf("sp: %p\n", r_sp());
    80201b1a:	00009517          	auipc	a0,0x9
    80201b1e:	ade50513          	addi	a0,a0,-1314 # 8020a5f8 <etext+0x5f8>
    80201b22:	ffffe097          	auipc	ra,0xffffe
    80201b26:	66c080e7          	jalr	1644(ra) # 8020018e <printf>
  asm volatile("mv %0, tp" : "=r" (x) );
    80201b2a:	8592                	mv	a1,tp
  printf("tp: %p\n", r_tp());
    80201b2c:	00009517          	auipc	a0,0x9
    80201b30:	ad450513          	addi	a0,a0,-1324 # 8020a600 <etext+0x600>
    80201b34:	ffffe097          	auipc	ra,0xffffe
    80201b38:	65a080e7          	jalr	1626(ra) # 8020018e <printf>
  asm volatile("mv %0, ra" : "=r" (x) );
    80201b3c:	8586                	mv	a1,ra
  printf("ra: %p\n", r_ra());
    80201b3e:	00009517          	auipc	a0,0x9
    80201b42:	aca50513          	addi	a0,a0,-1334 # 8020a608 <etext+0x608>
    80201b46:	ffffe097          	auipc	ra,0xffffe
    80201b4a:	648080e7          	jalr	1608(ra) # 8020018e <printf>
  printf("}\n");
    80201b4e:	00009517          	auipc	a0,0x9
    80201b52:	ac250513          	addi	a0,a0,-1342 # 8020a610 <etext+0x610>
    80201b56:	ffffe097          	auipc	ra,0xffffe
    80201b5a:	638080e7          	jalr	1592(ra) # 8020018e <printf>
}
    80201b5e:	60a2                	ld	ra,8(sp)
    80201b60:	6402                	ld	s0,0(sp)
    80201b62:	0141                	addi	sp,sp,16
    80201b64:	8082                	ret

0000000080201b66 <procinit>:
{
    80201b66:	7179                	addi	sp,sp,-48
    80201b68:	f406                	sd	ra,40(sp)
    80201b6a:	f022                	sd	s0,32(sp)
    80201b6c:	ec26                	sd	s1,24(sp)
    80201b6e:	e84a                	sd	s2,16(sp)
    80201b70:	e44e                	sd	s3,8(sp)
    80201b72:	1800                	addi	s0,sp,48
  initlock(&pid_lock, "nextpid");
    80201b74:	00009597          	auipc	a1,0x9
    80201b78:	aa458593          	addi	a1,a1,-1372 # 8020a618 <etext+0x618>
    80201b7c:	00017517          	auipc	a0,0x17
    80201b80:	4e450513          	addi	a0,a0,1252 # 80219060 <pid_lock>
    80201b84:	fffff097          	auipc	ra,0xfffff
    80201b88:	b26080e7          	jalr	-1242(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b8c:	00017497          	auipc	s1,0x17
    80201b90:	5f448493          	addi	s1,s1,1524 # 80219180 <proc>
      initlock(&p->lock, "proc");
    80201b94:	00009997          	auipc	s3,0x9
    80201b98:	a8c98993          	addi	s3,s3,-1396 # 8020a620 <etext+0x620>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201b9c:	00025917          	auipc	s2,0x25
    80201ba0:	55490913          	addi	s2,s2,1364 # 802270f0 <bcache>
      initlock(&p->lock, "proc");
    80201ba4:	85ce                	mv	a1,s3
    80201ba6:	8526                	mv	a0,s1
    80201ba8:	fffff097          	auipc	ra,0xfffff
    80201bac:	b02080e7          	jalr	-1278(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201bb0:	47848493          	addi	s1,s1,1144
    80201bb4:	ff2498e3          	bne	s1,s2,80201ba4 <procinit+0x3e>
  memset(cpus, 0, sizeof(cpus));
    80201bb8:	10000613          	li	a2,256
    80201bbc:	4581                	li	a1,0
    80201bbe:	00017517          	auipc	a0,0x17
    80201bc2:	4ba50513          	addi	a0,a0,1210 # 80219078 <cpus>
    80201bc6:	fffff097          	auipc	ra,0xfffff
    80201bca:	bc4080e7          	jalr	-1084(ra) # 8020078a <memset>
}
    80201bce:	70a2                	ld	ra,40(sp)
    80201bd0:	7402                	ld	s0,32(sp)
    80201bd2:	64e2                	ld	s1,24(sp)
    80201bd4:	6942                	ld	s2,16(sp)
    80201bd6:	69a2                	ld	s3,8(sp)
    80201bd8:	6145                	addi	sp,sp,48
    80201bda:	8082                	ret

0000000080201bdc <cpuid>:
{
    80201bdc:	1141                	addi	sp,sp,-16
    80201bde:	e422                	sd	s0,8(sp)
    80201be0:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    80201be2:	8512                	mv	a0,tp
}
    80201be4:	2501                	sext.w	a0,a0
    80201be6:	6422                	ld	s0,8(sp)
    80201be8:	0141                	addi	sp,sp,16
    80201bea:	8082                	ret

0000000080201bec <mycpu>:
mycpu(void) {
    80201bec:	1141                	addi	sp,sp,-16
    80201bee:	e422                	sd	s0,8(sp)
    80201bf0:	0800                	addi	s0,sp,16
    80201bf2:	8792                	mv	a5,tp
  struct cpu *c = &cpus[id];
    80201bf4:	2781                	sext.w	a5,a5
    80201bf6:	079e                	slli	a5,a5,0x7
}
    80201bf8:	00017517          	auipc	a0,0x17
    80201bfc:	48050513          	addi	a0,a0,1152 # 80219078 <cpus>
    80201c00:	953e                	add	a0,a0,a5
    80201c02:	6422                	ld	s0,8(sp)
    80201c04:	0141                	addi	sp,sp,16
    80201c06:	8082                	ret

0000000080201c08 <myproc>:
myproc(void) {
    80201c08:	1101                	addi	sp,sp,-32
    80201c0a:	ec06                	sd	ra,24(sp)
    80201c0c:	e822                	sd	s0,16(sp)
    80201c0e:	e426                	sd	s1,8(sp)
    80201c10:	1000                	addi	s0,sp,32
  push_off();
    80201c12:	fffff097          	auipc	ra,0xfffff
    80201c16:	9ec080e7          	jalr	-1556(ra) # 802005fe <push_off>
    80201c1a:	8792                	mv	a5,tp
  struct proc *p = c->proc;
    80201c1c:	2781                	sext.w	a5,a5
    80201c1e:	079e                	slli	a5,a5,0x7
    80201c20:	00017717          	auipc	a4,0x17
    80201c24:	44070713          	addi	a4,a4,1088 # 80219060 <pid_lock>
    80201c28:	97ba                	add	a5,a5,a4
    80201c2a:	6f84                	ld	s1,24(a5)
  pop_off();
    80201c2c:	fffff097          	auipc	ra,0xfffff
    80201c30:	a1e080e7          	jalr	-1506(ra) # 8020064a <pop_off>
}
    80201c34:	8526                	mv	a0,s1
    80201c36:	60e2                	ld	ra,24(sp)
    80201c38:	6442                	ld	s0,16(sp)
    80201c3a:	64a2                	ld	s1,8(sp)
    80201c3c:	6105                	addi	sp,sp,32
    80201c3e:	8082                	ret

0000000080201c40 <forkret>:
{
    80201c40:	1101                	addi	sp,sp,-32
    80201c42:	ec06                	sd	ra,24(sp)
    80201c44:	e822                	sd	s0,16(sp)
    80201c46:	1000                	addi	s0,sp,32
  release(&myproc()->lock);
    80201c48:	00000097          	auipc	ra,0x0
    80201c4c:	fc0080e7          	jalr	-64(ra) # 80201c08 <myproc>
    80201c50:	fffff097          	auipc	ra,0xfffff
    80201c54:	af2080e7          	jalr	-1294(ra) # 80200742 <release>
  if (first) {
    80201c58:	0000d797          	auipc	a5,0xd
    80201c5c:	3a87a783          	lw	a5,936(a5) # 8020f000 <first.1>
    80201c60:	eb89                	bnez	a5,80201c72 <forkret+0x32>
  usertrapret();
    80201c62:	00001097          	auipc	ra,0x1
    80201c66:	e36080e7          	jalr	-458(ra) # 80202a98 <usertrapret>
}
    80201c6a:	60e2                	ld	ra,24(sp)
    80201c6c:	6442                	ld	s0,16(sp)
    80201c6e:	6105                	addi	sp,sp,32
    80201c70:	8082                	ret
    80201c72:	e426                	sd	s1,8(sp)
    first = 0;
    80201c74:	0000d797          	auipc	a5,0xd
    80201c78:	3807a623          	sw	zero,908(a5) # 8020f000 <first.1>
    fat32_init();
    80201c7c:	00005097          	auipc	ra,0x5
    80201c80:	994080e7          	jalr	-1644(ra) # 80206610 <fat32_init>
    myproc()->cwd = ename("/");
    80201c84:	00000097          	auipc	ra,0x0
    80201c88:	f84080e7          	jalr	-124(ra) # 80201c08 <myproc>
    80201c8c:	84aa                	mv	s1,a0
    80201c8e:	00009517          	auipc	a0,0x9
    80201c92:	99a50513          	addi	a0,a0,-1638 # 8020a628 <etext+0x628>
    80201c96:	00006097          	auipc	ra,0x6
    80201c9a:	ca0080e7          	jalr	-864(ra) # 80207936 <ename>
    80201c9e:	14a4bc23          	sd	a0,344(s1)
    80201ca2:	64a2                	ld	s1,8(sp)
    80201ca4:	bf7d                	j	80201c62 <forkret+0x22>

0000000080201ca6 <allocpid>:
allocpid() {
    80201ca6:	1101                	addi	sp,sp,-32
    80201ca8:	ec06                	sd	ra,24(sp)
    80201caa:	e822                	sd	s0,16(sp)
    80201cac:	e426                	sd	s1,8(sp)
    80201cae:	e04a                	sd	s2,0(sp)
    80201cb0:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80201cb2:	00017917          	auipc	s2,0x17
    80201cb6:	3ae90913          	addi	s2,s2,942 # 80219060 <pid_lock>
    80201cba:	854a                	mv	a0,s2
    80201cbc:	fffff097          	auipc	ra,0xfffff
    80201cc0:	a32080e7          	jalr	-1486(ra) # 802006ee <acquire>
  pid = nextpid;
    80201cc4:	0000d797          	auipc	a5,0xd
    80201cc8:	33c78793          	addi	a5,a5,828 # 8020f000 <first.1>
    80201ccc:	43c4                	lw	s1,4(a5)
  nextpid = nextpid + 1;
    80201cce:	0014871b          	addiw	a4,s1,1
    80201cd2:	c3d8                	sw	a4,4(a5)
  release(&pid_lock);
    80201cd4:	854a                	mv	a0,s2
    80201cd6:	fffff097          	auipc	ra,0xfffff
    80201cda:	a6c080e7          	jalr	-1428(ra) # 80200742 <release>
}
    80201cde:	8526                	mv	a0,s1
    80201ce0:	60e2                	ld	ra,24(sp)
    80201ce2:	6442                	ld	s0,16(sp)
    80201ce4:	64a2                	ld	s1,8(sp)
    80201ce6:	6902                	ld	s2,0(sp)
    80201ce8:	6105                	addi	sp,sp,32
    80201cea:	8082                	ret

0000000080201cec <proc_pagetable>:
{
    80201cec:	1101                	addi	sp,sp,-32
    80201cee:	ec06                	sd	ra,24(sp)
    80201cf0:	e822                	sd	s0,16(sp)
    80201cf2:	e426                	sd	s1,8(sp)
    80201cf4:	e04a                	sd	s2,0(sp)
    80201cf6:	1000                	addi	s0,sp,32
    80201cf8:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80201cfa:	fffff097          	auipc	ra,0xfffff
    80201cfe:	232080e7          	jalr	562(ra) # 80200f2c <uvmcreate>
    80201d02:	84aa                	mv	s1,a0
  if(pagetable == 0)
    80201d04:	c121                	beqz	a0,80201d44 <proc_pagetable+0x58>
  if(mappages(pagetable, TRAMPOLINE, PGSIZE,
    80201d06:	4729                	li	a4,10
    80201d08:	0000f697          	auipc	a3,0xf
    80201d0c:	1706b683          	ld	a3,368(a3) # 80210e78 <_GLOBAL_OFFSET_TABLE_+0x8>
    80201d10:	6605                	lui	a2,0x1
    80201d12:	040005b7          	lui	a1,0x4000
    80201d16:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d18:	05b2                	slli	a1,a1,0xc
    80201d1a:	fffff097          	auipc	ra,0xfffff
    80201d1e:	f6e080e7          	jalr	-146(ra) # 80200c88 <mappages>
    80201d22:	02054863          	bltz	a0,80201d52 <proc_pagetable+0x66>
  if(mappages(pagetable, TRAPFRAME, PGSIZE,
    80201d26:	4719                	li	a4,6
    80201d28:	06093683          	ld	a3,96(s2)
    80201d2c:	6605                	lui	a2,0x1
    80201d2e:	020005b7          	lui	a1,0x2000
    80201d32:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201d34:	05b6                	slli	a1,a1,0xd
    80201d36:	8526                	mv	a0,s1
    80201d38:	fffff097          	auipc	ra,0xfffff
    80201d3c:	f50080e7          	jalr	-176(ra) # 80200c88 <mappages>
    80201d40:	02054163          	bltz	a0,80201d62 <proc_pagetable+0x76>
}
    80201d44:	8526                	mv	a0,s1
    80201d46:	60e2                	ld	ra,24(sp)
    80201d48:	6442                	ld	s0,16(sp)
    80201d4a:	64a2                	ld	s1,8(sp)
    80201d4c:	6902                	ld	s2,0(sp)
    80201d4e:	6105                	addi	sp,sp,32
    80201d50:	8082                	ret
    uvmfree(pagetable, 0);
    80201d52:	4581                	li	a1,0
    80201d54:	8526                	mv	a0,s1
    80201d56:	fffff097          	auipc	ra,0xfffff
    80201d5a:	46c080e7          	jalr	1132(ra) # 802011c2 <uvmfree>
    return NULL;
    80201d5e:	4481                	li	s1,0
    80201d60:	b7d5                	j	80201d44 <proc_pagetable+0x58>
    vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201d62:	4681                	li	a3,0
    80201d64:	4605                	li	a2,1
    80201d66:	040005b7          	lui	a1,0x4000
    80201d6a:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d6c:	05b2                	slli	a1,a1,0xc
    80201d6e:	8526                	mv	a0,s1
    80201d70:	fffff097          	auipc	ra,0xfffff
    80201d74:	0d2080e7          	jalr	210(ra) # 80200e42 <vmunmap>
    uvmfree(pagetable, 0);
    80201d78:	4581                	li	a1,0
    80201d7a:	8526                	mv	a0,s1
    80201d7c:	fffff097          	auipc	ra,0xfffff
    80201d80:	446080e7          	jalr	1094(ra) # 802011c2 <uvmfree>
    return NULL;
    80201d84:	4481                	li	s1,0
    80201d86:	bf7d                	j	80201d44 <proc_pagetable+0x58>

0000000080201d88 <proc_freepagetable>:
{
    80201d88:	1101                	addi	sp,sp,-32
    80201d8a:	ec06                	sd	ra,24(sp)
    80201d8c:	e822                	sd	s0,16(sp)
    80201d8e:	e426                	sd	s1,8(sp)
    80201d90:	e04a                	sd	s2,0(sp)
    80201d92:	1000                	addi	s0,sp,32
    80201d94:	84aa                	mv	s1,a0
    80201d96:	892e                	mv	s2,a1
  vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201d98:	4681                	li	a3,0
    80201d9a:	4605                	li	a2,1
    80201d9c:	040005b7          	lui	a1,0x4000
    80201da0:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201da2:	05b2                	slli	a1,a1,0xc
    80201da4:	fffff097          	auipc	ra,0xfffff
    80201da8:	09e080e7          	jalr	158(ra) # 80200e42 <vmunmap>
  vmunmap(pagetable, TRAPFRAME, 1, 0);
    80201dac:	4681                	li	a3,0
    80201dae:	4605                	li	a2,1
    80201db0:	020005b7          	lui	a1,0x2000
    80201db4:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201db6:	05b6                	slli	a1,a1,0xd
    80201db8:	8526                	mv	a0,s1
    80201dba:	fffff097          	auipc	ra,0xfffff
    80201dbe:	088080e7          	jalr	136(ra) # 80200e42 <vmunmap>
  uvmfree(pagetable, sz);
    80201dc2:	85ca                	mv	a1,s2
    80201dc4:	8526                	mv	a0,s1
    80201dc6:	fffff097          	auipc	ra,0xfffff
    80201dca:	3fc080e7          	jalr	1020(ra) # 802011c2 <uvmfree>
}
    80201dce:	60e2                	ld	ra,24(sp)
    80201dd0:	6442                	ld	s0,16(sp)
    80201dd2:	64a2                	ld	s1,8(sp)
    80201dd4:	6902                	ld	s2,0(sp)
    80201dd6:	6105                	addi	sp,sp,32
    80201dd8:	8082                	ret

0000000080201dda <freeproc>:
{
    80201dda:	1101                	addi	sp,sp,-32
    80201ddc:	ec06                	sd	ra,24(sp)
    80201dde:	e822                	sd	s0,16(sp)
    80201de0:	e426                	sd	s1,8(sp)
    80201de2:	1000                	addi	s0,sp,32
    80201de4:	84aa                	mv	s1,a0
  if(p->trapframe)
    80201de6:	7128                	ld	a0,96(a0)
    80201de8:	c509                	beqz	a0,80201df2 <freeproc+0x18>
    kfree((void*)p->trapframe);
    80201dea:	ffffe097          	auipc	ra,0xffffe
    80201dee:	67e080e7          	jalr	1662(ra) # 80200468 <kfree>
  p->trapframe = 0;
    80201df2:	0604b023          	sd	zero,96(s1)
  if (p->kpagetable) {
    80201df6:	6ca8                	ld	a0,88(s1)
    80201df8:	c511                	beqz	a0,80201e04 <freeproc+0x2a>
    kvmfree(p->kpagetable, 1);
    80201dfa:	4585                	li	a1,1
    80201dfc:	00000097          	auipc	ra,0x0
    80201e00:	8ca080e7          	jalr	-1846(ra) # 802016c6 <kvmfree>
  p->kpagetable = 0;
    80201e04:	0404bc23          	sd	zero,88(s1)
  if(p->pagetable)
    80201e08:	68a8                	ld	a0,80(s1)
    80201e0a:	c511                	beqz	a0,80201e16 <freeproc+0x3c>
    proc_freepagetable(p->pagetable, p->sz);
    80201e0c:	64ac                	ld	a1,72(s1)
    80201e0e:	00000097          	auipc	ra,0x0
    80201e12:	f7a080e7          	jalr	-134(ra) # 80201d88 <proc_freepagetable>
  p->pagetable = 0;
    80201e16:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80201e1a:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80201e1e:	0204ac23          	sw	zero,56(s1)
  p->parent = 0;
    80201e22:	0204b023          	sd	zero,32(s1)
  p->name[0] = 0;
    80201e26:	16048023          	sb	zero,352(s1)
  p->chan = 0;
    80201e2a:	0204b423          	sd	zero,40(s1)
  p->killed = 0;
    80201e2e:	0204a823          	sw	zero,48(s1)
  p->xstate = 0;
    80201e32:	0204aa23          	sw	zero,52(s1)
  p->state = UNUSED;
    80201e36:	0004ac23          	sw	zero,24(s1)
}
    80201e3a:	60e2                	ld	ra,24(sp)
    80201e3c:	6442                	ld	s0,16(sp)
    80201e3e:	64a2                	ld	s1,8(sp)
    80201e40:	6105                	addi	sp,sp,32
    80201e42:	8082                	ret

0000000080201e44 <allocproc>:
{
    80201e44:	1101                	addi	sp,sp,-32
    80201e46:	ec06                	sd	ra,24(sp)
    80201e48:	e822                	sd	s0,16(sp)
    80201e4a:	e426                	sd	s1,8(sp)
    80201e4c:	e04a                	sd	s2,0(sp)
    80201e4e:	1000                	addi	s0,sp,32
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e50:	00017497          	auipc	s1,0x17
    80201e54:	33048493          	addi	s1,s1,816 # 80219180 <proc>
    80201e58:	00025917          	auipc	s2,0x25
    80201e5c:	29890913          	addi	s2,s2,664 # 802270f0 <bcache>
    acquire(&p->lock);
    80201e60:	8526                	mv	a0,s1
    80201e62:	fffff097          	auipc	ra,0xfffff
    80201e66:	88c080e7          	jalr	-1908(ra) # 802006ee <acquire>
    if(p->state == UNUSED) {
    80201e6a:	4c9c                	lw	a5,24(s1)
    80201e6c:	cf81                	beqz	a5,80201e84 <allocproc+0x40>
      release(&p->lock);
    80201e6e:	8526                	mv	a0,s1
    80201e70:	fffff097          	auipc	ra,0xfffff
    80201e74:	8d2080e7          	jalr	-1838(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e78:	47848493          	addi	s1,s1,1144
    80201e7c:	ff2492e3          	bne	s1,s2,80201e60 <allocproc+0x1c>
  return NULL;
    80201e80:	4481                	li	s1,0
    80201e82:	a895                	j	80201ef6 <allocproc+0xb2>
  p->pid = allocpid();
    80201e84:	00000097          	auipc	ra,0x0
    80201e88:	e22080e7          	jalr	-478(ra) # 80201ca6 <allocpid>
    80201e8c:	dc88                	sw	a0,56(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201e8e:	ffffe097          	auipc	ra,0xffffe
    80201e92:	6f4080e7          	jalr	1780(ra) # 80200582 <kalloc>
    80201e96:	892a                	mv	s2,a0
    80201e98:	f0a8                	sd	a0,96(s1)
    80201e9a:	c52d                	beqz	a0,80201f04 <allocproc+0xc0>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201e9c:	8526                	mv	a0,s1
    80201e9e:	00000097          	auipc	ra,0x0
    80201ea2:	e4e080e7          	jalr	-434(ra) # 80201cec <proc_pagetable>
    80201ea6:	e8a8                	sd	a0,80(s1)
    80201ea8:	c52d                	beqz	a0,80201f12 <allocproc+0xce>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80201eaa:	00000097          	auipc	ra,0x0
    80201eae:	876080e7          	jalr	-1930(ra) # 80201720 <proc_kpagetable>
    80201eb2:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201eb4:	cd39                	beqz	a0,80201f12 <allocproc+0xce>
  p->kstack = VKSTACK;
    80201eb6:	0fb00793          	li	a5,251
    80201eba:	07fa                	slli	a5,a5,0x1e
    80201ebc:	e0bc                	sd	a5,64(s1)
  for (int i = 0; i < NVMA; i++) {
    80201ebe:	17848793          	addi	a5,s1,376
    80201ec2:	47848713          	addi	a4,s1,1144
    p->vmas[i].valid = 0;
    80201ec6:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < NVMA; i++) {
    80201eca:	03078793          	addi	a5,a5,48
    80201ece:	fee79ce3          	bne	a5,a4,80201ec6 <allocproc+0x82>
  memset(&p->context, 0, sizeof(p->context));
    80201ed2:	07000613          	li	a2,112
    80201ed6:	4581                	li	a1,0
    80201ed8:	06848513          	addi	a0,s1,104
    80201edc:	fffff097          	auipc	ra,0xfffff
    80201ee0:	8ae080e7          	jalr	-1874(ra) # 8020078a <memset>
  p->context.ra = (uint64)forkret;
    80201ee4:	00000797          	auipc	a5,0x0
    80201ee8:	d5c78793          	addi	a5,a5,-676 # 80201c40 <forkret>
    80201eec:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    80201eee:	60bc                	ld	a5,64(s1)
    80201ef0:	6705                	lui	a4,0x1
    80201ef2:	97ba                	add	a5,a5,a4
    80201ef4:	f8bc                	sd	a5,112(s1)
}
    80201ef6:	8526                	mv	a0,s1
    80201ef8:	60e2                	ld	ra,24(sp)
    80201efa:	6442                	ld	s0,16(sp)
    80201efc:	64a2                	ld	s1,8(sp)
    80201efe:	6902                	ld	s2,0(sp)
    80201f00:	6105                	addi	sp,sp,32
    80201f02:	8082                	ret
    release(&p->lock);
    80201f04:	8526                	mv	a0,s1
    80201f06:	fffff097          	auipc	ra,0xfffff
    80201f0a:	83c080e7          	jalr	-1988(ra) # 80200742 <release>
    return NULL;
    80201f0e:	84ca                	mv	s1,s2
    80201f10:	b7dd                	j	80201ef6 <allocproc+0xb2>
    freeproc(p);
    80201f12:	8526                	mv	a0,s1
    80201f14:	00000097          	auipc	ra,0x0
    80201f18:	ec6080e7          	jalr	-314(ra) # 80201dda <freeproc>
    release(&p->lock);
    80201f1c:	8526                	mv	a0,s1
    80201f1e:	fffff097          	auipc	ra,0xfffff
    80201f22:	824080e7          	jalr	-2012(ra) # 80200742 <release>
    return NULL;
    80201f26:	4481                	li	s1,0
    80201f28:	b7f9                	j	80201ef6 <allocproc+0xb2>

0000000080201f2a <userinit>:
{
    80201f2a:	1101                	addi	sp,sp,-32
    80201f2c:	ec06                	sd	ra,24(sp)
    80201f2e:	e822                	sd	s0,16(sp)
    80201f30:	e426                	sd	s1,8(sp)
    80201f32:	e04a                	sd	s2,0(sp)
    80201f34:	1000                	addi	s0,sp,32
  p = allocproc();
    80201f36:	00000097          	auipc	ra,0x0
    80201f3a:	f0e080e7          	jalr	-242(ra) # 80201e44 <allocproc>
    80201f3e:	84aa                	mv	s1,a0
  initproc = p;
    80201f40:	00017797          	auipc	a5,0x17
    80201f44:	22a7bc23          	sd	a0,568(a5) # 80219178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201f48:	6905                	lui	s2,0x1
    80201f4a:	6685                	lui	a3,0x1
    80201f4c:	f0868693          	addi	a3,a3,-248 # f08 <_entry-0x801ff0f8>
    80201f50:	0000d617          	auipc	a2,0xd
    80201f54:	0b860613          	addi	a2,a2,184 # 8020f008 <initcode>
    80201f58:	6d2c                	ld	a1,88(a0)
    80201f5a:	6928                	ld	a0,80(a0)
    80201f5c:	fffff097          	auipc	ra,0xfffff
    80201f60:	ffe080e7          	jalr	-2(ra) # 80200f5a <uvminit>
  p->sz = PGSIZE;
    80201f64:	0524b423          	sd	s2,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201f68:	70bc                	ld	a5,96(s1)
    80201f6a:	0007bc23          	sd	zero,24(a5)
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201f6e:	70bc                	ld	a5,96(s1)
    80201f70:	0327b823          	sd	s2,48(a5)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201f74:	4641                	li	a2,16
    80201f76:	00008597          	auipc	a1,0x8
    80201f7a:	6ba58593          	addi	a1,a1,1722 # 8020a630 <etext+0x630>
    80201f7e:	16048513          	addi	a0,s1,352
    80201f82:	fffff097          	auipc	ra,0xfffff
    80201f86:	952080e7          	jalr	-1710(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    80201f8a:	4789                	li	a5,2
    80201f8c:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201f8e:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    80201f92:	8526                	mv	a0,s1
    80201f94:	ffffe097          	auipc	ra,0xffffe
    80201f98:	7ae080e7          	jalr	1966(ra) # 80200742 <release>
}
    80201f9c:	60e2                	ld	ra,24(sp)
    80201f9e:	6442                	ld	s0,16(sp)
    80201fa0:	64a2                	ld	s1,8(sp)
    80201fa2:	6902                	ld	s2,0(sp)
    80201fa4:	6105                	addi	sp,sp,32
    80201fa6:	8082                	ret

0000000080201fa8 <growproc>:
{
    80201fa8:	1101                	addi	sp,sp,-32
    80201faa:	ec06                	sd	ra,24(sp)
    80201fac:	e822                	sd	s0,16(sp)
    80201fae:	e426                	sd	s1,8(sp)
    80201fb0:	e04a                	sd	s2,0(sp)
    80201fb2:	1000                	addi	s0,sp,32
    80201fb4:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201fb6:	00000097          	auipc	ra,0x0
    80201fba:	c52080e7          	jalr	-942(ra) # 80201c08 <myproc>
    80201fbe:	892a                	mv	s2,a0
  sz = p->sz;
    80201fc0:	6530                	ld	a2,72(a0)
    80201fc2:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201fc6:	00904f63          	bgtz	s1,80201fe4 <growproc+0x3c>
  } else if(n < 0){
    80201fca:	0204ce63          	bltz	s1,80202006 <growproc+0x5e>
  p->sz = sz;
    80201fce:	1782                	slli	a5,a5,0x20
    80201fd0:	9381                	srli	a5,a5,0x20
    80201fd2:	04f93423          	sd	a5,72(s2) # 1048 <_entry-0x801fefb8>
  return 0;
    80201fd6:	4501                	li	a0,0
}
    80201fd8:	60e2                	ld	ra,24(sp)
    80201fda:	6442                	ld	s0,16(sp)
    80201fdc:	64a2                	ld	s1,8(sp)
    80201fde:	6902                	ld	s2,0(sp)
    80201fe0:	6105                	addi	sp,sp,32
    80201fe2:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201fe4:	00f486bb          	addw	a3,s1,a5
    80201fe8:	1682                	slli	a3,a3,0x20
    80201fea:	9281                	srli	a3,a3,0x20
    80201fec:	1602                	slli	a2,a2,0x20
    80201fee:	9201                	srli	a2,a2,0x20
    80201ff0:	6d2c                	ld	a1,88(a0)
    80201ff2:	6928                	ld	a0,80(a0)
    80201ff4:	fffff097          	auipc	ra,0xfffff
    80201ff8:	060080e7          	jalr	96(ra) # 80201054 <uvmalloc>
    80201ffc:	0005079b          	sext.w	a5,a0
    80202000:	f7f9                	bnez	a5,80201fce <growproc+0x26>
      return -1;
    80202002:	557d                	li	a0,-1
    80202004:	bfd1                	j	80201fd8 <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    80202006:	00f486bb          	addw	a3,s1,a5
    8020200a:	1682                	slli	a3,a3,0x20
    8020200c:	9281                	srli	a3,a3,0x20
    8020200e:	1602                	slli	a2,a2,0x20
    80202010:	9201                	srli	a2,a2,0x20
    80202012:	6d2c                	ld	a1,88(a0)
    80202014:	6928                	ld	a0,80(a0)
    80202016:	fffff097          	auipc	ra,0xfffff
    8020201a:	fce080e7          	jalr	-50(ra) # 80200fe4 <uvmdealloc>
    8020201e:	0005079b          	sext.w	a5,a0
    80202022:	b775                	j	80201fce <growproc+0x26>

0000000080202024 <clone>:
{
    80202024:	7139                	addi	sp,sp,-64
    80202026:	fc06                	sd	ra,56(sp)
    80202028:	f822                	sd	s0,48(sp)
    8020202a:	f426                	sd	s1,40(sp)
    8020202c:	e852                	sd	s4,16(sp)
    8020202e:	0080                	addi	s0,sp,64
    80202030:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80202032:	00000097          	auipc	ra,0x0
    80202036:	bd6080e7          	jalr	-1066(ra) # 80201c08 <myproc>
    8020203a:	8a2a                	mv	s4,a0
  if((np = allocproc()) == 0){
    8020203c:	00000097          	auipc	ra,0x0
    80202040:	e08080e7          	jalr	-504(ra) # 80201e44 <allocproc>
    80202044:	16050163          	beqz	a0,802021a6 <clone+0x182>
    80202048:	ec4e                	sd	s3,24(sp)
    8020204a:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    8020204c:	048a3683          	ld	a3,72(s4)
    80202050:	6d30                	ld	a2,88(a0)
    80202052:	692c                	ld	a1,80(a0)
    80202054:	050a3503          	ld	a0,80(s4)
    80202058:	fffff097          	auipc	ra,0xfffff
    8020205c:	1a4080e7          	jalr	420(ra) # 802011fc <uvmcopy>
    80202060:	06054063          	bltz	a0,802020c0 <clone+0x9c>
    80202064:	f04a                	sd	s2,32(sp)
    80202066:	e456                	sd	s5,8(sp)
  np->sz = p->sz;
    80202068:	048a3783          	ld	a5,72(s4)
    8020206c:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    80202070:	060a3683          	ld	a3,96(s4)
    80202074:	87b6                	mv	a5,a3
    80202076:	0609b703          	ld	a4,96(s3)
    8020207a:	12068693          	addi	a3,a3,288
    8020207e:	0007b883          	ld	a7,0(a5)
    80202082:	0087b803          	ld	a6,8(a5)
    80202086:	6b88                	ld	a0,16(a5)
    80202088:	6f90                	ld	a2,24(a5)
    8020208a:	01173023          	sd	a7,0(a4) # 1000 <_entry-0x801ff000>
    8020208e:	01073423          	sd	a6,8(a4)
    80202092:	eb08                	sd	a0,16(a4)
    80202094:	ef10                	sd	a2,24(a4)
    80202096:	02078793          	addi	a5,a5,32
    8020209a:	02070713          	addi	a4,a4,32
    8020209e:	fed790e3          	bne	a5,a3,8020207e <clone+0x5a>
  np->trapframe->a0 = 0;
    802020a2:	0609b783          	ld	a5,96(s3)
    802020a6:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    802020aa:	c481                	beqz	s1,802020b2 <clone+0x8e>
    np->trapframe->sp = stack;
    802020ac:	0609b783          	ld	a5,96(s3)
    802020b0:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    802020b2:	0d8a0493          	addi	s1,s4,216
    802020b6:	0d898913          	addi	s2,s3,216
    802020ba:	158a0a93          	addi	s5,s4,344
    802020be:	a015                	j	802020e2 <clone+0xbe>
    freeproc(np);
    802020c0:	854e                	mv	a0,s3
    802020c2:	00000097          	auipc	ra,0x0
    802020c6:	d18080e7          	jalr	-744(ra) # 80201dda <freeproc>
    release(&np->lock);
    802020ca:	854e                	mv	a0,s3
    802020cc:	ffffe097          	auipc	ra,0xffffe
    802020d0:	676080e7          	jalr	1654(ra) # 80200742 <release>
    return -1;
    802020d4:	54fd                	li	s1,-1
    802020d6:	69e2                	ld	s3,24(sp)
    802020d8:	a0c1                	j	80202198 <clone+0x174>
  for(int i = 0; i < NOFILE; i++)
    802020da:	04a1                	addi	s1,s1,8
    802020dc:	0921                	addi	s2,s2,8
    802020de:	01548b63          	beq	s1,s5,802020f4 <clone+0xd0>
    if(p->ofile[i])
    802020e2:	6088                	ld	a0,0(s1)
    802020e4:	d97d                	beqz	a0,802020da <clone+0xb6>
      np->ofile[i] = filedup(p->ofile[i]);
    802020e6:	00002097          	auipc	ra,0x2
    802020ea:	112080e7          	jalr	274(ra) # 802041f8 <filedup>
    802020ee:	00a93023          	sd	a0,0(s2)
    802020f2:	b7e5                	j	802020da <clone+0xb6>
  np->cwd = edup(p->cwd);
    802020f4:	158a3503          	ld	a0,344(s4)
    802020f8:	00005097          	auipc	ra,0x5
    802020fc:	dba080e7          	jalr	-582(ra) # 80206eb2 <edup>
    80202100:	14a9bc23          	sd	a0,344(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80202104:	4641                	li	a2,16
    80202106:	160a0593          	addi	a1,s4,352
    8020210a:	16098513          	addi	a0,s3,352
    8020210e:	ffffe097          	auipc	ra,0xffffe
    80202112:	7c6080e7          	jalr	1990(ra) # 802008d4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    80202116:	178a0913          	addi	s2,s4,376
    8020211a:	17898493          	addi	s1,s3,376
    8020211e:	47898a93          	addi	s5,s3,1144
    80202122:	a039                	j	80202130 <clone+0x10c>
    80202124:	03090913          	addi	s2,s2,48
    80202128:	03048493          	addi	s1,s1,48
    8020212c:	03548d63          	beq	s1,s5,80202166 <clone+0x142>
    if (p->vmas[i].valid) {
    80202130:	00092783          	lw	a5,0(s2)
    80202134:	dbe5                	beqz	a5,80202124 <clone+0x100>
      np->vmas[i] = p->vmas[i];
    80202136:	00093583          	ld	a1,0(s2)
    8020213a:	00893603          	ld	a2,8(s2)
    8020213e:	01093683          	ld	a3,16(s2)
    80202142:	01893703          	ld	a4,24(s2)
    80202146:	02093503          	ld	a0,32(s2)
    8020214a:	02893783          	ld	a5,40(s2)
    8020214e:	e08c                	sd	a1,0(s1)
    80202150:	e490                	sd	a2,8(s1)
    80202152:	e894                	sd	a3,16(s1)
    80202154:	ec98                	sd	a4,24(s1)
    80202156:	f088                	sd	a0,32(s1)
    80202158:	f49c                	sd	a5,40(s1)
      if (np->vmas[i].vm_file) {
    8020215a:	d569                	beqz	a0,80202124 <clone+0x100>
        filedup(np->vmas[i].vm_file);
    8020215c:	00002097          	auipc	ra,0x2
    80202160:	09c080e7          	jalr	156(ra) # 802041f8 <filedup>
    80202164:	b7c1                	j	80202124 <clone+0x100>
  pid = np->pid;
    80202166:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    8020216a:	854e                	mv	a0,s3
    8020216c:	ffffe097          	auipc	ra,0xffffe
    80202170:	5d6080e7          	jalr	1494(ra) # 80200742 <release>
  np->parent = p;
    80202174:	0349b023          	sd	s4,32(s3)
  acquire(&np->lock);
    80202178:	854e                	mv	a0,s3
    8020217a:	ffffe097          	auipc	ra,0xffffe
    8020217e:	574080e7          	jalr	1396(ra) # 802006ee <acquire>
  np->state = RUNNABLE;
    80202182:	4789                	li	a5,2
    80202184:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    80202188:	854e                	mv	a0,s3
    8020218a:	ffffe097          	auipc	ra,0xffffe
    8020218e:	5b8080e7          	jalr	1464(ra) # 80200742 <release>
  return pid;
    80202192:	7902                	ld	s2,32(sp)
    80202194:	69e2                	ld	s3,24(sp)
    80202196:	6aa2                	ld	s5,8(sp)
}
    80202198:	8526                	mv	a0,s1
    8020219a:	70e2                	ld	ra,56(sp)
    8020219c:	7442                	ld	s0,48(sp)
    8020219e:	74a2                	ld	s1,40(sp)
    802021a0:	6a42                	ld	s4,16(sp)
    802021a2:	6121                	addi	sp,sp,64
    802021a4:	8082                	ret
    return -1;
    802021a6:	54fd                	li	s1,-1
    802021a8:	bfc5                	j	80202198 <clone+0x174>

00000000802021aa <reparent>:
{
    802021aa:	7179                	addi	sp,sp,-48
    802021ac:	f406                	sd	ra,40(sp)
    802021ae:	f022                	sd	s0,32(sp)
    802021b0:	ec26                	sd	s1,24(sp)
    802021b2:	e84a                	sd	s2,16(sp)
    802021b4:	e44e                	sd	s3,8(sp)
    802021b6:	e052                	sd	s4,0(sp)
    802021b8:	1800                	addi	s0,sp,48
    802021ba:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021bc:	00017497          	auipc	s1,0x17
    802021c0:	fc448493          	addi	s1,s1,-60 # 80219180 <proc>
      pp->parent = initproc;
    802021c4:	00017a17          	auipc	s4,0x17
    802021c8:	e9ca0a13          	addi	s4,s4,-356 # 80219060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021cc:	00025997          	auipc	s3,0x25
    802021d0:	f2498993          	addi	s3,s3,-220 # 802270f0 <bcache>
    802021d4:	a029                	j	802021de <reparent+0x34>
    802021d6:	47848493          	addi	s1,s1,1144
    802021da:	03348363          	beq	s1,s3,80202200 <reparent+0x56>
    if(pp->parent == p){
    802021de:	709c                	ld	a5,32(s1)
    802021e0:	ff279be3          	bne	a5,s2,802021d6 <reparent+0x2c>
      acquire(&pp->lock);
    802021e4:	8526                	mv	a0,s1
    802021e6:	ffffe097          	auipc	ra,0xffffe
    802021ea:	508080e7          	jalr	1288(ra) # 802006ee <acquire>
      pp->parent = initproc;
    802021ee:	118a3783          	ld	a5,280(s4)
    802021f2:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    802021f4:	8526                	mv	a0,s1
    802021f6:	ffffe097          	auipc	ra,0xffffe
    802021fa:	54c080e7          	jalr	1356(ra) # 80200742 <release>
    802021fe:	bfe1                	j	802021d6 <reparent+0x2c>
}
    80202200:	70a2                	ld	ra,40(sp)
    80202202:	7402                	ld	s0,32(sp)
    80202204:	64e2                	ld	s1,24(sp)
    80202206:	6942                	ld	s2,16(sp)
    80202208:	69a2                	ld	s3,8(sp)
    8020220a:	6a02                	ld	s4,0(sp)
    8020220c:	6145                	addi	sp,sp,48
    8020220e:	8082                	ret

0000000080202210 <scheduler>:
{
    80202210:	715d                	addi	sp,sp,-80
    80202212:	e486                	sd	ra,72(sp)
    80202214:	e0a2                	sd	s0,64(sp)
    80202216:	fc26                	sd	s1,56(sp)
    80202218:	f84a                	sd	s2,48(sp)
    8020221a:	f44e                	sd	s3,40(sp)
    8020221c:	f052                	sd	s4,32(sp)
    8020221e:	ec56                	sd	s5,24(sp)
    80202220:	e85a                	sd	s6,16(sp)
    80202222:	e45e                	sd	s7,8(sp)
    80202224:	e062                	sd	s8,0(sp)
    80202226:	0880                	addi	s0,sp,80
    80202228:	8792                	mv	a5,tp
  int id = r_tp();
    8020222a:	2781                	sext.w	a5,a5
  c->proc = 0;
    8020222c:	00779b13          	slli	s6,a5,0x7
    80202230:	00017717          	auipc	a4,0x17
    80202234:	e3070713          	addi	a4,a4,-464 # 80219060 <pid_lock>
    80202238:	975a                	add	a4,a4,s6
    8020223a:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    8020223e:	00017717          	auipc	a4,0x17
    80202242:	e4270713          	addi	a4,a4,-446 # 80219080 <cpus+0x8>
    80202246:	9b3a                	add	s6,s6,a4
        c->proc = p;
    80202248:	079e                	slli	a5,a5,0x7
    8020224a:	00017a97          	auipc	s5,0x17
    8020224e:	e16a8a93          	addi	s5,s5,-490 # 80219060 <pid_lock>
    80202252:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    80202254:	5a7d                	li	s4,-1
    80202256:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    80202258:	0000fb97          	auipc	s7,0xf
    8020225c:	c60bbb83          	ld	s7,-928(s7) # 80210eb8 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202260:	a8a5                	j	802022d8 <scheduler+0xc8>
      release(&p->lock);
    80202262:	8526                	mv	a0,s1
    80202264:	ffffe097          	auipc	ra,0xffffe
    80202268:	4de080e7          	jalr	1246(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++) {
    8020226c:	47848493          	addi	s1,s1,1144
    80202270:	05248a63          	beq	s1,s2,802022c4 <scheduler+0xb4>
      acquire(&p->lock);
    80202274:	8526                	mv	a0,s1
    80202276:	ffffe097          	auipc	ra,0xffffe
    8020227a:	478080e7          	jalr	1144(ra) # 802006ee <acquire>
      if(p->state == RUNNABLE) {
    8020227e:	4c9c                	lw	a5,24(s1)
    80202280:	ff3791e3          	bne	a5,s3,80202262 <scheduler+0x52>
        p->state = RUNNING;
    80202284:	478d                	li	a5,3
    80202286:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    80202288:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    8020228c:	6cbc                	ld	a5,88(s1)
    8020228e:	83b1                	srli	a5,a5,0xc
    80202290:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    80202294:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80202298:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    8020229c:	06848593          	addi	a1,s1,104
    802022a0:	855a                	mv	a0,s6
    802022a2:	00000097          	auipc	ra,0x0
    802022a6:	750080e7          	jalr	1872(ra) # 802029f2 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802022aa:	000bb783          	ld	a5,0(s7)
    802022ae:	83b1                	srli	a5,a5,0xc
    802022b0:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802022b4:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802022b8:	12000073          	sfence.vma
        c->proc = 0;
    802022bc:	000abc23          	sd	zero,24(s5)
        found = 1;
    802022c0:	4c05                	li	s8,1
    802022c2:	b745                	j	80202262 <scheduler+0x52>
    if(found == 0) {
    802022c4:	000c1a63          	bnez	s8,802022d8 <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802022c8:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802022cc:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802022d0:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    802022d4:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802022d8:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802022dc:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802022e0:	10079073          	csrw	sstatus,a5
    int found = 0;
    802022e4:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++) {
    802022e6:	00017497          	auipc	s1,0x17
    802022ea:	e9a48493          	addi	s1,s1,-358 # 80219180 <proc>
      if(p->state == RUNNABLE) {
    802022ee:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++) {
    802022f0:	00025917          	auipc	s2,0x25
    802022f4:	e0090913          	addi	s2,s2,-512 # 802270f0 <bcache>
    802022f8:	bfb5                	j	80202274 <scheduler+0x64>

00000000802022fa <sched>:
{
    802022fa:	7179                	addi	sp,sp,-48
    802022fc:	f406                	sd	ra,40(sp)
    802022fe:	f022                	sd	s0,32(sp)
    80202300:	ec26                	sd	s1,24(sp)
    80202302:	e84a                	sd	s2,16(sp)
    80202304:	e44e                	sd	s3,8(sp)
    80202306:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80202308:	00000097          	auipc	ra,0x0
    8020230c:	900080e7          	jalr	-1792(ra) # 80201c08 <myproc>
    80202310:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80202312:	ffffe097          	auipc	ra,0xffffe
    80202316:	3ae080e7          	jalr	942(ra) # 802006c0 <holding>
    8020231a:	c93d                	beqz	a0,80202390 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020231c:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    8020231e:	2781                	sext.w	a5,a5
    80202320:	079e                	slli	a5,a5,0x7
    80202322:	00017717          	auipc	a4,0x17
    80202326:	d3e70713          	addi	a4,a4,-706 # 80219060 <pid_lock>
    8020232a:	97ba                	add	a5,a5,a4
    8020232c:	0907a703          	lw	a4,144(a5)
    80202330:	4785                	li	a5,1
    80202332:	06f71763          	bne	a4,a5,802023a0 <sched+0xa6>
  if(p->state == RUNNING)
    80202336:	4c98                	lw	a4,24(s1)
    80202338:	478d                	li	a5,3
    8020233a:	06f70b63          	beq	a4,a5,802023b0 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020233e:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202342:	8b89                	andi	a5,a5,2
  if(intr_get())
    80202344:	efb5                	bnez	a5,802023c0 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202346:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    80202348:	00017917          	auipc	s2,0x17
    8020234c:	d1890913          	addi	s2,s2,-744 # 80219060 <pid_lock>
    80202350:	2781                	sext.w	a5,a5
    80202352:	079e                	slli	a5,a5,0x7
    80202354:	97ca                	add	a5,a5,s2
    80202356:	0947a983          	lw	s3,148(a5)
    8020235a:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    8020235c:	2781                	sext.w	a5,a5
    8020235e:	079e                	slli	a5,a5,0x7
    80202360:	00017597          	auipc	a1,0x17
    80202364:	d2058593          	addi	a1,a1,-736 # 80219080 <cpus+0x8>
    80202368:	95be                	add	a1,a1,a5
    8020236a:	06848513          	addi	a0,s1,104
    8020236e:	00000097          	auipc	ra,0x0
    80202372:	684080e7          	jalr	1668(ra) # 802029f2 <swtch>
    80202376:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    80202378:	2781                	sext.w	a5,a5
    8020237a:	079e                	slli	a5,a5,0x7
    8020237c:	993e                	add	s2,s2,a5
    8020237e:	09392a23          	sw	s3,148(s2)
}
    80202382:	70a2                	ld	ra,40(sp)
    80202384:	7402                	ld	s0,32(sp)
    80202386:	64e2                	ld	s1,24(sp)
    80202388:	6942                	ld	s2,16(sp)
    8020238a:	69a2                	ld	s3,8(sp)
    8020238c:	6145                	addi	sp,sp,48
    8020238e:	8082                	ret
    panic("sched p->lock");
    80202390:	00008517          	auipc	a0,0x8
    80202394:	2b050513          	addi	a0,a0,688 # 8020a640 <etext+0x640>
    80202398:	ffffe097          	auipc	ra,0xffffe
    8020239c:	dac080e7          	jalr	-596(ra) # 80200144 <panic>
    panic("sched locks");
    802023a0:	00008517          	auipc	a0,0x8
    802023a4:	2b050513          	addi	a0,a0,688 # 8020a650 <etext+0x650>
    802023a8:	ffffe097          	auipc	ra,0xffffe
    802023ac:	d9c080e7          	jalr	-612(ra) # 80200144 <panic>
    panic("sched running");
    802023b0:	00008517          	auipc	a0,0x8
    802023b4:	2b050513          	addi	a0,a0,688 # 8020a660 <etext+0x660>
    802023b8:	ffffe097          	auipc	ra,0xffffe
    802023bc:	d8c080e7          	jalr	-628(ra) # 80200144 <panic>
    panic("sched interruptible");
    802023c0:	00008517          	auipc	a0,0x8
    802023c4:	2b050513          	addi	a0,a0,688 # 8020a670 <etext+0x670>
    802023c8:	ffffe097          	auipc	ra,0xffffe
    802023cc:	d7c080e7          	jalr	-644(ra) # 80200144 <panic>

00000000802023d0 <exit>:
{
    802023d0:	7179                	addi	sp,sp,-48
    802023d2:	f406                	sd	ra,40(sp)
    802023d4:	f022                	sd	s0,32(sp)
    802023d6:	ec26                	sd	s1,24(sp)
    802023d8:	e84a                	sd	s2,16(sp)
    802023da:	e44e                	sd	s3,8(sp)
    802023dc:	e052                	sd	s4,0(sp)
    802023de:	1800                	addi	s0,sp,48
    802023e0:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802023e2:	00000097          	auipc	ra,0x0
    802023e6:	826080e7          	jalr	-2010(ra) # 80201c08 <myproc>
    802023ea:	89aa                	mv	s3,a0
  if(p == initproc)
    802023ec:	00017797          	auipc	a5,0x17
    802023f0:	d8c7b783          	ld	a5,-628(a5) # 80219178 <initproc>
    802023f4:	0d850493          	addi	s1,a0,216
    802023f8:	15850913          	addi	s2,a0,344
    802023fc:	02a79363          	bne	a5,a0,80202422 <exit+0x52>
    panic("init exiting");
    80202400:	00008517          	auipc	a0,0x8
    80202404:	28850513          	addi	a0,a0,648 # 8020a688 <etext+0x688>
    80202408:	ffffe097          	auipc	ra,0xffffe
    8020240c:	d3c080e7          	jalr	-708(ra) # 80200144 <panic>
      fileclose(f);
    80202410:	00002097          	auipc	ra,0x2
    80202414:	e3a080e7          	jalr	-454(ra) # 8020424a <fileclose>
      p->ofile[fd] = 0;
    80202418:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    8020241c:	04a1                	addi	s1,s1,8
    8020241e:	01248563          	beq	s1,s2,80202428 <exit+0x58>
    if(p->ofile[fd]){
    80202422:	6088                	ld	a0,0(s1)
    80202424:	f575                	bnez	a0,80202410 <exit+0x40>
    80202426:	bfdd                	j	8020241c <exit+0x4c>
  eput(p->cwd);
    80202428:	1589b503          	ld	a0,344(s3)
    8020242c:	00005097          	auipc	ra,0x5
    80202430:	d68080e7          	jalr	-664(ra) # 80207194 <eput>
  p->cwd = 0;
    80202434:	1409bc23          	sd	zero,344(s3)
  vma_free(p);
    80202438:	854e                	mv	a0,s3
    8020243a:	fffff097          	auipc	ra,0xfffff
    8020243e:	518080e7          	jalr	1304(ra) # 80201952 <vma_free>
  acquire(&initproc->lock);
    80202442:	00017497          	auipc	s1,0x17
    80202446:	c1e48493          	addi	s1,s1,-994 # 80219060 <pid_lock>
    8020244a:	1184b503          	ld	a0,280(s1)
    8020244e:	ffffe097          	auipc	ra,0xffffe
    80202452:	2a0080e7          	jalr	672(ra) # 802006ee <acquire>
  wakeup1(initproc);
    80202456:	1184b503          	ld	a0,280(s1)
    8020245a:	fffff097          	auipc	ra,0xfffff
    8020245e:	5c2080e7          	jalr	1474(ra) # 80201a1c <wakeup1>
  release(&initproc->lock);
    80202462:	1184b503          	ld	a0,280(s1)
    80202466:	ffffe097          	auipc	ra,0xffffe
    8020246a:	2dc080e7          	jalr	732(ra) # 80200742 <release>
  acquire(&p->lock);
    8020246e:	854e                	mv	a0,s3
    80202470:	ffffe097          	auipc	ra,0xffffe
    80202474:	27e080e7          	jalr	638(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    80202478:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    8020247c:	854e                	mv	a0,s3
    8020247e:	ffffe097          	auipc	ra,0xffffe
    80202482:	2c4080e7          	jalr	708(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    80202486:	8526                	mv	a0,s1
    80202488:	ffffe097          	auipc	ra,0xffffe
    8020248c:	266080e7          	jalr	614(ra) # 802006ee <acquire>
  acquire(&p->lock);
    80202490:	854e                	mv	a0,s3
    80202492:	ffffe097          	auipc	ra,0xffffe
    80202496:	25c080e7          	jalr	604(ra) # 802006ee <acquire>
  reparent(p);
    8020249a:	854e                	mv	a0,s3
    8020249c:	00000097          	auipc	ra,0x0
    802024a0:	d0e080e7          	jalr	-754(ra) # 802021aa <reparent>
  wakeup1(original_parent);
    802024a4:	8526                	mv	a0,s1
    802024a6:	fffff097          	auipc	ra,0xfffff
    802024aa:	576080e7          	jalr	1398(ra) # 80201a1c <wakeup1>
  p->xstate = status;
    802024ae:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    802024b2:	4791                	li	a5,4
    802024b4:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    802024b8:	8526                	mv	a0,s1
    802024ba:	ffffe097          	auipc	ra,0xffffe
    802024be:	288080e7          	jalr	648(ra) # 80200742 <release>
  sched();
    802024c2:	00000097          	auipc	ra,0x0
    802024c6:	e38080e7          	jalr	-456(ra) # 802022fa <sched>
  panic("zombie exit");
    802024ca:	00008517          	auipc	a0,0x8
    802024ce:	1ce50513          	addi	a0,a0,462 # 8020a698 <etext+0x698>
    802024d2:	ffffe097          	auipc	ra,0xffffe
    802024d6:	c72080e7          	jalr	-910(ra) # 80200144 <panic>

00000000802024da <yield>:
{
    802024da:	1101                	addi	sp,sp,-32
    802024dc:	ec06                	sd	ra,24(sp)
    802024de:	e822                	sd	s0,16(sp)
    802024e0:	e426                	sd	s1,8(sp)
    802024e2:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802024e4:	fffff097          	auipc	ra,0xfffff
    802024e8:	724080e7          	jalr	1828(ra) # 80201c08 <myproc>
    802024ec:	84aa                	mv	s1,a0
  acquire(&p->lock);
    802024ee:	ffffe097          	auipc	ra,0xffffe
    802024f2:	200080e7          	jalr	512(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    802024f6:	4789                	li	a5,2
    802024f8:	cc9c                	sw	a5,24(s1)
  sched();
    802024fa:	00000097          	auipc	ra,0x0
    802024fe:	e00080e7          	jalr	-512(ra) # 802022fa <sched>
  release(&p->lock);
    80202502:	8526                	mv	a0,s1
    80202504:	ffffe097          	auipc	ra,0xffffe
    80202508:	23e080e7          	jalr	574(ra) # 80200742 <release>
}
    8020250c:	60e2                	ld	ra,24(sp)
    8020250e:	6442                	ld	s0,16(sp)
    80202510:	64a2                	ld	s1,8(sp)
    80202512:	6105                	addi	sp,sp,32
    80202514:	8082                	ret

0000000080202516 <sleep>:
{
    80202516:	7179                	addi	sp,sp,-48
    80202518:	f406                	sd	ra,40(sp)
    8020251a:	f022                	sd	s0,32(sp)
    8020251c:	ec26                	sd	s1,24(sp)
    8020251e:	e84a                	sd	s2,16(sp)
    80202520:	e44e                	sd	s3,8(sp)
    80202522:	1800                	addi	s0,sp,48
    80202524:	89aa                	mv	s3,a0
    80202526:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202528:	fffff097          	auipc	ra,0xfffff
    8020252c:	6e0080e7          	jalr	1760(ra) # 80201c08 <myproc>
    80202530:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    80202532:	05250663          	beq	a0,s2,8020257e <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    80202536:	ffffe097          	auipc	ra,0xffffe
    8020253a:	1b8080e7          	jalr	440(ra) # 802006ee <acquire>
    release(lk);
    8020253e:	854a                	mv	a0,s2
    80202540:	ffffe097          	auipc	ra,0xffffe
    80202544:	202080e7          	jalr	514(ra) # 80200742 <release>
  p->chan = chan;
    80202548:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    8020254c:	4785                	li	a5,1
    8020254e:	cc9c                	sw	a5,24(s1)
  sched();
    80202550:	00000097          	auipc	ra,0x0
    80202554:	daa080e7          	jalr	-598(ra) # 802022fa <sched>
  p->chan = 0;
    80202558:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    8020255c:	8526                	mv	a0,s1
    8020255e:	ffffe097          	auipc	ra,0xffffe
    80202562:	1e4080e7          	jalr	484(ra) # 80200742 <release>
    acquire(lk);
    80202566:	854a                	mv	a0,s2
    80202568:	ffffe097          	auipc	ra,0xffffe
    8020256c:	186080e7          	jalr	390(ra) # 802006ee <acquire>
}
    80202570:	70a2                	ld	ra,40(sp)
    80202572:	7402                	ld	s0,32(sp)
    80202574:	64e2                	ld	s1,24(sp)
    80202576:	6942                	ld	s2,16(sp)
    80202578:	69a2                	ld	s3,8(sp)
    8020257a:	6145                	addi	sp,sp,48
    8020257c:	8082                	ret
  p->chan = chan;
    8020257e:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    80202582:	4785                	li	a5,1
    80202584:	cd1c                	sw	a5,24(a0)
  sched();
    80202586:	00000097          	auipc	ra,0x0
    8020258a:	d74080e7          	jalr	-652(ra) # 802022fa <sched>
  p->chan = 0;
    8020258e:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    80202592:	bff9                	j	80202570 <sleep+0x5a>

0000000080202594 <wait>:
{
    80202594:	715d                	addi	sp,sp,-80
    80202596:	e486                	sd	ra,72(sp)
    80202598:	e0a2                	sd	s0,64(sp)
    8020259a:	fc26                	sd	s1,56(sp)
    8020259c:	f84a                	sd	s2,48(sp)
    8020259e:	f44e                	sd	s3,40(sp)
    802025a0:	f052                	sd	s4,32(sp)
    802025a2:	ec56                	sd	s5,24(sp)
    802025a4:	e85a                	sd	s6,16(sp)
    802025a6:	e45e                	sd	s7,8(sp)
    802025a8:	0880                	addi	s0,sp,80
    802025aa:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    802025ac:	fffff097          	auipc	ra,0xfffff
    802025b0:	65c080e7          	jalr	1628(ra) # 80201c08 <myproc>
    802025b4:	892a                	mv	s2,a0
  acquire(&p->lock);
    802025b6:	ffffe097          	auipc	ra,0xffffe
    802025ba:	138080e7          	jalr	312(ra) # 802006ee <acquire>
    havekids = 0;
    802025be:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    802025c0:	4a11                	li	s4,4
        havekids = 1;
    802025c2:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    802025c4:	00025997          	auipc	s3,0x25
    802025c8:	b2c98993          	addi	s3,s3,-1236 # 802270f0 <bcache>
    802025cc:	a075                	j	80202678 <wait+0xe4>
          pid = np->pid;
    802025ce:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802025d2:	000b0c63          	beqz	s6,802025ea <wait+0x56>
    802025d6:	4611                	li	a2,4
    802025d8:	03448593          	addi	a1,s1,52
    802025dc:	855a                	mv	a0,s6
    802025de:	fffff097          	auipc	ra,0xfffff
    802025e2:	df0080e7          	jalr	-528(ra) # 802013ce <copyout2>
    802025e6:	02054d63          	bltz	a0,80202620 <wait+0x8c>
          freeproc(np);
    802025ea:	8526                	mv	a0,s1
    802025ec:	fffff097          	auipc	ra,0xfffff
    802025f0:	7ee080e7          	jalr	2030(ra) # 80201dda <freeproc>
          release(&np->lock);
    802025f4:	8526                	mv	a0,s1
    802025f6:	ffffe097          	auipc	ra,0xffffe
    802025fa:	14c080e7          	jalr	332(ra) # 80200742 <release>
          release(&p->lock);
    802025fe:	854a                	mv	a0,s2
    80202600:	ffffe097          	auipc	ra,0xffffe
    80202604:	142080e7          	jalr	322(ra) # 80200742 <release>
}
    80202608:	854e                	mv	a0,s3
    8020260a:	60a6                	ld	ra,72(sp)
    8020260c:	6406                	ld	s0,64(sp)
    8020260e:	74e2                	ld	s1,56(sp)
    80202610:	7942                	ld	s2,48(sp)
    80202612:	79a2                	ld	s3,40(sp)
    80202614:	7a02                	ld	s4,32(sp)
    80202616:	6ae2                	ld	s5,24(sp)
    80202618:	6b42                	ld	s6,16(sp)
    8020261a:	6ba2                	ld	s7,8(sp)
    8020261c:	6161                	addi	sp,sp,80
    8020261e:	8082                	ret
            release(&np->lock);
    80202620:	8526                	mv	a0,s1
    80202622:	ffffe097          	auipc	ra,0xffffe
    80202626:	120080e7          	jalr	288(ra) # 80200742 <release>
            release(&p->lock);
    8020262a:	854a                	mv	a0,s2
    8020262c:	ffffe097          	auipc	ra,0xffffe
    80202630:	116080e7          	jalr	278(ra) # 80200742 <release>
            return -1;
    80202634:	59fd                	li	s3,-1
    80202636:	bfc9                	j	80202608 <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    80202638:	47848493          	addi	s1,s1,1144
    8020263c:	03348463          	beq	s1,s3,80202664 <wait+0xd0>
      if(np->parent == p){
    80202640:	709c                	ld	a5,32(s1)
    80202642:	ff279be3          	bne	a5,s2,80202638 <wait+0xa4>
        acquire(&np->lock);
    80202646:	8526                	mv	a0,s1
    80202648:	ffffe097          	auipc	ra,0xffffe
    8020264c:	0a6080e7          	jalr	166(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202650:	4c9c                	lw	a5,24(s1)
    80202652:	f7478ee3          	beq	a5,s4,802025ce <wait+0x3a>
        release(&np->lock);
    80202656:	8526                	mv	a0,s1
    80202658:	ffffe097          	auipc	ra,0xffffe
    8020265c:	0ea080e7          	jalr	234(ra) # 80200742 <release>
        havekids = 1;
    80202660:	8756                	mv	a4,s5
    80202662:	bfd9                	j	80202638 <wait+0xa4>
    if(!havekids || p->killed){
    80202664:	c305                	beqz	a4,80202684 <wait+0xf0>
    80202666:	03092783          	lw	a5,48(s2)
    8020266a:	ef89                	bnez	a5,80202684 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    8020266c:	85ca                	mv	a1,s2
    8020266e:	854a                	mv	a0,s2
    80202670:	00000097          	auipc	ra,0x0
    80202674:	ea6080e7          	jalr	-346(ra) # 80202516 <sleep>
    havekids = 0;
    80202678:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    8020267a:	00017497          	auipc	s1,0x17
    8020267e:	b0648493          	addi	s1,s1,-1274 # 80219180 <proc>
    80202682:	bf7d                	j	80202640 <wait+0xac>
      release(&p->lock);
    80202684:	854a                	mv	a0,s2
    80202686:	ffffe097          	auipc	ra,0xffffe
    8020268a:	0bc080e7          	jalr	188(ra) # 80200742 <release>
      return -1;
    8020268e:	59fd                	li	s3,-1
    80202690:	bfa5                	j	80202608 <wait+0x74>

0000000080202692 <wakeup>:
{
    80202692:	7139                	addi	sp,sp,-64
    80202694:	fc06                	sd	ra,56(sp)
    80202696:	f822                	sd	s0,48(sp)
    80202698:	f426                	sd	s1,40(sp)
    8020269a:	f04a                	sd	s2,32(sp)
    8020269c:	ec4e                	sd	s3,24(sp)
    8020269e:	e852                	sd	s4,16(sp)
    802026a0:	e456                	sd	s5,8(sp)
    802026a2:	0080                	addi	s0,sp,64
    802026a4:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    802026a6:	00017497          	auipc	s1,0x17
    802026aa:	ada48493          	addi	s1,s1,-1318 # 80219180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    802026ae:	4985                	li	s3,1
      p->state = RUNNABLE;
    802026b0:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    802026b2:	00025917          	auipc	s2,0x25
    802026b6:	a3e90913          	addi	s2,s2,-1474 # 802270f0 <bcache>
    802026ba:	a811                	j	802026ce <wakeup+0x3c>
    release(&p->lock);
    802026bc:	8526                	mv	a0,s1
    802026be:	ffffe097          	auipc	ra,0xffffe
    802026c2:	084080e7          	jalr	132(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    802026c6:	47848493          	addi	s1,s1,1144
    802026ca:	03248063          	beq	s1,s2,802026ea <wakeup+0x58>
    acquire(&p->lock);
    802026ce:	8526                	mv	a0,s1
    802026d0:	ffffe097          	auipc	ra,0xffffe
    802026d4:	01e080e7          	jalr	30(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    802026d8:	4c9c                	lw	a5,24(s1)
    802026da:	ff3791e3          	bne	a5,s3,802026bc <wakeup+0x2a>
    802026de:	749c                	ld	a5,40(s1)
    802026e0:	fd479ee3          	bne	a5,s4,802026bc <wakeup+0x2a>
      p->state = RUNNABLE;
    802026e4:	0154ac23          	sw	s5,24(s1)
    802026e8:	bfd1                	j	802026bc <wakeup+0x2a>
}
    802026ea:	70e2                	ld	ra,56(sp)
    802026ec:	7442                	ld	s0,48(sp)
    802026ee:	74a2                	ld	s1,40(sp)
    802026f0:	7902                	ld	s2,32(sp)
    802026f2:	69e2                	ld	s3,24(sp)
    802026f4:	6a42                	ld	s4,16(sp)
    802026f6:	6aa2                	ld	s5,8(sp)
    802026f8:	6121                	addi	sp,sp,64
    802026fa:	8082                	ret

00000000802026fc <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    802026fc:	7179                	addi	sp,sp,-48
    802026fe:	f406                	sd	ra,40(sp)
    80202700:	f022                	sd	s0,32(sp)
    80202702:	ec26                	sd	s1,24(sp)
    80202704:	e84a                	sd	s2,16(sp)
    80202706:	e44e                	sd	s3,8(sp)
    80202708:	1800                	addi	s0,sp,48
    8020270a:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    8020270c:	00017497          	auipc	s1,0x17
    80202710:	a7448493          	addi	s1,s1,-1420 # 80219180 <proc>
    80202714:	00025997          	auipc	s3,0x25
    80202718:	9dc98993          	addi	s3,s3,-1572 # 802270f0 <bcache>
    acquire(&p->lock);
    8020271c:	8526                	mv	a0,s1
    8020271e:	ffffe097          	auipc	ra,0xffffe
    80202722:	fd0080e7          	jalr	-48(ra) # 802006ee <acquire>
    if(p->pid == pid){
    80202726:	5c9c                	lw	a5,56(s1)
    80202728:	01278d63          	beq	a5,s2,80202742 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    8020272c:	8526                	mv	a0,s1
    8020272e:	ffffe097          	auipc	ra,0xffffe
    80202732:	014080e7          	jalr	20(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    80202736:	47848493          	addi	s1,s1,1144
    8020273a:	ff3491e3          	bne	s1,s3,8020271c <kill+0x20>
  }
  return -1;
    8020273e:	557d                	li	a0,-1
    80202740:	a821                	j	80202758 <kill+0x5c>
      p->killed = 1;
    80202742:	4785                	li	a5,1
    80202744:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    80202746:	4c98                	lw	a4,24(s1)
    80202748:	00f70f63          	beq	a4,a5,80202766 <kill+0x6a>
      release(&p->lock);
    8020274c:	8526                	mv	a0,s1
    8020274e:	ffffe097          	auipc	ra,0xffffe
    80202752:	ff4080e7          	jalr	-12(ra) # 80200742 <release>
      return 0;
    80202756:	4501                	li	a0,0
}
    80202758:	70a2                	ld	ra,40(sp)
    8020275a:	7402                	ld	s0,32(sp)
    8020275c:	64e2                	ld	s1,24(sp)
    8020275e:	6942                	ld	s2,16(sp)
    80202760:	69a2                	ld	s3,8(sp)
    80202762:	6145                	addi	sp,sp,48
    80202764:	8082                	ret
        p->state = RUNNABLE;
    80202766:	4789                	li	a5,2
    80202768:	cc9c                	sw	a5,24(s1)
    8020276a:	b7cd                	j	8020274c <kill+0x50>

000000008020276c <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    8020276c:	1101                	addi	sp,sp,-32
    8020276e:	ec06                	sd	ra,24(sp)
    80202770:	e822                	sd	s0,16(sp)
    80202772:	e426                	sd	s1,8(sp)
    80202774:	1000                	addi	s0,sp,32
    80202776:	84aa                	mv	s1,a0
    80202778:	852e                	mv	a0,a1
    8020277a:	85b2                	mv	a1,a2
    8020277c:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    8020277e:	c891                	beqz	s1,80202792 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202780:	fffff097          	auipc	ra,0xfffff
    80202784:	c4e080e7          	jalr	-946(ra) # 802013ce <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80202788:	60e2                	ld	ra,24(sp)
    8020278a:	6442                	ld	s0,16(sp)
    8020278c:	64a2                	ld	s1,8(sp)
    8020278e:	6105                	addi	sp,sp,32
    80202790:	8082                	ret
    memmove((char *)dst, src, len);
    80202792:	0006861b          	sext.w	a2,a3
    80202796:	ffffe097          	auipc	ra,0xffffe
    8020279a:	050080e7          	jalr	80(ra) # 802007e6 <memmove>
    return 0;
    8020279e:	8526                	mv	a0,s1
    802027a0:	b7e5                	j	80202788 <either_copyout+0x1c>

00000000802027a2 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    802027a2:	1101                	addi	sp,sp,-32
    802027a4:	ec06                	sd	ra,24(sp)
    802027a6:	e822                	sd	s0,16(sp)
    802027a8:	e426                	sd	s1,8(sp)
    802027aa:	1000                	addi	s0,sp,32
    802027ac:	84ae                	mv	s1,a1
    802027ae:	85b2                	mv	a1,a2
    802027b0:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    802027b2:	c891                	beqz	s1,802027c6 <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    802027b4:	fffff097          	auipc	ra,0xfffff
    802027b8:	ce6080e7          	jalr	-794(ra) # 8020149a <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    802027bc:	60e2                	ld	ra,24(sp)
    802027be:	6442                	ld	s0,16(sp)
    802027c0:	64a2                	ld	s1,8(sp)
    802027c2:	6105                	addi	sp,sp,32
    802027c4:	8082                	ret
    memmove(dst, (char*)src, len);
    802027c6:	0006861b          	sext.w	a2,a3
    802027ca:	ffffe097          	auipc	ra,0xffffe
    802027ce:	01c080e7          	jalr	28(ra) # 802007e6 <memmove>
    return 0;
    802027d2:	8526                	mv	a0,s1
    802027d4:	b7e5                	j	802027bc <either_copyin+0x1a>

00000000802027d6 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    802027d6:	715d                	addi	sp,sp,-80
    802027d8:	e486                	sd	ra,72(sp)
    802027da:	e0a2                	sd	s0,64(sp)
    802027dc:	fc26                	sd	s1,56(sp)
    802027de:	f84a                	sd	s2,48(sp)
    802027e0:	f44e                	sd	s3,40(sp)
    802027e2:	f052                	sd	s4,32(sp)
    802027e4:	ec56                	sd	s5,24(sp)
    802027e6:	e85a                	sd	s6,16(sp)
    802027e8:	e45e                	sd	s7,8(sp)
    802027ea:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    802027ec:	00008517          	auipc	a0,0x8
    802027f0:	ec450513          	addi	a0,a0,-316 # 8020a6b0 <etext+0x6b0>
    802027f4:	ffffe097          	auipc	ra,0xffffe
    802027f8:	99a080e7          	jalr	-1638(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    802027fc:	00017497          	auipc	s1,0x17
    80202800:	ae448493          	addi	s1,s1,-1308 # 802192e0 <proc+0x160>
    80202804:	00025917          	auipc	s2,0x25
    80202808:	a4c90913          	addi	s2,s2,-1460 # 80227250 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020280c:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    8020280e:	00008997          	auipc	s3,0x8
    80202812:	e9a98993          	addi	s3,s3,-358 # 8020a6a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202816:	00008a97          	auipc	s5,0x8
    8020281a:	eb2a8a93          	addi	s5,s5,-334 # 8020a6c8 <etext+0x6c8>
    printf("\n");
    8020281e:	00008a17          	auipc	s4,0x8
    80202822:	802a0a13          	addi	s4,s4,-2046 # 8020a020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202826:	0000db97          	auipc	s7,0xd
    8020282a:	6eab8b93          	addi	s7,s7,1770 # 8020ff10 <states.0>
    8020282e:	a01d                	j	80202854 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202830:	ee86b703          	ld	a4,-280(a3)
    80202834:	ed86a583          	lw	a1,-296(a3)
    80202838:	8556                	mv	a0,s5
    8020283a:	ffffe097          	auipc	ra,0xffffe
    8020283e:	954080e7          	jalr	-1708(ra) # 8020018e <printf>
    printf("\n");
    80202842:	8552                	mv	a0,s4
    80202844:	ffffe097          	auipc	ra,0xffffe
    80202848:	94a080e7          	jalr	-1718(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    8020284c:	47848493          	addi	s1,s1,1144
    80202850:	03248263          	beq	s1,s2,80202874 <procdump+0x9e>
    if(p->state == UNUSED)
    80202854:	86a6                	mv	a3,s1
    80202856:	eb84a783          	lw	a5,-328(s1)
    8020285a:	dbed                	beqz	a5,8020284c <procdump+0x76>
      state = "???";
    8020285c:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020285e:	fcfb69e3          	bltu	s6,a5,80202830 <procdump+0x5a>
    80202862:	02079713          	slli	a4,a5,0x20
    80202866:	01d75793          	srli	a5,a4,0x1d
    8020286a:	97de                	add	a5,a5,s7
    8020286c:	6390                	ld	a2,0(a5)
    8020286e:	f269                	bnez	a2,80202830 <procdump+0x5a>
      state = "???";
    80202870:	864e                	mv	a2,s3
    80202872:	bf7d                	j	80202830 <procdump+0x5a>
  }
}
    80202874:	60a6                	ld	ra,72(sp)
    80202876:	6406                	ld	s0,64(sp)
    80202878:	74e2                	ld	s1,56(sp)
    8020287a:	7942                	ld	s2,48(sp)
    8020287c:	79a2                	ld	s3,40(sp)
    8020287e:	7a02                	ld	s4,32(sp)
    80202880:	6ae2                	ld	s5,24(sp)
    80202882:	6b42                	ld	s6,16(sp)
    80202884:	6ba2                	ld	s7,8(sp)
    80202886:	6161                	addi	sp,sp,80
    80202888:	8082                	ret

000000008020288a <procnum>:

uint64
procnum(void)
{
    8020288a:	1141                	addi	sp,sp,-16
    8020288c:	e422                	sd	s0,8(sp)
    8020288e:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80202890:	00017797          	auipc	a5,0x17
    80202894:	8f078793          	addi	a5,a5,-1808 # 80219180 <proc>
  int num = 0;
    80202898:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    8020289a:	00025697          	auipc	a3,0x25
    8020289e:	85668693          	addi	a3,a3,-1962 # 802270f0 <bcache>
    802028a2:	a029                	j	802028ac <procnum+0x22>
    802028a4:	47878793          	addi	a5,a5,1144
    802028a8:	00d78663          	beq	a5,a3,802028b4 <procnum+0x2a>
    if (p->state != UNUSED) {
    802028ac:	4f98                	lw	a4,24(a5)
    802028ae:	db7d                	beqz	a4,802028a4 <procnum+0x1a>
      num++;
    802028b0:	2505                	addiw	a0,a0,1
    802028b2:	bfcd                	j	802028a4 <procnum+0x1a>
    }
  }

  return num;
}
    802028b4:	6422                	ld	s0,8(sp)
    802028b6:	0141                	addi	sp,sp,16
    802028b8:	8082                	ret

00000000802028ba <wait4>:

int
wait4(int pid, uint64 addr, int options)
{
    802028ba:	7159                	addi	sp,sp,-112
    802028bc:	f486                	sd	ra,104(sp)
    802028be:	f0a2                	sd	s0,96(sp)
    802028c0:	eca6                	sd	s1,88(sp)
    802028c2:	e8ca                	sd	s2,80(sp)
    802028c4:	e4ce                	sd	s3,72(sp)
    802028c6:	e0d2                	sd	s4,64(sp)
    802028c8:	fc56                	sd	s5,56(sp)
    802028ca:	f85a                	sd	s6,48(sp)
    802028cc:	f45e                	sd	s7,40(sp)
    802028ce:	f062                	sd	s8,32(sp)
    802028d0:	ec66                	sd	s9,24(sp)
    802028d2:	e86a                	sd	s10,16(sp)
    802028d4:	1880                	addi	s0,sp,112
    802028d6:	8a2a                	mv	s4,a0
    802028d8:	8c2e                	mv	s8,a1
    802028da:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    802028dc:	fffff097          	auipc	ra,0xfffff
    802028e0:	32c080e7          	jalr	812(ra) # 80201c08 <myproc>
    802028e4:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    802028e6:	ffffe097          	auipc	ra,0xffffe
    802028ea:	e08080e7          	jalr	-504(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    802028ee:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    802028f0:	4a91                	li	s5,4
        havekids = 1;
    802028f2:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    802028f4:	00024997          	auipc	s3,0x24
    802028f8:	7fc98993          	addi	s3,s3,2044 # 802270f0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    802028fc:	001bfb93          	andi	s7,s7,1
    80202900:	a0f1                	j	802029cc <wait4+0x112>
        acquire(&np->lock);
    80202902:	8526                	mv	a0,s1
    80202904:	ffffe097          	auipc	ra,0xffffe
    80202908:	dea080e7          	jalr	-534(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    8020290c:	4c9c                	lw	a5,24(s1)
    8020290e:	03578563          	beq	a5,s5,80202938 <wait4+0x7e>
        release(&np->lock);
    80202912:	8526                	mv	a0,s1
    80202914:	ffffe097          	auipc	ra,0xffffe
    80202918:	e2e080e7          	jalr	-466(ra) # 80200742 <release>
        havekids = 1;
    8020291c:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    8020291e:	47848493          	addi	s1,s1,1144
    80202922:	09348863          	beq	s1,s3,802029b2 <wait4+0xf8>
      if(np->parent == p){
    80202926:	709c                	ld	a5,32(s1)
    80202928:	ff279be3          	bne	a5,s2,8020291e <wait4+0x64>
        if(pid > 0 && np->pid != pid)
    8020292c:	fd405be3          	blez	s4,80202902 <wait4+0x48>
    80202930:	5c9c                	lw	a5,56(s1)
    80202932:	fd4788e3          	beq	a5,s4,80202902 <wait4+0x48>
    80202936:	b7e5                	j	8020291e <wait4+0x64>
          kidpid = np->pid;
    80202938:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    8020293c:	58dc                	lw	a5,52(s1)
    8020293e:	0087979b          	slliw	a5,a5,0x8
    80202942:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    80202946:	000c0c63          	beqz	s8,8020295e <wait4+0xa4>
    8020294a:	4611                	li	a2,4
    8020294c:	f9c40593          	addi	a1,s0,-100
    80202950:	8562                	mv	a0,s8
    80202952:	fffff097          	auipc	ra,0xfffff
    80202956:	a7c080e7          	jalr	-1412(ra) # 802013ce <copyout2>
    8020295a:	04054063          	bltz	a0,8020299a <wait4+0xe0>
          freeproc(np);
    8020295e:	8526                	mv	a0,s1
    80202960:	fffff097          	auipc	ra,0xfffff
    80202964:	47a080e7          	jalr	1146(ra) # 80201dda <freeproc>
          release(&np->lock);
    80202968:	8526                	mv	a0,s1
    8020296a:	ffffe097          	auipc	ra,0xffffe
    8020296e:	dd8080e7          	jalr	-552(ra) # 80200742 <release>
          release(&p->lock);
    80202972:	854a                	mv	a0,s2
    80202974:	ffffe097          	auipc	ra,0xffffe
    80202978:	dce080e7          	jalr	-562(ra) # 80200742 <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    8020297c:	856a                	mv	a0,s10
    8020297e:	70a6                	ld	ra,104(sp)
    80202980:	7406                	ld	s0,96(sp)
    80202982:	64e6                	ld	s1,88(sp)
    80202984:	6946                	ld	s2,80(sp)
    80202986:	69a6                	ld	s3,72(sp)
    80202988:	6a06                	ld	s4,64(sp)
    8020298a:	7ae2                	ld	s5,56(sp)
    8020298c:	7b42                	ld	s6,48(sp)
    8020298e:	7ba2                	ld	s7,40(sp)
    80202990:	7c02                	ld	s8,32(sp)
    80202992:	6ce2                	ld	s9,24(sp)
    80202994:	6d42                	ld	s10,16(sp)
    80202996:	6165                	addi	sp,sp,112
    80202998:	8082                	ret
            release(&np->lock);
    8020299a:	8526                	mv	a0,s1
    8020299c:	ffffe097          	auipc	ra,0xffffe
    802029a0:	da6080e7          	jalr	-602(ra) # 80200742 <release>
            release(&p->lock);
    802029a4:	854a                	mv	a0,s2
    802029a6:	ffffe097          	auipc	ra,0xffffe
    802029aa:	d9c080e7          	jalr	-612(ra) # 80200742 <release>
            return -1;
    802029ae:	5d7d                	li	s10,-1
    802029b0:	b7f1                	j	8020297c <wait4+0xc2>
    if(!havekids || p->killed){
    802029b2:	c31d                	beqz	a4,802029d8 <wait4+0x11e>
    802029b4:	03092d03          	lw	s10,48(s2)
    802029b8:	020d1063          	bnez	s10,802029d8 <wait4+0x11e>
    if(options & 1){
    802029bc:	020b9563          	bnez	s7,802029e6 <wait4+0x12c>
    sleep(p, &p->lock);
    802029c0:	85ca                	mv	a1,s2
    802029c2:	854a                	mv	a0,s2
    802029c4:	00000097          	auipc	ra,0x0
    802029c8:	b52080e7          	jalr	-1198(ra) # 80202516 <sleep>
    havekids = 0;
    802029cc:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802029ce:	00016497          	auipc	s1,0x16
    802029d2:	7b248493          	addi	s1,s1,1970 # 80219180 <proc>
    802029d6:	bf81                	j	80202926 <wait4+0x6c>
      release(&p->lock);
    802029d8:	854a                	mv	a0,s2
    802029da:	ffffe097          	auipc	ra,0xffffe
    802029de:	d68080e7          	jalr	-664(ra) # 80200742 <release>
      return -1;
    802029e2:	5d7d                	li	s10,-1
    802029e4:	bf61                	j	8020297c <wait4+0xc2>
        release(&p->lock);
    802029e6:	854a                	mv	a0,s2
    802029e8:	ffffe097          	auipc	ra,0xffffe
    802029ec:	d5a080e7          	jalr	-678(ra) # 80200742 <release>
        return 0;
    802029f0:	b771                	j	8020297c <wait4+0xc2>

00000000802029f2 <swtch>:
    802029f2:	00153023          	sd	ra,0(a0)
    802029f6:	00253423          	sd	sp,8(a0)
    802029fa:	e900                	sd	s0,16(a0)
    802029fc:	ed04                	sd	s1,24(a0)
    802029fe:	03253023          	sd	s2,32(a0)
    80202a02:	03353423          	sd	s3,40(a0)
    80202a06:	03453823          	sd	s4,48(a0)
    80202a0a:	03553c23          	sd	s5,56(a0)
    80202a0e:	05653023          	sd	s6,64(a0)
    80202a12:	05753423          	sd	s7,72(a0)
    80202a16:	05853823          	sd	s8,80(a0)
    80202a1a:	05953c23          	sd	s9,88(a0)
    80202a1e:	07a53023          	sd	s10,96(a0)
    80202a22:	07b53423          	sd	s11,104(a0)
    80202a26:	0005b083          	ld	ra,0(a1)
    80202a2a:	0085b103          	ld	sp,8(a1)
    80202a2e:	6980                	ld	s0,16(a1)
    80202a30:	6d84                	ld	s1,24(a1)
    80202a32:	0205b903          	ld	s2,32(a1)
    80202a36:	0285b983          	ld	s3,40(a1)
    80202a3a:	0305ba03          	ld	s4,48(a1)
    80202a3e:	0385ba83          	ld	s5,56(a1)
    80202a42:	0405bb03          	ld	s6,64(a1)
    80202a46:	0485bb83          	ld	s7,72(a1)
    80202a4a:	0505bc03          	ld	s8,80(a1)
    80202a4e:	0585bc83          	ld	s9,88(a1)
    80202a52:	0605bd03          	ld	s10,96(a1)
    80202a56:	0685bd83          	ld	s11,104(a1)
    80202a5a:	8082                	ret

0000000080202a5c <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202a5c:	1141                	addi	sp,sp,-16
    80202a5e:	e406                	sd	ra,8(sp)
    80202a60:	e022                	sd	s0,0(sp)
    80202a62:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202a64:	0000e797          	auipc	a5,0xe
    80202a68:	4247b783          	ld	a5,1060(a5) # 80210e88 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202a6c:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a70:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202a74:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a78:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202a7c:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202a80:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202a84:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202a88:	00003097          	auipc	ra,0x3
    80202a8c:	3ee080e7          	jalr	1006(ra) # 80205e76 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202a90:	60a2                	ld	ra,8(sp)
    80202a92:	6402                	ld	s0,0(sp)
    80202a94:	0141                	addi	sp,sp,16
    80202a96:	8082                	ret

0000000080202a98 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202a98:	1141                	addi	sp,sp,-16
    80202a9a:	e406                	sd	ra,8(sp)
    80202a9c:	e022                	sd	s0,0(sp)
    80202a9e:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202aa0:	fffff097          	auipc	ra,0xfffff
    80202aa4:	168080e7          	jalr	360(ra) # 80201c08 <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202aa8:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202aac:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202aae:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202ab2:	0000e697          	auipc	a3,0xe
    80202ab6:	3c66b683          	ld	a3,966(a3) # 80210e78 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202aba:	0000e717          	auipc	a4,0xe
    80202abe:	3ee73703          	ld	a4,1006(a4) # 80210ea8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202ac2:	8f15                	sub	a4,a4,a3
    80202ac4:	040007b7          	lui	a5,0x4000
    80202ac8:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202aca:	07b2                	slli	a5,a5,0xc
    80202acc:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202ace:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202ad2:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202ad4:	18002673          	csrr	a2,satp
    80202ad8:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202ada:	7130                	ld	a2,96(a0)
    80202adc:	6138                	ld	a4,64(a0)
    80202ade:	6585                	lui	a1,0x1
    80202ae0:	972e                	add	a4,a4,a1
    80202ae2:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80202ae4:	7138                	ld	a4,96(a0)
    80202ae6:	00000617          	auipc	a2,0x0
    80202aea:	0fc60613          	addi	a2,a2,252 # 80202be2 <usertrap>
    80202aee:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202af0:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80202af2:	8612                	mv	a2,tp
    80202af4:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202af6:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202afa:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202afe:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b02:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202b06:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202b08:	6f18                	ld	a4,24(a4)
    80202b0a:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202b0e:	692c                	ld	a1,80(a0)
    80202b10:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    80202b12:	0000e717          	auipc	a4,0xe
    80202b16:	36e73703          	ld	a4,878(a4) # 80210e80 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202b1a:	8f15                	sub	a4,a4,a3
    80202b1c:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202b1e:	577d                	li	a4,-1
    80202b20:	177e                	slli	a4,a4,0x3f
    80202b22:	8dd9                	or	a1,a1,a4
    80202b24:	02000537          	lui	a0,0x2000
    80202b28:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202b2a:	0536                	slli	a0,a0,0xd
    80202b2c:	9782                	jalr	a5
}
    80202b2e:	60a2                	ld	ra,8(sp)
    80202b30:	6402                	ld	s0,0(sp)
    80202b32:	0141                	addi	sp,sp,16
    80202b34:	8082                	ret

0000000080202b36 <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202b36:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202b3a:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b3c:	0a07d263          	bgez	a5,80202be0 <devintr+0xaa>
int devintr(void) {
    80202b40:	1101                	addi	sp,sp,-32
    80202b42:	ec06                	sd	ra,24(sp)
    80202b44:	e822                	sd	s0,16(sp)
    80202b46:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b48:	0ff7f713          	zext.b	a4,a5
    80202b4c:	46a5                	li	a3,9
    80202b4e:	00d70c63          	beq	a4,a3,80202b66 <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    80202b52:	577d                	li	a4,-1
    80202b54:	177e                	slli	a4,a4,0x3f
    80202b56:	0715                	addi	a4,a4,5
	else { return 0;}
    80202b58:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202b5a:	06e78d63          	beq	a5,a4,80202bd4 <devintr+0x9e>
}
    80202b5e:	60e2                	ld	ra,24(sp)
    80202b60:	6442                	ld	s0,16(sp)
    80202b62:	6105                	addi	sp,sp,32
    80202b64:	8082                	ret
    80202b66:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202b68:	00005097          	auipc	ra,0x5
    80202b6c:	e68080e7          	jalr	-408(ra) # 802079d0 <plic_claim>
    80202b70:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202b72:	47a9                	li	a5,10
    80202b74:	00f50963          	beq	a0,a5,80202b86 <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202b78:	4785                	li	a5,1
    80202b7a:	02f50e63          	beq	a0,a5,80202bb6 <devintr+0x80>
		return 1;
    80202b7e:	4505                	li	a0,1
		else if (irq) {
    80202b80:	e0a1                	bnez	s1,80202bc0 <devintr+0x8a>
    80202b82:	64a2                	ld	s1,8(sp)
    80202b84:	bfe9                	j	80202b5e <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202b86:	4501                	li	a0,0
    80202b88:	4581                	li	a1,0
    80202b8a:	4601                	li	a2,0
    80202b8c:	4681                	li	a3,0
    80202b8e:	4889                	li	a7,2
    80202b90:	00000073          	ecall
    80202b94:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202b96:	57fd                	li	a5,-1
    80202b98:	00f51a63          	bne	a0,a5,80202bac <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202b9c:	8526                	mv	a0,s1
    80202b9e:	00005097          	auipc	ra,0x5
    80202ba2:	e5c080e7          	jalr	-420(ra) # 802079fa <plic_complete>
		return 1;
    80202ba6:	4505                	li	a0,1
    80202ba8:	64a2                	ld	s1,8(sp)
    80202baa:	bf55                	j	80202b5e <devintr+0x28>
				consoleintr(c);
    80202bac:	00005097          	auipc	ra,0x5
    80202bb0:	070080e7          	jalr	112(ra) # 80207c1c <consoleintr>
    80202bb4:	b7e5                	j	80202b9c <devintr+0x66>
			disk_intr();
    80202bb6:	00003097          	auipc	ra,0x3
    80202bba:	380080e7          	jalr	896(ra) # 80205f36 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202bbe:	bff9                	j	80202b9c <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    80202bc0:	85a6                	mv	a1,s1
    80202bc2:	00008517          	auipc	a0,0x8
    80202bc6:	b3e50513          	addi	a0,a0,-1218 # 8020a700 <etext+0x700>
    80202bca:	ffffd097          	auipc	ra,0xffffd
    80202bce:	5c4080e7          	jalr	1476(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    80202bd2:	b7e9                	j	80202b9c <devintr+0x66>
		timer_tick();
    80202bd4:	00003097          	auipc	ra,0x3
    80202bd8:	2c8080e7          	jalr	712(ra) # 80205e9c <timer_tick>
		return 2;
    80202bdc:	4509                	li	a0,2
    80202bde:	b741                	j	80202b5e <devintr+0x28>
}
    80202be0:	8082                	ret

0000000080202be2 <usertrap>:
{
    80202be2:	7139                	addi	sp,sp,-64
    80202be4:	fc06                	sd	ra,56(sp)
    80202be6:	f822                	sd	s0,48(sp)
    80202be8:	0080                	addi	s0,sp,64
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202bea:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202bee:	1007f793          	andi	a5,a5,256
    80202bf2:	e7a5                	bnez	a5,80202c5a <usertrap+0x78>
    80202bf4:	f426                	sd	s1,40(sp)
    80202bf6:	f04a                	sd	s2,32(sp)
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202bf8:	0000e797          	auipc	a5,0xe
    80202bfc:	2907b783          	ld	a5,656(a5) # 80210e88 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202c00:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202c04:	fffff097          	auipc	ra,0xfffff
    80202c08:	004080e7          	jalr	4(ra) # 80201c08 <myproc>
    80202c0c:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202c0e:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202c10:	14102773          	csrr	a4,sepc
    80202c14:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202c16:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202c1a:	47a1                	li	a5,8
    80202c1c:	06f71263          	bne	a4,a5,80202c80 <usertrap+0x9e>
    if(p->killed)
    80202c20:	591c                	lw	a5,48(a0)
    80202c22:	eba9                	bnez	a5,80202c74 <usertrap+0x92>
    p->trapframe->epc += 4;
    80202c24:	70b8                	ld	a4,96(s1)
    80202c26:	6f1c                	ld	a5,24(a4)
    80202c28:	0791                	addi	a5,a5,4
    80202c2a:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202c2c:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202c30:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202c34:	10079073          	csrw	sstatus,a5
    syscall();
    80202c38:	00000097          	auipc	ra,0x0
    80202c3c:	788080e7          	jalr	1928(ra) # 802033c0 <syscall>
  if(p->killed)
    80202c40:	589c                	lw	a5,48(s1)
    80202c42:	24079463          	bnez	a5,80202e8a <usertrap+0x2a8>
  usertrapret();
    80202c46:	00000097          	auipc	ra,0x0
    80202c4a:	e52080e7          	jalr	-430(ra) # 80202a98 <usertrapret>
    80202c4e:	74a2                	ld	s1,40(sp)
    80202c50:	7902                	ld	s2,32(sp)
}
    80202c52:	70e2                	ld	ra,56(sp)
    80202c54:	7442                	ld	s0,48(sp)
    80202c56:	6121                	addi	sp,sp,64
    80202c58:	8082                	ret
    80202c5a:	f426                	sd	s1,40(sp)
    80202c5c:	f04a                	sd	s2,32(sp)
    80202c5e:	ec4e                	sd	s3,24(sp)
    80202c60:	e852                	sd	s4,16(sp)
    80202c62:	e456                	sd	s5,8(sp)
    panic("usertrap: not from user mode");
    80202c64:	00008517          	auipc	a0,0x8
    80202c68:	abc50513          	addi	a0,a0,-1348 # 8020a720 <etext+0x720>
    80202c6c:	ffffd097          	auipc	ra,0xffffd
    80202c70:	4d8080e7          	jalr	1240(ra) # 80200144 <panic>
      exit(-1);
    80202c74:	557d                	li	a0,-1
    80202c76:	fffff097          	auipc	ra,0xfffff
    80202c7a:	75a080e7          	jalr	1882(ra) # 802023d0 <exit>
    80202c7e:	b75d                	j	80202c24 <usertrap+0x42>
  } else if((which_dev = devintr()) != 0){
    80202c80:	00000097          	auipc	ra,0x0
    80202c84:	eb6080e7          	jalr	-330(ra) # 80202b36 <devintr>
    80202c88:	892a                	mv	s2,a0
    80202c8a:	1e051d63          	bnez	a0,80202e84 <usertrap+0x2a2>
    80202c8e:	ec4e                	sd	s3,24(sp)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202c90:	14202573          	csrr	a0,scause
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202c94:	143029f3          	csrr	s3,stval
    if (scause == 12 || scause == 13 || scause == 15) {
    80202c98:	ff450713          	addi	a4,a0,-12
    80202c9c:	4785                	li	a5,1
    80202c9e:	00e7f563          	bgeu	a5,a4,80202ca8 <usertrap+0xc6>
    80202ca2:	47bd                	li	a5,15
    80202ca4:	18f51763          	bne	a0,a5,80202e32 <usertrap+0x250>
    80202ca8:	17848793          	addi	a5,s1,376
{
    80202cac:	874a                	mv	a4,s2
      for (int i = 0; i < NVMA; i++) {
    80202cae:	45c1                	li	a1,16
    80202cb0:	a025                	j	80202cd8 <usertrap+0xf6>
    80202cb2:	6a42                	ld	s4,16(sp)
        printf("usertrap(): segfault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202cb4:	86ce                	mv	a3,s3
    80202cb6:	16048613          	addi	a2,s1,352
    80202cba:	5c8c                	lw	a1,56(s1)
    80202cbc:	00008517          	auipc	a0,0x8
    80202cc0:	a8450513          	addi	a0,a0,-1404 # 8020a740 <etext+0x740>
    80202cc4:	ffffd097          	auipc	ra,0xffffd
    80202cc8:	4ca080e7          	jalr	1226(ra) # 8020018e <printf>
        p->killed = 1;
    80202ccc:	aa61                	j	80202e64 <usertrap+0x282>
      for (int i = 0; i < NVMA; i++) {
    80202cce:	2705                	addiw	a4,a4,1
    80202cd0:	03078793          	addi	a5,a5,48
    80202cd4:	feb700e3          	beq	a4,a1,80202cb4 <usertrap+0xd2>
        if (p->vmas[i].valid && stval >= p->vmas[i].start && stval < p->vmas[i].end) {
    80202cd8:	4394                	lw	a3,0(a5)
    80202cda:	daf5                	beqz	a3,80202cce <usertrap+0xec>
    80202cdc:	6794                	ld	a3,8(a5)
    80202cde:	fed9e8e3          	bltu	s3,a3,80202cce <usertrap+0xec>
    80202ce2:	6b94                	ld	a3,16(a5)
    80202ce4:	fed9f5e3          	bgeu	s3,a3,80202cce <usertrap+0xec>
    80202ce8:	e852                	sd	s4,16(sp)
          v = &p->vmas[i];
    80202cea:	00171a13          	slli	s4,a4,0x1
    80202cee:	9a3a                	add	s4,s4,a4
    80202cf0:	0a12                	slli	s4,s4,0x4
    80202cf2:	178a0a13          	addi	s4,s4,376
    80202cf6:	9a26                	add	s4,s4,s1
      if (v == 0) {
    80202cf8:	fa0a0de3          	beqz	s4,80202cb2 <usertrap+0xd0>
        if (
    80202cfc:	47b1                	li	a5,12
    80202cfe:	02f50763          	beq	a0,a5,80202d2c <usertrap+0x14a>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202d02:	47b5                	li	a5,13
    80202d04:	02f50a63          	beq	a0,a5,80202d38 <usertrap+0x156>
          (scause == 15 && !(v->prot & PROT_WRITE))      // 写缺页，但 VMA 不可写
    80202d08:	018a2783          	lw	a5,24(s4)
    80202d0c:	8b89                	andi	a5,a5,2
    80202d0e:	eb9d                	bnez	a5,80202d44 <usertrap+0x162>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202d10:	86ce                	mv	a3,s3
    80202d12:	16048613          	addi	a2,s1,352
    80202d16:	5c8c                	lw	a1,56(s1)
    80202d18:	00008517          	auipc	a0,0x8
    80202d1c:	a5050513          	addi	a0,a0,-1456 # 8020a768 <etext+0x768>
    80202d20:	ffffd097          	auipc	ra,0xffffd
    80202d24:	46e080e7          	jalr	1134(ra) # 8020018e <printf>
          p->killed = 1;
    80202d28:	6a42                	ld	s4,16(sp)
    80202d2a:	aa2d                	j	80202e64 <usertrap+0x282>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202d2c:	018a2783          	lw	a5,24(s4)
    80202d30:	8b91                	andi	a5,a5,4
    80202d32:	dff9                	beqz	a5,80202d10 <usertrap+0x12e>
    80202d34:	e456                	sd	s5,8(sp)
    80202d36:	a801                	j	80202d46 <usertrap+0x164>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202d38:	018a2783          	lw	a5,24(s4)
    80202d3c:	8b85                	andi	a5,a5,1
    80202d3e:	dbe9                	beqz	a5,80202d10 <usertrap+0x12e>
    80202d40:	e456                	sd	s5,8(sp)
    80202d42:	a011                	j	80202d46 <usertrap+0x164>
    80202d44:	e456                	sd	s5,8(sp)
          char* mem = kalloc(); // 分配一页物理内存
    80202d46:	ffffe097          	auipc	ra,0xffffe
    80202d4a:	83c080e7          	jalr	-1988(ra) # 80200582 <kalloc>
    80202d4e:	8aaa                	mv	s5,a0
          if (mem == 0) {
    80202d50:	cd41                	beqz	a0,80202de8 <usertrap+0x206>
          uint64 va_page_start = PGROUNDDOWN(stval); // 计算缺页所在页的起始地址
    80202d52:	77fd                	lui	a5,0xfffff
    80202d54:	00f9f9b3          	and	s3,s3,a5
            memset(mem, 0, PGSIZE); 
    80202d58:	6605                	lui	a2,0x1
    80202d5a:	4581                	li	a1,0
    80202d5c:	ffffe097          	auipc	ra,0xffffe
    80202d60:	a2e080e7          	jalr	-1490(ra) # 8020078a <memset>
            if (v->vm_file) {
    80202d64:	020a3783          	ld	a5,32(s4)
    80202d68:	cf95                	beqz	a5,80202da4 <usertrap+0x1c2>
              elock(v->vm_file->ep); // 必须加锁
    80202d6a:	6f88                	ld	a0,24(a5)
    80202d6c:	00004097          	auipc	ra,0x4
    80202d70:	3a4080e7          	jalr	932(ra) # 80207110 <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80202d74:	028a3783          	ld	a5,40(s4)
    80202d78:	97ce                	add	a5,a5,s3
    80202d7a:	008a3683          	ld	a3,8(s4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80202d7e:	020a3503          	ld	a0,32(s4)
    80202d82:	6705                	lui	a4,0x1
    80202d84:	40d786bb          	subw	a3,a5,a3
    80202d88:	8656                	mv	a2,s5
    80202d8a:	4581                	li	a1,0
    80202d8c:	6d08                	ld	a0,24(a0)
    80202d8e:	00004097          	auipc	ra,0x4
    80202d92:	a48080e7          	jalr	-1464(ra) # 802067d6 <eread>
              eunlock(v->vm_file->ep);
    80202d96:	020a3783          	ld	a5,32(s4)
    80202d9a:	6f88                	ld	a0,24(a5)
    80202d9c:	00004097          	auipc	ra,0x4
    80202da0:	3aa080e7          	jalr	938(ra) # 80207146 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202da4:	018a2783          	lw	a5,24(s4)
    80202da8:	0017f713          	andi	a4,a5,1
    80202dac:	4a4d                	li	s4,19
    80202dae:	e311                	bnez	a4,80202db2 <usertrap+0x1d0>
            int pte_flags = PTE_U | PTE_V; // PTE_V 必须有，PTE_U 表示用户态可访问
    80202db0:	4a45                	li	s4,17
            if (v->prot & PROT_WRITE) pte_flags |= PTE_W;
    80202db2:	0027f713          	andi	a4,a5,2
    80202db6:	c319                	beqz	a4,80202dbc <usertrap+0x1da>
    80202db8:	004a6a13          	ori	s4,s4,4
            if (v->prot & PROT_EXEC) pte_flags |= PTE_X;
    80202dbc:	8b91                	andi	a5,a5,4
    80202dbe:	c399                	beqz	a5,80202dc4 <usertrap+0x1e2>
    80202dc0:	008a6a13          	ori	s4,s4,8
            if (mappages(p->pagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags) != 0) {
    80202dc4:	8752                	mv	a4,s4
    80202dc6:	86d6                	mv	a3,s5
    80202dc8:	6605                	lui	a2,0x1
    80202dca:	85ce                	mv	a1,s3
    80202dcc:	68a8                	ld	a0,80(s1)
    80202dce:	ffffe097          	auipc	ra,0xffffe
    80202dd2:	eba080e7          	jalr	-326(ra) # 80200c88 <mappages>
    80202dd6:	c505                	beqz	a0,80202dfe <usertrap+0x21c>
              kfree(mem);
    80202dd8:	8556                	mv	a0,s5
    80202dda:	ffffd097          	auipc	ra,0xffffd
    80202dde:	68e080e7          	jalr	1678(ra) # 80200468 <kfree>
              p->killed = 1;
    80202de2:	6a42                	ld	s4,16(sp)
    80202de4:	6aa2                	ld	s5,8(sp)
    80202de6:	a8bd                	j	80202e64 <usertrap+0x282>
            printf("usertrap(): out of memory\n");
    80202de8:	00008517          	auipc	a0,0x8
    80202dec:	9b050513          	addi	a0,a0,-1616 # 8020a798 <etext+0x798>
    80202df0:	ffffd097          	auipc	ra,0xffffd
    80202df4:	39e080e7          	jalr	926(ra) # 8020018e <printf>
            p->killed = 1;
    80202df8:	6a42                	ld	s4,16(sp)
    80202dfa:	6aa2                	ld	s5,8(sp)
    80202dfc:	a0a5                	j	80202e64 <usertrap+0x282>
            else if (mappages(p->kpagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags & ~PTE_U) != 0) {
    80202dfe:	fefa7713          	andi	a4,s4,-17
    80202e02:	86d6                	mv	a3,s5
    80202e04:	6605                	lui	a2,0x1
    80202e06:	85ce                	mv	a1,s3
    80202e08:	6ca8                	ld	a0,88(s1)
    80202e0a:	ffffe097          	auipc	ra,0xffffe
    80202e0e:	e7e080e7          	jalr	-386(ra) # 80200c88 <mappages>
    80202e12:	e509                	bnez	a0,80202e1c <usertrap+0x23a>
    80202e14:	69e2                	ld	s3,24(sp)
    80202e16:	6a42                	ld	s4,16(sp)
    80202e18:	6aa2                	ld	s5,8(sp)
    80202e1a:	b51d                	j	80202c40 <usertrap+0x5e>
              vmunmap(p->pagetable, va_page_start, 1, 1); 
    80202e1c:	4685                	li	a3,1
    80202e1e:	4605                	li	a2,1
    80202e20:	85ce                	mv	a1,s3
    80202e22:	68a8                	ld	a0,80(s1)
    80202e24:	ffffe097          	auipc	ra,0xffffe
    80202e28:	01e080e7          	jalr	30(ra) # 80200e42 <vmunmap>
              p->killed = 1;
    80202e2c:	6a42                	ld	s4,16(sp)
    80202e2e:	6aa2                	ld	s5,8(sp)
    80202e30:	a815                	j	80202e64 <usertrap+0x282>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202e32:	142025f3          	csrr	a1,scause
      printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202e36:	16048693          	addi	a3,s1,352
    80202e3a:	5c90                	lw	a2,56(s1)
    80202e3c:	00008517          	auipc	a0,0x8
    80202e40:	97c50513          	addi	a0,a0,-1668 # 8020a7b8 <etext+0x7b8>
    80202e44:	ffffd097          	auipc	ra,0xffffd
    80202e48:	34a080e7          	jalr	842(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202e4c:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202e50:	14302673          	csrr	a2,stval
      printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202e54:	00008517          	auipc	a0,0x8
    80202e58:	99450513          	addi	a0,a0,-1644 # 8020a7e8 <etext+0x7e8>
    80202e5c:	ffffd097          	auipc	ra,0xffffd
    80202e60:	332080e7          	jalr	818(ra) # 8020018e <printf>
            p->killed = 1;
    80202e64:	4785                	li	a5,1
    80202e66:	d89c                	sw	a5,48(s1)
  if(p->killed)
    80202e68:	69e2                	ld	s3,24(sp)
    exit(-1);
    80202e6a:	557d                	li	a0,-1
    80202e6c:	fffff097          	auipc	ra,0xfffff
    80202e70:	564080e7          	jalr	1380(ra) # 802023d0 <exit>
  if(which_dev == 2)
    80202e74:	4789                	li	a5,2
    80202e76:	dcf918e3          	bne	s2,a5,80202c46 <usertrap+0x64>
    yield();
    80202e7a:	fffff097          	auipc	ra,0xfffff
    80202e7e:	660080e7          	jalr	1632(ra) # 802024da <yield>
    80202e82:	b3d1                	j	80202c46 <usertrap+0x64>
  if(p->killed)
    80202e84:	589c                	lw	a5,48(s1)
    80202e86:	d7fd                	beqz	a5,80202e74 <usertrap+0x292>
    80202e88:	b7cd                	j	80202e6a <usertrap+0x288>
    80202e8a:	4901                	li	s2,0
    80202e8c:	bff9                	j	80202e6a <usertrap+0x288>

0000000080202e8e <kerneltrap>:
kerneltrap() {
    80202e8e:	7179                	addi	sp,sp,-48
    80202e90:	f406                	sd	ra,40(sp)
    80202e92:	f022                	sd	s0,32(sp)
    80202e94:	ec26                	sd	s1,24(sp)
    80202e96:	e84a                	sd	s2,16(sp)
    80202e98:	e44e                	sd	s3,8(sp)
    80202e9a:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202e9c:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ea0:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202ea4:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202ea8:	1004f793          	andi	a5,s1,256
    80202eac:	cb85                	beqz	a5,80202edc <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202eae:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202eb2:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202eb4:	ef85                	bnez	a5,80202eec <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202eb6:	00000097          	auipc	ra,0x0
    80202eba:	c80080e7          	jalr	-896(ra) # 80202b36 <devintr>
    80202ebe:	cd1d                	beqz	a0,80202efc <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202ec0:	4789                	li	a5,2
    80202ec2:	08f50b63          	beq	a0,a5,80202f58 <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202ec6:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202eca:	10049073          	csrw	sstatus,s1
}
    80202ece:	70a2                	ld	ra,40(sp)
    80202ed0:	7402                	ld	s0,32(sp)
    80202ed2:	64e2                	ld	s1,24(sp)
    80202ed4:	6942                	ld	s2,16(sp)
    80202ed6:	69a2                	ld	s3,8(sp)
    80202ed8:	6145                	addi	sp,sp,48
    80202eda:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202edc:	00008517          	auipc	a0,0x8
    80202ee0:	92c50513          	addi	a0,a0,-1748 # 8020a808 <etext+0x808>
    80202ee4:	ffffd097          	auipc	ra,0xffffd
    80202ee8:	260080e7          	jalr	608(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202eec:	00008517          	auipc	a0,0x8
    80202ef0:	94450513          	addi	a0,a0,-1724 # 8020a830 <etext+0x830>
    80202ef4:	ffffd097          	auipc	ra,0xffffd
    80202ef8:	250080e7          	jalr	592(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202efc:	85ce                	mv	a1,s3
    80202efe:	00008517          	auipc	a0,0x8
    80202f02:	95250513          	addi	a0,a0,-1710 # 8020a850 <etext+0x850>
    80202f06:	ffffd097          	auipc	ra,0xffffd
    80202f0a:	288080e7          	jalr	648(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202f0e:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202f12:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202f16:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202f18:	00008517          	auipc	a0,0x8
    80202f1c:	94850513          	addi	a0,a0,-1720 # 8020a860 <etext+0x860>
    80202f20:	ffffd097          	auipc	ra,0xffffd
    80202f24:	26e080e7          	jalr	622(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202f28:	fffff097          	auipc	ra,0xfffff
    80202f2c:	ce0080e7          	jalr	-800(ra) # 80201c08 <myproc>
    if (p != 0) {
    80202f30:	cd01                	beqz	a0,80202f48 <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202f32:	16050613          	addi	a2,a0,352
    80202f36:	5d0c                	lw	a1,56(a0)
    80202f38:	00008517          	auipc	a0,0x8
    80202f3c:	94850513          	addi	a0,a0,-1720 # 8020a880 <etext+0x880>
    80202f40:	ffffd097          	auipc	ra,0xffffd
    80202f44:	24e080e7          	jalr	590(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202f48:	00008517          	auipc	a0,0x8
    80202f4c:	95050513          	addi	a0,a0,-1712 # 8020a898 <etext+0x898>
    80202f50:	ffffd097          	auipc	ra,0xffffd
    80202f54:	1f4080e7          	jalr	500(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202f58:	fffff097          	auipc	ra,0xfffff
    80202f5c:	cb0080e7          	jalr	-848(ra) # 80201c08 <myproc>
    80202f60:	d13d                	beqz	a0,80202ec6 <kerneltrap+0x38>
    80202f62:	fffff097          	auipc	ra,0xfffff
    80202f66:	ca6080e7          	jalr	-858(ra) # 80201c08 <myproc>
    80202f6a:	4d18                	lw	a4,24(a0)
    80202f6c:	478d                	li	a5,3
    80202f6e:	f4f71ce3          	bne	a4,a5,80202ec6 <kerneltrap+0x38>
    yield();
    80202f72:	fffff097          	auipc	ra,0xfffff
    80202f76:	568080e7          	jalr	1384(ra) # 802024da <yield>
    80202f7a:	b7b1                	j	80202ec6 <kerneltrap+0x38>

0000000080202f7c <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202f7c:	1101                	addi	sp,sp,-32
    80202f7e:	ec06                	sd	ra,24(sp)
    80202f80:	e822                	sd	s0,16(sp)
    80202f82:	e426                	sd	s1,8(sp)
    80202f84:	1000                	addi	s0,sp,32
    80202f86:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202f88:	792c                	ld	a1,112(a0)
    80202f8a:	00008517          	auipc	a0,0x8
    80202f8e:	91e50513          	addi	a0,a0,-1762 # 8020a8a8 <etext+0x8a8>
    80202f92:	ffffd097          	auipc	ra,0xffffd
    80202f96:	1fc080e7          	jalr	508(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202f9a:	7cac                	ld	a1,120(s1)
    80202f9c:	00008517          	auipc	a0,0x8
    80202fa0:	91450513          	addi	a0,a0,-1772 # 8020a8b0 <etext+0x8b0>
    80202fa4:	ffffd097          	auipc	ra,0xffffd
    80202fa8:	1ea080e7          	jalr	490(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202fac:	60cc                	ld	a1,128(s1)
    80202fae:	00008517          	auipc	a0,0x8
    80202fb2:	90a50513          	addi	a0,a0,-1782 # 8020a8b8 <etext+0x8b8>
    80202fb6:	ffffd097          	auipc	ra,0xffffd
    80202fba:	1d8080e7          	jalr	472(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202fbe:	64cc                	ld	a1,136(s1)
    80202fc0:	00008517          	auipc	a0,0x8
    80202fc4:	90050513          	addi	a0,a0,-1792 # 8020a8c0 <etext+0x8c0>
    80202fc8:	ffffd097          	auipc	ra,0xffffd
    80202fcc:	1c6080e7          	jalr	454(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202fd0:	68cc                	ld	a1,144(s1)
    80202fd2:	00008517          	auipc	a0,0x8
    80202fd6:	8f650513          	addi	a0,a0,-1802 # 8020a8c8 <etext+0x8c8>
    80202fda:	ffffd097          	auipc	ra,0xffffd
    80202fde:	1b4080e7          	jalr	436(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202fe2:	6ccc                	ld	a1,152(s1)
    80202fe4:	00008517          	auipc	a0,0x8
    80202fe8:	8ec50513          	addi	a0,a0,-1812 # 8020a8d0 <etext+0x8d0>
    80202fec:	ffffd097          	auipc	ra,0xffffd
    80202ff0:	1a2080e7          	jalr	418(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202ff4:	70cc                	ld	a1,160(s1)
    80202ff6:	00008517          	auipc	a0,0x8
    80202ffa:	8e250513          	addi	a0,a0,-1822 # 8020a8d8 <etext+0x8d8>
    80202ffe:	ffffd097          	auipc	ra,0xffffd
    80203002:	190080e7          	jalr	400(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80203006:	74cc                	ld	a1,168(s1)
    80203008:	00008517          	auipc	a0,0x8
    8020300c:	8d850513          	addi	a0,a0,-1832 # 8020a8e0 <etext+0x8e0>
    80203010:	ffffd097          	auipc	ra,0xffffd
    80203014:	17e080e7          	jalr	382(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80203018:	64ac                	ld	a1,72(s1)
    8020301a:	00008517          	auipc	a0,0x8
    8020301e:	8ce50513          	addi	a0,a0,-1842 # 8020a8e8 <etext+0x8e8>
    80203022:	ffffd097          	auipc	ra,0xffffd
    80203026:	16c080e7          	jalr	364(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    8020302a:	68ac                	ld	a1,80(s1)
    8020302c:	00008517          	auipc	a0,0x8
    80203030:	8c450513          	addi	a0,a0,-1852 # 8020a8f0 <etext+0x8f0>
    80203034:	ffffd097          	auipc	ra,0xffffd
    80203038:	15a080e7          	jalr	346(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    8020303c:	6cac                	ld	a1,88(s1)
    8020303e:	00008517          	auipc	a0,0x8
    80203042:	8ba50513          	addi	a0,a0,-1862 # 8020a8f8 <etext+0x8f8>
    80203046:	ffffd097          	auipc	ra,0xffffd
    8020304a:	148080e7          	jalr	328(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    8020304e:	1004b583          	ld	a1,256(s1)
    80203052:	00008517          	auipc	a0,0x8
    80203056:	8ae50513          	addi	a0,a0,-1874 # 8020a900 <etext+0x900>
    8020305a:	ffffd097          	auipc	ra,0xffffd
    8020305e:	134080e7          	jalr	308(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80203062:	1084b583          	ld	a1,264(s1)
    80203066:	00008517          	auipc	a0,0x8
    8020306a:	8a250513          	addi	a0,a0,-1886 # 8020a908 <etext+0x908>
    8020306e:	ffffd097          	auipc	ra,0xffffd
    80203072:	120080e7          	jalr	288(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80203076:	1104b583          	ld	a1,272(s1)
    8020307a:	00008517          	auipc	a0,0x8
    8020307e:	89650513          	addi	a0,a0,-1898 # 8020a910 <etext+0x910>
    80203082:	ffffd097          	auipc	ra,0xffffd
    80203086:	10c080e7          	jalr	268(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    8020308a:	1184b583          	ld	a1,280(s1)
    8020308e:	00008517          	auipc	a0,0x8
    80203092:	88a50513          	addi	a0,a0,-1910 # 8020a918 <etext+0x918>
    80203096:	ffffd097          	auipc	ra,0xffffd
    8020309a:	0f8080e7          	jalr	248(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    8020309e:	70ac                	ld	a1,96(s1)
    802030a0:	00008517          	auipc	a0,0x8
    802030a4:	88050513          	addi	a0,a0,-1920 # 8020a920 <etext+0x920>
    802030a8:	ffffd097          	auipc	ra,0xffffd
    802030ac:	0e6080e7          	jalr	230(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    802030b0:	74ac                	ld	a1,104(s1)
    802030b2:	00008517          	auipc	a0,0x8
    802030b6:	87650513          	addi	a0,a0,-1930 # 8020a928 <etext+0x928>
    802030ba:	ffffd097          	auipc	ra,0xffffd
    802030be:	0d4080e7          	jalr	212(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    802030c2:	78cc                	ld	a1,176(s1)
    802030c4:	00008517          	auipc	a0,0x8
    802030c8:	86c50513          	addi	a0,a0,-1940 # 8020a930 <etext+0x930>
    802030cc:	ffffd097          	auipc	ra,0xffffd
    802030d0:	0c2080e7          	jalr	194(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    802030d4:	7ccc                	ld	a1,184(s1)
    802030d6:	00008517          	auipc	a0,0x8
    802030da:	86250513          	addi	a0,a0,-1950 # 8020a938 <etext+0x938>
    802030de:	ffffd097          	auipc	ra,0xffffd
    802030e2:	0b0080e7          	jalr	176(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    802030e6:	60ec                	ld	a1,192(s1)
    802030e8:	00008517          	auipc	a0,0x8
    802030ec:	85850513          	addi	a0,a0,-1960 # 8020a940 <etext+0x940>
    802030f0:	ffffd097          	auipc	ra,0xffffd
    802030f4:	09e080e7          	jalr	158(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    802030f8:	64ec                	ld	a1,200(s1)
    802030fa:	00008517          	auipc	a0,0x8
    802030fe:	84e50513          	addi	a0,a0,-1970 # 8020a948 <etext+0x948>
    80203102:	ffffd097          	auipc	ra,0xffffd
    80203106:	08c080e7          	jalr	140(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    8020310a:	68ec                	ld	a1,208(s1)
    8020310c:	00008517          	auipc	a0,0x8
    80203110:	84450513          	addi	a0,a0,-1980 # 8020a950 <etext+0x950>
    80203114:	ffffd097          	auipc	ra,0xffffd
    80203118:	07a080e7          	jalr	122(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    8020311c:	6cec                	ld	a1,216(s1)
    8020311e:	00008517          	auipc	a0,0x8
    80203122:	83a50513          	addi	a0,a0,-1990 # 8020a958 <etext+0x958>
    80203126:	ffffd097          	auipc	ra,0xffffd
    8020312a:	068080e7          	jalr	104(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    8020312e:	70ec                	ld	a1,224(s1)
    80203130:	00008517          	auipc	a0,0x8
    80203134:	83050513          	addi	a0,a0,-2000 # 8020a960 <etext+0x960>
    80203138:	ffffd097          	auipc	ra,0xffffd
    8020313c:	056080e7          	jalr	86(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80203140:	74ec                	ld	a1,232(s1)
    80203142:	00008517          	auipc	a0,0x8
    80203146:	82650513          	addi	a0,a0,-2010 # 8020a968 <etext+0x968>
    8020314a:	ffffd097          	auipc	ra,0xffffd
    8020314e:	044080e7          	jalr	68(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80203152:	78ec                	ld	a1,240(s1)
    80203154:	00008517          	auipc	a0,0x8
    80203158:	81c50513          	addi	a0,a0,-2020 # 8020a970 <etext+0x970>
    8020315c:	ffffd097          	auipc	ra,0xffffd
    80203160:	032080e7          	jalr	50(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80203164:	7cec                	ld	a1,248(s1)
    80203166:	00008517          	auipc	a0,0x8
    8020316a:	81a50513          	addi	a0,a0,-2022 # 8020a980 <etext+0x980>
    8020316e:	ffffd097          	auipc	ra,0xffffd
    80203172:	020080e7          	jalr	32(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80203176:	748c                	ld	a1,40(s1)
    80203178:	00007517          	auipc	a0,0x7
    8020317c:	49050513          	addi	a0,a0,1168 # 8020a608 <etext+0x608>
    80203180:	ffffd097          	auipc	ra,0xffffd
    80203184:	00e080e7          	jalr	14(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80203188:	788c                	ld	a1,48(s1)
    8020318a:	00008517          	auipc	a0,0x8
    8020318e:	80650513          	addi	a0,a0,-2042 # 8020a990 <etext+0x990>
    80203192:	ffffd097          	auipc	ra,0xffffd
    80203196:	ffc080e7          	jalr	-4(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    8020319a:	7c8c                	ld	a1,56(s1)
    8020319c:	00007517          	auipc	a0,0x7
    802031a0:	7fc50513          	addi	a0,a0,2044 # 8020a998 <etext+0x998>
    802031a4:	ffffd097          	auipc	ra,0xffffd
    802031a8:	fea080e7          	jalr	-22(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    802031ac:	60ac                	ld	a1,64(s1)
    802031ae:	00007517          	auipc	a0,0x7
    802031b2:	7f250513          	addi	a0,a0,2034 # 8020a9a0 <etext+0x9a0>
    802031b6:	ffffd097          	auipc	ra,0xffffd
    802031ba:	fd8080e7          	jalr	-40(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    802031be:	6c8c                	ld	a1,24(s1)
    802031c0:	00007517          	auipc	a0,0x7
    802031c4:	7e850513          	addi	a0,a0,2024 # 8020a9a8 <etext+0x9a8>
    802031c8:	ffffd097          	auipc	ra,0xffffd
    802031cc:	fc6080e7          	jalr	-58(ra) # 8020018e <printf>
}
    802031d0:	60e2                	ld	ra,24(sp)
    802031d2:	6442                	ld	s0,16(sp)
    802031d4:	64a2                	ld	s1,8(sp)
    802031d6:	6105                	addi	sp,sp,32
    802031d8:	8082                	ret

00000000802031da <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    802031da:	1101                	addi	sp,sp,-32
    802031dc:	ec06                	sd	ra,24(sp)
    802031de:	e822                	sd	s0,16(sp)
    802031e0:	e426                	sd	s1,8(sp)
    802031e2:	1000                	addi	s0,sp,32
    802031e4:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    802031e6:	fffff097          	auipc	ra,0xfffff
    802031ea:	a22080e7          	jalr	-1502(ra) # 80201c08 <myproc>
  switch (n) {
    802031ee:	4795                	li	a5,5
    802031f0:	0497e163          	bltu	a5,s1,80203232 <argraw+0x58>
    802031f4:	048a                	slli	s1,s1,0x2
    802031f6:	00008717          	auipc	a4,0x8
    802031fa:	c6e70713          	addi	a4,a4,-914 # 8020ae64 <digits+0x14>
    802031fe:	94ba                	add	s1,s1,a4
    80203200:	409c                	lw	a5,0(s1)
    80203202:	97ba                	add	a5,a5,a4
    80203204:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80203206:	713c                	ld	a5,96(a0)
    80203208:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    8020320a:	60e2                	ld	ra,24(sp)
    8020320c:	6442                	ld	s0,16(sp)
    8020320e:	64a2                	ld	s1,8(sp)
    80203210:	6105                	addi	sp,sp,32
    80203212:	8082                	ret
    return p->trapframe->a1;
    80203214:	713c                	ld	a5,96(a0)
    80203216:	7fa8                	ld	a0,120(a5)
    80203218:	bfcd                	j	8020320a <argraw+0x30>
    return p->trapframe->a2;
    8020321a:	713c                	ld	a5,96(a0)
    8020321c:	63c8                	ld	a0,128(a5)
    8020321e:	b7f5                	j	8020320a <argraw+0x30>
    return p->trapframe->a3;
    80203220:	713c                	ld	a5,96(a0)
    80203222:	67c8                	ld	a0,136(a5)
    80203224:	b7dd                	j	8020320a <argraw+0x30>
    return p->trapframe->a4;
    80203226:	713c                	ld	a5,96(a0)
    80203228:	6bc8                	ld	a0,144(a5)
    8020322a:	b7c5                	j	8020320a <argraw+0x30>
    return p->trapframe->a5;
    8020322c:	713c                	ld	a5,96(a0)
    8020322e:	6fc8                	ld	a0,152(a5)
    80203230:	bfe9                	j	8020320a <argraw+0x30>
  panic("argraw");
    80203232:	00007517          	auipc	a0,0x7
    80203236:	78650513          	addi	a0,a0,1926 # 8020a9b8 <etext+0x9b8>
    8020323a:	ffffd097          	auipc	ra,0xffffd
    8020323e:	f0a080e7          	jalr	-246(ra) # 80200144 <panic>

0000000080203242 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80203242:	7179                	addi	sp,sp,-48
    80203244:	f406                	sd	ra,40(sp)
    80203246:	f022                	sd	s0,32(sp)
    80203248:	ec26                	sd	s1,24(sp)
    8020324a:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    8020324c:	4501                	li	a0,0
    8020324e:	00000097          	auipc	ra,0x0
    80203252:	f8c080e7          	jalr	-116(ra) # 802031da <argraw>
    80203256:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80203258:	ffffd097          	auipc	ra,0xffffd
    8020325c:	390080e7          	jalr	912(ra) # 802005e8 <freemem_amount>
    80203260:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80203264:	fffff097          	auipc	ra,0xfffff
    80203268:	626080e7          	jalr	1574(ra) # 8020288a <procnum>
    8020326c:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80203270:	4641                	li	a2,16
    80203272:	fd040593          	addi	a1,s0,-48
    80203276:	8526                	mv	a0,s1
    80203278:	ffffe097          	auipc	ra,0xffffe
    8020327c:	156080e7          	jalr	342(ra) # 802013ce <copyout2>
    return -1;
  }

  return 0;
    80203280:	957d                	srai	a0,a0,0x3f
    80203282:	70a2                	ld	ra,40(sp)
    80203284:	7402                	ld	s0,32(sp)
    80203286:	64e2                	ld	s1,24(sp)
    80203288:	6145                	addi	sp,sp,48
    8020328a:	8082                	ret

000000008020328c <fetchaddr>:
{
    8020328c:	1101                	addi	sp,sp,-32
    8020328e:	ec06                	sd	ra,24(sp)
    80203290:	e822                	sd	s0,16(sp)
    80203292:	e426                	sd	s1,8(sp)
    80203294:	e04a                	sd	s2,0(sp)
    80203296:	1000                	addi	s0,sp,32
    80203298:	84aa                	mv	s1,a0
    8020329a:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020329c:	fffff097          	auipc	ra,0xfffff
    802032a0:	96c080e7          	jalr	-1684(ra) # 80201c08 <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    802032a4:	653c                	ld	a5,72(a0)
    802032a6:	02f4f763          	bgeu	s1,a5,802032d4 <fetchaddr+0x48>
    802032aa:	00848713          	addi	a4,s1,8
    802032ae:	02e7e563          	bltu	a5,a4,802032d8 <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    802032b2:	4621                	li	a2,8
    802032b4:	85a6                	mv	a1,s1
    802032b6:	854a                	mv	a0,s2
    802032b8:	ffffe097          	auipc	ra,0xffffe
    802032bc:	1e2080e7          	jalr	482(ra) # 8020149a <copyin2>
    802032c0:	00a03533          	snez	a0,a0
    802032c4:	40a00533          	neg	a0,a0
}
    802032c8:	60e2                	ld	ra,24(sp)
    802032ca:	6442                	ld	s0,16(sp)
    802032cc:	64a2                	ld	s1,8(sp)
    802032ce:	6902                	ld	s2,0(sp)
    802032d0:	6105                	addi	sp,sp,32
    802032d2:	8082                	ret
    return -1;
    802032d4:	557d                	li	a0,-1
    802032d6:	bfcd                	j	802032c8 <fetchaddr+0x3c>
    802032d8:	557d                	li	a0,-1
    802032da:	b7fd                	j	802032c8 <fetchaddr+0x3c>

00000000802032dc <fetchstr>:
{
    802032dc:	1101                	addi	sp,sp,-32
    802032de:	ec06                	sd	ra,24(sp)
    802032e0:	e822                	sd	s0,16(sp)
    802032e2:	e426                	sd	s1,8(sp)
    802032e4:	1000                	addi	s0,sp,32
    802032e6:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    802032e8:	85aa                	mv	a1,a0
    802032ea:	8526                	mv	a0,s1
    802032ec:	ffffe097          	auipc	ra,0xffffe
    802032f0:	2bc080e7          	jalr	700(ra) # 802015a8 <copyinstr2>
  if(err < 0)
    802032f4:	00054763          	bltz	a0,80203302 <fetchstr+0x26>
  return strlen(buf);
    802032f8:	8526                	mv	a0,s1
    802032fa:	ffffd097          	auipc	ra,0xffffd
    802032fe:	60c080e7          	jalr	1548(ra) # 80200906 <strlen>
}
    80203302:	60e2                	ld	ra,24(sp)
    80203304:	6442                	ld	s0,16(sp)
    80203306:	64a2                	ld	s1,8(sp)
    80203308:	6105                	addi	sp,sp,32
    8020330a:	8082                	ret

000000008020330c <argint>:
{
    8020330c:	1101                	addi	sp,sp,-32
    8020330e:	ec06                	sd	ra,24(sp)
    80203310:	e822                	sd	s0,16(sp)
    80203312:	e426                	sd	s1,8(sp)
    80203314:	1000                	addi	s0,sp,32
    80203316:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80203318:	00000097          	auipc	ra,0x0
    8020331c:	ec2080e7          	jalr	-318(ra) # 802031da <argraw>
    80203320:	c088                	sw	a0,0(s1)
}
    80203322:	4501                	li	a0,0
    80203324:	60e2                	ld	ra,24(sp)
    80203326:	6442                	ld	s0,16(sp)
    80203328:	64a2                	ld	s1,8(sp)
    8020332a:	6105                	addi	sp,sp,32
    8020332c:	8082                	ret

000000008020332e <sys_test_proc>:
sys_test_proc(void) {
    8020332e:	1101                	addi	sp,sp,-32
    80203330:	ec06                	sd	ra,24(sp)
    80203332:	e822                	sd	s0,16(sp)
    80203334:	1000                	addi	s0,sp,32
    argint(0, &n);
    80203336:	fec40593          	addi	a1,s0,-20
    8020333a:	4501                	li	a0,0
    8020333c:	00000097          	auipc	ra,0x0
    80203340:	fd0080e7          	jalr	-48(ra) # 8020330c <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80203344:	fffff097          	auipc	ra,0xfffff
    80203348:	8c4080e7          	jalr	-1852(ra) # 80201c08 <myproc>
    8020334c:	8612                	mv	a2,tp
    8020334e:	fec42683          	lw	a3,-20(s0)
    80203352:	5d0c                	lw	a1,56(a0)
    80203354:	00007517          	auipc	a0,0x7
    80203358:	66c50513          	addi	a0,a0,1644 # 8020a9c0 <etext+0x9c0>
    8020335c:	ffffd097          	auipc	ra,0xffffd
    80203360:	e32080e7          	jalr	-462(ra) # 8020018e <printf>
}
    80203364:	4501                	li	a0,0
    80203366:	60e2                	ld	ra,24(sp)
    80203368:	6442                	ld	s0,16(sp)
    8020336a:	6105                	addi	sp,sp,32
    8020336c:	8082                	ret

000000008020336e <argaddr>:
{
    8020336e:	1101                	addi	sp,sp,-32
    80203370:	ec06                	sd	ra,24(sp)
    80203372:	e822                	sd	s0,16(sp)
    80203374:	e426                	sd	s1,8(sp)
    80203376:	1000                	addi	s0,sp,32
    80203378:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8020337a:	00000097          	auipc	ra,0x0
    8020337e:	e60080e7          	jalr	-416(ra) # 802031da <argraw>
    80203382:	e088                	sd	a0,0(s1)
}
    80203384:	4501                	li	a0,0
    80203386:	60e2                	ld	ra,24(sp)
    80203388:	6442                	ld	s0,16(sp)
    8020338a:	64a2                	ld	s1,8(sp)
    8020338c:	6105                	addi	sp,sp,32
    8020338e:	8082                	ret

0000000080203390 <argstr>:
{
    80203390:	1101                	addi	sp,sp,-32
    80203392:	ec06                	sd	ra,24(sp)
    80203394:	e822                	sd	s0,16(sp)
    80203396:	e426                	sd	s1,8(sp)
    80203398:	e04a                	sd	s2,0(sp)
    8020339a:	1000                	addi	s0,sp,32
    8020339c:	84ae                	mv	s1,a1
    8020339e:	8932                	mv	s2,a2
  *ip = argraw(n);
    802033a0:	00000097          	auipc	ra,0x0
    802033a4:	e3a080e7          	jalr	-454(ra) # 802031da <argraw>
  return fetchstr(addr, buf, max);
    802033a8:	864a                	mv	a2,s2
    802033aa:	85a6                	mv	a1,s1
    802033ac:	00000097          	auipc	ra,0x0
    802033b0:	f30080e7          	jalr	-208(ra) # 802032dc <fetchstr>
}
    802033b4:	60e2                	ld	ra,24(sp)
    802033b6:	6442                	ld	s0,16(sp)
    802033b8:	64a2                	ld	s1,8(sp)
    802033ba:	6902                	ld	s2,0(sp)
    802033bc:	6105                	addi	sp,sp,32
    802033be:	8082                	ret

00000000802033c0 <syscall>:
{
    802033c0:	7179                	addi	sp,sp,-48
    802033c2:	f406                	sd	ra,40(sp)
    802033c4:	f022                	sd	s0,32(sp)
    802033c6:	ec26                	sd	s1,24(sp)
    802033c8:	e84a                	sd	s2,16(sp)
    802033ca:	e44e                	sd	s3,8(sp)
    802033cc:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802033ce:	fffff097          	auipc	ra,0xfffff
    802033d2:	83a080e7          	jalr	-1990(ra) # 80201c08 <myproc>
    802033d6:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    802033d8:	06053903          	ld	s2,96(a0)
    802033dc:	0a893783          	ld	a5,168(s2)
    802033e0:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    802033e4:	37fd                	addiw	a5,a5,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc9fff>
    802033e6:	10300713          	li	a4,259
    802033ea:	04f76763          	bltu	a4,a5,80203438 <syscall+0x78>
    802033ee:	00399713          	slli	a4,s3,0x3
    802033f2:	0000d797          	auipc	a5,0xd
    802033f6:	b4678793          	addi	a5,a5,-1210 # 8020ff38 <syscalls>
    802033fa:	97ba                	add	a5,a5,a4
    802033fc:	639c                	ld	a5,0(a5)
    802033fe:	cf8d                	beqz	a5,80203438 <syscall+0x78>
    p->trapframe->a0 = syscalls[num]();
    80203400:	9782                	jalr	a5
    80203402:	06a93823          	sd	a0,112(s2)
    if ((p->tmask & (1 << num)) != 0) {
    80203406:	1704a783          	lw	a5,368(s1)
    8020340a:	4137d7bb          	sraw	a5,a5,s3
    8020340e:	8b85                	andi	a5,a5,1
    80203410:	c3b9                	beqz	a5,80203456 <syscall+0x96>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80203412:	70b8                	ld	a4,96(s1)
    80203414:	098e                	slli	s3,s3,0x3
    80203416:	0000d797          	auipc	a5,0xd
    8020341a:	34a78793          	addi	a5,a5,842 # 80210760 <sysnames>
    8020341e:	97ce                	add	a5,a5,s3
    80203420:	7b34                	ld	a3,112(a4)
    80203422:	6390                	ld	a2,0(a5)
    80203424:	5c8c                	lw	a1,56(s1)
    80203426:	00007517          	auipc	a0,0x7
    8020342a:	5ca50513          	addi	a0,a0,1482 # 8020a9f0 <etext+0x9f0>
    8020342e:	ffffd097          	auipc	ra,0xffffd
    80203432:	d60080e7          	jalr	-672(ra) # 8020018e <printf>
    80203436:	a005                	j	80203456 <syscall+0x96>
    printf("pid %d %s: unknown sys call %d\n",
    80203438:	86ce                	mv	a3,s3
    8020343a:	16048613          	addi	a2,s1,352
    8020343e:	5c8c                	lw	a1,56(s1)
    80203440:	00007517          	auipc	a0,0x7
    80203444:	5c850513          	addi	a0,a0,1480 # 8020aa08 <etext+0xa08>
    80203448:	ffffd097          	auipc	ra,0xffffd
    8020344c:	d46080e7          	jalr	-698(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80203450:	70bc                	ld	a5,96(s1)
    80203452:	577d                	li	a4,-1
    80203454:	fbb8                	sd	a4,112(a5)
}
    80203456:	70a2                	ld	ra,40(sp)
    80203458:	7402                	ld	s0,32(sp)
    8020345a:	64e2                	ld	s1,24(sp)
    8020345c:	6942                	ld	s2,16(sp)
    8020345e:	69a2                	ld	s3,8(sp)
    80203460:	6145                	addi	sp,sp,48
    80203462:	8082                	ret

0000000080203464 <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    80203464:	da010113          	addi	sp,sp,-608
    80203468:	24113c23          	sd	ra,600(sp)
    8020346c:	24813823          	sd	s0,592(sp)
    80203470:	25213023          	sd	s2,576(sp)
    80203474:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203476:	10400613          	li	a2,260
    8020347a:	eb840593          	addi	a1,s0,-328
    8020347e:	4501                	li	a0,0
    80203480:	00000097          	auipc	ra,0x0
    80203484:	f10080e7          	jalr	-240(ra) # 80203390 <argstr>
    return -1;
    80203488:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    8020348a:	12054e63          	bltz	a0,802035c6 <sys_exec+0x162>
    8020348e:	db040593          	addi	a1,s0,-592
    80203492:	4505                	li	a0,1
    80203494:	00000097          	auipc	ra,0x0
    80203498:	eda080e7          	jalr	-294(ra) # 8020336e <argaddr>
    8020349c:	12054563          	bltz	a0,802035c6 <sys_exec+0x162>
    802034a0:	24913423          	sd	s1,584(sp)
    802034a4:	23313c23          	sd	s3,568(sp)
    802034a8:	23413823          	sd	s4,560(sp)
    802034ac:	23513423          	sd	s5,552(sp)
    802034b0:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    802034b4:	db840a13          	addi	s4,s0,-584
    802034b8:	10000613          	li	a2,256
    802034bc:	4581                	li	a1,0
    802034be:	8552                	mv	a0,s4
    802034c0:	ffffd097          	auipc	ra,0xffffd
    802034c4:	2ca080e7          	jalr	714(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    802034c8:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    802034ca:	89d2                	mv	s3,s4
    802034cc:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    802034ce:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    802034d2:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    802034d6:	00391513          	slli	a0,s2,0x3
    802034da:	85d6                	mv	a1,s5
    802034dc:	db043783          	ld	a5,-592(s0)
    802034e0:	953e                	add	a0,a0,a5
    802034e2:	00000097          	auipc	ra,0x0
    802034e6:	daa080e7          	jalr	-598(ra) # 8020328c <fetchaddr>
    802034ea:	02054a63          	bltz	a0,8020351e <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    802034ee:	da843783          	ld	a5,-600(s0)
    802034f2:	cfa9                	beqz	a5,8020354c <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    802034f4:	ffffd097          	auipc	ra,0xffffd
    802034f8:	08e080e7          	jalr	142(ra) # 80200582 <kalloc>
    802034fc:	85aa                	mv	a1,a0
    802034fe:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203502:	cd11                	beqz	a0,8020351e <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    80203504:	6605                	lui	a2,0x1
    80203506:	da843503          	ld	a0,-600(s0)
    8020350a:	00000097          	auipc	ra,0x0
    8020350e:	dd2080e7          	jalr	-558(ra) # 802032dc <fetchstr>
    80203512:	00054663          	bltz	a0,8020351e <sys_exec+0xba>
    if(i >= NELEM(argv)){
    80203516:	0905                	addi	s2,s2,1
    80203518:	09a1                	addi	s3,s3,8
    8020351a:	fb691ee3          	bne	s2,s6,802034d6 <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020351e:	100a0a13          	addi	s4,s4,256
    80203522:	6088                	ld	a0,0(s1)
    80203524:	c551                	beqz	a0,802035b0 <sys_exec+0x14c>
    kfree(argv[i]);
    80203526:	ffffd097          	auipc	ra,0xffffd
    8020352a:	f42080e7          	jalr	-190(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020352e:	04a1                	addi	s1,s1,8
    80203530:	ff4499e3          	bne	s1,s4,80203522 <sys_exec+0xbe>
  return -1;
    80203534:	597d                	li	s2,-1
    80203536:	24813483          	ld	s1,584(sp)
    8020353a:	23813983          	ld	s3,568(sp)
    8020353e:	23013a03          	ld	s4,560(sp)
    80203542:	22813a83          	ld	s5,552(sp)
    80203546:	22013b03          	ld	s6,544(sp)
    8020354a:	a8b5                	j	802035c6 <sys_exec+0x162>
      argv[i] = 0;
    8020354c:	0009079b          	sext.w	a5,s2
    80203550:	078e                	slli	a5,a5,0x3
    80203552:	fc078793          	addi	a5,a5,-64
    80203556:	97a2                	add	a5,a5,s0
    80203558:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    8020355c:	db840593          	addi	a1,s0,-584
    80203560:	eb840513          	addi	a0,s0,-328
    80203564:	00001097          	auipc	ra,0x1
    80203568:	3ec080e7          	jalr	1004(ra) # 80204950 <exec>
    8020356c:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020356e:	100a0a13          	addi	s4,s4,256
    80203572:	6088                	ld	a0,0(s1)
    80203574:	c11d                	beqz	a0,8020359a <sys_exec+0x136>
    kfree(argv[i]);
    80203576:	ffffd097          	auipc	ra,0xffffd
    8020357a:	ef2080e7          	jalr	-270(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020357e:	04a1                	addi	s1,s1,8
    80203580:	ff4499e3          	bne	s1,s4,80203572 <sys_exec+0x10e>
    80203584:	24813483          	ld	s1,584(sp)
    80203588:	23813983          	ld	s3,568(sp)
    8020358c:	23013a03          	ld	s4,560(sp)
    80203590:	22813a83          	ld	s5,552(sp)
    80203594:	22013b03          	ld	s6,544(sp)
    80203598:	a03d                	j	802035c6 <sys_exec+0x162>
  return ret;
    8020359a:	24813483          	ld	s1,584(sp)
    8020359e:	23813983          	ld	s3,568(sp)
    802035a2:	23013a03          	ld	s4,560(sp)
    802035a6:	22813a83          	ld	s5,552(sp)
    802035aa:	22013b03          	ld	s6,544(sp)
    802035ae:	a821                	j	802035c6 <sys_exec+0x162>
  return -1;
    802035b0:	597d                	li	s2,-1
    802035b2:	24813483          	ld	s1,584(sp)
    802035b6:	23813983          	ld	s3,568(sp)
    802035ba:	23013a03          	ld	s4,560(sp)
    802035be:	22813a83          	ld	s5,552(sp)
    802035c2:	22013b03          	ld	s6,544(sp)
}
    802035c6:	854a                	mv	a0,s2
    802035c8:	25813083          	ld	ra,600(sp)
    802035cc:	25013403          	ld	s0,592(sp)
    802035d0:	24013903          	ld	s2,576(sp)
    802035d4:	26010113          	addi	sp,sp,608
    802035d8:	8082                	ret

00000000802035da <sys_exit>:

uint64
sys_exit(void)
{
    802035da:	1101                	addi	sp,sp,-32
    802035dc:	ec06                	sd	ra,24(sp)
    802035de:	e822                	sd	s0,16(sp)
    802035e0:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    802035e2:	fec40593          	addi	a1,s0,-20
    802035e6:	4501                	li	a0,0
    802035e8:	00000097          	auipc	ra,0x0
    802035ec:	d24080e7          	jalr	-732(ra) # 8020330c <argint>
    return -1;
    802035f0:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802035f2:	00054963          	bltz	a0,80203604 <sys_exit+0x2a>
  exit(n);
    802035f6:	fec42503          	lw	a0,-20(s0)
    802035fa:	fffff097          	auipc	ra,0xfffff
    802035fe:	dd6080e7          	jalr	-554(ra) # 802023d0 <exit>
  return 0;  // not reached
    80203602:	4781                	li	a5,0
}
    80203604:	853e                	mv	a0,a5
    80203606:	60e2                	ld	ra,24(sp)
    80203608:	6442                	ld	s0,16(sp)
    8020360a:	6105                	addi	sp,sp,32
    8020360c:	8082                	ret

000000008020360e <sys_getpid>:

uint64
sys_getpid(void)
{
    8020360e:	1141                	addi	sp,sp,-16
    80203610:	e406                	sd	ra,8(sp)
    80203612:	e022                	sd	s0,0(sp)
    80203614:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80203616:	ffffe097          	auipc	ra,0xffffe
    8020361a:	5f2080e7          	jalr	1522(ra) # 80201c08 <myproc>
}
    8020361e:	5d08                	lw	a0,56(a0)
    80203620:	60a2                	ld	ra,8(sp)
    80203622:	6402                	ld	s0,0(sp)
    80203624:	0141                	addi	sp,sp,16
    80203626:	8082                	ret

0000000080203628 <sys_fork>:

uint64
sys_fork(void)
{
    80203628:	1141                	addi	sp,sp,-16
    8020362a:	e406                	sd	ra,8(sp)
    8020362c:	e022                	sd	s0,0(sp)
    8020362e:	0800                	addi	s0,sp,16
  return clone(17, 0);
    80203630:	4581                	li	a1,0
    80203632:	4545                	li	a0,17
    80203634:	fffff097          	auipc	ra,0xfffff
    80203638:	9f0080e7          	jalr	-1552(ra) # 80202024 <clone>
}
    8020363c:	60a2                	ld	ra,8(sp)
    8020363e:	6402                	ld	s0,0(sp)
    80203640:	0141                	addi	sp,sp,16
    80203642:	8082                	ret

0000000080203644 <sys_wait4>:

uint64
sys_wait4(void)
{
    80203644:	1101                	addi	sp,sp,-32
    80203646:	ec06                	sd	ra,24(sp)
    80203648:	e822                	sd	s0,16(sp)
    8020364a:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    8020364c:	fec40593          	addi	a1,s0,-20
    80203650:	4501                	li	a0,0
    80203652:	00000097          	auipc	ra,0x0
    80203656:	cba080e7          	jalr	-838(ra) # 8020330c <argint>
    return -1;
    8020365a:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    8020365c:	04054163          	bltz	a0,8020369e <sys_wait4+0x5a>
    80203660:	fe040593          	addi	a1,s0,-32
    80203664:	4505                	li	a0,1
    80203666:	00000097          	auipc	ra,0x0
    8020366a:	d08080e7          	jalr	-760(ra) # 8020336e <argaddr>
    return -1;
    8020366e:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203670:	02054763          	bltz	a0,8020369e <sys_wait4+0x5a>
    80203674:	fe840593          	addi	a1,s0,-24
    80203678:	4509                	li	a0,2
    8020367a:	00000097          	auipc	ra,0x0
    8020367e:	c92080e7          	jalr	-878(ra) # 8020330c <argint>
    return -1;
    80203682:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203684:	00054d63          	bltz	a0,8020369e <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    80203688:	fe842603          	lw	a2,-24(s0)
    8020368c:	fe043583          	ld	a1,-32(s0)
    80203690:	fec42503          	lw	a0,-20(s0)
    80203694:	fffff097          	auipc	ra,0xfffff
    80203698:	226080e7          	jalr	550(ra) # 802028ba <wait4>
    8020369c:	87aa                	mv	a5,a0
}
    8020369e:	853e                	mv	a0,a5
    802036a0:	60e2                	ld	ra,24(sp)
    802036a2:	6442                	ld	s0,16(sp)
    802036a4:	6105                	addi	sp,sp,32
    802036a6:	8082                	ret

00000000802036a8 <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    802036a8:	1101                	addi	sp,sp,-32
    802036aa:	ec06                	sd	ra,24(sp)
    802036ac:	e822                	sd	s0,16(sp)
    802036ae:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    802036b0:	fe840593          	addi	a1,s0,-24
    802036b4:	4501                	li	a0,0
    802036b6:	00000097          	auipc	ra,0x0
    802036ba:	cb8080e7          	jalr	-840(ra) # 8020336e <argaddr>
    802036be:	87aa                	mv	a5,a0
    return -1;
    802036c0:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    802036c2:	0007c963          	bltz	a5,802036d4 <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    802036c6:	4601                	li	a2,0
    802036c8:	fe843583          	ld	a1,-24(s0)
    802036cc:	fffff097          	auipc	ra,0xfffff
    802036d0:	1ee080e7          	jalr	494(ra) # 802028ba <wait4>
}
    802036d4:	60e2                	ld	ra,24(sp)
    802036d6:	6442                	ld	s0,16(sp)
    802036d8:	6105                	addi	sp,sp,32
    802036da:	8082                	ret

00000000802036dc <sys_sbrk>:

uint64
sys_sbrk(void)
{
    802036dc:	7179                	addi	sp,sp,-48
    802036de:	f406                	sd	ra,40(sp)
    802036e0:	f022                	sd	s0,32(sp)
    802036e2:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    802036e4:	fdc40593          	addi	a1,s0,-36
    802036e8:	4501                	li	a0,0
    802036ea:	00000097          	auipc	ra,0x0
    802036ee:	c22080e7          	jalr	-990(ra) # 8020330c <argint>
    802036f2:	87aa                	mv	a5,a0
    return -1;
    802036f4:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    802036f6:	0207c263          	bltz	a5,8020371a <sys_sbrk+0x3e>
    802036fa:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    802036fc:	ffffe097          	auipc	ra,0xffffe
    80203700:	50c080e7          	jalr	1292(ra) # 80201c08 <myproc>
    80203704:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    80203706:	fdc42503          	lw	a0,-36(s0)
    8020370a:	fffff097          	auipc	ra,0xfffff
    8020370e:	89e080e7          	jalr	-1890(ra) # 80201fa8 <growproc>
    80203712:	00054863          	bltz	a0,80203722 <sys_sbrk+0x46>
    return -1;
  return addr;
    80203716:	8526                	mv	a0,s1
    80203718:	64e2                	ld	s1,24(sp)
}
    8020371a:	70a2                	ld	ra,40(sp)
    8020371c:	7402                	ld	s0,32(sp)
    8020371e:	6145                	addi	sp,sp,48
    80203720:	8082                	ret
    return -1;
    80203722:	557d                	li	a0,-1
    80203724:	64e2                	ld	s1,24(sp)
    80203726:	bfd5                	j	8020371a <sys_sbrk+0x3e>

0000000080203728 <sys_sleep>:

uint64
sys_sleep(void)
{
    80203728:	7139                	addi	sp,sp,-64
    8020372a:	fc06                	sd	ra,56(sp)
    8020372c:	f822                	sd	s0,48(sp)
    8020372e:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    80203730:	fcc40593          	addi	a1,s0,-52
    80203734:	4501                	li	a0,0
    80203736:	00000097          	auipc	ra,0x0
    8020373a:	bd6080e7          	jalr	-1066(ra) # 8020330c <argint>
    return -1;
    8020373e:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203740:	06054d63          	bltz	a0,802037ba <sys_sleep+0x92>
    80203744:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    80203746:	0000d517          	auipc	a0,0xd
    8020374a:	75a53503          	ld	a0,1882(a0) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020374e:	ffffd097          	auipc	ra,0xffffd
    80203752:	fa0080e7          	jalr	-96(ra) # 802006ee <acquire>
  ticks0 = ticks;
    80203756:	0000d797          	auipc	a5,0xd
    8020375a:	75a7b783          	ld	a5,1882(a5) # 80210eb0 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020375e:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203762:	fcc42783          	lw	a5,-52(s0)
    80203766:	c3a1                	beqz	a5,802037a6 <sys_sleep+0x7e>
    80203768:	f426                	sd	s1,40(sp)
    8020376a:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    8020376c:	0000d997          	auipc	s3,0xd
    80203770:	7349b983          	ld	s3,1844(s3) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203774:	0000d497          	auipc	s1,0xd
    80203778:	73c4b483          	ld	s1,1852(s1) # 80210eb0 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    8020377c:	ffffe097          	auipc	ra,0xffffe
    80203780:	48c080e7          	jalr	1164(ra) # 80201c08 <myproc>
    80203784:	591c                	lw	a5,48(a0)
    80203786:	ef9d                	bnez	a5,802037c4 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    80203788:	85ce                	mv	a1,s3
    8020378a:	8526                	mv	a0,s1
    8020378c:	fffff097          	auipc	ra,0xfffff
    80203790:	d8a080e7          	jalr	-630(ra) # 80202516 <sleep>
  while(ticks - ticks0 < n){
    80203794:	409c                	lw	a5,0(s1)
    80203796:	412787bb          	subw	a5,a5,s2
    8020379a:	fcc42703          	lw	a4,-52(s0)
    8020379e:	fce7efe3          	bltu	a5,a4,8020377c <sys_sleep+0x54>
    802037a2:	74a2                	ld	s1,40(sp)
    802037a4:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    802037a6:	0000d517          	auipc	a0,0xd
    802037aa:	6fa53503          	ld	a0,1786(a0) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037ae:	ffffd097          	auipc	ra,0xffffd
    802037b2:	f94080e7          	jalr	-108(ra) # 80200742 <release>
  return 0;
    802037b6:	4781                	li	a5,0
    802037b8:	7902                	ld	s2,32(sp)
}
    802037ba:	853e                	mv	a0,a5
    802037bc:	70e2                	ld	ra,56(sp)
    802037be:	7442                	ld	s0,48(sp)
    802037c0:	6121                	addi	sp,sp,64
    802037c2:	8082                	ret
      release(&tickslock);
    802037c4:	0000d517          	auipc	a0,0xd
    802037c8:	6dc53503          	ld	a0,1756(a0) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037cc:	ffffd097          	auipc	ra,0xffffd
    802037d0:	f76080e7          	jalr	-138(ra) # 80200742 <release>
      return -1;
    802037d4:	57fd                	li	a5,-1
    802037d6:	74a2                	ld	s1,40(sp)
    802037d8:	7902                	ld	s2,32(sp)
    802037da:	69e2                	ld	s3,24(sp)
    802037dc:	bff9                	j	802037ba <sys_sleep+0x92>

00000000802037de <sys_kill>:

uint64
sys_kill(void)
{
    802037de:	1101                	addi	sp,sp,-32
    802037e0:	ec06                	sd	ra,24(sp)
    802037e2:	e822                	sd	s0,16(sp)
    802037e4:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    802037e6:	fec40593          	addi	a1,s0,-20
    802037ea:	4501                	li	a0,0
    802037ec:	00000097          	auipc	ra,0x0
    802037f0:	b20080e7          	jalr	-1248(ra) # 8020330c <argint>
    802037f4:	87aa                	mv	a5,a0
    return -1;
    802037f6:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    802037f8:	0007c863          	bltz	a5,80203808 <sys_kill+0x2a>
  return kill(pid);
    802037fc:	fec42503          	lw	a0,-20(s0)
    80203800:	fffff097          	auipc	ra,0xfffff
    80203804:	efc080e7          	jalr	-260(ra) # 802026fc <kill>
}
    80203808:	60e2                	ld	ra,24(sp)
    8020380a:	6442                	ld	s0,16(sp)
    8020380c:	6105                	addi	sp,sp,32
    8020380e:	8082                	ret

0000000080203810 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80203810:	1101                	addi	sp,sp,-32
    80203812:	ec06                	sd	ra,24(sp)
    80203814:	e822                	sd	s0,16(sp)
    80203816:	e426                	sd	s1,8(sp)
    80203818:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    8020381a:	0000d517          	auipc	a0,0xd
    8020381e:	68653503          	ld	a0,1670(a0) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203822:	ffffd097          	auipc	ra,0xffffd
    80203826:	ecc080e7          	jalr	-308(ra) # 802006ee <acquire>
  xticks = ticks;
    8020382a:	0000d797          	auipc	a5,0xd
    8020382e:	6867b783          	ld	a5,1670(a5) # 80210eb0 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203832:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203834:	0000d517          	auipc	a0,0xd
    80203838:	66c53503          	ld	a0,1644(a0) # 80210ea0 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020383c:	ffffd097          	auipc	ra,0xffffd
    80203840:	f06080e7          	jalr	-250(ra) # 80200742 <release>
  return xticks;
}
    80203844:	02049513          	slli	a0,s1,0x20
    80203848:	9101                	srli	a0,a0,0x20
    8020384a:	60e2                	ld	ra,24(sp)
    8020384c:	6442                	ld	s0,16(sp)
    8020384e:	64a2                	ld	s1,8(sp)
    80203850:	6105                	addi	sp,sp,32
    80203852:	8082                	ret

0000000080203854 <sys_trace>:

uint64
sys_trace(void)
{
    80203854:	1101                	addi	sp,sp,-32
    80203856:	ec06                	sd	ra,24(sp)
    80203858:	e822                	sd	s0,16(sp)
    8020385a:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    8020385c:	fec40593          	addi	a1,s0,-20
    80203860:	4501                	li	a0,0
    80203862:	00000097          	auipc	ra,0x0
    80203866:	aaa080e7          	jalr	-1366(ra) # 8020330c <argint>
    return -1;
    8020386a:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    8020386c:	00054b63          	bltz	a0,80203882 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    80203870:	ffffe097          	auipc	ra,0xffffe
    80203874:	398080e7          	jalr	920(ra) # 80201c08 <myproc>
    80203878:	fec42783          	lw	a5,-20(s0)
    8020387c:	16f52823          	sw	a5,368(a0)
  return 0;
    80203880:	4781                	li	a5,0
}
    80203882:	853e                	mv	a0,a5
    80203884:	60e2                	ld	ra,24(sp)
    80203886:	6442                	ld	s0,16(sp)
    80203888:	6105                	addi	sp,sp,32
    8020388a:	8082                	ret

000000008020388c <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    8020388c:	7139                	addi	sp,sp,-64
    8020388e:	fc06                	sd	ra,56(sp)
    80203890:	f822                	sd	s0,48(sp)
    80203892:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203894:	fe840593          	addi	a1,s0,-24
    80203898:	4501                	li	a0,0
    8020389a:	00000097          	auipc	ra,0x0
    8020389e:	ad4080e7          	jalr	-1324(ra) # 8020336e <argaddr>
    return -1;
    802038a2:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    802038a4:	04054263          	bltz	a0,802038e8 <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    802038a8:	0000d797          	auipc	a5,0xd
    802038ac:	6087b783          	ld	a5,1544(a5) # 80210eb0 <_GLOBAL_OFFSET_TABLE_+0x40>
    802038b0:	0007e783          	lwu	a5,0(a5)
    802038b4:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    802038b8:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    802038bc:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    802038c0:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    802038c4:	02000613          	li	a2,32
    802038c8:	fc840593          	addi	a1,s0,-56
    802038cc:	fe843503          	ld	a0,-24(s0)
    802038d0:	ffffe097          	auipc	ra,0xffffe
    802038d4:	afe080e7          	jalr	-1282(ra) # 802013ce <copyout2>
    802038d8:	00054d63          	bltz	a0,802038f2 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    802038dc:	0000d797          	auipc	a5,0xd
    802038e0:	5d47b783          	ld	a5,1492(a5) # 80210eb0 <_GLOBAL_OFFSET_TABLE_+0x40>
    802038e4:	0007e783          	lwu	a5,0(a5)
}
    802038e8:	853e                	mv	a0,a5
    802038ea:	70e2                	ld	ra,56(sp)
    802038ec:	7442                	ld	s0,48(sp)
    802038ee:	6121                	addi	sp,sp,64
    802038f0:	8082                	ret
    return -1;
    802038f2:	57fd                	li	a5,-1
    802038f4:	bfd5                	j	802038e8 <sys_times+0x5c>

00000000802038f6 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    802038f6:	7125                	addi	sp,sp,-416
    802038f8:	ef06                	sd	ra,408(sp)
    802038fa:	eb22                	sd	s0,400(sp)
    802038fc:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802038fe:	fe840593          	addi	a1,s0,-24
    80203902:	4501                	li	a0,0
    80203904:	00000097          	auipc	ra,0x0
    80203908:	a6a080e7          	jalr	-1430(ra) # 8020336e <argaddr>
    8020390c:	87aa                	mv	a5,a0
    return -1;
    8020390e:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203910:	0407cb63          	bltz	a5,80203966 <sys_uname+0x70>

  struct utsname un = {
    80203914:	00007797          	auipc	a5,0x7
    80203918:	56c78793          	addi	a5,a5,1388 # 8020ae80 <digits+0x30>
    8020391c:	e6040713          	addi	a4,s0,-416
    80203920:	00007817          	auipc	a6,0x7
    80203924:	6e080813          	addi	a6,a6,1760 # 8020b000 <digits+0x1b0>
    80203928:	6388                	ld	a0,0(a5)
    8020392a:	678c                	ld	a1,8(a5)
    8020392c:	6b90                	ld	a2,16(a5)
    8020392e:	6f94                	ld	a3,24(a5)
    80203930:	e308                	sd	a0,0(a4)
    80203932:	e70c                	sd	a1,8(a4)
    80203934:	eb10                	sd	a2,16(a4)
    80203936:	ef14                	sd	a3,24(a4)
    80203938:	02078793          	addi	a5,a5,32
    8020393c:	02070713          	addi	a4,a4,32
    80203940:	ff0794e3          	bne	a5,a6,80203928 <sys_uname+0x32>
    80203944:	4394                	lw	a3,0(a5)
    80203946:	c314                	sw	a3,0(a4)
    80203948:	0047d783          	lhu	a5,4(a5)
    8020394c:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    80203950:	18600613          	li	a2,390
    80203954:	e6040593          	addi	a1,s0,-416
    80203958:	fe843503          	ld	a0,-24(s0)
    8020395c:	ffffe097          	auipc	ra,0xffffe
    80203960:	a72080e7          	jalr	-1422(ra) # 802013ce <copyout2>
    80203964:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    80203966:	60fa                	ld	ra,408(sp)
    80203968:	645a                	ld	s0,400(sp)
    8020396a:	611d                	addi	sp,sp,416
    8020396c:	8082                	ret

000000008020396e <sys_getppid>:

uint64
sys_getppid(void)
{
    8020396e:	1101                	addi	sp,sp,-32
    80203970:	ec06                	sd	ra,24(sp)
    80203972:	e822                	sd	s0,16(sp)
    80203974:	e426                	sd	s1,8(sp)
    80203976:	e04a                	sd	s2,0(sp)
    80203978:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    8020397a:	ffffe097          	auipc	ra,0xffffe
    8020397e:	28e080e7          	jalr	654(ra) # 80201c08 <myproc>
    80203982:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    80203984:	ffffd097          	auipc	ra,0xffffd
    80203988:	d6a080e7          	jalr	-662(ra) # 802006ee <acquire>
  if(p->parent){
    8020398c:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    8020398e:	4901                	li	s2,0
  if(p->parent){
    80203990:	c399                	beqz	a5,80203996 <sys_getppid+0x28>
    ppid = p->parent->pid;
    80203992:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    80203996:	8526                	mv	a0,s1
    80203998:	ffffd097          	auipc	ra,0xffffd
    8020399c:	daa080e7          	jalr	-598(ra) # 80200742 <release>

  return ppid;
}
    802039a0:	854a                	mv	a0,s2
    802039a2:	60e2                	ld	ra,24(sp)
    802039a4:	6442                	ld	s0,16(sp)
    802039a6:	64a2                	ld	s1,8(sp)
    802039a8:	6902                	ld	s2,0(sp)
    802039aa:	6105                	addi	sp,sp,32
    802039ac:	8082                	ret

00000000802039ae <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    802039ae:	1141                	addi	sp,sp,-16
    802039b0:	e406                	sd	ra,8(sp)
    802039b2:	e022                	sd	s0,0(sp)
    802039b4:	0800                	addi	s0,sp,16
  yield();
    802039b6:	fffff097          	auipc	ra,0xfffff
    802039ba:	b24080e7          	jalr	-1244(ra) # 802024da <yield>
  return 0; // 成功让出后返回 0
}
    802039be:	4501                	li	a0,0
    802039c0:	60a2                	ld	ra,8(sp)
    802039c2:	6402                	ld	s0,0(sp)
    802039c4:	0141                	addi	sp,sp,16
    802039c6:	8082                	ret

00000000802039c8 <sys_clone>:

uint64
sys_clone(void)
{
    802039c8:	1101                	addi	sp,sp,-32
    802039ca:	ec06                	sd	ra,24(sp)
    802039cc:	e822                	sd	s0,16(sp)
    802039ce:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    802039d0:	fe840593          	addi	a1,s0,-24
    802039d4:	4501                	li	a0,0
    802039d6:	00000097          	auipc	ra,0x0
    802039da:	936080e7          	jalr	-1738(ra) # 8020330c <argint>
    return -1;
    802039de:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    802039e0:	02054563          	bltz	a0,80203a0a <sys_clone+0x42>
    802039e4:	fe040593          	addi	a1,s0,-32
    802039e8:	4505                	li	a0,1
    802039ea:	00000097          	auipc	ra,0x0
    802039ee:	984080e7          	jalr	-1660(ra) # 8020336e <argaddr>
    return -1;
    802039f2:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    802039f4:	00054b63          	bltz	a0,80203a0a <sys_clone+0x42>
  
  return clone(flags, stack);
    802039f8:	fe043583          	ld	a1,-32(s0)
    802039fc:	fe843503          	ld	a0,-24(s0)
    80203a00:	ffffe097          	auipc	ra,0xffffe
    80203a04:	624080e7          	jalr	1572(ra) # 80202024 <clone>
    80203a08:	87aa                	mv	a5,a0
}
    80203a0a:	853e                	mv	a0,a5
    80203a0c:	60e2                	ld	ra,24(sp)
    80203a0e:	6442                	ld	s0,16(sp)
    80203a10:	6105                	addi	sp,sp,32
    80203a12:	8082                	ret

0000000080203a14 <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    80203a14:	7179                	addi	sp,sp,-48
    80203a16:	f406                	sd	ra,40(sp)
    80203a18:	f022                	sd	s0,32(sp)
    80203a1a:	ec26                	sd	s1,24(sp)
    80203a1c:	e84a                	sd	s2,16(sp)
    80203a1e:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    80203a20:	ffffe097          	auipc	ra,0xffffe
    80203a24:	1e8080e7          	jalr	488(ra) # 80201c08 <myproc>
    80203a28:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    80203a2a:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    80203a2e:	fd840593          	addi	a1,s0,-40
    80203a32:	4501                	li	a0,0
    80203a34:	00000097          	auipc	ra,0x0
    80203a38:	93a080e7          	jalr	-1734(ra) # 8020336e <argaddr>
    80203a3c:	00054563          	bltz	a0,80203a46 <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    80203a40:	fd843503          	ld	a0,-40(s0)
    80203a44:	e901                	bnez	a0,80203a54 <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    80203a46:	854a                	mv	a0,s2
    80203a48:	70a2                	ld	ra,40(sp)
    80203a4a:	7402                	ld	s0,32(sp)
    80203a4c:	64e2                	ld	s1,24(sp)
    80203a4e:	6942                	ld	s2,16(sp)
    80203a50:	6145                	addi	sp,sp,48
    80203a52:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    80203a54:	4125053b          	subw	a0,a0,s2
    80203a58:	ffffe097          	auipc	ra,0xffffe
    80203a5c:	550080e7          	jalr	1360(ra) # 80201fa8 <growproc>
    80203a60:	fe0543e3          	bltz	a0,80203a46 <sys_brk+0x32>
  return p->sz;
    80203a64:	0484b903          	ld	s2,72(s1)
    80203a68:	bff9                	j	80203a46 <sys_brk+0x32>

0000000080203a6a <sys_mmap>:

uint64
sys_mmap(void)
{
    80203a6a:	715d                	addi	sp,sp,-80
    80203a6c:	e486                	sd	ra,72(sp)
    80203a6e:	e0a2                	sd	s0,64(sp)
    80203a70:	fc26                	sd	s1,56(sp)
    80203a72:	f84a                	sd	s2,48(sp)
    80203a74:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203a76:	ffffe097          	auipc	ra,0xffffe
    80203a7a:	192080e7          	jalr	402(ra) # 80201c08 <myproc>
    80203a7e:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203a80:	fc840593          	addi	a1,s0,-56
    80203a84:	4501                	li	a0,0
    80203a86:	00000097          	auipc	ra,0x0
    80203a8a:	8e8080e7          	jalr	-1816(ra) # 8020336e <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203a8e:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203a90:	12054c63          	bltz	a0,80203bc8 <sys_mmap+0x15e>
    80203a94:	fc040593          	addi	a1,s0,-64
    80203a98:	4505                	li	a0,1
    80203a9a:	00000097          	auipc	ra,0x0
    80203a9e:	8d4080e7          	jalr	-1836(ra) # 8020336e <argaddr>
    80203aa2:	12054363          	bltz	a0,80203bc8 <sys_mmap+0x15e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203aa6:	fbc40593          	addi	a1,s0,-68
    80203aaa:	4509                	li	a0,2
    80203aac:	00000097          	auipc	ra,0x0
    80203ab0:	860080e7          	jalr	-1952(ra) # 8020330c <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203ab4:	10054a63          	bltz	a0,80203bc8 <sys_mmap+0x15e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203ab8:	fb840593          	addi	a1,s0,-72
    80203abc:	450d                	li	a0,3
    80203abe:	00000097          	auipc	ra,0x0
    80203ac2:	84e080e7          	jalr	-1970(ra) # 8020330c <argint>
    80203ac6:	10054163          	bltz	a0,80203bc8 <sys_mmap+0x15e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203aca:	fb440593          	addi	a1,s0,-76
    80203ace:	4511                	li	a0,4
    80203ad0:	00000097          	auipc	ra,0x0
    80203ad4:	83c080e7          	jalr	-1988(ra) # 8020330c <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203ad8:	0e054863          	bltz	a0,80203bc8 <sys_mmap+0x15e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203adc:	fb040593          	addi	a1,s0,-80
    80203ae0:	4515                	li	a0,5
    80203ae2:	00000097          	auipc	ra,0x0
    80203ae6:	82a080e7          	jalr	-2006(ra) # 8020330c <argint>
    80203aea:	0c054f63          	bltz	a0,80203bc8 <sys_mmap+0x15e>

  printf("DEBUG: mmap fd=%d, len=%d, prot=%x, flags=%x\n", fd, len, prot, flags);
    80203aee:	fb842703          	lw	a4,-72(s0)
    80203af2:	fbc42683          	lw	a3,-68(s0)
    80203af6:	fc043603          	ld	a2,-64(s0)
    80203afa:	fb442583          	lw	a1,-76(s0)
    80203afe:	00007517          	auipc	a0,0x7
    80203b02:	04250513          	addi	a0,a0,66 # 8020ab40 <etext+0xb40>
    80203b06:	ffffc097          	auipc	ra,0xffffc
    80203b0a:	688080e7          	jalr	1672(ra) # 8020018e <printf>
  
  if (len == 0 || offset % PGSIZE != 0)
    80203b0e:	fc043583          	ld	a1,-64(s0)
    80203b12:	c9dd                	beqz	a1,80203bc8 <sys_mmap+0x15e>
    return -1;
  if (flags & MAP_FIXED)
    80203b14:	fb842783          	lw	a5,-72(s0)
    80203b18:	8bc1                	andi	a5,a5,16
    80203b1a:	fb042703          	lw	a4,-80(s0)
    80203b1e:	1752                	slli	a4,a4,0x34
    80203b20:	9351                	srli	a4,a4,0x34
    80203b22:	8fd9                	or	a5,a5,a4
    80203b24:	e3d5                	bnez	a5,80203bc8 <sys_mmap+0x15e>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    80203b26:	6705                	lui	a4,0x1
    80203b28:	177d                	addi	a4,a4,-1 # fff <_entry-0x801ff001>
    80203b2a:	95ba                	add	a1,a1,a4
    80203b2c:	777d                	lui	a4,0xfffff
    80203b2e:	8df9                	and	a1,a1,a4
    80203b30:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203b34:	17890713          	addi	a4,s2,376
    80203b38:	4641                	li	a2,16
    if (!p->vmas[i].valid) {
    80203b3a:	4314                	lw	a3,0(a4)
    80203b3c:	ca81                	beqz	a3,80203b4c <sys_mmap+0xe2>
  for (int i = 0; i < NVMA; i++) {
    80203b3e:	2785                	addiw	a5,a5,1
    80203b40:	03070713          	addi	a4,a4,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdca030>
    80203b44:	fec79be3          	bne	a5,a2,80203b3a <sys_mmap+0xd0>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203b48:	54fd                	li	s1,-1
    80203b4a:	a8bd                	j	80203bc8 <sys_mmap+0x15e>
    80203b4c:	f44e                	sd	s3,40(sp)
      v = &p->vmas[i];
    80203b4e:	00179993          	slli	s3,a5,0x1
    80203b52:	99be                	add	s3,s3,a5
    80203b54:	0992                	slli	s3,s3,0x4
    80203b56:	17898993          	addi	s3,s3,376
    80203b5a:	99ca                	add	s3,s3,s2
  if (v == 0)
    80203b5c:	06098d63          	beqz	s3,80203bd6 <sys_mmap+0x16c>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203b60:	854a                	mv	a0,s2
    80203b62:	ffffe097          	auipc	ra,0xffffe
    80203b66:	e68080e7          	jalr	-408(ra) # 802019ca <mmap_find_addr>
    80203b6a:	84aa                	mv	s1,a0
  if (va == 0)
    80203b6c:	c925                	beqz	a0,80203bdc <sys_mmap+0x172>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203b6e:	fb842703          	lw	a4,-72(s0)
    80203b72:	02077793          	andi	a5,a4,32
    80203b76:	efa5                	bnez	a5,80203bee <sys_mmap+0x184>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203b78:	fb442783          	lw	a5,-76(s0)
    80203b7c:	0007861b          	sext.w	a2,a5
    80203b80:	46bd                	li	a3,15
    80203b82:	06c6e063          	bltu	a3,a2,80203be2 <sys_mmap+0x178>
    80203b86:	07e9                	addi	a5,a5,26
    80203b88:	078e                	slli	a5,a5,0x3
    80203b8a:	00f90533          	add	a0,s2,a5
    80203b8e:	6508                	ld	a0,8(a0)
    80203b90:	cd21                	beqz	a0,80203be8 <sys_mmap+0x17e>
      return -1;
  }

  v->start = va;
    80203b92:	0099b423          	sd	s1,8(s3)
  v->end   = va + len;
    80203b96:	fc043783          	ld	a5,-64(s0)
    80203b9a:	97a6                	add	a5,a5,s1
    80203b9c:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203ba0:	fbc42783          	lw	a5,-68(s0)
    80203ba4:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203ba8:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203bac:	fb042783          	lw	a5,-80(s0)
    80203bb0:	02f9b423          	sd	a5,40(s3)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203bb4:	00000097          	auipc	ra,0x0
    80203bb8:	644080e7          	jalr	1604(ra) # 802041f8 <filedup>
    80203bbc:	02a9b023          	sd	a0,32(s3)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203bc0:	4785                	li	a5,1
    80203bc2:	00f9a023          	sw	a5,0(s3)

  return va;                   // 返回映射的起始地址
    80203bc6:	79a2                	ld	s3,40(sp)
}
    80203bc8:	8526                	mv	a0,s1
    80203bca:	60a6                	ld	ra,72(sp)
    80203bcc:	6406                	ld	s0,64(sp)
    80203bce:	74e2                	ld	s1,56(sp)
    80203bd0:	7942                	ld	s2,48(sp)
    80203bd2:	6161                	addi	sp,sp,80
    80203bd4:	8082                	ret
    return -1;               // VMA 槽已满
    80203bd6:	54fd                	li	s1,-1
    80203bd8:	79a2                	ld	s3,40(sp)
    80203bda:	b7fd                	j	80203bc8 <sys_mmap+0x15e>
    return -1;
    80203bdc:	54fd                	li	s1,-1
    80203bde:	79a2                	ld	s3,40(sp)
    80203be0:	b7e5                	j	80203bc8 <sys_mmap+0x15e>
      return -1;
    80203be2:	54fd                	li	s1,-1
    80203be4:	79a2                	ld	s3,40(sp)
    80203be6:	b7cd                	j	80203bc8 <sys_mmap+0x15e>
    80203be8:	54fd                	li	s1,-1
    80203bea:	79a2                	ld	s3,40(sp)
    80203bec:	bff1                	j	80203bc8 <sys_mmap+0x15e>
  v->start = va;
    80203bee:	00a9b423          	sd	a0,8(s3)
  v->end   = va + len;
    80203bf2:	fc043783          	ld	a5,-64(s0)
    80203bf6:	97aa                	add	a5,a5,a0
    80203bf8:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203bfc:	fbc42783          	lw	a5,-68(s0)
    80203c00:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203c04:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203c08:	fb042783          	lw	a5,-80(s0)
    80203c0c:	02f9b423          	sd	a5,40(s3)
    80203c10:	4501                	li	a0,0
    80203c12:	b76d                	j	80203bbc <sys_mmap+0x152>

0000000080203c14 <sys_munmap>:

uint64
sys_munmap(void)
{
    80203c14:	7139                	addi	sp,sp,-64
    80203c16:	fc06                	sd	ra,56(sp)
    80203c18:	f822                	sd	s0,48(sp)
    80203c1a:	f04a                	sd	s2,32(sp)
    80203c1c:	ec4e                	sd	s3,24(sp)
    80203c1e:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203c20:	ffffe097          	auipc	ra,0xffffe
    80203c24:	fe8080e7          	jalr	-24(ra) # 80201c08 <myproc>
    80203c28:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203c2a:	fc840593          	addi	a1,s0,-56
    80203c2e:	4501                	li	a0,0
    80203c30:	fffff097          	auipc	ra,0xfffff
    80203c34:	73e080e7          	jalr	1854(ra) # 8020336e <argaddr>
    return -1;
    80203c38:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203c3a:	0c054e63          	bltz	a0,80203d16 <sys_munmap+0x102>
    80203c3e:	fc440593          	addi	a1,s0,-60
    80203c42:	4505                	li	a0,1
    80203c44:	fffff097          	auipc	ra,0xfffff
    80203c48:	6c8080e7          	jalr	1736(ra) # 8020330c <argint>
    80203c4c:	0c054c63          	bltz	a0,80203d24 <sys_munmap+0x110>

  if (addr % PGSIZE != 0)
    80203c50:	fc843503          	ld	a0,-56(s0)
    80203c54:	03451793          	slli	a5,a0,0x34
    80203c58:	0347d993          	srli	s3,a5,0x34
    80203c5c:	e7f1                	bnez	a5,80203d28 <sys_munmap+0x114>
    return -1;
  len = PGROUNDUP(len);
    80203c5e:	fc442783          	lw	a5,-60(s0)
    80203c62:	6685                	lui	a3,0x1
    80203c64:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203c66:	9ebd                	addw	a3,a3,a5
    80203c68:	77fd                	lui	a5,0xfffff
    80203c6a:	8efd                	and	a3,a3,a5
    80203c6c:	2681                	sext.w	a3,a3
    80203c6e:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203c72:	c2d5                	beqz	a3,80203d16 <sys_munmap+0x102>
    80203c74:	f426                	sd	s1,40(sp)
    80203c76:	17890793          	addi	a5,s2,376
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203c7a:	4481                	li	s1,0
    80203c7c:	45c1                	li	a1,16
    80203c7e:	a031                	j	80203c8a <sys_munmap+0x76>
    80203c80:	2485                	addiw	s1,s1,1
    80203c82:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdca030>
    80203c86:	08b48663          	beq	s1,a1,80203d12 <sys_munmap+0xfe>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203c8a:	4398                	lw	a4,0(a5)
    80203c8c:	db75                	beqz	a4,80203c80 <sys_munmap+0x6c>
    80203c8e:	6798                	ld	a4,8(a5)
    80203c90:	fee518e3          	bne	a0,a4,80203c80 <sys_munmap+0x6c>
    80203c94:	6b90                	ld	a2,16(a5)
    80203c96:	40e60733          	sub	a4,a2,a4
    80203c9a:	fed713e3          	bne	a4,a3,80203c80 <sys_munmap+0x6c>
    80203c9e:	e852                	sd	s4,16(sp)
    struct vma *v = &p->vmas[i];
    80203ca0:	00149a13          	slli	s4,s1,0x1
    80203ca4:	009a05b3          	add	a1,s4,s1
    80203ca8:	0592                	slli	a1,a1,0x4
    80203caa:	17858593          	addi	a1,a1,376 # 1178 <_entry-0x801fee88>
      vma_writeback(p, v);    // 写回共享映射
    80203cae:	95ca                	add	a1,a1,s2
    80203cb0:	854a                	mv	a0,s2
    80203cb2:	ffffe097          	auipc	ra,0xffffe
    80203cb6:	bf2080e7          	jalr	-1038(ra) # 802018a4 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203cba:	9a26                	add	s4,s4,s1
    80203cbc:	0a12                	slli	s4,s4,0x4
    80203cbe:	9a4a                	add	s4,s4,s2
    80203cc0:	194a2683          	lw	a3,404(s4)
    80203cc4:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203cc8:	fc442783          	lw	a5,-60(s0)
    80203ccc:	41f7d61b          	sraiw	a2,a5,0x1f
    80203cd0:	0146561b          	srliw	a2,a2,0x14
    80203cd4:	9e3d                	addw	a2,a2,a5
    80203cd6:	8a85                	andi	a3,a3,1
    80203cd8:	40c6561b          	sraiw	a2,a2,0xc
    80203cdc:	fc843583          	ld	a1,-56(s0)
    80203ce0:	05093503          	ld	a0,80(s2)
    80203ce4:	ffffd097          	auipc	ra,0xffffd
    80203ce8:	15e080e7          	jalr	350(ra) # 80200e42 <vmunmap>

      if (v->vm_file) {
    80203cec:	198a3503          	ld	a0,408(s4)
    80203cf0:	c519                	beqz	a0,80203cfe <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203cf2:	00000097          	auipc	ra,0x0
    80203cf6:	558080e7          	jalr	1368(ra) # 8020424a <fileclose>
        v->vm_file = 0;
    80203cfa:	180a3c23          	sd	zero,408(s4)
      }
      v->valid = 0;
    80203cfe:	00149793          	slli	a5,s1,0x1
    80203d02:	97a6                	add	a5,a5,s1
    80203d04:	0792                	slli	a5,a5,0x4
    80203d06:	993e                	add	s2,s2,a5
    80203d08:	16092c23          	sw	zero,376(s2)
      return 0;
    80203d0c:	74a2                	ld	s1,40(sp)
    80203d0e:	6a42                	ld	s4,16(sp)
    80203d10:	a019                	j	80203d16 <sys_munmap+0x102>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203d12:	59fd                	li	s3,-1
    80203d14:	74a2                	ld	s1,40(sp)
    80203d16:	854e                	mv	a0,s3
    80203d18:	70e2                	ld	ra,56(sp)
    80203d1a:	7442                	ld	s0,48(sp)
    80203d1c:	7902                	ld	s2,32(sp)
    80203d1e:	69e2                	ld	s3,24(sp)
    80203d20:	6121                	addi	sp,sp,64
    80203d22:	8082                	ret
    return -1;
    80203d24:	59fd                	li	s3,-1
    80203d26:	bfc5                	j	80203d16 <sys_munmap+0x102>
    return -1;
    80203d28:	59fd                	li	s3,-1
    80203d2a:	b7f5                	j	80203d16 <sys_munmap+0x102>

0000000080203d2c <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203d2c:	7139                	addi	sp,sp,-64
    80203d2e:	fc06                	sd	ra,56(sp)
    80203d30:	f822                	sd	s0,48(sp)
    80203d32:	f426                	sd	s1,40(sp)
    80203d34:	f04a                	sd	s2,32(sp)
    80203d36:	ec4e                	sd	s3,24(sp)
    80203d38:	e852                	sd	s4,16(sp)
    80203d3a:	e456                	sd	s5,8(sp)
    80203d3c:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203d3e:	00007597          	auipc	a1,0x7
    80203d42:	e3258593          	addi	a1,a1,-462 # 8020ab70 <etext+0xb70>
    80203d46:	00023517          	auipc	a0,0x23
    80203d4a:	3aa50513          	addi	a0,a0,938 # 802270f0 <bcache>
    80203d4e:	ffffd097          	auipc	ra,0xffffd
    80203d52:	95c080e7          	jalr	-1700(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203d56:	00027797          	auipc	a5,0x27
    80203d5a:	39a78793          	addi	a5,a5,922 # 8022b0f0 <bcache+0x4000>
    80203d5e:	00028717          	auipc	a4,0x28
    80203d62:	9fa70713          	addi	a4,a4,-1542 # 8022b758 <bcache+0x4668>
    80203d66:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203d6a:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203d6e:	00023497          	auipc	s1,0x23
    80203d72:	39a48493          	addi	s1,s1,922 # 80227108 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203d76:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203d78:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203d7a:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203d7c:	00007a97          	auipc	s5,0x7
    80203d80:	dfca8a93          	addi	s5,s5,-516 # 8020ab78 <etext+0xb78>
    b->refcnt = 0;
    80203d84:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203d88:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203d8c:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203d90:	6b893783          	ld	a5,1720(s2)
    80203d94:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203d96:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203d9a:	85d6                	mv	a1,s5
    80203d9c:	01048513          	addi	a0,s1,16
    80203da0:	00000097          	auipc	ra,0x0
    80203da4:	26c080e7          	jalr	620(ra) # 8020400c <initsleeplock>
    bcache.head.next->prev = b;
    80203da8:	6b893783          	ld	a5,1720(s2)
    80203dac:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203dae:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203db2:	25848493          	addi	s1,s1,600
    80203db6:	fd3497e3          	bne	s1,s3,80203d84 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203dba:	70e2                	ld	ra,56(sp)
    80203dbc:	7442                	ld	s0,48(sp)
    80203dbe:	74a2                	ld	s1,40(sp)
    80203dc0:	7902                	ld	s2,32(sp)
    80203dc2:	69e2                	ld	s3,24(sp)
    80203dc4:	6a42                	ld	s4,16(sp)
    80203dc6:	6aa2                	ld	s5,8(sp)
    80203dc8:	6121                	addi	sp,sp,64
    80203dca:	8082                	ret

0000000080203dcc <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203dcc:	7179                	addi	sp,sp,-48
    80203dce:	f406                	sd	ra,40(sp)
    80203dd0:	f022                	sd	s0,32(sp)
    80203dd2:	ec26                	sd	s1,24(sp)
    80203dd4:	e84a                	sd	s2,16(sp)
    80203dd6:	e44e                	sd	s3,8(sp)
    80203dd8:	1800                	addi	s0,sp,48
    80203dda:	892a                	mv	s2,a0
    80203ddc:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203dde:	00023517          	auipc	a0,0x23
    80203de2:	31250513          	addi	a0,a0,786 # 802270f0 <bcache>
    80203de6:	ffffd097          	auipc	ra,0xffffd
    80203dea:	908080e7          	jalr	-1784(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203dee:	00028497          	auipc	s1,0x28
    80203df2:	9ba4b483          	ld	s1,-1606(s1) # 8022b7a8 <bcache+0x46b8>
    80203df6:	00028797          	auipc	a5,0x28
    80203dfa:	96278793          	addi	a5,a5,-1694 # 8022b758 <bcache+0x4668>
    80203dfe:	02f48f63          	beq	s1,a5,80203e3c <bread+0x70>
    80203e02:	873e                	mv	a4,a5
    80203e04:	a021                	j	80203e0c <bread+0x40>
    80203e06:	68a4                	ld	s1,80(s1)
    80203e08:	02e48a63          	beq	s1,a4,80203e3c <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80203e0c:	449c                	lw	a5,8(s1)
    80203e0e:	ff279ce3          	bne	a5,s2,80203e06 <bread+0x3a>
    80203e12:	44dc                	lw	a5,12(s1)
    80203e14:	ff3799e3          	bne	a5,s3,80203e06 <bread+0x3a>
      b->refcnt++;
    80203e18:	40bc                	lw	a5,64(s1)
    80203e1a:	2785                	addiw	a5,a5,1
    80203e1c:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203e1e:	00023517          	auipc	a0,0x23
    80203e22:	2d250513          	addi	a0,a0,722 # 802270f0 <bcache>
    80203e26:	ffffd097          	auipc	ra,0xffffd
    80203e2a:	91c080e7          	jalr	-1764(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203e2e:	01048513          	addi	a0,s1,16
    80203e32:	00000097          	auipc	ra,0x0
    80203e36:	214080e7          	jalr	532(ra) # 80204046 <acquiresleep>
      return b;
    80203e3a:	a8b9                	j	80203e98 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203e3c:	00028497          	auipc	s1,0x28
    80203e40:	9644b483          	ld	s1,-1692(s1) # 8022b7a0 <bcache+0x46b0>
    80203e44:	00028797          	auipc	a5,0x28
    80203e48:	91478793          	addi	a5,a5,-1772 # 8022b758 <bcache+0x4668>
    80203e4c:	00f48863          	beq	s1,a5,80203e5c <bread+0x90>
    80203e50:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203e52:	40bc                	lw	a5,64(s1)
    80203e54:	cf81                	beqz	a5,80203e6c <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203e56:	64a4                	ld	s1,72(s1)
    80203e58:	fee49de3          	bne	s1,a4,80203e52 <bread+0x86>
  panic("bget: no buffers");
    80203e5c:	00007517          	auipc	a0,0x7
    80203e60:	d2450513          	addi	a0,a0,-732 # 8020ab80 <etext+0xb80>
    80203e64:	ffffc097          	auipc	ra,0xffffc
    80203e68:	2e0080e7          	jalr	736(ra) # 80200144 <panic>
      b->dev = dev;
    80203e6c:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203e70:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203e74:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203e78:	4785                	li	a5,1
    80203e7a:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203e7c:	00023517          	auipc	a0,0x23
    80203e80:	27450513          	addi	a0,a0,628 # 802270f0 <bcache>
    80203e84:	ffffd097          	auipc	ra,0xffffd
    80203e88:	8be080e7          	jalr	-1858(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203e8c:	01048513          	addi	a0,s1,16
    80203e90:	00000097          	auipc	ra,0x0
    80203e94:	1b6080e7          	jalr	438(ra) # 80204046 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203e98:	409c                	lw	a5,0(s1)
    80203e9a:	cb89                	beqz	a5,80203eac <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203e9c:	8526                	mv	a0,s1
    80203e9e:	70a2                	ld	ra,40(sp)
    80203ea0:	7402                	ld	s0,32(sp)
    80203ea2:	64e2                	ld	s1,24(sp)
    80203ea4:	6942                	ld	s2,16(sp)
    80203ea6:	69a2                	ld	s3,8(sp)
    80203ea8:	6145                	addi	sp,sp,48
    80203eaa:	8082                	ret
    disk_read(b);
    80203eac:	8526                	mv	a0,s1
    80203eae:	00002097          	auipc	ra,0x2
    80203eb2:	054080e7          	jalr	84(ra) # 80205f02 <disk_read>
    b->valid = 1;
    80203eb6:	4785                	li	a5,1
    80203eb8:	c09c                	sw	a5,0(s1)
  return b;
    80203eba:	b7cd                	j	80203e9c <bread+0xd0>

0000000080203ebc <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80203ebc:	1101                	addi	sp,sp,-32
    80203ebe:	ec06                	sd	ra,24(sp)
    80203ec0:	e822                	sd	s0,16(sp)
    80203ec2:	e426                	sd	s1,8(sp)
    80203ec4:	1000                	addi	s0,sp,32
    80203ec6:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203ec8:	0541                	addi	a0,a0,16
    80203eca:	00000097          	auipc	ra,0x0
    80203ece:	216080e7          	jalr	534(ra) # 802040e0 <holdingsleep>
    80203ed2:	c919                	beqz	a0,80203ee8 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80203ed4:	8526                	mv	a0,s1
    80203ed6:	00002097          	auipc	ra,0x2
    80203eda:	046080e7          	jalr	70(ra) # 80205f1c <disk_write>
}
    80203ede:	60e2                	ld	ra,24(sp)
    80203ee0:	6442                	ld	s0,16(sp)
    80203ee2:	64a2                	ld	s1,8(sp)
    80203ee4:	6105                	addi	sp,sp,32
    80203ee6:	8082                	ret
    panic("bwrite");
    80203ee8:	00007517          	auipc	a0,0x7
    80203eec:	cb050513          	addi	a0,a0,-848 # 8020ab98 <etext+0xb98>
    80203ef0:	ffffc097          	auipc	ra,0xffffc
    80203ef4:	254080e7          	jalr	596(ra) # 80200144 <panic>

0000000080203ef8 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80203ef8:	1101                	addi	sp,sp,-32
    80203efa:	ec06                	sd	ra,24(sp)
    80203efc:	e822                	sd	s0,16(sp)
    80203efe:	e426                	sd	s1,8(sp)
    80203f00:	e04a                	sd	s2,0(sp)
    80203f02:	1000                	addi	s0,sp,32
    80203f04:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80203f06:	01050913          	addi	s2,a0,16
    80203f0a:	854a                	mv	a0,s2
    80203f0c:	00000097          	auipc	ra,0x0
    80203f10:	1d4080e7          	jalr	468(ra) # 802040e0 <holdingsleep>
    80203f14:	c925                	beqz	a0,80203f84 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    80203f16:	854a                	mv	a0,s2
    80203f18:	00000097          	auipc	ra,0x0
    80203f1c:	184080e7          	jalr	388(ra) # 8020409c <releasesleep>

  acquire(&bcache.lock);
    80203f20:	00023517          	auipc	a0,0x23
    80203f24:	1d050513          	addi	a0,a0,464 # 802270f0 <bcache>
    80203f28:	ffffc097          	auipc	ra,0xffffc
    80203f2c:	7c6080e7          	jalr	1990(ra) # 802006ee <acquire>
  b->refcnt--;
    80203f30:	40bc                	lw	a5,64(s1)
    80203f32:	37fd                	addiw	a5,a5,-1
    80203f34:	0007871b          	sext.w	a4,a5
    80203f38:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80203f3a:	e71d                	bnez	a4,80203f68 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80203f3c:	68b8                	ld	a4,80(s1)
    80203f3e:	64bc                	ld	a5,72(s1)
    80203f40:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80203f42:	68b8                	ld	a4,80(s1)
    80203f44:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80203f46:	00027797          	auipc	a5,0x27
    80203f4a:	1aa78793          	addi	a5,a5,426 # 8022b0f0 <bcache+0x4000>
    80203f4e:	6b87b703          	ld	a4,1720(a5)
    80203f52:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80203f54:	00028717          	auipc	a4,0x28
    80203f58:	80470713          	addi	a4,a4,-2044 # 8022b758 <bcache+0x4668>
    80203f5c:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80203f5e:	6b87b703          	ld	a4,1720(a5)
    80203f62:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203f64:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203f68:	00023517          	auipc	a0,0x23
    80203f6c:	18850513          	addi	a0,a0,392 # 802270f0 <bcache>
    80203f70:	ffffc097          	auipc	ra,0xffffc
    80203f74:	7d2080e7          	jalr	2002(ra) # 80200742 <release>
}
    80203f78:	60e2                	ld	ra,24(sp)
    80203f7a:	6442                	ld	s0,16(sp)
    80203f7c:	64a2                	ld	s1,8(sp)
    80203f7e:	6902                	ld	s2,0(sp)
    80203f80:	6105                	addi	sp,sp,32
    80203f82:	8082                	ret
    panic("brelse");
    80203f84:	00007517          	auipc	a0,0x7
    80203f88:	c1c50513          	addi	a0,a0,-996 # 8020aba0 <etext+0xba0>
    80203f8c:	ffffc097          	auipc	ra,0xffffc
    80203f90:	1b8080e7          	jalr	440(ra) # 80200144 <panic>

0000000080203f94 <bpin>:

void
bpin(struct buf *b) {
    80203f94:	1101                	addi	sp,sp,-32
    80203f96:	ec06                	sd	ra,24(sp)
    80203f98:	e822                	sd	s0,16(sp)
    80203f9a:	e426                	sd	s1,8(sp)
    80203f9c:	1000                	addi	s0,sp,32
    80203f9e:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203fa0:	00023517          	auipc	a0,0x23
    80203fa4:	15050513          	addi	a0,a0,336 # 802270f0 <bcache>
    80203fa8:	ffffc097          	auipc	ra,0xffffc
    80203fac:	746080e7          	jalr	1862(ra) # 802006ee <acquire>
  b->refcnt++;
    80203fb0:	40bc                	lw	a5,64(s1)
    80203fb2:	2785                	addiw	a5,a5,1
    80203fb4:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203fb6:	00023517          	auipc	a0,0x23
    80203fba:	13a50513          	addi	a0,a0,314 # 802270f0 <bcache>
    80203fbe:	ffffc097          	auipc	ra,0xffffc
    80203fc2:	784080e7          	jalr	1924(ra) # 80200742 <release>
}
    80203fc6:	60e2                	ld	ra,24(sp)
    80203fc8:	6442                	ld	s0,16(sp)
    80203fca:	64a2                	ld	s1,8(sp)
    80203fcc:	6105                	addi	sp,sp,32
    80203fce:	8082                	ret

0000000080203fd0 <bunpin>:

void
bunpin(struct buf *b) {
    80203fd0:	1101                	addi	sp,sp,-32
    80203fd2:	ec06                	sd	ra,24(sp)
    80203fd4:	e822                	sd	s0,16(sp)
    80203fd6:	e426                	sd	s1,8(sp)
    80203fd8:	1000                	addi	s0,sp,32
    80203fda:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203fdc:	00023517          	auipc	a0,0x23
    80203fe0:	11450513          	addi	a0,a0,276 # 802270f0 <bcache>
    80203fe4:	ffffc097          	auipc	ra,0xffffc
    80203fe8:	70a080e7          	jalr	1802(ra) # 802006ee <acquire>
  b->refcnt--;
    80203fec:	40bc                	lw	a5,64(s1)
    80203fee:	37fd                	addiw	a5,a5,-1
    80203ff0:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203ff2:	00023517          	auipc	a0,0x23
    80203ff6:	0fe50513          	addi	a0,a0,254 # 802270f0 <bcache>
    80203ffa:	ffffc097          	auipc	ra,0xffffc
    80203ffe:	748080e7          	jalr	1864(ra) # 80200742 <release>
}
    80204002:	60e2                	ld	ra,24(sp)
    80204004:	6442                	ld	s0,16(sp)
    80204006:	64a2                	ld	s1,8(sp)
    80204008:	6105                	addi	sp,sp,32
    8020400a:	8082                	ret

000000008020400c <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    8020400c:	1101                	addi	sp,sp,-32
    8020400e:	ec06                	sd	ra,24(sp)
    80204010:	e822                	sd	s0,16(sp)
    80204012:	e426                	sd	s1,8(sp)
    80204014:	e04a                	sd	s2,0(sp)
    80204016:	1000                	addi	s0,sp,32
    80204018:	84aa                	mv	s1,a0
    8020401a:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    8020401c:	00007597          	auipc	a1,0x7
    80204020:	b8c58593          	addi	a1,a1,-1140 # 8020aba8 <etext+0xba8>
    80204024:	0521                	addi	a0,a0,8
    80204026:	ffffc097          	auipc	ra,0xffffc
    8020402a:	684080e7          	jalr	1668(ra) # 802006aa <initlock>
  lk->name = name;
    8020402e:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80204032:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80204036:	0204a423          	sw	zero,40(s1)
}
    8020403a:	60e2                	ld	ra,24(sp)
    8020403c:	6442                	ld	s0,16(sp)
    8020403e:	64a2                	ld	s1,8(sp)
    80204040:	6902                	ld	s2,0(sp)
    80204042:	6105                	addi	sp,sp,32
    80204044:	8082                	ret

0000000080204046 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80204046:	1101                	addi	sp,sp,-32
    80204048:	ec06                	sd	ra,24(sp)
    8020404a:	e822                	sd	s0,16(sp)
    8020404c:	e426                	sd	s1,8(sp)
    8020404e:	e04a                	sd	s2,0(sp)
    80204050:	1000                	addi	s0,sp,32
    80204052:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80204054:	00850913          	addi	s2,a0,8
    80204058:	854a                	mv	a0,s2
    8020405a:	ffffc097          	auipc	ra,0xffffc
    8020405e:	694080e7          	jalr	1684(ra) # 802006ee <acquire>
  while (lk->locked) {
    80204062:	409c                	lw	a5,0(s1)
    80204064:	cb89                	beqz	a5,80204076 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80204066:	85ca                	mv	a1,s2
    80204068:	8526                	mv	a0,s1
    8020406a:	ffffe097          	auipc	ra,0xffffe
    8020406e:	4ac080e7          	jalr	1196(ra) # 80202516 <sleep>
  while (lk->locked) {
    80204072:	409c                	lw	a5,0(s1)
    80204074:	fbed                	bnez	a5,80204066 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80204076:	4785                	li	a5,1
    80204078:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    8020407a:	ffffe097          	auipc	ra,0xffffe
    8020407e:	b8e080e7          	jalr	-1138(ra) # 80201c08 <myproc>
    80204082:	5d1c                	lw	a5,56(a0)
    80204084:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80204086:	854a                	mv	a0,s2
    80204088:	ffffc097          	auipc	ra,0xffffc
    8020408c:	6ba080e7          	jalr	1722(ra) # 80200742 <release>
}
    80204090:	60e2                	ld	ra,24(sp)
    80204092:	6442                	ld	s0,16(sp)
    80204094:	64a2                	ld	s1,8(sp)
    80204096:	6902                	ld	s2,0(sp)
    80204098:	6105                	addi	sp,sp,32
    8020409a:	8082                	ret

000000008020409c <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    8020409c:	1101                	addi	sp,sp,-32
    8020409e:	ec06                	sd	ra,24(sp)
    802040a0:	e822                	sd	s0,16(sp)
    802040a2:	e426                	sd	s1,8(sp)
    802040a4:	e04a                	sd	s2,0(sp)
    802040a6:	1000                	addi	s0,sp,32
    802040a8:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802040aa:	00850913          	addi	s2,a0,8
    802040ae:	854a                	mv	a0,s2
    802040b0:	ffffc097          	auipc	ra,0xffffc
    802040b4:	63e080e7          	jalr	1598(ra) # 802006ee <acquire>
  lk->locked = 0;
    802040b8:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802040bc:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802040c0:	8526                	mv	a0,s1
    802040c2:	ffffe097          	auipc	ra,0xffffe
    802040c6:	5d0080e7          	jalr	1488(ra) # 80202692 <wakeup>
  release(&lk->lk);
    802040ca:	854a                	mv	a0,s2
    802040cc:	ffffc097          	auipc	ra,0xffffc
    802040d0:	676080e7          	jalr	1654(ra) # 80200742 <release>
}
    802040d4:	60e2                	ld	ra,24(sp)
    802040d6:	6442                	ld	s0,16(sp)
    802040d8:	64a2                	ld	s1,8(sp)
    802040da:	6902                	ld	s2,0(sp)
    802040dc:	6105                	addi	sp,sp,32
    802040de:	8082                	ret

00000000802040e0 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    802040e0:	7179                	addi	sp,sp,-48
    802040e2:	f406                	sd	ra,40(sp)
    802040e4:	f022                	sd	s0,32(sp)
    802040e6:	ec26                	sd	s1,24(sp)
    802040e8:	e84a                	sd	s2,16(sp)
    802040ea:	1800                	addi	s0,sp,48
    802040ec:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    802040ee:	00850913          	addi	s2,a0,8
    802040f2:	854a                	mv	a0,s2
    802040f4:	ffffc097          	auipc	ra,0xffffc
    802040f8:	5fa080e7          	jalr	1530(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    802040fc:	409c                	lw	a5,0(s1)
    802040fe:	ef91                	bnez	a5,8020411a <holdingsleep+0x3a>
    80204100:	4481                	li	s1,0
  release(&lk->lk);
    80204102:	854a                	mv	a0,s2
    80204104:	ffffc097          	auipc	ra,0xffffc
    80204108:	63e080e7          	jalr	1598(ra) # 80200742 <release>
  return r;
}
    8020410c:	8526                	mv	a0,s1
    8020410e:	70a2                	ld	ra,40(sp)
    80204110:	7402                	ld	s0,32(sp)
    80204112:	64e2                	ld	s1,24(sp)
    80204114:	6942                	ld	s2,16(sp)
    80204116:	6145                	addi	sp,sp,48
    80204118:	8082                	ret
    8020411a:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    8020411c:	0284a983          	lw	s3,40(s1)
    80204120:	ffffe097          	auipc	ra,0xffffe
    80204124:	ae8080e7          	jalr	-1304(ra) # 80201c08 <myproc>
    80204128:	5d04                	lw	s1,56(a0)
    8020412a:	413484b3          	sub	s1,s1,s3
    8020412e:	0014b493          	seqz	s1,s1
    80204132:	69a2                	ld	s3,8(sp)
    80204134:	b7f9                	j	80204102 <holdingsleep+0x22>

0000000080204136 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80204136:	1101                	addi	sp,sp,-32
    80204138:	ec06                	sd	ra,24(sp)
    8020413a:	e822                	sd	s0,16(sp)
    8020413c:	e426                	sd	s1,8(sp)
    8020413e:	e04a                	sd	s2,0(sp)
    80204140:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80204142:	00007597          	auipc	a1,0x7
    80204146:	a7658593          	addi	a1,a1,-1418 # 8020abb8 <etext+0xbb8>
    8020414a:	00028517          	auipc	a0,0x28
    8020414e:	90650513          	addi	a0,a0,-1786 # 8022ba50 <ftable>
    80204152:	ffffc097          	auipc	ra,0xffffc
    80204156:	558080e7          	jalr	1368(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020415a:	00028497          	auipc	s1,0x28
    8020415e:	90e48493          	addi	s1,s1,-1778 # 8022ba68 <ftable+0x18>
    80204162:	00029917          	auipc	s2,0x29
    80204166:	8a690913          	addi	s2,s2,-1882 # 8022ca08 <tickslock>
    memset(f, 0, sizeof(struct file));
    8020416a:	02800613          	li	a2,40
    8020416e:	4581                	li	a1,0
    80204170:	8526                	mv	a0,s1
    80204172:	ffffc097          	auipc	ra,0xffffc
    80204176:	618080e7          	jalr	1560(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020417a:	02848493          	addi	s1,s1,40
    8020417e:	ff2496e3          	bne	s1,s2,8020416a <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80204182:	60e2                	ld	ra,24(sp)
    80204184:	6442                	ld	s0,16(sp)
    80204186:	64a2                	ld	s1,8(sp)
    80204188:	6902                	ld	s2,0(sp)
    8020418a:	6105                	addi	sp,sp,32
    8020418c:	8082                	ret

000000008020418e <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    8020418e:	1101                	addi	sp,sp,-32
    80204190:	ec06                	sd	ra,24(sp)
    80204192:	e822                	sd	s0,16(sp)
    80204194:	e426                	sd	s1,8(sp)
    80204196:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80204198:	00028517          	auipc	a0,0x28
    8020419c:	8b850513          	addi	a0,a0,-1864 # 8022ba50 <ftable>
    802041a0:	ffffc097          	auipc	ra,0xffffc
    802041a4:	54e080e7          	jalr	1358(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802041a8:	00028497          	auipc	s1,0x28
    802041ac:	8c048493          	addi	s1,s1,-1856 # 8022ba68 <ftable+0x18>
    802041b0:	00029717          	auipc	a4,0x29
    802041b4:	85870713          	addi	a4,a4,-1960 # 8022ca08 <tickslock>
    if(f->ref == 0){
    802041b8:	40dc                	lw	a5,4(s1)
    802041ba:	cf99                	beqz	a5,802041d8 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802041bc:	02848493          	addi	s1,s1,40
    802041c0:	fee49ce3          	bne	s1,a4,802041b8 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802041c4:	00028517          	auipc	a0,0x28
    802041c8:	88c50513          	addi	a0,a0,-1908 # 8022ba50 <ftable>
    802041cc:	ffffc097          	auipc	ra,0xffffc
    802041d0:	576080e7          	jalr	1398(ra) # 80200742 <release>
  return NULL;
    802041d4:	4481                	li	s1,0
    802041d6:	a819                	j	802041ec <filealloc+0x5e>
      f->ref = 1;
    802041d8:	4785                	li	a5,1
    802041da:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    802041dc:	00028517          	auipc	a0,0x28
    802041e0:	87450513          	addi	a0,a0,-1932 # 8022ba50 <ftable>
    802041e4:	ffffc097          	auipc	ra,0xffffc
    802041e8:	55e080e7          	jalr	1374(ra) # 80200742 <release>
}
    802041ec:	8526                	mv	a0,s1
    802041ee:	60e2                	ld	ra,24(sp)
    802041f0:	6442                	ld	s0,16(sp)
    802041f2:	64a2                	ld	s1,8(sp)
    802041f4:	6105                	addi	sp,sp,32
    802041f6:	8082                	ret

00000000802041f8 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    802041f8:	1101                	addi	sp,sp,-32
    802041fa:	ec06                	sd	ra,24(sp)
    802041fc:	e822                	sd	s0,16(sp)
    802041fe:	e426                	sd	s1,8(sp)
    80204200:	1000                	addi	s0,sp,32
    80204202:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80204204:	00028517          	auipc	a0,0x28
    80204208:	84c50513          	addi	a0,a0,-1972 # 8022ba50 <ftable>
    8020420c:	ffffc097          	auipc	ra,0xffffc
    80204210:	4e2080e7          	jalr	1250(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80204214:	40dc                	lw	a5,4(s1)
    80204216:	02f05263          	blez	a5,8020423a <filedup+0x42>
    panic("filedup");
  f->ref++;
    8020421a:	2785                	addiw	a5,a5,1
    8020421c:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    8020421e:	00028517          	auipc	a0,0x28
    80204222:	83250513          	addi	a0,a0,-1998 # 8022ba50 <ftable>
    80204226:	ffffc097          	auipc	ra,0xffffc
    8020422a:	51c080e7          	jalr	1308(ra) # 80200742 <release>
  return f;
}
    8020422e:	8526                	mv	a0,s1
    80204230:	60e2                	ld	ra,24(sp)
    80204232:	6442                	ld	s0,16(sp)
    80204234:	64a2                	ld	s1,8(sp)
    80204236:	6105                	addi	sp,sp,32
    80204238:	8082                	ret
    panic("filedup");
    8020423a:	00007517          	auipc	a0,0x7
    8020423e:	98650513          	addi	a0,a0,-1658 # 8020abc0 <etext+0xbc0>
    80204242:	ffffc097          	auipc	ra,0xffffc
    80204246:	f02080e7          	jalr	-254(ra) # 80200144 <panic>

000000008020424a <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    8020424a:	7139                	addi	sp,sp,-64
    8020424c:	fc06                	sd	ra,56(sp)
    8020424e:	f822                	sd	s0,48(sp)
    80204250:	f426                	sd	s1,40(sp)
    80204252:	0080                	addi	s0,sp,64
    80204254:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80204256:	00027517          	auipc	a0,0x27
    8020425a:	7fa50513          	addi	a0,a0,2042 # 8022ba50 <ftable>
    8020425e:	ffffc097          	auipc	ra,0xffffc
    80204262:	490080e7          	jalr	1168(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80204266:	40dc                	lw	a5,4(s1)
    80204268:	04f05b63          	blez	a5,802042be <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    8020426c:	37fd                	addiw	a5,a5,-1
    8020426e:	0007871b          	sext.w	a4,a5
    80204272:	c0dc                	sw	a5,4(s1)
    80204274:	06e04163          	bgtz	a4,802042d6 <fileclose+0x8c>
    80204278:	f04a                	sd	s2,32(sp)
    8020427a:	ec4e                	sd	s3,24(sp)
    8020427c:	e852                	sd	s4,16(sp)
    8020427e:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80204280:	0004a903          	lw	s2,0(s1)
    80204284:	0094ca03          	lbu	s4,9(s1)
    80204288:	0104b983          	ld	s3,16(s1)
    8020428c:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80204290:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80204294:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80204298:	00027517          	auipc	a0,0x27
    8020429c:	7b850513          	addi	a0,a0,1976 # 8022ba50 <ftable>
    802042a0:	ffffc097          	auipc	ra,0xffffc
    802042a4:	4a2080e7          	jalr	1186(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    802042a8:	4785                	li	a5,1
    802042aa:	04f90363          	beq	s2,a5,802042f0 <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    802042ae:	4789                	li	a5,2
    802042b0:	04f90b63          	beq	s2,a5,80204306 <fileclose+0xbc>
    802042b4:	7902                	ld	s2,32(sp)
    802042b6:	69e2                	ld	s3,24(sp)
    802042b8:	6a42                	ld	s4,16(sp)
    802042ba:	6aa2                	ld	s5,8(sp)
    802042bc:	a02d                	j	802042e6 <fileclose+0x9c>
    802042be:	f04a                	sd	s2,32(sp)
    802042c0:	ec4e                	sd	s3,24(sp)
    802042c2:	e852                	sd	s4,16(sp)
    802042c4:	e456                	sd	s5,8(sp)
    panic("fileclose");
    802042c6:	00007517          	auipc	a0,0x7
    802042ca:	90250513          	addi	a0,a0,-1790 # 8020abc8 <etext+0xbc8>
    802042ce:	ffffc097          	auipc	ra,0xffffc
    802042d2:	e76080e7          	jalr	-394(ra) # 80200144 <panic>
    release(&ftable.lock);
    802042d6:	00027517          	auipc	a0,0x27
    802042da:	77a50513          	addi	a0,a0,1914 # 8022ba50 <ftable>
    802042de:	ffffc097          	auipc	ra,0xffffc
    802042e2:	464080e7          	jalr	1124(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    802042e6:	70e2                	ld	ra,56(sp)
    802042e8:	7442                	ld	s0,48(sp)
    802042ea:	74a2                	ld	s1,40(sp)
    802042ec:	6121                	addi	sp,sp,64
    802042ee:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    802042f0:	85d2                	mv	a1,s4
    802042f2:	854e                	mv	a0,s3
    802042f4:	00000097          	auipc	ra,0x0
    802042f8:	408080e7          	jalr	1032(ra) # 802046fc <pipeclose>
    802042fc:	7902                	ld	s2,32(sp)
    802042fe:	69e2                	ld	s3,24(sp)
    80204300:	6a42                	ld	s4,16(sp)
    80204302:	6aa2                	ld	s5,8(sp)
    80204304:	b7cd                	j	802042e6 <fileclose+0x9c>
    eput(ff.ep);
    80204306:	8556                	mv	a0,s5
    80204308:	00003097          	auipc	ra,0x3
    8020430c:	e8c080e7          	jalr	-372(ra) # 80207194 <eput>
    80204310:	7902                	ld	s2,32(sp)
    80204312:	69e2                	ld	s3,24(sp)
    80204314:	6a42                	ld	s4,16(sp)
    80204316:	6aa2                	ld	s5,8(sp)
    80204318:	b7f9                	j	802042e6 <fileclose+0x9c>

000000008020431a <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    8020431a:	4118                	lw	a4,0(a0)
    8020431c:	4789                	li	a5,2
    8020431e:	04f71e63          	bne	a4,a5,8020437a <filestat+0x60>
{
    80204322:	7171                	addi	sp,sp,-176
    80204324:	f506                	sd	ra,168(sp)
    80204326:	f122                	sd	s0,160(sp)
    80204328:	ed26                	sd	s1,152(sp)
    8020432a:	e94a                	sd	s2,144(sp)
    8020432c:	e54e                	sd	s3,136(sp)
    8020432e:	1900                	addi	s0,sp,176
    80204330:	84aa                	mv	s1,a0
    80204332:	892e                	mv	s2,a1
    elock(f->ep);
    80204334:	6d08                	ld	a0,24(a0)
    80204336:	00003097          	auipc	ra,0x3
    8020433a:	dda080e7          	jalr	-550(ra) # 80207110 <elock>
    estat(f->ep, &st);
    8020433e:	f5840993          	addi	s3,s0,-168
    80204342:	85ce                	mv	a1,s3
    80204344:	6c88                	ld	a0,24(s1)
    80204346:	00003097          	auipc	ra,0x3
    8020434a:	f8a080e7          	jalr	-118(ra) # 802072d0 <estat>
    eunlock(f->ep);
    8020434e:	6c88                	ld	a0,24(s1)
    80204350:	00003097          	auipc	ra,0x3
    80204354:	df6080e7          	jalr	-522(ra) # 80207146 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80204358:	07800613          	li	a2,120
    8020435c:	85ce                	mv	a1,s3
    8020435e:	854a                	mv	a0,s2
    80204360:	ffffd097          	auipc	ra,0xffffd
    80204364:	06e080e7          	jalr	110(ra) # 802013ce <copyout2>
    80204368:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    8020436c:	70aa                	ld	ra,168(sp)
    8020436e:	740a                	ld	s0,160(sp)
    80204370:	64ea                	ld	s1,152(sp)
    80204372:	694a                	ld	s2,144(sp)
    80204374:	69aa                	ld	s3,136(sp)
    80204376:	614d                	addi	sp,sp,176
    80204378:	8082                	ret
  return -1;
    8020437a:	557d                	li	a0,-1
}
    8020437c:	8082                	ret

000000008020437e <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    8020437e:	7179                	addi	sp,sp,-48
    80204380:	f406                	sd	ra,40(sp)
    80204382:	f022                	sd	s0,32(sp)
    80204384:	e84a                	sd	s2,16(sp)
    80204386:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80204388:	00854783          	lbu	a5,8(a0)
    8020438c:	cbc5                	beqz	a5,8020443c <fileread+0xbe>
    8020438e:	ec26                	sd	s1,24(sp)
    80204390:	e44e                	sd	s3,8(sp)
    80204392:	84aa                	mv	s1,a0
    80204394:	892e                	mv	s2,a1
    80204396:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80204398:	411c                	lw	a5,0(a0)
    8020439a:	4709                	li	a4,2
    8020439c:	04e78c63          	beq	a5,a4,802043f4 <fileread+0x76>
    802043a0:	470d                	li	a4,3
    802043a2:	02e78363          	beq	a5,a4,802043c8 <fileread+0x4a>
    802043a6:	4705                	li	a4,1
    802043a8:	08e79263          	bne	a5,a4,8020442c <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    802043ac:	6908                	ld	a0,16(a0)
    802043ae:	00000097          	auipc	ra,0x0
    802043b2:	4b4080e7          	jalr	1204(ra) # 80204862 <piperead>
    802043b6:	892a                	mv	s2,a0
        break;
    802043b8:	64e2                	ld	s1,24(sp)
    802043ba:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    802043bc:	854a                	mv	a0,s2
    802043be:	70a2                	ld	ra,40(sp)
    802043c0:	7402                	ld	s0,32(sp)
    802043c2:	6942                	ld	s2,16(sp)
    802043c4:	6145                	addi	sp,sp,48
    802043c6:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    802043c8:	02451783          	lh	a5,36(a0)
    802043cc:	03079693          	slli	a3,a5,0x30
    802043d0:	92c1                	srli	a3,a3,0x30
    802043d2:	4725                	li	a4,9
    802043d4:	06d76663          	bltu	a4,a3,80204440 <fileread+0xc2>
    802043d8:	0792                	slli	a5,a5,0x4
    802043da:	00027717          	auipc	a4,0x27
    802043de:	5d670713          	addi	a4,a4,1494 # 8022b9b0 <devsw>
    802043e2:	97ba                	add	a5,a5,a4
    802043e4:	639c                	ld	a5,0(a5)
    802043e6:	c3ad                	beqz	a5,80204448 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    802043e8:	4505                	li	a0,1
    802043ea:	9782                	jalr	a5
    802043ec:	892a                	mv	s2,a0
        break;
    802043ee:	64e2                	ld	s1,24(sp)
    802043f0:	69a2                	ld	s3,8(sp)
    802043f2:	b7e9                	j	802043bc <fileread+0x3e>
        elock(f->ep);
    802043f4:	6d08                	ld	a0,24(a0)
    802043f6:	00003097          	auipc	ra,0x3
    802043fa:	d1a080e7          	jalr	-742(ra) # 80207110 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    802043fe:	874e                	mv	a4,s3
    80204400:	5094                	lw	a3,32(s1)
    80204402:	864a                	mv	a2,s2
    80204404:	4585                	li	a1,1
    80204406:	6c88                	ld	a0,24(s1)
    80204408:	00002097          	auipc	ra,0x2
    8020440c:	3ce080e7          	jalr	974(ra) # 802067d6 <eread>
    80204410:	892a                	mv	s2,a0
    80204412:	00a05563          	blez	a0,8020441c <fileread+0x9e>
            f->off += r;
    80204416:	509c                	lw	a5,32(s1)
    80204418:	9fa9                	addw	a5,a5,a0
    8020441a:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    8020441c:	6c88                	ld	a0,24(s1)
    8020441e:	00003097          	auipc	ra,0x3
    80204422:	d28080e7          	jalr	-728(ra) # 80207146 <eunlock>
        break;
    80204426:	64e2                	ld	s1,24(sp)
    80204428:	69a2                	ld	s3,8(sp)
    8020442a:	bf49                	j	802043bc <fileread+0x3e>
      panic("fileread");
    8020442c:	00006517          	auipc	a0,0x6
    80204430:	7ac50513          	addi	a0,a0,1964 # 8020abd8 <etext+0xbd8>
    80204434:	ffffc097          	auipc	ra,0xffffc
    80204438:	d10080e7          	jalr	-752(ra) # 80200144 <panic>
    return -1;
    8020443c:	597d                	li	s2,-1
    8020443e:	bfbd                	j	802043bc <fileread+0x3e>
          return -1;
    80204440:	597d                	li	s2,-1
    80204442:	64e2                	ld	s1,24(sp)
    80204444:	69a2                	ld	s3,8(sp)
    80204446:	bf9d                	j	802043bc <fileread+0x3e>
    80204448:	597d                	li	s2,-1
    8020444a:	64e2                	ld	s1,24(sp)
    8020444c:	69a2                	ld	s3,8(sp)
    8020444e:	b7bd                	j	802043bc <fileread+0x3e>

0000000080204450 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80204450:	7179                	addi	sp,sp,-48
    80204452:	f406                	sd	ra,40(sp)
    80204454:	f022                	sd	s0,32(sp)
    80204456:	e84a                	sd	s2,16(sp)
    80204458:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    8020445a:	00954783          	lbu	a5,9(a0)
    8020445e:	cfdd                	beqz	a5,8020451c <filewrite+0xcc>
    80204460:	ec26                	sd	s1,24(sp)
    80204462:	e44e                	sd	s3,8(sp)
    80204464:	84aa                	mv	s1,a0
    80204466:	892e                	mv	s2,a1
    80204468:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    8020446a:	411c                	lw	a5,0(a0)
    8020446c:	4705                	li	a4,1
    8020446e:	04e78a63          	beq	a5,a4,802044c2 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80204472:	470d                	li	a4,3
    80204474:	06e78063          	beq	a5,a4,802044d4 <filewrite+0x84>
    80204478:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    8020447a:	4709                	li	a4,2
    8020447c:	08e79863          	bne	a5,a4,8020450c <filewrite+0xbc>
    elock(f->ep);
    80204480:	6d08                	ld	a0,24(a0)
    80204482:	00003097          	auipc	ra,0x3
    80204486:	c8e080e7          	jalr	-882(ra) # 80207110 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020448a:	00098a1b          	sext.w	s4,s3
    8020448e:	8752                	mv	a4,s4
    80204490:	5094                	lw	a3,32(s1)
    80204492:	864a                	mv	a2,s2
    80204494:	4585                	li	a1,1
    80204496:	6c88                	ld	a0,24(s1)
    80204498:	00002097          	auipc	ra,0x2
    8020449c:	44c080e7          	jalr	1100(ra) # 802068e4 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    802044a0:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    802044a2:	05350f63          	beq	a0,s3,80204500 <filewrite+0xb0>
    }
    eunlock(f->ep);
    802044a6:	6c88                	ld	a0,24(s1)
    802044a8:	00003097          	auipc	ra,0x3
    802044ac:	c9e080e7          	jalr	-866(ra) # 80207146 <eunlock>
    802044b0:	64e2                	ld	s1,24(sp)
    802044b2:	69a2                	ld	s3,8(sp)
    802044b4:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    802044b6:	854a                	mv	a0,s2
    802044b8:	70a2                	ld	ra,40(sp)
    802044ba:	7402                	ld	s0,32(sp)
    802044bc:	6942                	ld	s2,16(sp)
    802044be:	6145                	addi	sp,sp,48
    802044c0:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    802044c2:	6908                	ld	a0,16(a0)
    802044c4:	00000097          	auipc	ra,0x0
    802044c8:	2a8080e7          	jalr	680(ra) # 8020476c <pipewrite>
    802044cc:	892a                	mv	s2,a0
    802044ce:	64e2                	ld	s1,24(sp)
    802044d0:	69a2                	ld	s3,8(sp)
    802044d2:	b7d5                	j	802044b6 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    802044d4:	02451783          	lh	a5,36(a0)
    802044d8:	03079693          	slli	a3,a5,0x30
    802044dc:	92c1                	srli	a3,a3,0x30
    802044de:	4725                	li	a4,9
    802044e0:	04d76063          	bltu	a4,a3,80204520 <filewrite+0xd0>
    802044e4:	0792                	slli	a5,a5,0x4
    802044e6:	00027717          	auipc	a4,0x27
    802044ea:	4ca70713          	addi	a4,a4,1226 # 8022b9b0 <devsw>
    802044ee:	97ba                	add	a5,a5,a4
    802044f0:	679c                	ld	a5,8(a5)
    802044f2:	cb9d                	beqz	a5,80204528 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    802044f4:	4505                	li	a0,1
    802044f6:	9782                	jalr	a5
    802044f8:	892a                	mv	s2,a0
    802044fa:	64e2                	ld	s1,24(sp)
    802044fc:	69a2                	ld	s3,8(sp)
    802044fe:	bf65                	j	802044b6 <filewrite+0x66>
      f->off += n;
    80204500:	509c                	lw	a5,32(s1)
    80204502:	014787bb          	addw	a5,a5,s4
    80204506:	d09c                	sw	a5,32(s1)
      ret = n;
    80204508:	894e                	mv	s2,s3
    8020450a:	bf71                	j	802044a6 <filewrite+0x56>
    panic("filewrite");
    8020450c:	00006517          	auipc	a0,0x6
    80204510:	6dc50513          	addi	a0,a0,1756 # 8020abe8 <etext+0xbe8>
    80204514:	ffffc097          	auipc	ra,0xffffc
    80204518:	c30080e7          	jalr	-976(ra) # 80200144 <panic>
    return -1;
    8020451c:	597d                	li	s2,-1
    8020451e:	bf61                	j	802044b6 <filewrite+0x66>
      return -1;
    80204520:	597d                	li	s2,-1
    80204522:	64e2                	ld	s1,24(sp)
    80204524:	69a2                	ld	s3,8(sp)
    80204526:	bf41                	j	802044b6 <filewrite+0x66>
    80204528:	597d                	li	s2,-1
    8020452a:	64e2                	ld	s1,24(sp)
    8020452c:	69a2                	ld	s3,8(sp)
    8020452e:	b761                	j	802044b6 <filewrite+0x66>

0000000080204530 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204530:	00854783          	lbu	a5,8(a0)
    80204534:	cbf9                	beqz	a5,8020460a <dirnext+0xda>
{
    80204536:	dd010113          	addi	sp,sp,-560
    8020453a:	22113423          	sd	ra,552(sp)
    8020453e:	22813023          	sd	s0,544(sp)
    80204542:	20913c23          	sd	s1,536(sp)
    80204546:	ffd6                	sd	s5,504(sp)
    80204548:	1c00                	addi	s0,sp,560
    8020454a:	84aa                	mv	s1,a0
    8020454c:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    8020454e:	6d18                	ld	a4,24(a0)
    80204550:	10074783          	lbu	a5,256(a4)
    80204554:	8bc1                	andi	a5,a5,16
    return -1;
    80204556:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204558:	eb99                	bnez	a5,8020456e <dirnext+0x3e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    8020455a:	22813083          	ld	ra,552(sp)
    8020455e:	22013403          	ld	s0,544(sp)
    80204562:	21813483          	ld	s1,536(sp)
    80204566:	7afe                	ld	s5,504(sp)
    80204568:	23010113          	addi	sp,sp,560
    8020456c:	8082                	ret
    8020456e:	21213823          	sd	s2,528(sp)
    80204572:	21313423          	sd	s3,520(sp)
    80204576:	21413023          	sd	s4,512(sp)
  int count = 0;
    8020457a:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    8020457e:	853a                	mv	a0,a4
    80204580:	00003097          	auipc	ra,0x3
    80204584:	b90080e7          	jalr	-1136(ra) # 80207110 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204588:	ddc40a13          	addi	s4,s0,-548
    8020458c:	e5840993          	addi	s3,s0,-424
    80204590:	a801                	j	802045a0 <dirnext+0x70>
    f->off += count * 32;
    80204592:	ddc42783          	lw	a5,-548(s0)
    80204596:	0057979b          	slliw	a5,a5,0x5
    8020459a:	5098                	lw	a4,32(s1)
    8020459c:	9fb9                	addw	a5,a5,a4
    8020459e:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    802045a0:	86d2                	mv	a3,s4
    802045a2:	5090                	lw	a2,32(s1)
    802045a4:	85ce                	mv	a1,s3
    802045a6:	6c88                	ld	a0,24(s1)
    802045a8:	00003097          	auipc	ra,0x3
    802045ac:	d56080e7          	jalr	-682(ra) # 802072fe <enext>
    802045b0:	892a                	mv	s2,a0
    802045b2:	d165                	beqz	a0,80204592 <dirnext+0x62>
  eunlock(f->ep);
    802045b4:	6c88                	ld	a0,24(s1)
    802045b6:	00003097          	auipc	ra,0x3
    802045ba:	b90080e7          	jalr	-1136(ra) # 80207146 <eunlock>
  if (ret == -1)
    802045be:	57fd                	li	a5,-1
    return 0;
    802045c0:	4501                	li	a0,0
  if (ret == -1)
    802045c2:	04f90663          	beq	s2,a5,8020460e <dirnext+0xde>
  f->off += count * 32;
    802045c6:	ddc42783          	lw	a5,-548(s0)
    802045ca:	0057979b          	slliw	a5,a5,0x5
    802045ce:	5098                	lw	a4,32(s1)
    802045d0:	9fb9                	addw	a5,a5,a4
    802045d2:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    802045d4:	de040493          	addi	s1,s0,-544
    802045d8:	85a6                	mv	a1,s1
    802045da:	e5840513          	addi	a0,s0,-424
    802045de:	00003097          	auipc	ra,0x3
    802045e2:	cf2080e7          	jalr	-782(ra) # 802072d0 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    802045e6:	07800613          	li	a2,120
    802045ea:	85a6                	mv	a1,s1
    802045ec:	8556                	mv	a0,s5
    802045ee:	ffffd097          	auipc	ra,0xffffd
    802045f2:	de0080e7          	jalr	-544(ra) # 802013ce <copyout2>
  return 1;
    802045f6:	957d                	srai	a0,a0,0x3f
    802045f8:	00156513          	ori	a0,a0,1
    802045fc:	21013903          	ld	s2,528(sp)
    80204600:	20813983          	ld	s3,520(sp)
    80204604:	20013a03          	ld	s4,512(sp)
    80204608:	bf89                	j	8020455a <dirnext+0x2a>
    return -1;
    8020460a:	557d                	li	a0,-1
    8020460c:	8082                	ret
    8020460e:	21013903          	ld	s2,528(sp)
    80204612:	20813983          	ld	s3,520(sp)
    80204616:	20013a03          	ld	s4,512(sp)
    8020461a:	b781                	j	8020455a <dirnext+0x2a>

000000008020461c <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    8020461c:	7179                	addi	sp,sp,-48
    8020461e:	f406                	sd	ra,40(sp)
    80204620:	f022                	sd	s0,32(sp)
    80204622:	ec26                	sd	s1,24(sp)
    80204624:	e052                	sd	s4,0(sp)
    80204626:	1800                	addi	s0,sp,48
    80204628:	84aa                	mv	s1,a0
    8020462a:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    8020462c:	0005b023          	sd	zero,0(a1)
    80204630:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80204634:	00000097          	auipc	ra,0x0
    80204638:	b5a080e7          	jalr	-1190(ra) # 8020418e <filealloc>
    8020463c:	e088                	sd	a0,0(s1)
    8020463e:	cd49                	beqz	a0,802046d8 <pipealloc+0xbc>
    80204640:	00000097          	auipc	ra,0x0
    80204644:	b4e080e7          	jalr	-1202(ra) # 8020418e <filealloc>
    80204648:	00aa3023          	sd	a0,0(s4)
    8020464c:	c141                	beqz	a0,802046cc <pipealloc+0xb0>
    8020464e:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80204650:	ffffc097          	auipc	ra,0xffffc
    80204654:	f32080e7          	jalr	-206(ra) # 80200582 <kalloc>
    80204658:	892a                	mv	s2,a0
    8020465a:	c13d                	beqz	a0,802046c0 <pipealloc+0xa4>
    8020465c:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    8020465e:	4985                	li	s3,1
    80204660:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80204664:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204668:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    8020466c:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80204670:	00006597          	auipc	a1,0x6
    80204674:	3c858593          	addi	a1,a1,968 # 8020aa38 <etext+0xa38>
    80204678:	ffffc097          	auipc	ra,0xffffc
    8020467c:	032080e7          	jalr	50(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80204680:	609c                	ld	a5,0(s1)
    80204682:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204686:	609c                	ld	a5,0(s1)
    80204688:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    8020468c:	609c                	ld	a5,0(s1)
    8020468e:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80204692:	609c                	ld	a5,0(s1)
    80204694:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204698:	000a3783          	ld	a5,0(s4)
    8020469c:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    802046a0:	000a3783          	ld	a5,0(s4)
    802046a4:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    802046a8:	000a3783          	ld	a5,0(s4)
    802046ac:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    802046b0:	000a3783          	ld	a5,0(s4)
    802046b4:	0127b823          	sd	s2,16(a5)
  return 0;
    802046b8:	4501                	li	a0,0
    802046ba:	6942                	ld	s2,16(sp)
    802046bc:	69a2                	ld	s3,8(sp)
    802046be:	a03d                	j	802046ec <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    802046c0:	6088                	ld	a0,0(s1)
    802046c2:	c119                	beqz	a0,802046c8 <pipealloc+0xac>
    802046c4:	6942                	ld	s2,16(sp)
    802046c6:	a029                	j	802046d0 <pipealloc+0xb4>
    802046c8:	6942                	ld	s2,16(sp)
    802046ca:	a039                	j	802046d8 <pipealloc+0xbc>
    802046cc:	6088                	ld	a0,0(s1)
    802046ce:	c50d                	beqz	a0,802046f8 <pipealloc+0xdc>
    fileclose(*f0);
    802046d0:	00000097          	auipc	ra,0x0
    802046d4:	b7a080e7          	jalr	-1158(ra) # 8020424a <fileclose>
  if(*f1)
    802046d8:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    802046dc:	557d                	li	a0,-1
  if(*f1)
    802046de:	c799                	beqz	a5,802046ec <pipealloc+0xd0>
    fileclose(*f1);
    802046e0:	853e                	mv	a0,a5
    802046e2:	00000097          	auipc	ra,0x0
    802046e6:	b68080e7          	jalr	-1176(ra) # 8020424a <fileclose>
  return -1;
    802046ea:	557d                	li	a0,-1
}
    802046ec:	70a2                	ld	ra,40(sp)
    802046ee:	7402                	ld	s0,32(sp)
    802046f0:	64e2                	ld	s1,24(sp)
    802046f2:	6a02                	ld	s4,0(sp)
    802046f4:	6145                	addi	sp,sp,48
    802046f6:	8082                	ret
  return -1;
    802046f8:	557d                	li	a0,-1
    802046fa:	bfcd                	j	802046ec <pipealloc+0xd0>

00000000802046fc <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    802046fc:	1101                	addi	sp,sp,-32
    802046fe:	ec06                	sd	ra,24(sp)
    80204700:	e822                	sd	s0,16(sp)
    80204702:	e426                	sd	s1,8(sp)
    80204704:	e04a                	sd	s2,0(sp)
    80204706:	1000                	addi	s0,sp,32
    80204708:	84aa                	mv	s1,a0
    8020470a:	892e                	mv	s2,a1
  acquire(&pi->lock);
    8020470c:	ffffc097          	auipc	ra,0xffffc
    80204710:	fe2080e7          	jalr	-30(ra) # 802006ee <acquire>
  if(writable){
    80204714:	02090d63          	beqz	s2,8020474e <pipeclose+0x52>
    pi->writeopen = 0;
    80204718:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    8020471c:	21848513          	addi	a0,s1,536
    80204720:	ffffe097          	auipc	ra,0xffffe
    80204724:	f72080e7          	jalr	-142(ra) # 80202692 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    80204728:	2204b783          	ld	a5,544(s1)
    8020472c:	eb95                	bnez	a5,80204760 <pipeclose+0x64>
    release(&pi->lock);
    8020472e:	8526                	mv	a0,s1
    80204730:	ffffc097          	auipc	ra,0xffffc
    80204734:	012080e7          	jalr	18(ra) # 80200742 <release>
    kfree((char*)pi);
    80204738:	8526                	mv	a0,s1
    8020473a:	ffffc097          	auipc	ra,0xffffc
    8020473e:	d2e080e7          	jalr	-722(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    80204742:	60e2                	ld	ra,24(sp)
    80204744:	6442                	ld	s0,16(sp)
    80204746:	64a2                	ld	s1,8(sp)
    80204748:	6902                	ld	s2,0(sp)
    8020474a:	6105                	addi	sp,sp,32
    8020474c:	8082                	ret
    pi->readopen = 0;
    8020474e:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80204752:	21c48513          	addi	a0,s1,540
    80204756:	ffffe097          	auipc	ra,0xffffe
    8020475a:	f3c080e7          	jalr	-196(ra) # 80202692 <wakeup>
    8020475e:	b7e9                	j	80204728 <pipeclose+0x2c>
    release(&pi->lock);
    80204760:	8526                	mv	a0,s1
    80204762:	ffffc097          	auipc	ra,0xffffc
    80204766:	fe0080e7          	jalr	-32(ra) # 80200742 <release>
}
    8020476a:	bfe1                	j	80204742 <pipeclose+0x46>

000000008020476c <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    8020476c:	711d                	addi	sp,sp,-96
    8020476e:	ec86                	sd	ra,88(sp)
    80204770:	e8a2                	sd	s0,80(sp)
    80204772:	e4a6                	sd	s1,72(sp)
    80204774:	e0ca                	sd	s2,64(sp)
    80204776:	fc4e                	sd	s3,56(sp)
    80204778:	f852                	sd	s4,48(sp)
    8020477a:	f456                	sd	s5,40(sp)
    8020477c:	f05a                	sd	s6,32(sp)
    8020477e:	ec5e                	sd	s7,24(sp)
    80204780:	1080                	addi	s0,sp,96
    80204782:	84aa                	mv	s1,a0
    80204784:	8b2e                	mv	s6,a1
    80204786:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204788:	ffffd097          	auipc	ra,0xffffd
    8020478c:	480080e7          	jalr	1152(ra) # 80201c08 <myproc>
    80204790:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80204792:	8526                	mv	a0,s1
    80204794:	ffffc097          	auipc	ra,0xffffc
    80204798:	f5a080e7          	jalr	-166(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    8020479c:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    8020479e:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    802047a2:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    802047a6:	09505063          	blez	s5,80204826 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802047aa:	2184a783          	lw	a5,536(s1)
    802047ae:	21c4a703          	lw	a4,540(s1)
    802047b2:	2007879b          	addiw	a5,a5,512
    802047b6:	02f71b63          	bne	a4,a5,802047ec <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    802047ba:	2204a783          	lw	a5,544(s1)
    802047be:	c3c1                	beqz	a5,8020483e <pipewrite+0xd2>
    802047c0:	03092783          	lw	a5,48(s2)
    802047c4:	efad                	bnez	a5,8020483e <pipewrite+0xd2>
      wakeup(&pi->nread);
    802047c6:	8552                	mv	a0,s4
    802047c8:	ffffe097          	auipc	ra,0xffffe
    802047cc:	eca080e7          	jalr	-310(ra) # 80202692 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    802047d0:	85a6                	mv	a1,s1
    802047d2:	854e                	mv	a0,s3
    802047d4:	ffffe097          	auipc	ra,0xffffe
    802047d8:	d42080e7          	jalr	-702(ra) # 80202516 <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    802047dc:	2184a783          	lw	a5,536(s1)
    802047e0:	21c4a703          	lw	a4,540(s1)
    802047e4:	2007879b          	addiw	a5,a5,512
    802047e8:	fcf709e3          	beq	a4,a5,802047ba <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    802047ec:	4605                	li	a2,1
    802047ee:	85da                	mv	a1,s6
    802047f0:	faf40513          	addi	a0,s0,-81
    802047f4:	ffffd097          	auipc	ra,0xffffd
    802047f8:	ca6080e7          	jalr	-858(ra) # 8020149a <copyin2>
    802047fc:	57fd                	li	a5,-1
    802047fe:	02f50463          	beq	a0,a5,80204826 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80204802:	21c4a783          	lw	a5,540(s1)
    80204806:	0017871b          	addiw	a4,a5,1
    8020480a:	20e4ae23          	sw	a4,540(s1)
    8020480e:	1ff7f793          	andi	a5,a5,511
    80204812:	97a6                	add	a5,a5,s1
    80204814:	faf44703          	lbu	a4,-81(s0)
    80204818:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    8020481c:	2b85                	addiw	s7,s7,1
    8020481e:	0b05                	addi	s6,s6,1
    80204820:	f97a95e3          	bne	s5,s7,802047aa <pipewrite+0x3e>
    80204824:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80204826:	21848513          	addi	a0,s1,536
    8020482a:	ffffe097          	auipc	ra,0xffffe
    8020482e:	e68080e7          	jalr	-408(ra) # 80202692 <wakeup>
  release(&pi->lock);
    80204832:	8526                	mv	a0,s1
    80204834:	ffffc097          	auipc	ra,0xffffc
    80204838:	f0e080e7          	jalr	-242(ra) # 80200742 <release>
  return i;
    8020483c:	a039                	j	8020484a <pipewrite+0xde>
        release(&pi->lock);
    8020483e:	8526                	mv	a0,s1
    80204840:	ffffc097          	auipc	ra,0xffffc
    80204844:	f02080e7          	jalr	-254(ra) # 80200742 <release>
        return -1;
    80204848:	5bfd                	li	s7,-1
}
    8020484a:	855e                	mv	a0,s7
    8020484c:	60e6                	ld	ra,88(sp)
    8020484e:	6446                	ld	s0,80(sp)
    80204850:	64a6                	ld	s1,72(sp)
    80204852:	6906                	ld	s2,64(sp)
    80204854:	79e2                	ld	s3,56(sp)
    80204856:	7a42                	ld	s4,48(sp)
    80204858:	7aa2                	ld	s5,40(sp)
    8020485a:	7b02                	ld	s6,32(sp)
    8020485c:	6be2                	ld	s7,24(sp)
    8020485e:	6125                	addi	sp,sp,96
    80204860:	8082                	ret

0000000080204862 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204862:	715d                	addi	sp,sp,-80
    80204864:	e486                	sd	ra,72(sp)
    80204866:	e0a2                	sd	s0,64(sp)
    80204868:	fc26                	sd	s1,56(sp)
    8020486a:	f84a                	sd	s2,48(sp)
    8020486c:	f44e                	sd	s3,40(sp)
    8020486e:	f052                	sd	s4,32(sp)
    80204870:	ec56                	sd	s5,24(sp)
    80204872:	0880                	addi	s0,sp,80
    80204874:	84aa                	mv	s1,a0
    80204876:	892e                	mv	s2,a1
    80204878:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    8020487a:	ffffd097          	auipc	ra,0xffffd
    8020487e:	38e080e7          	jalr	910(ra) # 80201c08 <myproc>
    80204882:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204884:	8526                	mv	a0,s1
    80204886:	ffffc097          	auipc	ra,0xffffc
    8020488a:	e68080e7          	jalr	-408(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020488e:	2184a703          	lw	a4,536(s1)
    80204892:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204896:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8020489a:	02f71663          	bne	a4,a5,802048c6 <piperead+0x64>
    8020489e:	2244a783          	lw	a5,548(s1)
    802048a2:	cb9d                	beqz	a5,802048d8 <piperead+0x76>
    if(pr->killed){
    802048a4:	0309a783          	lw	a5,48(s3)
    802048a8:	e38d                	bnez	a5,802048ca <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    802048aa:	85a6                	mv	a1,s1
    802048ac:	8556                	mv	a0,s5
    802048ae:	ffffe097          	auipc	ra,0xffffe
    802048b2:	c68080e7          	jalr	-920(ra) # 80202516 <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    802048b6:	2184a703          	lw	a4,536(s1)
    802048ba:	21c4a783          	lw	a5,540(s1)
    802048be:	fef700e3          	beq	a4,a5,8020489e <piperead+0x3c>
    802048c2:	e85a                	sd	s6,16(sp)
    802048c4:	a819                	j	802048da <piperead+0x78>
    802048c6:	e85a                	sd	s6,16(sp)
    802048c8:	a809                	j	802048da <piperead+0x78>
      release(&pi->lock);
    802048ca:	8526                	mv	a0,s1
    802048cc:	ffffc097          	auipc	ra,0xffffc
    802048d0:	e76080e7          	jalr	-394(ra) # 80200742 <release>
      return -1;
    802048d4:	59fd                	li	s3,-1
    802048d6:	a09d                	j	8020493c <piperead+0xda>
    802048d8:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802048da:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    802048dc:	fbf40b13          	addi	s6,s0,-65
    802048e0:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    802048e2:	05405163          	blez	s4,80204924 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    802048e6:	2184a783          	lw	a5,536(s1)
    802048ea:	21c4a703          	lw	a4,540(s1)
    802048ee:	02f70b63          	beq	a4,a5,80204924 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    802048f2:	0017871b          	addiw	a4,a5,1
    802048f6:	20e4ac23          	sw	a4,536(s1)
    802048fa:	1ff7f793          	andi	a5,a5,511
    802048fe:	97a6                	add	a5,a5,s1
    80204900:	0187c783          	lbu	a5,24(a5)
    80204904:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204908:	4605                	li	a2,1
    8020490a:	85da                	mv	a1,s6
    8020490c:	854a                	mv	a0,s2
    8020490e:	ffffd097          	auipc	ra,0xffffd
    80204912:	ac0080e7          	jalr	-1344(ra) # 802013ce <copyout2>
    80204916:	01550763          	beq	a0,s5,80204924 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8020491a:	2985                	addiw	s3,s3,1
    8020491c:	0905                	addi	s2,s2,1
    8020491e:	fd3a14e3          	bne	s4,s3,802048e6 <piperead+0x84>
    80204922:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204924:	21c48513          	addi	a0,s1,540
    80204928:	ffffe097          	auipc	ra,0xffffe
    8020492c:	d6a080e7          	jalr	-662(ra) # 80202692 <wakeup>
  release(&pi->lock);
    80204930:	8526                	mv	a0,s1
    80204932:	ffffc097          	auipc	ra,0xffffc
    80204936:	e10080e7          	jalr	-496(ra) # 80200742 <release>
    8020493a:	6b42                	ld	s6,16(sp)
  return i;
}
    8020493c:	854e                	mv	a0,s3
    8020493e:	60a6                	ld	ra,72(sp)
    80204940:	6406                	ld	s0,64(sp)
    80204942:	74e2                	ld	s1,56(sp)
    80204944:	7942                	ld	s2,48(sp)
    80204946:	79a2                	ld	s3,40(sp)
    80204948:	7a02                	ld	s4,32(sp)
    8020494a:	6ae2                	ld	s5,24(sp)
    8020494c:	6161                	addi	sp,sp,80
    8020494e:	8082                	ret

0000000080204950 <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204950:	de010113          	addi	sp,sp,-544
    80204954:	20113c23          	sd	ra,536(sp)
    80204958:	20813823          	sd	s0,528(sp)
    8020495c:	20913423          	sd	s1,520(sp)
    80204960:	21213023          	sd	s2,512(sp)
    80204964:	1400                	addi	s0,sp,544
    80204966:	892a                	mv	s2,a0
    80204968:	dea43423          	sd	a0,-536(s0)
    8020496c:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204970:	ffffd097          	auipc	ra,0xffffd
    80204974:	298080e7          	jalr	664(ra) # 80201c08 <myproc>
    80204978:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    8020497a:	ffffc097          	auipc	ra,0xffffc
    8020497e:	c08080e7          	jalr	-1016(ra) # 80200582 <kalloc>
    80204982:	3c050e63          	beqz	a0,80204d5e <exec+0x40e>
    80204986:	ffce                	sd	s3,504(sp)
    80204988:	f3da                	sd	s6,480(sp)
    8020498a:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    8020498c:	6605                	lui	a2,0x1
    8020498e:	6cac                	ld	a1,88(s1)
    80204990:	ffffc097          	auipc	ra,0xffffc
    80204994:	e56080e7          	jalr	-426(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204998:	000b3023          	sd	zero,0(s6)
    8020499c:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    802049a0:	854a                	mv	a0,s2
    802049a2:	00003097          	auipc	ra,0x3
    802049a6:	f94080e7          	jalr	-108(ra) # 80207936 <ename>
    802049aa:	89aa                	mv	s3,a0
    802049ac:	3c050063          	beqz	a0,80204d6c <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    802049b0:	00002097          	auipc	ra,0x2
    802049b4:	760080e7          	jalr	1888(ra) # 80207110 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    802049b8:	04000713          	li	a4,64
    802049bc:	4681                	li	a3,0
    802049be:	e4840613          	addi	a2,s0,-440
    802049c2:	4581                	li	a1,0
    802049c4:	854e                	mv	a0,s3
    802049c6:	00002097          	auipc	ra,0x2
    802049ca:	e10080e7          	jalr	-496(ra) # 802067d6 <eread>
    802049ce:	04000793          	li	a5,64
    802049d2:	00f51a63          	bne	a0,a5,802049e6 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    802049d6:	e4842703          	lw	a4,-440(s0)
    802049da:	464c47b7          	lui	a5,0x464c4
    802049de:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    802049e2:	00f70963          	beq	a4,a5,802049f4 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    802049e6:	4581                	li	a1,0
    802049e8:	855a                	mv	a0,s6
    802049ea:	ffffd097          	auipc	ra,0xffffd
    802049ee:	cdc080e7          	jalr	-804(ra) # 802016c6 <kvmfree>
  if(ep){
    802049f2:	a60d                	j	80204d14 <exec+0x3c4>
    802049f4:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    802049f6:	8526                	mv	a0,s1
    802049f8:	ffffd097          	auipc	ra,0xffffd
    802049fc:	2f4080e7          	jalr	756(ra) # 80201cec <proc_pagetable>
    80204a00:	8baa                	mv	s7,a0
    80204a02:	36050363          	beqz	a0,80204d68 <exec+0x418>
    80204a06:	fbd2                	sd	s4,496(sp)
    80204a08:	f7d6                	sd	s5,488(sp)
    80204a0a:	ebe2                	sd	s8,464(sp)
    80204a0c:	e7e6                	sd	s9,456(sp)
    80204a0e:	e3ea                	sd	s10,448(sp)
    80204a10:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204a12:	e6842783          	lw	a5,-408(s0)
    80204a16:	e8045703          	lhu	a4,-384(s0)
    80204a1a:	10070663          	beqz	a4,80204b26 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204a1e:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204a20:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204a22:	e1040713          	addi	a4,s0,-496
    80204a26:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204a2a:	6d05                	lui	s10,0x1
    80204a2c:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    80204a30:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    80204a34:	6a85                	lui	s5,0x1
    80204a36:	a885                	j	80204aa6 <exec+0x156>
      panic("loadseg: address should exist");
    80204a38:	00006517          	auipc	a0,0x6
    80204a3c:	1c050513          	addi	a0,a0,448 # 8020abf8 <etext+0xbf8>
    80204a40:	ffffb097          	auipc	ra,0xffffb
    80204a44:	704080e7          	jalr	1796(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204a48:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204a4a:	8726                	mv	a4,s1
    80204a4c:	012c86bb          	addw	a3,s9,s2
    80204a50:	4581                	li	a1,0
    80204a52:	854e                	mv	a0,s3
    80204a54:	00002097          	auipc	ra,0x2
    80204a58:	d82080e7          	jalr	-638(ra) # 802067d6 <eread>
    80204a5c:	2501                	sext.w	a0,a0
    80204a5e:	28a49463          	bne	s1,a0,80204ce6 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    80204a62:	012a893b          	addw	s2,s5,s2
    80204a66:	03497563          	bgeu	s2,s4,80204a90 <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204a6a:	02091593          	slli	a1,s2,0x20
    80204a6e:	9181                	srli	a1,a1,0x20
    80204a70:	95e2                	add	a1,a1,s8
    80204a72:	855e                	mv	a0,s7
    80204a74:	ffffc097          	auipc	ra,0xffffc
    80204a78:	15a080e7          	jalr	346(ra) # 80200bce <walkaddr>
    80204a7c:	862a                	mv	a2,a0
    if(pa == NULL)
    80204a7e:	dd4d                	beqz	a0,80204a38 <exec+0xe8>
    if(sz - i < PGSIZE)
    80204a80:	412a04bb          	subw	s1,s4,s2
    80204a84:	0004879b          	sext.w	a5,s1
    80204a88:	fcfd70e3          	bgeu	s10,a5,80204a48 <exec+0xf8>
    80204a8c:	84d6                	mv	s1,s5
    80204a8e:	bf6d                	j	80204a48 <exec+0xf8>
    sz = sz1;
    80204a90:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204a94:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204a96:	e0843783          	ld	a5,-504(s0)
    80204a9a:	0387879b          	addiw	a5,a5,56
    80204a9e:	e8045703          	lhu	a4,-384(s0)
    80204aa2:	08edd363          	bge	s11,a4,80204b28 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204aa6:	2781                	sext.w	a5,a5
    80204aa8:	e0f43423          	sd	a5,-504(s0)
    80204aac:	03800713          	li	a4,56
    80204ab0:	86be                	mv	a3,a5
    80204ab2:	df043603          	ld	a2,-528(s0)
    80204ab6:	4581                	li	a1,0
    80204ab8:	854e                	mv	a0,s3
    80204aba:	00002097          	auipc	ra,0x2
    80204abe:	d1c080e7          	jalr	-740(ra) # 802067d6 <eread>
    80204ac2:	03800793          	li	a5,56
    80204ac6:	20f51e63          	bne	a0,a5,80204ce2 <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204aca:	e1042783          	lw	a5,-496(s0)
    80204ace:	4705                	li	a4,1
    80204ad0:	fce792e3          	bne	a5,a4,80204a94 <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204ad4:	e3843683          	ld	a3,-456(s0)
    80204ad8:	e3043783          	ld	a5,-464(s0)
    80204adc:	26f6e463          	bltu	a3,a5,80204d44 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204ae0:	e2043783          	ld	a5,-480(s0)
    80204ae4:	96be                	add	a3,a3,a5
    80204ae6:	26f6e263          	bltu	a3,a5,80204d4a <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204aea:	8626                	mv	a2,s1
    80204aec:	85da                	mv	a1,s6
    80204aee:	855e                	mv	a0,s7
    80204af0:	ffffc097          	auipc	ra,0xffffc
    80204af4:	564080e7          	jalr	1380(ra) # 80201054 <uvmalloc>
    80204af8:	e0a43023          	sd	a0,-512(s0)
    80204afc:	24050a63          	beqz	a0,80204d50 <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    80204b00:	e2043c03          	ld	s8,-480(s0)
    80204b04:	de043783          	ld	a5,-544(s0)
    80204b08:	00fc77b3          	and	a5,s8,a5
    80204b0c:	1c079d63          	bnez	a5,80204ce6 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204b10:	e1842c83          	lw	s9,-488(s0)
    80204b14:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204b18:	000a0463          	beqz	s4,80204b20 <exec+0x1d0>
    80204b1c:	4901                	li	s2,0
    80204b1e:	b7b1                	j	80204a6a <exec+0x11a>
    sz = sz1;
    80204b20:	e0043483          	ld	s1,-512(s0)
    80204b24:	bf85                	j	80204a94 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204b26:	4481                	li	s1,0
  eunlock(ep);
    80204b28:	854e                	mv	a0,s3
    80204b2a:	00002097          	auipc	ra,0x2
    80204b2e:	61c080e7          	jalr	1564(ra) # 80207146 <eunlock>
  eput(ep);
    80204b32:	854e                	mv	a0,s3
    80204b34:	00002097          	auipc	ra,0x2
    80204b38:	660080e7          	jalr	1632(ra) # 80207194 <eput>
  p = myproc();
    80204b3c:	ffffd097          	auipc	ra,0xffffd
    80204b40:	0cc080e7          	jalr	204(ra) # 80201c08 <myproc>
    80204b44:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204b46:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204b4a:	6985                	lui	s3,0x1
    80204b4c:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    80204b4e:	99a6                	add	s3,s3,s1
    80204b50:	77fd                	lui	a5,0xfffff
    80204b52:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204b56:	6689                	lui	a3,0x2
    80204b58:	96ce                	add	a3,a3,s3
    80204b5a:	864e                	mv	a2,s3
    80204b5c:	85da                	mv	a1,s6
    80204b5e:	855e                	mv	a0,s7
    80204b60:	ffffc097          	auipc	ra,0xffffc
    80204b64:	4f4080e7          	jalr	1268(ra) # 80201054 <uvmalloc>
    80204b68:	892a                	mv	s2,a0
    80204b6a:	e0a43023          	sd	a0,-512(s0)
    80204b6e:	e509                	bnez	a0,80204b78 <exec+0x228>
  if(pagetable)
    80204b70:	e1343023          	sd	s3,-512(s0)
    80204b74:	4981                	li	s3,0
    80204b76:	aa85                	j	80204ce6 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204b78:	75f9                	lui	a1,0xffffe
    80204b7a:	95aa                	add	a1,a1,a0
    80204b7c:	855e                	mv	a0,s7
    80204b7e:	ffffc097          	auipc	ra,0xffffc
    80204b82:	792080e7          	jalr	1938(ra) # 80201310 <uvmclear>
  stackbase = sp - PGSIZE;
    80204b86:	7c7d                	lui	s8,0xfffff
    80204b88:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204b8a:	df843783          	ld	a5,-520(s0)
    80204b8e:	6388                	ld	a0,0(a5)
    80204b90:	c52d                	beqz	a0,80204bfa <exec+0x2aa>
    80204b92:	e8840993          	addi	s3,s0,-376
    80204b96:	f8840c93          	addi	s9,s0,-120
    80204b9a:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204b9c:	ffffc097          	auipc	ra,0xffffc
    80204ba0:	d6a080e7          	jalr	-662(ra) # 80200906 <strlen>
    80204ba4:	0015079b          	addiw	a5,a0,1
    80204ba8:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204bac:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204bb0:	1b896363          	bltu	s2,s8,80204d56 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204bb4:	df843d83          	ld	s11,-520(s0)
    80204bb8:	000dba03          	ld	s4,0(s11)
    80204bbc:	8552                	mv	a0,s4
    80204bbe:	ffffc097          	auipc	ra,0xffffc
    80204bc2:	d48080e7          	jalr	-696(ra) # 80200906 <strlen>
    80204bc6:	0015069b          	addiw	a3,a0,1
    80204bca:	8652                	mv	a2,s4
    80204bcc:	85ca                	mv	a1,s2
    80204bce:	855e                	mv	a0,s7
    80204bd0:	ffffc097          	auipc	ra,0xffffc
    80204bd4:	772080e7          	jalr	1906(ra) # 80201342 <copyout>
    80204bd8:	18054163          	bltz	a0,80204d5a <exec+0x40a>
    ustack[argc] = sp;
    80204bdc:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204be0:	0485                	addi	s1,s1,1
    80204be2:	008d8793          	addi	a5,s11,8
    80204be6:	def43c23          	sd	a5,-520(s0)
    80204bea:	008db503          	ld	a0,8(s11)
    80204bee:	c909                	beqz	a0,80204c00 <exec+0x2b0>
    if(argc >= MAXARG)
    80204bf0:	09a1                	addi	s3,s3,8
    80204bf2:	fb9995e3          	bne	s3,s9,80204b9c <exec+0x24c>
  ep = 0;
    80204bf6:	4981                	li	s3,0
    80204bf8:	a0fd                	j	80204ce6 <exec+0x396>
  sp = sz;
    80204bfa:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    80204bfe:	4481                	li	s1,0
  ustack[argc] = 0;
    80204c00:	00349793          	slli	a5,s1,0x3
    80204c04:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdc9f90>
    80204c08:	97a2                	add	a5,a5,s0
    80204c0a:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80204c0e:	00148693          	addi	a3,s1,1
    80204c12:	068e                	slli	a3,a3,0x3
    80204c14:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204c18:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80204c1c:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    80204c20:	f58968e3          	bltu	s2,s8,80204b70 <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204c24:	e8840613          	addi	a2,s0,-376
    80204c28:	85ca                	mv	a1,s2
    80204c2a:	855e                	mv	a0,s7
    80204c2c:	ffffc097          	auipc	ra,0xffffc
    80204c30:	716080e7          	jalr	1814(ra) # 80201342 <copyout>
    80204c34:	12054763          	bltz	a0,80204d62 <exec+0x412>
  p->trapframe->a1 = sp;
    80204c38:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80204c3c:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204c40:	de843783          	ld	a5,-536(s0)
    80204c44:	0007c703          	lbu	a4,0(a5)
    80204c48:	cf11                	beqz	a4,80204c64 <exec+0x314>
    80204c4a:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204c4c:	02f00693          	li	a3,47
    80204c50:	a039                	j	80204c5e <exec+0x30e>
      last = s+1;
    80204c52:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    80204c56:	0785                	addi	a5,a5,1
    80204c58:	fff7c703          	lbu	a4,-1(a5)
    80204c5c:	c701                	beqz	a4,80204c64 <exec+0x314>
    if(*s == '/')
    80204c5e:	fed71ce3          	bne	a4,a3,80204c56 <exec+0x306>
    80204c62:	bfc5                	j	80204c52 <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80204c64:	4641                	li	a2,16
    80204c66:	de843583          	ld	a1,-536(s0)
    80204c6a:	160a8513          	addi	a0,s5,352
    80204c6e:	ffffc097          	auipc	ra,0xffffc
    80204c72:	c66080e7          	jalr	-922(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204c76:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204c7a:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204c7e:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80204c82:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204c86:	e0043783          	ld	a5,-512(s0)
    80204c8a:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204c8e:	060ab783          	ld	a5,96(s5)
    80204c92:	e6043703          	ld	a4,-416(s0)
    80204c96:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204c98:	060ab783          	ld	a5,96(s5)
    80204c9c:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204ca0:	85ea                	mv	a1,s10
    80204ca2:	ffffd097          	auipc	ra,0xffffd
    80204ca6:	0e6080e7          	jalr	230(ra) # 80201d88 <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204caa:	058ab783          	ld	a5,88(s5)
    80204cae:	83b1                	srli	a5,a5,0xc
    80204cb0:	577d                	li	a4,-1
    80204cb2:	177e                	slli	a4,a4,0x3f
    80204cb4:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204cb6:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204cba:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204cbe:	4581                	li	a1,0
    80204cc0:	854e                	mv	a0,s3
    80204cc2:	ffffd097          	auipc	ra,0xffffd
    80204cc6:	a04080e7          	jalr	-1532(ra) # 802016c6 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204cca:	0004851b          	sext.w	a0,s1
    80204cce:	79fe                	ld	s3,504(sp)
    80204cd0:	7a5e                	ld	s4,496(sp)
    80204cd2:	7abe                	ld	s5,488(sp)
    80204cd4:	7b1e                	ld	s6,480(sp)
    80204cd6:	6bfe                	ld	s7,472(sp)
    80204cd8:	6c5e                	ld	s8,464(sp)
    80204cda:	6cbe                	ld	s9,456(sp)
    80204cdc:	6d1e                	ld	s10,448(sp)
    80204cde:	7dfa                	ld	s11,440(sp)
    80204ce0:	a0b9                	j	80204d2e <exec+0x3de>
    80204ce2:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    80204ce6:	e0043583          	ld	a1,-512(s0)
    80204cea:	855e                	mv	a0,s7
    80204cec:	ffffd097          	auipc	ra,0xffffd
    80204cf0:	09c080e7          	jalr	156(ra) # 80201d88 <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204cf4:	4581                	li	a1,0
    80204cf6:	855a                	mv	a0,s6
    80204cf8:	ffffd097          	auipc	ra,0xffffd
    80204cfc:	9ce080e7          	jalr	-1586(ra) # 802016c6 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204d00:	557d                	li	a0,-1
  if(ep){
    80204d02:	06098f63          	beqz	s3,80204d80 <exec+0x430>
    80204d06:	7a5e                	ld	s4,496(sp)
    80204d08:	7abe                	ld	s5,488(sp)
    80204d0a:	6bfe                	ld	s7,472(sp)
    80204d0c:	6c5e                	ld	s8,464(sp)
    80204d0e:	6cbe                	ld	s9,456(sp)
    80204d10:	6d1e                	ld	s10,448(sp)
    80204d12:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80204d14:	854e                	mv	a0,s3
    80204d16:	00002097          	auipc	ra,0x2
    80204d1a:	430080e7          	jalr	1072(ra) # 80207146 <eunlock>
    eput(ep);
    80204d1e:	854e                	mv	a0,s3
    80204d20:	00002097          	auipc	ra,0x2
    80204d24:	474080e7          	jalr	1140(ra) # 80207194 <eput>
  return -1;
    80204d28:	557d                	li	a0,-1
    80204d2a:	79fe                	ld	s3,504(sp)
    80204d2c:	7b1e                	ld	s6,480(sp)
}
    80204d2e:	21813083          	ld	ra,536(sp)
    80204d32:	21013403          	ld	s0,528(sp)
    80204d36:	20813483          	ld	s1,520(sp)
    80204d3a:	20013903          	ld	s2,512(sp)
    80204d3e:	22010113          	addi	sp,sp,544
    80204d42:	8082                	ret
    80204d44:	e0943023          	sd	s1,-512(s0)
    80204d48:	bf79                	j	80204ce6 <exec+0x396>
    80204d4a:	e0943023          	sd	s1,-512(s0)
    80204d4e:	bf61                	j	80204ce6 <exec+0x396>
    80204d50:	e0943023          	sd	s1,-512(s0)
    80204d54:	bf49                	j	80204ce6 <exec+0x396>
  ep = 0;
    80204d56:	4981                	li	s3,0
    80204d58:	b779                	j	80204ce6 <exec+0x396>
    80204d5a:	4981                	li	s3,0
  if(pagetable)
    80204d5c:	b769                	j	80204ce6 <exec+0x396>
    return -1;
    80204d5e:	557d                	li	a0,-1
    80204d60:	b7f9                	j	80204d2e <exec+0x3de>
  sz = sz1;
    80204d62:	e0043983          	ld	s3,-512(s0)
    80204d66:	b529                	j	80204b70 <exec+0x220>
    80204d68:	6bfe                	ld	s7,472(sp)
    80204d6a:	b9b5                	j	802049e6 <exec+0x96>
    kvmfree(kpagetable, 0);
    80204d6c:	4581                	li	a1,0
    80204d6e:	855a                	mv	a0,s6
    80204d70:	ffffd097          	auipc	ra,0xffffd
    80204d74:	956080e7          	jalr	-1706(ra) # 802016c6 <kvmfree>
  return -1;
    80204d78:	557d                	li	a0,-1
    80204d7a:	79fe                	ld	s3,504(sp)
    80204d7c:	7b1e                	ld	s6,480(sp)
    80204d7e:	bf45                	j	80204d2e <exec+0x3de>
    80204d80:	79fe                	ld	s3,504(sp)
    80204d82:	7a5e                	ld	s4,496(sp)
    80204d84:	7abe                	ld	s5,488(sp)
    80204d86:	7b1e                	ld	s6,480(sp)
    80204d88:	6bfe                	ld	s7,472(sp)
    80204d8a:	6c5e                	ld	s8,464(sp)
    80204d8c:	6cbe                	ld	s9,456(sp)
    80204d8e:	6d1e                	ld	s10,448(sp)
    80204d90:	7dfa                	ld	s11,440(sp)
    80204d92:	bf71                	j	80204d2e <exec+0x3de>

0000000080204d94 <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204d94:	7179                	addi	sp,sp,-48
    80204d96:	f406                	sd	ra,40(sp)
    80204d98:	f022                	sd	s0,32(sp)
    80204d9a:	ec26                	sd	s1,24(sp)
    80204d9c:	e84a                	sd	s2,16(sp)
    80204d9e:	1800                	addi	s0,sp,48
    80204da0:	892e                	mv	s2,a1
    80204da2:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204da4:	fdc40593          	addi	a1,s0,-36
    80204da8:	ffffe097          	auipc	ra,0xffffe
    80204dac:	564080e7          	jalr	1380(ra) # 8020330c <argint>
    80204db0:	04054063          	bltz	a0,80204df0 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204db4:	fdc42703          	lw	a4,-36(s0)
    80204db8:	47bd                	li	a5,15
    80204dba:	02e7ed63          	bltu	a5,a4,80204df4 <argfd+0x60>
    80204dbe:	ffffd097          	auipc	ra,0xffffd
    80204dc2:	e4a080e7          	jalr	-438(ra) # 80201c08 <myproc>
    80204dc6:	fdc42703          	lw	a4,-36(s0)
    80204dca:	01a70793          	addi	a5,a4,26
    80204dce:	078e                	slli	a5,a5,0x3
    80204dd0:	953e                	add	a0,a0,a5
    80204dd2:	651c                	ld	a5,8(a0)
    80204dd4:	c395                	beqz	a5,80204df8 <argfd+0x64>
    return -1;
  if(pfd)
    80204dd6:	00090463          	beqz	s2,80204dde <argfd+0x4a>
    *pfd = fd;
    80204dda:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204dde:	4501                	li	a0,0
  if(pf)
    80204de0:	c091                	beqz	s1,80204de4 <argfd+0x50>
    *pf = f;
    80204de2:	e09c                	sd	a5,0(s1)
}
    80204de4:	70a2                	ld	ra,40(sp)
    80204de6:	7402                	ld	s0,32(sp)
    80204de8:	64e2                	ld	s1,24(sp)
    80204dea:	6942                	ld	s2,16(sp)
    80204dec:	6145                	addi	sp,sp,48
    80204dee:	8082                	ret
    return -1;
    80204df0:	557d                	li	a0,-1
    80204df2:	bfcd                	j	80204de4 <argfd+0x50>
    return -1;
    80204df4:	557d                	li	a0,-1
    80204df6:	b7fd                	j	80204de4 <argfd+0x50>
    80204df8:	557d                	li	a0,-1
    80204dfa:	b7ed                	j	80204de4 <argfd+0x50>

0000000080204dfc <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204dfc:	1101                	addi	sp,sp,-32
    80204dfe:	ec06                	sd	ra,24(sp)
    80204e00:	e822                	sd	s0,16(sp)
    80204e02:	e426                	sd	s1,8(sp)
    80204e04:	1000                	addi	s0,sp,32
    80204e06:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204e08:	ffffd097          	auipc	ra,0xffffd
    80204e0c:	e00080e7          	jalr	-512(ra) # 80201c08 <myproc>
    80204e10:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204e12:	0d850793          	addi	a5,a0,216
    80204e16:	4501                	li	a0,0
    80204e18:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    80204e1a:	6398                	ld	a4,0(a5)
    80204e1c:	cb19                	beqz	a4,80204e32 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    80204e1e:	2505                	addiw	a0,a0,1
    80204e20:	07a1                	addi	a5,a5,8
    80204e22:	fed51ce3          	bne	a0,a3,80204e1a <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204e26:	557d                	li	a0,-1
}
    80204e28:	60e2                	ld	ra,24(sp)
    80204e2a:	6442                	ld	s0,16(sp)
    80204e2c:	64a2                	ld	s1,8(sp)
    80204e2e:	6105                	addi	sp,sp,32
    80204e30:	8082                	ret
      p->ofile[fd] = f;
    80204e32:	01a50793          	addi	a5,a0,26
    80204e36:	078e                	slli	a5,a5,0x3
    80204e38:	963e                	add	a2,a2,a5
    80204e3a:	e604                	sd	s1,8(a2)
      return fd;
    80204e3c:	b7f5                	j	80204e28 <fdalloc+0x2c>

0000000080204e3e <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80204e3e:	7179                	addi	sp,sp,-48
    80204e40:	f406                	sd	ra,40(sp)
    80204e42:	f022                	sd	s0,32(sp)
    80204e44:	ec26                	sd	s1,24(sp)
    80204e46:	e84a                	sd	s2,16(sp)
    80204e48:	1800                	addi	s0,sp,48
    80204e4a:	84ae                	mv	s1,a1
    80204e4c:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80204e4e:	cd29                	beqz	a0,80204ea8 <get_abspath+0x6a>
    80204e50:	e44e                	sd	s3,8(sp)
    80204e52:	89aa                	mv	s3,a0
    80204e54:	12053503          	ld	a0,288(a0)
    80204e58:	c539                	beqz	a0,80204ea6 <get_abspath+0x68>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204e5a:	00000097          	auipc	ra,0x0
    80204e5e:	fe4080e7          	jalr	-28(ra) # 80204e3e <get_abspath>
    80204e62:	06054963          	bltz	a0,80204ed4 <get_abspath+0x96>
    int len = strlen(buf);
    80204e66:	8526                	mv	a0,s1
    80204e68:	ffffc097          	auipc	ra,0xffffc
    80204e6c:	a9e080e7          	jalr	-1378(ra) # 80200906 <strlen>
    80204e70:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    80204e72:	4705                	li	a4,1
    80204e74:	00a75e63          	bge	a4,a0,80204e90 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    80204e78:	2505                	addiw	a0,a0,1
    80204e7a:	07255063          	bge	a0,s2,80204eda <get_abspath+0x9c>
        buf[len++] = '/';
    80204e7e:	97a6                	add	a5,a5,s1
    80204e80:	02f00713          	li	a4,47
    80204e84:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    80204e88:	00a487b3          	add	a5,s1,a0
    80204e8c:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80204e90:	40a9063b          	subw	a2,s2,a0
    80204e94:	85ce                	mv	a1,s3
    80204e96:	9526                	add	a0,a0,s1
    80204e98:	ffffc097          	auipc	ra,0xffffc
    80204e9c:	a3c080e7          	jalr	-1476(ra) # 802008d4 <safestrcpy>
    return 0;
    80204ea0:	4501                	li	a0,0
    80204ea2:	69a2                	ld	s3,8(sp)
    80204ea4:	a005                	j	80204ec4 <get_abspath+0x86>
    80204ea6:	69a2                	ld	s3,8(sp)
        if (size < 2) return -1;
    80204ea8:	4785                	li	a5,1
    80204eaa:	0327d363          	bge	a5,s2,80204ed0 <get_abspath+0x92>
        strncpy(buf, "/", size);
    80204eae:	864a                	mv	a2,s2
    80204eb0:	00005597          	auipc	a1,0x5
    80204eb4:	77858593          	addi	a1,a1,1912 # 8020a628 <etext+0x628>
    80204eb8:	8526                	mv	a0,s1
    80204eba:	ffffc097          	auipc	ra,0xffffc
    80204ebe:	9de080e7          	jalr	-1570(ra) # 80200898 <strncpy>
        return 0;
    80204ec2:	4501                	li	a0,0
}
    80204ec4:	70a2                	ld	ra,40(sp)
    80204ec6:	7402                	ld	s0,32(sp)
    80204ec8:	64e2                	ld	s1,24(sp)
    80204eca:	6942                	ld	s2,16(sp)
    80204ecc:	6145                	addi	sp,sp,48
    80204ece:	8082                	ret
        if (size < 2) return -1;
    80204ed0:	557d                	li	a0,-1
    80204ed2:	bfcd                	j	80204ec4 <get_abspath+0x86>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80204ed4:	557d                	li	a0,-1
    80204ed6:	69a2                	ld	s3,8(sp)
    80204ed8:	b7f5                	j	80204ec4 <get_abspath+0x86>
        if (len + 1 >= size) return -1;
    80204eda:	557d                	li	a0,-1
    80204edc:	69a2                	ld	s3,8(sp)
    80204ede:	b7dd                	j	80204ec4 <get_abspath+0x86>

0000000080204ee0 <sys_dup>:
{
    80204ee0:	7179                	addi	sp,sp,-48
    80204ee2:	f406                	sd	ra,40(sp)
    80204ee4:	f022                	sd	s0,32(sp)
    80204ee6:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80204ee8:	fd840613          	addi	a2,s0,-40
    80204eec:	4581                	li	a1,0
    80204eee:	4501                	li	a0,0
    80204ef0:	00000097          	auipc	ra,0x0
    80204ef4:	ea4080e7          	jalr	-348(ra) # 80204d94 <argfd>
    return -1;
    80204ef8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    80204efa:	02054763          	bltz	a0,80204f28 <sys_dup+0x48>
    80204efe:	ec26                	sd	s1,24(sp)
    80204f00:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    80204f02:	fd843903          	ld	s2,-40(s0)
    80204f06:	854a                	mv	a0,s2
    80204f08:	00000097          	auipc	ra,0x0
    80204f0c:	ef4080e7          	jalr	-268(ra) # 80204dfc <fdalloc>
    80204f10:	84aa                	mv	s1,a0
    return -1;
    80204f12:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80204f14:	00054f63          	bltz	a0,80204f32 <sys_dup+0x52>
  filedup(f);
    80204f18:	854a                	mv	a0,s2
    80204f1a:	fffff097          	auipc	ra,0xfffff
    80204f1e:	2de080e7          	jalr	734(ra) # 802041f8 <filedup>
  return fd;
    80204f22:	87a6                	mv	a5,s1
    80204f24:	64e2                	ld	s1,24(sp)
    80204f26:	6942                	ld	s2,16(sp)
}
    80204f28:	853e                	mv	a0,a5
    80204f2a:	70a2                	ld	ra,40(sp)
    80204f2c:	7402                	ld	s0,32(sp)
    80204f2e:	6145                	addi	sp,sp,48
    80204f30:	8082                	ret
    80204f32:	64e2                	ld	s1,24(sp)
    80204f34:	6942                	ld	s2,16(sp)
    80204f36:	bfcd                	j	80204f28 <sys_dup+0x48>

0000000080204f38 <sys_read>:
{
    80204f38:	7179                	addi	sp,sp,-48
    80204f3a:	f406                	sd	ra,40(sp)
    80204f3c:	f022                	sd	s0,32(sp)
    80204f3e:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f40:	fe840613          	addi	a2,s0,-24
    80204f44:	4581                	li	a1,0
    80204f46:	4501                	li	a0,0
    80204f48:	00000097          	auipc	ra,0x0
    80204f4c:	e4c080e7          	jalr	-436(ra) # 80204d94 <argfd>
    return -1;
    80204f50:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f52:	04054163          	bltz	a0,80204f94 <sys_read+0x5c>
    80204f56:	fe440593          	addi	a1,s0,-28
    80204f5a:	4509                	li	a0,2
    80204f5c:	ffffe097          	auipc	ra,0xffffe
    80204f60:	3b0080e7          	jalr	944(ra) # 8020330c <argint>
    return -1;
    80204f64:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f66:	02054763          	bltz	a0,80204f94 <sys_read+0x5c>
    80204f6a:	fd840593          	addi	a1,s0,-40
    80204f6e:	4505                	li	a0,1
    80204f70:	ffffe097          	auipc	ra,0xffffe
    80204f74:	3fe080e7          	jalr	1022(ra) # 8020336e <argaddr>
    return -1;
    80204f78:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204f7a:	00054d63          	bltz	a0,80204f94 <sys_read+0x5c>
  return fileread(f, p, n);
    80204f7e:	fe442603          	lw	a2,-28(s0)
    80204f82:	fd843583          	ld	a1,-40(s0)
    80204f86:	fe843503          	ld	a0,-24(s0)
    80204f8a:	fffff097          	auipc	ra,0xfffff
    80204f8e:	3f4080e7          	jalr	1012(ra) # 8020437e <fileread>
    80204f92:	87aa                	mv	a5,a0
}
    80204f94:	853e                	mv	a0,a5
    80204f96:	70a2                	ld	ra,40(sp)
    80204f98:	7402                	ld	s0,32(sp)
    80204f9a:	6145                	addi	sp,sp,48
    80204f9c:	8082                	ret

0000000080204f9e <sys_write>:
{
    80204f9e:	7179                	addi	sp,sp,-48
    80204fa0:	f406                	sd	ra,40(sp)
    80204fa2:	f022                	sd	s0,32(sp)
    80204fa4:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fa6:	fe840613          	addi	a2,s0,-24
    80204faa:	4581                	li	a1,0
    80204fac:	4501                	li	a0,0
    80204fae:	00000097          	auipc	ra,0x0
    80204fb2:	de6080e7          	jalr	-538(ra) # 80204d94 <argfd>
    return -1;
    80204fb6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fb8:	04054163          	bltz	a0,80204ffa <sys_write+0x5c>
    80204fbc:	fe440593          	addi	a1,s0,-28
    80204fc0:	4509                	li	a0,2
    80204fc2:	ffffe097          	auipc	ra,0xffffe
    80204fc6:	34a080e7          	jalr	842(ra) # 8020330c <argint>
    return -1;
    80204fca:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fcc:	02054763          	bltz	a0,80204ffa <sys_write+0x5c>
    80204fd0:	fd840593          	addi	a1,s0,-40
    80204fd4:	4505                	li	a0,1
    80204fd6:	ffffe097          	auipc	ra,0xffffe
    80204fda:	398080e7          	jalr	920(ra) # 8020336e <argaddr>
    return -1;
    80204fde:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204fe0:	00054d63          	bltz	a0,80204ffa <sys_write+0x5c>
  return filewrite(f, p, n);
    80204fe4:	fe442603          	lw	a2,-28(s0)
    80204fe8:	fd843583          	ld	a1,-40(s0)
    80204fec:	fe843503          	ld	a0,-24(s0)
    80204ff0:	fffff097          	auipc	ra,0xfffff
    80204ff4:	460080e7          	jalr	1120(ra) # 80204450 <filewrite>
    80204ff8:	87aa                	mv	a5,a0
}
    80204ffa:	853e                	mv	a0,a5
    80204ffc:	70a2                	ld	ra,40(sp)
    80204ffe:	7402                	ld	s0,32(sp)
    80205000:	6145                	addi	sp,sp,48
    80205002:	8082                	ret

0000000080205004 <sys_close>:
{
    80205004:	1101                	addi	sp,sp,-32
    80205006:	ec06                	sd	ra,24(sp)
    80205008:	e822                	sd	s0,16(sp)
    8020500a:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    8020500c:	fe040613          	addi	a2,s0,-32
    80205010:	fec40593          	addi	a1,s0,-20
    80205014:	4501                	li	a0,0
    80205016:	00000097          	auipc	ra,0x0
    8020501a:	d7e080e7          	jalr	-642(ra) # 80204d94 <argfd>
    return -1;
    8020501e:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80205020:	02054463          	bltz	a0,80205048 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80205024:	ffffd097          	auipc	ra,0xffffd
    80205028:	be4080e7          	jalr	-1052(ra) # 80201c08 <myproc>
    8020502c:	fec42783          	lw	a5,-20(s0)
    80205030:	07e9                	addi	a5,a5,26
    80205032:	078e                	slli	a5,a5,0x3
    80205034:	953e                	add	a0,a0,a5
    80205036:	00053423          	sd	zero,8(a0)
  fileclose(f);
    8020503a:	fe043503          	ld	a0,-32(s0)
    8020503e:	fffff097          	auipc	ra,0xfffff
    80205042:	20c080e7          	jalr	524(ra) # 8020424a <fileclose>
  return 0;
    80205046:	4781                	li	a5,0
}
    80205048:	853e                	mv	a0,a5
    8020504a:	60e2                	ld	ra,24(sp)
    8020504c:	6442                	ld	s0,16(sp)
    8020504e:	6105                	addi	sp,sp,32
    80205050:	8082                	ret

0000000080205052 <sys_fstat>:
{
    80205052:	1101                	addi	sp,sp,-32
    80205054:	ec06                	sd	ra,24(sp)
    80205056:	e822                	sd	s0,16(sp)
    80205058:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020505a:	fe840613          	addi	a2,s0,-24
    8020505e:	4581                	li	a1,0
    80205060:	4501                	li	a0,0
    80205062:	00000097          	auipc	ra,0x0
    80205066:	d32080e7          	jalr	-718(ra) # 80204d94 <argfd>
    return -1;
    8020506a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020506c:	02054563          	bltz	a0,80205096 <sys_fstat+0x44>
    80205070:	fe040593          	addi	a1,s0,-32
    80205074:	4505                	li	a0,1
    80205076:	ffffe097          	auipc	ra,0xffffe
    8020507a:	2f8080e7          	jalr	760(ra) # 8020336e <argaddr>
    return -1;
    8020507e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205080:	00054b63          	bltz	a0,80205096 <sys_fstat+0x44>
  return filestat(f, st);
    80205084:	fe043583          	ld	a1,-32(s0)
    80205088:	fe843503          	ld	a0,-24(s0)
    8020508c:	fffff097          	auipc	ra,0xfffff
    80205090:	28e080e7          	jalr	654(ra) # 8020431a <filestat>
    80205094:	87aa                	mv	a5,a0
}
    80205096:	853e                	mv	a0,a5
    80205098:	60e2                	ld	ra,24(sp)
    8020509a:	6442                	ld	s0,16(sp)
    8020509c:	6105                	addi	sp,sp,32
    8020509e:	8082                	ret

00000000802050a0 <create>:
{
    802050a0:	7169                	addi	sp,sp,-304
    802050a2:	f606                	sd	ra,296(sp)
    802050a4:	f222                	sd	s0,288(sp)
    802050a6:	ee26                	sd	s1,280(sp)
    802050a8:	ea4a                	sd	s2,272(sp)
    802050aa:	e64e                	sd	s3,264(sp)
    802050ac:	1a00                	addi	s0,sp,304
    802050ae:	89ae                	mv	s3,a1
  if((dp = enameparent(path, name)) == NULL)
    802050b0:	ed040593          	addi	a1,s0,-304
    802050b4:	00003097          	auipc	ra,0x3
    802050b8:	8a0080e7          	jalr	-1888(ra) # 80207954 <enameparent>
    802050bc:	84aa                	mv	s1,a0
    802050be:	c545                	beqz	a0,80205166 <create+0xc6>
  elock(dp);
    802050c0:	00002097          	auipc	ra,0x2
    802050c4:	050080e7          	jalr	80(ra) # 80207110 <elock>
  if (type == T_DIR) {
    802050c8:	fff98613          	addi	a2,s3,-1
    802050cc:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    802050d0:	0612                	slli	a2,a2,0x4
    802050d2:	ed040593          	addi	a1,s0,-304
    802050d6:	8526                	mv	a0,s1
    802050d8:	00002097          	auipc	ra,0x2
    802050dc:	56a080e7          	jalr	1386(ra) # 80207642 <ealloc>
    802050e0:	892a                	mv	s2,a0
    802050e2:	c131                	beqz	a0,80205126 <create+0x86>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802050e4:	4785                	li	a5,1
    802050e6:	04f98b63          	beq	s3,a5,8020513c <create+0x9c>
    802050ea:	4789                	li	a5,2
    802050ec:	00f99663          	bne	s3,a5,802050f8 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    802050f0:	10054783          	lbu	a5,256(a0)
    802050f4:	8bc1                	andi	a5,a5,16
    802050f6:	e7b9                	bnez	a5,80205144 <create+0xa4>
  eunlock(dp);
    802050f8:	8526                	mv	a0,s1
    802050fa:	00002097          	auipc	ra,0x2
    802050fe:	04c080e7          	jalr	76(ra) # 80207146 <eunlock>
  eput(dp);
    80205102:	8526                	mv	a0,s1
    80205104:	00002097          	auipc	ra,0x2
    80205108:	090080e7          	jalr	144(ra) # 80207194 <eput>
  elock(ep);
    8020510c:	854a                	mv	a0,s2
    8020510e:	00002097          	auipc	ra,0x2
    80205112:	002080e7          	jalr	2(ra) # 80207110 <elock>
}
    80205116:	854a                	mv	a0,s2
    80205118:	70b2                	ld	ra,296(sp)
    8020511a:	7412                	ld	s0,288(sp)
    8020511c:	64f2                	ld	s1,280(sp)
    8020511e:	6952                	ld	s2,272(sp)
    80205120:	69b2                	ld	s3,264(sp)
    80205122:	6155                	addi	sp,sp,304
    80205124:	8082                	ret
    eunlock(dp);
    80205126:	8526                	mv	a0,s1
    80205128:	00002097          	auipc	ra,0x2
    8020512c:	01e080e7          	jalr	30(ra) # 80207146 <eunlock>
    eput(dp);
    80205130:	8526                	mv	a0,s1
    80205132:	00002097          	auipc	ra,0x2
    80205136:	062080e7          	jalr	98(ra) # 80207194 <eput>
    return NULL;
    8020513a:	bff1                	j	80205116 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020513c:	10054783          	lbu	a5,256(a0)
    80205140:	8bc1                	andi	a5,a5,16
    80205142:	fbdd                	bnez	a5,802050f8 <create+0x58>
    eunlock(dp);
    80205144:	8526                	mv	a0,s1
    80205146:	00002097          	auipc	ra,0x2
    8020514a:	000080e7          	jalr	ra # 80207146 <eunlock>
    eput(ep);
    8020514e:	854a                	mv	a0,s2
    80205150:	00002097          	auipc	ra,0x2
    80205154:	044080e7          	jalr	68(ra) # 80207194 <eput>
    eput(dp);
    80205158:	8526                	mv	a0,s1
    8020515a:	00002097          	auipc	ra,0x2
    8020515e:	03a080e7          	jalr	58(ra) # 80207194 <eput>
    return NULL;
    80205162:	4901                	li	s2,0
    80205164:	bf4d                	j	80205116 <create+0x76>
    return NULL;
    80205166:	892a                	mv	s2,a0
    80205168:	b77d                	j	80205116 <create+0x76>

000000008020516a <sys_open>:
{
    8020516a:	7129                	addi	sp,sp,-320
    8020516c:	fe06                	sd	ra,312(sp)
    8020516e:	fa22                	sd	s0,304(sp)
    80205170:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80205172:	10400613          	li	a2,260
    80205176:	ec840593          	addi	a1,s0,-312
    8020517a:	4501                	li	a0,0
    8020517c:	ffffe097          	auipc	ra,0xffffe
    80205180:	214080e7          	jalr	532(ra) # 80203390 <argstr>
    80205184:	87aa                	mv	a5,a0
    return -1;
    80205186:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80205188:	0a07c463          	bltz	a5,80205230 <sys_open+0xc6>
    8020518c:	ec440593          	addi	a1,s0,-316
    80205190:	4505                	li	a0,1
    80205192:	ffffe097          	auipc	ra,0xffffe
    80205196:	17a080e7          	jalr	378(ra) # 8020330c <argint>
    8020519a:	10054963          	bltz	a0,802052ac <sys_open+0x142>
    8020519e:	f24a                	sd	s2,288(sp)
  if(omode & O_CREATE){
    802051a0:	ec442603          	lw	a2,-316(s0)
    802051a4:	20067793          	andi	a5,a2,512
    802051a8:	cbc1                	beqz	a5,80205238 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802051aa:	4589                	li	a1,2
    802051ac:	ec840513          	addi	a0,s0,-312
    802051b0:	00000097          	auipc	ra,0x0
    802051b4:	ef0080e7          	jalr	-272(ra) # 802050a0 <create>
    802051b8:	892a                	mv	s2,a0
    if(ep == NULL){
    802051ba:	c97d                	beqz	a0,802052b0 <sys_open+0x146>
    802051bc:	ee4e                	sd	s3,280(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    802051be:	fffff097          	auipc	ra,0xfffff
    802051c2:	fd0080e7          	jalr	-48(ra) # 8020418e <filealloc>
    802051c6:	89aa                	mv	s3,a0
    802051c8:	cd55                	beqz	a0,80205284 <sys_open+0x11a>
    802051ca:	f626                	sd	s1,296(sp)
    802051cc:	00000097          	auipc	ra,0x0
    802051d0:	c30080e7          	jalr	-976(ra) # 80204dfc <fdalloc>
    802051d4:	84aa                	mv	s1,a0
    802051d6:	0a054163          	bltz	a0,80205278 <sys_open+0x10e>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    802051da:	10094783          	lbu	a5,256(s2)
    802051de:	8bc1                	andi	a5,a5,16
    802051e0:	e791                	bnez	a5,802051ec <sys_open+0x82>
    802051e2:	ec442783          	lw	a5,-316(s0)
    802051e6:	4007f793          	andi	a5,a5,1024
    802051ea:	ebdd                	bnez	a5,802052a0 <sys_open+0x136>
  f->type = FD_ENTRY;
    802051ec:	4789                	li	a5,2
    802051ee:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    802051f2:	ec442783          	lw	a5,-316(s0)
    802051f6:	0047f693          	andi	a3,a5,4
    802051fa:	4701                	li	a4,0
    802051fc:	c299                	beqz	a3,80205202 <sys_open+0x98>
    802051fe:	10892703          	lw	a4,264(s2)
    80205202:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80205206:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    8020520a:	0017c713          	xori	a4,a5,1
    8020520e:	8b05                	andi	a4,a4,1
    80205210:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205214:	8b8d                	andi	a5,a5,3
    80205216:	00f037b3          	snez	a5,a5
    8020521a:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    8020521e:	854a                	mv	a0,s2
    80205220:	00002097          	auipc	ra,0x2
    80205224:	f26080e7          	jalr	-218(ra) # 80207146 <eunlock>
  return fd;
    80205228:	8526                	mv	a0,s1
    8020522a:	74b2                	ld	s1,296(sp)
    8020522c:	7912                	ld	s2,288(sp)
    8020522e:	69f2                	ld	s3,280(sp)
}
    80205230:	70f2                	ld	ra,312(sp)
    80205232:	7452                	ld	s0,304(sp)
    80205234:	6131                	addi	sp,sp,320
    80205236:	8082                	ret
    if((ep = ename(path)) == NULL){
    80205238:	ec840513          	addi	a0,s0,-312
    8020523c:	00002097          	auipc	ra,0x2
    80205240:	6fa080e7          	jalr	1786(ra) # 80207936 <ename>
    80205244:	892a                	mv	s2,a0
    80205246:	c925                	beqz	a0,802052b6 <sys_open+0x14c>
    elock(ep);
    80205248:	00002097          	auipc	ra,0x2
    8020524c:	ec8080e7          	jalr	-312(ra) # 80207110 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80205250:	10094783          	lbu	a5,256(s2)
    80205254:	8bc1                	andi	a5,a5,16
    80205256:	d3bd                	beqz	a5,802051bc <sys_open+0x52>
    80205258:	ec442783          	lw	a5,-316(s0)
    8020525c:	d3a5                	beqz	a5,802051bc <sys_open+0x52>
      eunlock(ep);
    8020525e:	854a                	mv	a0,s2
    80205260:	00002097          	auipc	ra,0x2
    80205264:	ee6080e7          	jalr	-282(ra) # 80207146 <eunlock>
      eput(ep);
    80205268:	854a                	mv	a0,s2
    8020526a:	00002097          	auipc	ra,0x2
    8020526e:	f2a080e7          	jalr	-214(ra) # 80207194 <eput>
      return -1;
    80205272:	557d                	li	a0,-1
    80205274:	7912                	ld	s2,288(sp)
    80205276:	bf6d                	j	80205230 <sys_open+0xc6>
      fileclose(f);
    80205278:	854e                	mv	a0,s3
    8020527a:	fffff097          	auipc	ra,0xfffff
    8020527e:	fd0080e7          	jalr	-48(ra) # 8020424a <fileclose>
    80205282:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    80205284:	854a                	mv	a0,s2
    80205286:	00002097          	auipc	ra,0x2
    8020528a:	ec0080e7          	jalr	-320(ra) # 80207146 <eunlock>
    eput(ep);
    8020528e:	854a                	mv	a0,s2
    80205290:	00002097          	auipc	ra,0x2
    80205294:	f04080e7          	jalr	-252(ra) # 80207194 <eput>
    return -1;
    80205298:	557d                	li	a0,-1
    8020529a:	7912                	ld	s2,288(sp)
    8020529c:	69f2                	ld	s3,280(sp)
    8020529e:	bf49                	j	80205230 <sys_open+0xc6>
    etrunc(ep);
    802052a0:	854a                	mv	a0,s2
    802052a2:	00002097          	auipc	ra,0x2
    802052a6:	e04080e7          	jalr	-508(ra) # 802070a6 <etrunc>
    802052aa:	b789                	j	802051ec <sys_open+0x82>
    return -1;
    802052ac:	557d                	li	a0,-1
    802052ae:	b749                	j	80205230 <sys_open+0xc6>
      return -1;
    802052b0:	557d                	li	a0,-1
    802052b2:	7912                	ld	s2,288(sp)
    802052b4:	bfb5                	j	80205230 <sys_open+0xc6>
      return -1;
    802052b6:	557d                	li	a0,-1
    802052b8:	7912                	ld	s2,288(sp)
    802052ba:	bf9d                	j	80205230 <sys_open+0xc6>

00000000802052bc <sys_mkdir>:
{
    802052bc:	7169                	addi	sp,sp,-304
    802052be:	f606                	sd	ra,296(sp)
    802052c0:	f222                	sd	s0,288(sp)
    802052c2:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802052c4:	10400613          	li	a2,260
    802052c8:	ed840593          	addi	a1,s0,-296
    802052cc:	4501                	li	a0,0
    802052ce:	ffffe097          	auipc	ra,0xffffe
    802052d2:	0c2080e7          	jalr	194(ra) # 80203390 <argstr>
    return -1;
    802052d6:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802052d8:	02054863          	bltz	a0,80205308 <sys_mkdir+0x4c>
    802052dc:	ee26                	sd	s1,280(sp)
    802052de:	4601                	li	a2,0
    802052e0:	4585                	li	a1,1
    802052e2:	ed840513          	addi	a0,s0,-296
    802052e6:	00000097          	auipc	ra,0x0
    802052ea:	dba080e7          	jalr	-582(ra) # 802050a0 <create>
    802052ee:	84aa                	mv	s1,a0
    802052f0:	c10d                	beqz	a0,80205312 <sys_mkdir+0x56>
  eunlock(ep);
    802052f2:	00002097          	auipc	ra,0x2
    802052f6:	e54080e7          	jalr	-428(ra) # 80207146 <eunlock>
  eput(ep);
    802052fa:	8526                	mv	a0,s1
    802052fc:	00002097          	auipc	ra,0x2
    80205300:	e98080e7          	jalr	-360(ra) # 80207194 <eput>
  return 0;
    80205304:	4781                	li	a5,0
    80205306:	64f2                	ld	s1,280(sp)
}
    80205308:	853e                	mv	a0,a5
    8020530a:	70b2                	ld	ra,296(sp)
    8020530c:	7412                	ld	s0,288(sp)
    8020530e:	6155                	addi	sp,sp,304
    80205310:	8082                	ret
    return -1;
    80205312:	57fd                	li	a5,-1
    80205314:	64f2                	ld	s1,280(sp)
    80205316:	bfcd                	j	80205308 <sys_mkdir+0x4c>

0000000080205318 <sys_chdir>:
{
    80205318:	7169                	addi	sp,sp,-304
    8020531a:	f606                	sd	ra,296(sp)
    8020531c:	f222                	sd	s0,288(sp)
    8020531e:	ea4a                	sd	s2,272(sp)
    80205320:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    80205322:	ffffd097          	auipc	ra,0xffffd
    80205326:	8e6080e7          	jalr	-1818(ra) # 80201c08 <myproc>
    8020532a:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    8020532c:	10400613          	li	a2,260
    80205330:	ed840593          	addi	a1,s0,-296
    80205334:	4501                	li	a0,0
    80205336:	ffffe097          	auipc	ra,0xffffe
    8020533a:	05a080e7          	jalr	90(ra) # 80203390 <argstr>
    return -1;
    8020533e:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205340:	04054263          	bltz	a0,80205384 <sys_chdir+0x6c>
    80205344:	ee26                	sd	s1,280(sp)
    80205346:	ed840513          	addi	a0,s0,-296
    8020534a:	00002097          	auipc	ra,0x2
    8020534e:	5ec080e7          	jalr	1516(ra) # 80207936 <ename>
    80205352:	84aa                	mv	s1,a0
    80205354:	c939                	beqz	a0,802053aa <sys_chdir+0x92>
  elock(ep);
    80205356:	00002097          	auipc	ra,0x2
    8020535a:	dba080e7          	jalr	-582(ra) # 80207110 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    8020535e:	1004c783          	lbu	a5,256(s1)
    80205362:	8bc1                	andi	a5,a5,16
    80205364:	c795                	beqz	a5,80205390 <sys_chdir+0x78>
  eunlock(ep);
    80205366:	8526                	mv	a0,s1
    80205368:	00002097          	auipc	ra,0x2
    8020536c:	dde080e7          	jalr	-546(ra) # 80207146 <eunlock>
  eput(p->cwd);
    80205370:	15893503          	ld	a0,344(s2)
    80205374:	00002097          	auipc	ra,0x2
    80205378:	e20080e7          	jalr	-480(ra) # 80207194 <eput>
  p->cwd = ep;
    8020537c:	14993c23          	sd	s1,344(s2)
  return 0;
    80205380:	4781                	li	a5,0
    80205382:	64f2                	ld	s1,280(sp)
}
    80205384:	853e                	mv	a0,a5
    80205386:	70b2                	ld	ra,296(sp)
    80205388:	7412                	ld	s0,288(sp)
    8020538a:	6952                	ld	s2,272(sp)
    8020538c:	6155                	addi	sp,sp,304
    8020538e:	8082                	ret
    eunlock(ep);
    80205390:	8526                	mv	a0,s1
    80205392:	00002097          	auipc	ra,0x2
    80205396:	db4080e7          	jalr	-588(ra) # 80207146 <eunlock>
    eput(ep);
    8020539a:	8526                	mv	a0,s1
    8020539c:	00002097          	auipc	ra,0x2
    802053a0:	df8080e7          	jalr	-520(ra) # 80207194 <eput>
    return -1;
    802053a4:	57fd                	li	a5,-1
    802053a6:	64f2                	ld	s1,280(sp)
    802053a8:	bff1                	j	80205384 <sys_chdir+0x6c>
    return -1;
    802053aa:	57fd                	li	a5,-1
    802053ac:	64f2                	ld	s1,280(sp)
    802053ae:	bfd9                	j	80205384 <sys_chdir+0x6c>

00000000802053b0 <sys_pipe>:
{
    802053b0:	7139                	addi	sp,sp,-64
    802053b2:	fc06                	sd	ra,56(sp)
    802053b4:	f822                	sd	s0,48(sp)
    802053b6:	f426                	sd	s1,40(sp)
    802053b8:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    802053ba:	ffffd097          	auipc	ra,0xffffd
    802053be:	84e080e7          	jalr	-1970(ra) # 80201c08 <myproc>
    802053c2:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    802053c4:	fd840593          	addi	a1,s0,-40
    802053c8:	4501                	li	a0,0
    802053ca:	ffffe097          	auipc	ra,0xffffe
    802053ce:	fa4080e7          	jalr	-92(ra) # 8020336e <argaddr>
    return -1;
    802053d2:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    802053d4:	0c054e63          	bltz	a0,802054b0 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    802053d8:	fc840593          	addi	a1,s0,-56
    802053dc:	fd040513          	addi	a0,s0,-48
    802053e0:	fffff097          	auipc	ra,0xfffff
    802053e4:	23c080e7          	jalr	572(ra) # 8020461c <pipealloc>
    return -1;
    802053e8:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    802053ea:	0c054363          	bltz	a0,802054b0 <sys_pipe+0x100>
  fd0 = -1;
    802053ee:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    802053f2:	fd043503          	ld	a0,-48(s0)
    802053f6:	00000097          	auipc	ra,0x0
    802053fa:	a06080e7          	jalr	-1530(ra) # 80204dfc <fdalloc>
    802053fe:	fca42223          	sw	a0,-60(s0)
    80205402:	08054a63          	bltz	a0,80205496 <sys_pipe+0xe6>
    80205406:	fc843503          	ld	a0,-56(s0)
    8020540a:	00000097          	auipc	ra,0x0
    8020540e:	9f2080e7          	jalr	-1550(ra) # 80204dfc <fdalloc>
    80205412:	fca42023          	sw	a0,-64(s0)
    80205416:	06054763          	bltz	a0,80205484 <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8020541a:	4611                	li	a2,4
    8020541c:	fc440593          	addi	a1,s0,-60
    80205420:	fd843503          	ld	a0,-40(s0)
    80205424:	ffffc097          	auipc	ra,0xffffc
    80205428:	faa080e7          	jalr	-86(ra) # 802013ce <copyout2>
    8020542c:	00054f63          	bltz	a0,8020544a <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205430:	4611                	li	a2,4
    80205432:	fc040593          	addi	a1,s0,-64
    80205436:	fd843503          	ld	a0,-40(s0)
    8020543a:	0511                	addi	a0,a0,4
    8020543c:	ffffc097          	auipc	ra,0xffffc
    80205440:	f92080e7          	jalr	-110(ra) # 802013ce <copyout2>
  return 0;
    80205444:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205446:	06055563          	bgez	a0,802054b0 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    8020544a:	fc442783          	lw	a5,-60(s0)
    8020544e:	07e9                	addi	a5,a5,26
    80205450:	078e                	slli	a5,a5,0x3
    80205452:	97a6                	add	a5,a5,s1
    80205454:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80205458:	fc042783          	lw	a5,-64(s0)
    8020545c:	07e9                	addi	a5,a5,26
    8020545e:	078e                	slli	a5,a5,0x3
    80205460:	00f48533          	add	a0,s1,a5
    80205464:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80205468:	fd043503          	ld	a0,-48(s0)
    8020546c:	fffff097          	auipc	ra,0xfffff
    80205470:	dde080e7          	jalr	-546(ra) # 8020424a <fileclose>
    fileclose(wf);
    80205474:	fc843503          	ld	a0,-56(s0)
    80205478:	fffff097          	auipc	ra,0xfffff
    8020547c:	dd2080e7          	jalr	-558(ra) # 8020424a <fileclose>
    return -1;
    80205480:	57fd                	li	a5,-1
    80205482:	a03d                	j	802054b0 <sys_pipe+0x100>
    if(fd0 >= 0)
    80205484:	fc442783          	lw	a5,-60(s0)
    80205488:	0007c763          	bltz	a5,80205496 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    8020548c:	07e9                	addi	a5,a5,26
    8020548e:	078e                	slli	a5,a5,0x3
    80205490:	97a6                	add	a5,a5,s1
    80205492:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80205496:	fd043503          	ld	a0,-48(s0)
    8020549a:	fffff097          	auipc	ra,0xfffff
    8020549e:	db0080e7          	jalr	-592(ra) # 8020424a <fileclose>
    fileclose(wf);
    802054a2:	fc843503          	ld	a0,-56(s0)
    802054a6:	fffff097          	auipc	ra,0xfffff
    802054aa:	da4080e7          	jalr	-604(ra) # 8020424a <fileclose>
    return -1;
    802054ae:	57fd                	li	a5,-1
}
    802054b0:	853e                	mv	a0,a5
    802054b2:	70e2                	ld	ra,56(sp)
    802054b4:	7442                	ld	s0,48(sp)
    802054b6:	74a2                	ld	s1,40(sp)
    802054b8:	6121                	addi	sp,sp,64
    802054ba:	8082                	ret

00000000802054bc <sys_dev>:
{
    802054bc:	7179                	addi	sp,sp,-48
    802054be:	f406                	sd	ra,40(sp)
    802054c0:	f022                	sd	s0,32(sp)
    802054c2:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    802054c4:	fdc40593          	addi	a1,s0,-36
    802054c8:	4501                	li	a0,0
    802054ca:	ffffe097          	auipc	ra,0xffffe
    802054ce:	e42080e7          	jalr	-446(ra) # 8020330c <argint>
    802054d2:	0a054563          	bltz	a0,8020557c <sys_dev+0xc0>
    802054d6:	fd840593          	addi	a1,s0,-40
    802054da:	4505                	li	a0,1
    802054dc:	ffffe097          	auipc	ra,0xffffe
    802054e0:	e30080e7          	jalr	-464(ra) # 8020330c <argint>
    802054e4:	0a054163          	bltz	a0,80205586 <sys_dev+0xca>
    802054e8:	fd440593          	addi	a1,s0,-44
    802054ec:	4509                	li	a0,2
    802054ee:	ffffe097          	auipc	ra,0xffffe
    802054f2:	e1e080e7          	jalr	-482(ra) # 8020330c <argint>
    802054f6:	08054a63          	bltz	a0,8020558a <sys_dev+0xce>
  if(omode & O_CREATE){
    802054fa:	fdc42783          	lw	a5,-36(s0)
    802054fe:	2007f793          	andi	a5,a5,512
    80205502:	efa1                	bnez	a5,8020555a <sys_dev+0x9e>
  if(major < 0 || major >= NDEV)
    80205504:	fd842703          	lw	a4,-40(s0)
    80205508:	47a5                	li	a5,9
    return -1;
    8020550a:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    8020550c:	06e7e963          	bltu	a5,a4,8020557e <sys_dev+0xc2>
    80205510:	ec26                	sd	s1,24(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205512:	fffff097          	auipc	ra,0xfffff
    80205516:	c7c080e7          	jalr	-900(ra) # 8020418e <filealloc>
    8020551a:	84aa                	mv	s1,a0
    8020551c:	c92d                	beqz	a0,8020558e <sys_dev+0xd2>
    8020551e:	00000097          	auipc	ra,0x0
    80205522:	8de080e7          	jalr	-1826(ra) # 80204dfc <fdalloc>
    80205526:	04054363          	bltz	a0,8020556c <sys_dev+0xb0>
  f->type = FD_DEVICE;
    8020552a:	478d                	li	a5,3
    8020552c:	c09c                	sw	a5,0(s1)
  f->off = 0;
    8020552e:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205532:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80205536:	fd842783          	lw	a5,-40(s0)
    8020553a:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    8020553e:	fdc42783          	lw	a5,-36(s0)
    80205542:	0017c713          	xori	a4,a5,1
    80205546:	8b05                	andi	a4,a4,1
    80205548:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020554c:	8b8d                	andi	a5,a5,3
    8020554e:	00f037b3          	snez	a5,a5
    80205552:	00f484a3          	sb	a5,9(s1)
  return fd;
    80205556:	64e2                	ld	s1,24(sp)
    80205558:	a01d                	j	8020557e <sys_dev+0xc2>
    8020555a:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    8020555c:	00005517          	auipc	a0,0x5
    80205560:	6bc50513          	addi	a0,a0,1724 # 8020ac18 <etext+0xc18>
    80205564:	ffffb097          	auipc	ra,0xffffb
    80205568:	be0080e7          	jalr	-1056(ra) # 80200144 <panic>
      fileclose(f);
    8020556c:	8526                	mv	a0,s1
    8020556e:	fffff097          	auipc	ra,0xfffff
    80205572:	cdc080e7          	jalr	-804(ra) # 8020424a <fileclose>
    return -1;
    80205576:	557d                	li	a0,-1
    80205578:	64e2                	ld	s1,24(sp)
    8020557a:	a011                	j	8020557e <sys_dev+0xc2>
    return -1;
    8020557c:	557d                	li	a0,-1
}
    8020557e:	70a2                	ld	ra,40(sp)
    80205580:	7402                	ld	s0,32(sp)
    80205582:	6145                	addi	sp,sp,48
    80205584:	8082                	ret
    return -1;
    80205586:	557d                	li	a0,-1
    80205588:	bfdd                	j	8020557e <sys_dev+0xc2>
    8020558a:	557d                	li	a0,-1
    8020558c:	bfcd                	j	8020557e <sys_dev+0xc2>
    return -1;
    8020558e:	557d                	li	a0,-1
    80205590:	64e2                	ld	s1,24(sp)
    80205592:	b7f5                	j	8020557e <sys_dev+0xc2>

0000000080205594 <sys_readdir>:
{
    80205594:	1101                	addi	sp,sp,-32
    80205596:	ec06                	sd	ra,24(sp)
    80205598:	e822                	sd	s0,16(sp)
    8020559a:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    8020559c:	fe840613          	addi	a2,s0,-24
    802055a0:	4581                	li	a1,0
    802055a2:	4501                	li	a0,0
    802055a4:	fffff097          	auipc	ra,0xfffff
    802055a8:	7f0080e7          	jalr	2032(ra) # 80204d94 <argfd>
    return -1;
    802055ac:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802055ae:	02054563          	bltz	a0,802055d8 <sys_readdir+0x44>
    802055b2:	fe040593          	addi	a1,s0,-32
    802055b6:	4505                	li	a0,1
    802055b8:	ffffe097          	auipc	ra,0xffffe
    802055bc:	db6080e7          	jalr	-586(ra) # 8020336e <argaddr>
    return -1;
    802055c0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802055c2:	00054b63          	bltz	a0,802055d8 <sys_readdir+0x44>
  return dirnext(f, p);
    802055c6:	fe043583          	ld	a1,-32(s0)
    802055ca:	fe843503          	ld	a0,-24(s0)
    802055ce:	fffff097          	auipc	ra,0xfffff
    802055d2:	f62080e7          	jalr	-158(ra) # 80204530 <dirnext>
    802055d6:	87aa                	mv	a5,a0
}
    802055d8:	853e                	mv	a0,a5
    802055da:	60e2                	ld	ra,24(sp)
    802055dc:	6442                	ld	s0,16(sp)
    802055de:	6105                	addi	sp,sp,32
    802055e0:	8082                	ret

00000000802055e2 <sys_getcwd>:
sys_getcwd(void) {
    802055e2:	714d                	addi	sp,sp,-336
    802055e4:	e686                	sd	ra,328(sp)
    802055e6:	e2a2                	sd	s0,320(sp)
    802055e8:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    802055ea:	fb840593          	addi	a1,s0,-72
    802055ee:	4501                	li	a0,0
    802055f0:	ffffe097          	auipc	ra,0xffffe
    802055f4:	d7e080e7          	jalr	-642(ra) # 8020336e <argaddr>
    return 0;
    802055f8:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    802055fa:	0c054063          	bltz	a0,802056ba <sys_getcwd+0xd8>
    802055fe:	fb440593          	addi	a1,s0,-76
    80205602:	4505                	li	a0,1
    80205604:	ffffe097          	auipc	ra,0xffffe
    80205608:	d08080e7          	jalr	-760(ra) # 8020330c <argint>
    return 0;
    8020560c:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    8020560e:	0a054663          	bltz	a0,802056ba <sys_getcwd+0xd8>
    80205612:	fe26                	sd	s1,312(sp)
    80205614:	f64e                	sd	s3,296(sp)
    80205616:	f252                	sd	s4,288(sp)
    80205618:	ee56                	sd	s5,280(sp)
  struct dirent* de = myproc()->cwd;
    8020561a:	ffffc097          	auipc	ra,0xffffc
    8020561e:	5ee080e7          	jalr	1518(ra) # 80201c08 <myproc>
    80205622:	15853483          	ld	s1,344(a0)
  *s = '\0';
    80205626:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    8020562a:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    8020562e:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205632:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205636:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    8020563a:	c3a1                	beqz	a5,8020567a <sys_getcwd+0x98>
    8020563c:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    8020563e:	8526                	mv	a0,s1
    80205640:	ffffb097          	auipc	ra,0xffffb
    80205644:	2c6080e7          	jalr	710(ra) # 80200906 <strlen>
      s -= len;
    80205648:	40a98933          	sub	s2,s3,a0
      if (s < path)
    8020564c:	09496f63          	bltu	s2,s4,802056ea <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205650:	0005061b          	sext.w	a2,a0
    80205654:	85a6                	mv	a1,s1
    80205656:	854a                	mv	a0,s2
    80205658:	ffffb097          	auipc	ra,0xffffb
    8020565c:	18e080e7          	jalr	398(ra) # 802007e6 <memmove>
      s--;
    80205660:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205664:	0949ea63          	bltu	s3,s4,802056f8 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80205668:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    8020566c:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205670:	1204b783          	ld	a5,288(s1)
    80205674:	f7e9                	bnez	a5,8020563e <sys_getcwd+0x5c>
    80205676:	7952                	ld	s2,304(sp)
    80205678:	a039                	j	80205686 <sys_getcwd+0xa4>
    *s = '/';
    8020567a:	02f00793          	li	a5,47
    8020567e:	faf40923          	sb	a5,-78(s0)
    s--;
    80205682:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205686:	854e                	mv	a0,s3
    80205688:	ffffb097          	auipc	ra,0xffffb
    8020568c:	27e080e7          	jalr	638(ra) # 80200906 <strlen>
    80205690:	0015061b          	addiw	a2,a0,1
    80205694:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205698:	8626                	mv	a2,s1
    8020569a:	85ce                	mv	a1,s3
    8020569c:	eb040513          	addi	a0,s0,-336
    802056a0:	ffffb097          	auipc	ra,0xffffb
    802056a4:	146080e7          	jalr	326(ra) # 802007e6 <memmove>
  if (actual_len > size) {
    802056a8:	fb442703          	lw	a4,-76(s0)
    return 0;
    802056ac:	4781                	li	a5,0
  if (actual_len > size) {
    802056ae:	00975b63          	bge	a4,s1,802056c4 <sys_getcwd+0xe2>
    802056b2:	74f2                	ld	s1,312(sp)
    802056b4:	79b2                	ld	s3,296(sp)
    802056b6:	7a12                	ld	s4,288(sp)
    802056b8:	6af2                	ld	s5,280(sp)
}
    802056ba:	853e                	mv	a0,a5
    802056bc:	60b6                	ld	ra,328(sp)
    802056be:	6416                	ld	s0,320(sp)
    802056c0:	6171                	addi	sp,sp,336
    802056c2:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    802056c4:	8626                	mv	a2,s1
    802056c6:	eb040593          	addi	a1,s0,-336
    802056ca:	fb843503          	ld	a0,-72(s0)
    802056ce:	ffffc097          	auipc	ra,0xffffc
    802056d2:	d00080e7          	jalr	-768(ra) # 802013ce <copyout2>
    return 0;
    802056d6:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    802056d8:	02054763          	bltz	a0,80205706 <sys_getcwd+0x124>
  return addr;
    802056dc:	fb843783          	ld	a5,-72(s0)
    802056e0:	74f2                	ld	s1,312(sp)
    802056e2:	79b2                	ld	s3,296(sp)
    802056e4:	7a12                	ld	s4,288(sp)
    802056e6:	6af2                	ld	s5,280(sp)
    802056e8:	bfc9                	j	802056ba <sys_getcwd+0xd8>
        return 0;
    802056ea:	4781                	li	a5,0
    802056ec:	74f2                	ld	s1,312(sp)
    802056ee:	7952                	ld	s2,304(sp)
    802056f0:	79b2                	ld	s3,296(sp)
    802056f2:	7a12                	ld	s4,288(sp)
    802056f4:	6af2                	ld	s5,280(sp)
    802056f6:	b7d1                	j	802056ba <sys_getcwd+0xd8>
        return 0;
    802056f8:	4781                	li	a5,0
    802056fa:	74f2                	ld	s1,312(sp)
    802056fc:	7952                	ld	s2,304(sp)
    802056fe:	79b2                	ld	s3,296(sp)
    80205700:	7a12                	ld	s4,288(sp)
    80205702:	6af2                	ld	s5,280(sp)
    80205704:	bf5d                	j	802056ba <sys_getcwd+0xd8>
    80205706:	74f2                	ld	s1,312(sp)
    80205708:	79b2                	ld	s3,296(sp)
    8020570a:	7a12                	ld	s4,288(sp)
    8020570c:	6af2                	ld	s5,280(sp)
    8020570e:	b775                	j	802056ba <sys_getcwd+0xd8>

0000000080205710 <sys_remove>:
{
    80205710:	d6010113          	addi	sp,sp,-672
    80205714:	28113c23          	sd	ra,664(sp)
    80205718:	28813823          	sd	s0,656(sp)
    8020571c:	1500                	addi	s0,sp,672
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    8020571e:	10400613          	li	a2,260
    80205722:	ed840593          	addi	a1,s0,-296
    80205726:	4501                	li	a0,0
    80205728:	ffffe097          	auipc	ra,0xffffe
    8020572c:	c68080e7          	jalr	-920(ra) # 80203390 <argstr>
    80205730:	10a05863          	blez	a0,80205840 <sys_remove+0x130>
  char *s = path + len - 1;
    80205734:	157d                	addi	a0,a0,-1
    80205736:	ed840713          	addi	a4,s0,-296
    8020573a:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    8020573e:	02f00693          	li	a3,47
    80205742:	863a                	mv	a2,a4
    80205744:	0ae7e063          	bltu	a5,a4,802057e4 <sys_remove+0xd4>
    80205748:	0007c703          	lbu	a4,0(a5)
    8020574c:	08d71f63          	bne	a4,a3,802057ea <sys_remove+0xda>
    s--;
    80205750:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205752:	fec7fbe3          	bgeu	a5,a2,80205748 <sys_remove+0x38>
    80205756:	28913423          	sd	s1,648(sp)
  if((ep = ename(path)) == NULL){
    8020575a:	ed840513          	addi	a0,s0,-296
    8020575e:	00002097          	auipc	ra,0x2
    80205762:	1d8080e7          	jalr	472(ra) # 80207936 <ename>
    80205766:	84aa                	mv	s1,a0
    80205768:	c175                	beqz	a0,8020584c <sys_remove+0x13c>
  elock(ep);
    8020576a:	00002097          	auipc	ra,0x2
    8020576e:	9a6080e7          	jalr	-1626(ra) # 80207110 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205772:	1004c783          	lbu	a5,256(s1)
    80205776:	8bc1                	andi	a5,a5,16
    80205778:	c38d                	beqz	a5,8020579a <sys_remove+0x8a>
  ep.valid = 0;
    8020577a:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    8020577e:	d6c40693          	addi	a3,s0,-660
    80205782:	04000613          	li	a2,64
    80205786:	d7040593          	addi	a1,s0,-656
    8020578a:	8526                	mv	a0,s1
    8020578c:	00002097          	auipc	ra,0x2
    80205790:	b72080e7          	jalr	-1166(ra) # 802072fe <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205794:	57fd                	li	a5,-1
    80205796:	08f51763          	bne	a0,a5,80205824 <sys_remove+0x114>
  elock(ep->parent);      // Will this lead to deadlock?
    8020579a:	1204b503          	ld	a0,288(s1)
    8020579e:	00002097          	auipc	ra,0x2
    802057a2:	972080e7          	jalr	-1678(ra) # 80207110 <elock>
  eremove(ep);
    802057a6:	8526                	mv	a0,s1
    802057a8:	00002097          	auipc	ra,0x2
    802057ac:	834080e7          	jalr	-1996(ra) # 80206fdc <eremove>
  eunlock(ep->parent);
    802057b0:	1204b503          	ld	a0,288(s1)
    802057b4:	00002097          	auipc	ra,0x2
    802057b8:	992080e7          	jalr	-1646(ra) # 80207146 <eunlock>
  eunlock(ep);
    802057bc:	8526                	mv	a0,s1
    802057be:	00002097          	auipc	ra,0x2
    802057c2:	988080e7          	jalr	-1656(ra) # 80207146 <eunlock>
  eput(ep);
    802057c6:	8526                	mv	a0,s1
    802057c8:	00002097          	auipc	ra,0x2
    802057cc:	9cc080e7          	jalr	-1588(ra) # 80207194 <eput>
  return 0;
    802057d0:	4501                	li	a0,0
    802057d2:	28813483          	ld	s1,648(sp)
}
    802057d6:	29813083          	ld	ra,664(sp)
    802057da:	29013403          	ld	s0,656(sp)
    802057de:	2a010113          	addi	sp,sp,672
    802057e2:	8082                	ret
    802057e4:	28913423          	sd	s1,648(sp)
    802057e8:	bf8d                	j	8020575a <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    802057ea:	ed840713          	addi	a4,s0,-296
    802057ee:	02e7e863          	bltu	a5,a4,8020581e <sys_remove+0x10e>
    802057f2:	0007c683          	lbu	a3,0(a5)
    802057f6:	02e00713          	li	a4,46
    802057fa:	00e68563          	beq	a3,a4,80205804 <sys_remove+0xf4>
    802057fe:	28913423          	sd	s1,648(sp)
    80205802:	bfa1                	j	8020575a <sys_remove+0x4a>
    80205804:	ed840713          	addi	a4,s0,-296
    80205808:	02e78e63          	beq	a5,a4,80205844 <sys_remove+0x134>
    8020580c:	fff7c703          	lbu	a4,-1(a5)
    80205810:	02f00793          	li	a5,47
    80205814:	02f70a63          	beq	a4,a5,80205848 <sys_remove+0x138>
    80205818:	28913423          	sd	s1,648(sp)
    8020581c:	bf3d                	j	8020575a <sys_remove+0x4a>
    8020581e:	28913423          	sd	s1,648(sp)
    80205822:	bf25                	j	8020575a <sys_remove+0x4a>
      eunlock(ep);
    80205824:	8526                	mv	a0,s1
    80205826:	00002097          	auipc	ra,0x2
    8020582a:	920080e7          	jalr	-1760(ra) # 80207146 <eunlock>
      eput(ep);
    8020582e:	8526                	mv	a0,s1
    80205830:	00002097          	auipc	ra,0x2
    80205834:	964080e7          	jalr	-1692(ra) # 80207194 <eput>
      return -1;
    80205838:	557d                	li	a0,-1
    8020583a:	28813483          	ld	s1,648(sp)
    8020583e:	bf61                	j	802057d6 <sys_remove+0xc6>
    return -1;
    80205840:	557d                	li	a0,-1
    80205842:	bf51                	j	802057d6 <sys_remove+0xc6>
    return -1;
    80205844:	557d                	li	a0,-1
    80205846:	bf41                	j	802057d6 <sys_remove+0xc6>
    80205848:	557d                	li	a0,-1
    8020584a:	b771                	j	802057d6 <sys_remove+0xc6>
    return -1;
    8020584c:	557d                	li	a0,-1
    8020584e:	28813483          	ld	s1,648(sp)
    80205852:	b751                	j	802057d6 <sys_remove+0xc6>

0000000080205854 <sys_rename>:
{
    80205854:	c4010113          	addi	sp,sp,-960
    80205858:	3a113c23          	sd	ra,952(sp)
    8020585c:	3a813823          	sd	s0,944(sp)
    80205860:	0780                	addi	s0,sp,960
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205862:	10400613          	li	a2,260
    80205866:	ec840593          	addi	a1,s0,-312
    8020586a:	4501                	li	a0,0
    8020586c:	ffffe097          	auipc	ra,0xffffe
    80205870:	b24080e7          	jalr	-1244(ra) # 80203390 <argstr>
      return -1;
    80205874:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205876:	10054163          	bltz	a0,80205978 <sys_rename+0x124>
    8020587a:	10400613          	li	a2,260
    8020587e:	dc040593          	addi	a1,s0,-576
    80205882:	4505                	li	a0,1
    80205884:	ffffe097          	auipc	ra,0xffffe
    80205888:	b0c080e7          	jalr	-1268(ra) # 80203390 <argstr>
      return -1;
    8020588c:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    8020588e:	0e054563          	bltz	a0,80205978 <sys_rename+0x124>
    80205892:	3a913423          	sd	s1,936(sp)
    80205896:	3b213023          	sd	s2,928(sp)
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    8020589a:	ec840513          	addi	a0,s0,-312
    8020589e:	00002097          	auipc	ra,0x2
    802058a2:	098080e7          	jalr	152(ra) # 80207936 <ename>
    802058a6:	84aa                	mv	s1,a0
    802058a8:	1e050f63          	beqz	a0,80205aa6 <sys_rename+0x252>
    802058ac:	ec840593          	addi	a1,s0,-312
    802058b0:	dc040513          	addi	a0,s0,-576
    802058b4:	00002097          	auipc	ra,0x2
    802058b8:	0a0080e7          	jalr	160(ra) # 80207954 <enameparent>
    802058bc:	892a                	mv	s2,a0
    802058be:	c949                	beqz	a0,80205950 <sys_rename+0xfc>
    802058c0:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    802058c4:	ec840513          	addi	a0,s0,-312
    802058c8:	00001097          	auipc	ra,0x1
    802058cc:	150080e7          	jalr	336(ra) # 80206a18 <formatname>
    802058d0:	89aa                	mv	s3,a0
    802058d2:	1c050463          	beqz	a0,80205a9a <sys_rename+0x246>
    if (ep == src) {    // In what universe can we move a directory into its child?
    802058d6:	1d248563          	beq	s1,s2,80205aa0 <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    802058da:	87ca                	mv	a5,s2
    802058dc:	1207b783          	ld	a5,288(a5)
    802058e0:	c791                	beqz	a5,802058ec <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    802058e2:	fef49de3          	bne	s1,a5,802058dc <sys_rename+0x88>
    802058e6:	39813983          	ld	s3,920(sp)
    802058ea:	a09d                	j	80205950 <sys_rename+0xfc>
    802058ec:	39413823          	sd	s4,912(sp)
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    802058f0:	8526                	mv	a0,s1
    802058f2:	00002097          	auipc	ra,0x2
    802058f6:	81e080e7          	jalr	-2018(ra) # 80207110 <elock>
  elock(pdst);
    802058fa:	854a                	mv	a0,s2
    802058fc:	00002097          	auipc	ra,0x2
    80205900:	814080e7          	jalr	-2028(ra) # 80207110 <elock>
  dst = dirlookup(pdst, name, &off);
    80205904:	dbc40613          	addi	a2,s0,-580
    80205908:	85ce                	mv	a1,s3
    8020590a:	854a                	mv	a0,s2
    8020590c:	00002097          	auipc	ra,0x2
    80205910:	bcc080e7          	jalr	-1076(ra) # 802074d8 <dirlookup>
    80205914:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205916:	cd4d                	beqz	a0,802059d0 <sys_rename+0x17c>
    eunlock(pdst);
    80205918:	854a                	mv	a0,s2
    8020591a:	00002097          	auipc	ra,0x2
    8020591e:	82c080e7          	jalr	-2004(ra) # 80207146 <eunlock>
    if (src == dst) {
    80205922:	01448963          	beq	s1,s4,80205934 <sys_rename+0xe0>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205926:	1004c783          	lbu	a5,256(s1)
    8020592a:	100a4703          	lbu	a4,256(s4)
    8020592e:	8ff9                	and	a5,a5,a4
    80205930:	8bc1                	andi	a5,a5,16
    80205932:	ebb9                	bnez	a5,80205988 <sys_rename+0x134>
    eunlock(src);
    80205934:	8526                	mv	a0,s1
    80205936:	00002097          	auipc	ra,0x2
    8020593a:	810080e7          	jalr	-2032(ra) # 80207146 <eunlock>
    eput(dst);
    8020593e:	8552                	mv	a0,s4
    80205940:	00002097          	auipc	ra,0x2
    80205944:	854080e7          	jalr	-1964(ra) # 80207194 <eput>
    80205948:	39813983          	ld	s3,920(sp)
    8020594c:	39013a03          	ld	s4,912(sp)
  if (pdst)
    80205950:	00090763          	beqz	s2,8020595e <sys_rename+0x10a>
    eput(pdst);
    80205954:	854a                	mv	a0,s2
    80205956:	00002097          	auipc	ra,0x2
    8020595a:	83e080e7          	jalr	-1986(ra) # 80207194 <eput>
  return -1;
    8020595e:	57fd                	li	a5,-1
  if (src)
    80205960:	14048563          	beqz	s1,80205aaa <sys_rename+0x256>
    eput(src);
    80205964:	8526                	mv	a0,s1
    80205966:	00002097          	auipc	ra,0x2
    8020596a:	82e080e7          	jalr	-2002(ra) # 80207194 <eput>
  return -1;
    8020596e:	57fd                	li	a5,-1
    80205970:	3a813483          	ld	s1,936(sp)
    80205974:	3a013903          	ld	s2,928(sp)
}
    80205978:	853e                	mv	a0,a5
    8020597a:	3b813083          	ld	ra,952(sp)
    8020597e:	3b013403          	ld	s0,944(sp)
    80205982:	3c010113          	addi	sp,sp,960
    80205986:	8082                	ret
      elock(dst);
    80205988:	8552                	mv	a0,s4
    8020598a:	00001097          	auipc	ra,0x1
    8020598e:	786080e7          	jalr	1926(ra) # 80207110 <elock>
  ep.valid = 0;
    80205992:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80205996:	c4c40693          	addi	a3,s0,-948
    8020599a:	04000613          	li	a2,64
    8020599e:	c5040593          	addi	a1,s0,-944
    802059a2:	8552                	mv	a0,s4
    802059a4:	00002097          	auipc	ra,0x2
    802059a8:	95a080e7          	jalr	-1702(ra) # 802072fe <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    802059ac:	57fd                	li	a5,-1
    802059ae:	0ef51063          	bne	a0,a5,80205a8e <sys_rename+0x23a>
      elock(pdst);
    802059b2:	854a                	mv	a0,s2
    802059b4:	00001097          	auipc	ra,0x1
    802059b8:	75c080e7          	jalr	1884(ra) # 80207110 <elock>
    eremove(dst);
    802059bc:	8552                	mv	a0,s4
    802059be:	00001097          	auipc	ra,0x1
    802059c2:	61e080e7          	jalr	1566(ra) # 80206fdc <eremove>
    eunlock(dst);
    802059c6:	8552                	mv	a0,s4
    802059c8:	00001097          	auipc	ra,0x1
    802059cc:	77e080e7          	jalr	1918(ra) # 80207146 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    802059d0:	0ff00613          	li	a2,255
    802059d4:	85ce                	mv	a1,s3
    802059d6:	8526                	mv	a0,s1
    802059d8:	ffffb097          	auipc	ra,0xffffb
    802059dc:	e0e080e7          	jalr	-498(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    802059e0:	dbc42603          	lw	a2,-580(s0)
    802059e4:	85a6                	mv	a1,s1
    802059e6:	854a                	mv	a0,s2
    802059e8:	00001097          	auipc	ra,0x1
    802059ec:	0f0080e7          	jalr	240(ra) # 80206ad8 <emake>
  if (src->parent != pdst) {
    802059f0:	1204b783          	ld	a5,288(s1)
    802059f4:	01278d63          	beq	a5,s2,80205a0e <sys_rename+0x1ba>
    eunlock(pdst);
    802059f8:	854a                	mv	a0,s2
    802059fa:	00001097          	auipc	ra,0x1
    802059fe:	74c080e7          	jalr	1868(ra) # 80207146 <eunlock>
    elock(src->parent);
    80205a02:	1204b503          	ld	a0,288(s1)
    80205a06:	00001097          	auipc	ra,0x1
    80205a0a:	70a080e7          	jalr	1802(ra) # 80207110 <elock>
  eremove(src);
    80205a0e:	8526                	mv	a0,s1
    80205a10:	00001097          	auipc	ra,0x1
    80205a14:	5cc080e7          	jalr	1484(ra) # 80206fdc <eremove>
  eunlock(src->parent);
    80205a18:	1204b503          	ld	a0,288(s1)
    80205a1c:	00001097          	auipc	ra,0x1
    80205a20:	72a080e7          	jalr	1834(ra) # 80207146 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205a24:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205a28:	854a                	mv	a0,s2
    80205a2a:	00001097          	auipc	ra,0x1
    80205a2e:	488080e7          	jalr	1160(ra) # 80206eb2 <edup>
    80205a32:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205a36:	dbc42783          	lw	a5,-580(s0)
    80205a3a:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205a3e:	4785                	li	a5,1
    80205a40:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205a44:	8526                	mv	a0,s1
    80205a46:	00001097          	auipc	ra,0x1
    80205a4a:	700080e7          	jalr	1792(ra) # 80207146 <eunlock>
  eput(psrc);
    80205a4e:	854e                	mv	a0,s3
    80205a50:	00001097          	auipc	ra,0x1
    80205a54:	744080e7          	jalr	1860(ra) # 80207194 <eput>
  if (dst) {
    80205a58:	000a0763          	beqz	s4,80205a66 <sys_rename+0x212>
    eput(dst);
    80205a5c:	8552                	mv	a0,s4
    80205a5e:	00001097          	auipc	ra,0x1
    80205a62:	736080e7          	jalr	1846(ra) # 80207194 <eput>
  eput(pdst);
    80205a66:	854a                	mv	a0,s2
    80205a68:	00001097          	auipc	ra,0x1
    80205a6c:	72c080e7          	jalr	1836(ra) # 80207194 <eput>
  eput(src);
    80205a70:	8526                	mv	a0,s1
    80205a72:	00001097          	auipc	ra,0x1
    80205a76:	722080e7          	jalr	1826(ra) # 80207194 <eput>
  return 0;
    80205a7a:	4781                	li	a5,0
    80205a7c:	3a813483          	ld	s1,936(sp)
    80205a80:	3a013903          	ld	s2,928(sp)
    80205a84:	39813983          	ld	s3,920(sp)
    80205a88:	39013a03          	ld	s4,912(sp)
    80205a8c:	b5f5                	j	80205978 <sys_rename+0x124>
        eunlock(dst);
    80205a8e:	8552                	mv	a0,s4
    80205a90:	00001097          	auipc	ra,0x1
    80205a94:	6b6080e7          	jalr	1718(ra) # 80207146 <eunlock>
        goto fail;
    80205a98:	bd71                	j	80205934 <sys_rename+0xe0>
    80205a9a:	39813983          	ld	s3,920(sp)
    80205a9e:	bd4d                	j	80205950 <sys_rename+0xfc>
    80205aa0:	39813983          	ld	s3,920(sp)
    80205aa4:	b575                	j	80205950 <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205aa6:	892a                	mv	s2,a0
  if (dst)
    80205aa8:	b565                	j	80205950 <sys_rename+0xfc>
    80205aaa:	3a813483          	ld	s1,936(sp)
    80205aae:	3a013903          	ld	s2,928(sp)
    80205ab2:	b5d9                	j	80205978 <sys_rename+0x124>

0000000080205ab4 <sys_shutdown>:
uint64 sys_shutdown() {
    80205ab4:	1141                	addi	sp,sp,-16
    80205ab6:	e422                	sd	s0,8(sp)
    80205ab8:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205aba:	4501                	li	a0,0
    80205abc:	4581                	li	a1,0
    80205abe:	4601                	li	a2,0
    80205ac0:	4681                	li	a3,0
    80205ac2:	48a1                	li	a7,8
    80205ac4:	00000073          	ecall
}
    80205ac8:	4501                	li	a0,0
    80205aca:	6422                	ld	s0,8(sp)
    80205acc:	0141                	addi	sp,sp,16
    80205ace:	8082                	ret

0000000080205ad0 <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80205ad0:	12050363          	beqz	a0,80205bf6 <get_path+0x126>
int get_path(char *path, int fd) {
    80205ad4:	dd010113          	addi	sp,sp,-560
    80205ad8:	22113423          	sd	ra,552(sp)
    80205adc:	22813023          	sd	s0,544(sp)
    80205ae0:	20913c23          	sd	s1,536(sp)
    80205ae4:	21213823          	sd	s2,528(sp)
    80205ae8:	1c00                	addi	s0,sp,560
    80205aea:	892a                	mv	s2,a0
    80205aec:	84ae                	mv	s1,a1
    if (path[0] == '/') return 0;
    80205aee:	00054783          	lbu	a5,0(a0)
    80205af2:	02f00713          	li	a4,47
    80205af6:	4501                	li	a0,0
    80205af8:	0ce78363          	beq	a5,a4,80205bbe <get_path+0xee>

    // 跳过 "./"
    if (path[0] == '.' && path[1] == '/') path += 2;
    80205afc:	02e00713          	li	a4,46
    80205b00:	0ce78a63          	beq	a5,a4,80205bd4 <get_path+0x104>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80205b04:	f9c00793          	li	a5,-100
    80205b08:	0cf48e63          	beq	s1,a5,80205be4 <get_path+0x114>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80205b0c:	0004879b          	sext.w	a5,s1
    80205b10:	473d                	li	a4,15
    80205b12:	0ef76463          	bltu	a4,a5,80205bfa <get_path+0x12a>
        struct file *f = myproc()->ofile[fd];
    80205b16:	ffffc097          	auipc	ra,0xffffc
    80205b1a:	0f2080e7          	jalr	242(ra) # 80201c08 <myproc>
    80205b1e:	04e9                	addi	s1,s1,26
    80205b20:	048e                	slli	s1,s1,0x3
    80205b22:	9526                	add	a0,a0,s1
    80205b24:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205b26:	cfe1                	beqz	a5,80205bfe <get_path+0x12e>
    80205b28:	6f88                	ld	a0,24(a5)
    80205b2a:	10054783          	lbu	a5,256(a0)
    80205b2e:	8bc1                	andi	a5,a5,16
    80205b30:	cbe9                	beqz	a5,80205c02 <get_path+0x132>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205b32:	10400613          	li	a2,260
    80205b36:	ed840593          	addi	a1,s0,-296
    80205b3a:	fffff097          	auipc	ra,0xfffff
    80205b3e:	304080e7          	jalr	772(ra) # 80204e3e <get_abspath>
    80205b42:	0c054263          	bltz	a0,80205c06 <get_path+0x136>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    80205b46:	10400613          	li	a2,260
    80205b4a:	ed840593          	addi	a1,s0,-296
    80205b4e:	dd040493          	addi	s1,s0,-560
    80205b52:	8526                	mv	a0,s1
    80205b54:	ffffb097          	auipc	ra,0xffffb
    80205b58:	d80080e7          	jalr	-640(ra) # 802008d4 <safestrcpy>
    int len = strlen(final);
    80205b5c:	8526                	mv	a0,s1
    80205b5e:	ffffb097          	auipc	ra,0xffffb
    80205b62:	da8080e7          	jalr	-600(ra) # 80200906 <strlen>
    if (len > 1) {
    80205b66:	4785                	li	a5,1
    80205b68:	08a7d563          	bge	a5,a0,80205bf2 <get_path+0x122>
        if (len + 1 >= sizeof(final)) return -1;
    80205b6c:	0015079b          	addiw	a5,a0,1
    80205b70:	0007871b          	sext.w	a4,a5
    80205b74:	10300693          	li	a3,259
    80205b78:	08e6e963          	bltu	a3,a4,80205c0a <get_path+0x13a>
        final[len++] = '/';
    80205b7c:	fe050793          	addi	a5,a0,-32
    80205b80:	97a2                	add	a5,a5,s0
    80205b82:	02f00693          	li	a3,47
    80205b86:	ded78823          	sb	a3,-528(a5)
        final[len] = '\0';
    80205b8a:	fe070793          	addi	a5,a4,-32
    80205b8e:	97a2                	add	a5,a5,s0
    80205b90:	de078823          	sb	zero,-528(a5)
    }
    safestrcpy(final + len, path, FAT32_MAX_PATH - len);
    80205b94:	10400613          	li	a2,260
    80205b98:	9e19                	subw	a2,a2,a4
    80205b9a:	85ca                	mv	a1,s2
    80205b9c:	dd040493          	addi	s1,s0,-560
    80205ba0:	00e48533          	add	a0,s1,a4
    80205ba4:	ffffb097          	auipc	ra,0xffffb
    80205ba8:	d30080e7          	jalr	-720(ra) # 802008d4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    80205bac:	10400613          	li	a2,260
    80205bb0:	85a6                	mv	a1,s1
    80205bb2:	854a                	mv	a0,s2
    80205bb4:	ffffb097          	auipc	ra,0xffffb
    80205bb8:	d20080e7          	jalr	-736(ra) # 802008d4 <safestrcpy>
    return 0;
    80205bbc:	4501                	li	a0,0
}
    80205bbe:	22813083          	ld	ra,552(sp)
    80205bc2:	22013403          	ld	s0,544(sp)
    80205bc6:	21813483          	ld	s1,536(sp)
    80205bca:	21013903          	ld	s2,528(sp)
    80205bce:	23010113          	addi	sp,sp,560
    80205bd2:	8082                	ret
    if (path[0] == '.' && path[1] == '/') path += 2;
    80205bd4:	00194703          	lbu	a4,1(s2)
    80205bd8:	02f00793          	li	a5,47
    80205bdc:	f2f714e3          	bne	a4,a5,80205b04 <get_path+0x34>
    80205be0:	0909                	addi	s2,s2,2
    80205be2:	b70d                	j	80205b04 <get_path+0x34>
        base_de = myproc()->cwd;
    80205be4:	ffffc097          	auipc	ra,0xffffc
    80205be8:	024080e7          	jalr	36(ra) # 80201c08 <myproc>
    80205bec:	15853503          	ld	a0,344(a0)
    80205bf0:	b789                	j	80205b32 <get_path+0x62>
    int len = strlen(final);
    80205bf2:	872a                	mv	a4,a0
    80205bf4:	b745                	j	80205b94 <get_path+0xc4>
    if (path == 0) return -1;
    80205bf6:	557d                	li	a0,-1
}
    80205bf8:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    80205bfa:	557d                	li	a0,-1
    80205bfc:	b7c9                	j	80205bbe <get_path+0xee>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205bfe:	557d                	li	a0,-1
    80205c00:	bf7d                	j	80205bbe <get_path+0xee>
    80205c02:	557d                	li	a0,-1
    80205c04:	bf6d                	j	80205bbe <get_path+0xee>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205c06:	557d                	li	a0,-1
    80205c08:	bf5d                	j	80205bbe <get_path+0xee>
        if (len + 1 >= sizeof(final)) return -1;
    80205c0a:	557d                	li	a0,-1
    80205c0c:	bf4d                	j	80205bbe <get_path+0xee>

0000000080205c0e <sys_openat>:

  uint64
sys_openat(void)
{
    80205c0e:	714d                	addi	sp,sp,-336
    80205c10:	e686                	sd	ra,328(sp)
    80205c12:	e2a2                	sd	s0,320(sp)
    80205c14:	fe26                	sd	s1,312(sp)
    80205c16:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80205c18:	ec440593          	addi	a1,s0,-316
    80205c1c:	4501                	li	a0,0
    80205c1e:	ffffd097          	auipc	ra,0xffffd
    80205c22:	6ee080e7          	jalr	1774(ra) # 8020330c <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    80205c26:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    80205c28:	10054163          	bltz	a0,80205d2a <sys_openat+0x11c>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205c2c:	10400613          	li	a2,260
    80205c30:	ec840593          	addi	a1,s0,-312
    80205c34:	4505                	li	a0,1
    80205c36:	ffffd097          	auipc	ra,0xffffd
    80205c3a:	75a080e7          	jalr	1882(ra) # 80203390 <argstr>
    if (argint(0, &dirfd) < 0 ||
    80205c3e:	0e054663          	bltz	a0,80205d2a <sys_openat+0x11c>
        argint(2, &flags) < 0 ||
    80205c42:	ec040593          	addi	a1,s0,-320
    80205c46:	4509                	li	a0,2
    80205c48:	ffffd097          	auipc	ra,0xffffd
    80205c4c:	6c4080e7          	jalr	1732(ra) # 8020330c <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    80205c50:	0c054d63          	bltz	a0,80205d2a <sys_openat+0x11c>
        argint(3, &mode) < 0)
    80205c54:	ebc40593          	addi	a1,s0,-324
    80205c58:	450d                	li	a0,3
    80205c5a:	ffffd097          	auipc	ra,0xffffd
    80205c5e:	6b2080e7          	jalr	1714(ra) # 8020330c <argint>
        argint(2, &flags) < 0 ||
    80205c62:	0c054463          	bltz	a0,80205d2a <sys_openat+0x11c>
    if (strlen(path) == 0)
    80205c66:	ec840513          	addi	a0,s0,-312
    80205c6a:	ffffb097          	auipc	ra,0xffffb
    80205c6e:	c9c080e7          	jalr	-868(ra) # 80200906 <strlen>
    80205c72:	cd45                	beqz	a0,80205d2a <sys_openat+0x11c>
        return -1;

    if (get_path(path, dirfd) < 0)
    80205c74:	ec442583          	lw	a1,-316(s0)
    80205c78:	ec840513          	addi	a0,s0,-312
    80205c7c:	00000097          	auipc	ra,0x0
    80205c80:	e54080e7          	jalr	-428(ra) # 80205ad0 <get_path>
    80205c84:	12054363          	bltz	a0,80205daa <sys_openat+0x19c>
    80205c88:	fa4a                	sd	s2,304(sp)
        return -1;

    if (flags & LINUX_O_CREAT) {
    80205c8a:	ec042783          	lw	a5,-320(s0)
    80205c8e:	0407f713          	andi	a4,a5,64
    80205c92:	c709                	beqz	a4,80205c9c <sys_openat+0x8e>
        flags |= O_CREATE; 
    80205c94:	2007e793          	ori	a5,a5,512
    80205c98:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    80205c9c:	ec042783          	lw	a5,-320(s0)
    80205ca0:	2007f793          	andi	a5,a5,512
    80205ca4:	cbc9                	beqz	a5,80205d36 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    80205ca6:	ebc42603          	lw	a2,-324(s0)
    80205caa:	4589                	li	a1,2
    80205cac:	ec840513          	addi	a0,s0,-312
    80205cb0:	fffff097          	auipc	ra,0xfffff
    80205cb4:	3f0080e7          	jalr	1008(ra) # 802050a0 <create>
    80205cb8:	892a                	mv	s2,a0
        if (ep == 0)
    80205cba:	c975                	beqz	a0,80205dae <sys_openat+0x1a0>
    80205cbc:	f64e                	sd	s3,296(sp)
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80205cbe:	ffffe097          	auipc	ra,0xffffe
    80205cc2:	4d0080e7          	jalr	1232(ra) # 8020418e <filealloc>
    80205cc6:	89aa                	mv	s3,a0
    80205cc8:	cd4d                	beqz	a0,80205d82 <sys_openat+0x174>
    80205cca:	fffff097          	auipc	ra,0xfffff
    80205cce:	132080e7          	jalr	306(ra) # 80204dfc <fdalloc>
    80205cd2:	84aa                	mv	s1,a0
    80205cd4:	0a054263          	bltz	a0,80205d78 <sys_openat+0x16a>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    80205cd8:	10094783          	lbu	a5,256(s2)
    80205cdc:	8bc1                	andi	a5,a5,16
    80205cde:	e791                	bnez	a5,80205cea <sys_openat+0xdc>
    80205ce0:	ec042783          	lw	a5,-320(s0)
    80205ce4:	4007f793          	andi	a5,a5,1024
    80205ce8:	ebdd                	bnez	a5,80205d9e <sys_openat+0x190>
        etrunc(ep);

    f->type = FD_ENTRY;
    80205cea:	4789                	li	a5,2
    80205cec:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    80205cf0:	ec042783          	lw	a5,-320(s0)
    80205cf4:	0047f693          	andi	a3,a5,4
    80205cf8:	4701                	li	a4,0
    80205cfa:	c299                	beqz	a3,80205d00 <sys_openat+0xf2>
    80205cfc:	10892703          	lw	a4,264(s2)
    80205d00:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    80205d04:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80205d08:	0017c713          	xori	a4,a5,1
    80205d0c:	8b05                	andi	a4,a4,1
    80205d0e:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    80205d12:	8b8d                	andi	a5,a5,3
    80205d14:	00f037b3          	snez	a5,a5
    80205d18:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    80205d1c:	854a                	mv	a0,s2
    80205d1e:	00001097          	auipc	ra,0x1
    80205d22:	428080e7          	jalr	1064(ra) # 80207146 <eunlock>
    return fd;
    80205d26:	7952                	ld	s2,304(sp)
    80205d28:	79b2                	ld	s3,296(sp)
}
    80205d2a:	8526                	mv	a0,s1
    80205d2c:	60b6                	ld	ra,328(sp)
    80205d2e:	6416                	ld	s0,320(sp)
    80205d30:	74f2                	ld	s1,312(sp)
    80205d32:	6171                	addi	sp,sp,336
    80205d34:	8082                	ret
        if ((ep = ename(path)) == 0)
    80205d36:	ec840513          	addi	a0,s0,-312
    80205d3a:	00002097          	auipc	ra,0x2
    80205d3e:	bfc080e7          	jalr	-1028(ra) # 80207936 <ename>
    80205d42:	892a                	mv	s2,a0
    80205d44:	c925                	beqz	a0,80205db4 <sys_openat+0x1a6>
        elock(ep);
    80205d46:	00001097          	auipc	ra,0x1
    80205d4a:	3ca080e7          	jalr	970(ra) # 80207110 <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    80205d4e:	10094783          	lbu	a5,256(s2)
    80205d52:	8bc1                	andi	a5,a5,16
    80205d54:	d7a5                	beqz	a5,80205cbc <sys_openat+0xae>
    80205d56:	ec042783          	lw	a5,-320(s0)
    80205d5a:	8b8d                	andi	a5,a5,3
    80205d5c:	d3a5                	beqz	a5,80205cbc <sys_openat+0xae>
            eunlock(ep);
    80205d5e:	854a                	mv	a0,s2
    80205d60:	00001097          	auipc	ra,0x1
    80205d64:	3e6080e7          	jalr	998(ra) # 80207146 <eunlock>
            eput(ep);
    80205d68:	854a                	mv	a0,s2
    80205d6a:	00001097          	auipc	ra,0x1
    80205d6e:	42a080e7          	jalr	1066(ra) # 80207194 <eput>
            return -1;
    80205d72:	54fd                	li	s1,-1
    80205d74:	7952                	ld	s2,304(sp)
    80205d76:	bf55                	j	80205d2a <sys_openat+0x11c>
        if (f) fileclose(f);
    80205d78:	854e                	mv	a0,s3
    80205d7a:	ffffe097          	auipc	ra,0xffffe
    80205d7e:	4d0080e7          	jalr	1232(ra) # 8020424a <fileclose>
        eunlock(ep);
    80205d82:	854a                	mv	a0,s2
    80205d84:	00001097          	auipc	ra,0x1
    80205d88:	3c2080e7          	jalr	962(ra) # 80207146 <eunlock>
        eput(ep);
    80205d8c:	854a                	mv	a0,s2
    80205d8e:	00001097          	auipc	ra,0x1
    80205d92:	406080e7          	jalr	1030(ra) # 80207194 <eput>
        return -1;
    80205d96:	54fd                	li	s1,-1
    80205d98:	7952                	ld	s2,304(sp)
    80205d9a:	79b2                	ld	s3,296(sp)
    80205d9c:	b779                	j	80205d2a <sys_openat+0x11c>
        etrunc(ep);
    80205d9e:	854a                	mv	a0,s2
    80205da0:	00001097          	auipc	ra,0x1
    80205da4:	306080e7          	jalr	774(ra) # 802070a6 <etrunc>
    80205da8:	b789                	j	80205cea <sys_openat+0xdc>
        return -1;
    80205daa:	54fd                	li	s1,-1
    80205dac:	bfbd                	j	80205d2a <sys_openat+0x11c>
            return -1;
    80205dae:	54fd                	li	s1,-1
    80205db0:	7952                	ld	s2,304(sp)
    80205db2:	bfa5                	j	80205d2a <sys_openat+0x11c>
            return -1;
    80205db4:	54fd                	li	s1,-1
    80205db6:	7952                	ld	s2,304(sp)
    80205db8:	bf8d                	j	80205d2a <sys_openat+0x11c>
    80205dba:	0000                	unimp
    80205dbc:	0000                	unimp
	...

0000000080205dc0 <kernelvec>:
    80205dc0:	7111                	addi	sp,sp,-256
    80205dc2:	e006                	sd	ra,0(sp)
    80205dc4:	e40a                	sd	sp,8(sp)
    80205dc6:	e80e                	sd	gp,16(sp)
    80205dc8:	ec12                	sd	tp,24(sp)
    80205dca:	f016                	sd	t0,32(sp)
    80205dcc:	f41a                	sd	t1,40(sp)
    80205dce:	f81e                	sd	t2,48(sp)
    80205dd0:	fc22                	sd	s0,56(sp)
    80205dd2:	e0a6                	sd	s1,64(sp)
    80205dd4:	e4aa                	sd	a0,72(sp)
    80205dd6:	e8ae                	sd	a1,80(sp)
    80205dd8:	ecb2                	sd	a2,88(sp)
    80205dda:	f0b6                	sd	a3,96(sp)
    80205ddc:	f4ba                	sd	a4,104(sp)
    80205dde:	f8be                	sd	a5,112(sp)
    80205de0:	fcc2                	sd	a6,120(sp)
    80205de2:	e146                	sd	a7,128(sp)
    80205de4:	e54a                	sd	s2,136(sp)
    80205de6:	e94e                	sd	s3,144(sp)
    80205de8:	ed52                	sd	s4,152(sp)
    80205dea:	f156                	sd	s5,160(sp)
    80205dec:	f55a                	sd	s6,168(sp)
    80205dee:	f95e                	sd	s7,176(sp)
    80205df0:	fd62                	sd	s8,184(sp)
    80205df2:	e1e6                	sd	s9,192(sp)
    80205df4:	e5ea                	sd	s10,200(sp)
    80205df6:	e9ee                	sd	s11,208(sp)
    80205df8:	edf2                	sd	t3,216(sp)
    80205dfa:	f1f6                	sd	t4,224(sp)
    80205dfc:	f5fa                	sd	t5,232(sp)
    80205dfe:	f9fe                	sd	t6,240(sp)
    80205e00:	88efd0ef          	jal	80202e8e <kerneltrap>
    80205e04:	6082                	ld	ra,0(sp)
    80205e06:	6122                	ld	sp,8(sp)
    80205e08:	61c2                	ld	gp,16(sp)
    80205e0a:	7282                	ld	t0,32(sp)
    80205e0c:	7322                	ld	t1,40(sp)
    80205e0e:	73c2                	ld	t2,48(sp)
    80205e10:	7462                	ld	s0,56(sp)
    80205e12:	6486                	ld	s1,64(sp)
    80205e14:	6526                	ld	a0,72(sp)
    80205e16:	65c6                	ld	a1,80(sp)
    80205e18:	6666                	ld	a2,88(sp)
    80205e1a:	7686                	ld	a3,96(sp)
    80205e1c:	7726                	ld	a4,104(sp)
    80205e1e:	77c6                	ld	a5,112(sp)
    80205e20:	7866                	ld	a6,120(sp)
    80205e22:	688a                	ld	a7,128(sp)
    80205e24:	692a                	ld	s2,136(sp)
    80205e26:	69ca                	ld	s3,144(sp)
    80205e28:	6a6a                	ld	s4,152(sp)
    80205e2a:	7a8a                	ld	s5,160(sp)
    80205e2c:	7b2a                	ld	s6,168(sp)
    80205e2e:	7bca                	ld	s7,176(sp)
    80205e30:	7c6a                	ld	s8,184(sp)
    80205e32:	6c8e                	ld	s9,192(sp)
    80205e34:	6d2e                	ld	s10,200(sp)
    80205e36:	6dce                	ld	s11,208(sp)
    80205e38:	6e6e                	ld	t3,216(sp)
    80205e3a:	7e8e                	ld	t4,224(sp)
    80205e3c:	7f2e                	ld	t5,232(sp)
    80205e3e:	7fce                	ld	t6,240(sp)
    80205e40:	6111                	addi	sp,sp,256
    80205e42:	10200073          	sret
	...

0000000080205e4e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    80205e4e:	1141                	addi	sp,sp,-16
    80205e50:	e406                	sd	ra,8(sp)
    80205e52:	e022                	sd	s0,0(sp)
    80205e54:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80205e56:	00005597          	auipc	a1,0x5
    80205e5a:	dd258593          	addi	a1,a1,-558 # 8020ac28 <etext+0xc28>
    80205e5e:	00027517          	auipc	a0,0x27
    80205e62:	baa50513          	addi	a0,a0,-1110 # 8022ca08 <tickslock>
    80205e66:	ffffb097          	auipc	ra,0xffffb
    80205e6a:	844080e7          	jalr	-1980(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    80205e6e:	60a2                	ld	ra,8(sp)
    80205e70:	6402                	ld	s0,0(sp)
    80205e72:	0141                	addi	sp,sp,16
    80205e74:	8082                	ret

0000000080205e76 <set_next_timeout>:

void
set_next_timeout() {
    80205e76:	1141                	addi	sp,sp,-16
    80205e78:	e422                	sd	s0,8(sp)
    80205e7a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    80205e7c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80205e80:	001dc7b7          	lui	a5,0x1dc
    80205e84:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80205e88:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    80205e8a:	4581                	li	a1,0
    80205e8c:	4601                	li	a2,0
    80205e8e:	4681                	li	a3,0
    80205e90:	4881                	li	a7,0
    80205e92:	00000073          	ecall
}
    80205e96:	6422                	ld	s0,8(sp)
    80205e98:	0141                	addi	sp,sp,16
    80205e9a:	8082                	ret

0000000080205e9c <timer_tick>:

void timer_tick() {
    80205e9c:	1101                	addi	sp,sp,-32
    80205e9e:	ec06                	sd	ra,24(sp)
    80205ea0:	e822                	sd	s0,16(sp)
    80205ea2:	e426                	sd	s1,8(sp)
    80205ea4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80205ea6:	00027497          	auipc	s1,0x27
    80205eaa:	b6248493          	addi	s1,s1,-1182 # 8022ca08 <tickslock>
    80205eae:	8526                	mv	a0,s1
    80205eb0:	ffffb097          	auipc	ra,0xffffb
    80205eb4:	83e080e7          	jalr	-1986(ra) # 802006ee <acquire>
    ticks++;
    80205eb8:	4c9c                	lw	a5,24(s1)
    80205eba:	2785                	addiw	a5,a5,1
    80205ebc:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    80205ebe:	00027517          	auipc	a0,0x27
    80205ec2:	b6250513          	addi	a0,a0,-1182 # 8022ca20 <ticks>
    80205ec6:	ffffc097          	auipc	ra,0xffffc
    80205eca:	7cc080e7          	jalr	1996(ra) # 80202692 <wakeup>
    release(&tickslock);
    80205ece:	8526                	mv	a0,s1
    80205ed0:	ffffb097          	auipc	ra,0xffffb
    80205ed4:	872080e7          	jalr	-1934(ra) # 80200742 <release>
    set_next_timeout();
    80205ed8:	00000097          	auipc	ra,0x0
    80205edc:	f9e080e7          	jalr	-98(ra) # 80205e76 <set_next_timeout>
}
    80205ee0:	60e2                	ld	ra,24(sp)
    80205ee2:	6442                	ld	s0,16(sp)
    80205ee4:	64a2                	ld	s1,8(sp)
    80205ee6:	6105                	addi	sp,sp,32
    80205ee8:	8082                	ret

0000000080205eea <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    80205eea:	1141                	addi	sp,sp,-16
    80205eec:	e406                	sd	ra,8(sp)
    80205eee:	e022                	sd	s0,0(sp)
    80205ef0:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80205ef2:	00002097          	auipc	ra,0x2
    80205ef6:	f9a080e7          	jalr	-102(ra) # 80207e8c <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    80205efa:	60a2                	ld	ra,8(sp)
    80205efc:	6402                	ld	s0,0(sp)
    80205efe:	0141                	addi	sp,sp,16
    80205f00:	8082                	ret

0000000080205f02 <disk_read>:

void disk_read(struct buf *b)
{
    80205f02:	1141                	addi	sp,sp,-16
    80205f04:	e406                	sd	ra,8(sp)
    80205f06:	e022                	sd	s0,0(sp)
    80205f08:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    80205f0a:	4581                	li	a1,0
    80205f0c:	00002097          	auipc	ra,0x2
    80205f10:	10e080e7          	jalr	270(ra) # 8020801a <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205f14:	60a2                	ld	ra,8(sp)
    80205f16:	6402                	ld	s0,0(sp)
    80205f18:	0141                	addi	sp,sp,16
    80205f1a:	8082                	ret

0000000080205f1c <disk_write>:

void disk_write(struct buf *b)
{
    80205f1c:	1141                	addi	sp,sp,-16
    80205f1e:	e406                	sd	ra,8(sp)
    80205f20:	e022                	sd	s0,0(sp)
    80205f22:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80205f24:	4585                	li	a1,1
    80205f26:	00002097          	auipc	ra,0x2
    80205f2a:	0f4080e7          	jalr	244(ra) # 8020801a <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    80205f2e:	60a2                	ld	ra,8(sp)
    80205f30:	6402                	ld	s0,0(sp)
    80205f32:	0141                	addi	sp,sp,16
    80205f34:	8082                	ret

0000000080205f36 <disk_intr>:

void disk_intr(void)
{
    80205f36:	1141                	addi	sp,sp,-16
    80205f38:	e406                	sd	ra,8(sp)
    80205f3a:	e022                	sd	s0,0(sp)
    80205f3c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    80205f3e:	00002097          	auipc	ra,0x2
    80205f42:	366080e7          	jalr	870(ra) # 802082a4 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80205f46:	60a2                	ld	ra,8(sp)
    80205f48:	6402                	ld	s0,0(sp)
    80205f4a:	0141                	addi	sp,sp,16
    80205f4c:	8082                	ret

0000000080205f4e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    80205f4e:	1101                	addi	sp,sp,-32
    80205f50:	ec06                	sd	ra,24(sp)
    80205f52:	e822                	sd	s0,16(sp)
    80205f54:	e426                	sd	s1,8(sp)
    80205f56:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80205f58:	100007b7          	lui	a5,0x10000
    80205f5c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    80205f5e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80205f60:	00a7ea63          	bltu	a5,a0,80205f74 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205f64:	00027797          	auipc	a5,0x27
    80205f68:	acc7a783          	lw	a5,-1332(a5) # 8022ca30 <fat+0x8>
    80205f6c:	2785                	addiw	a5,a5,1
        return 0;
    80205f6e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205f70:	00a7f863          	bgeu	a5,a0,80205f80 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80205f74:	8526                	mv	a0,s1
    80205f76:	60e2                	ld	ra,24(sp)
    80205f78:	6442                	ld	s0,16(sp)
    80205f7a:	64a2                	ld	s1,8(sp)
    80205f7c:	6105                	addi	sp,sp,32
    80205f7e:	8082                	ret
    80205f80:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205f82:	0025149b          	slliw	s1,a0,0x2
    80205f86:	00027917          	auipc	s2,0x27
    80205f8a:	aa290913          	addi	s2,s2,-1374 # 8022ca28 <fat>
    80205f8e:	01095783          	lhu	a5,16(s2)
    80205f92:	02f4d7bb          	divuw	a5,s1,a5
    80205f96:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    80205f9a:	9dbd                	addw	a1,a1,a5
    80205f9c:	4501                	li	a0,0
    80205f9e:	ffffe097          	auipc	ra,0xffffe
    80205fa2:	e2e080e7          	jalr	-466(ra) # 80203dcc <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80205fa6:	01095783          	lhu	a5,16(s2)
    80205faa:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    80205fae:	1482                	slli	s1,s1,0x20
    80205fb0:	9081                	srli	s1,s1,0x20
    80205fb2:	009507b3          	add	a5,a0,s1
    80205fb6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    80205fb8:	ffffe097          	auipc	ra,0xffffe
    80205fbc:	f40080e7          	jalr	-192(ra) # 80203ef8 <brelse>
    return next_clus;
    80205fc0:	6902                	ld	s2,0(sp)
    80205fc2:	bf4d                	j	80205f74 <read_fat+0x26>

0000000080205fc4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80205fc4:	711d                	addi	sp,sp,-96
    80205fc6:	ec86                	sd	ra,88(sp)
    80205fc8:	e8a2                	sd	s0,80(sp)
    80205fca:	e4a6                	sd	s1,72(sp)
    80205fcc:	e0ca                	sd	s2,64(sp)
    80205fce:	fc4e                	sd	s3,56(sp)
    80205fd0:	f852                	sd	s4,48(sp)
    80205fd2:	f456                	sd	s5,40(sp)
    80205fd4:	f05a                	sd	s6,32(sp)
    80205fd6:	ec5e                	sd	s7,24(sp)
    80205fd8:	e862                	sd	s8,16(sp)
    80205fda:	e466                	sd	s9,8(sp)
    80205fdc:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    80205fde:	00027797          	auipc	a5,0x27
    80205fe2:	a4a78793          	addi	a5,a5,-1462 # 8022ca28 <fat>
    80205fe6:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    80205fea:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205fee:	539c                	lw	a5,32(a5)
    80205ff0:	10078263          	beqz	a5,802060f4 <alloc_clus+0x130>
    80205ff4:	0029591b          	srliw	s2,s2,0x2
    80205ff8:	0009099b          	sext.w	s3,s2
    80205ffc:	4b01                	li	s6,0
        b = bread(dev, sec);
    80205ffe:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206002:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206004:	00027c97          	auipc	s9,0x27
    80206008:	a24c8c93          	addi	s9,s9,-1500 # 8022ca28 <fat>
    8020600c:	a0c9                	j	802060ce <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020600e:	10000737          	lui	a4,0x10000
    80206012:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80206014:	c398                	sw	a4,0(a5)
                bwrite(b);
    80206016:	8552                	mv	a0,s4
    80206018:	ffffe097          	auipc	ra,0xffffe
    8020601c:	ea4080e7          	jalr	-348(ra) # 80203ebc <bwrite>
                brelse(b);
    80206020:	8552                	mv	a0,s4
    80206022:	ffffe097          	auipc	ra,0xffffe
    80206026:	ed6080e7          	jalr	-298(ra) # 80203ef8 <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020602a:	0369093b          	mulw	s2,s2,s6
    8020602e:	0099093b          	addw	s2,s2,s1
    80206032:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206036:	00027717          	auipc	a4,0x27
    8020603a:	9f270713          	addi	a4,a4,-1550 # 8022ca28 <fat>
    8020603e:	01274783          	lbu	a5,18(a4)
    80206042:	ffe9099b          	addiw	s3,s2,-2
    80206046:	02f989bb          	mulw	s3,s3,a5
    8020604a:	4318                	lw	a4,0(a4)
    8020604c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206050:	c7b1                	beqz	a5,8020609c <alloc_clus+0xd8>
    80206052:	4901                	li	s2,0
    80206054:	00027a17          	auipc	s4,0x27
    80206058:	9d4a0a13          	addi	s4,s4,-1580 # 8022ca28 <fat>
        b = bread(0, sec++);
    8020605c:	013905bb          	addw	a1,s2,s3
    80206060:	4501                	li	a0,0
    80206062:	ffffe097          	auipc	ra,0xffffe
    80206066:	d6a080e7          	jalr	-662(ra) # 80203dcc <bread>
    8020606a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020606c:	20000613          	li	a2,512
    80206070:	4581                	li	a1,0
    80206072:	05850513          	addi	a0,a0,88
    80206076:	ffffa097          	auipc	ra,0xffffa
    8020607a:	714080e7          	jalr	1812(ra) # 8020078a <memset>
        bwrite(b);
    8020607e:	8526                	mv	a0,s1
    80206080:	ffffe097          	auipc	ra,0xffffe
    80206084:	e3c080e7          	jalr	-452(ra) # 80203ebc <bwrite>
        brelse(b);
    80206088:	8526                	mv	a0,s1
    8020608a:	ffffe097          	auipc	ra,0xffffe
    8020608e:	e6e080e7          	jalr	-402(ra) # 80203ef8 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206092:	2905                	addiw	s2,s2,1
    80206094:	012a4783          	lbu	a5,18(s4)
    80206098:	fcf942e3          	blt	s2,a5,8020605c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020609c:	8556                	mv	a0,s5
    8020609e:	60e6                	ld	ra,88(sp)
    802060a0:	6446                	ld	s0,80(sp)
    802060a2:	64a6                	ld	s1,72(sp)
    802060a4:	6906                	ld	s2,64(sp)
    802060a6:	79e2                	ld	s3,56(sp)
    802060a8:	7a42                	ld	s4,48(sp)
    802060aa:	7aa2                	ld	s5,40(sp)
    802060ac:	7b02                	ld	s6,32(sp)
    802060ae:	6be2                	ld	s7,24(sp)
    802060b0:	6c42                	ld	s8,16(sp)
    802060b2:	6ca2                	ld	s9,8(sp)
    802060b4:	6125                	addi	sp,sp,96
    802060b6:	8082                	ret
        brelse(b);
    802060b8:	8552                	mv	a0,s4
    802060ba:	ffffe097          	auipc	ra,0xffffe
    802060be:	e3e080e7          	jalr	-450(ra) # 80203ef8 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802060c2:	2b05                	addiw	s6,s6,1
    802060c4:	2b85                	addiw	s7,s7,1
    802060c6:	020ca783          	lw	a5,32(s9)
    802060ca:	02fb7563          	bgeu	s6,a5,802060f4 <alloc_clus+0x130>
        b = bread(dev, sec);
    802060ce:	85de                	mv	a1,s7
    802060d0:	8556                	mv	a0,s5
    802060d2:	ffffe097          	auipc	ra,0xffffe
    802060d6:	cfa080e7          	jalr	-774(ra) # 80203dcc <bread>
    802060da:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802060dc:	fc098ee3          	beqz	s3,802060b8 <alloc_clus+0xf4>
    802060e0:	05850793          	addi	a5,a0,88
    802060e4:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    802060e6:	4398                	lw	a4,0(a5)
    802060e8:	d31d                	beqz	a4,8020600e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802060ea:	2485                	addiw	s1,s1,1
    802060ec:	0791                	addi	a5,a5,4
    802060ee:	fe999ce3          	bne	s3,s1,802060e6 <alloc_clus+0x122>
    802060f2:	b7d9                	j	802060b8 <alloc_clus+0xf4>
    panic("no clusters");
    802060f4:	00005517          	auipc	a0,0x5
    802060f8:	b3c50513          	addi	a0,a0,-1220 # 8020ac30 <etext+0xc30>
    802060fc:	ffffa097          	auipc	ra,0xffffa
    80206100:	048080e7          	jalr	72(ra) # 80200144 <panic>

0000000080206104 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206104:	00027797          	auipc	a5,0x27
    80206108:	92c7a783          	lw	a5,-1748(a5) # 8022ca30 <fat+0x8>
    8020610c:	2785                	addiw	a5,a5,1
    8020610e:	06a7e963          	bltu	a5,a0,80206180 <write_fat+0x7c>
{
    80206112:	7179                	addi	sp,sp,-48
    80206114:	f406                	sd	ra,40(sp)
    80206116:	f022                	sd	s0,32(sp)
    80206118:	ec26                	sd	s1,24(sp)
    8020611a:	e84a                	sd	s2,16(sp)
    8020611c:	e44e                	sd	s3,8(sp)
    8020611e:	e052                	sd	s4,0(sp)
    80206120:	1800                	addi	s0,sp,48
    80206122:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206124:	0025149b          	slliw	s1,a0,0x2
    80206128:	00027a17          	auipc	s4,0x27
    8020612c:	900a0a13          	addi	s4,s4,-1792 # 8022ca28 <fat>
    80206130:	010a5783          	lhu	a5,16(s4)
    80206134:	02f4d7bb          	divuw	a5,s1,a5
    80206138:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020613c:	9dbd                	addw	a1,a1,a5
    8020613e:	4501                	li	a0,0
    80206140:	ffffe097          	auipc	ra,0xffffe
    80206144:	c8c080e7          	jalr	-884(ra) # 80203dcc <bread>
    80206148:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020614a:	010a5783          	lhu	a5,16(s4)
    8020614e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80206152:	1482                	slli	s1,s1,0x20
    80206154:	9081                	srli	s1,s1,0x20
    80206156:	94aa                	add	s1,s1,a0
    80206158:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020615c:	ffffe097          	auipc	ra,0xffffe
    80206160:	d60080e7          	jalr	-672(ra) # 80203ebc <bwrite>
    brelse(b);
    80206164:	854a                	mv	a0,s2
    80206166:	ffffe097          	auipc	ra,0xffffe
    8020616a:	d92080e7          	jalr	-622(ra) # 80203ef8 <brelse>
    return 0;
    8020616e:	4501                	li	a0,0
}
    80206170:	70a2                	ld	ra,40(sp)
    80206172:	7402                	ld	s0,32(sp)
    80206174:	64e2                	ld	s1,24(sp)
    80206176:	6942                	ld	s2,16(sp)
    80206178:	69a2                	ld	s3,8(sp)
    8020617a:	6a02                	ld	s4,0(sp)
    8020617c:	6145                	addi	sp,sp,48
    8020617e:	8082                	ret
        return -1;
    80206180:	557d                	li	a0,-1
}
    80206182:	8082                	ret

0000000080206184 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80206184:	715d                	addi	sp,sp,-80
    80206186:	e486                	sd	ra,72(sp)
    80206188:	e0a2                	sd	s0,64(sp)
    8020618a:	fc26                	sd	s1,56(sp)
    8020618c:	f84a                	sd	s2,48(sp)
    8020618e:	f44e                	sd	s3,40(sp)
    80206190:	f052                	sd	s4,32(sp)
    80206192:	e45e                	sd	s7,8(sp)
    80206194:	0880                	addi	s0,sp,80
    80206196:	84aa                	mv	s1,a0
    80206198:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    8020619a:	00027b97          	auipc	s7,0x27
    8020619e:	89abab83          	lw	s7,-1894(s7) # 8022ca34 <fat+0xc>
    802061a2:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802061a6:	11052703          	lw	a4,272(a0)
    802061aa:	07377b63          	bgeu	a4,s3,80206220 <reloc_clus+0x9c>
    802061ae:	ec56                	sd	s5,24(sp)
    802061b0:	e85a                	sd	s6,16(sp)
    802061b2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802061b4:	10000ab7          	lui	s5,0x10000
    802061b8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802061ba:	a81d                	j	802061f0 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802061bc:	1144c503          	lbu	a0,276(s1)
    802061c0:	00000097          	auipc	ra,0x0
    802061c4:	e04080e7          	jalr	-508(ra) # 80205fc4 <alloc_clus>
    802061c8:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802061cc:	85ca                	mv	a1,s2
    802061ce:	10c4a503          	lw	a0,268(s1)
    802061d2:	00000097          	auipc	ra,0x0
    802061d6:	f32080e7          	jalr	-206(ra) # 80206104 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    802061da:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    802061de:	1104a783          	lw	a5,272(s1)
    802061e2:	2785                	addiw	a5,a5,1
    802061e4:	0007871b          	sext.w	a4,a5
    802061e8:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    802061ec:	03377863          	bgeu	a4,s3,8020621c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    802061f0:	10c4a503          	lw	a0,268(s1)
    802061f4:	00000097          	auipc	ra,0x0
    802061f8:	d5a080e7          	jalr	-678(ra) # 80205f4e <read_fat>
    802061fc:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206200:	fd2adde3          	bge	s5,s2,802061da <reloc_clus+0x56>
            if (alloc) {
    80206204:	fa0b1ce3          	bnez	s6,802061bc <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80206208:	1044a783          	lw	a5,260(s1)
    8020620c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80206210:	1004a823          	sw	zero,272(s1)
                return -1;
    80206214:	557d                	li	a0,-1
    80206216:	6ae2                	ld	s5,24(sp)
    80206218:	6b42                	ld	s6,16(sp)
    8020621a:	a891                	j	8020626e <reloc_clus+0xea>
    8020621c:	6ae2                	ld	s5,24(sp)
    8020621e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80206220:	04e9f163          	bgeu	s3,a4,80206262 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80206224:	1044a783          	lw	a5,260(s1)
    80206228:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    8020622c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206230:	037a6963          	bltu	s4,s7,80206262 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80206234:	10000937          	lui	s2,0x10000
    80206238:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    8020623a:	10c4a503          	lw	a0,268(s1)
    8020623e:	00000097          	auipc	ra,0x0
    80206242:	d10080e7          	jalr	-752(ra) # 80205f4e <read_fat>
    80206246:	2501                	sext.w	a0,a0
    80206248:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    8020624c:	02a96a63          	bltu	s2,a0,80206280 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80206250:	1104a783          	lw	a5,272(s1)
    80206254:	2785                	addiw	a5,a5,1
    80206256:	0007871b          	sext.w	a4,a5
    8020625a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020625e:	fd376ee3          	bltu	a4,s3,8020623a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80206262:	00026797          	auipc	a5,0x26
    80206266:	7d27a783          	lw	a5,2002(a5) # 8022ca34 <fat+0xc>
    8020626a:	02fa753b          	remuw	a0,s4,a5
}
    8020626e:	60a6                	ld	ra,72(sp)
    80206270:	6406                	ld	s0,64(sp)
    80206272:	74e2                	ld	s1,56(sp)
    80206274:	7942                	ld	s2,48(sp)
    80206276:	79a2                	ld	s3,40(sp)
    80206278:	7a02                	ld	s4,32(sp)
    8020627a:	6ba2                	ld	s7,8(sp)
    8020627c:	6161                	addi	sp,sp,80
    8020627e:	8082                	ret
    80206280:	ec56                	sd	s5,24(sp)
    80206282:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80206284:	00005517          	auipc	a0,0x5
    80206288:	9bc50513          	addi	a0,a0,-1604 # 8020ac40 <etext+0xc40>
    8020628c:	ffffa097          	auipc	ra,0xffffa
    80206290:	eb8080e7          	jalr	-328(ra) # 80200144 <panic>

0000000080206294 <rw_clus>:
{
    80206294:	7119                	addi	sp,sp,-128
    80206296:	fc86                	sd	ra,120(sp)
    80206298:	f8a2                	sd	s0,112(sp)
    8020629a:	e0da                	sd	s6,64(sp)
    8020629c:	f862                	sd	s8,48(sp)
    8020629e:	0100                	addi	s0,sp,128
    802062a0:	f8c43423          	sd	a2,-120(s0)
    802062a4:	8b36                	mv	s6,a3
    802062a6:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    802062a8:	00f706bb          	addw	a3,a4,a5
    802062ac:	00026797          	auipc	a5,0x26
    802062b0:	7887a783          	lw	a5,1928(a5) # 8022ca34 <fat+0xc>
    802062b4:	04d7ea63          	bltu	a5,a3,80206308 <rw_clus+0x74>
    802062b8:	ecce                	sd	s3,88(sp)
    802062ba:	e8d2                	sd	s4,80(sp)
    802062bc:	e4d6                	sd	s5,72(sp)
    802062be:	f466                	sd	s9,40(sp)
    802062c0:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802062c2:	00026797          	auipc	a5,0x26
    802062c6:	76678793          	addi	a5,a5,1894 # 8022ca28 <fat>
    802062ca:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802062ce:	ffe5099b          	addiw	s3,a0,-2
    802062d2:	0127c603          	lbu	a2,18(a5)
    802062d6:	02c989bb          	mulw	s3,s3,a2
    802062da:	439c                	lw	a5,0(a5)
    802062dc:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802062e0:	02d757bb          	divuw	a5,a4,a3
    802062e4:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    802062e8:	02d7773b          	remuw	a4,a4,a3
    802062ec:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802062f0:	100c0763          	beqz	s8,802063fe <rw_clus+0x16a>
    802062f4:	f4a6                	sd	s1,104(sp)
    802062f6:	f0ca                	sd	s2,96(sp)
    802062f8:	fc5e                	sd	s7,56(sp)
    802062fa:	f06a                	sd	s10,32(sp)
    802062fc:	ec6e                	sd	s11,24(sp)
    802062fe:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206300:	20000d93          	li	s11,512
        if (bad == -1) {
    80206304:	5d7d                	li	s10,-1
    80206306:	a89d                	j	8020637c <rw_clus+0xe8>
    80206308:	f4a6                	sd	s1,104(sp)
    8020630a:	f0ca                	sd	s2,96(sp)
    8020630c:	ecce                	sd	s3,88(sp)
    8020630e:	e8d2                	sd	s4,80(sp)
    80206310:	e4d6                	sd	s5,72(sp)
    80206312:	fc5e                	sd	s7,56(sp)
    80206314:	f466                	sd	s9,40(sp)
    80206316:	f06a                	sd	s10,32(sp)
    80206318:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020631a:	00005517          	auipc	a0,0x5
    8020631e:	93650513          	addi	a0,a0,-1738 # 8020ac50 <etext+0xc50>
    80206322:	ffffa097          	auipc	ra,0xffffa
    80206326:	e22080e7          	jalr	-478(ra) # 80200144 <panic>
                bwrite(bp);
    8020632a:	854a                	mv	a0,s2
    8020632c:	ffffe097          	auipc	ra,0xffffe
    80206330:	b90080e7          	jalr	-1136(ra) # 80203ebc <bwrite>
        brelse(bp);
    80206334:	854a                	mv	a0,s2
    80206336:	ffffe097          	auipc	ra,0xffffe
    8020633a:	bc2080e7          	jalr	-1086(ra) # 80203ef8 <brelse>
        if (bad == -1) {
    8020633e:	a02d                	j	80206368 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80206340:	05890613          	addi	a2,s2,88
    80206344:	1682                	slli	a3,a3,0x20
    80206346:	9281                	srli	a3,a3,0x20
    80206348:	963a                	add	a2,a2,a4
    8020634a:	85da                	mv	a1,s6
    8020634c:	f8843503          	ld	a0,-120(s0)
    80206350:	ffffc097          	auipc	ra,0xffffc
    80206354:	41c080e7          	jalr	1052(ra) # 8020276c <either_copyout>
    80206358:	8baa                	mv	s7,a0
        brelse(bp);
    8020635a:	854a                	mv	a0,s2
    8020635c:	ffffe097          	auipc	ra,0xffffe
    80206360:	b9c080e7          	jalr	-1124(ra) # 80203ef8 <brelse>
        if (bad == -1) {
    80206364:	09ab8f63          	beq	s7,s10,80206402 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206368:	01448a3b          	addw	s4,s1,s4
    8020636c:	01548abb          	addw	s5,s1,s5
    80206370:	1482                	slli	s1,s1,0x20
    80206372:	9081                	srli	s1,s1,0x20
    80206374:	9b26                	add	s6,s6,s1
    80206376:	2985                	addiw	s3,s3,1
    80206378:	078a7d63          	bgeu	s4,s8,802063f2 <rw_clus+0x15e>
        bp = bread(0, sec);
    8020637c:	85ce                	mv	a1,s3
    8020637e:	4501                	li	a0,0
    80206380:	ffffe097          	auipc	ra,0xffffe
    80206384:	a4c080e7          	jalr	-1460(ra) # 80203dcc <bread>
    80206388:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020638a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    8020638e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206392:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80206396:	86be                	mv	a3,a5
    80206398:	2781                	sext.w	a5,a5
    8020639a:	0006059b          	sext.w	a1,a2
    8020639e:	00f5f363          	bgeu	a1,a5,802063a4 <rw_clus+0x110>
    802063a2:	86b2                	mv	a3,a2
    802063a4:	0006849b          	sext.w	s1,a3
        if (write) {
    802063a8:	f80c8ce3          	beqz	s9,80206340 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    802063ac:	05890513          	addi	a0,s2,88
    802063b0:	1682                	slli	a3,a3,0x20
    802063b2:	9281                	srli	a3,a3,0x20
    802063b4:	865a                	mv	a2,s6
    802063b6:	f8843583          	ld	a1,-120(s0)
    802063ba:	953a                	add	a0,a0,a4
    802063bc:	ffffc097          	auipc	ra,0xffffc
    802063c0:	3e6080e7          	jalr	998(ra) # 802027a2 <either_copyin>
    802063c4:	f7a513e3          	bne	a0,s10,8020632a <rw_clus+0x96>
        brelse(bp);
    802063c8:	854a                	mv	a0,s2
    802063ca:	ffffe097          	auipc	ra,0xffffe
    802063ce:	b2e080e7          	jalr	-1234(ra) # 80203ef8 <brelse>
    802063d2:	74a6                	ld	s1,104(sp)
    802063d4:	7906                	ld	s2,96(sp)
    802063d6:	7be2                	ld	s7,56(sp)
    802063d8:	7d02                	ld	s10,32(sp)
    802063da:	6de2                	ld	s11,24(sp)
}
    802063dc:	8552                	mv	a0,s4
    802063de:	69e6                	ld	s3,88(sp)
    802063e0:	6a46                	ld	s4,80(sp)
    802063e2:	6aa6                	ld	s5,72(sp)
    802063e4:	7ca2                	ld	s9,40(sp)
    802063e6:	70e6                	ld	ra,120(sp)
    802063e8:	7446                	ld	s0,112(sp)
    802063ea:	6b06                	ld	s6,64(sp)
    802063ec:	7c42                	ld	s8,48(sp)
    802063ee:	6109                	addi	sp,sp,128
    802063f0:	8082                	ret
    802063f2:	74a6                	ld	s1,104(sp)
    802063f4:	7906                	ld	s2,96(sp)
    802063f6:	7be2                	ld	s7,56(sp)
    802063f8:	7d02                	ld	s10,32(sp)
    802063fa:	6de2                	ld	s11,24(sp)
    802063fc:	b7c5                	j	802063dc <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802063fe:	8a62                	mv	s4,s8
    80206400:	bff1                	j	802063dc <rw_clus+0x148>
    80206402:	74a6                	ld	s1,104(sp)
    80206404:	7906                	ld	s2,96(sp)
    80206406:	7be2                	ld	s7,56(sp)
    80206408:	7d02                	ld	s10,32(sp)
    8020640a:	6de2                	ld	s11,24(sp)
    8020640c:	bfc1                	j	802063dc <rw_clus+0x148>

000000008020640e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    8020640e:	7139                	addi	sp,sp,-64
    80206410:	fc06                	sd	ra,56(sp)
    80206412:	f822                	sd	s0,48(sp)
    80206414:	f426                	sd	s1,40(sp)
    80206416:	e852                	sd	s4,16(sp)
    80206418:	e456                	sd	s5,8(sp)
    8020641a:	0080                	addi	s0,sp,64
    8020641c:	8a2a                	mv	s4,a0
    8020641e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206420:	00026517          	auipc	a0,0x26
    80206424:	79850513          	addi	a0,a0,1944 # 8022cbb8 <ecache>
    80206428:	ffffa097          	auipc	ra,0xffffa
    8020642c:	2c6080e7          	jalr	710(ra) # 802006ee <acquire>
    if (name) {
    80206430:	080a8163          	beqz	s5,802064b2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206434:	00026497          	auipc	s1,0x26
    80206438:	7444b483          	ld	s1,1860(s1) # 8022cb78 <root+0x128>
    8020643c:	00026797          	auipc	a5,0x26
    80206440:	61478793          	addi	a5,a5,1556 # 8022ca50 <root>
    80206444:	06f48763          	beq	s1,a5,802064b2 <eget+0xa4>
    80206448:	f04a                	sd	s2,32(sp)
    8020644a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    8020644c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    8020644e:	89be                	mv	s3,a5
    80206450:	a029                	j	8020645a <eget+0x4c>
    80206452:	1284b483          	ld	s1,296(s1)
    80206456:	05348c63          	beq	s1,s3,802064ae <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    8020645a:	11649783          	lh	a5,278(s1)
    8020645e:	ff279ae3          	bne	a5,s2,80206452 <eget+0x44>
    80206462:	1204b783          	ld	a5,288(s1)
    80206466:	ff4796e3          	bne	a5,s4,80206452 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    8020646a:	0ff00613          	li	a2,255
    8020646e:	85d6                	mv	a1,s5
    80206470:	8526                	mv	a0,s1
    80206472:	ffffa097          	auipc	ra,0xffffa
    80206476:	3f0080e7          	jalr	1008(ra) # 80200862 <strncmp>
    8020647a:	fd61                	bnez	a0,80206452 <eget+0x44>
                if (ep->ref++ == 0) {
    8020647c:	1184a783          	lw	a5,280(s1)
    80206480:	0017871b          	addiw	a4,a5,1
    80206484:	10e4ac23          	sw	a4,280(s1)
    80206488:	eb81                	bnez	a5,80206498 <eget+0x8a>
                    ep->parent->ref++;
    8020648a:	1204b703          	ld	a4,288(s1)
    8020648e:	11872783          	lw	a5,280(a4)
    80206492:	2785                	addiw	a5,a5,1
    80206494:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206498:	00026517          	auipc	a0,0x26
    8020649c:	72050513          	addi	a0,a0,1824 # 8022cbb8 <ecache>
    802064a0:	ffffa097          	auipc	ra,0xffffa
    802064a4:	2a2080e7          	jalr	674(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    802064a8:	7902                	ld	s2,32(sp)
    802064aa:	69e2                	ld	s3,24(sp)
    802064ac:	a0a5                	j	80206514 <eget+0x106>
    802064ae:	7902                	ld	s2,32(sp)
    802064b0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    802064b2:	00026497          	auipc	s1,0x26
    802064b6:	6ce4b483          	ld	s1,1742(s1) # 8022cb80 <root+0x130>
    802064ba:	00026797          	auipc	a5,0x26
    802064be:	59678793          	addi	a5,a5,1430 # 8022ca50 <root>
    802064c2:	00f48a63          	beq	s1,a5,802064d6 <eget+0xc8>
    802064c6:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    802064c8:	1184a783          	lw	a5,280(s1)
    802064cc:	cf99                	beqz	a5,802064ea <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    802064ce:	1304b483          	ld	s1,304(s1)
    802064d2:	fee49be3          	bne	s1,a4,802064c8 <eget+0xba>
    802064d6:	f04a                	sd	s2,32(sp)
    802064d8:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    802064da:	00004517          	auipc	a0,0x4
    802064de:	78e50513          	addi	a0,a0,1934 # 8020ac68 <etext+0xc68>
    802064e2:	ffffa097          	auipc	ra,0xffffa
    802064e6:	c62080e7          	jalr	-926(ra) # 80200144 <panic>
            ep->ref = 1;
    802064ea:	4785                	li	a5,1
    802064ec:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    802064f0:	114a4783          	lbu	a5,276(s4)
    802064f4:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    802064f8:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    802064fc:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206500:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206504:	00026517          	auipc	a0,0x26
    80206508:	6b450513          	addi	a0,a0,1716 # 8022cbb8 <ecache>
    8020650c:	ffffa097          	auipc	ra,0xffffa
    80206510:	236080e7          	jalr	566(ra) # 80200742 <release>
    return 0;
}
    80206514:	8526                	mv	a0,s1
    80206516:	70e2                	ld	ra,56(sp)
    80206518:	7442                	ld	s0,48(sp)
    8020651a:	74a2                	ld	s1,40(sp)
    8020651c:	6a42                	ld	s4,16(sp)
    8020651e:	6aa2                	ld	s5,8(sp)
    80206520:	6121                	addi	sp,sp,64
    80206522:	8082                	ret

0000000080206524 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206524:	7139                	addi	sp,sp,-64
    80206526:	fc06                	sd	ra,56(sp)
    80206528:	f822                	sd	s0,48(sp)
    8020652a:	f426                	sd	s1,40(sp)
    8020652c:	f04a                	sd	s2,32(sp)
    8020652e:	0080                	addi	s0,sp,64
    80206530:	84aa                	mv	s1,a0
    80206532:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206534:	00b5c703          	lbu	a4,11(a1)
    80206538:	47bd                	li	a5,15
    8020653a:	08f70463          	beq	a4,a5,802065c2 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    8020653e:	4635                	li	a2,13
    80206540:	4581                	li	a1,0
    80206542:	ffffa097          	auipc	ra,0xffffa
    80206546:	248080e7          	jalr	584(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020654a:	00094703          	lbu	a4,0(s2)
    8020654e:	02000793          	li	a5,32
    80206552:	0af70d63          	beq	a4,a5,8020660c <read_entry_name+0xe8>
    80206556:	4785                	li	a5,1
    80206558:	02000613          	li	a2,32
    8020655c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    8020655e:	00f486b3          	add	a3,s1,a5
    80206562:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206566:	0007869b          	sext.w	a3,a5
    8020656a:	00f90733          	add	a4,s2,a5
    8020656e:	00074703          	lbu	a4,0(a4)
    80206572:	00c70563          	beq	a4,a2,8020657c <read_entry_name+0x58>
    80206576:	0785                	addi	a5,a5,1
    80206578:	feb793e3          	bne	a5,a1,8020655e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    8020657c:	00894703          	lbu	a4,8(s2)
    80206580:	02000793          	li	a5,32
    80206584:	00f70963          	beq	a4,a5,80206596 <read_entry_name+0x72>
            buffer[i++] = '.';
    80206588:	00d487b3          	add	a5,s1,a3
    8020658c:	02e00713          	li	a4,46
    80206590:	00e78023          	sb	a4,0(a5)
    80206594:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206596:	00890793          	addi	a5,s2,8
    8020659a:	94b6                	add	s1,s1,a3
    8020659c:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    8020659e:	02000693          	li	a3,32
    802065a2:	0007c703          	lbu	a4,0(a5)
    802065a6:	00d70863          	beq	a4,a3,802065b6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    802065aa:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    802065ae:	0785                	addi	a5,a5,1
    802065b0:	0485                	addi	s1,s1,1
    802065b2:	ff2798e3          	bne	a5,s2,802065a2 <read_entry_name+0x7e>
        }
    }
}
    802065b6:	70e2                	ld	ra,56(sp)
    802065b8:	7442                	ld	s0,48(sp)
    802065ba:	74a2                	ld	s1,40(sp)
    802065bc:	7902                	ld	s2,32(sp)
    802065be:	6121                	addi	sp,sp,64
    802065c0:	8082                	ret
    802065c2:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    802065c4:	4629                	li	a2,10
    802065c6:	0585                	addi	a1,a1,1
    802065c8:	fc040993          	addi	s3,s0,-64
    802065cc:	854e                	mv	a0,s3
    802065ce:	ffffa097          	auipc	ra,0xffffa
    802065d2:	218080e7          	jalr	536(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    802065d6:	4615                	li	a2,5
    802065d8:	85ce                	mv	a1,s3
    802065da:	8526                	mv	a0,s1
    802065dc:	ffffa097          	auipc	ra,0xffffa
    802065e0:	386080e7          	jalr	902(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    802065e4:	4619                	li	a2,6
    802065e6:	00e90593          	addi	a1,s2,14
    802065ea:	00548513          	addi	a0,s1,5
    802065ee:	ffffa097          	auipc	ra,0xffffa
    802065f2:	374080e7          	jalr	884(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    802065f6:	4609                	li	a2,2
    802065f8:	01c90593          	addi	a1,s2,28
    802065fc:	00b48513          	addi	a0,s1,11
    80206600:	ffffa097          	auipc	ra,0xffffa
    80206604:	362080e7          	jalr	866(ra) # 80200962 <snstr>
    80206608:	69e2                	ld	s3,24(sp)
    8020660a:	b775                	j	802065b6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020660c:	4681                	li	a3,0
    8020660e:	b7bd                	j	8020657c <read_entry_name+0x58>

0000000080206610 <fat32_init>:
{
    80206610:	7139                	addi	sp,sp,-64
    80206612:	fc06                	sd	ra,56(sp)
    80206614:	f822                	sd	s0,48(sp)
    80206616:	f426                	sd	s1,40(sp)
    80206618:	f04a                	sd	s2,32(sp)
    8020661a:	ec4e                	sd	s3,24(sp)
    8020661c:	e852                	sd	s4,16(sp)
    8020661e:	e456                	sd	s5,8(sp)
    80206620:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206622:	4581                	li	a1,0
    80206624:	4501                	li	a0,0
    80206626:	ffffd097          	auipc	ra,0xffffd
    8020662a:	7a6080e7          	jalr	1958(ra) # 80203dcc <bread>
    8020662e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206630:	4615                	li	a2,5
    80206632:	00004597          	auipc	a1,0x4
    80206636:	65658593          	addi	a1,a1,1622 # 8020ac88 <etext+0xc88>
    8020663a:	0aa50513          	addi	a0,a0,170
    8020663e:	ffffa097          	auipc	ra,0xffffa
    80206642:	224080e7          	jalr	548(ra) # 80200862 <strncmp>
    80206646:	16051863          	bnez	a0,802067b6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    8020664a:	00026497          	auipc	s1,0x26
    8020664e:	3de48493          	addi	s1,s1,990 # 8022ca28 <fat>
    80206652:	4609                	li	a2,2
    80206654:	06390593          	addi	a1,s2,99
    80206658:	00026517          	auipc	a0,0x26
    8020665c:	3e050513          	addi	a0,a0,992 # 8022ca38 <fat+0x10>
    80206660:	ffffa097          	auipc	ra,0xffffa
    80206664:	186080e7          	jalr	390(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206668:	06594683          	lbu	a3,101(s2)
    8020666c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206670:	06695603          	lhu	a2,102(s2)
    80206674:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206678:	06894703          	lbu	a4,104(s2)
    8020667c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206680:	07492783          	lw	a5,116(s2)
    80206684:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206686:	07892783          	lw	a5,120(s2)
    8020668a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    8020668c:	07c92583          	lw	a1,124(s2)
    80206690:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206692:	08492503          	lw	a0,132(s2)
    80206696:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206698:	02b7073b          	mulw	a4,a4,a1
    8020669c:	9f31                	addw	a4,a4,a2
    8020669e:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    802066a0:	9f99                	subw	a5,a5,a4
    802066a2:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    802066a4:	02d7d7bb          	divuw	a5,a5,a3
    802066a8:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    802066aa:	0104d783          	lhu	a5,16(s1)
    802066ae:	02d787bb          	mulw	a5,a5,a3
    802066b2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    802066b4:	854a                	mv	a0,s2
    802066b6:	ffffe097          	auipc	ra,0xffffe
    802066ba:	842080e7          	jalr	-1982(ra) # 80203ef8 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    802066be:	0104d703          	lhu	a4,16(s1)
    802066c2:	20000793          	li	a5,512
    802066c6:	10f71063          	bne	a4,a5,802067c6 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    802066ca:	00004597          	auipc	a1,0x4
    802066ce:	5f658593          	addi	a1,a1,1526 # 8020acc0 <etext+0xcc0>
    802066d2:	00026517          	auipc	a0,0x26
    802066d6:	4e650513          	addi	a0,a0,1254 # 8022cbb8 <ecache>
    802066da:	ffffa097          	auipc	ra,0xffffa
    802066de:	fd0080e7          	jalr	-48(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    802066e2:	00026497          	auipc	s1,0x26
    802066e6:	34648493          	addi	s1,s1,838 # 8022ca28 <fat>
    802066ea:	00026917          	auipc	s2,0x26
    802066ee:	36690913          	addi	s2,s2,870 # 8022ca50 <root>
    802066f2:	16800613          	li	a2,360
    802066f6:	4581                	li	a1,0
    802066f8:	854a                	mv	a0,s2
    802066fa:	ffffa097          	auipc	ra,0xffffa
    802066fe:	090080e7          	jalr	144(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80206702:	00004597          	auipc	a1,0x4
    80206706:	5c658593          	addi	a1,a1,1478 # 8020acc8 <etext+0xcc8>
    8020670a:	00026517          	auipc	a0,0x26
    8020670e:	47e50513          	addi	a0,a0,1150 # 8022cb88 <root+0x138>
    80206712:	ffffe097          	auipc	ra,0xffffe
    80206716:	8fa080e7          	jalr	-1798(ra) # 8020400c <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    8020671a:	47d1                	li	a5,20
    8020671c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206720:	50dc                	lw	a5,36(s1)
    80206722:	12f4aa23          	sw	a5,308(s1)
    80206726:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    8020672a:	4785                	li	a5,1
    8020672c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206730:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206734:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206738:	00026497          	auipc	s1,0x26
    8020673c:	49848493          	addi	s1,s1,1176 # 8022cbd0 <ecache+0x18>
        de->next = root.next;
    80206740:	00026917          	auipc	s2,0x26
    80206744:	2e890913          	addi	s2,s2,744 # 8022ca28 <fat>
        de->prev = &root;
    80206748:	00026a97          	auipc	s5,0x26
    8020674c:	308a8a93          	addi	s5,s5,776 # 8022ca50 <root>
        initsleeplock(&de->lock, "entry");
    80206750:	00004a17          	auipc	s4,0x4
    80206754:	578a0a13          	addi	s4,s4,1400 # 8020acc8 <etext+0xcc8>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206758:	0002b997          	auipc	s3,0x2b
    8020675c:	ac898993          	addi	s3,s3,-1336 # 80231220 <cons>
        de->dev = 0;
    80206760:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206764:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206768:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    8020676c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206770:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206774:	15093783          	ld	a5,336(s2)
    80206778:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    8020677c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206780:	85d2                	mv	a1,s4
    80206782:	13848513          	addi	a0,s1,312
    80206786:	ffffe097          	auipc	ra,0xffffe
    8020678a:	886080e7          	jalr	-1914(ra) # 8020400c <initsleeplock>
        root.next->prev = de;
    8020678e:	15093783          	ld	a5,336(s2)
    80206792:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206796:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    8020679a:	16848493          	addi	s1,s1,360
    8020679e:	fd3491e3          	bne	s1,s3,80206760 <fat32_init+0x150>
}
    802067a2:	4501                	li	a0,0
    802067a4:	70e2                	ld	ra,56(sp)
    802067a6:	7442                	ld	s0,48(sp)
    802067a8:	74a2                	ld	s1,40(sp)
    802067aa:	7902                	ld	s2,32(sp)
    802067ac:	69e2                	ld	s3,24(sp)
    802067ae:	6a42                	ld	s4,16(sp)
    802067b0:	6aa2                	ld	s5,8(sp)
    802067b2:	6121                	addi	sp,sp,64
    802067b4:	8082                	ret
        panic("not FAT32 volume");
    802067b6:	00004517          	auipc	a0,0x4
    802067ba:	4da50513          	addi	a0,a0,1242 # 8020ac90 <etext+0xc90>
    802067be:	ffffa097          	auipc	ra,0xffffa
    802067c2:	986080e7          	jalr	-1658(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    802067c6:	00004517          	auipc	a0,0x4
    802067ca:	4e250513          	addi	a0,a0,1250 # 8020aca8 <etext+0xca8>
    802067ce:	ffffa097          	auipc	ra,0xffffa
    802067d2:	976080e7          	jalr	-1674(ra) # 80200144 <panic>

00000000802067d6 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    802067d6:	10852783          	lw	a5,264(a0)
    802067da:	10d7e363          	bltu	a5,a3,802068e0 <eread+0x10a>
{
    802067de:	711d                	addi	sp,sp,-96
    802067e0:	ec86                	sd	ra,88(sp)
    802067e2:	e8a2                	sd	s0,80(sp)
    802067e4:	e0ca                	sd	s2,64(sp)
    802067e6:	f852                	sd	s4,48(sp)
    802067e8:	f456                	sd	s5,40(sp)
    802067ea:	f05a                	sd	s6,32(sp)
    802067ec:	ec5e                	sd	s7,24(sp)
    802067ee:	1080                	addi	s0,sp,96
    802067f0:	8a2a                	mv	s4,a0
    802067f2:	8bae                	mv	s7,a1
    802067f4:	8ab2                	mv	s5,a2
    802067f6:	8936                	mv	s2,a3
    802067f8:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    802067fa:	9eb9                	addw	a3,a3,a4
        return 0;
    802067fc:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    802067fe:	0d26e363          	bltu	a3,s2,802068c4 <eread+0xee>
    80206802:	100a4703          	lbu	a4,256(s4)
    80206806:	8b41                	andi	a4,a4,16
    80206808:	ef55                	bnez	a4,802068c4 <eread+0xee>
    8020680a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    8020680c:	00d7f463          	bgeu	a5,a3,80206814 <eread+0x3e>
        n = entry->file_size - off;
    80206810:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206814:	10ca2703          	lw	a4,268(s4)
    80206818:	100007b7          	lui	a5,0x10000
    8020681c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    8020681e:	08e7e863          	bltu	a5,a4,802068ae <eread+0xd8>
    80206822:	080b0863          	beqz	s6,802068b2 <eread+0xdc>
    80206826:	e4a6                	sd	s1,72(sp)
    80206828:	e862                	sd	s8,16(sp)
    8020682a:	e466                	sd	s9,8(sp)
    8020682c:	e06a                	sd	s10,0(sp)
    8020682e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206830:	00026c97          	auipc	s9,0x26
    80206834:	1f8c8c93          	addi	s9,s9,504 # 8022ca28 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206838:	8c3e                	mv	s8,a5
    8020683a:	a82d                	j	80206874 <eread+0x9e>
        if (n - tot < m) {
    8020683c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80206840:	87ea                	mv	a5,s10
    80206842:	86d6                	mv	a3,s5
    80206844:	865e                	mv	a2,s7
    80206846:	4581                	li	a1,0
    80206848:	10ca2503          	lw	a0,268(s4)
    8020684c:	00000097          	auipc	ra,0x0
    80206850:	a48080e7          	jalr	-1464(ra) # 80206294 <rw_clus>
    80206854:	2501                	sext.w	a0,a0
    80206856:	06ad1063          	bne	s10,a0,802068b6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    8020685a:	013489bb          	addw	s3,s1,s3
    8020685e:	0124893b          	addw	s2,s1,s2
    80206862:	1482                	slli	s1,s1,0x20
    80206864:	9081                	srli	s1,s1,0x20
    80206866:	9aa6                	add	s5,s5,s1
    80206868:	10ca2783          	lw	a5,268(s4)
    8020686c:	06fc6563          	bltu	s8,a5,802068d6 <eread+0x100>
    80206870:	0369fa63          	bgeu	s3,s6,802068a4 <eread+0xce>
        reloc_clus(entry, off, 0);
    80206874:	4601                	li	a2,0
    80206876:	85ca                	mv	a1,s2
    80206878:	8552                	mv	a0,s4
    8020687a:	00000097          	auipc	ra,0x0
    8020687e:	90a080e7          	jalr	-1782(ra) # 80206184 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206882:	00cca683          	lw	a3,12(s9)
    80206886:	02d9763b          	remuw	a2,s2,a3
    8020688a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    8020688e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206892:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80206894:	84be                	mv	s1,a5
    80206896:	2781                	sext.w	a5,a5
    80206898:	0006861b          	sext.w	a2,a3
    8020689c:	faf670e3          	bgeu	a2,a5,8020683c <eread+0x66>
    802068a0:	84b6                	mv	s1,a3
    802068a2:	bf69                	j	8020683c <eread+0x66>
    802068a4:	64a6                	ld	s1,72(sp)
    802068a6:	6c42                	ld	s8,16(sp)
    802068a8:	6ca2                	ld	s9,8(sp)
    802068aa:	6d02                	ld	s10,0(sp)
    802068ac:	a809                	j	802068be <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    802068ae:	4981                	li	s3,0
    802068b0:	a039                	j	802068be <eread+0xe8>
    802068b2:	89da                	mv	s3,s6
    802068b4:	a029                	j	802068be <eread+0xe8>
    802068b6:	64a6                	ld	s1,72(sp)
    802068b8:	6c42                	ld	s8,16(sp)
    802068ba:	6ca2                	ld	s9,8(sp)
    802068bc:	6d02                	ld	s10,0(sp)
    return tot;
    802068be:	0009851b          	sext.w	a0,s3
    802068c2:	79e2                	ld	s3,56(sp)
}
    802068c4:	60e6                	ld	ra,88(sp)
    802068c6:	6446                	ld	s0,80(sp)
    802068c8:	6906                	ld	s2,64(sp)
    802068ca:	7a42                	ld	s4,48(sp)
    802068cc:	7aa2                	ld	s5,40(sp)
    802068ce:	7b02                	ld	s6,32(sp)
    802068d0:	6be2                	ld	s7,24(sp)
    802068d2:	6125                	addi	sp,sp,96
    802068d4:	8082                	ret
    802068d6:	64a6                	ld	s1,72(sp)
    802068d8:	6c42                	ld	s8,16(sp)
    802068da:	6ca2                	ld	s9,8(sp)
    802068dc:	6d02                	ld	s10,0(sp)
    802068de:	b7c5                	j	802068be <eread+0xe8>
        return 0;
    802068e0:	4501                	li	a0,0
}
    802068e2:	8082                	ret

00000000802068e4 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    802068e4:	10852783          	lw	a5,264(a0)
    802068e8:	12d7e063          	bltu	a5,a3,80206a08 <ewrite+0x124>
{
    802068ec:	711d                	addi	sp,sp,-96
    802068ee:	ec86                	sd	ra,88(sp)
    802068f0:	e8a2                	sd	s0,80(sp)
    802068f2:	e0ca                	sd	s2,64(sp)
    802068f4:	f852                	sd	s4,48(sp)
    802068f6:	f456                	sd	s5,40(sp)
    802068f8:	f05a                	sd	s6,32(sp)
    802068fa:	ec5e                	sd	s7,24(sp)
    802068fc:	1080                	addi	s0,sp,96
    802068fe:	8aaa                	mv	s5,a0
    80206900:	8bae                	mv	s7,a1
    80206902:	8a32                	mv	s4,a2
    80206904:	8936                	mv	s2,a3
    80206906:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206908:	00e687bb          	addw	a5,a3,a4
    8020690c:	10d7e063          	bltu	a5,a3,80206a0c <ewrite+0x128>
    80206910:	02069793          	slli	a5,a3,0x20
    80206914:	9381                	srli	a5,a5,0x20
    80206916:	1702                	slli	a4,a4,0x20
    80206918:	9301                	srli	a4,a4,0x20
    8020691a:	97ba                	add	a5,a5,a4
    8020691c:	577d                	li	a4,-1
    8020691e:	9301                	srli	a4,a4,0x20
    80206920:	0ef76863          	bltu	a4,a5,80206a10 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80206924:	10054783          	lbu	a5,256(a0)
    80206928:	8b85                	andi	a5,a5,1
    8020692a:	e7ed                	bnez	a5,80206a14 <ewrite+0x130>
    8020692c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    8020692e:	10452783          	lw	a5,260(a0)
    80206932:	cf81                	beqz	a5,8020694a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206934:	0a0b0963          	beqz	s6,802069e6 <ewrite+0x102>
    80206938:	e4a6                	sd	s1,72(sp)
    8020693a:	e862                	sd	s8,16(sp)
    8020693c:	e466                	sd	s9,8(sp)
    8020693e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206940:	00026c17          	auipc	s8,0x26
    80206944:	0e8c0c13          	addi	s8,s8,232 # 8022ca28 <fat>
    80206948:	a891                	j	8020699c <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    8020694a:	11454503          	lbu	a0,276(a0)
    8020694e:	fffff097          	auipc	ra,0xfffff
    80206952:	676080e7          	jalr	1654(ra) # 80205fc4 <alloc_clus>
    80206956:	2501                	sext.w	a0,a0
    80206958:	10aaa223          	sw	a0,260(s5)
    8020695c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80206960:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80206964:	4785                	li	a5,1
    80206966:	10fa8aa3          	sb	a5,277(s5)
    8020696a:	b7e9                	j	80206934 <ewrite+0x50>
        if (n - tot < m) {
    8020696c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80206970:	87e6                	mv	a5,s9
    80206972:	86d2                	mv	a3,s4
    80206974:	865e                	mv	a2,s7
    80206976:	4585                	li	a1,1
    80206978:	10caa503          	lw	a0,268(s5)
    8020697c:	00000097          	auipc	ra,0x0
    80206980:	918080e7          	jalr	-1768(ra) # 80206294 <rw_clus>
    80206984:	2501                	sext.w	a0,a0
    80206986:	04ac9363          	bne	s9,a0,802069cc <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    8020698a:	013489bb          	addw	s3,s1,s3
    8020698e:	0124893b          	addw	s2,s1,s2
    80206992:	1482                	slli	s1,s1,0x20
    80206994:	9081                	srli	s1,s1,0x20
    80206996:	9a26                	add	s4,s4,s1
    80206998:	0369fa63          	bgeu	s3,s6,802069cc <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    8020699c:	4605                	li	a2,1
    8020699e:	85ca                	mv	a1,s2
    802069a0:	8556                	mv	a0,s5
    802069a2:	fffff097          	auipc	ra,0xfffff
    802069a6:	7e2080e7          	jalr	2018(ra) # 80206184 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802069aa:	00cc2683          	lw	a3,12(s8)
    802069ae:	02d9763b          	remuw	a2,s2,a3
    802069b2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    802069b6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802069ba:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    802069bc:	84be                	mv	s1,a5
    802069be:	2781                	sext.w	a5,a5
    802069c0:	0006861b          	sext.w	a2,a3
    802069c4:	faf674e3          	bgeu	a2,a5,8020696c <ewrite+0x88>
    802069c8:	84b6                	mv	s1,a3
    802069ca:	b74d                	j	8020696c <ewrite+0x88>
        if(off > entry->file_size) {
    802069cc:	108aa783          	lw	a5,264(s5)
    802069d0:	0127fd63          	bgeu	a5,s2,802069ea <ewrite+0x106>
            entry->file_size = off;
    802069d4:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    802069d8:	4785                	li	a5,1
    802069da:	10fa8aa3          	sb	a5,277(s5)
    802069de:	64a6                	ld	s1,72(sp)
    802069e0:	6c42                	ld	s8,16(sp)
    802069e2:	6ca2                	ld	s9,8(sp)
    802069e4:	a031                	j	802069f0 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    802069e6:	89da                	mv	s3,s6
    802069e8:	a021                	j	802069f0 <ewrite+0x10c>
    802069ea:	64a6                	ld	s1,72(sp)
    802069ec:	6c42                	ld	s8,16(sp)
    802069ee:	6ca2                	ld	s9,8(sp)
    return tot;
    802069f0:	0009851b          	sext.w	a0,s3
    802069f4:	79e2                	ld	s3,56(sp)
}
    802069f6:	60e6                	ld	ra,88(sp)
    802069f8:	6446                	ld	s0,80(sp)
    802069fa:	6906                	ld	s2,64(sp)
    802069fc:	7a42                	ld	s4,48(sp)
    802069fe:	7aa2                	ld	s5,40(sp)
    80206a00:	7b02                	ld	s6,32(sp)
    80206a02:	6be2                	ld	s7,24(sp)
    80206a04:	6125                	addi	sp,sp,96
    80206a06:	8082                	ret
        return -1;
    80206a08:	557d                	li	a0,-1
}
    80206a0a:	8082                	ret
        return -1;
    80206a0c:	557d                	li	a0,-1
    80206a0e:	b7e5                	j	802069f6 <ewrite+0x112>
    80206a10:	557d                	li	a0,-1
    80206a12:	b7d5                	j	802069f6 <ewrite+0x112>
    80206a14:	557d                	li	a0,-1
    80206a16:	b7c5                	j	802069f6 <ewrite+0x112>

0000000080206a18 <formatname>:
{
    80206a18:	7179                	addi	sp,sp,-48
    80206a1a:	f406                	sd	ra,40(sp)
    80206a1c:	f022                	sd	s0,32(sp)
    80206a1e:	ec26                	sd	s1,24(sp)
    80206a20:	e84a                	sd	s2,16(sp)
    80206a22:	1800                	addi	s0,sp,48
    80206a24:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80206a26:	02000793          	li	a5,32
    80206a2a:	02e00713          	li	a4,46
    80206a2e:	a011                	j	80206a32 <formatname+0x1a>
    80206a30:	0485                	addi	s1,s1,1
    80206a32:	0004c583          	lbu	a1,0(s1)
    80206a36:	fef58de3          	beq	a1,a5,80206a30 <formatname+0x18>
    80206a3a:	fee58be3          	beq	a1,a4,80206a30 <formatname+0x18>
    for (p = name; *p; p++) {
    80206a3e:	c5a9                	beqz	a1,80206a88 <formatname+0x70>
    80206a40:	e44e                	sd	s3,8(sp)
    80206a42:	e052                	sd	s4,0(sp)
    80206a44:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80206a46:	49fd                	li	s3,31
    80206a48:	0000aa17          	auipc	s4,0xa
    80206a4c:	410a0a13          	addi	s4,s4,1040 # 80210e58 <illegal.1>
    80206a50:	04b9f063          	bgeu	s3,a1,80206a90 <formatname+0x78>
    80206a54:	8552                	mv	a0,s4
    80206a56:	ffffa097          	auipc	ra,0xffffa
    80206a5a:	f8a080e7          	jalr	-118(ra) # 802009e0 <strchr>
    80206a5e:	e131                	bnez	a0,80206aa2 <formatname+0x8a>
    for (p = name; *p; p++) {
    80206a60:	0905                	addi	s2,s2,1
    80206a62:	00094583          	lbu	a1,0(s2)
    80206a66:	f5ed                	bnez	a1,80206a50 <formatname+0x38>
    80206a68:	69a2                	ld	s3,8(sp)
    80206a6a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    80206a6c:	02000713          	li	a4,32
    80206a70:	86ca                	mv	a3,s2
    while (p-- > name) {
    80206a72:	0124fd63          	bgeu	s1,s2,80206a8c <formatname+0x74>
        if (*p != ' ') {
    80206a76:	197d                	addi	s2,s2,-1
    80206a78:	00094783          	lbu	a5,0(s2)
    80206a7c:	fee78ae3          	beq	a5,a4,80206a70 <formatname+0x58>
            p[1] = '\0';
    80206a80:	00068023          	sb	zero,0(a3)
    return name;
    80206a84:	8526                	mv	a0,s1
            break;
    80206a86:	a801                	j	80206a96 <formatname+0x7e>
    for (p = name; *p; p++) {
    80206a88:	8926                	mv	s2,s1
    80206a8a:	b7cd                	j	80206a6c <formatname+0x54>
    return name;
    80206a8c:	8526                	mv	a0,s1
    80206a8e:	a021                	j	80206a96 <formatname+0x7e>
            return 0;
    80206a90:	4501                	li	a0,0
    80206a92:	69a2                	ld	s3,8(sp)
    80206a94:	6a02                	ld	s4,0(sp)
}
    80206a96:	70a2                	ld	ra,40(sp)
    80206a98:	7402                	ld	s0,32(sp)
    80206a9a:	64e2                	ld	s1,24(sp)
    80206a9c:	6942                	ld	s2,16(sp)
    80206a9e:	6145                	addi	sp,sp,48
    80206aa0:	8082                	ret
            return 0;
    80206aa2:	4501                	li	a0,0
    80206aa4:	69a2                	ld	s3,8(sp)
    80206aa6:	6a02                	ld	s4,0(sp)
    80206aa8:	b7fd                	j	80206a96 <formatname+0x7e>

0000000080206aaa <cal_checksum>:
{
    80206aaa:	1141                	addi	sp,sp,-16
    80206aac:	e422                	sd	s0,8(sp)
    80206aae:	0800                	addi	s0,sp,16
    80206ab0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80206ab2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80206ab6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80206ab8:	0015579b          	srliw	a5,a0,0x1
    80206abc:	0075151b          	slliw	a0,a0,0x7
    80206ac0:	8fc9                	or	a5,a5,a0
    80206ac2:	0705                	addi	a4,a4,1
    80206ac4:	fff74683          	lbu	a3,-1(a4)
    80206ac8:	97b6                	add	a5,a5,a3
    80206aca:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80206ace:	fee615e3          	bne	a2,a4,80206ab8 <cal_checksum+0xe>
}
    80206ad2:	6422                	ld	s0,8(sp)
    80206ad4:	0141                	addi	sp,sp,16
    80206ad6:	8082                	ret

0000000080206ad8 <emake>:
{
    80206ad8:	7131                	addi	sp,sp,-192
    80206ada:	fd06                	sd	ra,184(sp)
    80206adc:	f922                	sd	s0,176(sp)
    80206ade:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206ae0:	10054783          	lbu	a5,256(a0)
    80206ae4:	8bc1                	andi	a5,a5,16
    80206ae6:	cfc9                	beqz	a5,80206b80 <emake+0xa8>
    80206ae8:	e952                	sd	s4,144(sp)
    80206aea:	f8e2                	sd	s8,112(sp)
    80206aec:	f4e6                	sd	s9,104(sp)
    80206aee:	8a2a                	mv	s4,a0
    80206af0:	8cae                	mv	s9,a1
    80206af2:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80206af4:	01f67793          	andi	a5,a2,31
    80206af8:	e7dd                	bnez	a5,80206ba6 <emake+0xce>
    memset(&de, 0, sizeof(de));
    80206afa:	02000613          	li	a2,32
    80206afe:	4581                	li	a1,0
    80206b00:	f7040513          	addi	a0,s0,-144
    80206b04:	ffffa097          	auipc	ra,0xffffa
    80206b08:	c86080e7          	jalr	-890(ra) # 8020078a <memset>
    if (off <= 32) {
    80206b0c:	02000793          	li	a5,32
    80206b10:	0d87e763          	bltu	a5,s8,80206bde <emake+0x106>
        if (off == 0) {
    80206b14:	0a0c1963          	bnez	s8,80206bc6 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80206b18:	462d                	li	a2,11
    80206b1a:	00004597          	auipc	a1,0x4
    80206b1e:	1de58593          	addi	a1,a1,478 # 8020acf8 <etext+0xcf8>
    80206b22:	f7040513          	addi	a0,s0,-144
    80206b26:	ffffa097          	auipc	ra,0xffffa
    80206b2a:	d72080e7          	jalr	-654(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    80206b2e:	47c1                	li	a5,16
    80206b30:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80206b34:	104ca783          	lw	a5,260(s9)
    80206b38:	0107d71b          	srliw	a4,a5,0x10
    80206b3c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80206b40:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80206b44:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206b48:	4605                	li	a2,1
    80206b4a:	85e2                	mv	a1,s8
    80206b4c:	8552                	mv	a0,s4
    80206b4e:	fffff097          	auipc	ra,0xfffff
    80206b52:	636080e7          	jalr	1590(ra) # 80206184 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206b56:	02000793          	li	a5,32
    80206b5a:	0005071b          	sext.w	a4,a0
    80206b5e:	f7040693          	addi	a3,s0,-144
    80206b62:	4601                	li	a2,0
    80206b64:	4585                	li	a1,1
    80206b66:	10ca2503          	lw	a0,268(s4)
    80206b6a:	fffff097          	auipc	ra,0xfffff
    80206b6e:	72a080e7          	jalr	1834(ra) # 80206294 <rw_clus>
    80206b72:	6a4a                	ld	s4,144(sp)
    80206b74:	7c46                	ld	s8,112(sp)
    80206b76:	7ca6                	ld	s9,104(sp)
}
    80206b78:	70ea                	ld	ra,184(sp)
    80206b7a:	744a                	ld	s0,176(sp)
    80206b7c:	6129                	addi	sp,sp,192
    80206b7e:	8082                	ret
    80206b80:	f526                	sd	s1,168(sp)
    80206b82:	f14a                	sd	s2,160(sp)
    80206b84:	ed4e                	sd	s3,152(sp)
    80206b86:	e952                	sd	s4,144(sp)
    80206b88:	e556                	sd	s5,136(sp)
    80206b8a:	e15a                	sd	s6,128(sp)
    80206b8c:	fcde                	sd	s7,120(sp)
    80206b8e:	f8e2                	sd	s8,112(sp)
    80206b90:	f4e6                	sd	s9,104(sp)
    80206b92:	f0ea                	sd	s10,96(sp)
    80206b94:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80206b96:	00004517          	auipc	a0,0x4
    80206b9a:	13a50513          	addi	a0,a0,314 # 8020acd0 <etext+0xcd0>
    80206b9e:	ffff9097          	auipc	ra,0xffff9
    80206ba2:	5a6080e7          	jalr	1446(ra) # 80200144 <panic>
    80206ba6:	f526                	sd	s1,168(sp)
    80206ba8:	f14a                	sd	s2,160(sp)
    80206baa:	ed4e                	sd	s3,152(sp)
    80206bac:	e556                	sd	s5,136(sp)
    80206bae:	e15a                	sd	s6,128(sp)
    80206bb0:	fcde                	sd	s7,120(sp)
    80206bb2:	f0ea                	sd	s10,96(sp)
    80206bb4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80206bb6:	00004517          	auipc	a0,0x4
    80206bba:	12a50513          	addi	a0,a0,298 # 8020ace0 <etext+0xce0>
    80206bbe:	ffff9097          	auipc	ra,0xffff9
    80206bc2:	586080e7          	jalr	1414(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80206bc6:	462d                	li	a2,11
    80206bc8:	00004597          	auipc	a1,0x4
    80206bcc:	14058593          	addi	a1,a1,320 # 8020ad08 <etext+0xd08>
    80206bd0:	f7040513          	addi	a0,s0,-144
    80206bd4:	ffffa097          	auipc	ra,0xffffa
    80206bd8:	cc4080e7          	jalr	-828(ra) # 80200898 <strncpy>
    80206bdc:	bf89                	j	80206b2e <emake+0x56>
    80206bde:	f526                	sd	s1,168(sp)
    80206be0:	f14a                	sd	s2,160(sp)
    80206be2:	ed4e                	sd	s3,152(sp)
    80206be4:	e556                	sd	s5,136(sp)
    80206be6:	e15a                	sd	s6,128(sp)
    80206be8:	fcde                	sd	s7,120(sp)
    80206bea:	f0ea                	sd	s10,96(sp)
    80206bec:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    80206bee:	84e6                	mv	s1,s9
    80206bf0:	8566                	mv	a0,s9
    80206bf2:	ffffa097          	auipc	ra,0xffffa
    80206bf6:	d14080e7          	jalr	-748(ra) # 80200906 <strlen>
    80206bfa:	f4a43c23          	sd	a0,-168(s0)
    80206bfe:	00c5071b          	addiw	a4,a0,12
    80206c02:	47b5                	li	a5,13
    80206c04:	02f747bb          	divw	a5,a4,a5
    80206c08:	f4f42823          	sw	a5,-176(s0)
    80206c0c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80206c10:	4631                	li	a2,12
    80206c12:	4581                	li	a1,0
    80206c14:	f6040513          	addi	a0,s0,-160
    80206c18:	ffffa097          	auipc	ra,0xffffa
    80206c1c:	b72080e7          	jalr	-1166(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206c20:	8566                	mv	a0,s9
    80206c22:	ffffa097          	auipc	ra,0xffffa
    80206c26:	ce4080e7          	jalr	-796(ra) # 80200906 <strlen>
    80206c2a:	fff5079b          	addiw	a5,a0,-1
    80206c2e:	0207cd63          	bltz	a5,80206c68 <emake+0x190>
    80206c32:	97e6                	add	a5,a5,s9
    80206c34:	ffec8693          	addi	a3,s9,-2
    80206c38:	96aa                	add	a3,a3,a0
    80206c3a:	fff5071b          	addiw	a4,a0,-1
    80206c3e:	1702                	slli	a4,a4,0x20
    80206c40:	9301                	srli	a4,a4,0x20
    80206c42:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80206c44:	02e00613          	li	a2,46
    80206c48:	89be                	mv	s3,a5
    80206c4a:	0007c703          	lbu	a4,0(a5)
    80206c4e:	00c70663          	beq	a4,a2,80206c5a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80206c52:	17fd                	addi	a5,a5,-1
    80206c54:	fed79ae3          	bne	a5,a3,80206c48 <emake+0x170>
    char c, *p = name;
    80206c58:	89e6                	mv	s3,s9
                c = '_';
    80206c5a:	4901                	li	s2,0
        if (i == 8 && p) {
    80206c5c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    80206c5e:	02000b93          	li	s7,32
        if (c == '.') {
    80206c62:	02e00d93          	li	s11,46
    80206c66:	a8e5                	j	80206d5e <emake+0x286>
    char c, *p = name;
    80206c68:	89e6                	mv	s3,s9
    80206c6a:	bfc5                	j	80206c5a <emake+0x182>
        if (i == 8 && p) {
    80206c6c:	10098063          	beqz	s3,80206d6c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80206c70:	0985                	addi	s3,s3,1
    80206c72:	0959f763          	bgeu	s3,s5,80206d00 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80206c76:	f6040793          	addi	a5,s0,-160
    80206c7a:	97ca                	add	a5,a5,s2
    80206c7c:	f6140713          	addi	a4,s0,-159
    80206c80:	974a                	add	a4,a4,s2
    80206c82:	46a9                	li	a3,10
    80206c84:	412686bb          	subw	a3,a3,s2
    80206c88:	1682                	slli	a3,a3,0x20
    80206c8a:	9281                	srli	a3,a3,0x20
    80206c8c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    80206c8e:	02000693          	li	a3,32
    80206c92:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80206c96:	0785                	addi	a5,a5,1
    80206c98:	fee79de3          	bne	a5,a4,80206c92 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    80206c9c:	f6040513          	addi	a0,s0,-160
    80206ca0:	00000097          	auipc	ra,0x0
    80206ca4:	e0a080e7          	jalr	-502(ra) # 80206aaa <cal_checksum>
    80206ca8:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    80206cac:	47bd                	li	a5,15
    80206cae:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80206cb2:	f5843783          	ld	a5,-168(s0)
    80206cb6:	14f05763          	blez	a5,80206e04 <emake+0x32c>
    80206cba:	f5042783          	lw	a5,-176(s0)
    80206cbe:	37fd                	addiw	a5,a5,-1
    80206cc0:	f4f42223          	sw	a5,-188(s0)
    80206cc4:	00179a9b          	slliw	s5,a5,0x1
    80206cc8:	00fa8abb          	addw	s5,s5,a5
    80206ccc:	002a9a9b          	slliw	s5,s5,0x2
    80206cd0:	00fa8abb          	addw	s5,s5,a5
    80206cd4:	9ae6                	add	s5,s5,s9
    80206cd6:	89ea                	mv	s3,s10
    80206cd8:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206cda:	4b05                	li	s6,1
            int end = 0;
    80206cdc:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    80206cde:	f7140793          	addi	a5,s0,-143
    80206ce2:	f4f43423          	sd	a5,-184(s0)
    80206ce6:	0ff00493          	li	s1,255
                switch (j) {
    80206cea:	f7e40793          	addi	a5,s0,-130
    80206cee:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206cf2:	f8c40793          	addi	a5,s0,-116
    80206cf6:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    80206cfa:	f7040d93          	addi	s11,s0,-144
    80206cfe:	a8d9                	j	80206dd4 <emake+0x2fc>
                name = p + 1, p = 0;
    80206d00:	8ace                	mv	s5,s3
    80206d02:	4981                	li	s3,0
    80206d04:	a019                	j	80206d0a <emake+0x232>
            if (name > p) {                    // last '.'
    80206d06:	0159e463          	bltu	s3,s5,80206d0e <emake+0x236>
                c = '_';
    80206d0a:	87ca                	mv	a5,s2
    80206d0c:	a0b9                	j	80206d5a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    80206d0e:	4621                	li	a2,8
    80206d10:	4126063b          	subw	a2,a2,s2
    80206d14:	02000593          	li	a1,32
    80206d18:	f6040513          	addi	a0,s0,-160
    80206d1c:	954a                	add	a0,a0,s2
    80206d1e:	ffffa097          	auipc	ra,0xffffa
    80206d22:	a6c080e7          	jalr	-1428(ra) # 8020078a <memset>
                i = 8, p = 0;
    80206d26:	4981                	li	s3,0
    80206d28:	4921                	li	s2,8
    80206d2a:	b7c5                	j	80206d0a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    80206d2c:	85a6                	mv	a1,s1
    80206d2e:	0000a517          	auipc	a0,0xa
    80206d32:	13a50513          	addi	a0,a0,314 # 80210e68 <illegal.0>
    80206d36:	ffffa097          	auipc	ra,0xffffa
    80206d3a:	caa080e7          	jalr	-854(ra) # 802009e0 <strchr>
    80206d3e:	c119                	beqz	a0,80206d44 <emake+0x26c>
                c = '_';
    80206d40:	05f00493          	li	s1,95
        shortname[i++] = c;
    80206d44:	0019079b          	addiw	a5,s2,1
    80206d48:	f9090713          	addi	a4,s2,-112
    80206d4c:	00870933          	add	s2,a4,s0
    80206d50:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206d54:	4729                	li	a4,10
    80206d56:	f4f743e3          	blt	a4,a5,80206c9c <emake+0x1c4>
                c = '_';
    80206d5a:	84d6                	mv	s1,s5
    80206d5c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206d5e:	00148a93          	addi	s5,s1,1
    80206d62:	0004c483          	lbu	s1,0(s1)
    80206d66:	d881                	beqz	s1,80206c76 <emake+0x19e>
        if (i == 8 && p) {
    80206d68:	f16902e3          	beq	s2,s6,80206c6c <emake+0x194>
        if (c == ' ') { continue; }
    80206d6c:	f9748fe3          	beq	s1,s7,80206d0a <emake+0x232>
        if (c == '.') {
    80206d70:	f9b48be3          	beq	s1,s11,80206d06 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80206d74:	f9f4879b          	addiw	a5,s1,-97
    80206d78:	0ff7f793          	zext.b	a5,a5
    80206d7c:	4765                	li	a4,25
    80206d7e:	faf767e3          	bltu	a4,a5,80206d2c <emake+0x254>
            c += 'A' - 'a';
    80206d82:	3481                	addiw	s1,s1,-32
    80206d84:	0ff4f493          	zext.b	s1,s1
    80206d88:	bf75                	j	80206d44 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    80206d8a:	0407e793          	ori	a5,a5,64
    80206d8e:	a0b9                	j	80206ddc <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    80206d90:	00054683          	lbu	a3,0(a0)
    80206d94:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    80206d98:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    80206d9c:	0505                	addi	a0,a0,1
                    *w++ = 0;
    80206d9e:	864a                	mv	a2,s2
    80206da0:	a8cd                	j	80206e92 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    80206da2:	865a                	mv	a2,s6
    80206da4:	85de                	mv	a1,s7
    80206da6:	8552                	mv	a0,s4
    80206da8:	fffff097          	auipc	ra,0xfffff
    80206dac:	3dc080e7          	jalr	988(ra) # 80206184 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    80206db0:	02000793          	li	a5,32
    80206db4:	0005071b          	sext.w	a4,a0
    80206db8:	86ee                	mv	a3,s11
    80206dba:	864a                	mv	a2,s2
    80206dbc:	85da                	mv	a1,s6
    80206dbe:	10ca2503          	lw	a0,268(s4)
    80206dc2:	fffff097          	auipc	ra,0xfffff
    80206dc6:	4d2080e7          	jalr	1234(ra) # 80206294 <rw_clus>
            off += sizeof(de);
    80206dca:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    80206dce:	1acd                	addi	s5,s5,-13
    80206dd0:	02098263          	beqz	s3,80206df4 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80206dd4:	0ff9f793          	zext.b	a5,s3
    80206dd8:	fba789e3          	beq	a5,s10,80206d8a <emake+0x2b2>
    80206ddc:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80206de0:	39fd                	addiw	s3,s3,-1
    80206de2:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206de4:	87da                	mv	a5,s6
            int end = 0;
    80206de6:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80206de8:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    80206dec:	4895                	li	a7,5
    80206dee:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206df0:	4e39                	li	t3,14
    80206df2:	a859                	j	80206e88 <emake+0x3b0>
    80206df4:	020c0c1b          	addiw	s8,s8,32
    80206df8:	f4442783          	lw	a5,-188(s0)
    80206dfc:	0057979b          	slliw	a5,a5,0x5
    80206e00:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80206e04:	02000613          	li	a2,32
    80206e08:	4581                	li	a1,0
    80206e0a:	f7040493          	addi	s1,s0,-144
    80206e0e:	8526                	mv	a0,s1
    80206e10:	ffffa097          	auipc	ra,0xffffa
    80206e14:	97a080e7          	jalr	-1670(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206e18:	462d                	li	a2,11
    80206e1a:	f6040593          	addi	a1,s0,-160
    80206e1e:	8526                	mv	a0,s1
    80206e20:	ffffa097          	auipc	ra,0xffffa
    80206e24:	a78080e7          	jalr	-1416(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80206e28:	100cc783          	lbu	a5,256(s9)
    80206e2c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80206e30:	104ca783          	lw	a5,260(s9)
    80206e34:	0107d71b          	srliw	a4,a5,0x10
    80206e38:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    80206e3c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80206e40:	108ca783          	lw	a5,264(s9)
    80206e44:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206e48:	4605                	li	a2,1
    80206e4a:	85e2                	mv	a1,s8
    80206e4c:	8552                	mv	a0,s4
    80206e4e:	fffff097          	auipc	ra,0xfffff
    80206e52:	336080e7          	jalr	822(ra) # 80206184 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206e56:	02000793          	li	a5,32
    80206e5a:	0005071b          	sext.w	a4,a0
    80206e5e:	86a6                	mv	a3,s1
    80206e60:	4601                	li	a2,0
    80206e62:	4585                	li	a1,1
    80206e64:	10ca2503          	lw	a0,268(s4)
    80206e68:	fffff097          	auipc	ra,0xfffff
    80206e6c:	42c080e7          	jalr	1068(ra) # 80206294 <rw_clus>
}
    80206e70:	74aa                	ld	s1,168(sp)
    80206e72:	790a                	ld	s2,160(sp)
    80206e74:	69ea                	ld	s3,152(sp)
    80206e76:	6aaa                	ld	s5,136(sp)
    80206e78:	6b0a                	ld	s6,128(sp)
    80206e7a:	7be6                	ld	s7,120(sp)
    80206e7c:	7d06                	ld	s10,96(sp)
    80206e7e:	6de6                	ld	s11,88(sp)
    80206e80:	b9cd                	j	80206b72 <emake+0x9a>
                switch (j) {
    80206e82:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206e86:	2785                	addiw	a5,a5,1
                if (end) {
    80206e88:	d581                	beqz	a1,80206d90 <emake+0x2b8>
                    *w++ = 0xff;
    80206e8a:	00270813          	addi	a6,a4,2
    80206e8e:	86a6                	mv	a3,s1
    80206e90:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80206e92:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    80206e96:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    80206e9a:	ff1784e3          	beq	a5,a7,80206e82 <emake+0x3aa>
    80206e9e:	00678763          	beq	a5,t1,80206eac <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206ea2:	2785                	addiw	a5,a5,1
    80206ea4:	efc78fe3          	beq	a5,t3,80206da2 <emake+0x2ca>
    80206ea8:	8742                	mv	a4,a6
    80206eaa:	bff9                	j	80206e88 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206eac:	f5043703          	ld	a4,-176(s0)
    80206eb0:	bfd9                	j	80206e86 <emake+0x3ae>

0000000080206eb2 <edup>:
{
    80206eb2:	1101                	addi	sp,sp,-32
    80206eb4:	ec06                	sd	ra,24(sp)
    80206eb6:	e822                	sd	s0,16(sp)
    80206eb8:	e426                	sd	s1,8(sp)
    80206eba:	1000                	addi	s0,sp,32
    80206ebc:	84aa                	mv	s1,a0
    if (entry != 0) {
    80206ebe:	c515                	beqz	a0,80206eea <edup+0x38>
        acquire(&ecache.lock);
    80206ec0:	00026517          	auipc	a0,0x26
    80206ec4:	cf850513          	addi	a0,a0,-776 # 8022cbb8 <ecache>
    80206ec8:	ffffa097          	auipc	ra,0xffffa
    80206ecc:	826080e7          	jalr	-2010(ra) # 802006ee <acquire>
        entry->ref++;
    80206ed0:	1184a783          	lw	a5,280(s1)
    80206ed4:	2785                	addiw	a5,a5,1
    80206ed6:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    80206eda:	00026517          	auipc	a0,0x26
    80206ede:	cde50513          	addi	a0,a0,-802 # 8022cbb8 <ecache>
    80206ee2:	ffffa097          	auipc	ra,0xffffa
    80206ee6:	860080e7          	jalr	-1952(ra) # 80200742 <release>
}
    80206eea:	8526                	mv	a0,s1
    80206eec:	60e2                	ld	ra,24(sp)
    80206eee:	6442                	ld	s0,16(sp)
    80206ef0:	64a2                	ld	s1,8(sp)
    80206ef2:	6105                	addi	sp,sp,32
    80206ef4:	8082                	ret

0000000080206ef6 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80206ef6:	11554783          	lbu	a5,277(a0)
    80206efa:	c3e5                	beqz	a5,80206fda <eupdate+0xe4>
{
    80206efc:	711d                	addi	sp,sp,-96
    80206efe:	ec86                	sd	ra,88(sp)
    80206f00:	e8a2                	sd	s0,80(sp)
    80206f02:	e4a6                	sd	s1,72(sp)
    80206f04:	1080                	addi	s0,sp,96
    80206f06:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80206f08:	11651703          	lh	a4,278(a0)
    80206f0c:	4785                	li	a5,1
    80206f0e:	00f70763          	beq	a4,a5,80206f1c <eupdate+0x26>
}
    80206f12:	60e6                	ld	ra,88(sp)
    80206f14:	6446                	ld	s0,80(sp)
    80206f16:	64a6                	ld	s1,72(sp)
    80206f18:	6125                	addi	sp,sp,96
    80206f1a:	8082                	ret
    80206f1c:	e0ca                	sd	s2,64(sp)
    80206f1e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80206f20:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80206f24:	4601                	li	a2,0
    80206f26:	11c52583          	lw	a1,284(a0)
    80206f2a:	12053503          	ld	a0,288(a0)
    80206f2e:	fffff097          	auipc	ra,0xfffff
    80206f32:	256080e7          	jalr	598(ra) # 80206184 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80206f36:	1204b803          	ld	a6,288(s1)
    80206f3a:	4785                	li	a5,1
    80206f3c:	0005071b          	sext.w	a4,a0
    80206f40:	fcc40693          	addi	a3,s0,-52
    80206f44:	4601                	li	a2,0
    80206f46:	4581                	li	a1,0
    80206f48:	10c82503          	lw	a0,268(a6)
    80206f4c:	fffff097          	auipc	ra,0xfffff
    80206f50:	348080e7          	jalr	840(ra) # 80206294 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206f54:	fcc42583          	lw	a1,-52(s0)
    80206f58:	fbf5f593          	andi	a1,a1,-65
    80206f5c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80206f60:	0055959b          	slliw	a1,a1,0x5
    80206f64:	11c4a783          	lw	a5,284(s1)
    80206f68:	4601                	li	a2,0
    80206f6a:	9dbd                	addw	a1,a1,a5
    80206f6c:	1204b503          	ld	a0,288(s1)
    80206f70:	fffff097          	auipc	ra,0xfffff
    80206f74:	214080e7          	jalr	532(ra) # 80206184 <reloc_clus>
    80206f78:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    80206f7c:	1204b503          	ld	a0,288(s1)
    80206f80:	02000793          	li	a5,32
    80206f84:	874e                	mv	a4,s3
    80206f86:	fa840913          	addi	s2,s0,-88
    80206f8a:	86ca                	mv	a3,s2
    80206f8c:	4601                	li	a2,0
    80206f8e:	4581                	li	a1,0
    80206f90:	10c52503          	lw	a0,268(a0)
    80206f94:	fffff097          	auipc	ra,0xfffff
    80206f98:	300080e7          	jalr	768(ra) # 80206294 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    80206f9c:	1044a783          	lw	a5,260(s1)
    80206fa0:	0107d71b          	srliw	a4,a5,0x10
    80206fa4:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    80206fa8:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    80206fac:	1084a783          	lw	a5,264(s1)
    80206fb0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206fb4:	1204b503          	ld	a0,288(s1)
    80206fb8:	02000793          	li	a5,32
    80206fbc:	874e                	mv	a4,s3
    80206fbe:	86ca                	mv	a3,s2
    80206fc0:	4601                	li	a2,0
    80206fc2:	4585                	li	a1,1
    80206fc4:	10c52503          	lw	a0,268(a0)
    80206fc8:	fffff097          	auipc	ra,0xfffff
    80206fcc:	2cc080e7          	jalr	716(ra) # 80206294 <rw_clus>
    entry->dirty = 0;
    80206fd0:	10048aa3          	sb	zero,277(s1)
    80206fd4:	6906                	ld	s2,64(sp)
    80206fd6:	79e2                	ld	s3,56(sp)
    80206fd8:	bf2d                	j	80206f12 <eupdate+0x1c>
    80206fda:	8082                	ret

0000000080206fdc <eremove>:
    if (entry->valid != 1) { return; }
    80206fdc:	11651703          	lh	a4,278(a0)
    80206fe0:	4785                	li	a5,1
    80206fe2:	00f70363          	beq	a4,a5,80206fe8 <eremove+0xc>
    80206fe6:	8082                	ret
{
    80206fe8:	715d                	addi	sp,sp,-80
    80206fea:	e486                	sd	ra,72(sp)
    80206fec:	e0a2                	sd	s0,64(sp)
    80206fee:	fc26                	sd	s1,56(sp)
    80206ff0:	f84a                	sd	s2,48(sp)
    80206ff2:	f44e                	sd	s3,40(sp)
    80206ff4:	f052                	sd	s4,32(sp)
    80206ff6:	ec56                	sd	s5,24(sp)
    80206ff8:	0880                	addi	s0,sp,80
    80206ffa:	89aa                	mv	s3,a0
    uint entcnt = 0;
    80206ffc:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80207000:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207004:	4601                	li	a2,0
    80207006:	85d2                	mv	a1,s4
    80207008:	12053503          	ld	a0,288(a0)
    8020700c:	fffff097          	auipc	ra,0xfffff
    80207010:	178080e7          	jalr	376(ra) # 80206184 <reloc_clus>
    80207014:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80207018:	1209b503          	ld	a0,288(s3)
    8020701c:	4785                	li	a5,1
    8020701e:	8726                	mv	a4,s1
    80207020:	fbc40693          	addi	a3,s0,-68
    80207024:	4601                	li	a2,0
    80207026:	4581                	li	a1,0
    80207028:	10c52503          	lw	a0,268(a0)
    8020702c:	fffff097          	auipc	ra,0xfffff
    80207030:	268080e7          	jalr	616(ra) # 80206294 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207034:	fbc42783          	lw	a5,-68(s0)
    80207038:	fbf7f793          	andi	a5,a5,-65
    8020703c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80207040:	5795                	li	a5,-27
    80207042:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80207046:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80207048:	fbb40a93          	addi	s5,s0,-69
    8020704c:	1209b503          	ld	a0,288(s3)
    80207050:	4785                	li	a5,1
    80207052:	8726                	mv	a4,s1
    80207054:	86d6                	mv	a3,s5
    80207056:	4601                	li	a2,0
    80207058:	4585                	li	a1,1
    8020705a:	10c52503          	lw	a0,268(a0)
    8020705e:	fffff097          	auipc	ra,0xfffff
    80207062:	236080e7          	jalr	566(ra) # 80206294 <rw_clus>
        off += 32;
    80207066:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    8020706a:	4601                	li	a2,0
    8020706c:	85d2                	mv	a1,s4
    8020706e:	1209b503          	ld	a0,288(s3)
    80207072:	fffff097          	auipc	ra,0xfffff
    80207076:	112080e7          	jalr	274(ra) # 80206184 <reloc_clus>
    8020707a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020707e:	0019079b          	addiw	a5,s2,1
    80207082:	0007891b          	sext.w	s2,a5
    80207086:	fbc42703          	lw	a4,-68(s0)
    8020708a:	fd2771e3          	bgeu	a4,s2,8020704c <eremove+0x70>
    entry->valid = -1;
    8020708e:	57fd                	li	a5,-1
    80207090:	10f99b23          	sh	a5,278(s3)
}
    80207094:	60a6                	ld	ra,72(sp)
    80207096:	6406                	ld	s0,64(sp)
    80207098:	74e2                	ld	s1,56(sp)
    8020709a:	7942                	ld	s2,48(sp)
    8020709c:	79a2                	ld	s3,40(sp)
    8020709e:	7a02                	ld	s4,32(sp)
    802070a0:	6ae2                	ld	s5,24(sp)
    802070a2:	6161                	addi	sp,sp,80
    802070a4:	8082                	ret

00000000802070a6 <etrunc>:
{
    802070a6:	7179                	addi	sp,sp,-48
    802070a8:	f406                	sd	ra,40(sp)
    802070aa:	f022                	sd	s0,32(sp)
    802070ac:	ec26                	sd	s1,24(sp)
    802070ae:	e052                	sd	s4,0(sp)
    802070b0:	1800                	addi	s0,sp,48
    802070b2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802070b4:	10452483          	lw	s1,260(a0)
    802070b8:	ffe4871b          	addiw	a4,s1,-2
    802070bc:	100007b7          	lui	a5,0x10000
    802070c0:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802070c2:	02e7ea63          	bltu	a5,a4,802070f6 <etrunc+0x50>
    802070c6:	e84a                	sd	s2,16(sp)
    802070c8:	e44e                	sd	s3,8(sp)
    802070ca:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802070cc:	0004891b          	sext.w	s2,s1
    802070d0:	8526                	mv	a0,s1
    802070d2:	fffff097          	auipc	ra,0xfffff
    802070d6:	e7c080e7          	jalr	-388(ra) # 80205f4e <read_fat>
    802070da:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    802070de:	4581                	li	a1,0
    802070e0:	854a                	mv	a0,s2
    802070e2:	fffff097          	auipc	ra,0xfffff
    802070e6:	022080e7          	jalr	34(ra) # 80206104 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802070ea:	ffe4879b          	addiw	a5,s1,-2
    802070ee:	fcf9ffe3          	bgeu	s3,a5,802070cc <etrunc+0x26>
    802070f2:	6942                	ld	s2,16(sp)
    802070f4:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    802070f6:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    802070fa:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    802070fe:	4785                	li	a5,1
    80207100:	10fa0aa3          	sb	a5,277(s4)
}
    80207104:	70a2                	ld	ra,40(sp)
    80207106:	7402                	ld	s0,32(sp)
    80207108:	64e2                	ld	s1,24(sp)
    8020710a:	6a02                	ld	s4,0(sp)
    8020710c:	6145                	addi	sp,sp,48
    8020710e:	8082                	ret

0000000080207110 <elock>:
{
    80207110:	1141                	addi	sp,sp,-16
    80207112:	e406                	sd	ra,8(sp)
    80207114:	e022                	sd	s0,0(sp)
    80207116:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80207118:	cd19                	beqz	a0,80207136 <elock+0x26>
    8020711a:	11852783          	lw	a5,280(a0)
    8020711e:	00f05c63          	blez	a5,80207136 <elock+0x26>
    acquiresleep(&entry->lock);
    80207122:	13850513          	addi	a0,a0,312
    80207126:	ffffd097          	auipc	ra,0xffffd
    8020712a:	f20080e7          	jalr	-224(ra) # 80204046 <acquiresleep>
}
    8020712e:	60a2                	ld	ra,8(sp)
    80207130:	6402                	ld	s0,0(sp)
    80207132:	0141                	addi	sp,sp,16
    80207134:	8082                	ret
        panic("elock");
    80207136:	00004517          	auipc	a0,0x4
    8020713a:	be250513          	addi	a0,a0,-1054 # 8020ad18 <etext+0xd18>
    8020713e:	ffff9097          	auipc	ra,0xffff9
    80207142:	006080e7          	jalr	6(ra) # 80200144 <panic>

0000000080207146 <eunlock>:
{
    80207146:	1101                	addi	sp,sp,-32
    80207148:	ec06                	sd	ra,24(sp)
    8020714a:	e822                	sd	s0,16(sp)
    8020714c:	e426                	sd	s1,8(sp)
    8020714e:	e04a                	sd	s2,0(sp)
    80207150:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80207152:	c90d                	beqz	a0,80207184 <eunlock+0x3e>
    80207154:	84aa                	mv	s1,a0
    80207156:	13850913          	addi	s2,a0,312
    8020715a:	854a                	mv	a0,s2
    8020715c:	ffffd097          	auipc	ra,0xffffd
    80207160:	f84080e7          	jalr	-124(ra) # 802040e0 <holdingsleep>
    80207164:	c105                	beqz	a0,80207184 <eunlock+0x3e>
    80207166:	1184a783          	lw	a5,280(s1)
    8020716a:	00f05d63          	blez	a5,80207184 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020716e:	854a                	mv	a0,s2
    80207170:	ffffd097          	auipc	ra,0xffffd
    80207174:	f2c080e7          	jalr	-212(ra) # 8020409c <releasesleep>
}
    80207178:	60e2                	ld	ra,24(sp)
    8020717a:	6442                	ld	s0,16(sp)
    8020717c:	64a2                	ld	s1,8(sp)
    8020717e:	6902                	ld	s2,0(sp)
    80207180:	6105                	addi	sp,sp,32
    80207182:	8082                	ret
        panic("eunlock");
    80207184:	00004517          	auipc	a0,0x4
    80207188:	b9c50513          	addi	a0,a0,-1124 # 8020ad20 <etext+0xd20>
    8020718c:	ffff9097          	auipc	ra,0xffff9
    80207190:	fb8080e7          	jalr	-72(ra) # 80200144 <panic>

0000000080207194 <eput>:
{
    80207194:	1101                	addi	sp,sp,-32
    80207196:	ec06                	sd	ra,24(sp)
    80207198:	e822                	sd	s0,16(sp)
    8020719a:	e426                	sd	s1,8(sp)
    8020719c:	1000                	addi	s0,sp,32
    8020719e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802071a0:	00026517          	auipc	a0,0x26
    802071a4:	a1850513          	addi	a0,a0,-1512 # 8022cbb8 <ecache>
    802071a8:	ffff9097          	auipc	ra,0xffff9
    802071ac:	546080e7          	jalr	1350(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802071b0:	00026797          	auipc	a5,0x26
    802071b4:	8a078793          	addi	a5,a5,-1888 # 8022ca50 <root>
    802071b8:	00f48a63          	beq	s1,a5,802071cc <eput+0x38>
    802071bc:	11649783          	lh	a5,278(s1)
    802071c0:	c791                	beqz	a5,802071cc <eput+0x38>
    802071c2:	1184a703          	lw	a4,280(s1)
    802071c6:	4785                	li	a5,1
    802071c8:	02f70463          	beq	a4,a5,802071f0 <eput+0x5c>
    entry->ref--;
    802071cc:	1184a783          	lw	a5,280(s1)
    802071d0:	37fd                	addiw	a5,a5,-1
    802071d2:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    802071d6:	00026517          	auipc	a0,0x26
    802071da:	9e250513          	addi	a0,a0,-1566 # 8022cbb8 <ecache>
    802071de:	ffff9097          	auipc	ra,0xffff9
    802071e2:	564080e7          	jalr	1380(ra) # 80200742 <release>
}
    802071e6:	60e2                	ld	ra,24(sp)
    802071e8:	6442                	ld	s0,16(sp)
    802071ea:	64a2                	ld	s1,8(sp)
    802071ec:	6105                	addi	sp,sp,32
    802071ee:	8082                	ret
    802071f0:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    802071f2:	13848913          	addi	s2,s1,312
    802071f6:	854a                	mv	a0,s2
    802071f8:	ffffd097          	auipc	ra,0xffffd
    802071fc:	e4e080e7          	jalr	-434(ra) # 80204046 <acquiresleep>
        entry->next->prev = entry->prev;
    80207200:	1284b703          	ld	a4,296(s1)
    80207204:	1304b783          	ld	a5,304(s1)
    80207208:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020720c:	1284b703          	ld	a4,296(s1)
    80207210:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80207214:	00026797          	auipc	a5,0x26
    80207218:	81478793          	addi	a5,a5,-2028 # 8022ca28 <fat>
    8020721c:	1507b703          	ld	a4,336(a5)
    80207220:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80207224:	00026697          	auipc	a3,0x26
    80207228:	82c68693          	addi	a3,a3,-2004 # 8022ca50 <root>
    8020722c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80207230:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80207234:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80207238:	00026517          	auipc	a0,0x26
    8020723c:	98050513          	addi	a0,a0,-1664 # 8022cbb8 <ecache>
    80207240:	ffff9097          	auipc	ra,0xffff9
    80207244:	502080e7          	jalr	1282(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80207248:	11649703          	lh	a4,278(s1)
    8020724c:	57fd                	li	a5,-1
    8020724e:	06f70463          	beq	a4,a5,802072b6 <eput+0x122>
            elock(entry->parent);
    80207252:	1204b503          	ld	a0,288(s1)
    80207256:	00000097          	auipc	ra,0x0
    8020725a:	eba080e7          	jalr	-326(ra) # 80207110 <elock>
            eupdate(entry);
    8020725e:	8526                	mv	a0,s1
    80207260:	00000097          	auipc	ra,0x0
    80207264:	c96080e7          	jalr	-874(ra) # 80206ef6 <eupdate>
            eunlock(entry->parent);
    80207268:	1204b503          	ld	a0,288(s1)
    8020726c:	00000097          	auipc	ra,0x0
    80207270:	eda080e7          	jalr	-294(ra) # 80207146 <eunlock>
        releasesleep(&entry->lock);
    80207274:	854a                	mv	a0,s2
    80207276:	ffffd097          	auipc	ra,0xffffd
    8020727a:	e26080e7          	jalr	-474(ra) # 8020409c <releasesleep>
        struct dirent *eparent = entry->parent;
    8020727e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80207282:	00026517          	auipc	a0,0x26
    80207286:	93650513          	addi	a0,a0,-1738 # 8022cbb8 <ecache>
    8020728a:	ffff9097          	auipc	ra,0xffff9
    8020728e:	464080e7          	jalr	1124(ra) # 802006ee <acquire>
        entry->ref--;
    80207292:	1184a783          	lw	a5,280(s1)
    80207296:	37fd                	addiw	a5,a5,-1
    80207298:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020729c:	00026517          	auipc	a0,0x26
    802072a0:	91c50513          	addi	a0,a0,-1764 # 8022cbb8 <ecache>
    802072a4:	ffff9097          	auipc	ra,0xffff9
    802072a8:	49e080e7          	jalr	1182(ra) # 80200742 <release>
        if (entry->ref == 0) {
    802072ac:	1184a783          	lw	a5,280(s1)
    802072b0:	cb89                	beqz	a5,802072c2 <eput+0x12e>
    802072b2:	6902                	ld	s2,0(sp)
    802072b4:	bf0d                	j	802071e6 <eput+0x52>
            etrunc(entry);
    802072b6:	8526                	mv	a0,s1
    802072b8:	00000097          	auipc	ra,0x0
    802072bc:	dee080e7          	jalr	-530(ra) # 802070a6 <etrunc>
    802072c0:	bf55                	j	80207274 <eput+0xe0>
            eput(eparent);
    802072c2:	854a                	mv	a0,s2
    802072c4:	00000097          	auipc	ra,0x0
    802072c8:	ed0080e7          	jalr	-304(ra) # 80207194 <eput>
    802072cc:	6902                	ld	s2,0(sp)
    802072ce:	bf21                	j	802071e6 <eput+0x52>

00000000802072d0 <estat>:
{
    802072d0:	1141                	addi	sp,sp,-16
    802072d2:	e422                	sd	s0,8(sp)
    802072d4:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    802072d6:	11454783          	lbu	a5,276(a0)
    802072da:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    802072dc:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    802072e0:	10054783          	lbu	a5,256(a0)
    802072e4:	8bc1                	andi	a5,a5,16
    802072e6:	0017b793          	seqz	a5,a5
    802072ea:	0785                	addi	a5,a5,1
    802072ec:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    802072ee:	4785                	li	a5,1
    802072f0:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    802072f2:	10856783          	lwu	a5,264(a0)
    802072f6:	f99c                	sd	a5,48(a1)
}
    802072f8:	6422                	ld	s0,8(sp)
    802072fa:	0141                	addi	sp,sp,16
    802072fc:	8082                	ret

00000000802072fe <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    802072fe:	7119                	addi	sp,sp,-128
    80207300:	fc86                	sd	ra,120(sp)
    80207302:	f8a2                	sd	s0,112(sp)
    80207304:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207306:	10054783          	lbu	a5,256(a0)
    8020730a:	8bc1                	andi	a5,a5,16
    8020730c:	cf8d                	beqz	a5,80207346 <enext+0x48>
    8020730e:	f4a6                	sd	s1,104(sp)
    80207310:	f0ca                	sd	s2,96(sp)
    80207312:	ecce                	sd	s3,88(sp)
    80207314:	e4d6                	sd	s5,72(sp)
    80207316:	892a                	mv	s2,a0
    80207318:	89ae                	mv	s3,a1
    8020731a:	84b2                	mv	s1,a2
    8020731c:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    8020731e:	11659783          	lh	a5,278(a1)
    80207322:	e3b9                	bnez	a5,80207368 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    80207324:	01f67793          	andi	a5,a2,31
    80207328:	efa9                	bnez	a5,80207382 <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    8020732a:	11651703          	lh	a4,278(a0)
    8020732e:	4785                	li	a5,1
    80207330:	557d                	li	a0,-1
    80207332:	06f70563          	beq	a4,a5,8020739c <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80207336:	74a6                	ld	s1,104(sp)
    80207338:	7906                	ld	s2,96(sp)
    8020733a:	69e6                	ld	s3,88(sp)
    8020733c:	6aa6                	ld	s5,72(sp)
    8020733e:	70e6                	ld	ra,120(sp)
    80207340:	7446                	ld	s0,112(sp)
    80207342:	6109                	addi	sp,sp,128
    80207344:	8082                	ret
    80207346:	f4a6                	sd	s1,104(sp)
    80207348:	f0ca                	sd	s2,96(sp)
    8020734a:	ecce                	sd	s3,88(sp)
    8020734c:	e8d2                	sd	s4,80(sp)
    8020734e:	e4d6                	sd	s5,72(sp)
    80207350:	e0da                	sd	s6,64(sp)
    80207352:	fc5e                	sd	s7,56(sp)
    80207354:	f862                	sd	s8,48(sp)
    80207356:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80207358:	00004517          	auipc	a0,0x4
    8020735c:	9d050513          	addi	a0,a0,-1584 # 8020ad28 <etext+0xd28>
    80207360:	ffff9097          	auipc	ra,0xffff9
    80207364:	de4080e7          	jalr	-540(ra) # 80200144 <panic>
    80207368:	e8d2                	sd	s4,80(sp)
    8020736a:	e0da                	sd	s6,64(sp)
    8020736c:	fc5e                	sd	s7,56(sp)
    8020736e:	f862                	sd	s8,48(sp)
    80207370:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    80207372:	00004517          	auipc	a0,0x4
    80207376:	9c650513          	addi	a0,a0,-1594 # 8020ad38 <etext+0xd38>
    8020737a:	ffff9097          	auipc	ra,0xffff9
    8020737e:	dca080e7          	jalr	-566(ra) # 80200144 <panic>
    80207382:	e8d2                	sd	s4,80(sp)
    80207384:	e0da                	sd	s6,64(sp)
    80207386:	fc5e                	sd	s7,56(sp)
    80207388:	f862                	sd	s8,48(sp)
    8020738a:	f466                	sd	s9,40(sp)
        panic("enext not align");
    8020738c:	00004517          	auipc	a0,0x4
    80207390:	9bc50513          	addi	a0,a0,-1604 # 8020ad48 <etext+0xd48>
    80207394:	ffff9097          	auipc	ra,0xffff9
    80207398:	db0080e7          	jalr	-592(ra) # 80200144 <panic>
    8020739c:	e8d2                	sd	s4,80(sp)
    8020739e:	e0da                	sd	s6,64(sp)
    802073a0:	fc5e                	sd	s7,56(sp)
    802073a2:	f862                	sd	s8,48(sp)
    802073a4:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802073a6:	10000613          	li	a2,256
    802073aa:	4581                	li	a1,0
    802073ac:	854e                	mv	a0,s3
    802073ae:	ffff9097          	auipc	ra,0xffff9
    802073b2:	3dc080e7          	jalr	988(ra) # 8020078a <memset>
    int cnt = 0;
    802073b6:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802073b8:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802073ba:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802073be:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    802073c2:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802073c4:	a825                	j	802073fc <enext+0xfe>
            cnt++;
    802073c6:	2b05                	addiw	s6,s6,1
            continue;
    802073c8:	a805                	j	802073f8 <enext+0xfa>
            *count = cnt;
    802073ca:	016aa023          	sw	s6,0(s5)
            return 0;
    802073ce:	4501                	li	a0,0
    802073d0:	6a46                	ld	s4,80(sp)
    802073d2:	6b06                	ld	s6,64(sp)
    802073d4:	7be2                	ld	s7,56(sp)
    802073d6:	7c42                	ld	s8,48(sp)
    802073d8:	7ca2                	ld	s9,40(sp)
    802073da:	bfb1                	j	80207336 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    802073dc:	fff7079b          	addiw	a5,a4,-1
    802073e0:	0017951b          	slliw	a0,a5,0x1
    802073e4:	9d3d                	addw	a0,a0,a5
    802073e6:	0025151b          	slliw	a0,a0,0x2
    802073ea:	9d3d                	addw	a0,a0,a5
    802073ec:	85d2                	mv	a1,s4
    802073ee:	954e                	add	a0,a0,s3
    802073f0:	fffff097          	auipc	ra,0xfffff
    802073f4:	134080e7          	jalr	308(ra) # 80206524 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802073f8:	0204849b          	addiw	s1,s1,32
    802073fc:	4601                	li	a2,0
    802073fe:	85a6                	mv	a1,s1
    80207400:	854a                	mv	a0,s2
    80207402:	fffff097          	auipc	ra,0xfffff
    80207406:	d82080e7          	jalr	-638(ra) # 80206184 <reloc_clus>
    8020740a:	0b750363          	beq	a0,s7,802074b0 <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    8020740e:	02000793          	li	a5,32
    80207412:	0005071b          	sext.w	a4,a0
    80207416:	86d2                	mv	a3,s4
    80207418:	4601                	li	a2,0
    8020741a:	4581                	li	a1,0
    8020741c:	10c92503          	lw	a0,268(s2)
    80207420:	fffff097          	auipc	ra,0xfffff
    80207424:	e74080e7          	jalr	-396(ra) # 80206294 <rw_clus>
    80207428:	2501                	sext.w	a0,a0
    8020742a:	02000793          	li	a5,32
    8020742e:	08f51763          	bne	a0,a5,802074bc <enext+0x1be>
    80207432:	f8044783          	lbu	a5,-128(s0)
    80207436:	cbd1                	beqz	a5,802074ca <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80207438:	f98787e3          	beq	a5,s8,802073c6 <enext+0xc8>
        } else if (cnt) {
    8020743c:	f80b17e3          	bnez	s6,802073ca <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207440:	f8b44703          	lbu	a4,-117(s0)
    80207444:	01971d63          	bne	a4,s9,8020745e <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80207448:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    8020744c:	0407f793          	andi	a5,a5,64
    80207450:	d7d1                	beqz	a5,802073dc <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207452:	0017079b          	addiw	a5,a4,1
    80207456:	00faa023          	sw	a5,0(s5)
                count = 0;
    8020745a:	4a81                	li	s5,0
    8020745c:	b741                	j	802073dc <enext+0xde>
            if (count) {
    8020745e:	000a8c63          	beqz	s5,80207476 <enext+0x178>
                *count = 1;
    80207462:	4785                	li	a5,1
    80207464:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80207468:	f8040593          	addi	a1,s0,-128
    8020746c:	854e                	mv	a0,s3
    8020746e:	fffff097          	auipc	ra,0xfffff
    80207472:	0b6080e7          	jalr	182(ra) # 80206524 <read_entry_name>
    entry->attribute = d->sne.attr;
    80207476:	f8b44783          	lbu	a5,-117(s0)
    8020747a:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    8020747e:	f9445783          	lhu	a5,-108(s0)
    80207482:	0107979b          	slliw	a5,a5,0x10
    80207486:	f9a45703          	lhu	a4,-102(s0)
    8020748a:	8fd9                	or	a5,a5,a4
    8020748c:	2781                	sext.w	a5,a5
    8020748e:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207492:	f9c42703          	lw	a4,-100(s0)
    80207496:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    8020749a:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    8020749e:	1009a823          	sw	zero,272(s3)
            return 1;
    802074a2:	4505                	li	a0,1
}
    802074a4:	6a46                	ld	s4,80(sp)
    802074a6:	6b06                	ld	s6,64(sp)
    802074a8:	7be2                	ld	s7,56(sp)
    802074aa:	7c42                	ld	s8,48(sp)
    802074ac:	7ca2                	ld	s9,40(sp)
    802074ae:	b561                	j	80207336 <enext+0x38>
    802074b0:	6a46                	ld	s4,80(sp)
    802074b2:	6b06                	ld	s6,64(sp)
    802074b4:	7be2                	ld	s7,56(sp)
    802074b6:	7c42                	ld	s8,48(sp)
    802074b8:	7ca2                	ld	s9,40(sp)
    802074ba:	bdb5                	j	80207336 <enext+0x38>
            return -1;
    802074bc:	557d                	li	a0,-1
    802074be:	6a46                	ld	s4,80(sp)
    802074c0:	6b06                	ld	s6,64(sp)
    802074c2:	7be2                	ld	s7,56(sp)
    802074c4:	7c42                	ld	s8,48(sp)
    802074c6:	7ca2                	ld	s9,40(sp)
    802074c8:	b5bd                	j	80207336 <enext+0x38>
    802074ca:	557d                	li	a0,-1
    802074cc:	6a46                	ld	s4,80(sp)
    802074ce:	6b06                	ld	s6,64(sp)
    802074d0:	7be2                	ld	s7,56(sp)
    802074d2:	7c42                	ld	s8,48(sp)
    802074d4:	7ca2                	ld	s9,40(sp)
    802074d6:	b585                	j	80207336 <enext+0x38>

00000000802074d8 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    802074d8:	711d                	addi	sp,sp,-96
    802074da:	ec86                	sd	ra,88(sp)
    802074dc:	e8a2                	sd	s0,80(sp)
    802074de:	e4a6                	sd	s1,72(sp)
    802074e0:	e0ca                	sd	s2,64(sp)
    802074e2:	fc4e                	sd	s3,56(sp)
    802074e4:	f456                	sd	s5,40(sp)
    802074e6:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    802074e8:	10054783          	lbu	a5,256(a0)
    802074ec:	8bc1                	andi	a5,a5,16
    802074ee:	cbb1                	beqz	a5,80207542 <dirlookup+0x6a>
    802074f0:	84aa                	mv	s1,a0
    802074f2:	89ae                	mv	s3,a1
    802074f4:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    802074f6:	0ff00613          	li	a2,255
    802074fa:	00004597          	auipc	a1,0x4
    802074fe:	87658593          	addi	a1,a1,-1930 # 8020ad70 <etext+0xd70>
    80207502:	854e                	mv	a0,s3
    80207504:	ffff9097          	auipc	ra,0xffff9
    80207508:	35e080e7          	jalr	862(ra) # 80200862 <strncmp>
    8020750c:	c531                	beqz	a0,80207558 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    8020750e:	0ff00613          	li	a2,255
    80207512:	00004597          	auipc	a1,0x4
    80207516:	86658593          	addi	a1,a1,-1946 # 8020ad78 <etext+0xd78>
    8020751a:	854e                	mv	a0,s3
    8020751c:	ffff9097          	auipc	ra,0xffff9
    80207520:	346080e7          	jalr	838(ra) # 80200862 <strncmp>
    80207524:	e125                	bnez	a0,80207584 <dirlookup+0xac>
        if (dp == &root) {
    80207526:	00025797          	auipc	a5,0x25
    8020752a:	52a78793          	addi	a5,a5,1322 # 8022ca50 <root>
    8020752e:	04f48463          	beq	s1,a5,80207576 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80207532:	1204b503          	ld	a0,288(s1)
    80207536:	00000097          	auipc	ra,0x0
    8020753a:	97c080e7          	jalr	-1668(ra) # 80206eb2 <edup>
    8020753e:	892a                	mv	s2,a0
    80207540:	a015                	j	80207564 <dirlookup+0x8c>
    80207542:	f852                	sd	s4,48(sp)
    80207544:	f05a                	sd	s6,32(sp)
    80207546:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80207548:	00004517          	auipc	a0,0x4
    8020754c:	81050513          	addi	a0,a0,-2032 # 8020ad58 <etext+0xd58>
    80207550:	ffff9097          	auipc	ra,0xffff9
    80207554:	bf4080e7          	jalr	-1036(ra) # 80200144 <panic>
        return edup(dp);
    80207558:	8526                	mv	a0,s1
    8020755a:	00000097          	auipc	ra,0x0
    8020755e:	958080e7          	jalr	-1704(ra) # 80206eb2 <edup>
    80207562:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207564:	854a                	mv	a0,s2
    80207566:	60e6                	ld	ra,88(sp)
    80207568:	6446                	ld	s0,80(sp)
    8020756a:	64a6                	ld	s1,72(sp)
    8020756c:	6906                	ld	s2,64(sp)
    8020756e:	79e2                	ld	s3,56(sp)
    80207570:	7aa2                	ld	s5,40(sp)
    80207572:	6125                	addi	sp,sp,96
    80207574:	8082                	ret
            return edup(&root);
    80207576:	853e                	mv	a0,a5
    80207578:	00000097          	auipc	ra,0x0
    8020757c:	93a080e7          	jalr	-1734(ra) # 80206eb2 <edup>
    80207580:	892a                	mv	s2,a0
    80207582:	b7cd                	j	80207564 <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207584:	11649703          	lh	a4,278(s1)
    80207588:	4785                	li	a5,1
        return NULL;
    8020758a:	4901                	li	s2,0
    if (dp->valid != 1) {
    8020758c:	fcf71ce3          	bne	a4,a5,80207564 <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207590:	85ce                	mv	a1,s3
    80207592:	8526                	mv	a0,s1
    80207594:	fffff097          	auipc	ra,0xfffff
    80207598:	e7a080e7          	jalr	-390(ra) # 8020640e <eget>
    8020759c:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    8020759e:	11651703          	lh	a4,278(a0)
    802075a2:	4785                	li	a5,1
    802075a4:	fcf700e3          	beq	a4,a5,80207564 <dirlookup+0x8c>
    802075a8:	f852                	sd	s4,48(sp)
    802075aa:	f05a                	sd	s6,32(sp)
    802075ac:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    802075ae:	854e                	mv	a0,s3
    802075b0:	ffff9097          	auipc	ra,0xffff9
    802075b4:	356080e7          	jalr	854(ra) # 80200906 <strlen>
    int count = 0;
    802075b8:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    802075bc:	4601                	li	a2,0
    802075be:	4581                	li	a1,0
    802075c0:	8526                	mv	a0,s1
    802075c2:	fffff097          	auipc	ra,0xfffff
    802075c6:	bc2080e7          	jalr	-1086(ra) # 80206184 <reloc_clus>
    uint off = 0;
    802075ca:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    802075cc:	fac40b93          	addi	s7,s0,-84
    802075d0:	5b7d                	li	s6,-1
    802075d2:	86de                	mv	a3,s7
    802075d4:	8652                	mv	a2,s4
    802075d6:	85ca                	mv	a1,s2
    802075d8:	8526                	mv	a0,s1
    802075da:	00000097          	auipc	ra,0x0
    802075de:	d24080e7          	jalr	-732(ra) # 802072fe <enext>
    802075e2:	05650263          	beq	a0,s6,80207626 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    802075e6:	0ff00613          	li	a2,255
    802075ea:	85ca                	mv	a1,s2
    802075ec:	854e                	mv	a0,s3
    802075ee:	ffff9097          	auipc	ra,0xffff9
    802075f2:	274080e7          	jalr	628(ra) # 80200862 <strncmp>
    802075f6:	c901                	beqz	a0,80207606 <dirlookup+0x12e>
        off += count << 5;
    802075f8:	fac42783          	lw	a5,-84(s0)
    802075fc:	0057979b          	slliw	a5,a5,0x5
    80207600:	01478a3b          	addw	s4,a5,s4
    80207604:	b7f9                	j	802075d2 <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207606:	8526                	mv	a0,s1
    80207608:	00000097          	auipc	ra,0x0
    8020760c:	8aa080e7          	jalr	-1878(ra) # 80206eb2 <edup>
    80207610:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207614:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207618:	4785                	li	a5,1
    8020761a:	10f91b23          	sh	a5,278(s2)
            return ep;
    8020761e:	7a42                	ld	s4,48(sp)
    80207620:	7b02                	ld	s6,32(sp)
    80207622:	6be2                	ld	s7,24(sp)
    80207624:	b781                	j	80207564 <dirlookup+0x8c>
    if (poff) {
    80207626:	000a8463          	beqz	s5,8020762e <dirlookup+0x156>
        *poff = off;
    8020762a:	014aa023          	sw	s4,0(s5)
    eput(ep);
    8020762e:	854a                	mv	a0,s2
    80207630:	00000097          	auipc	ra,0x0
    80207634:	b64080e7          	jalr	-1180(ra) # 80207194 <eput>
    return NULL;
    80207638:	4901                	li	s2,0
    8020763a:	7a42                	ld	s4,48(sp)
    8020763c:	7b02                	ld	s6,32(sp)
    8020763e:	6be2                	ld	s7,24(sp)
    80207640:	b715                	j	80207564 <dirlookup+0x8c>

0000000080207642 <ealloc>:
{
    80207642:	715d                	addi	sp,sp,-80
    80207644:	e486                	sd	ra,72(sp)
    80207646:	e0a2                	sd	s0,64(sp)
    80207648:	f84a                	sd	s2,48(sp)
    8020764a:	0880                	addi	s0,sp,80
    8020764c:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    8020764e:	10054783          	lbu	a5,256(a0)
    80207652:	8bc1                	andi	a5,a5,16
    80207654:	cba1                	beqz	a5,802076a4 <ealloc+0x62>
    80207656:	fc26                	sd	s1,56(sp)
    80207658:	f052                	sd	s4,32(sp)
    8020765a:	852e                	mv	a0,a1
    8020765c:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    8020765e:	11691703          	lh	a4,278(s2)
    80207662:	4785                	li	a5,1
        return NULL;
    80207664:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207666:	02f71763          	bne	a4,a5,80207694 <ealloc+0x52>
    8020766a:	f44e                	sd	s3,40(sp)
    8020766c:	fffff097          	auipc	ra,0xfffff
    80207670:	3ac080e7          	jalr	940(ra) # 80206a18 <formatname>
    80207674:	89aa                	mv	s3,a0
    80207676:	10050c63          	beqz	a0,8020778e <ealloc+0x14c>
    uint off = 0;
    8020767a:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    8020767e:	fbc40613          	addi	a2,s0,-68
    80207682:	85aa                	mv	a1,a0
    80207684:	854a                	mv	a0,s2
    80207686:	00000097          	auipc	ra,0x0
    8020768a:	e52080e7          	jalr	-430(ra) # 802074d8 <dirlookup>
    8020768e:	84aa                	mv	s1,a0
    80207690:	c515                	beqz	a0,802076bc <ealloc+0x7a>
    80207692:	79a2                	ld	s3,40(sp)
}
    80207694:	8526                	mv	a0,s1
    80207696:	74e2                	ld	s1,56(sp)
    80207698:	7a02                	ld	s4,32(sp)
    8020769a:	60a6                	ld	ra,72(sp)
    8020769c:	6406                	ld	s0,64(sp)
    8020769e:	7942                	ld	s2,48(sp)
    802076a0:	6161                	addi	sp,sp,80
    802076a2:	8082                	ret
    802076a4:	fc26                	sd	s1,56(sp)
    802076a6:	f44e                	sd	s3,40(sp)
    802076a8:	f052                	sd	s4,32(sp)
    802076aa:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    802076ac:	00003517          	auipc	a0,0x3
    802076b0:	6d450513          	addi	a0,a0,1748 # 8020ad80 <etext+0xd80>
    802076b4:	ffff9097          	auipc	ra,0xffff9
    802076b8:	a90080e7          	jalr	-1392(ra) # 80200144 <panic>
    802076bc:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    802076be:	85ce                	mv	a1,s3
    802076c0:	854a                	mv	a0,s2
    802076c2:	fffff097          	auipc	ra,0xfffff
    802076c6:	d4c080e7          	jalr	-692(ra) # 8020640e <eget>
    802076ca:	84aa                	mv	s1,a0
    elock(ep);
    802076cc:	00000097          	auipc	ra,0x0
    802076d0:	a44080e7          	jalr	-1468(ra) # 80207110 <elock>
    ep->attribute = attr;
    802076d4:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    802076d8:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    802076dc:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    802076e0:	854a                	mv	a0,s2
    802076e2:	fffff097          	auipc	ra,0xfffff
    802076e6:	7d0080e7          	jalr	2000(ra) # 80206eb2 <edup>
    802076ea:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    802076ee:	fbc42a83          	lw	s5,-68(s0)
    802076f2:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    802076f6:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    802076fa:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    802076fe:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207702:	0ff00613          	li	a2,255
    80207706:	85ce                	mv	a1,s3
    80207708:	8526                	mv	a0,s1
    8020770a:	ffff9097          	auipc	ra,0xffff9
    8020770e:	18e080e7          	jalr	398(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207712:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207716:	47c1                	li	a5,16
    80207718:	02fa0a63          	beq	s4,a5,8020774c <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    8020771c:	1004c783          	lbu	a5,256(s1)
    80207720:	0207e793          	ori	a5,a5,32
    80207724:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207728:	8656                	mv	a2,s5
    8020772a:	85a6                	mv	a1,s1
    8020772c:	854a                	mv	a0,s2
    8020772e:	fffff097          	auipc	ra,0xfffff
    80207732:	3aa080e7          	jalr	938(ra) # 80206ad8 <emake>
    ep->valid = 1;
    80207736:	4785                	li	a5,1
    80207738:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    8020773c:	8526                	mv	a0,s1
    8020773e:	00000097          	auipc	ra,0x0
    80207742:	a08080e7          	jalr	-1528(ra) # 80207146 <eunlock>
    return ep;
    80207746:	79a2                	ld	s3,40(sp)
    80207748:	6ae2                	ld	s5,24(sp)
    8020774a:	b7a9                	j	80207694 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    8020774c:	1004c783          	lbu	a5,256(s1)
    80207750:	0107e793          	ori	a5,a5,16
    80207754:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207758:	11494503          	lbu	a0,276(s2)
    8020775c:	fffff097          	auipc	ra,0xfffff
    80207760:	868080e7          	jalr	-1944(ra) # 80205fc4 <alloc_clus>
    80207764:	2501                	sext.w	a0,a0
    80207766:	10a4a223          	sw	a0,260(s1)
    8020776a:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    8020776e:	4601                	li	a2,0
    80207770:	85a6                	mv	a1,s1
    80207772:	8526                	mv	a0,s1
    80207774:	fffff097          	auipc	ra,0xfffff
    80207778:	364080e7          	jalr	868(ra) # 80206ad8 <emake>
        emake(ep, dp, 32);
    8020777c:	02000613          	li	a2,32
    80207780:	85ca                	mv	a1,s2
    80207782:	8526                	mv	a0,s1
    80207784:	fffff097          	auipc	ra,0xfffff
    80207788:	354080e7          	jalr	852(ra) # 80206ad8 <emake>
    8020778c:	bf71                	j	80207728 <ealloc+0xe6>
        return NULL;
    8020778e:	84aa                	mv	s1,a0
    80207790:	79a2                	ld	s3,40(sp)
    80207792:	b709                	j	80207694 <ealloc+0x52>

0000000080207794 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80207794:	715d                	addi	sp,sp,-80
    80207796:	e486                	sd	ra,72(sp)
    80207798:	e0a2                	sd	s0,64(sp)
    8020779a:	fc26                	sd	s1,56(sp)
    8020779c:	f44e                	sd	s3,40(sp)
    8020779e:	ec56                	sd	s5,24(sp)
    802077a0:	e85a                	sd	s6,16(sp)
    802077a2:	0880                	addi	s0,sp,80
    802077a4:	84aa                	mv	s1,a0
    802077a6:	8b2e                	mv	s6,a1
    802077a8:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    802077aa:	00054783          	lbu	a5,0(a0)
    802077ae:	02f00713          	li	a4,47
    802077b2:	02e78a63          	beq	a5,a4,802077e6 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    802077b6:	4981                	li	s3,0
    } else if (*path != '\0') {
    802077b8:	c7a5                	beqz	a5,80207820 <lookup_path+0x8c>
    802077ba:	f84a                	sd	s2,48(sp)
    802077bc:	f052                	sd	s4,32(sp)
    802077be:	e45e                	sd	s7,8(sp)
    802077c0:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    802077c2:	ffffa097          	auipc	ra,0xffffa
    802077c6:	446080e7          	jalr	1094(ra) # 80201c08 <myproc>
    802077ca:	15853503          	ld	a0,344(a0)
    802077ce:	fffff097          	auipc	ra,0xfffff
    802077d2:	6e4080e7          	jalr	1764(ra) # 80206eb2 <edup>
    802077d6:	89aa                	mv	s3,a0
    while (*path == '/') {
    802077d8:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    802077dc:	0ff00b93          	li	s7,255
    802077e0:	0ff00c13          	li	s8,255
    802077e4:	a8f5                	j	802078e0 <lookup_path+0x14c>
    802077e6:	f84a                	sd	s2,48(sp)
    802077e8:	f052                	sd	s4,32(sp)
    802077ea:	e45e                	sd	s7,8(sp)
    802077ec:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    802077ee:	00025517          	auipc	a0,0x25
    802077f2:	26250513          	addi	a0,a0,610 # 8022ca50 <root>
    802077f6:	fffff097          	auipc	ra,0xfffff
    802077fa:	6bc080e7          	jalr	1724(ra) # 80206eb2 <edup>
    802077fe:	89aa                	mv	s3,a0
    80207800:	bfe1                	j	802077d8 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80207802:	854e                	mv	a0,s3
    80207804:	00000097          	auipc	ra,0x0
    80207808:	942080e7          	jalr	-1726(ra) # 80207146 <eunlock>
            eput(entry);
    8020780c:	854e                	mv	a0,s3
    8020780e:	00000097          	auipc	ra,0x0
    80207812:	986080e7          	jalr	-1658(ra) # 80207194 <eput>
            return NULL;
    80207816:	4981                	li	s3,0
    80207818:	7942                	ld	s2,48(sp)
    8020781a:	7a02                	ld	s4,32(sp)
    8020781c:	6ba2                	ld	s7,8(sp)
    8020781e:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80207820:	854e                	mv	a0,s3
    80207822:	60a6                	ld	ra,72(sp)
    80207824:	6406                	ld	s0,64(sp)
    80207826:	74e2                	ld	s1,56(sp)
    80207828:	79a2                	ld	s3,40(sp)
    8020782a:	6ae2                	ld	s5,24(sp)
    8020782c:	6b42                	ld	s6,16(sp)
    8020782e:	6161                	addi	sp,sp,80
    80207830:	8082                	ret
            eunlock(entry);
    80207832:	854e                	mv	a0,s3
    80207834:	00000097          	auipc	ra,0x0
    80207838:	912080e7          	jalr	-1774(ra) # 80207146 <eunlock>
            return entry;
    8020783c:	7942                	ld	s2,48(sp)
    8020783e:	7a02                	ld	s4,32(sp)
    80207840:	6ba2                	ld	s7,8(sp)
    80207842:	6c02                	ld	s8,0(sp)
    80207844:	bff1                	j	80207820 <lookup_path+0x8c>
            eunlock(entry);
    80207846:	854e                	mv	a0,s3
    80207848:	00000097          	auipc	ra,0x0
    8020784c:	8fe080e7          	jalr	-1794(ra) # 80207146 <eunlock>
            eput(entry);
    80207850:	854e                	mv	a0,s3
    80207852:	00000097          	auipc	ra,0x0
    80207856:	942080e7          	jalr	-1726(ra) # 80207194 <eput>
            return NULL;
    8020785a:	89d2                	mv	s3,s4
    8020785c:	7942                	ld	s2,48(sp)
    8020785e:	7a02                	ld	s4,32(sp)
    80207860:	6ba2                	ld	s7,8(sp)
    80207862:	6c02                	ld	s8,0(sp)
    80207864:	bf75                	j	80207820 <lookup_path+0x8c>
    int len = path - s;
    80207866:	40b487b3          	sub	a5,s1,a1
    8020786a:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    8020786c:	2781                	sext.w	a5,a5
    8020786e:	00fbd363          	bge	s7,a5,80207874 <lookup_path+0xe0>
    80207872:	8662                	mv	a2,s8
    80207874:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80207878:	97d6                	add	a5,a5,s5
    8020787a:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    8020787e:	2601                	sext.w	a2,a2
    80207880:	8556                	mv	a0,s5
    80207882:	ffff9097          	auipc	ra,0xffff9
    80207886:	f64080e7          	jalr	-156(ra) # 802007e6 <memmove>
    while (*path == '/') {
    8020788a:	0004c783          	lbu	a5,0(s1)
    8020788e:	01279763          	bne	a5,s2,8020789c <lookup_path+0x108>
        path++;
    80207892:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80207894:	0004c783          	lbu	a5,0(s1)
    80207898:	ff278de3          	beq	a5,s2,80207892 <lookup_path+0xfe>
        elock(entry);
    8020789c:	854e                	mv	a0,s3
    8020789e:	00000097          	auipc	ra,0x0
    802078a2:	872080e7          	jalr	-1934(ra) # 80207110 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    802078a6:	1009c783          	lbu	a5,256(s3)
    802078aa:	8bc1                	andi	a5,a5,16
    802078ac:	dbb9                	beqz	a5,80207802 <lookup_path+0x6e>
        if (parent && *path == '\0') {
    802078ae:	000b0563          	beqz	s6,802078b8 <lookup_path+0x124>
    802078b2:	0004c783          	lbu	a5,0(s1)
    802078b6:	dfb5                	beqz	a5,80207832 <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    802078b8:	4601                	li	a2,0
    802078ba:	85d6                	mv	a1,s5
    802078bc:	854e                	mv	a0,s3
    802078be:	00000097          	auipc	ra,0x0
    802078c2:	c1a080e7          	jalr	-998(ra) # 802074d8 <dirlookup>
    802078c6:	8a2a                	mv	s4,a0
    802078c8:	dd3d                	beqz	a0,80207846 <lookup_path+0xb2>
        eunlock(entry);
    802078ca:	854e                	mv	a0,s3
    802078cc:	00000097          	auipc	ra,0x0
    802078d0:	87a080e7          	jalr	-1926(ra) # 80207146 <eunlock>
        eput(entry);
    802078d4:	854e                	mv	a0,s3
    802078d6:	00000097          	auipc	ra,0x0
    802078da:	8be080e7          	jalr	-1858(ra) # 80207194 <eput>
        entry = next;
    802078de:	89d2                	mv	s3,s4
    while (*path == '/') {
    802078e0:	0004c783          	lbu	a5,0(s1)
    802078e4:	05279463          	bne	a5,s2,8020792c <lookup_path+0x198>
        path++;
    802078e8:	0485                	addi	s1,s1,1
    while (*path == '/') {
    802078ea:	0004c783          	lbu	a5,0(s1)
    802078ee:	ff278de3          	beq	a5,s2,802078e8 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    802078f2:	cb99                	beqz	a5,80207908 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    802078f4:	85a6                	mv	a1,s1
    802078f6:	f72788e3          	beq	a5,s2,80207866 <lookup_path+0xd2>
    802078fa:	d7b5                	beqz	a5,80207866 <lookup_path+0xd2>
        path++;
    802078fc:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    802078fe:	0004c783          	lbu	a5,0(s1)
    80207902:	ff279ce3          	bne	a5,s2,802078fa <lookup_path+0x166>
    80207906:	b785                	j	80207866 <lookup_path+0xd2>
    if (parent) {
    80207908:	000b1763          	bnez	s6,80207916 <lookup_path+0x182>
    8020790c:	7942                	ld	s2,48(sp)
    8020790e:	7a02                	ld	s4,32(sp)
    80207910:	6ba2                	ld	s7,8(sp)
    80207912:	6c02                	ld	s8,0(sp)
    80207914:	b731                	j	80207820 <lookup_path+0x8c>
        eput(entry);
    80207916:	854e                	mv	a0,s3
    80207918:	00000097          	auipc	ra,0x0
    8020791c:	87c080e7          	jalr	-1924(ra) # 80207194 <eput>
        return NULL;
    80207920:	4981                	li	s3,0
    80207922:	7942                	ld	s2,48(sp)
    80207924:	7a02                	ld	s4,32(sp)
    80207926:	6ba2                	ld	s7,8(sp)
    80207928:	6c02                	ld	s8,0(sp)
    8020792a:	bddd                	j	80207820 <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    8020792c:	dff1                	beqz	a5,80207908 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    8020792e:	0004c783          	lbu	a5,0(s1)
    80207932:	85a6                	mv	a1,s1
    80207934:	b7d9                	j	802078fa <lookup_path+0x166>

0000000080207936 <ename>:

struct dirent *ename(char *path)
{
    80207936:	716d                	addi	sp,sp,-272
    80207938:	e606                	sd	ra,264(sp)
    8020793a:	e222                	sd	s0,256(sp)
    8020793c:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    8020793e:	ef040613          	addi	a2,s0,-272
    80207942:	4581                	li	a1,0
    80207944:	00000097          	auipc	ra,0x0
    80207948:	e50080e7          	jalr	-432(ra) # 80207794 <lookup_path>
}
    8020794c:	60b2                	ld	ra,264(sp)
    8020794e:	6412                	ld	s0,256(sp)
    80207950:	6151                	addi	sp,sp,272
    80207952:	8082                	ret

0000000080207954 <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80207954:	1141                	addi	sp,sp,-16
    80207956:	e406                	sd	ra,8(sp)
    80207958:	e022                	sd	s0,0(sp)
    8020795a:	0800                	addi	s0,sp,16
    8020795c:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    8020795e:	4585                	li	a1,1
    80207960:	00000097          	auipc	ra,0x0
    80207964:	e34080e7          	jalr	-460(ra) # 80207794 <lookup_path>
}
    80207968:	60a2                	ld	ra,8(sp)
    8020796a:	6402                	ld	s0,0(sp)
    8020796c:	0141                	addi	sp,sp,16
    8020796e:	8082                	ret

0000000080207970 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80207970:	1141                	addi	sp,sp,-16
    80207972:	e422                	sd	s0,8(sp)
    80207974:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80207976:	00fc37b7          	lui	a5,0xfc3
    8020797a:	07ba                	slli	a5,a5,0xe
    8020797c:	4705                	li	a4,1
    8020797e:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80207980:	00fc37b7          	lui	a5,0xfc3
    80207984:	07ba                	slli	a5,a5,0xe
    80207986:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80207988:	6422                	ld	s0,8(sp)
    8020798a:	0141                	addi	sp,sp,16
    8020798c:	8082                	ret

000000008020798e <plicinithart>:

void
plicinithart(void)
{
    8020798e:	1141                	addi	sp,sp,-16
    80207990:	e406                	sd	ra,8(sp)
    80207992:	e022                	sd	s0,0(sp)
    80207994:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80207996:	ffffa097          	auipc	ra,0xffffa
    8020799a:	246080e7          	jalr	582(ra) # 80201bdc <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    8020799e:	0085171b          	slliw	a4,a0,0x8
    802079a2:	01f867b7          	lui	a5,0x1f86
    802079a6:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    802079a8:	07b6                	slli	a5,a5,0xd
    802079aa:	97ba                	add	a5,a5,a4
    802079ac:	40200713          	li	a4,1026
    802079b0:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    802079b4:	00d5151b          	slliw	a0,a0,0xd
    802079b8:	03f0c7b7          	lui	a5,0x3f0c
    802079bc:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802079c0:	07b2                	slli	a5,a5,0xc
    802079c2:	97aa                	add	a5,a5,a0
    802079c4:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    802079c8:	60a2                	ld	ra,8(sp)
    802079ca:	6402                	ld	s0,0(sp)
    802079cc:	0141                	addi	sp,sp,16
    802079ce:	8082                	ret

00000000802079d0 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    802079d0:	1141                	addi	sp,sp,-16
    802079d2:	e406                	sd	ra,8(sp)
    802079d4:	e022                	sd	s0,0(sp)
    802079d6:	0800                	addi	s0,sp,16
  int hart = cpuid();
    802079d8:	ffffa097          	auipc	ra,0xffffa
    802079dc:	204080e7          	jalr	516(ra) # 80201bdc <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    802079e0:	00d5151b          	slliw	a0,a0,0xd
    802079e4:	03f0c7b7          	lui	a5,0x3f0c
    802079e8:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802079ec:	07b2                	slli	a5,a5,0xc
    802079ee:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    802079f0:	43c8                	lw	a0,4(a5)
    802079f2:	60a2                	ld	ra,8(sp)
    802079f4:	6402                	ld	s0,0(sp)
    802079f6:	0141                	addi	sp,sp,16
    802079f8:	8082                	ret

00000000802079fa <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    802079fa:	1101                	addi	sp,sp,-32
    802079fc:	ec06                	sd	ra,24(sp)
    802079fe:	e822                	sd	s0,16(sp)
    80207a00:	e426                	sd	s1,8(sp)
    80207a02:	1000                	addi	s0,sp,32
    80207a04:	84aa                	mv	s1,a0
  int hart = cpuid();
    80207a06:	ffffa097          	auipc	ra,0xffffa
    80207a0a:	1d6080e7          	jalr	470(ra) # 80201bdc <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80207a0e:	00d5151b          	slliw	a0,a0,0xd
    80207a12:	03f0c7b7          	lui	a5,0x3f0c
    80207a16:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80207a1a:	07b2                	slli	a5,a5,0xc
    80207a1c:	97aa                	add	a5,a5,a0
    80207a1e:	c3c4                	sw	s1,4(a5)
  #endif
}
    80207a20:	60e2                	ld	ra,24(sp)
    80207a22:	6442                	ld	s0,16(sp)
    80207a24:	64a2                	ld	s1,8(sp)
    80207a26:	6105                	addi	sp,sp,32
    80207a28:	8082                	ret

0000000080207a2a <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80207a2a:	715d                	addi	sp,sp,-80
    80207a2c:	e486                	sd	ra,72(sp)
    80207a2e:	e0a2                	sd	s0,64(sp)
    80207a30:	fc26                	sd	s1,56(sp)
    80207a32:	f84a                	sd	s2,48(sp)
    80207a34:	f44e                	sd	s3,40(sp)
    80207a36:	f052                	sd	s4,32(sp)
    80207a38:	0880                	addi	s0,sp,80
    80207a3a:	8a2a                	mv	s4,a0
    80207a3c:	84ae                	mv	s1,a1
    80207a3e:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80207a40:	00029517          	auipc	a0,0x29
    80207a44:	7e050513          	addi	a0,a0,2016 # 80231220 <cons>
    80207a48:	ffff9097          	auipc	ra,0xffff9
    80207a4c:	ca6080e7          	jalr	-858(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80207a50:	05305263          	blez	s3,80207a94 <consolewrite+0x6a>
    80207a54:	ec56                	sd	s5,24(sp)
    80207a56:	e85a                	sd	s6,16(sp)
    80207a58:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80207a5a:	fbf40b13          	addi	s6,s0,-65
    80207a5e:	5afd                	li	s5,-1
    80207a60:	4685                	li	a3,1
    80207a62:	8626                	mv	a2,s1
    80207a64:	85d2                	mv	a1,s4
    80207a66:	855a                	mv	a0,s6
    80207a68:	ffffb097          	auipc	ra,0xffffb
    80207a6c:	d3a080e7          	jalr	-710(ra) # 802027a2 <either_copyin>
    80207a70:	03550463          	beq	a0,s5,80207a98 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80207a74:	fbf44503          	lbu	a0,-65(s0)
    80207a78:	4581                	li	a1,0
    80207a7a:	4601                	li	a2,0
    80207a7c:	4681                	li	a3,0
    80207a7e:	4885                	li	a7,1
    80207a80:	00000073          	ecall
  for(i = 0; i < n; i++){
    80207a84:	2905                	addiw	s2,s2,1
    80207a86:	0485                	addi	s1,s1,1
    80207a88:	fd299ce3          	bne	s3,s2,80207a60 <consolewrite+0x36>
    80207a8c:	894e                	mv	s2,s3
    80207a8e:	6ae2                	ld	s5,24(sp)
    80207a90:	6b42                	ld	s6,16(sp)
    80207a92:	a029                	j	80207a9c <consolewrite+0x72>
    80207a94:	4901                	li	s2,0
    80207a96:	a019                	j	80207a9c <consolewrite+0x72>
    80207a98:	6ae2                	ld	s5,24(sp)
    80207a9a:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80207a9c:	00029517          	auipc	a0,0x29
    80207aa0:	78450513          	addi	a0,a0,1924 # 80231220 <cons>
    80207aa4:	ffff9097          	auipc	ra,0xffff9
    80207aa8:	c9e080e7          	jalr	-866(ra) # 80200742 <release>

  return i;
}
    80207aac:	854a                	mv	a0,s2
    80207aae:	60a6                	ld	ra,72(sp)
    80207ab0:	6406                	ld	s0,64(sp)
    80207ab2:	74e2                	ld	s1,56(sp)
    80207ab4:	7942                	ld	s2,48(sp)
    80207ab6:	79a2                	ld	s3,40(sp)
    80207ab8:	7a02                	ld	s4,32(sp)
    80207aba:	6161                	addi	sp,sp,80
    80207abc:	8082                	ret

0000000080207abe <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80207abe:	711d                	addi	sp,sp,-96
    80207ac0:	ec86                	sd	ra,88(sp)
    80207ac2:	e8a2                	sd	s0,80(sp)
    80207ac4:	e4a6                	sd	s1,72(sp)
    80207ac6:	e0ca                	sd	s2,64(sp)
    80207ac8:	fc4e                	sd	s3,56(sp)
    80207aca:	f852                	sd	s4,48(sp)
    80207acc:	f456                	sd	s5,40(sp)
    80207ace:	f05a                	sd	s6,32(sp)
    80207ad0:	1080                	addi	s0,sp,96
    80207ad2:	8aaa                	mv	s5,a0
    80207ad4:	8a2e                	mv	s4,a1
    80207ad6:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80207ad8:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80207adc:	00029517          	auipc	a0,0x29
    80207ae0:	74450513          	addi	a0,a0,1860 # 80231220 <cons>
    80207ae4:	ffff9097          	auipc	ra,0xffff9
    80207ae8:	c0a080e7          	jalr	-1014(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80207aec:	00029497          	auipc	s1,0x29
    80207af0:	73448493          	addi	s1,s1,1844 # 80231220 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80207af4:	00029917          	auipc	s2,0x29
    80207af8:	7c490913          	addi	s2,s2,1988 # 802312b8 <cons+0x98>
  while(n > 0){
    80207afc:	0d305463          	blez	s3,80207bc4 <consoleread+0x106>
    while(cons.r == cons.w){
    80207b00:	0984a783          	lw	a5,152(s1)
    80207b04:	09c4a703          	lw	a4,156(s1)
    80207b08:	0af71963          	bne	a4,a5,80207bba <consoleread+0xfc>
      if(myproc()->killed){
    80207b0c:	ffffa097          	auipc	ra,0xffffa
    80207b10:	0fc080e7          	jalr	252(ra) # 80201c08 <myproc>
    80207b14:	591c                	lw	a5,48(a0)
    80207b16:	e7ad                	bnez	a5,80207b80 <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80207b18:	85a6                	mv	a1,s1
    80207b1a:	854a                	mv	a0,s2
    80207b1c:	ffffb097          	auipc	ra,0xffffb
    80207b20:	9fa080e7          	jalr	-1542(ra) # 80202516 <sleep>
    while(cons.r == cons.w){
    80207b24:	0984a783          	lw	a5,152(s1)
    80207b28:	09c4a703          	lw	a4,156(s1)
    80207b2c:	fef700e3          	beq	a4,a5,80207b0c <consoleread+0x4e>
    80207b30:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    80207b32:	00029717          	auipc	a4,0x29
    80207b36:	6ee70713          	addi	a4,a4,1774 # 80231220 <cons>
    80207b3a:	0017869b          	addiw	a3,a5,1
    80207b3e:	08d72c23          	sw	a3,152(a4)
    80207b42:	07f7f693          	andi	a3,a5,127
    80207b46:	9736                	add	a4,a4,a3
    80207b48:	01874703          	lbu	a4,24(a4)
    80207b4c:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    80207b50:	4691                	li	a3,4
    80207b52:	04db8a63          	beq	s7,a3,80207ba6 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80207b56:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80207b5a:	4685                	li	a3,1
    80207b5c:	faf40613          	addi	a2,s0,-81
    80207b60:	85d2                	mv	a1,s4
    80207b62:	8556                	mv	a0,s5
    80207b64:	ffffb097          	auipc	ra,0xffffb
    80207b68:	c08080e7          	jalr	-1016(ra) # 8020276c <either_copyout>
    80207b6c:	57fd                	li	a5,-1
    80207b6e:	04f50a63          	beq	a0,a5,80207bc2 <consoleread+0x104>
      break;

    dst++;
    80207b72:	0a05                	addi	s4,s4,1
    --n;
    80207b74:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80207b76:	47a9                	li	a5,10
    80207b78:	06fb8163          	beq	s7,a5,80207bda <consoleread+0x11c>
    80207b7c:	6be2                	ld	s7,24(sp)
    80207b7e:	bfbd                	j	80207afc <consoleread+0x3e>
        release(&cons.lock);
    80207b80:	00029517          	auipc	a0,0x29
    80207b84:	6a050513          	addi	a0,a0,1696 # 80231220 <cons>
    80207b88:	ffff9097          	auipc	ra,0xffff9
    80207b8c:	bba080e7          	jalr	-1094(ra) # 80200742 <release>
        return -1;
    80207b90:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80207b92:	60e6                	ld	ra,88(sp)
    80207b94:	6446                	ld	s0,80(sp)
    80207b96:	64a6                	ld	s1,72(sp)
    80207b98:	6906                	ld	s2,64(sp)
    80207b9a:	79e2                	ld	s3,56(sp)
    80207b9c:	7a42                	ld	s4,48(sp)
    80207b9e:	7aa2                	ld	s5,40(sp)
    80207ba0:	7b02                	ld	s6,32(sp)
    80207ba2:	6125                	addi	sp,sp,96
    80207ba4:	8082                	ret
      if(n < target){
    80207ba6:	0009871b          	sext.w	a4,s3
    80207baa:	01677a63          	bgeu	a4,s6,80207bbe <consoleread+0x100>
        cons.r--;
    80207bae:	00029717          	auipc	a4,0x29
    80207bb2:	70f72523          	sw	a5,1802(a4) # 802312b8 <cons+0x98>
    80207bb6:	6be2                	ld	s7,24(sp)
    80207bb8:	a031                	j	80207bc4 <consoleread+0x106>
    80207bba:	ec5e                	sd	s7,24(sp)
    80207bbc:	bf9d                	j	80207b32 <consoleread+0x74>
    80207bbe:	6be2                	ld	s7,24(sp)
    80207bc0:	a011                	j	80207bc4 <consoleread+0x106>
    80207bc2:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80207bc4:	00029517          	auipc	a0,0x29
    80207bc8:	65c50513          	addi	a0,a0,1628 # 80231220 <cons>
    80207bcc:	ffff9097          	auipc	ra,0xffff9
    80207bd0:	b76080e7          	jalr	-1162(ra) # 80200742 <release>
  return target - n;
    80207bd4:	413b053b          	subw	a0,s6,s3
    80207bd8:	bf6d                	j	80207b92 <consoleread+0xd4>
    80207bda:	6be2                	ld	s7,24(sp)
    80207bdc:	b7e5                	j	80207bc4 <consoleread+0x106>

0000000080207bde <consputc>:
void consputc(int c) {
    80207bde:	1141                	addi	sp,sp,-16
    80207be0:	e422                	sd	s0,8(sp)
    80207be2:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80207be4:	10000793          	li	a5,256
    80207be8:	00f50b63          	beq	a0,a5,80207bfe <consputc+0x20>
    80207bec:	4581                	li	a1,0
    80207bee:	4601                	li	a2,0
    80207bf0:	4681                	li	a3,0
    80207bf2:	4885                	li	a7,1
    80207bf4:	00000073          	ecall
}
    80207bf8:	6422                	ld	s0,8(sp)
    80207bfa:	0141                	addi	sp,sp,16
    80207bfc:	8082                	ret
    80207bfe:	4521                	li	a0,8
    80207c00:	4581                	li	a1,0
    80207c02:	4601                	li	a2,0
    80207c04:	4681                	li	a3,0
    80207c06:	4885                	li	a7,1
    80207c08:	00000073          	ecall
    80207c0c:	02000513          	li	a0,32
    80207c10:	00000073          	ecall
    80207c14:	4521                	li	a0,8
    80207c16:	00000073          	ecall
}
    80207c1a:	bff9                	j	80207bf8 <consputc+0x1a>

0000000080207c1c <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80207c1c:	1101                	addi	sp,sp,-32
    80207c1e:	ec06                	sd	ra,24(sp)
    80207c20:	e822                	sd	s0,16(sp)
    80207c22:	e426                	sd	s1,8(sp)
    80207c24:	1000                	addi	s0,sp,32
    80207c26:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80207c28:	00029517          	auipc	a0,0x29
    80207c2c:	5f850513          	addi	a0,a0,1528 # 80231220 <cons>
    80207c30:	ffff9097          	auipc	ra,0xffff9
    80207c34:	abe080e7          	jalr	-1346(ra) # 802006ee <acquire>

  switch(c){
    80207c38:	47d5                	li	a5,21
    80207c3a:	0af48563          	beq	s1,a5,80207ce4 <consoleintr+0xc8>
    80207c3e:	0297c963          	blt	a5,s1,80207c70 <consoleintr+0x54>
    80207c42:	47a1                	li	a5,8
    80207c44:	0ef48c63          	beq	s1,a5,80207d3c <consoleintr+0x120>
    80207c48:	47c1                	li	a5,16
    80207c4a:	10f49f63          	bne	s1,a5,80207d68 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    80207c4e:	ffffb097          	auipc	ra,0xffffb
    80207c52:	b88080e7          	jalr	-1144(ra) # 802027d6 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80207c56:	00029517          	auipc	a0,0x29
    80207c5a:	5ca50513          	addi	a0,a0,1482 # 80231220 <cons>
    80207c5e:	ffff9097          	auipc	ra,0xffff9
    80207c62:	ae4080e7          	jalr	-1308(ra) # 80200742 <release>
}
    80207c66:	60e2                	ld	ra,24(sp)
    80207c68:	6442                	ld	s0,16(sp)
    80207c6a:	64a2                	ld	s1,8(sp)
    80207c6c:	6105                	addi	sp,sp,32
    80207c6e:	8082                	ret
  switch(c){
    80207c70:	07f00793          	li	a5,127
    80207c74:	0cf48463          	beq	s1,a5,80207d3c <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207c78:	00029717          	auipc	a4,0x29
    80207c7c:	5a870713          	addi	a4,a4,1448 # 80231220 <cons>
    80207c80:	0a072783          	lw	a5,160(a4)
    80207c84:	09872703          	lw	a4,152(a4)
    80207c88:	9f99                	subw	a5,a5,a4
    80207c8a:	07f00713          	li	a4,127
    80207c8e:	fcf764e3          	bltu	a4,a5,80207c56 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    80207c92:	47b5                	li	a5,13
    80207c94:	0cf48d63          	beq	s1,a5,80207d6e <consoleintr+0x152>
      consputc(c);
    80207c98:	8526                	mv	a0,s1
    80207c9a:	00000097          	auipc	ra,0x0
    80207c9e:	f44080e7          	jalr	-188(ra) # 80207bde <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80207ca2:	00029797          	auipc	a5,0x29
    80207ca6:	57e78793          	addi	a5,a5,1406 # 80231220 <cons>
    80207caa:	0a07a703          	lw	a4,160(a5)
    80207cae:	0017069b          	addiw	a3,a4,1
    80207cb2:	0006861b          	sext.w	a2,a3
    80207cb6:	0ad7a023          	sw	a3,160(a5)
    80207cba:	07f77713          	andi	a4,a4,127
    80207cbe:	97ba                	add	a5,a5,a4
    80207cc0:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    80207cc4:	47a9                	li	a5,10
    80207cc6:	0cf48b63          	beq	s1,a5,80207d9c <consoleintr+0x180>
    80207cca:	4791                	li	a5,4
    80207ccc:	0cf48863          	beq	s1,a5,80207d9c <consoleintr+0x180>
    80207cd0:	00029797          	auipc	a5,0x29
    80207cd4:	5e87a783          	lw	a5,1512(a5) # 802312b8 <cons+0x98>
    80207cd8:	0807879b          	addiw	a5,a5,128
    80207cdc:	f6f61de3          	bne	a2,a5,80207c56 <consoleintr+0x3a>
    80207ce0:	863e                	mv	a2,a5
    80207ce2:	a86d                	j	80207d9c <consoleintr+0x180>
    80207ce4:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80207ce6:	00029717          	auipc	a4,0x29
    80207cea:	53a70713          	addi	a4,a4,1338 # 80231220 <cons>
    80207cee:	0a072783          	lw	a5,160(a4)
    80207cf2:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207cf6:	00029497          	auipc	s1,0x29
    80207cfa:	52a48493          	addi	s1,s1,1322 # 80231220 <cons>
    while(cons.e != cons.w &&
    80207cfe:	4929                	li	s2,10
    80207d00:	02f70a63          	beq	a4,a5,80207d34 <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207d04:	37fd                	addiw	a5,a5,-1
    80207d06:	07f7f713          	andi	a4,a5,127
    80207d0a:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80207d0c:	01874703          	lbu	a4,24(a4)
    80207d10:	03270463          	beq	a4,s2,80207d38 <consoleintr+0x11c>
      cons.e--;
    80207d14:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80207d18:	10000513          	li	a0,256
    80207d1c:	00000097          	auipc	ra,0x0
    80207d20:	ec2080e7          	jalr	-318(ra) # 80207bde <consputc>
    while(cons.e != cons.w &&
    80207d24:	0a04a783          	lw	a5,160(s1)
    80207d28:	09c4a703          	lw	a4,156(s1)
    80207d2c:	fcf71ce3          	bne	a4,a5,80207d04 <consoleintr+0xe8>
    80207d30:	6902                	ld	s2,0(sp)
    80207d32:	b715                	j	80207c56 <consoleintr+0x3a>
    80207d34:	6902                	ld	s2,0(sp)
    80207d36:	b705                	j	80207c56 <consoleintr+0x3a>
    80207d38:	6902                	ld	s2,0(sp)
    80207d3a:	bf31                	j	80207c56 <consoleintr+0x3a>
    if(cons.e != cons.w){
    80207d3c:	00029717          	auipc	a4,0x29
    80207d40:	4e470713          	addi	a4,a4,1252 # 80231220 <cons>
    80207d44:	0a072783          	lw	a5,160(a4)
    80207d48:	09c72703          	lw	a4,156(a4)
    80207d4c:	f0f705e3          	beq	a4,a5,80207c56 <consoleintr+0x3a>
      cons.e--;
    80207d50:	37fd                	addiw	a5,a5,-1
    80207d52:	00029717          	auipc	a4,0x29
    80207d56:	56f72723          	sw	a5,1390(a4) # 802312c0 <cons+0xa0>
      consputc(BACKSPACE);
    80207d5a:	10000513          	li	a0,256
    80207d5e:	00000097          	auipc	ra,0x0
    80207d62:	e80080e7          	jalr	-384(ra) # 80207bde <consputc>
    80207d66:	bdc5                	j	80207c56 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207d68:	ee0487e3          	beqz	s1,80207c56 <consoleintr+0x3a>
    80207d6c:	b731                	j	80207c78 <consoleintr+0x5c>
      consputc(c);
    80207d6e:	4529                	li	a0,10
    80207d70:	00000097          	auipc	ra,0x0
    80207d74:	e6e080e7          	jalr	-402(ra) # 80207bde <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80207d78:	00029797          	auipc	a5,0x29
    80207d7c:	4a878793          	addi	a5,a5,1192 # 80231220 <cons>
    80207d80:	0a07a703          	lw	a4,160(a5)
    80207d84:	0017069b          	addiw	a3,a4,1
    80207d88:	0006861b          	sext.w	a2,a3
    80207d8c:	0ad7a023          	sw	a3,160(a5)
    80207d90:	07f77713          	andi	a4,a4,127
    80207d94:	97ba                	add	a5,a5,a4
    80207d96:	4729                	li	a4,10
    80207d98:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    80207d9c:	00029797          	auipc	a5,0x29
    80207da0:	52c7a023          	sw	a2,1312(a5) # 802312bc <cons+0x9c>
        wakeup(&cons.r);
    80207da4:	00029517          	auipc	a0,0x29
    80207da8:	51450513          	addi	a0,a0,1300 # 802312b8 <cons+0x98>
    80207dac:	ffffb097          	auipc	ra,0xffffb
    80207db0:	8e6080e7          	jalr	-1818(ra) # 80202692 <wakeup>
    80207db4:	b54d                	j	80207c56 <consoleintr+0x3a>

0000000080207db6 <consoleinit>:

void
consoleinit(void)
{
    80207db6:	1101                	addi	sp,sp,-32
    80207db8:	ec06                	sd	ra,24(sp)
    80207dba:	e822                	sd	s0,16(sp)
    80207dbc:	e426                	sd	s1,8(sp)
    80207dbe:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    80207dc0:	00029497          	auipc	s1,0x29
    80207dc4:	46048493          	addi	s1,s1,1120 # 80231220 <cons>
    80207dc8:	00003597          	auipc	a1,0x3
    80207dcc:	fc858593          	addi	a1,a1,-56 # 8020ad90 <etext+0xd90>
    80207dd0:	8526                	mv	a0,s1
    80207dd2:	ffff9097          	auipc	ra,0xffff9
    80207dd6:	8d8080e7          	jalr	-1832(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    80207dda:	0804ac23          	sw	zero,152(s1)
    80207dde:	0804ae23          	sw	zero,156(s1)
    80207de2:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80207de6:	00009797          	auipc	a5,0x9
    80207dea:	0e27b783          	ld	a5,226(a5) # 80210ec8 <_GLOBAL_OFFSET_TABLE_+0x58>
    80207dee:	00000717          	auipc	a4,0x0
    80207df2:	cd070713          	addi	a4,a4,-816 # 80207abe <consoleread>
    80207df6:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207df8:	00000717          	auipc	a4,0x0
    80207dfc:	c3270713          	addi	a4,a4,-974 # 80207a2a <consolewrite>
    80207e00:	ef98                	sd	a4,24(a5)
}
    80207e02:	60e2                	ld	ra,24(sp)
    80207e04:	6442                	ld	s0,16(sp)
    80207e06:	64a2                	ld	s1,8(sp)
    80207e08:	6105                	addi	sp,sp,32
    80207e0a:	8082                	ret

0000000080207e0c <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80207e0c:	1141                	addi	sp,sp,-16
    80207e0e:	e406                	sd	ra,8(sp)
    80207e10:	e022                	sd	s0,0(sp)
    80207e12:	0800                	addi	s0,sp,16
  if(i >= NUM)
    80207e14:	479d                	li	a5,7
    80207e16:	04a7cb63          	blt	a5,a0,80207e6c <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80207e1a:	0002a717          	auipc	a4,0x2a
    80207e1e:	1e670713          	addi	a4,a4,486 # 80232000 <disk>
    80207e22:	972a                	add	a4,a4,a0
    80207e24:	6789                	lui	a5,0x2
    80207e26:	97ba                	add	a5,a5,a4
    80207e28:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80207e2c:	eba1                	bnez	a5,80207e7c <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80207e2e:	00451713          	slli	a4,a0,0x4
    80207e32:	0002c797          	auipc	a5,0x2c
    80207e36:	1ce7b783          	ld	a5,462(a5) # 80234000 <disk+0x2000>
    80207e3a:	97ba                	add	a5,a5,a4
    80207e3c:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    80207e40:	0002a717          	auipc	a4,0x2a
    80207e44:	1c070713          	addi	a4,a4,448 # 80232000 <disk>
    80207e48:	972a                	add	a4,a4,a0
    80207e4a:	6789                	lui	a5,0x2
    80207e4c:	97ba                	add	a5,a5,a4
    80207e4e:	4705                	li	a4,1
    80207e50:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    80207e54:	0002c517          	auipc	a0,0x2c
    80207e58:	1c450513          	addi	a0,a0,452 # 80234018 <disk+0x2018>
    80207e5c:	ffffb097          	auipc	ra,0xffffb
    80207e60:	836080e7          	jalr	-1994(ra) # 80202692 <wakeup>
}
    80207e64:	60a2                	ld	ra,8(sp)
    80207e66:	6402                	ld	s0,0(sp)
    80207e68:	0141                	addi	sp,sp,16
    80207e6a:	8082                	ret
    panic("virtio_disk_intr 1");
    80207e6c:	00003517          	auipc	a0,0x3
    80207e70:	f2c50513          	addi	a0,a0,-212 # 8020ad98 <etext+0xd98>
    80207e74:	ffff8097          	auipc	ra,0xffff8
    80207e78:	2d0080e7          	jalr	720(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    80207e7c:	00003517          	auipc	a0,0x3
    80207e80:	f3450513          	addi	a0,a0,-204 # 8020adb0 <etext+0xdb0>
    80207e84:	ffff8097          	auipc	ra,0xffff8
    80207e88:	2c0080e7          	jalr	704(ra) # 80200144 <panic>

0000000080207e8c <virtio_disk_init>:
{
    80207e8c:	1141                	addi	sp,sp,-16
    80207e8e:	e406                	sd	ra,8(sp)
    80207e90:	e022                	sd	s0,0(sp)
    80207e92:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    80207e94:	00003597          	auipc	a1,0x3
    80207e98:	f3458593          	addi	a1,a1,-204 # 8020adc8 <etext+0xdc8>
    80207e9c:	0002c517          	auipc	a0,0x2c
    80207ea0:	20c50513          	addi	a0,a0,524 # 802340a8 <disk+0x20a8>
    80207ea4:	ffff9097          	auipc	ra,0xffff9
    80207ea8:	806080e7          	jalr	-2042(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80207eac:	03f107b7          	lui	a5,0x3f10
    80207eb0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207eb2:	07b2                	slli	a5,a5,0xc
    80207eb4:	4398                	lw	a4,0(a5)
    80207eb6:	2701                	sext.w	a4,a4
    80207eb8:	747277b7          	lui	a5,0x74727
    80207ebc:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    80207ec0:	12f71563          	bne	a4,a5,80207fea <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207ec4:	03f107b7          	lui	a5,0x3f10
    80207ec8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207eca:	07b2                	slli	a5,a5,0xc
    80207ecc:	0791                	addi	a5,a5,4
    80207ece:	439c                	lw	a5,0(a5)
    80207ed0:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80207ed2:	4705                	li	a4,1
    80207ed4:	10e79b63          	bne	a5,a4,80207fea <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207ed8:	03f107b7          	lui	a5,0x3f10
    80207edc:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207ede:	07b2                	slli	a5,a5,0xc
    80207ee0:	07a1                	addi	a5,a5,8
    80207ee2:	439c                	lw	a5,0(a5)
    80207ee4:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207ee6:	4709                	li	a4,2
    80207ee8:	10e79163          	bne	a5,a4,80207fea <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80207eec:	03f107b7          	lui	a5,0x3f10
    80207ef0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207ef2:	07b2                	slli	a5,a5,0xc
    80207ef4:	47d8                	lw	a4,12(a5)
    80207ef6:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207ef8:	554d47b7          	lui	a5,0x554d4
    80207efc:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    80207f00:	0ef71563          	bne	a4,a5,80207fea <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    80207f04:	03f107b7          	lui	a5,0x3f10
    80207f08:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f0a:	07b2                	slli	a5,a5,0xc
    80207f0c:	4705                	li	a4,1
    80207f0e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207f10:	470d                	li	a4,3
    80207f12:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80207f14:	03f10737          	lui	a4,0x3f10
    80207f18:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207f1a:	0732                	slli	a4,a4,0xc
    80207f1c:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80207f1e:	c7ffe737          	lui	a4,0xc7ffe
    80207f22:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc975f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80207f26:	8ef9                	and	a3,a3,a4
    80207f28:	03f10737          	lui	a4,0x3f10
    80207f2c:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207f2e:	0732                	slli	a4,a4,0xc
    80207f30:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207f32:	472d                	li	a4,11
    80207f34:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207f36:	473d                	li	a4,15
    80207f38:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80207f3a:	03f107b7          	lui	a5,0x3f10
    80207f3e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f40:	07b2                	slli	a5,a5,0xc
    80207f42:	6705                	lui	a4,0x1
    80207f44:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80207f46:	03f107b7          	lui	a5,0x3f10
    80207f4a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f4c:	07b2                	slli	a5,a5,0xc
    80207f4e:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    80207f52:	03f107b7          	lui	a5,0x3f10
    80207f56:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f58:	07b2                	slli	a5,a5,0xc
    80207f5a:	03478793          	addi	a5,a5,52
    80207f5e:	439c                	lw	a5,0(a5)
    80207f60:	2781                	sext.w	a5,a5
  if(max == 0)
    80207f62:	cfc1                	beqz	a5,80207ffa <virtio_disk_init+0x16e>
  if(max < NUM)
    80207f64:	471d                	li	a4,7
    80207f66:	0af77263          	bgeu	a4,a5,8020800a <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80207f6a:	03f107b7          	lui	a5,0x3f10
    80207f6e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f70:	07b2                	slli	a5,a5,0xc
    80207f72:	4721                	li	a4,8
    80207f74:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80207f76:	6609                	lui	a2,0x2
    80207f78:	4581                	li	a1,0
    80207f7a:	0002a517          	auipc	a0,0x2a
    80207f7e:	08650513          	addi	a0,a0,134 # 80232000 <disk>
    80207f82:	ffff9097          	auipc	ra,0xffff9
    80207f86:	808080e7          	jalr	-2040(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    80207f8a:	0002a697          	auipc	a3,0x2a
    80207f8e:	07668693          	addi	a3,a3,118 # 80232000 <disk>
    80207f92:	00c6d713          	srli	a4,a3,0xc
    80207f96:	2701                	sext.w	a4,a4
    80207f98:	03f107b7          	lui	a5,0x3f10
    80207f9c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207f9e:	07b2                	slli	a5,a5,0xc
    80207fa0:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    80207fa2:	0002c797          	auipc	a5,0x2c
    80207fa6:	05e78793          	addi	a5,a5,94 # 80234000 <disk+0x2000>
    80207faa:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    80207fac:	0002a717          	auipc	a4,0x2a
    80207fb0:	0d470713          	addi	a4,a4,212 # 80232080 <disk+0x80>
    80207fb4:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80207fb6:	0002b717          	auipc	a4,0x2b
    80207fba:	04a70713          	addi	a4,a4,74 # 80233000 <disk+0x1000>
    80207fbe:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    80207fc0:	4705                	li	a4,1
    80207fc2:	00e78c23          	sb	a4,24(a5)
    80207fc6:	00e78ca3          	sb	a4,25(a5)
    80207fca:	00e78d23          	sb	a4,26(a5)
    80207fce:	00e78da3          	sb	a4,27(a5)
    80207fd2:	00e78e23          	sb	a4,28(a5)
    80207fd6:	00e78ea3          	sb	a4,29(a5)
    80207fda:	00e78f23          	sb	a4,30(a5)
    80207fde:	00e78fa3          	sb	a4,31(a5)
}
    80207fe2:	60a2                	ld	ra,8(sp)
    80207fe4:	6402                	ld	s0,0(sp)
    80207fe6:	0141                	addi	sp,sp,16
    80207fe8:	8082                	ret
    panic("could not find virtio disk");
    80207fea:	00003517          	auipc	a0,0x3
    80207fee:	dee50513          	addi	a0,a0,-530 # 8020add8 <etext+0xdd8>
    80207ff2:	ffff8097          	auipc	ra,0xffff8
    80207ff6:	152080e7          	jalr	338(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207ffa:	00003517          	auipc	a0,0x3
    80207ffe:	dfe50513          	addi	a0,a0,-514 # 8020adf8 <etext+0xdf8>
    80208002:	ffff8097          	auipc	ra,0xffff8
    80208006:	142080e7          	jalr	322(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    8020800a:	00003517          	auipc	a0,0x3
    8020800e:	e0e50513          	addi	a0,a0,-498 # 8020ae18 <etext+0xe18>
    80208012:	ffff8097          	auipc	ra,0xffff8
    80208016:	132080e7          	jalr	306(ra) # 80200144 <panic>

000000008020801a <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    8020801a:	7119                	addi	sp,sp,-128
    8020801c:	fc86                	sd	ra,120(sp)
    8020801e:	f8a2                	sd	s0,112(sp)
    80208020:	f4a6                	sd	s1,104(sp)
    80208022:	f0ca                	sd	s2,96(sp)
    80208024:	ecce                	sd	s3,88(sp)
    80208026:	e8d2                	sd	s4,80(sp)
    80208028:	e4d6                	sd	s5,72(sp)
    8020802a:	e0da                	sd	s6,64(sp)
    8020802c:	fc5e                	sd	s7,56(sp)
    8020802e:	f862                	sd	s8,48(sp)
    80208030:	f466                	sd	s9,40(sp)
    80208032:	0100                	addi	s0,sp,128
    80208034:	8a2a                	mv	s4,a0
    80208036:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80208038:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    8020803c:	0002c517          	auipc	a0,0x2c
    80208040:	06c50513          	addi	a0,a0,108 # 802340a8 <disk+0x20a8>
    80208044:	ffff8097          	auipc	ra,0xffff8
    80208048:	6aa080e7          	jalr	1706(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    8020804c:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    8020804e:	44a1                	li	s1,8
      disk.free[i] = 0;
    80208050:	0002ab97          	auipc	s7,0x2a
    80208054:	fb0b8b93          	addi	s7,s7,-80 # 80232000 <disk>
    80208058:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    8020805a:	4a8d                	li	s5,3
    8020805c:	a88d                	j	802080ce <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    8020805e:	00fb8733          	add	a4,s7,a5
    80208062:	975a                	add	a4,a4,s6
    80208064:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80208068:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    8020806a:	0207c563          	bltz	a5,80208094 <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    8020806e:	2905                	addiw	s2,s2,1
    80208070:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    80208072:	19590f63          	beq	s2,s5,80208210 <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    80208076:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80208078:	0002c717          	auipc	a4,0x2c
    8020807c:	fa070713          	addi	a4,a4,-96 # 80234018 <disk+0x2018>
    80208080:	87ce                	mv	a5,s3
    if(disk.free[i]){
    80208082:	00074683          	lbu	a3,0(a4)
    80208086:	fee1                	bnez	a3,8020805e <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    80208088:	2785                	addiw	a5,a5,1
    8020808a:	0705                	addi	a4,a4,1
    8020808c:	fe979be3          	bne	a5,s1,80208082 <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    80208090:	57fd                	li	a5,-1
    80208092:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    80208094:	03205163          	blez	s2,802080b6 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80208098:	f9042503          	lw	a0,-112(s0)
    8020809c:	00000097          	auipc	ra,0x0
    802080a0:	d70080e7          	jalr	-656(ra) # 80207e0c <free_desc>
      for(int j = 0; j < i; j++)
    802080a4:	4785                	li	a5,1
    802080a6:	0127d863          	bge	a5,s2,802080b6 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802080aa:	f9442503          	lw	a0,-108(s0)
    802080ae:	00000097          	auipc	ra,0x0
    802080b2:	d5e080e7          	jalr	-674(ra) # 80207e0c <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802080b6:	0002c597          	auipc	a1,0x2c
    802080ba:	ff258593          	addi	a1,a1,-14 # 802340a8 <disk+0x20a8>
    802080be:	0002c517          	auipc	a0,0x2c
    802080c2:	f5a50513          	addi	a0,a0,-166 # 80234018 <disk+0x2018>
    802080c6:	ffffa097          	auipc	ra,0xffffa
    802080ca:	450080e7          	jalr	1104(ra) # 80202516 <sleep>
  for(int i = 0; i < 3; i++){
    802080ce:	f9040613          	addi	a2,s0,-112
    802080d2:	894e                	mv	s2,s3
    802080d4:	b74d                	j	80208076 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    802080d6:	0002c717          	auipc	a4,0x2c
    802080da:	f2a73703          	ld	a4,-214(a4) # 80234000 <disk+0x2000>
    802080de:	973e                	add	a4,a4,a5
    802080e0:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    802080e4:	0002a517          	auipc	a0,0x2a
    802080e8:	f1c50513          	addi	a0,a0,-228 # 80232000 <disk>
    802080ec:	0002c717          	auipc	a4,0x2c
    802080f0:	f1470713          	addi	a4,a4,-236 # 80234000 <disk+0x2000>
    802080f4:	6314                	ld	a3,0(a4)
    802080f6:	96be                	add	a3,a3,a5
    802080f8:	00c6d603          	lhu	a2,12(a3)
    802080fc:	00166613          	ori	a2,a2,1
    80208100:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    80208104:	f9842683          	lw	a3,-104(s0)
    80208108:	6310                	ld	a2,0(a4)
    8020810a:	97b2                	add	a5,a5,a2
    8020810c:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    80208110:	20048613          	addi	a2,s1,512
    80208114:	0612                	slli	a2,a2,0x4
    80208116:	962a                	add	a2,a2,a0
    80208118:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    8020811c:	00469793          	slli	a5,a3,0x4
    80208120:	630c                	ld	a1,0(a4)
    80208122:	95be                	add	a1,a1,a5
    80208124:	6689                	lui	a3,0x2
    80208126:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    8020812a:	96ce                	add	a3,a3,s3
    8020812c:	96aa                	add	a3,a3,a0
    8020812e:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    80208130:	6314                	ld	a3,0(a4)
    80208132:	96be                	add	a3,a3,a5
    80208134:	4585                	li	a1,1
    80208136:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80208138:	6314                	ld	a3,0(a4)
    8020813a:	96be                	add	a3,a3,a5
    8020813c:	4509                	li	a0,2
    8020813e:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    80208142:	6314                	ld	a3,0(a4)
    80208144:	97b6                	add	a5,a5,a3
    80208146:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    8020814a:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    8020814e:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    80208152:	6714                	ld	a3,8(a4)
    80208154:	0026d783          	lhu	a5,2(a3)
    80208158:	8b9d                	andi	a5,a5,7
    8020815a:	0789                	addi	a5,a5,2
    8020815c:	0786                	slli	a5,a5,0x1
    8020815e:	96be                	add	a3,a3,a5
    80208160:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    80208164:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80208168:	6718                	ld	a4,8(a4)
    8020816a:	00275783          	lhu	a5,2(a4)
    8020816e:	2785                	addiw	a5,a5,1
    80208170:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80208174:	03f107b7          	lui	a5,0x3f10
    80208178:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020817a:	07b2                	slli	a5,a5,0xc
    8020817c:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80208180:	004a2783          	lw	a5,4(s4)
    80208184:	02b79163          	bne	a5,a1,802081a6 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    80208188:	0002c917          	auipc	s2,0x2c
    8020818c:	f2090913          	addi	s2,s2,-224 # 802340a8 <disk+0x20a8>
  while(b->disk == 1) {
    80208190:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    80208192:	85ca                	mv	a1,s2
    80208194:	8552                	mv	a0,s4
    80208196:	ffffa097          	auipc	ra,0xffffa
    8020819a:	380080e7          	jalr	896(ra) # 80202516 <sleep>
  while(b->disk == 1) {
    8020819e:	004a2783          	lw	a5,4(s4)
    802081a2:	fe9788e3          	beq	a5,s1,80208192 <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    802081a6:	f9042483          	lw	s1,-112(s0)
    802081aa:	20048713          	addi	a4,s1,512
    802081ae:	0712                	slli	a4,a4,0x4
    802081b0:	0002a797          	auipc	a5,0x2a
    802081b4:	e5078793          	addi	a5,a5,-432 # 80232000 <disk>
    802081b8:	97ba                	add	a5,a5,a4
    802081ba:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802081be:	0002c917          	auipc	s2,0x2c
    802081c2:	e4290913          	addi	s2,s2,-446 # 80234000 <disk+0x2000>
    802081c6:	a019                	j	802081cc <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    802081c8:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802081cc:	8526                	mv	a0,s1
    802081ce:	00000097          	auipc	ra,0x0
    802081d2:	c3e080e7          	jalr	-962(ra) # 80207e0c <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802081d6:	0492                	slli	s1,s1,0x4
    802081d8:	00093783          	ld	a5,0(s2)
    802081dc:	97a6                	add	a5,a5,s1
    802081de:	00c7d703          	lhu	a4,12(a5)
    802081e2:	8b05                	andi	a4,a4,1
    802081e4:	f375                	bnez	a4,802081c8 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    802081e6:	0002c517          	auipc	a0,0x2c
    802081ea:	ec250513          	addi	a0,a0,-318 # 802340a8 <disk+0x20a8>
    802081ee:	ffff8097          	auipc	ra,0xffff8
    802081f2:	554080e7          	jalr	1364(ra) # 80200742 <release>
}
    802081f6:	70e6                	ld	ra,120(sp)
    802081f8:	7446                	ld	s0,112(sp)
    802081fa:	74a6                	ld	s1,104(sp)
    802081fc:	7906                	ld	s2,96(sp)
    802081fe:	69e6                	ld	s3,88(sp)
    80208200:	6a46                	ld	s4,80(sp)
    80208202:	6aa6                	ld	s5,72(sp)
    80208204:	6b06                	ld	s6,64(sp)
    80208206:	7be2                	ld	s7,56(sp)
    80208208:	7c42                	ld	s8,48(sp)
    8020820a:	7ca2                	ld	s9,40(sp)
    8020820c:	6109                	addi	sp,sp,128
    8020820e:	8082                	ret
  if(write)
    80208210:	018037b3          	snez	a5,s8
    80208214:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80208218:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    8020821c:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    80208220:	ffffa097          	auipc	ra,0xffffa
    80208224:	9e8080e7          	jalr	-1560(ra) # 80201c08 <myproc>
    80208228:	f9042483          	lw	s1,-112(s0)
    8020822c:	00449993          	slli	s3,s1,0x4
    80208230:	0002c917          	auipc	s2,0x2c
    80208234:	dd090913          	addi	s2,s2,-560 # 80234000 <disk+0x2000>
    80208238:	00093a83          	ld	s5,0(s2)
    8020823c:	9ace                	add	s5,s5,s3
    8020823e:	f8040593          	addi	a1,s0,-128
    80208242:	6d28                	ld	a0,88(a0)
    80208244:	ffff9097          	auipc	ra,0xffff9
    80208248:	9cc080e7          	jalr	-1588(ra) # 80200c10 <kwalkaddr>
    8020824c:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    80208250:	00093783          	ld	a5,0(s2)
    80208254:	97ce                	add	a5,a5,s3
    80208256:	4741                	li	a4,16
    80208258:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    8020825a:	00093783          	ld	a5,0(s2)
    8020825e:	97ce                	add	a5,a5,s3
    80208260:	4705                	li	a4,1
    80208262:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80208266:	f9442783          	lw	a5,-108(s0)
    8020826a:	00093703          	ld	a4,0(s2)
    8020826e:	974e                	add	a4,a4,s3
    80208270:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    80208274:	0792                	slli	a5,a5,0x4
    80208276:	00093703          	ld	a4,0(s2)
    8020827a:	973e                	add	a4,a4,a5
    8020827c:	058a0693          	addi	a3,s4,88
    80208280:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    80208282:	00093703          	ld	a4,0(s2)
    80208286:	973e                	add	a4,a4,a5
    80208288:	20000693          	li	a3,512
    8020828c:	c714                	sw	a3,8(a4)
  if(write)
    8020828e:	e40c14e3          	bnez	s8,802080d6 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    80208292:	0002c717          	auipc	a4,0x2c
    80208296:	d6e73703          	ld	a4,-658(a4) # 80234000 <disk+0x2000>
    8020829a:	973e                	add	a4,a4,a5
    8020829c:	4689                	li	a3,2
    8020829e:	00d71623          	sh	a3,12(a4)
    802082a2:	b589                	j	802080e4 <virtio_disk_rw+0xca>

00000000802082a4 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802082a4:	1101                	addi	sp,sp,-32
    802082a6:	ec06                	sd	ra,24(sp)
    802082a8:	e822                	sd	s0,16(sp)
    802082aa:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    802082ac:	0002c517          	auipc	a0,0x2c
    802082b0:	dfc50513          	addi	a0,a0,-516 # 802340a8 <disk+0x20a8>
    802082b4:	ffff8097          	auipc	ra,0xffff8
    802082b8:	43a080e7          	jalr	1082(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802082bc:	0002c717          	auipc	a4,0x2c
    802082c0:	d4470713          	addi	a4,a4,-700 # 80234000 <disk+0x2000>
    802082c4:	02075783          	lhu	a5,32(a4)
    802082c8:	6b18                	ld	a4,16(a4)
    802082ca:	00275683          	lhu	a3,2(a4)
    802082ce:	8ebd                	xor	a3,a3,a5
    802082d0:	8a9d                	andi	a3,a3,7
    802082d2:	ceb9                	beqz	a3,80208330 <virtio_disk_intr+0x8c>
    802082d4:	e426                	sd	s1,8(sp)
    802082d6:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    802082d8:	0002a917          	auipc	s2,0x2a
    802082dc:	d2890913          	addi	s2,s2,-728 # 80232000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    802082e0:	0002c497          	auipc	s1,0x2c
    802082e4:	d2048493          	addi	s1,s1,-736 # 80234000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    802082e8:	078e                	slli	a5,a5,0x3
    802082ea:	973e                	add	a4,a4,a5
    802082ec:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    802082ee:	20078713          	addi	a4,a5,512
    802082f2:	0712                	slli	a4,a4,0x4
    802082f4:	974a                	add	a4,a4,s2
    802082f6:	03074703          	lbu	a4,48(a4)
    802082fa:	e335                	bnez	a4,8020835e <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    802082fc:	20078793          	addi	a5,a5,512
    80208300:	0792                	slli	a5,a5,0x4
    80208302:	97ca                	add	a5,a5,s2
    80208304:	7798                	ld	a4,40(a5)
    80208306:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    8020830a:	7788                	ld	a0,40(a5)
    8020830c:	ffffa097          	auipc	ra,0xffffa
    80208310:	386080e7          	jalr	902(ra) # 80202692 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208314:	0204d783          	lhu	a5,32(s1)
    80208318:	2785                	addiw	a5,a5,1
    8020831a:	8b9d                	andi	a5,a5,7
    8020831c:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208320:	6898                	ld	a4,16(s1)
    80208322:	00275683          	lhu	a3,2(a4)
    80208326:	8a9d                	andi	a3,a3,7
    80208328:	fcf690e3          	bne	a3,a5,802082e8 <virtio_disk_intr+0x44>
    8020832c:	64a2                	ld	s1,8(sp)
    8020832e:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80208330:	03f107b7          	lui	a5,0x3f10
    80208334:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208336:	07b2                	slli	a5,a5,0xc
    80208338:	53b8                	lw	a4,96(a5)
    8020833a:	8b0d                	andi	a4,a4,3
    8020833c:	03f107b7          	lui	a5,0x3f10
    80208340:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208342:	07b2                	slli	a5,a5,0xc
    80208344:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80208346:	0002c517          	auipc	a0,0x2c
    8020834a:	d6250513          	addi	a0,a0,-670 # 802340a8 <disk+0x20a8>
    8020834e:	ffff8097          	auipc	ra,0xffff8
    80208352:	3f4080e7          	jalr	1012(ra) # 80200742 <release>
}
    80208356:	60e2                	ld	ra,24(sp)
    80208358:	6442                	ld	s0,16(sp)
    8020835a:	6105                	addi	sp,sp,32
    8020835c:	8082                	ret
      panic("virtio_disk_intr status");
    8020835e:	00003517          	auipc	a0,0x3
    80208362:	ada50513          	addi	a0,a0,-1318 # 8020ae38 <etext+0xe38>
    80208366:	ffff8097          	auipc	ra,0xffff8
    8020836a:	dde080e7          	jalr	-546(ra) # 80200144 <panic>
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
