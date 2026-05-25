
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	00011117          	auipc	sp,0x11
    8020000a:	13213103          	ld	sp,306(sp) # 80211138 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    80200038:	e8460613          	addi	a2,a2,-380 # 8020aeb8 <digits>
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
    8020009a:	378080e7          	jalr	888(ra) # 8020840e <consputc>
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
    802000d0:	342080e7          	jalr	834(ra) # 8020840e <consputc>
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
    80200184:	0001a717          	auipc	a4,0x1a
    80200188:	e6f72e23          	sw	a5,-388(a4) # 8021a000 <panicked>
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
    802001ae:	0001ad17          	auipc	s10,0x1a
    802001b2:	e72d2d03          	lw	s10,-398(s10) # 8021a020 <pr+0x18>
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
    802001f0:	ccca8a93          	addi	s5,s5,-820 # 8020aeb8 <digits>
    switch(c){
    802001f4:	07300c13          	li	s8,115
    802001f8:	06400d93          	li	s11,100
    802001fc:	a0b1                	j	80200248 <printf+0xba>
    acquire(&pr.lock);
    802001fe:	0001a517          	auipc	a0,0x1a
    80200202:	e0a50513          	addi	a0,a0,-502 # 8021a008 <pr>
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
    80200236:	1dc080e7          	jalr	476(ra) # 8020840e <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    8020023a:	2985                	addiw	s3,s3,1
    8020023c:	013a07b3          	add	a5,s4,s3
    80200240:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdc9000>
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
    802002ca:	148080e7          	jalr	328(ra) # 8020840e <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	13c080e7          	jalr	316(ra) # 8020840e <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00008097          	auipc	ra,0x8
    802002ea:	128080e7          	jalr	296(ra) # 8020840e <consputc>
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
    80200310:	102080e7          	jalr	258(ra) # 8020840e <consputc>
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
    80200332:	0e0080e7          	jalr	224(ra) # 8020840e <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00008097          	auipc	ra,0x8
    8020033e:	0d4080e7          	jalr	212(ra) # 8020840e <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00008097          	auipc	ra,0x8
    80200348:	0ca080e7          	jalr	202(ra) # 8020840e <consputc>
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
    80200384:	0001a517          	auipc	a0,0x1a
    80200388:	c8450513          	addi	a0,a0,-892 # 8021a008 <pr>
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
    802003a6:	0001a517          	auipc	a0,0x1a
    802003aa:	c6250513          	addi	a0,a0,-926 # 8021a008 <pr>
    802003ae:	00000097          	auipc	ra,0x0
    802003b2:	2fc080e7          	jalr	764(ra) # 802006aa <initlock>
  pr.locking = 1;   // changed, used to be 1
    802003b6:	4785                	li	a5,1
    802003b8:	0001a717          	auipc	a4,0x1a
    802003bc:	c6f72423          	sw	a5,-920(a4) # 8021a020 <pr+0x18>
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
    80200480:	c947b783          	ld	a5,-876(a5) # 80211110 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020049e:	0001a917          	auipc	s2,0x1a
    802004a2:	b8a90913          	addi	s2,s2,-1142 # 8021a028 <kmem>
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
    80200540:	0001a497          	auipc	s1,0x1a
    80200544:	ae848493          	addi	s1,s1,-1304 # 8021a028 <kmem>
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
    8020056c:	ba853503          	ld	a0,-1112(a0) # 80211110 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020058c:	0001a497          	auipc	s1,0x1a
    80200590:	a9c48493          	addi	s1,s1,-1380 # 8021a028 <kmem>
    80200594:	8526                	mv	a0,s1
    80200596:	00000097          	auipc	ra,0x0
    8020059a:	158080e7          	jalr	344(ra) # 802006ee <acquire>
  r = kmem.freelist;
    8020059e:	6c84                	ld	s1,24(s1)
  if(r) {
    802005a0:	c89d                	beqz	s1,802005d6 <kalloc+0x54>
    kmem.freelist = r->next;
    802005a2:	609c                	ld	a5,0(s1)
    802005a4:	0001a517          	auipc	a0,0x1a
    802005a8:	a8450513          	addi	a0,a0,-1404 # 8021a028 <kmem>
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
    802005d6:	0001a517          	auipc	a0,0x1a
    802005da:	a5250513          	addi	a0,a0,-1454 # 8021a028 <kmem>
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
    802005ee:	0001a517          	auipc	a0,0x1a
    802005f2:	a5a53503          	ld	a0,-1446(a0) # 8021a048 <kmem+0x20>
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
    8020061a:	5ea080e7          	jalr	1514(ra) # 80201c00 <mycpu>
    8020061e:	5d3c                	lw	a5,120(a0)
    80200620:	cf89                	beqz	a5,8020063a <push_off+0x3c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80200622:	00001097          	auipc	ra,0x1
    80200626:	5de080e7          	jalr	1502(ra) # 80201c00 <mycpu>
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
    8020063e:	5c6080e7          	jalr	1478(ra) # 80201c00 <mycpu>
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
    80200656:	5ae080e7          	jalr	1454(ra) # 80201c00 <mycpu>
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
    802006d8:	52c080e7          	jalr	1324(ra) # 80201c00 <mycpu>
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
    80200722:	4e2080e7          	jalr	1250(ra) # 80201c00 <mycpu>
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
    8020083a:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc8fff>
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
    80200a12:	00019717          	auipc	a4,0x19
    80200a16:	63e70713          	addi	a4,a4,1598 # 8021a050 <started>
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
    80200a32:	0ac080e7          	jalr	172(ra) # 80202ada <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00007097          	auipc	ra,0x7
    80200a3a:	788080e7          	jalr	1928(ra) # 802081be <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	0000a517          	auipc	a0,0xa
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 8020a3e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	7e0080e7          	jalr	2016(ra) # 8020222e <scheduler>
    consoleinit();
    80200a56:	00008097          	auipc	ra,0x8
    80200a5a:	b90080e7          	jalr	-1136(ra) # 802085e6 <consoleinit>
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
    80200a86:	00006097          	auipc	ra,0x6
    80200a8a:	bf8080e7          	jalr	-1032(ra) # 8020667e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	04c080e7          	jalr	76(ra) # 80202ada <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	0e4080e7          	jalr	228(ra) # 80201b7a <procinit>
    plicinit();
    80200a9e:	00007097          	auipc	ra,0x7
    80200aa2:	702080e7          	jalr	1794(ra) # 802081a0 <plicinit>
    plicinithart();
    80200aa6:	00007097          	auipc	ra,0x7
    80200aaa:	718080e7          	jalr	1816(ra) # 802081be <plicinithart>
    disk_init();
    80200aae:	00006097          	auipc	ra,0x6
    80200ab2:	c6c080e7          	jalr	-916(ra) # 8020671a <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	51a080e7          	jalr	1306(ra) # 80203fd0 <binit>
    fileinit();      // file table
    80200abe:	00004097          	auipc	ra,0x4
    80200ac2:	91c080e7          	jalr	-1764(ra) # 802043da <fileinit>
    userinit();      // first user process
    80200ac6:	00001097          	auipc	ra,0x1
    80200aca:	484080e7          	jalr	1156(ra) # 80201f4a <userinit>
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
    80200afa:	00019717          	auipc	a4,0x19
    80200afe:	54f72b23          	sw	a5,1366(a4) # 8021a050 <started>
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
    80200b0a:	00019797          	auipc	a5,0x19
    80200b0e:	54e7b783          	ld	a5,1358(a5) # 8021a058 <kernel_pagetable>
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
    80200b88:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdc8ff7>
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
    80200c70:	00019517          	auipc	a0,0x19
    80200c74:	3e853503          	ld	a0,1000(a0) # 8021a058 <kernel_pagetable>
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
    80200d24:	00019517          	auipc	a0,0x19
    80200d28:	33453503          	ld	a0,820(a0) # 8021a058 <kernel_pagetable>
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
    80200d60:	00019717          	auipc	a4,0x19
    80200d64:	2ea73c23          	sd	a0,760(a4) # 8021a058 <kernel_pagetable>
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
    80200de8:	3244b483          	ld	s1,804(s1) # 80211108 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e24:	2d05b583          	ld	a1,720(a1) # 802110f0 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    802013e6:	83a080e7          	jalr	-1990(ra) # 80201c1c <myproc>
  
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
    802014b2:	76e080e7          	jalr	1902(ra) # 80201c1c <myproc>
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
    8020157c:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdc9000>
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
    802015c0:	660080e7          	jalr	1632(ra) # 80201c1c <myproc>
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
    80201738:	00019597          	auipc	a1,0x19
    8020173c:	9205b583          	ld	a1,-1760(a1) # 8021a058 <kernel_pagetable>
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
    802017fc:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdc9008>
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
    802018a6:	cfdd                	beqz	a5,80201964 <vma_writeback+0xc0>
{
    802018a8:	7139                	addi	sp,sp,-64
    802018aa:	fc06                	sd	ra,56(sp)
    802018ac:	f822                	sd	s0,48(sp)
    802018ae:	f426                	sd	s1,40(sp)
    802018b0:	e456                	sd	s5,8(sp)
    802018b2:	0080                	addi	s0,sp,64
    802018b4:	8aaa                	mv	s5,a0
    802018b6:	84ae                	mv	s1,a1
  if (!v->valid || !(v->flags & MAP_SHARED) || !(v->prot & PROT_WRITE) || v->vm_file == 0)
    802018b8:	6d98                	ld	a4,24(a1)
    802018ba:	4785                	li	a5,1
    802018bc:	1782                	slli	a5,a5,0x20
    802018be:	0789                	addi	a5,a5,2
    802018c0:	8f7d                	and	a4,a4,a5
    802018c2:	08f71963          	bne	a4,a5,80201954 <vma_writeback+0xb0>
    802018c6:	719c                	ld	a5,32(a1)
    802018c8:	c7d1                	beqz	a5,80201954 <vma_writeback+0xb0>
    return;
  if (v->vm_file->writable == 0)
    802018ca:	0097c783          	lbu	a5,9(a5)
    802018ce:	c3d9                	beqz	a5,80201954 <vma_writeback+0xb0>
    802018d0:	f04a                	sd	s2,32(sp)
    return;
  for (uint64 va = v->start; va < v->end; va += PGSIZE) {
    802018d2:	0085b903          	ld	s2,8(a1)
    802018d6:	699c                	ld	a5,16(a1)
    802018d8:	08f97463          	bgeu	s2,a5,80201960 <vma_writeback+0xbc>
    802018dc:	ec4e                	sd	s3,24(sp)
    802018de:	e852                	sd	s4,16(sp)
    802018e0:	a031                	j	802018ec <vma_writeback+0x48>
    802018e2:	6785                	lui	a5,0x1
    802018e4:	993e                	add	s2,s2,a5
    802018e6:	689c                	ld	a5,16(s1)
    802018e8:	06f97363          	bgeu	s2,a5,8020194e <vma_writeback+0xaa>
    uint64 pa = walkaddr(p->pagetable, va);
    802018ec:	85ca                	mv	a1,s2
    802018ee:	050ab503          	ld	a0,80(s5)
    802018f2:	fffff097          	auipc	ra,0xfffff
    802018f6:	2dc080e7          	jalr	732(ra) # 80200bce <walkaddr>
    802018fa:	89aa                	mv	s3,a0
    if (pa == 0) continue;
    802018fc:	d17d                	beqz	a0,802018e2 <vma_writeback+0x3e>
    uint64 off = v->offset + (va - v->start);
    802018fe:	0284ba03          	ld	s4,40(s1)
    80201902:	649c                	ld	a5,8(s1)
    80201904:	40fa0a33          	sub	s4,s4,a5
    80201908:	9a4a                	add	s4,s4,s2
    elock(v->vm_file->ep);
    8020190a:	709c                	ld	a5,32(s1)
    8020190c:	6f88                	ld	a0,24(a5)
    8020190e:	00006097          	auipc	ra,0x6
    80201912:	032080e7          	jalr	50(ra) # 80207940 <elock>
    v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    80201916:	709c                	ld	a5,32(s1)
    80201918:	6f9c                	ld	a5,24(a5)
    8020191a:	1047a703          	lw	a4,260(a5) # 1104 <_entry-0x801feefc>
    8020191e:	10e7a623          	sw	a4,268(a5)
    v->vm_file->ep->clus_cnt = 0;
    80201922:	709c                	ld	a5,32(s1)
    80201924:	6f9c                	ld	a5,24(a5)
    80201926:	1007a823          	sw	zero,272(a5)
    ewrite(v->vm_file->ep, 0, pa, off, PGSIZE);
    8020192a:	709c                	ld	a5,32(s1)
    8020192c:	6705                	lui	a4,0x1
    8020192e:	000a069b          	sext.w	a3,s4
    80201932:	864e                	mv	a2,s3
    80201934:	4581                	li	a1,0
    80201936:	6f88                	ld	a0,24(a5)
    80201938:	00005097          	auipc	ra,0x5
    8020193c:	7dc080e7          	jalr	2012(ra) # 80207114 <ewrite>
    eunlock(v->vm_file->ep);
    80201940:	709c                	ld	a5,32(s1)
    80201942:	6f88                	ld	a0,24(a5)
    80201944:	00006097          	auipc	ra,0x6
    80201948:	032080e7          	jalr	50(ra) # 80207976 <eunlock>
    8020194c:	bf59                	j	802018e2 <vma_writeback+0x3e>
    8020194e:	7902                	ld	s2,32(sp)
    80201950:	69e2                	ld	s3,24(sp)
    80201952:	6a42                	ld	s4,16(sp)
  }
}
    80201954:	70e2                	ld	ra,56(sp)
    80201956:	7442                	ld	s0,48(sp)
    80201958:	74a2                	ld	s1,40(sp)
    8020195a:	6aa2                	ld	s5,8(sp)
    8020195c:	6121                	addi	sp,sp,64
    8020195e:	8082                	ret
    80201960:	7902                	ld	s2,32(sp)
    80201962:	bfcd                	j	80201954 <vma_writeback+0xb0>
    80201964:	8082                	ret

0000000080201966 <vma_free>:

void
vma_free(struct proc *p)
{
    80201966:	7179                	addi	sp,sp,-48
    80201968:	f406                	sd	ra,40(sp)
    8020196a:	f022                	sd	s0,32(sp)
    8020196c:	ec26                	sd	s1,24(sp)
    8020196e:	e84a                	sd	s2,16(sp)
    80201970:	e44e                	sd	s3,8(sp)
    80201972:	e052                	sd	s4,0(sp)
    80201974:	1800                	addi	s0,sp,48
    80201976:	89aa                	mv	s3,a0
  for (int i = 0; i < NVMA; i++) {
    80201978:	17850493          	addi	s1,a0,376
    8020197c:	47850a13          	addi	s4,a0,1144
    80201980:	a039                	j	8020198e <vma_free+0x28>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    if (v->vm_file) {
      fileclose(v->vm_file);
      v->vm_file = 0;
    }
    v->valid = 0;
    80201982:	00092023          	sw	zero,0(s2)
  for (int i = 0; i < NVMA; i++) {
    80201986:	03048493          	addi	s1,s1,48
    8020198a:	05448263          	beq	s1,s4,802019ce <vma_free+0x68>
    if (!v->valid) continue;
    8020198e:	8926                	mv	s2,s1
    80201990:	409c                	lw	a5,0(s1)
    80201992:	dbf5                	beqz	a5,80201986 <vma_free+0x20>
    vma_writeback(p, v);
    80201994:	85a6                	mv	a1,s1
    80201996:	854e                	mv	a0,s3
    80201998:	00000097          	auipc	ra,0x0
    8020199c:	f0c080e7          	jalr	-244(ra) # 802018a4 <vma_writeback>
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    802019a0:	648c                	ld	a1,8(s1)
    int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    802019a2:	4cd4                	lw	a3,28(s1)
    802019a4:	0016c693          	xori	a3,a3,1
    vmunmap(p->pagetable, v->start, (v->end - v->start) / PGSIZE, do_free);
    802019a8:	6890                	ld	a2,16(s1)
    802019aa:	8e0d                	sub	a2,a2,a1
    802019ac:	8a85                	andi	a3,a3,1
    802019ae:	8231                	srli	a2,a2,0xc
    802019b0:	0509b503          	ld	a0,80(s3)
    802019b4:	fffff097          	auipc	ra,0xfffff
    802019b8:	48e080e7          	jalr	1166(ra) # 80200e42 <vmunmap>
    if (v->vm_file) {
    802019bc:	7088                	ld	a0,32(s1)
    802019be:	d171                	beqz	a0,80201982 <vma_free+0x1c>
      fileclose(v->vm_file);
    802019c0:	00003097          	auipc	ra,0x3
    802019c4:	b2e080e7          	jalr	-1234(ra) # 802044ee <fileclose>
      v->vm_file = 0;
    802019c8:	0204b023          	sd	zero,32(s1)
    802019cc:	bf5d                	j	80201982 <vma_free+0x1c>
  }
}
    802019ce:	70a2                	ld	ra,40(sp)
    802019d0:	7402                	ld	s0,32(sp)
    802019d2:	64e2                	ld	s1,24(sp)
    802019d4:	6942                	ld	s2,16(sp)
    802019d6:	69a2                	ld	s3,8(sp)
    802019d8:	6a02                	ld	s4,0(sp)
    802019da:	6145                	addi	sp,sp,48
    802019dc:	8082                	ret

00000000802019de <mmap_find_addr>:

uint64
mmap_find_addr(struct proc *p, uint64 len)
{
    802019de:	1141                	addi	sp,sp,-16
    802019e0:	e422                	sd	s0,8(sp)
    802019e2:	0800                	addi	s0,sp,16
  uint64 addr = MMAPBASE;
  if (len % PGSIZE != 0) return 0;
    802019e4:	03459793          	slli	a5,a1,0x34
    802019e8:	ef95                	bnez	a5,80201a24 <mmap_find_addr+0x46>
    802019ea:	882a                	mv	a6,a0
    802019ec:	0347d313          	srli	t1,a5,0x34
  while (1) {
    addr -= len;
    if (addr < p->sz) return 0;
    802019f0:	04853883          	ld	a7,72(a0)
  uint64 addr = MMAPBASE;
    802019f4:	60000737          	lui	a4,0x60000
    802019f8:	47850613          	addi	a2,a0,1144
    802019fc:	a829                	j	80201a16 <mmap_find_addr+0x38>
    int conflict = 0;
    for (int i = 0; i < NVMA; i++) {
    802019fe:	03078793          	addi	a5,a5,48
    80201a02:	02c78263          	beq	a5,a2,80201a26 <mmap_find_addr+0x48>
      struct vma *v = &p->vmas[i];
      if (v->valid && v->start <= addr && v->end >= addr) {
    80201a06:	4398                	lw	a4,0(a5)
    80201a08:	db7d                	beqz	a4,802019fe <mmap_find_addr+0x20>
    80201a0a:	6798                	ld	a4,8(a5)
    80201a0c:	fee569e3          	bltu	a0,a4,802019fe <mmap_find_addr+0x20>
    80201a10:	6b94                	ld	a3,16(a5)
    80201a12:	fea6e6e3          	bltu	a3,a0,802019fe <mmap_find_addr+0x20>
    addr -= len;
    80201a16:	40b70533          	sub	a0,a4,a1
    if (addr < p->sz) return 0;
    80201a1a:	01156963          	bltu	a0,a7,80201a2c <mmap_find_addr+0x4e>
    80201a1e:	17880793          	addi	a5,a6,376
    80201a22:	b7d5                	j	80201a06 <mmap_find_addr+0x28>
  if (len % PGSIZE != 0) return 0;
    80201a24:	4501                	li	a0,0
        break;
      }
    }
    if (!conflict) return addr;
  }
    80201a26:	6422                	ld	s0,8(sp)
    80201a28:	0141                	addi	sp,sp,16
    80201a2a:	8082                	ret
    if (addr < p->sz) return 0;
    80201a2c:	851a                	mv	a0,t1
    80201a2e:	bfe5                	j	80201a26 <mmap_find_addr+0x48>

0000000080201a30 <wakeup1>:

// Wake up p if it is sleeping in wait(); used by exit().
// Caller must hold p->lock.
static void
wakeup1(struct proc *p)
{
    80201a30:	1101                	addi	sp,sp,-32
    80201a32:	ec06                	sd	ra,24(sp)
    80201a34:	e822                	sd	s0,16(sp)
    80201a36:	e426                	sd	s1,8(sp)
    80201a38:	1000                	addi	s0,sp,32
    80201a3a:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80201a3c:	fffff097          	auipc	ra,0xfffff
    80201a40:	c84080e7          	jalr	-892(ra) # 802006c0 <holding>
    80201a44:	c909                	beqz	a0,80201a56 <wakeup1+0x26>
    panic("wakeup1");
  if(p->chan == p && p->state == SLEEPING) {
    80201a46:	749c                	ld	a5,40(s1)
    80201a48:	00978f63          	beq	a5,s1,80201a66 <wakeup1+0x36>
    p->state = RUNNABLE;
  }
}
    80201a4c:	60e2                	ld	ra,24(sp)
    80201a4e:	6442                	ld	s0,16(sp)
    80201a50:	64a2                	ld	s1,8(sp)
    80201a52:	6105                	addi	sp,sp,32
    80201a54:	8082                	ret
    panic("wakeup1");
    80201a56:	00009517          	auipc	a0,0x9
    80201a5a:	b0250513          	addi	a0,a0,-1278 # 8020a558 <etext+0x558>
    80201a5e:	ffffe097          	auipc	ra,0xffffe
    80201a62:	6e6080e7          	jalr	1766(ra) # 80200144 <panic>
  if(p->chan == p && p->state == SLEEPING) {
    80201a66:	4c98                	lw	a4,24(s1)
    80201a68:	4785                	li	a5,1
    80201a6a:	fef711e3          	bne	a4,a5,80201a4c <wakeup1+0x1c>
    p->state = RUNNABLE;
    80201a6e:	4789                	li	a5,2
    80201a70:	cc9c                	sw	a5,24(s1)
}
    80201a72:	bfe9                	j	80201a4c <wakeup1+0x1c>

0000000080201a74 <reg_info>:
void reg_info(void) {
    80201a74:	1141                	addi	sp,sp,-16
    80201a76:	e406                	sd	ra,8(sp)
    80201a78:	e022                	sd	s0,0(sp)
    80201a7a:	0800                	addi	s0,sp,16
  printf("register info: {\n");
    80201a7c:	00009517          	auipc	a0,0x9
    80201a80:	ae450513          	addi	a0,a0,-1308 # 8020a560 <etext+0x560>
    80201a84:	ffffe097          	auipc	ra,0xffffe
    80201a88:	70a080e7          	jalr	1802(ra) # 8020018e <printf>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80201a8c:	100025f3          	csrr	a1,sstatus
  printf("sstatus: %p\n", r_sstatus());
    80201a90:	00009517          	auipc	a0,0x9
    80201a94:	ae850513          	addi	a0,a0,-1304 # 8020a578 <etext+0x578>
    80201a98:	ffffe097          	auipc	ra,0xffffe
    80201a9c:	6f6080e7          	jalr	1782(ra) # 8020018e <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    80201aa0:	144025f3          	csrr	a1,sip
  printf("sip: %p\n", r_sip());
    80201aa4:	00009517          	auipc	a0,0x9
    80201aa8:	ae450513          	addi	a0,a0,-1308 # 8020a588 <etext+0x588>
    80201aac:	ffffe097          	auipc	ra,0xffffe
    80201ab0:	6e2080e7          	jalr	1762(ra) # 8020018e <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    80201ab4:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    80201ab8:	00009517          	auipc	a0,0x9
    80201abc:	ae050513          	addi	a0,a0,-1312 # 8020a598 <etext+0x598>
    80201ac0:	ffffe097          	auipc	ra,0xffffe
    80201ac4:	6ce080e7          	jalr	1742(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80201ac8:	141025f3          	csrr	a1,sepc
  printf("sepc: %p\n", r_sepc());
    80201acc:	00009517          	auipc	a0,0x9
    80201ad0:	adc50513          	addi	a0,a0,-1316 # 8020a5a8 <etext+0x5a8>
    80201ad4:	ffffe097          	auipc	ra,0xffffe
    80201ad8:	6ba080e7          	jalr	1722(ra) # 8020018e <printf>
  asm volatile("csrr %0, stvec" : "=r" (x) );
    80201adc:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80201ae0:	00009517          	auipc	a0,0x9
    80201ae4:	ad850513          	addi	a0,a0,-1320 # 8020a5b8 <etext+0x5b8>
    80201ae8:	ffffe097          	auipc	ra,0xffffe
    80201aec:	6a6080e7          	jalr	1702(ra) # 8020018e <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80201af0:	180025f3          	csrr	a1,satp
  printf("satp: %p\n", r_satp());
    80201af4:	00009517          	auipc	a0,0x9
    80201af8:	ad450513          	addi	a0,a0,-1324 # 8020a5c8 <etext+0x5c8>
    80201afc:	ffffe097          	auipc	ra,0xffffe
    80201b00:	692080e7          	jalr	1682(ra) # 8020018e <printf>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80201b04:	142025f3          	csrr	a1,scause
  printf("scause: %p\n", r_scause());
    80201b08:	00009517          	auipc	a0,0x9
    80201b0c:	ad050513          	addi	a0,a0,-1328 # 8020a5d8 <etext+0x5d8>
    80201b10:	ffffe097          	auipc	ra,0xffffe
    80201b14:	67e080e7          	jalr	1662(ra) # 8020018e <printf>
  asm volatile("csrr %0, stval" : "=r" (x) );
    80201b18:	143025f3          	csrr	a1,stval
  printf("stval: %p\n", r_stval());
    80201b1c:	00009517          	auipc	a0,0x9
    80201b20:	acc50513          	addi	a0,a0,-1332 # 8020a5e8 <etext+0x5e8>
    80201b24:	ffffe097          	auipc	ra,0xffffe
    80201b28:	66a080e7          	jalr	1642(ra) # 8020018e <printf>
  asm volatile("mv %0, sp" : "=r" (x) );
    80201b2c:	858a                	mv	a1,sp
  printf("sp: %p\n", r_sp());
    80201b2e:	00009517          	auipc	a0,0x9
    80201b32:	aca50513          	addi	a0,a0,-1334 # 8020a5f8 <etext+0x5f8>
    80201b36:	ffffe097          	auipc	ra,0xffffe
    80201b3a:	658080e7          	jalr	1624(ra) # 8020018e <printf>
  asm volatile("mv %0, tp" : "=r" (x) );
    80201b3e:	8592                	mv	a1,tp
  printf("tp: %p\n", r_tp());
    80201b40:	00009517          	auipc	a0,0x9
    80201b44:	ac050513          	addi	a0,a0,-1344 # 8020a600 <etext+0x600>
    80201b48:	ffffe097          	auipc	ra,0xffffe
    80201b4c:	646080e7          	jalr	1606(ra) # 8020018e <printf>
  asm volatile("mv %0, ra" : "=r" (x) );
    80201b50:	8586                	mv	a1,ra
  printf("ra: %p\n", r_ra());
    80201b52:	00009517          	auipc	a0,0x9
    80201b56:	ab650513          	addi	a0,a0,-1354 # 8020a608 <etext+0x608>
    80201b5a:	ffffe097          	auipc	ra,0xffffe
    80201b5e:	634080e7          	jalr	1588(ra) # 8020018e <printf>
  printf("}\n");
    80201b62:	00009517          	auipc	a0,0x9
    80201b66:	aae50513          	addi	a0,a0,-1362 # 8020a610 <etext+0x610>
    80201b6a:	ffffe097          	auipc	ra,0xffffe
    80201b6e:	624080e7          	jalr	1572(ra) # 8020018e <printf>
}
    80201b72:	60a2                	ld	ra,8(sp)
    80201b74:	6402                	ld	s0,0(sp)
    80201b76:	0141                	addi	sp,sp,16
    80201b78:	8082                	ret

0000000080201b7a <procinit>:
{
    80201b7a:	7179                	addi	sp,sp,-48
    80201b7c:	f406                	sd	ra,40(sp)
    80201b7e:	f022                	sd	s0,32(sp)
    80201b80:	ec26                	sd	s1,24(sp)
    80201b82:	e84a                	sd	s2,16(sp)
    80201b84:	e44e                	sd	s3,8(sp)
    80201b86:	1800                	addi	s0,sp,48
  initlock(&pid_lock, "nextpid");
    80201b88:	00009597          	auipc	a1,0x9
    80201b8c:	a9058593          	addi	a1,a1,-1392 # 8020a618 <etext+0x618>
    80201b90:	00018517          	auipc	a0,0x18
    80201b94:	4d050513          	addi	a0,a0,1232 # 8021a060 <pid_lock>
    80201b98:	fffff097          	auipc	ra,0xfffff
    80201b9c:	b12080e7          	jalr	-1262(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201ba0:	00018497          	auipc	s1,0x18
    80201ba4:	5e048493          	addi	s1,s1,1504 # 8021a180 <proc>
      initlock(&p->lock, "proc");
    80201ba8:	00009997          	auipc	s3,0x9
    80201bac:	a7898993          	addi	s3,s3,-1416 # 8020a620 <etext+0x620>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201bb0:	00026917          	auipc	s2,0x26
    80201bb4:	54090913          	addi	s2,s2,1344 # 802280f0 <bcache>
      initlock(&p->lock, "proc");
    80201bb8:	85ce                	mv	a1,s3
    80201bba:	8526                	mv	a0,s1
    80201bbc:	fffff097          	auipc	ra,0xfffff
    80201bc0:	aee080e7          	jalr	-1298(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201bc4:	47848493          	addi	s1,s1,1144
    80201bc8:	ff2498e3          	bne	s1,s2,80201bb8 <procinit+0x3e>
  memset(cpus, 0, sizeof(cpus));
    80201bcc:	10000613          	li	a2,256
    80201bd0:	4581                	li	a1,0
    80201bd2:	00018517          	auipc	a0,0x18
    80201bd6:	4a650513          	addi	a0,a0,1190 # 8021a078 <cpus>
    80201bda:	fffff097          	auipc	ra,0xfffff
    80201bde:	bb0080e7          	jalr	-1104(ra) # 8020078a <memset>
}
    80201be2:	70a2                	ld	ra,40(sp)
    80201be4:	7402                	ld	s0,32(sp)
    80201be6:	64e2                	ld	s1,24(sp)
    80201be8:	6942                	ld	s2,16(sp)
    80201bea:	69a2                	ld	s3,8(sp)
    80201bec:	6145                	addi	sp,sp,48
    80201bee:	8082                	ret

0000000080201bf0 <cpuid>:
{
    80201bf0:	1141                	addi	sp,sp,-16
    80201bf2:	e422                	sd	s0,8(sp)
    80201bf4:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    80201bf6:	8512                	mv	a0,tp
}
    80201bf8:	2501                	sext.w	a0,a0
    80201bfa:	6422                	ld	s0,8(sp)
    80201bfc:	0141                	addi	sp,sp,16
    80201bfe:	8082                	ret

0000000080201c00 <mycpu>:
mycpu(void) {
    80201c00:	1141                	addi	sp,sp,-16
    80201c02:	e422                	sd	s0,8(sp)
    80201c04:	0800                	addi	s0,sp,16
    80201c06:	8792                	mv	a5,tp
  struct cpu *c = &cpus[id];
    80201c08:	2781                	sext.w	a5,a5
    80201c0a:	079e                	slli	a5,a5,0x7
}
    80201c0c:	00018517          	auipc	a0,0x18
    80201c10:	46c50513          	addi	a0,a0,1132 # 8021a078 <cpus>
    80201c14:	953e                	add	a0,a0,a5
    80201c16:	6422                	ld	s0,8(sp)
    80201c18:	0141                	addi	sp,sp,16
    80201c1a:	8082                	ret

0000000080201c1c <myproc>:
myproc(void) {
    80201c1c:	1101                	addi	sp,sp,-32
    80201c1e:	ec06                	sd	ra,24(sp)
    80201c20:	e822                	sd	s0,16(sp)
    80201c22:	e426                	sd	s1,8(sp)
    80201c24:	1000                	addi	s0,sp,32
  push_off();
    80201c26:	fffff097          	auipc	ra,0xfffff
    80201c2a:	9d8080e7          	jalr	-1576(ra) # 802005fe <push_off>
    80201c2e:	8792                	mv	a5,tp
  struct proc *p = c->proc;
    80201c30:	2781                	sext.w	a5,a5
    80201c32:	079e                	slli	a5,a5,0x7
    80201c34:	00018717          	auipc	a4,0x18
    80201c38:	42c70713          	addi	a4,a4,1068 # 8021a060 <pid_lock>
    80201c3c:	97ba                	add	a5,a5,a4
    80201c3e:	6f84                	ld	s1,24(a5)
  pop_off();
    80201c40:	fffff097          	auipc	ra,0xfffff
    80201c44:	a0a080e7          	jalr	-1526(ra) # 8020064a <pop_off>
}
    80201c48:	8526                	mv	a0,s1
    80201c4a:	60e2                	ld	ra,24(sp)
    80201c4c:	6442                	ld	s0,16(sp)
    80201c4e:	64a2                	ld	s1,8(sp)
    80201c50:	6105                	addi	sp,sp,32
    80201c52:	8082                	ret

0000000080201c54 <forkret>:
{
    80201c54:	1101                	addi	sp,sp,-32
    80201c56:	ec06                	sd	ra,24(sp)
    80201c58:	e822                	sd	s0,16(sp)
    80201c5a:	1000                	addi	s0,sp,32
  release(&myproc()->lock);
    80201c5c:	00000097          	auipc	ra,0x0
    80201c60:	fc0080e7          	jalr	-64(ra) # 80201c1c <myproc>
    80201c64:	fffff097          	auipc	ra,0xfffff
    80201c68:	ade080e7          	jalr	-1314(ra) # 80200742 <release>
  if (first) {
    80201c6c:	0000d797          	auipc	a5,0xd
    80201c70:	3947a783          	lw	a5,916(a5) # 8020f000 <first.1>
    80201c74:	eb89                	bnez	a5,80201c86 <forkret+0x32>
  usertrapret();
    80201c76:	00001097          	auipc	ra,0x1
    80201c7a:	ea0080e7          	jalr	-352(ra) # 80202b16 <usertrapret>
}
    80201c7e:	60e2                	ld	ra,24(sp)
    80201c80:	6442                	ld	s0,16(sp)
    80201c82:	6105                	addi	sp,sp,32
    80201c84:	8082                	ret
    80201c86:	e426                	sd	s1,8(sp)
    first = 0;
    80201c88:	0000d797          	auipc	a5,0xd
    80201c8c:	3607ac23          	sw	zero,888(a5) # 8020f000 <first.1>
    fat32_init();
    80201c90:	00005097          	auipc	ra,0x5
    80201c94:	1b0080e7          	jalr	432(ra) # 80206e40 <fat32_init>
    myproc()->cwd = ename("/");
    80201c98:	00000097          	auipc	ra,0x0
    80201c9c:	f84080e7          	jalr	-124(ra) # 80201c1c <myproc>
    80201ca0:	84aa                	mv	s1,a0
    80201ca2:	00009517          	auipc	a0,0x9
    80201ca6:	98650513          	addi	a0,a0,-1658 # 8020a628 <etext+0x628>
    80201caa:	00006097          	auipc	ra,0x6
    80201cae:	4bc080e7          	jalr	1212(ra) # 80208166 <ename>
    80201cb2:	14a4bc23          	sd	a0,344(s1)
    80201cb6:	64a2                	ld	s1,8(sp)
    80201cb8:	bf7d                	j	80201c76 <forkret+0x22>

0000000080201cba <allocpid>:
allocpid() {
    80201cba:	1101                	addi	sp,sp,-32
    80201cbc:	ec06                	sd	ra,24(sp)
    80201cbe:	e822                	sd	s0,16(sp)
    80201cc0:	e426                	sd	s1,8(sp)
    80201cc2:	e04a                	sd	s2,0(sp)
    80201cc4:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80201cc6:	00018917          	auipc	s2,0x18
    80201cca:	39a90913          	addi	s2,s2,922 # 8021a060 <pid_lock>
    80201cce:	854a                	mv	a0,s2
    80201cd0:	fffff097          	auipc	ra,0xfffff
    80201cd4:	a1e080e7          	jalr	-1506(ra) # 802006ee <acquire>
  pid = nextpid;
    80201cd8:	0000d797          	auipc	a5,0xd
    80201cdc:	32878793          	addi	a5,a5,808 # 8020f000 <first.1>
    80201ce0:	43c4                	lw	s1,4(a5)
  nextpid = nextpid + 1;
    80201ce2:	0014871b          	addiw	a4,s1,1
    80201ce6:	c3d8                	sw	a4,4(a5)
  release(&pid_lock);
    80201ce8:	854a                	mv	a0,s2
    80201cea:	fffff097          	auipc	ra,0xfffff
    80201cee:	a58080e7          	jalr	-1448(ra) # 80200742 <release>
}
    80201cf2:	8526                	mv	a0,s1
    80201cf4:	60e2                	ld	ra,24(sp)
    80201cf6:	6442                	ld	s0,16(sp)
    80201cf8:	64a2                	ld	s1,8(sp)
    80201cfa:	6902                	ld	s2,0(sp)
    80201cfc:	6105                	addi	sp,sp,32
    80201cfe:	8082                	ret

0000000080201d00 <proc_pagetable>:
{
    80201d00:	1101                	addi	sp,sp,-32
    80201d02:	ec06                	sd	ra,24(sp)
    80201d04:	e822                	sd	s0,16(sp)
    80201d06:	e426                	sd	s1,8(sp)
    80201d08:	e04a                	sd	s2,0(sp)
    80201d0a:	1000                	addi	s0,sp,32
    80201d0c:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80201d0e:	fffff097          	auipc	ra,0xfffff
    80201d12:	21e080e7          	jalr	542(ra) # 80200f2c <uvmcreate>
    80201d16:	84aa                	mv	s1,a0
  if(pagetable == 0)
    80201d18:	c121                	beqz	a0,80201d58 <proc_pagetable+0x58>
  if(mappages(pagetable, TRAMPOLINE, PGSIZE,
    80201d1a:	4729                	li	a4,10
    80201d1c:	0000f697          	auipc	a3,0xf
    80201d20:	3d46b683          	ld	a3,980(a3) # 802110f0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80201d24:	6605                	lui	a2,0x1
    80201d26:	040005b7          	lui	a1,0x4000
    80201d2a:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d2c:	05b2                	slli	a1,a1,0xc
    80201d2e:	fffff097          	auipc	ra,0xfffff
    80201d32:	f5a080e7          	jalr	-166(ra) # 80200c88 <mappages>
    80201d36:	02054863          	bltz	a0,80201d66 <proc_pagetable+0x66>
  if(mappages(pagetable, TRAPFRAME, PGSIZE,
    80201d3a:	4719                	li	a4,6
    80201d3c:	06093683          	ld	a3,96(s2)
    80201d40:	6605                	lui	a2,0x1
    80201d42:	020005b7          	lui	a1,0x2000
    80201d46:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201d48:	05b6                	slli	a1,a1,0xd
    80201d4a:	8526                	mv	a0,s1
    80201d4c:	fffff097          	auipc	ra,0xfffff
    80201d50:	f3c080e7          	jalr	-196(ra) # 80200c88 <mappages>
    80201d54:	02054163          	bltz	a0,80201d76 <proc_pagetable+0x76>
}
    80201d58:	8526                	mv	a0,s1
    80201d5a:	60e2                	ld	ra,24(sp)
    80201d5c:	6442                	ld	s0,16(sp)
    80201d5e:	64a2                	ld	s1,8(sp)
    80201d60:	6902                	ld	s2,0(sp)
    80201d62:	6105                	addi	sp,sp,32
    80201d64:	8082                	ret
    uvmfree(pagetable, 0);
    80201d66:	4581                	li	a1,0
    80201d68:	8526                	mv	a0,s1
    80201d6a:	fffff097          	auipc	ra,0xfffff
    80201d6e:	458080e7          	jalr	1112(ra) # 802011c2 <uvmfree>
    return NULL;
    80201d72:	4481                	li	s1,0
    80201d74:	b7d5                	j	80201d58 <proc_pagetable+0x58>
    vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201d76:	4681                	li	a3,0
    80201d78:	4605                	li	a2,1
    80201d7a:	040005b7          	lui	a1,0x4000
    80201d7e:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201d80:	05b2                	slli	a1,a1,0xc
    80201d82:	8526                	mv	a0,s1
    80201d84:	fffff097          	auipc	ra,0xfffff
    80201d88:	0be080e7          	jalr	190(ra) # 80200e42 <vmunmap>
    uvmfree(pagetable, 0);
    80201d8c:	4581                	li	a1,0
    80201d8e:	8526                	mv	a0,s1
    80201d90:	fffff097          	auipc	ra,0xfffff
    80201d94:	432080e7          	jalr	1074(ra) # 802011c2 <uvmfree>
    return NULL;
    80201d98:	4481                	li	s1,0
    80201d9a:	bf7d                	j	80201d58 <proc_pagetable+0x58>

0000000080201d9c <proc_freepagetable>:
{
    80201d9c:	1101                	addi	sp,sp,-32
    80201d9e:	ec06                	sd	ra,24(sp)
    80201da0:	e822                	sd	s0,16(sp)
    80201da2:	e426                	sd	s1,8(sp)
    80201da4:	e04a                	sd	s2,0(sp)
    80201da6:	1000                	addi	s0,sp,32
    80201da8:	84aa                	mv	s1,a0
    80201daa:	892e                	mv	s2,a1
  vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201dac:	4681                	li	a3,0
    80201dae:	4605                	li	a2,1
    80201db0:	040005b7          	lui	a1,0x4000
    80201db4:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201db6:	05b2                	slli	a1,a1,0xc
    80201db8:	fffff097          	auipc	ra,0xfffff
    80201dbc:	08a080e7          	jalr	138(ra) # 80200e42 <vmunmap>
  vmunmap(pagetable, TRAPFRAME, 1, 0);
    80201dc0:	4681                	li	a3,0
    80201dc2:	4605                	li	a2,1
    80201dc4:	020005b7          	lui	a1,0x2000
    80201dc8:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201dca:	05b6                	slli	a1,a1,0xd
    80201dcc:	8526                	mv	a0,s1
    80201dce:	fffff097          	auipc	ra,0xfffff
    80201dd2:	074080e7          	jalr	116(ra) # 80200e42 <vmunmap>
  uvmfree(pagetable, sz);
    80201dd6:	85ca                	mv	a1,s2
    80201dd8:	8526                	mv	a0,s1
    80201dda:	fffff097          	auipc	ra,0xfffff
    80201dde:	3e8080e7          	jalr	1000(ra) # 802011c2 <uvmfree>
}
    80201de2:	60e2                	ld	ra,24(sp)
    80201de4:	6442                	ld	s0,16(sp)
    80201de6:	64a2                	ld	s1,8(sp)
    80201de8:	6902                	ld	s2,0(sp)
    80201dea:	6105                	addi	sp,sp,32
    80201dec:	8082                	ret

0000000080201dee <freeproc>:
{
    80201dee:	1101                	addi	sp,sp,-32
    80201df0:	ec06                	sd	ra,24(sp)
    80201df2:	e822                	sd	s0,16(sp)
    80201df4:	e426                	sd	s1,8(sp)
    80201df6:	1000                	addi	s0,sp,32
    80201df8:	84aa                	mv	s1,a0
  if(p->trapframe)
    80201dfa:	7128                	ld	a0,96(a0)
    80201dfc:	c509                	beqz	a0,80201e06 <freeproc+0x18>
    kfree((void*)p->trapframe);
    80201dfe:	ffffe097          	auipc	ra,0xffffe
    80201e02:	66a080e7          	jalr	1642(ra) # 80200468 <kfree>
  p->trapframe = 0;
    80201e06:	0604b023          	sd	zero,96(s1)
  if (p->kpagetable) {
    80201e0a:	6ca8                	ld	a0,88(s1)
    80201e0c:	c511                	beqz	a0,80201e18 <freeproc+0x2a>
    kvmfree(p->kpagetable, 1);
    80201e0e:	4585                	li	a1,1
    80201e10:	00000097          	auipc	ra,0x0
    80201e14:	8b6080e7          	jalr	-1866(ra) # 802016c6 <kvmfree>
  p->kpagetable = 0;
    80201e18:	0404bc23          	sd	zero,88(s1)
  if(p->pagetable)
    80201e1c:	68a8                	ld	a0,80(s1)
    80201e1e:	c511                	beqz	a0,80201e2a <freeproc+0x3c>
    proc_freepagetable(p->pagetable, p->sz);
    80201e20:	64ac                	ld	a1,72(s1)
    80201e22:	00000097          	auipc	ra,0x0
    80201e26:	f7a080e7          	jalr	-134(ra) # 80201d9c <proc_freepagetable>
  p->pagetable = 0;
    80201e2a:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80201e2e:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80201e32:	0204ac23          	sw	zero,56(s1)
  p->parent = 0;
    80201e36:	0204b023          	sd	zero,32(s1)
  p->name[0] = 0;
    80201e3a:	16048023          	sb	zero,352(s1)
  p->chan = 0;
    80201e3e:	0204b423          	sd	zero,40(s1)
  p->killed = 0;
    80201e42:	0204a823          	sw	zero,48(s1)
  p->xstate = 0;
    80201e46:	0204aa23          	sw	zero,52(s1)
  p->state = UNUSED;
    80201e4a:	0004ac23          	sw	zero,24(s1)
  p->priority = DEFAULT_PRIORITY;
    80201e4e:	4795                	li	a5,5
    80201e50:	16f4aa23          	sw	a5,372(s1)
}
    80201e54:	60e2                	ld	ra,24(sp)
    80201e56:	6442                	ld	s0,16(sp)
    80201e58:	64a2                	ld	s1,8(sp)
    80201e5a:	6105                	addi	sp,sp,32
    80201e5c:	8082                	ret

0000000080201e5e <allocproc>:
{
    80201e5e:	1101                	addi	sp,sp,-32
    80201e60:	ec06                	sd	ra,24(sp)
    80201e62:	e822                	sd	s0,16(sp)
    80201e64:	e426                	sd	s1,8(sp)
    80201e66:	e04a                	sd	s2,0(sp)
    80201e68:	1000                	addi	s0,sp,32
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e6a:	00018497          	auipc	s1,0x18
    80201e6e:	31648493          	addi	s1,s1,790 # 8021a180 <proc>
    80201e72:	00026917          	auipc	s2,0x26
    80201e76:	27e90913          	addi	s2,s2,638 # 802280f0 <bcache>
    acquire(&p->lock);
    80201e7a:	8526                	mv	a0,s1
    80201e7c:	fffff097          	auipc	ra,0xfffff
    80201e80:	872080e7          	jalr	-1934(ra) # 802006ee <acquire>
    if(p->state == UNUSED) {
    80201e84:	4c9c                	lw	a5,24(s1)
    80201e86:	cf81                	beqz	a5,80201e9e <allocproc+0x40>
      release(&p->lock);
    80201e88:	8526                	mv	a0,s1
    80201e8a:	fffff097          	auipc	ra,0xfffff
    80201e8e:	8b8080e7          	jalr	-1864(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e92:	47848493          	addi	s1,s1,1144
    80201e96:	ff2492e3          	bne	s1,s2,80201e7a <allocproc+0x1c>
  return NULL;
    80201e9a:	4481                	li	s1,0
    80201e9c:	a8ad                	j	80201f16 <allocproc+0xb8>
  p->pid = allocpid();
    80201e9e:	00000097          	auipc	ra,0x0
    80201ea2:	e1c080e7          	jalr	-484(ra) # 80201cba <allocpid>
    80201ea6:	dc88                	sw	a0,56(s1)
  p->priority = DEFAULT_PRIORITY;
    80201ea8:	4795                	li	a5,5
    80201eaa:	16f4aa23          	sw	a5,372(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201eae:	ffffe097          	auipc	ra,0xffffe
    80201eb2:	6d4080e7          	jalr	1748(ra) # 80200582 <kalloc>
    80201eb6:	892a                	mv	s2,a0
    80201eb8:	f0a8                	sd	a0,96(s1)
    80201eba:	c52d                	beqz	a0,80201f24 <allocproc+0xc6>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201ebc:	8526                	mv	a0,s1
    80201ebe:	00000097          	auipc	ra,0x0
    80201ec2:	e42080e7          	jalr	-446(ra) # 80201d00 <proc_pagetable>
    80201ec6:	e8a8                	sd	a0,80(s1)
    80201ec8:	c52d                	beqz	a0,80201f32 <allocproc+0xd4>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80201eca:	00000097          	auipc	ra,0x0
    80201ece:	856080e7          	jalr	-1962(ra) # 80201720 <proc_kpagetable>
    80201ed2:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201ed4:	cd39                	beqz	a0,80201f32 <allocproc+0xd4>
  p->kstack = VKSTACK;
    80201ed6:	0fb00793          	li	a5,251
    80201eda:	07fa                	slli	a5,a5,0x1e
    80201edc:	e0bc                	sd	a5,64(s1)
  for (int i = 0; i < NVMA; i++) {
    80201ede:	17848793          	addi	a5,s1,376
    80201ee2:	47848713          	addi	a4,s1,1144
    p->vmas[i].valid = 0;
    80201ee6:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < NVMA; i++) {
    80201eea:	03078793          	addi	a5,a5,48
    80201eee:	fee79ce3          	bne	a5,a4,80201ee6 <allocproc+0x88>
  memset(&p->context, 0, sizeof(p->context));
    80201ef2:	07000613          	li	a2,112
    80201ef6:	4581                	li	a1,0
    80201ef8:	06848513          	addi	a0,s1,104
    80201efc:	fffff097          	auipc	ra,0xfffff
    80201f00:	88e080e7          	jalr	-1906(ra) # 8020078a <memset>
  p->context.ra = (uint64)forkret;
    80201f04:	00000797          	auipc	a5,0x0
    80201f08:	d5078793          	addi	a5,a5,-688 # 80201c54 <forkret>
    80201f0c:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    80201f0e:	60bc                	ld	a5,64(s1)
    80201f10:	6705                	lui	a4,0x1
    80201f12:	97ba                	add	a5,a5,a4
    80201f14:	f8bc                	sd	a5,112(s1)
}
    80201f16:	8526                	mv	a0,s1
    80201f18:	60e2                	ld	ra,24(sp)
    80201f1a:	6442                	ld	s0,16(sp)
    80201f1c:	64a2                	ld	s1,8(sp)
    80201f1e:	6902                	ld	s2,0(sp)
    80201f20:	6105                	addi	sp,sp,32
    80201f22:	8082                	ret
    release(&p->lock);
    80201f24:	8526                	mv	a0,s1
    80201f26:	fffff097          	auipc	ra,0xfffff
    80201f2a:	81c080e7          	jalr	-2020(ra) # 80200742 <release>
    return NULL;
    80201f2e:	84ca                	mv	s1,s2
    80201f30:	b7dd                	j	80201f16 <allocproc+0xb8>
    freeproc(p);
    80201f32:	8526                	mv	a0,s1
    80201f34:	00000097          	auipc	ra,0x0
    80201f38:	eba080e7          	jalr	-326(ra) # 80201dee <freeproc>
    release(&p->lock);
    80201f3c:	8526                	mv	a0,s1
    80201f3e:	fffff097          	auipc	ra,0xfffff
    80201f42:	804080e7          	jalr	-2044(ra) # 80200742 <release>
    return NULL;
    80201f46:	4481                	li	s1,0
    80201f48:	b7f9                	j	80201f16 <allocproc+0xb8>

0000000080201f4a <userinit>:
{
    80201f4a:	1101                	addi	sp,sp,-32
    80201f4c:	ec06                	sd	ra,24(sp)
    80201f4e:	e822                	sd	s0,16(sp)
    80201f50:	e426                	sd	s1,8(sp)
    80201f52:	1000                	addi	s0,sp,32
  p = allocproc();
    80201f54:	00000097          	auipc	ra,0x0
    80201f58:	f0a080e7          	jalr	-246(ra) # 80201e5e <allocproc>
    80201f5c:	84aa                	mv	s1,a0
  initproc = p;
    80201f5e:	00018797          	auipc	a5,0x18
    80201f62:	20a7bd23          	sd	a0,538(a5) # 8021a178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201f66:	06000693          	li	a3,96
    80201f6a:	0000d617          	auipc	a2,0xd
    80201f6e:	09e60613          	addi	a2,a2,158 # 8020f008 <initcode>
    80201f72:	6d2c                	ld	a1,88(a0)
    80201f74:	6928                	ld	a0,80(a0)
    80201f76:	fffff097          	auipc	ra,0xfffff
    80201f7a:	fe4080e7          	jalr	-28(ra) # 80200f5a <uvminit>
  p->sz = PGSIZE;
    80201f7e:	6785                	lui	a5,0x1
    80201f80:	e4bc                	sd	a5,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201f82:	70b8                	ld	a4,96(s1)
    80201f84:	00073c23          	sd	zero,24(a4) # 1018 <_entry-0x801fefe8>
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201f88:	70b8                	ld	a4,96(s1)
    80201f8a:	fb1c                	sd	a5,48(a4)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201f8c:	4641                	li	a2,16
    80201f8e:	00008597          	auipc	a1,0x8
    80201f92:	6a258593          	addi	a1,a1,1698 # 8020a630 <etext+0x630>
    80201f96:	16048513          	addi	a0,s1,352
    80201f9a:	fffff097          	auipc	ra,0xfffff
    80201f9e:	93a080e7          	jalr	-1734(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    80201fa2:	4789                	li	a5,2
    80201fa4:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201fa6:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    80201faa:	8526                	mv	a0,s1
    80201fac:	ffffe097          	auipc	ra,0xffffe
    80201fb0:	796080e7          	jalr	1942(ra) # 80200742 <release>
}
    80201fb4:	60e2                	ld	ra,24(sp)
    80201fb6:	6442                	ld	s0,16(sp)
    80201fb8:	64a2                	ld	s1,8(sp)
    80201fba:	6105                	addi	sp,sp,32
    80201fbc:	8082                	ret

0000000080201fbe <growproc>:
{
    80201fbe:	1101                	addi	sp,sp,-32
    80201fc0:	ec06                	sd	ra,24(sp)
    80201fc2:	e822                	sd	s0,16(sp)
    80201fc4:	e426                	sd	s1,8(sp)
    80201fc6:	e04a                	sd	s2,0(sp)
    80201fc8:	1000                	addi	s0,sp,32
    80201fca:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201fcc:	00000097          	auipc	ra,0x0
    80201fd0:	c50080e7          	jalr	-944(ra) # 80201c1c <myproc>
    80201fd4:	892a                	mv	s2,a0
  sz = p->sz;
    80201fd6:	6530                	ld	a2,72(a0)
    80201fd8:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201fdc:	00904f63          	bgtz	s1,80201ffa <growproc+0x3c>
  } else if(n < 0){
    80201fe0:	0204ce63          	bltz	s1,8020201c <growproc+0x5e>
  p->sz = sz;
    80201fe4:	1782                	slli	a5,a5,0x20
    80201fe6:	9381                	srli	a5,a5,0x20
    80201fe8:	04f93423          	sd	a5,72(s2)
  return 0;
    80201fec:	4501                	li	a0,0
}
    80201fee:	60e2                	ld	ra,24(sp)
    80201ff0:	6442                	ld	s0,16(sp)
    80201ff2:	64a2                	ld	s1,8(sp)
    80201ff4:	6902                	ld	s2,0(sp)
    80201ff6:	6105                	addi	sp,sp,32
    80201ff8:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201ffa:	00f486bb          	addw	a3,s1,a5
    80201ffe:	1682                	slli	a3,a3,0x20
    80202000:	9281                	srli	a3,a3,0x20
    80202002:	1602                	slli	a2,a2,0x20
    80202004:	9201                	srli	a2,a2,0x20
    80202006:	6d2c                	ld	a1,88(a0)
    80202008:	6928                	ld	a0,80(a0)
    8020200a:	fffff097          	auipc	ra,0xfffff
    8020200e:	04a080e7          	jalr	74(ra) # 80201054 <uvmalloc>
    80202012:	0005079b          	sext.w	a5,a0
    80202016:	f7f9                	bnez	a5,80201fe4 <growproc+0x26>
      return -1;
    80202018:	557d                	li	a0,-1
    8020201a:	bfd1                	j	80201fee <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    8020201c:	00f486bb          	addw	a3,s1,a5
    80202020:	1682                	slli	a3,a3,0x20
    80202022:	9281                	srli	a3,a3,0x20
    80202024:	1602                	slli	a2,a2,0x20
    80202026:	9201                	srli	a2,a2,0x20
    80202028:	6d2c                	ld	a1,88(a0)
    8020202a:	6928                	ld	a0,80(a0)
    8020202c:	fffff097          	auipc	ra,0xfffff
    80202030:	fb8080e7          	jalr	-72(ra) # 80200fe4 <uvmdealloc>
    80202034:	0005079b          	sext.w	a5,a0
    80202038:	b775                	j	80201fe4 <growproc+0x26>

000000008020203a <clone>:
{
    8020203a:	7139                	addi	sp,sp,-64
    8020203c:	fc06                	sd	ra,56(sp)
    8020203e:	f822                	sd	s0,48(sp)
    80202040:	f426                	sd	s1,40(sp)
    80202042:	e852                	sd	s4,16(sp)
    80202044:	0080                	addi	s0,sp,64
    80202046:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80202048:	00000097          	auipc	ra,0x0
    8020204c:	bd4080e7          	jalr	-1068(ra) # 80201c1c <myproc>
    80202050:	8a2a                	mv	s4,a0
  if((np = allocproc()) == 0){
    80202052:	00000097          	auipc	ra,0x0
    80202056:	e0c080e7          	jalr	-500(ra) # 80201e5e <allocproc>
    8020205a:	16050563          	beqz	a0,802021c4 <clone+0x18a>
    8020205e:	ec4e                	sd	s3,24(sp)
    80202060:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80202062:	048a3683          	ld	a3,72(s4)
    80202066:	6d30                	ld	a2,88(a0)
    80202068:	692c                	ld	a1,80(a0)
    8020206a:	050a3503          	ld	a0,80(s4)
    8020206e:	fffff097          	auipc	ra,0xfffff
    80202072:	18e080e7          	jalr	398(ra) # 802011fc <uvmcopy>
    80202076:	06054063          	bltz	a0,802020d6 <clone+0x9c>
    8020207a:	f04a                	sd	s2,32(sp)
    8020207c:	e456                	sd	s5,8(sp)
  np->sz = p->sz;
    8020207e:	048a3783          	ld	a5,72(s4)
    80202082:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    80202086:	060a3683          	ld	a3,96(s4)
    8020208a:	87b6                	mv	a5,a3
    8020208c:	0609b703          	ld	a4,96(s3)
    80202090:	12068693          	addi	a3,a3,288
    80202094:	0007b883          	ld	a7,0(a5) # 1000 <_entry-0x801ff000>
    80202098:	0087b803          	ld	a6,8(a5)
    8020209c:	6b88                	ld	a0,16(a5)
    8020209e:	6f90                	ld	a2,24(a5)
    802020a0:	01173023          	sd	a7,0(a4)
    802020a4:	01073423          	sd	a6,8(a4)
    802020a8:	eb08                	sd	a0,16(a4)
    802020aa:	ef10                	sd	a2,24(a4)
    802020ac:	02078793          	addi	a5,a5,32
    802020b0:	02070713          	addi	a4,a4,32
    802020b4:	fed790e3          	bne	a5,a3,80202094 <clone+0x5a>
  np->trapframe->a0 = 0;
    802020b8:	0609b783          	ld	a5,96(s3)
    802020bc:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    802020c0:	c481                	beqz	s1,802020c8 <clone+0x8e>
    np->trapframe->sp = stack;
    802020c2:	0609b783          	ld	a5,96(s3)
    802020c6:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    802020c8:	0d8a0493          	addi	s1,s4,216
    802020cc:	0d898913          	addi	s2,s3,216
    802020d0:	158a0a93          	addi	s5,s4,344
    802020d4:	a015                	j	802020f8 <clone+0xbe>
    freeproc(np);
    802020d6:	854e                	mv	a0,s3
    802020d8:	00000097          	auipc	ra,0x0
    802020dc:	d16080e7          	jalr	-746(ra) # 80201dee <freeproc>
    release(&np->lock);
    802020e0:	854e                	mv	a0,s3
    802020e2:	ffffe097          	auipc	ra,0xffffe
    802020e6:	660080e7          	jalr	1632(ra) # 80200742 <release>
    return -1;
    802020ea:	54fd                	li	s1,-1
    802020ec:	69e2                	ld	s3,24(sp)
    802020ee:	a0e1                	j	802021b6 <clone+0x17c>
  for(int i = 0; i < NOFILE; i++)
    802020f0:	04a1                	addi	s1,s1,8
    802020f2:	0921                	addi	s2,s2,8
    802020f4:	01548b63          	beq	s1,s5,8020210a <clone+0xd0>
    if(p->ofile[i])
    802020f8:	6088                	ld	a0,0(s1)
    802020fa:	d97d                	beqz	a0,802020f0 <clone+0xb6>
      np->ofile[i] = filedup(p->ofile[i]);
    802020fc:	00002097          	auipc	ra,0x2
    80202100:	3a0080e7          	jalr	928(ra) # 8020449c <filedup>
    80202104:	00a93023          	sd	a0,0(s2)
    80202108:	b7e5                	j	802020f0 <clone+0xb6>
  np->cwd = edup(p->cwd);
    8020210a:	158a3503          	ld	a0,344(s4)
    8020210e:	00005097          	auipc	ra,0x5
    80202112:	5d4080e7          	jalr	1492(ra) # 802076e2 <edup>
    80202116:	14a9bc23          	sd	a0,344(s3)
  np->priority = p->priority;
    8020211a:	174a2783          	lw	a5,372(s4)
    8020211e:	16f9aa23          	sw	a5,372(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80202122:	4641                	li	a2,16
    80202124:	160a0593          	addi	a1,s4,352
    80202128:	16098513          	addi	a0,s3,352
    8020212c:	ffffe097          	auipc	ra,0xffffe
    80202130:	7a8080e7          	jalr	1960(ra) # 802008d4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    80202134:	178a0913          	addi	s2,s4,376
    80202138:	17898493          	addi	s1,s3,376
    8020213c:	47898a93          	addi	s5,s3,1144
    80202140:	a039                	j	8020214e <clone+0x114>
    80202142:	03090913          	addi	s2,s2,48
    80202146:	03048493          	addi	s1,s1,48
    8020214a:	03548d63          	beq	s1,s5,80202184 <clone+0x14a>
    if (p->vmas[i].valid) {
    8020214e:	00092783          	lw	a5,0(s2)
    80202152:	dbe5                	beqz	a5,80202142 <clone+0x108>
      np->vmas[i] = p->vmas[i];
    80202154:	00093583          	ld	a1,0(s2)
    80202158:	00893603          	ld	a2,8(s2)
    8020215c:	01093683          	ld	a3,16(s2)
    80202160:	01893703          	ld	a4,24(s2)
    80202164:	02093503          	ld	a0,32(s2)
    80202168:	02893783          	ld	a5,40(s2)
    8020216c:	e08c                	sd	a1,0(s1)
    8020216e:	e490                	sd	a2,8(s1)
    80202170:	e894                	sd	a3,16(s1)
    80202172:	ec98                	sd	a4,24(s1)
    80202174:	f088                	sd	a0,32(s1)
    80202176:	f49c                	sd	a5,40(s1)
      if (np->vmas[i].vm_file) {
    80202178:	d569                	beqz	a0,80202142 <clone+0x108>
        filedup(np->vmas[i].vm_file);
    8020217a:	00002097          	auipc	ra,0x2
    8020217e:	322080e7          	jalr	802(ra) # 8020449c <filedup>
    80202182:	b7c1                	j	80202142 <clone+0x108>
  pid = np->pid;
    80202184:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    80202188:	854e                	mv	a0,s3
    8020218a:	ffffe097          	auipc	ra,0xffffe
    8020218e:	5b8080e7          	jalr	1464(ra) # 80200742 <release>
  np->parent = p;
    80202192:	0349b023          	sd	s4,32(s3)
  acquire(&np->lock);
    80202196:	854e                	mv	a0,s3
    80202198:	ffffe097          	auipc	ra,0xffffe
    8020219c:	556080e7          	jalr	1366(ra) # 802006ee <acquire>
  np->state = RUNNABLE;
    802021a0:	4789                	li	a5,2
    802021a2:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    802021a6:	854e                	mv	a0,s3
    802021a8:	ffffe097          	auipc	ra,0xffffe
    802021ac:	59a080e7          	jalr	1434(ra) # 80200742 <release>
  return pid;
    802021b0:	7902                	ld	s2,32(sp)
    802021b2:	69e2                	ld	s3,24(sp)
    802021b4:	6aa2                	ld	s5,8(sp)
}
    802021b6:	8526                	mv	a0,s1
    802021b8:	70e2                	ld	ra,56(sp)
    802021ba:	7442                	ld	s0,48(sp)
    802021bc:	74a2                	ld	s1,40(sp)
    802021be:	6a42                	ld	s4,16(sp)
    802021c0:	6121                	addi	sp,sp,64
    802021c2:	8082                	ret
    return -1;
    802021c4:	54fd                	li	s1,-1
    802021c6:	bfc5                	j	802021b6 <clone+0x17c>

00000000802021c8 <reparent>:
{
    802021c8:	7179                	addi	sp,sp,-48
    802021ca:	f406                	sd	ra,40(sp)
    802021cc:	f022                	sd	s0,32(sp)
    802021ce:	ec26                	sd	s1,24(sp)
    802021d0:	e84a                	sd	s2,16(sp)
    802021d2:	e44e                	sd	s3,8(sp)
    802021d4:	e052                	sd	s4,0(sp)
    802021d6:	1800                	addi	s0,sp,48
    802021d8:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021da:	00018497          	auipc	s1,0x18
    802021de:	fa648493          	addi	s1,s1,-90 # 8021a180 <proc>
      pp->parent = initproc;
    802021e2:	00018a17          	auipc	s4,0x18
    802021e6:	e7ea0a13          	addi	s4,s4,-386 # 8021a060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021ea:	00026997          	auipc	s3,0x26
    802021ee:	f0698993          	addi	s3,s3,-250 # 802280f0 <bcache>
    802021f2:	a029                	j	802021fc <reparent+0x34>
    802021f4:	47848493          	addi	s1,s1,1144
    802021f8:	03348363          	beq	s1,s3,8020221e <reparent+0x56>
    if(pp->parent == p){
    802021fc:	709c                	ld	a5,32(s1)
    802021fe:	ff279be3          	bne	a5,s2,802021f4 <reparent+0x2c>
      acquire(&pp->lock);
    80202202:	8526                	mv	a0,s1
    80202204:	ffffe097          	auipc	ra,0xffffe
    80202208:	4ea080e7          	jalr	1258(ra) # 802006ee <acquire>
      pp->parent = initproc;
    8020220c:	118a3783          	ld	a5,280(s4)
    80202210:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80202212:	8526                	mv	a0,s1
    80202214:	ffffe097          	auipc	ra,0xffffe
    80202218:	52e080e7          	jalr	1326(ra) # 80200742 <release>
    8020221c:	bfe1                	j	802021f4 <reparent+0x2c>
}
    8020221e:	70a2                	ld	ra,40(sp)
    80202220:	7402                	ld	s0,32(sp)
    80202222:	64e2                	ld	s1,24(sp)
    80202224:	6942                	ld	s2,16(sp)
    80202226:	69a2                	ld	s3,8(sp)
    80202228:	6a02                	ld	s4,0(sp)
    8020222a:	6145                	addi	sp,sp,48
    8020222c:	8082                	ret

000000008020222e <scheduler>:
{
    8020222e:	711d                	addi	sp,sp,-96
    80202230:	ec86                	sd	ra,88(sp)
    80202232:	e8a2                	sd	s0,80(sp)
    80202234:	e4a6                	sd	s1,72(sp)
    80202236:	e0ca                	sd	s2,64(sp)
    80202238:	fc4e                	sd	s3,56(sp)
    8020223a:	f852                	sd	s4,48(sp)
    8020223c:	f456                	sd	s5,40(sp)
    8020223e:	f05a                	sd	s6,32(sp)
    80202240:	ec5e                	sd	s7,24(sp)
    80202242:	e862                	sd	s8,16(sp)
    80202244:	e466                	sd	s9,8(sp)
    80202246:	1080                	addi	s0,sp,96
    80202248:	8792                	mv	a5,tp
  int id = r_tp();
    8020224a:	2781                	sext.w	a5,a5
  c->proc = 0;
    8020224c:	00779c13          	slli	s8,a5,0x7
    80202250:	00018717          	auipc	a4,0x18
    80202254:	e1070713          	addi	a4,a4,-496 # 8021a060 <pid_lock>
    80202258:	9762                	add	a4,a4,s8
    8020225a:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    8020225e:	00018717          	auipc	a4,0x18
    80202262:	e2270713          	addi	a4,a4,-478 # 8021a080 <cpus+0x8>
    80202266:	9c3a                	add	s8,s8,a4
    struct proc *selected = 0;
    80202268:	4a81                	li	s5,0
    for(p = proc; p < &proc[NPROC]; p++){
    8020226a:	00026a17          	auipc	s4,0x26
    8020226e:	e86a0a13          	addi	s4,s4,-378 # 802280f0 <bcache>
        c->proc = p;
    80202272:	079e                	slli	a5,a5,0x7
    80202274:	00018b97          	auipc	s7,0x18
    80202278:	decb8b93          	addi	s7,s7,-532 # 8021a060 <pid_lock>
    8020227c:	9bbe                	add	s7,s7,a5
        w_satp(MAKE_SATP(p->kpagetable));
    8020227e:	5b7d                	li	s6,-1
    80202280:	1b7e                	slli	s6,s6,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    80202282:	0000fc97          	auipc	s9,0xf
    80202286:	eaecbc83          	ld	s9,-338(s9) # 80211130 <_GLOBAL_OFFSET_TABLE_+0x48>
    8020228a:	a061                	j	80202312 <scheduler+0xe4>
        release(&p->lock);
    8020228c:	8526                	mv	a0,s1
    8020228e:	ffffe097          	auipc	ra,0xffffe
    80202292:	4b4080e7          	jalr	1204(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++){
    80202296:	47848493          	addi	s1,s1,1144
    8020229a:	05448863          	beq	s1,s4,802022ea <scheduler+0xbc>
      acquire(&p->lock);
    8020229e:	8526                	mv	a0,s1
    802022a0:	ffffe097          	auipc	ra,0xffffe
    802022a4:	44e080e7          	jalr	1102(ra) # 802006ee <acquire>
      if(p->state != RUNNABLE){
    802022a8:	4c9c                	lw	a5,24(s1)
    802022aa:	ff3791e3          	bne	a5,s3,8020228c <scheduler+0x5e>
      int better = selected == 0 || p->priority < selected->priority ||
    802022ae:	02090c63          	beqz	s2,802022e6 <scheduler+0xb8>
    802022b2:	1744a703          	lw	a4,372(s1)
    802022b6:	17492783          	lw	a5,372(s2)
    802022ba:	00f74f63          	blt	a4,a5,802022d8 <scheduler+0xaa>
    802022be:	00f71763          	bne	a4,a5,802022cc <scheduler+0x9e>
        (p->priority == selected->priority && p->pid < selected->pid);
    802022c2:	5c98                	lw	a4,56(s1)
    802022c4:	03892783          	lw	a5,56(s2)
    802022c8:	00f74863          	blt	a4,a5,802022d8 <scheduler+0xaa>
      release(&p->lock);
    802022cc:	8526                	mv	a0,s1
    802022ce:	ffffe097          	auipc	ra,0xffffe
    802022d2:	474080e7          	jalr	1140(ra) # 80200742 <release>
    802022d6:	b7c1                	j	80202296 <scheduler+0x68>
          release(&selected->lock);
    802022d8:	854a                	mv	a0,s2
    802022da:	ffffe097          	auipc	ra,0xffffe
    802022de:	468080e7          	jalr	1128(ra) # 80200742 <release>
        selected = p;
    802022e2:	8926                	mv	s2,s1
    802022e4:	bf4d                	j	80202296 <scheduler+0x68>
    802022e6:	8926                	mv	s2,s1
    802022e8:	b77d                	j	80202296 <scheduler+0x68>
    if(p != 0){
    802022ea:	00090c63          	beqz	s2,80202302 <scheduler+0xd4>
      if(p->state == RUNNABLE){
    802022ee:	01892703          	lw	a4,24(s2)
    802022f2:	4789                	li	a5,2
    802022f4:	02f70c63          	beq	a4,a5,8020232c <scheduler+0xfe>
      release(&p->lock);
    802022f8:	854a                	mv	a0,s2
    802022fa:	ffffe097          	auipc	ra,0xffffe
    802022fe:	448080e7          	jalr	1096(ra) # 80200742 <release>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202302:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202306:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020230a:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    8020230e:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202312:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202316:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020231a:	10079073          	csrw	sstatus,a5
    struct proc *selected = 0;
    8020231e:	8956                	mv	s2,s5
    for(p = proc; p < &proc[NPROC]; p++){
    80202320:	00018497          	auipc	s1,0x18
    80202324:	e6048493          	addi	s1,s1,-416 # 8021a180 <proc>
      if(p->state != RUNNABLE){
    80202328:	4989                	li	s3,2
    8020232a:	bf95                	j	8020229e <scheduler+0x70>
        p->state = RUNNING;
    8020232c:	478d                	li	a5,3
    8020232e:	00f92c23          	sw	a5,24(s2)
        c->proc = p;
    80202332:	012bbc23          	sd	s2,24(s7)
        w_satp(MAKE_SATP(p->kpagetable));
    80202336:	05893783          	ld	a5,88(s2)
    8020233a:	83b1                	srli	a5,a5,0xc
    8020233c:	0167e7b3          	or	a5,a5,s6
  asm volatile("csrw satp, %0" : : "r" (x));
    80202340:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80202344:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    80202348:	06890593          	addi	a1,s2,104
    8020234c:	8562                	mv	a0,s8
    8020234e:	00000097          	auipc	ra,0x0
    80202352:	722080e7          	jalr	1826(ra) # 80202a70 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    80202356:	000cb783          	ld	a5,0(s9)
    8020235a:	83b1                	srli	a5,a5,0xc
    8020235c:	0167e7b3          	or	a5,a5,s6
  asm volatile("csrw satp, %0" : : "r" (x));
    80202360:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80202364:	12000073          	sfence.vma
        c->proc = 0;
    80202368:	000bbc23          	sd	zero,24(s7)
      release(&p->lock);
    8020236c:	854a                	mv	a0,s2
    8020236e:	ffffe097          	auipc	ra,0xffffe
    80202372:	3d4080e7          	jalr	980(ra) # 80200742 <release>
    if(found == 0){
    80202376:	bf71                	j	80202312 <scheduler+0xe4>

0000000080202378 <sched>:
{
    80202378:	7179                	addi	sp,sp,-48
    8020237a:	f406                	sd	ra,40(sp)
    8020237c:	f022                	sd	s0,32(sp)
    8020237e:	ec26                	sd	s1,24(sp)
    80202380:	e84a                	sd	s2,16(sp)
    80202382:	e44e                	sd	s3,8(sp)
    80202384:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80202386:	00000097          	auipc	ra,0x0
    8020238a:	896080e7          	jalr	-1898(ra) # 80201c1c <myproc>
    8020238e:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80202390:	ffffe097          	auipc	ra,0xffffe
    80202394:	330080e7          	jalr	816(ra) # 802006c0 <holding>
    80202398:	c93d                	beqz	a0,8020240e <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020239a:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    8020239c:	2781                	sext.w	a5,a5
    8020239e:	079e                	slli	a5,a5,0x7
    802023a0:	00018717          	auipc	a4,0x18
    802023a4:	cc070713          	addi	a4,a4,-832 # 8021a060 <pid_lock>
    802023a8:	97ba                	add	a5,a5,a4
    802023aa:	0907a703          	lw	a4,144(a5)
    802023ae:	4785                	li	a5,1
    802023b0:	06f71763          	bne	a4,a5,8020241e <sched+0xa6>
  if(p->state == RUNNING)
    802023b4:	4c98                	lw	a4,24(s1)
    802023b6:	478d                	li	a5,3
    802023b8:	06f70b63          	beq	a4,a5,8020242e <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802023bc:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    802023c0:	8b89                	andi	a5,a5,2
  if(intr_get())
    802023c2:	efb5                	bnez	a5,8020243e <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    802023c4:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    802023c6:	00018917          	auipc	s2,0x18
    802023ca:	c9a90913          	addi	s2,s2,-870 # 8021a060 <pid_lock>
    802023ce:	2781                	sext.w	a5,a5
    802023d0:	079e                	slli	a5,a5,0x7
    802023d2:	97ca                	add	a5,a5,s2
    802023d4:	0947a983          	lw	s3,148(a5)
    802023d8:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    802023da:	2781                	sext.w	a5,a5
    802023dc:	079e                	slli	a5,a5,0x7
    802023de:	00018597          	auipc	a1,0x18
    802023e2:	ca258593          	addi	a1,a1,-862 # 8021a080 <cpus+0x8>
    802023e6:	95be                	add	a1,a1,a5
    802023e8:	06848513          	addi	a0,s1,104
    802023ec:	00000097          	auipc	ra,0x0
    802023f0:	684080e7          	jalr	1668(ra) # 80202a70 <swtch>
    802023f4:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    802023f6:	2781                	sext.w	a5,a5
    802023f8:	079e                	slli	a5,a5,0x7
    802023fa:	993e                	add	s2,s2,a5
    802023fc:	09392a23          	sw	s3,148(s2)
}
    80202400:	70a2                	ld	ra,40(sp)
    80202402:	7402                	ld	s0,32(sp)
    80202404:	64e2                	ld	s1,24(sp)
    80202406:	6942                	ld	s2,16(sp)
    80202408:	69a2                	ld	s3,8(sp)
    8020240a:	6145                	addi	sp,sp,48
    8020240c:	8082                	ret
    panic("sched p->lock");
    8020240e:	00008517          	auipc	a0,0x8
    80202412:	23250513          	addi	a0,a0,562 # 8020a640 <etext+0x640>
    80202416:	ffffe097          	auipc	ra,0xffffe
    8020241a:	d2e080e7          	jalr	-722(ra) # 80200144 <panic>
    panic("sched locks");
    8020241e:	00008517          	auipc	a0,0x8
    80202422:	23250513          	addi	a0,a0,562 # 8020a650 <etext+0x650>
    80202426:	ffffe097          	auipc	ra,0xffffe
    8020242a:	d1e080e7          	jalr	-738(ra) # 80200144 <panic>
    panic("sched running");
    8020242e:	00008517          	auipc	a0,0x8
    80202432:	23250513          	addi	a0,a0,562 # 8020a660 <etext+0x660>
    80202436:	ffffe097          	auipc	ra,0xffffe
    8020243a:	d0e080e7          	jalr	-754(ra) # 80200144 <panic>
    panic("sched interruptible");
    8020243e:	00008517          	auipc	a0,0x8
    80202442:	23250513          	addi	a0,a0,562 # 8020a670 <etext+0x670>
    80202446:	ffffe097          	auipc	ra,0xffffe
    8020244a:	cfe080e7          	jalr	-770(ra) # 80200144 <panic>

000000008020244e <exit>:
{
    8020244e:	7179                	addi	sp,sp,-48
    80202450:	f406                	sd	ra,40(sp)
    80202452:	f022                	sd	s0,32(sp)
    80202454:	ec26                	sd	s1,24(sp)
    80202456:	e84a                	sd	s2,16(sp)
    80202458:	e44e                	sd	s3,8(sp)
    8020245a:	e052                	sd	s4,0(sp)
    8020245c:	1800                	addi	s0,sp,48
    8020245e:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    80202460:	fffff097          	auipc	ra,0xfffff
    80202464:	7bc080e7          	jalr	1980(ra) # 80201c1c <myproc>
    80202468:	89aa                	mv	s3,a0
  if(p == initproc)
    8020246a:	00018797          	auipc	a5,0x18
    8020246e:	d0e7b783          	ld	a5,-754(a5) # 8021a178 <initproc>
    80202472:	0d850493          	addi	s1,a0,216
    80202476:	15850913          	addi	s2,a0,344
    8020247a:	02a79363          	bne	a5,a0,802024a0 <exit+0x52>
    panic("init exiting");
    8020247e:	00008517          	auipc	a0,0x8
    80202482:	20a50513          	addi	a0,a0,522 # 8020a688 <etext+0x688>
    80202486:	ffffe097          	auipc	ra,0xffffe
    8020248a:	cbe080e7          	jalr	-834(ra) # 80200144 <panic>
      fileclose(f);
    8020248e:	00002097          	auipc	ra,0x2
    80202492:	060080e7          	jalr	96(ra) # 802044ee <fileclose>
      p->ofile[fd] = 0;
    80202496:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    8020249a:	04a1                	addi	s1,s1,8
    8020249c:	01248563          	beq	s1,s2,802024a6 <exit+0x58>
    if(p->ofile[fd]){
    802024a0:	6088                	ld	a0,0(s1)
    802024a2:	f575                	bnez	a0,8020248e <exit+0x40>
    802024a4:	bfdd                	j	8020249a <exit+0x4c>
  eput(p->cwd);
    802024a6:	1589b503          	ld	a0,344(s3)
    802024aa:	00005097          	auipc	ra,0x5
    802024ae:	51a080e7          	jalr	1306(ra) # 802079c4 <eput>
  p->cwd = 0;
    802024b2:	1409bc23          	sd	zero,344(s3)
  vma_free(p);
    802024b6:	854e                	mv	a0,s3
    802024b8:	fffff097          	auipc	ra,0xfffff
    802024bc:	4ae080e7          	jalr	1198(ra) # 80201966 <vma_free>
  acquire(&initproc->lock);
    802024c0:	00018497          	auipc	s1,0x18
    802024c4:	ba048493          	addi	s1,s1,-1120 # 8021a060 <pid_lock>
    802024c8:	1184b503          	ld	a0,280(s1)
    802024cc:	ffffe097          	auipc	ra,0xffffe
    802024d0:	222080e7          	jalr	546(ra) # 802006ee <acquire>
  wakeup1(initproc);
    802024d4:	1184b503          	ld	a0,280(s1)
    802024d8:	fffff097          	auipc	ra,0xfffff
    802024dc:	558080e7          	jalr	1368(ra) # 80201a30 <wakeup1>
  release(&initproc->lock);
    802024e0:	1184b503          	ld	a0,280(s1)
    802024e4:	ffffe097          	auipc	ra,0xffffe
    802024e8:	25e080e7          	jalr	606(ra) # 80200742 <release>
  acquire(&p->lock);
    802024ec:	854e                	mv	a0,s3
    802024ee:	ffffe097          	auipc	ra,0xffffe
    802024f2:	200080e7          	jalr	512(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    802024f6:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    802024fa:	854e                	mv	a0,s3
    802024fc:	ffffe097          	auipc	ra,0xffffe
    80202500:	246080e7          	jalr	582(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    80202504:	8526                	mv	a0,s1
    80202506:	ffffe097          	auipc	ra,0xffffe
    8020250a:	1e8080e7          	jalr	488(ra) # 802006ee <acquire>
  acquire(&p->lock);
    8020250e:	854e                	mv	a0,s3
    80202510:	ffffe097          	auipc	ra,0xffffe
    80202514:	1de080e7          	jalr	478(ra) # 802006ee <acquire>
  reparent(p);
    80202518:	854e                	mv	a0,s3
    8020251a:	00000097          	auipc	ra,0x0
    8020251e:	cae080e7          	jalr	-850(ra) # 802021c8 <reparent>
  wakeup1(original_parent);
    80202522:	8526                	mv	a0,s1
    80202524:	fffff097          	auipc	ra,0xfffff
    80202528:	50c080e7          	jalr	1292(ra) # 80201a30 <wakeup1>
  p->xstate = status;
    8020252c:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    80202530:	4791                	li	a5,4
    80202532:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    80202536:	8526                	mv	a0,s1
    80202538:	ffffe097          	auipc	ra,0xffffe
    8020253c:	20a080e7          	jalr	522(ra) # 80200742 <release>
  sched();
    80202540:	00000097          	auipc	ra,0x0
    80202544:	e38080e7          	jalr	-456(ra) # 80202378 <sched>
  panic("zombie exit");
    80202548:	00008517          	auipc	a0,0x8
    8020254c:	15050513          	addi	a0,a0,336 # 8020a698 <etext+0x698>
    80202550:	ffffe097          	auipc	ra,0xffffe
    80202554:	bf4080e7          	jalr	-1036(ra) # 80200144 <panic>

0000000080202558 <yield>:
{
    80202558:	1101                	addi	sp,sp,-32
    8020255a:	ec06                	sd	ra,24(sp)
    8020255c:	e822                	sd	s0,16(sp)
    8020255e:	e426                	sd	s1,8(sp)
    80202560:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80202562:	fffff097          	auipc	ra,0xfffff
    80202566:	6ba080e7          	jalr	1722(ra) # 80201c1c <myproc>
    8020256a:	84aa                	mv	s1,a0
  acquire(&p->lock);
    8020256c:	ffffe097          	auipc	ra,0xffffe
    80202570:	182080e7          	jalr	386(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    80202574:	4789                	li	a5,2
    80202576:	cc9c                	sw	a5,24(s1)
  sched();
    80202578:	00000097          	auipc	ra,0x0
    8020257c:	e00080e7          	jalr	-512(ra) # 80202378 <sched>
  release(&p->lock);
    80202580:	8526                	mv	a0,s1
    80202582:	ffffe097          	auipc	ra,0xffffe
    80202586:	1c0080e7          	jalr	448(ra) # 80200742 <release>
}
    8020258a:	60e2                	ld	ra,24(sp)
    8020258c:	6442                	ld	s0,16(sp)
    8020258e:	64a2                	ld	s1,8(sp)
    80202590:	6105                	addi	sp,sp,32
    80202592:	8082                	ret

0000000080202594 <sleep>:
{
    80202594:	7179                	addi	sp,sp,-48
    80202596:	f406                	sd	ra,40(sp)
    80202598:	f022                	sd	s0,32(sp)
    8020259a:	ec26                	sd	s1,24(sp)
    8020259c:	e84a                	sd	s2,16(sp)
    8020259e:	e44e                	sd	s3,8(sp)
    802025a0:	1800                	addi	s0,sp,48
    802025a2:	89aa                	mv	s3,a0
    802025a4:	892e                	mv	s2,a1
  struct proc *p = myproc();
    802025a6:	fffff097          	auipc	ra,0xfffff
    802025aa:	676080e7          	jalr	1654(ra) # 80201c1c <myproc>
    802025ae:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    802025b0:	05250663          	beq	a0,s2,802025fc <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    802025b4:	ffffe097          	auipc	ra,0xffffe
    802025b8:	13a080e7          	jalr	314(ra) # 802006ee <acquire>
    release(lk);
    802025bc:	854a                	mv	a0,s2
    802025be:	ffffe097          	auipc	ra,0xffffe
    802025c2:	184080e7          	jalr	388(ra) # 80200742 <release>
  p->chan = chan;
    802025c6:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    802025ca:	4785                	li	a5,1
    802025cc:	cc9c                	sw	a5,24(s1)
  sched();
    802025ce:	00000097          	auipc	ra,0x0
    802025d2:	daa080e7          	jalr	-598(ra) # 80202378 <sched>
  p->chan = 0;
    802025d6:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    802025da:	8526                	mv	a0,s1
    802025dc:	ffffe097          	auipc	ra,0xffffe
    802025e0:	166080e7          	jalr	358(ra) # 80200742 <release>
    acquire(lk);
    802025e4:	854a                	mv	a0,s2
    802025e6:	ffffe097          	auipc	ra,0xffffe
    802025ea:	108080e7          	jalr	264(ra) # 802006ee <acquire>
}
    802025ee:	70a2                	ld	ra,40(sp)
    802025f0:	7402                	ld	s0,32(sp)
    802025f2:	64e2                	ld	s1,24(sp)
    802025f4:	6942                	ld	s2,16(sp)
    802025f6:	69a2                	ld	s3,8(sp)
    802025f8:	6145                	addi	sp,sp,48
    802025fa:	8082                	ret
  p->chan = chan;
    802025fc:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    80202600:	4785                	li	a5,1
    80202602:	cd1c                	sw	a5,24(a0)
  sched();
    80202604:	00000097          	auipc	ra,0x0
    80202608:	d74080e7          	jalr	-652(ra) # 80202378 <sched>
  p->chan = 0;
    8020260c:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    80202610:	bff9                	j	802025ee <sleep+0x5a>

0000000080202612 <wait>:
{
    80202612:	715d                	addi	sp,sp,-80
    80202614:	e486                	sd	ra,72(sp)
    80202616:	e0a2                	sd	s0,64(sp)
    80202618:	fc26                	sd	s1,56(sp)
    8020261a:	f84a                	sd	s2,48(sp)
    8020261c:	f44e                	sd	s3,40(sp)
    8020261e:	f052                	sd	s4,32(sp)
    80202620:	ec56                	sd	s5,24(sp)
    80202622:	e85a                	sd	s6,16(sp)
    80202624:	e45e                	sd	s7,8(sp)
    80202626:	0880                	addi	s0,sp,80
    80202628:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    8020262a:	fffff097          	auipc	ra,0xfffff
    8020262e:	5f2080e7          	jalr	1522(ra) # 80201c1c <myproc>
    80202632:	892a                	mv	s2,a0
  acquire(&p->lock);
    80202634:	ffffe097          	auipc	ra,0xffffe
    80202638:	0ba080e7          	jalr	186(ra) # 802006ee <acquire>
    havekids = 0;
    8020263c:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    8020263e:	4a11                	li	s4,4
        havekids = 1;
    80202640:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    80202642:	00026997          	auipc	s3,0x26
    80202646:	aae98993          	addi	s3,s3,-1362 # 802280f0 <bcache>
    8020264a:	a075                	j	802026f6 <wait+0xe4>
          pid = np->pid;
    8020264c:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    80202650:	000b0c63          	beqz	s6,80202668 <wait+0x56>
    80202654:	4611                	li	a2,4
    80202656:	03448593          	addi	a1,s1,52
    8020265a:	855a                	mv	a0,s6
    8020265c:	fffff097          	auipc	ra,0xfffff
    80202660:	d72080e7          	jalr	-654(ra) # 802013ce <copyout2>
    80202664:	02054d63          	bltz	a0,8020269e <wait+0x8c>
          freeproc(np);
    80202668:	8526                	mv	a0,s1
    8020266a:	fffff097          	auipc	ra,0xfffff
    8020266e:	784080e7          	jalr	1924(ra) # 80201dee <freeproc>
          release(&np->lock);
    80202672:	8526                	mv	a0,s1
    80202674:	ffffe097          	auipc	ra,0xffffe
    80202678:	0ce080e7          	jalr	206(ra) # 80200742 <release>
          release(&p->lock);
    8020267c:	854a                	mv	a0,s2
    8020267e:	ffffe097          	auipc	ra,0xffffe
    80202682:	0c4080e7          	jalr	196(ra) # 80200742 <release>
}
    80202686:	854e                	mv	a0,s3
    80202688:	60a6                	ld	ra,72(sp)
    8020268a:	6406                	ld	s0,64(sp)
    8020268c:	74e2                	ld	s1,56(sp)
    8020268e:	7942                	ld	s2,48(sp)
    80202690:	79a2                	ld	s3,40(sp)
    80202692:	7a02                	ld	s4,32(sp)
    80202694:	6ae2                	ld	s5,24(sp)
    80202696:	6b42                	ld	s6,16(sp)
    80202698:	6ba2                	ld	s7,8(sp)
    8020269a:	6161                	addi	sp,sp,80
    8020269c:	8082                	ret
            release(&np->lock);
    8020269e:	8526                	mv	a0,s1
    802026a0:	ffffe097          	auipc	ra,0xffffe
    802026a4:	0a2080e7          	jalr	162(ra) # 80200742 <release>
            release(&p->lock);
    802026a8:	854a                	mv	a0,s2
    802026aa:	ffffe097          	auipc	ra,0xffffe
    802026ae:	098080e7          	jalr	152(ra) # 80200742 <release>
            return -1;
    802026b2:	59fd                	li	s3,-1
    802026b4:	bfc9                	j	80202686 <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    802026b6:	47848493          	addi	s1,s1,1144
    802026ba:	03348463          	beq	s1,s3,802026e2 <wait+0xd0>
      if(np->parent == p){
    802026be:	709c                	ld	a5,32(s1)
    802026c0:	ff279be3          	bne	a5,s2,802026b6 <wait+0xa4>
        acquire(&np->lock);
    802026c4:	8526                	mv	a0,s1
    802026c6:	ffffe097          	auipc	ra,0xffffe
    802026ca:	028080e7          	jalr	40(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    802026ce:	4c9c                	lw	a5,24(s1)
    802026d0:	f7478ee3          	beq	a5,s4,8020264c <wait+0x3a>
        release(&np->lock);
    802026d4:	8526                	mv	a0,s1
    802026d6:	ffffe097          	auipc	ra,0xffffe
    802026da:	06c080e7          	jalr	108(ra) # 80200742 <release>
        havekids = 1;
    802026de:	8756                	mv	a4,s5
    802026e0:	bfd9                	j	802026b6 <wait+0xa4>
    if(!havekids || p->killed){
    802026e2:	c305                	beqz	a4,80202702 <wait+0xf0>
    802026e4:	03092783          	lw	a5,48(s2)
    802026e8:	ef89                	bnez	a5,80202702 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    802026ea:	85ca                	mv	a1,s2
    802026ec:	854a                	mv	a0,s2
    802026ee:	00000097          	auipc	ra,0x0
    802026f2:	ea6080e7          	jalr	-346(ra) # 80202594 <sleep>
    havekids = 0;
    802026f6:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    802026f8:	00018497          	auipc	s1,0x18
    802026fc:	a8848493          	addi	s1,s1,-1400 # 8021a180 <proc>
    80202700:	bf7d                	j	802026be <wait+0xac>
      release(&p->lock);
    80202702:	854a                	mv	a0,s2
    80202704:	ffffe097          	auipc	ra,0xffffe
    80202708:	03e080e7          	jalr	62(ra) # 80200742 <release>
      return -1;
    8020270c:	59fd                	li	s3,-1
    8020270e:	bfa5                	j	80202686 <wait+0x74>

0000000080202710 <wakeup>:
{
    80202710:	7139                	addi	sp,sp,-64
    80202712:	fc06                	sd	ra,56(sp)
    80202714:	f822                	sd	s0,48(sp)
    80202716:	f426                	sd	s1,40(sp)
    80202718:	f04a                	sd	s2,32(sp)
    8020271a:	ec4e                	sd	s3,24(sp)
    8020271c:	e852                	sd	s4,16(sp)
    8020271e:	e456                	sd	s5,8(sp)
    80202720:	0080                	addi	s0,sp,64
    80202722:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    80202724:	00018497          	auipc	s1,0x18
    80202728:	a5c48493          	addi	s1,s1,-1444 # 8021a180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    8020272c:	4985                	li	s3,1
      p->state = RUNNABLE;
    8020272e:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    80202730:	00026917          	auipc	s2,0x26
    80202734:	9c090913          	addi	s2,s2,-1600 # 802280f0 <bcache>
    80202738:	a811                	j	8020274c <wakeup+0x3c>
    release(&p->lock);
    8020273a:	8526                	mv	a0,s1
    8020273c:	ffffe097          	auipc	ra,0xffffe
    80202740:	006080e7          	jalr	6(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80202744:	47848493          	addi	s1,s1,1144
    80202748:	03248063          	beq	s1,s2,80202768 <wakeup+0x58>
    acquire(&p->lock);
    8020274c:	8526                	mv	a0,s1
    8020274e:	ffffe097          	auipc	ra,0xffffe
    80202752:	fa0080e7          	jalr	-96(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    80202756:	4c9c                	lw	a5,24(s1)
    80202758:	ff3791e3          	bne	a5,s3,8020273a <wakeup+0x2a>
    8020275c:	749c                	ld	a5,40(s1)
    8020275e:	fd479ee3          	bne	a5,s4,8020273a <wakeup+0x2a>
      p->state = RUNNABLE;
    80202762:	0154ac23          	sw	s5,24(s1)
    80202766:	bfd1                	j	8020273a <wakeup+0x2a>
}
    80202768:	70e2                	ld	ra,56(sp)
    8020276a:	7442                	ld	s0,48(sp)
    8020276c:	74a2                	ld	s1,40(sp)
    8020276e:	7902                	ld	s2,32(sp)
    80202770:	69e2                	ld	s3,24(sp)
    80202772:	6a42                	ld	s4,16(sp)
    80202774:	6aa2                	ld	s5,8(sp)
    80202776:	6121                	addi	sp,sp,64
    80202778:	8082                	ret

000000008020277a <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    8020277a:	7179                	addi	sp,sp,-48
    8020277c:	f406                	sd	ra,40(sp)
    8020277e:	f022                	sd	s0,32(sp)
    80202780:	ec26                	sd	s1,24(sp)
    80202782:	e84a                	sd	s2,16(sp)
    80202784:	e44e                	sd	s3,8(sp)
    80202786:	1800                	addi	s0,sp,48
    80202788:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    8020278a:	00018497          	auipc	s1,0x18
    8020278e:	9f648493          	addi	s1,s1,-1546 # 8021a180 <proc>
    80202792:	00026997          	auipc	s3,0x26
    80202796:	95e98993          	addi	s3,s3,-1698 # 802280f0 <bcache>
    acquire(&p->lock);
    8020279a:	8526                	mv	a0,s1
    8020279c:	ffffe097          	auipc	ra,0xffffe
    802027a0:	f52080e7          	jalr	-174(ra) # 802006ee <acquire>
    if(p->pid == pid){
    802027a4:	5c9c                	lw	a5,56(s1)
    802027a6:	01278d63          	beq	a5,s2,802027c0 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    802027aa:	8526                	mv	a0,s1
    802027ac:	ffffe097          	auipc	ra,0xffffe
    802027b0:	f96080e7          	jalr	-106(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    802027b4:	47848493          	addi	s1,s1,1144
    802027b8:	ff3491e3          	bne	s1,s3,8020279a <kill+0x20>
  }
  return -1;
    802027bc:	557d                	li	a0,-1
    802027be:	a821                	j	802027d6 <kill+0x5c>
      p->killed = 1;
    802027c0:	4785                	li	a5,1
    802027c2:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    802027c4:	4c98                	lw	a4,24(s1)
    802027c6:	00f70f63          	beq	a4,a5,802027e4 <kill+0x6a>
      release(&p->lock);
    802027ca:	8526                	mv	a0,s1
    802027cc:	ffffe097          	auipc	ra,0xffffe
    802027d0:	f76080e7          	jalr	-138(ra) # 80200742 <release>
      return 0;
    802027d4:	4501                	li	a0,0
}
    802027d6:	70a2                	ld	ra,40(sp)
    802027d8:	7402                	ld	s0,32(sp)
    802027da:	64e2                	ld	s1,24(sp)
    802027dc:	6942                	ld	s2,16(sp)
    802027de:	69a2                	ld	s3,8(sp)
    802027e0:	6145                	addi	sp,sp,48
    802027e2:	8082                	ret
        p->state = RUNNABLE;
    802027e4:	4789                	li	a5,2
    802027e6:	cc9c                	sw	a5,24(s1)
    802027e8:	b7cd                	j	802027ca <kill+0x50>

00000000802027ea <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    802027ea:	1101                	addi	sp,sp,-32
    802027ec:	ec06                	sd	ra,24(sp)
    802027ee:	e822                	sd	s0,16(sp)
    802027f0:	e426                	sd	s1,8(sp)
    802027f2:	1000                	addi	s0,sp,32
    802027f4:	84aa                	mv	s1,a0
    802027f6:	852e                	mv	a0,a1
    802027f8:	85b2                	mv	a1,a2
    802027fa:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    802027fc:	c891                	beqz	s1,80202810 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    802027fe:	fffff097          	auipc	ra,0xfffff
    80202802:	bd0080e7          	jalr	-1072(ra) # 802013ce <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80202806:	60e2                	ld	ra,24(sp)
    80202808:	6442                	ld	s0,16(sp)
    8020280a:	64a2                	ld	s1,8(sp)
    8020280c:	6105                	addi	sp,sp,32
    8020280e:	8082                	ret
    memmove((char *)dst, src, len);
    80202810:	0006861b          	sext.w	a2,a3
    80202814:	ffffe097          	auipc	ra,0xffffe
    80202818:	fd2080e7          	jalr	-46(ra) # 802007e6 <memmove>
    return 0;
    8020281c:	8526                	mv	a0,s1
    8020281e:	b7e5                	j	80202806 <either_copyout+0x1c>

0000000080202820 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    80202820:	1101                	addi	sp,sp,-32
    80202822:	ec06                	sd	ra,24(sp)
    80202824:	e822                	sd	s0,16(sp)
    80202826:	e426                	sd	s1,8(sp)
    80202828:	1000                	addi	s0,sp,32
    8020282a:	84ae                	mv	s1,a1
    8020282c:	85b2                	mv	a1,a2
    8020282e:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    80202830:	c891                	beqz	s1,80202844 <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    80202832:	fffff097          	auipc	ra,0xfffff
    80202836:	c68080e7          	jalr	-920(ra) # 8020149a <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    8020283a:	60e2                	ld	ra,24(sp)
    8020283c:	6442                	ld	s0,16(sp)
    8020283e:	64a2                	ld	s1,8(sp)
    80202840:	6105                	addi	sp,sp,32
    80202842:	8082                	ret
    memmove(dst, (char*)src, len);
    80202844:	0006861b          	sext.w	a2,a3
    80202848:	ffffe097          	auipc	ra,0xffffe
    8020284c:	f9e080e7          	jalr	-98(ra) # 802007e6 <memmove>
    return 0;
    80202850:	8526                	mv	a0,s1
    80202852:	b7e5                	j	8020283a <either_copyin+0x1a>

0000000080202854 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    80202854:	715d                	addi	sp,sp,-80
    80202856:	e486                	sd	ra,72(sp)
    80202858:	e0a2                	sd	s0,64(sp)
    8020285a:	fc26                	sd	s1,56(sp)
    8020285c:	f84a                	sd	s2,48(sp)
    8020285e:	f44e                	sd	s3,40(sp)
    80202860:	f052                	sd	s4,32(sp)
    80202862:	ec56                	sd	s5,24(sp)
    80202864:	e85a                	sd	s6,16(sp)
    80202866:	e45e                	sd	s7,8(sp)
    80202868:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    8020286a:	00008517          	auipc	a0,0x8
    8020286e:	e4650513          	addi	a0,a0,-442 # 8020a6b0 <etext+0x6b0>
    80202872:	ffffe097          	auipc	ra,0xffffe
    80202876:	91c080e7          	jalr	-1764(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    8020287a:	00018497          	auipc	s1,0x18
    8020287e:	a6648493          	addi	s1,s1,-1434 # 8021a2e0 <proc+0x160>
    80202882:	00026917          	auipc	s2,0x26
    80202886:	9ce90913          	addi	s2,s2,-1586 # 80228250 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020288a:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    8020288c:	00008997          	auipc	s3,0x8
    80202890:	e1c98993          	addi	s3,s3,-484 # 8020a6a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202894:	00008a97          	auipc	s5,0x8
    80202898:	e34a8a93          	addi	s5,s5,-460 # 8020a6c8 <etext+0x6c8>
    printf("\n");
    8020289c:	00007a17          	auipc	s4,0x7
    802028a0:	784a0a13          	addi	s4,s4,1924 # 8020a020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    802028a4:	0000cb97          	auipc	s7,0xc
    802028a8:	7c4b8b93          	addi	s7,s7,1988 # 8020f068 <states.0>
    802028ac:	a01d                	j	802028d2 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    802028ae:	ee86b703          	ld	a4,-280(a3)
    802028b2:	ed86a583          	lw	a1,-296(a3)
    802028b6:	8556                	mv	a0,s5
    802028b8:	ffffe097          	auipc	ra,0xffffe
    802028bc:	8d6080e7          	jalr	-1834(ra) # 8020018e <printf>
    printf("\n");
    802028c0:	8552                	mv	a0,s4
    802028c2:	ffffe097          	auipc	ra,0xffffe
    802028c6:	8cc080e7          	jalr	-1844(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    802028ca:	47848493          	addi	s1,s1,1144
    802028ce:	03248263          	beq	s1,s2,802028f2 <procdump+0x9e>
    if(p->state == UNUSED)
    802028d2:	86a6                	mv	a3,s1
    802028d4:	eb84a783          	lw	a5,-328(s1)
    802028d8:	dbed                	beqz	a5,802028ca <procdump+0x76>
      state = "???";
    802028da:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    802028dc:	fcfb69e3          	bltu	s6,a5,802028ae <procdump+0x5a>
    802028e0:	02079713          	slli	a4,a5,0x20
    802028e4:	01d75793          	srli	a5,a4,0x1d
    802028e8:	97de                	add	a5,a5,s7
    802028ea:	6390                	ld	a2,0(a5)
    802028ec:	f269                	bnez	a2,802028ae <procdump+0x5a>
      state = "???";
    802028ee:	864e                	mv	a2,s3
    802028f0:	bf7d                	j	802028ae <procdump+0x5a>
  }
}
    802028f2:	60a6                	ld	ra,72(sp)
    802028f4:	6406                	ld	s0,64(sp)
    802028f6:	74e2                	ld	s1,56(sp)
    802028f8:	7942                	ld	s2,48(sp)
    802028fa:	79a2                	ld	s3,40(sp)
    802028fc:	7a02                	ld	s4,32(sp)
    802028fe:	6ae2                	ld	s5,24(sp)
    80202900:	6b42                	ld	s6,16(sp)
    80202902:	6ba2                	ld	s7,8(sp)
    80202904:	6161                	addi	sp,sp,80
    80202906:	8082                	ret

0000000080202908 <procnum>:

uint64
procnum(void)
{
    80202908:	1141                	addi	sp,sp,-16
    8020290a:	e422                	sd	s0,8(sp)
    8020290c:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    8020290e:	00018797          	auipc	a5,0x18
    80202912:	87278793          	addi	a5,a5,-1934 # 8021a180 <proc>
  int num = 0;
    80202916:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    80202918:	00025697          	auipc	a3,0x25
    8020291c:	7d868693          	addi	a3,a3,2008 # 802280f0 <bcache>
    80202920:	a029                	j	8020292a <procnum+0x22>
    80202922:	47878793          	addi	a5,a5,1144
    80202926:	00d78663          	beq	a5,a3,80202932 <procnum+0x2a>
    if (p->state != UNUSED) {
    8020292a:	4f98                	lw	a4,24(a5)
    8020292c:	db7d                	beqz	a4,80202922 <procnum+0x1a>
      num++;
    8020292e:	2505                	addiw	a0,a0,1
    80202930:	bfcd                	j	80202922 <procnum+0x1a>
    }
  }

  return num;
}
    80202932:	6422                	ld	s0,8(sp)
    80202934:	0141                	addi	sp,sp,16
    80202936:	8082                	ret

0000000080202938 <wait4>:

int
wait4(int pid, uint64 addr, int options)
{
    80202938:	7159                	addi	sp,sp,-112
    8020293a:	f486                	sd	ra,104(sp)
    8020293c:	f0a2                	sd	s0,96(sp)
    8020293e:	eca6                	sd	s1,88(sp)
    80202940:	e8ca                	sd	s2,80(sp)
    80202942:	e4ce                	sd	s3,72(sp)
    80202944:	e0d2                	sd	s4,64(sp)
    80202946:	fc56                	sd	s5,56(sp)
    80202948:	f85a                	sd	s6,48(sp)
    8020294a:	f45e                	sd	s7,40(sp)
    8020294c:	f062                	sd	s8,32(sp)
    8020294e:	ec66                	sd	s9,24(sp)
    80202950:	e86a                	sd	s10,16(sp)
    80202952:	1880                	addi	s0,sp,112
    80202954:	8a2a                	mv	s4,a0
    80202956:	8c2e                	mv	s8,a1
    80202958:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    8020295a:	fffff097          	auipc	ra,0xfffff
    8020295e:	2c2080e7          	jalr	706(ra) # 80201c1c <myproc>
    80202962:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    80202964:	ffffe097          	auipc	ra,0xffffe
    80202968:	d8a080e7          	jalr	-630(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    8020296c:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    8020296e:	4a91                	li	s5,4
        havekids = 1;
    80202970:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    80202972:	00025997          	auipc	s3,0x25
    80202976:	77e98993          	addi	s3,s3,1918 # 802280f0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    8020297a:	001bfb93          	andi	s7,s7,1
    8020297e:	a0f1                	j	80202a4a <wait4+0x112>
        acquire(&np->lock);
    80202980:	8526                	mv	a0,s1
    80202982:	ffffe097          	auipc	ra,0xffffe
    80202986:	d6c080e7          	jalr	-660(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    8020298a:	4c9c                	lw	a5,24(s1)
    8020298c:	03578563          	beq	a5,s5,802029b6 <wait4+0x7e>
        release(&np->lock);
    80202990:	8526                	mv	a0,s1
    80202992:	ffffe097          	auipc	ra,0xffffe
    80202996:	db0080e7          	jalr	-592(ra) # 80200742 <release>
        havekids = 1;
    8020299a:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    8020299c:	47848493          	addi	s1,s1,1144
    802029a0:	09348863          	beq	s1,s3,80202a30 <wait4+0xf8>
      if(np->parent == p){
    802029a4:	709c                	ld	a5,32(s1)
    802029a6:	ff279be3          	bne	a5,s2,8020299c <wait4+0x64>
        if(pid > 0 && np->pid != pid)
    802029aa:	fd405be3          	blez	s4,80202980 <wait4+0x48>
    802029ae:	5c9c                	lw	a5,56(s1)
    802029b0:	fd4788e3          	beq	a5,s4,80202980 <wait4+0x48>
    802029b4:	b7e5                	j	8020299c <wait4+0x64>
          kidpid = np->pid;
    802029b6:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    802029ba:	58dc                	lw	a5,52(s1)
    802029bc:	0087979b          	slliw	a5,a5,0x8
    802029c0:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    802029c4:	000c0c63          	beqz	s8,802029dc <wait4+0xa4>
    802029c8:	4611                	li	a2,4
    802029ca:	f9c40593          	addi	a1,s0,-100
    802029ce:	8562                	mv	a0,s8
    802029d0:	fffff097          	auipc	ra,0xfffff
    802029d4:	9fe080e7          	jalr	-1538(ra) # 802013ce <copyout2>
    802029d8:	04054063          	bltz	a0,80202a18 <wait4+0xe0>
          freeproc(np);
    802029dc:	8526                	mv	a0,s1
    802029de:	fffff097          	auipc	ra,0xfffff
    802029e2:	410080e7          	jalr	1040(ra) # 80201dee <freeproc>
          release(&np->lock);
    802029e6:	8526                	mv	a0,s1
    802029e8:	ffffe097          	auipc	ra,0xffffe
    802029ec:	d5a080e7          	jalr	-678(ra) # 80200742 <release>
          release(&p->lock);
    802029f0:	854a                	mv	a0,s2
    802029f2:	ffffe097          	auipc	ra,0xffffe
    802029f6:	d50080e7          	jalr	-688(ra) # 80200742 <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    802029fa:	856a                	mv	a0,s10
    802029fc:	70a6                	ld	ra,104(sp)
    802029fe:	7406                	ld	s0,96(sp)
    80202a00:	64e6                	ld	s1,88(sp)
    80202a02:	6946                	ld	s2,80(sp)
    80202a04:	69a6                	ld	s3,72(sp)
    80202a06:	6a06                	ld	s4,64(sp)
    80202a08:	7ae2                	ld	s5,56(sp)
    80202a0a:	7b42                	ld	s6,48(sp)
    80202a0c:	7ba2                	ld	s7,40(sp)
    80202a0e:	7c02                	ld	s8,32(sp)
    80202a10:	6ce2                	ld	s9,24(sp)
    80202a12:	6d42                	ld	s10,16(sp)
    80202a14:	6165                	addi	sp,sp,112
    80202a16:	8082                	ret
            release(&np->lock);
    80202a18:	8526                	mv	a0,s1
    80202a1a:	ffffe097          	auipc	ra,0xffffe
    80202a1e:	d28080e7          	jalr	-728(ra) # 80200742 <release>
            release(&p->lock);
    80202a22:	854a                	mv	a0,s2
    80202a24:	ffffe097          	auipc	ra,0xffffe
    80202a28:	d1e080e7          	jalr	-738(ra) # 80200742 <release>
            return -1;
    80202a2c:	5d7d                	li	s10,-1
    80202a2e:	b7f1                	j	802029fa <wait4+0xc2>
    if(!havekids || p->killed){
    80202a30:	c31d                	beqz	a4,80202a56 <wait4+0x11e>
    80202a32:	03092d03          	lw	s10,48(s2)
    80202a36:	020d1063          	bnez	s10,80202a56 <wait4+0x11e>
    if(options & 1){
    80202a3a:	020b9563          	bnez	s7,80202a64 <wait4+0x12c>
    sleep(p, &p->lock);
    80202a3e:	85ca                	mv	a1,s2
    80202a40:	854a                	mv	a0,s2
    80202a42:	00000097          	auipc	ra,0x0
    80202a46:	b52080e7          	jalr	-1198(ra) # 80202594 <sleep>
    havekids = 0;
    80202a4a:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    80202a4c:	00017497          	auipc	s1,0x17
    80202a50:	73448493          	addi	s1,s1,1844 # 8021a180 <proc>
    80202a54:	bf81                	j	802029a4 <wait4+0x6c>
      release(&p->lock);
    80202a56:	854a                	mv	a0,s2
    80202a58:	ffffe097          	auipc	ra,0xffffe
    80202a5c:	cea080e7          	jalr	-790(ra) # 80200742 <release>
      return -1;
    80202a60:	5d7d                	li	s10,-1
    80202a62:	bf61                	j	802029fa <wait4+0xc2>
        release(&p->lock);
    80202a64:	854a                	mv	a0,s2
    80202a66:	ffffe097          	auipc	ra,0xffffe
    80202a6a:	cdc080e7          	jalr	-804(ra) # 80200742 <release>
        return 0;
    80202a6e:	b771                	j	802029fa <wait4+0xc2>

0000000080202a70 <swtch>:
    80202a70:	00153023          	sd	ra,0(a0)
    80202a74:	00253423          	sd	sp,8(a0)
    80202a78:	e900                	sd	s0,16(a0)
    80202a7a:	ed04                	sd	s1,24(a0)
    80202a7c:	03253023          	sd	s2,32(a0)
    80202a80:	03353423          	sd	s3,40(a0)
    80202a84:	03453823          	sd	s4,48(a0)
    80202a88:	03553c23          	sd	s5,56(a0)
    80202a8c:	05653023          	sd	s6,64(a0)
    80202a90:	05753423          	sd	s7,72(a0)
    80202a94:	05853823          	sd	s8,80(a0)
    80202a98:	05953c23          	sd	s9,88(a0)
    80202a9c:	07a53023          	sd	s10,96(a0)
    80202aa0:	07b53423          	sd	s11,104(a0)
    80202aa4:	0005b083          	ld	ra,0(a1)
    80202aa8:	0085b103          	ld	sp,8(a1)
    80202aac:	6980                	ld	s0,16(a1)
    80202aae:	6d84                	ld	s1,24(a1)
    80202ab0:	0205b903          	ld	s2,32(a1)
    80202ab4:	0285b983          	ld	s3,40(a1)
    80202ab8:	0305ba03          	ld	s4,48(a1)
    80202abc:	0385ba83          	ld	s5,56(a1)
    80202ac0:	0405bb03          	ld	s6,64(a1)
    80202ac4:	0485bb83          	ld	s7,72(a1)
    80202ac8:	0505bc03          	ld	s8,80(a1)
    80202acc:	0585bc83          	ld	s9,88(a1)
    80202ad0:	0605bd03          	ld	s10,96(a1)
    80202ad4:	0685bd83          	ld	s11,104(a1)
    80202ad8:	8082                	ret

0000000080202ada <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202ada:	1141                	addi	sp,sp,-16
    80202adc:	e406                	sd	ra,8(sp)
    80202ade:	e022                	sd	s0,0(sp)
    80202ae0:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202ae2:	0000e797          	auipc	a5,0xe
    80202ae6:	61e7b783          	ld	a5,1566(a5) # 80211100 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202aea:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202aee:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202af2:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202af6:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202afa:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202afe:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202b02:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202b06:	00004097          	auipc	ra,0x4
    80202b0a:	ba0080e7          	jalr	-1120(ra) # 802066a6 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202b0e:	60a2                	ld	ra,8(sp)
    80202b10:	6402                	ld	s0,0(sp)
    80202b12:	0141                	addi	sp,sp,16
    80202b14:	8082                	ret

0000000080202b16 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202b16:	1141                	addi	sp,sp,-16
    80202b18:	e406                	sd	ra,8(sp)
    80202b1a:	e022                	sd	s0,0(sp)
    80202b1c:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202b1e:	fffff097          	auipc	ra,0xfffff
    80202b22:	0fe080e7          	jalr	254(ra) # 80201c1c <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202b26:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202b2a:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b2c:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202b30:	0000e697          	auipc	a3,0xe
    80202b34:	5c06b683          	ld	a3,1472(a3) # 802110f0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202b38:	0000e717          	auipc	a4,0xe
    80202b3c:	5e873703          	ld	a4,1512(a4) # 80211120 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202b40:	8f15                	sub	a4,a4,a3
    80202b42:	040007b7          	lui	a5,0x4000
    80202b46:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202b48:	07b2                	slli	a5,a5,0xc
    80202b4a:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202b4c:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202b50:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202b52:	18002673          	csrr	a2,satp
    80202b56:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202b58:	7130                	ld	a2,96(a0)
    80202b5a:	6138                	ld	a4,64(a0)
    80202b5c:	6585                	lui	a1,0x1
    80202b5e:	972e                	add	a4,a4,a1
    80202b60:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80202b62:	7138                	ld	a4,96(a0)
    80202b64:	00000617          	auipc	a2,0x0
    80202b68:	0fc60613          	addi	a2,a2,252 # 80202c60 <usertrap>
    80202b6c:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202b6e:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80202b70:	8612                	mv	a2,tp
    80202b72:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202b74:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202b78:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202b7c:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b80:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202b84:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202b86:	6f18                	ld	a4,24(a4)
    80202b88:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202b8c:	692c                	ld	a1,80(a0)
    80202b8e:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    80202b90:	0000e717          	auipc	a4,0xe
    80202b94:	56873703          	ld	a4,1384(a4) # 802110f8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202b98:	8f15                	sub	a4,a4,a3
    80202b9a:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202b9c:	577d                	li	a4,-1
    80202b9e:	177e                	slli	a4,a4,0x3f
    80202ba0:	8dd9                	or	a1,a1,a4
    80202ba2:	02000537          	lui	a0,0x2000
    80202ba6:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202ba8:	0536                	slli	a0,a0,0xd
    80202baa:	9782                	jalr	a5
}
    80202bac:	60a2                	ld	ra,8(sp)
    80202bae:	6402                	ld	s0,0(sp)
    80202bb0:	0141                	addi	sp,sp,16
    80202bb2:	8082                	ret

0000000080202bb4 <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202bb4:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202bb8:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202bba:	0a07d263          	bgez	a5,80202c5e <devintr+0xaa>
int devintr(void) {
    80202bbe:	1101                	addi	sp,sp,-32
    80202bc0:	ec06                	sd	ra,24(sp)
    80202bc2:	e822                	sd	s0,16(sp)
    80202bc4:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202bc6:	0ff7f713          	zext.b	a4,a5
    80202bca:	46a5                	li	a3,9
    80202bcc:	00d70c63          	beq	a4,a3,80202be4 <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    80202bd0:	577d                	li	a4,-1
    80202bd2:	177e                	slli	a4,a4,0x3f
    80202bd4:	0715                	addi	a4,a4,5
	else { return 0;}
    80202bd6:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202bd8:	06e78d63          	beq	a5,a4,80202c52 <devintr+0x9e>
}
    80202bdc:	60e2                	ld	ra,24(sp)
    80202bde:	6442                	ld	s0,16(sp)
    80202be0:	6105                	addi	sp,sp,32
    80202be2:	8082                	ret
    80202be4:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202be6:	00005097          	auipc	ra,0x5
    80202bea:	61a080e7          	jalr	1562(ra) # 80208200 <plic_claim>
    80202bee:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202bf0:	47a9                	li	a5,10
    80202bf2:	00f50963          	beq	a0,a5,80202c04 <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202bf6:	4785                	li	a5,1
    80202bf8:	02f50e63          	beq	a0,a5,80202c34 <devintr+0x80>
		return 1;
    80202bfc:	4505                	li	a0,1
		else if (irq) {
    80202bfe:	e0a1                	bnez	s1,80202c3e <devintr+0x8a>
    80202c00:	64a2                	ld	s1,8(sp)
    80202c02:	bfe9                	j	80202bdc <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202c04:	4501                	li	a0,0
    80202c06:	4581                	li	a1,0
    80202c08:	4601                	li	a2,0
    80202c0a:	4681                	li	a3,0
    80202c0c:	4889                	li	a7,2
    80202c0e:	00000073          	ecall
    80202c12:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202c14:	57fd                	li	a5,-1
    80202c16:	00f51a63          	bne	a0,a5,80202c2a <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202c1a:	8526                	mv	a0,s1
    80202c1c:	00005097          	auipc	ra,0x5
    80202c20:	60e080e7          	jalr	1550(ra) # 8020822a <plic_complete>
		return 1;
    80202c24:	4505                	li	a0,1
    80202c26:	64a2                	ld	s1,8(sp)
    80202c28:	bf55                	j	80202bdc <devintr+0x28>
				consoleintr(c);
    80202c2a:	00006097          	auipc	ra,0x6
    80202c2e:	822080e7          	jalr	-2014(ra) # 8020844c <consoleintr>
    80202c32:	b7e5                	j	80202c1a <devintr+0x66>
			disk_intr();
    80202c34:	00004097          	auipc	ra,0x4
    80202c38:	b32080e7          	jalr	-1230(ra) # 80206766 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202c3c:	bff9                	j	80202c1a <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    80202c3e:	85a6                	mv	a1,s1
    80202c40:	00008517          	auipc	a0,0x8
    80202c44:	ac050513          	addi	a0,a0,-1344 # 8020a700 <etext+0x700>
    80202c48:	ffffd097          	auipc	ra,0xffffd
    80202c4c:	546080e7          	jalr	1350(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    80202c50:	b7e9                	j	80202c1a <devintr+0x66>
		timer_tick();
    80202c52:	00004097          	auipc	ra,0x4
    80202c56:	a7a080e7          	jalr	-1414(ra) # 802066cc <timer_tick>
		return 2;
    80202c5a:	4509                	li	a0,2
    80202c5c:	b741                	j	80202bdc <devintr+0x28>
}
    80202c5e:	8082                	ret

0000000080202c60 <usertrap>:
{
    80202c60:	7139                	addi	sp,sp,-64
    80202c62:	fc06                	sd	ra,56(sp)
    80202c64:	f822                	sd	s0,48(sp)
    80202c66:	0080                	addi	s0,sp,64
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202c68:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202c6c:	1007f793          	andi	a5,a5,256
    80202c70:	e7a5                	bnez	a5,80202cd8 <usertrap+0x78>
    80202c72:	f426                	sd	s1,40(sp)
    80202c74:	f04a                	sd	s2,32(sp)
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202c76:	0000e797          	auipc	a5,0xe
    80202c7a:	48a7b783          	ld	a5,1162(a5) # 80211100 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202c7e:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202c82:	fffff097          	auipc	ra,0xfffff
    80202c86:	f9a080e7          	jalr	-102(ra) # 80201c1c <myproc>
    80202c8a:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202c8c:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202c8e:	14102773          	csrr	a4,sepc
    80202c92:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202c94:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202c98:	47a1                	li	a5,8
    80202c9a:	06f71263          	bne	a4,a5,80202cfe <usertrap+0x9e>
    if(p->killed)
    80202c9e:	591c                	lw	a5,48(a0)
    80202ca0:	eba9                	bnez	a5,80202cf2 <usertrap+0x92>
    p->trapframe->epc += 4;
    80202ca2:	70b8                	ld	a4,96(s1)
    80202ca4:	6f1c                	ld	a5,24(a4)
    80202ca6:	0791                	addi	a5,a5,4
    80202ca8:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202caa:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202cae:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202cb2:	10079073          	csrw	sstatus,a5
    syscall();
    80202cb6:	00000097          	auipc	ra,0x0
    80202cba:	7a4080e7          	jalr	1956(ra) # 8020345a <syscall>
  if(p->killed)
    80202cbe:	589c                	lw	a5,48(s1)
    80202cc0:	26079263          	bnez	a5,80202f24 <usertrap+0x2c4>
  usertrapret();
    80202cc4:	00000097          	auipc	ra,0x0
    80202cc8:	e52080e7          	jalr	-430(ra) # 80202b16 <usertrapret>
    80202ccc:	74a2                	ld	s1,40(sp)
    80202cce:	7902                	ld	s2,32(sp)
}
    80202cd0:	70e2                	ld	ra,56(sp)
    80202cd2:	7442                	ld	s0,48(sp)
    80202cd4:	6121                	addi	sp,sp,64
    80202cd6:	8082                	ret
    80202cd8:	f426                	sd	s1,40(sp)
    80202cda:	f04a                	sd	s2,32(sp)
    80202cdc:	ec4e                	sd	s3,24(sp)
    80202cde:	e852                	sd	s4,16(sp)
    80202ce0:	e456                	sd	s5,8(sp)
    panic("usertrap: not from user mode");
    80202ce2:	00008517          	auipc	a0,0x8
    80202ce6:	a3e50513          	addi	a0,a0,-1474 # 8020a720 <etext+0x720>
    80202cea:	ffffd097          	auipc	ra,0xffffd
    80202cee:	45a080e7          	jalr	1114(ra) # 80200144 <panic>
      exit(-1);
    80202cf2:	557d                	li	a0,-1
    80202cf4:	fffff097          	auipc	ra,0xfffff
    80202cf8:	75a080e7          	jalr	1882(ra) # 8020244e <exit>
    80202cfc:	b75d                	j	80202ca2 <usertrap+0x42>
  } else if((which_dev = devintr()) != 0){
    80202cfe:	00000097          	auipc	ra,0x0
    80202d02:	eb6080e7          	jalr	-330(ra) # 80202bb4 <devintr>
    80202d06:	892a                	mv	s2,a0
    80202d08:	20051b63          	bnez	a0,80202f1e <usertrap+0x2be>
    80202d0c:	ec4e                	sd	s3,24(sp)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202d0e:	14202573          	csrr	a0,scause
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202d12:	143029f3          	csrr	s3,stval
    if (scause == 12 || scause == 13 || scause == 15) {
    80202d16:	ff450713          	addi	a4,a0,-12
    80202d1a:	4785                	li	a5,1
    80202d1c:	00e7f563          	bgeu	a5,a4,80202d26 <usertrap+0xc6>
    80202d20:	47bd                	li	a5,15
    80202d22:	1af51563          	bne	a0,a5,80202ecc <usertrap+0x26c>
    80202d26:	17848793          	addi	a5,s1,376
{
    80202d2a:	874a                	mv	a4,s2
      for (int i = 0; i < NVMA; i++) {
    80202d2c:	45c1                	li	a1,16
    80202d2e:	a025                	j	80202d56 <usertrap+0xf6>
    80202d30:	6a42                	ld	s4,16(sp)
        printf("usertrap(): segfault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202d32:	86ce                	mv	a3,s3
    80202d34:	16048613          	addi	a2,s1,352
    80202d38:	5c8c                	lw	a1,56(s1)
    80202d3a:	00008517          	auipc	a0,0x8
    80202d3e:	a0650513          	addi	a0,a0,-1530 # 8020a740 <etext+0x740>
    80202d42:	ffffd097          	auipc	ra,0xffffd
    80202d46:	44c080e7          	jalr	1100(ra) # 8020018e <printf>
        p->killed = 1;
    80202d4a:	aa55                	j	80202efe <usertrap+0x29e>
      for (int i = 0; i < NVMA; i++) {
    80202d4c:	2705                	addiw	a4,a4,1
    80202d4e:	03078793          	addi	a5,a5,48
    80202d52:	feb700e3          	beq	a4,a1,80202d32 <usertrap+0xd2>
        if (p->vmas[i].valid && stval >= p->vmas[i].start && stval < p->vmas[i].end) {
    80202d56:	4394                	lw	a3,0(a5)
    80202d58:	daf5                	beqz	a3,80202d4c <usertrap+0xec>
    80202d5a:	6794                	ld	a3,8(a5)
    80202d5c:	fed9e8e3          	bltu	s3,a3,80202d4c <usertrap+0xec>
    80202d60:	6b94                	ld	a3,16(a5)
    80202d62:	fed9f5e3          	bgeu	s3,a3,80202d4c <usertrap+0xec>
    80202d66:	e852                	sd	s4,16(sp)
          v = &p->vmas[i];
    80202d68:	00171a13          	slli	s4,a4,0x1
    80202d6c:	9a3a                	add	s4,s4,a4
    80202d6e:	0a12                	slli	s4,s4,0x4
    80202d70:	178a0a13          	addi	s4,s4,376
    80202d74:	9a26                	add	s4,s4,s1
      if (v == 0) {
    80202d76:	fa0a0de3          	beqz	s4,80202d30 <usertrap+0xd0>
        if (
    80202d7a:	47b1                	li	a5,12
    80202d7c:	02f50763          	beq	a0,a5,80202daa <usertrap+0x14a>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202d80:	47b5                	li	a5,13
    80202d82:	02f50a63          	beq	a0,a5,80202db6 <usertrap+0x156>
          (scause == 15 && !(v->prot & PROT_WRITE))      // 写缺页，但 VMA 不可写
    80202d86:	018a2783          	lw	a5,24(s4)
    80202d8a:	8b89                	andi	a5,a5,2
    80202d8c:	eb9d                	bnez	a5,80202dc2 <usertrap+0x162>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202d8e:	86ce                	mv	a3,s3
    80202d90:	16048613          	addi	a2,s1,352
    80202d94:	5c8c                	lw	a1,56(s1)
    80202d96:	00008517          	auipc	a0,0x8
    80202d9a:	9d250513          	addi	a0,a0,-1582 # 8020a768 <etext+0x768>
    80202d9e:	ffffd097          	auipc	ra,0xffffd
    80202da2:	3f0080e7          	jalr	1008(ra) # 8020018e <printf>
          p->killed = 1;
    80202da6:	6a42                	ld	s4,16(sp)
    80202da8:	aa99                	j	80202efe <usertrap+0x29e>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202daa:	018a2783          	lw	a5,24(s4)
    80202dae:	8b91                	andi	a5,a5,4
    80202db0:	dff9                	beqz	a5,80202d8e <usertrap+0x12e>
    80202db2:	e456                	sd	s5,8(sp)
    80202db4:	a801                	j	80202dc4 <usertrap+0x164>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202db6:	018a2783          	lw	a5,24(s4)
    80202dba:	8b85                	andi	a5,a5,1
    80202dbc:	dbe9                	beqz	a5,80202d8e <usertrap+0x12e>
    80202dbe:	e456                	sd	s5,8(sp)
    80202dc0:	a011                	j	80202dc4 <usertrap+0x164>
    80202dc2:	e456                	sd	s5,8(sp)
          char* mem = kalloc(); // 分配一页物理内存
    80202dc4:	ffffd097          	auipc	ra,0xffffd
    80202dc8:	7be080e7          	jalr	1982(ra) # 80200582 <kalloc>
    80202dcc:	8aaa                	mv	s5,a0
          if (mem == 0) {
    80202dce:	c945                	beqz	a0,80202e7e <usertrap+0x21e>
          uint64 va_page_start = PGROUNDDOWN(stval); // 计算缺页所在页的起始地址
    80202dd0:	77fd                	lui	a5,0xfffff
    80202dd2:	00f9f9b3          	and	s3,s3,a5
            memset(mem, 0, PGSIZE); 
    80202dd6:	6605                	lui	a2,0x1
    80202dd8:	4581                	li	a1,0
    80202dda:	ffffe097          	auipc	ra,0xffffe
    80202dde:	9b0080e7          	jalr	-1616(ra) # 8020078a <memset>
            if (v->vm_file) {
    80202de2:	020a3783          	ld	a5,32(s4)
    80202de6:	cbb1                	beqz	a5,80202e3a <usertrap+0x1da>
              elock(v->vm_file->ep); // 必须加锁
    80202de8:	6f88                	ld	a0,24(a5)
    80202dea:	00005097          	auipc	ra,0x5
    80202dee:	b56080e7          	jalr	-1194(ra) # 80207940 <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80202df2:	028a3783          	ld	a5,40(s4)
    80202df6:	97ce                	add	a5,a5,s3
    80202df8:	008a3683          	ld	a3,8(s4)
              v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    80202dfc:	020a3703          	ld	a4,32(s4)
    80202e00:	6f18                	ld	a4,24(a4)
    80202e02:	10472603          	lw	a2,260(a4)
    80202e06:	10c72623          	sw	a2,268(a4)
              v->vm_file->ep->clus_cnt = 0;
    80202e0a:	020a3703          	ld	a4,32(s4)
    80202e0e:	6f18                	ld	a4,24(a4)
    80202e10:	10072823          	sw	zero,272(a4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80202e14:	020a3503          	ld	a0,32(s4)
    80202e18:	6705                	lui	a4,0x1
    80202e1a:	40d786bb          	subw	a3,a5,a3
    80202e1e:	8656                	mv	a2,s5
    80202e20:	4581                	li	a1,0
    80202e22:	6d08                	ld	a0,24(a0)
    80202e24:	00004097          	auipc	ra,0x4
    80202e28:	1e2080e7          	jalr	482(ra) # 80207006 <eread>
              eunlock(v->vm_file->ep);
    80202e2c:	020a3783          	ld	a5,32(s4)
    80202e30:	6f88                	ld	a0,24(a5)
    80202e32:	00005097          	auipc	ra,0x5
    80202e36:	b44080e7          	jalr	-1212(ra) # 80207976 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202e3a:	018a2783          	lw	a5,24(s4)
    80202e3e:	0017f713          	andi	a4,a5,1
    80202e42:	4a4d                	li	s4,19
    80202e44:	e311                	bnez	a4,80202e48 <usertrap+0x1e8>
            int pte_flags = PTE_U | PTE_V; // PTE_V 必须有，PTE_U 表示用户态可访问
    80202e46:	4a45                	li	s4,17
            if (v->prot & PROT_WRITE) pte_flags |= PTE_W;
    80202e48:	0027f713          	andi	a4,a5,2
    80202e4c:	c319                	beqz	a4,80202e52 <usertrap+0x1f2>
    80202e4e:	004a6a13          	ori	s4,s4,4
            if (v->prot & PROT_EXEC) pte_flags |= PTE_X;
    80202e52:	8b91                	andi	a5,a5,4
    80202e54:	c399                	beqz	a5,80202e5a <usertrap+0x1fa>
    80202e56:	008a6a13          	ori	s4,s4,8
            if (mappages(p->pagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags) != 0) {
    80202e5a:	8752                	mv	a4,s4
    80202e5c:	86d6                	mv	a3,s5
    80202e5e:	6605                	lui	a2,0x1
    80202e60:	85ce                	mv	a1,s3
    80202e62:	68a8                	ld	a0,80(s1)
    80202e64:	ffffe097          	auipc	ra,0xffffe
    80202e68:	e24080e7          	jalr	-476(ra) # 80200c88 <mappages>
    80202e6c:	c505                	beqz	a0,80202e94 <usertrap+0x234>
              kfree(mem);
    80202e6e:	8556                	mv	a0,s5
    80202e70:	ffffd097          	auipc	ra,0xffffd
    80202e74:	5f8080e7          	jalr	1528(ra) # 80200468 <kfree>
              p->killed = 1;
    80202e78:	6a42                	ld	s4,16(sp)
    80202e7a:	6aa2                	ld	s5,8(sp)
    80202e7c:	a049                	j	80202efe <usertrap+0x29e>
            printf("usertrap(): out of memory\n");
    80202e7e:	00008517          	auipc	a0,0x8
    80202e82:	91a50513          	addi	a0,a0,-1766 # 8020a798 <etext+0x798>
    80202e86:	ffffd097          	auipc	ra,0xffffd
    80202e8a:	308080e7          	jalr	776(ra) # 8020018e <printf>
            p->killed = 1;
    80202e8e:	6a42                	ld	s4,16(sp)
    80202e90:	6aa2                	ld	s5,8(sp)
    80202e92:	a0b5                	j	80202efe <usertrap+0x29e>
            else if (mappages(p->kpagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags & ~PTE_U) != 0) {
    80202e94:	fefa7713          	andi	a4,s4,-17
    80202e98:	86d6                	mv	a3,s5
    80202e9a:	6605                	lui	a2,0x1
    80202e9c:	85ce                	mv	a1,s3
    80202e9e:	6ca8                	ld	a0,88(s1)
    80202ea0:	ffffe097          	auipc	ra,0xffffe
    80202ea4:	de8080e7          	jalr	-536(ra) # 80200c88 <mappages>
    80202ea8:	e519                	bnez	a0,80202eb6 <usertrap+0x256>
  asm volatile("sfence.vma");
    80202eaa:	12000073          	sfence.vma
}
    80202eae:	69e2                	ld	s3,24(sp)
    80202eb0:	6a42                	ld	s4,16(sp)
    80202eb2:	6aa2                	ld	s5,8(sp)
    80202eb4:	b529                	j	80202cbe <usertrap+0x5e>
              vmunmap(p->pagetable, va_page_start, 1, 1); 
    80202eb6:	4685                	li	a3,1
    80202eb8:	4605                	li	a2,1
    80202eba:	85ce                	mv	a1,s3
    80202ebc:	68a8                	ld	a0,80(s1)
    80202ebe:	ffffe097          	auipc	ra,0xffffe
    80202ec2:	f84080e7          	jalr	-124(ra) # 80200e42 <vmunmap>
              p->killed = 1;
    80202ec6:	6a42                	ld	s4,16(sp)
    80202ec8:	6aa2                	ld	s5,8(sp)
    80202eca:	a815                	j	80202efe <usertrap+0x29e>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202ecc:	142025f3          	csrr	a1,scause
      printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202ed0:	16048693          	addi	a3,s1,352
    80202ed4:	5c90                	lw	a2,56(s1)
    80202ed6:	00008517          	auipc	a0,0x8
    80202eda:	8e250513          	addi	a0,a0,-1822 # 8020a7b8 <etext+0x7b8>
    80202ede:	ffffd097          	auipc	ra,0xffffd
    80202ee2:	2b0080e7          	jalr	688(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202ee6:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202eea:	14302673          	csrr	a2,stval
      printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202eee:	00008517          	auipc	a0,0x8
    80202ef2:	8fa50513          	addi	a0,a0,-1798 # 8020a7e8 <etext+0x7e8>
    80202ef6:	ffffd097          	auipc	ra,0xffffd
    80202efa:	298080e7          	jalr	664(ra) # 8020018e <printf>
            p->killed = 1;
    80202efe:	4785                	li	a5,1
    80202f00:	d89c                	sw	a5,48(s1)
  if(p->killed)
    80202f02:	69e2                	ld	s3,24(sp)
    exit(-1);
    80202f04:	557d                	li	a0,-1
    80202f06:	fffff097          	auipc	ra,0xfffff
    80202f0a:	548080e7          	jalr	1352(ra) # 8020244e <exit>
  if(which_dev == 2) {
    80202f0e:	4789                	li	a5,2
    80202f10:	daf91ae3          	bne	s2,a5,80202cc4 <usertrap+0x64>
    yield();
    80202f14:	fffff097          	auipc	ra,0xfffff
    80202f18:	644080e7          	jalr	1604(ra) # 80202558 <yield>
    80202f1c:	b365                	j	80202cc4 <usertrap+0x64>
  if(p->killed)
    80202f1e:	589c                	lw	a5,48(s1)
    80202f20:	d7fd                	beqz	a5,80202f0e <usertrap+0x2ae>
    80202f22:	b7cd                	j	80202f04 <usertrap+0x2a4>
    80202f24:	4901                	li	s2,0
    80202f26:	bff9                	j	80202f04 <usertrap+0x2a4>

0000000080202f28 <kerneltrap>:
kerneltrap() {
    80202f28:	7179                	addi	sp,sp,-48
    80202f2a:	f406                	sd	ra,40(sp)
    80202f2c:	f022                	sd	s0,32(sp)
    80202f2e:	ec26                	sd	s1,24(sp)
    80202f30:	e84a                	sd	s2,16(sp)
    80202f32:	e44e                	sd	s3,8(sp)
    80202f34:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202f36:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202f3a:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202f3e:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202f42:	1004f793          	andi	a5,s1,256
    80202f46:	cb85                	beqz	a5,80202f76 <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202f48:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202f4c:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202f4e:	ef85                	bnez	a5,80202f86 <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202f50:	00000097          	auipc	ra,0x0
    80202f54:	c64080e7          	jalr	-924(ra) # 80202bb4 <devintr>
    80202f58:	cd1d                	beqz	a0,80202f96 <kerneltrap+0x6e>
  if(which_dev == 2) {
    80202f5a:	4789                	li	a5,2
    80202f5c:	08f50b63          	beq	a0,a5,80202ff2 <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202f60:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202f64:	10049073          	csrw	sstatus,s1
}
    80202f68:	70a2                	ld	ra,40(sp)
    80202f6a:	7402                	ld	s0,32(sp)
    80202f6c:	64e2                	ld	s1,24(sp)
    80202f6e:	6942                	ld	s2,16(sp)
    80202f70:	69a2                	ld	s3,8(sp)
    80202f72:	6145                	addi	sp,sp,48
    80202f74:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202f76:	00008517          	auipc	a0,0x8
    80202f7a:	89250513          	addi	a0,a0,-1902 # 8020a808 <etext+0x808>
    80202f7e:	ffffd097          	auipc	ra,0xffffd
    80202f82:	1c6080e7          	jalr	454(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202f86:	00008517          	auipc	a0,0x8
    80202f8a:	8aa50513          	addi	a0,a0,-1878 # 8020a830 <etext+0x830>
    80202f8e:	ffffd097          	auipc	ra,0xffffd
    80202f92:	1b6080e7          	jalr	438(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202f96:	85ce                	mv	a1,s3
    80202f98:	00008517          	auipc	a0,0x8
    80202f9c:	8b850513          	addi	a0,a0,-1864 # 8020a850 <etext+0x850>
    80202fa0:	ffffd097          	auipc	ra,0xffffd
    80202fa4:	1ee080e7          	jalr	494(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202fa8:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202fac:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202fb0:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202fb2:	00008517          	auipc	a0,0x8
    80202fb6:	8ae50513          	addi	a0,a0,-1874 # 8020a860 <etext+0x860>
    80202fba:	ffffd097          	auipc	ra,0xffffd
    80202fbe:	1d4080e7          	jalr	468(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202fc2:	fffff097          	auipc	ra,0xfffff
    80202fc6:	c5a080e7          	jalr	-934(ra) # 80201c1c <myproc>
    if (p != 0) {
    80202fca:	cd01                	beqz	a0,80202fe2 <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202fcc:	16050613          	addi	a2,a0,352
    80202fd0:	5d0c                	lw	a1,56(a0)
    80202fd2:	00008517          	auipc	a0,0x8
    80202fd6:	8ae50513          	addi	a0,a0,-1874 # 8020a880 <etext+0x880>
    80202fda:	ffffd097          	auipc	ra,0xffffd
    80202fde:	1b4080e7          	jalr	436(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202fe2:	00008517          	auipc	a0,0x8
    80202fe6:	8b650513          	addi	a0,a0,-1866 # 8020a898 <etext+0x898>
    80202fea:	ffffd097          	auipc	ra,0xffffd
    80202fee:	15a080e7          	jalr	346(ra) # 80200144 <panic>
    if(myproc() != 0 && myproc()->state == RUNNING) {
    80202ff2:	fffff097          	auipc	ra,0xfffff
    80202ff6:	c2a080e7          	jalr	-982(ra) # 80201c1c <myproc>
    80202ffa:	d13d                	beqz	a0,80202f60 <kerneltrap+0x38>
    80202ffc:	fffff097          	auipc	ra,0xfffff
    80203000:	c20080e7          	jalr	-992(ra) # 80201c1c <myproc>
    80203004:	4d18                	lw	a4,24(a0)
    80203006:	478d                	li	a5,3
    80203008:	f4f71ce3          	bne	a4,a5,80202f60 <kerneltrap+0x38>
      yield();
    8020300c:	fffff097          	auipc	ra,0xfffff
    80203010:	54c080e7          	jalr	1356(ra) # 80202558 <yield>
    80203014:	b7b1                	j	80202f60 <kerneltrap+0x38>

0000000080203016 <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80203016:	1101                	addi	sp,sp,-32
    80203018:	ec06                	sd	ra,24(sp)
    8020301a:	e822                	sd	s0,16(sp)
    8020301c:	e426                	sd	s1,8(sp)
    8020301e:	1000                	addi	s0,sp,32
    80203020:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80203022:	792c                	ld	a1,112(a0)
    80203024:	00008517          	auipc	a0,0x8
    80203028:	88450513          	addi	a0,a0,-1916 # 8020a8a8 <etext+0x8a8>
    8020302c:	ffffd097          	auipc	ra,0xffffd
    80203030:	162080e7          	jalr	354(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80203034:	7cac                	ld	a1,120(s1)
    80203036:	00008517          	auipc	a0,0x8
    8020303a:	87a50513          	addi	a0,a0,-1926 # 8020a8b0 <etext+0x8b0>
    8020303e:	ffffd097          	auipc	ra,0xffffd
    80203042:	150080e7          	jalr	336(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80203046:	60cc                	ld	a1,128(s1)
    80203048:	00008517          	auipc	a0,0x8
    8020304c:	87050513          	addi	a0,a0,-1936 # 8020a8b8 <etext+0x8b8>
    80203050:	ffffd097          	auipc	ra,0xffffd
    80203054:	13e080e7          	jalr	318(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80203058:	64cc                	ld	a1,136(s1)
    8020305a:	00008517          	auipc	a0,0x8
    8020305e:	86650513          	addi	a0,a0,-1946 # 8020a8c0 <etext+0x8c0>
    80203062:	ffffd097          	auipc	ra,0xffffd
    80203066:	12c080e7          	jalr	300(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    8020306a:	68cc                	ld	a1,144(s1)
    8020306c:	00008517          	auipc	a0,0x8
    80203070:	85c50513          	addi	a0,a0,-1956 # 8020a8c8 <etext+0x8c8>
    80203074:	ffffd097          	auipc	ra,0xffffd
    80203078:	11a080e7          	jalr	282(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    8020307c:	6ccc                	ld	a1,152(s1)
    8020307e:	00008517          	auipc	a0,0x8
    80203082:	85250513          	addi	a0,a0,-1966 # 8020a8d0 <etext+0x8d0>
    80203086:	ffffd097          	auipc	ra,0xffffd
    8020308a:	108080e7          	jalr	264(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    8020308e:	70cc                	ld	a1,160(s1)
    80203090:	00008517          	auipc	a0,0x8
    80203094:	84850513          	addi	a0,a0,-1976 # 8020a8d8 <etext+0x8d8>
    80203098:	ffffd097          	auipc	ra,0xffffd
    8020309c:	0f6080e7          	jalr	246(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    802030a0:	74cc                	ld	a1,168(s1)
    802030a2:	00008517          	auipc	a0,0x8
    802030a6:	83e50513          	addi	a0,a0,-1986 # 8020a8e0 <etext+0x8e0>
    802030aa:	ffffd097          	auipc	ra,0xffffd
    802030ae:	0e4080e7          	jalr	228(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    802030b2:	64ac                	ld	a1,72(s1)
    802030b4:	00008517          	auipc	a0,0x8
    802030b8:	83450513          	addi	a0,a0,-1996 # 8020a8e8 <etext+0x8e8>
    802030bc:	ffffd097          	auipc	ra,0xffffd
    802030c0:	0d2080e7          	jalr	210(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    802030c4:	68ac                	ld	a1,80(s1)
    802030c6:	00008517          	auipc	a0,0x8
    802030ca:	82a50513          	addi	a0,a0,-2006 # 8020a8f0 <etext+0x8f0>
    802030ce:	ffffd097          	auipc	ra,0xffffd
    802030d2:	0c0080e7          	jalr	192(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    802030d6:	6cac                	ld	a1,88(s1)
    802030d8:	00008517          	auipc	a0,0x8
    802030dc:	82050513          	addi	a0,a0,-2016 # 8020a8f8 <etext+0x8f8>
    802030e0:	ffffd097          	auipc	ra,0xffffd
    802030e4:	0ae080e7          	jalr	174(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    802030e8:	1004b583          	ld	a1,256(s1)
    802030ec:	00008517          	auipc	a0,0x8
    802030f0:	81450513          	addi	a0,a0,-2028 # 8020a900 <etext+0x900>
    802030f4:	ffffd097          	auipc	ra,0xffffd
    802030f8:	09a080e7          	jalr	154(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    802030fc:	1084b583          	ld	a1,264(s1)
    80203100:	00008517          	auipc	a0,0x8
    80203104:	80850513          	addi	a0,a0,-2040 # 8020a908 <etext+0x908>
    80203108:	ffffd097          	auipc	ra,0xffffd
    8020310c:	086080e7          	jalr	134(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80203110:	1104b583          	ld	a1,272(s1)
    80203114:	00007517          	auipc	a0,0x7
    80203118:	7fc50513          	addi	a0,a0,2044 # 8020a910 <etext+0x910>
    8020311c:	ffffd097          	auipc	ra,0xffffd
    80203120:	072080e7          	jalr	114(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    80203124:	1184b583          	ld	a1,280(s1)
    80203128:	00007517          	auipc	a0,0x7
    8020312c:	7f050513          	addi	a0,a0,2032 # 8020a918 <etext+0x918>
    80203130:	ffffd097          	auipc	ra,0xffffd
    80203134:	05e080e7          	jalr	94(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80203138:	70ac                	ld	a1,96(s1)
    8020313a:	00007517          	auipc	a0,0x7
    8020313e:	7e650513          	addi	a0,a0,2022 # 8020a920 <etext+0x920>
    80203142:	ffffd097          	auipc	ra,0xffffd
    80203146:	04c080e7          	jalr	76(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    8020314a:	74ac                	ld	a1,104(s1)
    8020314c:	00007517          	auipc	a0,0x7
    80203150:	7dc50513          	addi	a0,a0,2012 # 8020a928 <etext+0x928>
    80203154:	ffffd097          	auipc	ra,0xffffd
    80203158:	03a080e7          	jalr	58(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    8020315c:	78cc                	ld	a1,176(s1)
    8020315e:	00007517          	auipc	a0,0x7
    80203162:	7d250513          	addi	a0,a0,2002 # 8020a930 <etext+0x930>
    80203166:	ffffd097          	auipc	ra,0xffffd
    8020316a:	028080e7          	jalr	40(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    8020316e:	7ccc                	ld	a1,184(s1)
    80203170:	00007517          	auipc	a0,0x7
    80203174:	7c850513          	addi	a0,a0,1992 # 8020a938 <etext+0x938>
    80203178:	ffffd097          	auipc	ra,0xffffd
    8020317c:	016080e7          	jalr	22(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80203180:	60ec                	ld	a1,192(s1)
    80203182:	00007517          	auipc	a0,0x7
    80203186:	7be50513          	addi	a0,a0,1982 # 8020a940 <etext+0x940>
    8020318a:	ffffd097          	auipc	ra,0xffffd
    8020318e:	004080e7          	jalr	4(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80203192:	64ec                	ld	a1,200(s1)
    80203194:	00007517          	auipc	a0,0x7
    80203198:	7b450513          	addi	a0,a0,1972 # 8020a948 <etext+0x948>
    8020319c:	ffffd097          	auipc	ra,0xffffd
    802031a0:	ff2080e7          	jalr	-14(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    802031a4:	68ec                	ld	a1,208(s1)
    802031a6:	00007517          	auipc	a0,0x7
    802031aa:	7aa50513          	addi	a0,a0,1962 # 8020a950 <etext+0x950>
    802031ae:	ffffd097          	auipc	ra,0xffffd
    802031b2:	fe0080e7          	jalr	-32(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    802031b6:	6cec                	ld	a1,216(s1)
    802031b8:	00007517          	auipc	a0,0x7
    802031bc:	7a050513          	addi	a0,a0,1952 # 8020a958 <etext+0x958>
    802031c0:	ffffd097          	auipc	ra,0xffffd
    802031c4:	fce080e7          	jalr	-50(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    802031c8:	70ec                	ld	a1,224(s1)
    802031ca:	00007517          	auipc	a0,0x7
    802031ce:	79650513          	addi	a0,a0,1942 # 8020a960 <etext+0x960>
    802031d2:	ffffd097          	auipc	ra,0xffffd
    802031d6:	fbc080e7          	jalr	-68(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    802031da:	74ec                	ld	a1,232(s1)
    802031dc:	00007517          	auipc	a0,0x7
    802031e0:	78c50513          	addi	a0,a0,1932 # 8020a968 <etext+0x968>
    802031e4:	ffffd097          	auipc	ra,0xffffd
    802031e8:	faa080e7          	jalr	-86(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    802031ec:	78ec                	ld	a1,240(s1)
    802031ee:	00007517          	auipc	a0,0x7
    802031f2:	78250513          	addi	a0,a0,1922 # 8020a970 <etext+0x970>
    802031f6:	ffffd097          	auipc	ra,0xffffd
    802031fa:	f98080e7          	jalr	-104(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    802031fe:	7cec                	ld	a1,248(s1)
    80203200:	00007517          	auipc	a0,0x7
    80203204:	78050513          	addi	a0,a0,1920 # 8020a980 <etext+0x980>
    80203208:	ffffd097          	auipc	ra,0xffffd
    8020320c:	f86080e7          	jalr	-122(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80203210:	748c                	ld	a1,40(s1)
    80203212:	00007517          	auipc	a0,0x7
    80203216:	3f650513          	addi	a0,a0,1014 # 8020a608 <etext+0x608>
    8020321a:	ffffd097          	auipc	ra,0xffffd
    8020321e:	f74080e7          	jalr	-140(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80203222:	788c                	ld	a1,48(s1)
    80203224:	00007517          	auipc	a0,0x7
    80203228:	76c50513          	addi	a0,a0,1900 # 8020a990 <etext+0x990>
    8020322c:	ffffd097          	auipc	ra,0xffffd
    80203230:	f62080e7          	jalr	-158(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    80203234:	7c8c                	ld	a1,56(s1)
    80203236:	00007517          	auipc	a0,0x7
    8020323a:	76250513          	addi	a0,a0,1890 # 8020a998 <etext+0x998>
    8020323e:	ffffd097          	auipc	ra,0xffffd
    80203242:	f50080e7          	jalr	-176(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    80203246:	60ac                	ld	a1,64(s1)
    80203248:	00007517          	auipc	a0,0x7
    8020324c:	75850513          	addi	a0,a0,1880 # 8020a9a0 <etext+0x9a0>
    80203250:	ffffd097          	auipc	ra,0xffffd
    80203254:	f3e080e7          	jalr	-194(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80203258:	6c8c                	ld	a1,24(s1)
    8020325a:	00007517          	auipc	a0,0x7
    8020325e:	74e50513          	addi	a0,a0,1870 # 8020a9a8 <etext+0x9a8>
    80203262:	ffffd097          	auipc	ra,0xffffd
    80203266:	f2c080e7          	jalr	-212(ra) # 8020018e <printf>
}
    8020326a:	60e2                	ld	ra,24(sp)
    8020326c:	6442                	ld	s0,16(sp)
    8020326e:	64a2                	ld	s1,8(sp)
    80203270:	6105                	addi	sp,sp,32
    80203272:	8082                	ret

0000000080203274 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80203274:	1101                	addi	sp,sp,-32
    80203276:	ec06                	sd	ra,24(sp)
    80203278:	e822                	sd	s0,16(sp)
    8020327a:	e426                	sd	s1,8(sp)
    8020327c:	1000                	addi	s0,sp,32
    8020327e:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80203280:	fffff097          	auipc	ra,0xfffff
    80203284:	99c080e7          	jalr	-1636(ra) # 80201c1c <myproc>
  switch (n) {
    80203288:	4795                	li	a5,5
    8020328a:	0497e163          	bltu	a5,s1,802032cc <argraw+0x58>
    8020328e:	048a                	slli	s1,s1,0x2
    80203290:	00008717          	auipc	a4,0x8
    80203294:	c3c70713          	addi	a4,a4,-964 # 8020aecc <digits+0x14>
    80203298:	94ba                	add	s1,s1,a4
    8020329a:	409c                	lw	a5,0(s1)
    8020329c:	97ba                	add	a5,a5,a4
    8020329e:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    802032a0:	713c                	ld	a5,96(a0)
    802032a2:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    802032a4:	60e2                	ld	ra,24(sp)
    802032a6:	6442                	ld	s0,16(sp)
    802032a8:	64a2                	ld	s1,8(sp)
    802032aa:	6105                	addi	sp,sp,32
    802032ac:	8082                	ret
    return p->trapframe->a1;
    802032ae:	713c                	ld	a5,96(a0)
    802032b0:	7fa8                	ld	a0,120(a5)
    802032b2:	bfcd                	j	802032a4 <argraw+0x30>
    return p->trapframe->a2;
    802032b4:	713c                	ld	a5,96(a0)
    802032b6:	63c8                	ld	a0,128(a5)
    802032b8:	b7f5                	j	802032a4 <argraw+0x30>
    return p->trapframe->a3;
    802032ba:	713c                	ld	a5,96(a0)
    802032bc:	67c8                	ld	a0,136(a5)
    802032be:	b7dd                	j	802032a4 <argraw+0x30>
    return p->trapframe->a4;
    802032c0:	713c                	ld	a5,96(a0)
    802032c2:	6bc8                	ld	a0,144(a5)
    802032c4:	b7c5                	j	802032a4 <argraw+0x30>
    return p->trapframe->a5;
    802032c6:	713c                	ld	a5,96(a0)
    802032c8:	6fc8                	ld	a0,152(a5)
    802032ca:	bfe9                	j	802032a4 <argraw+0x30>
  panic("argraw");
    802032cc:	00007517          	auipc	a0,0x7
    802032d0:	6ec50513          	addi	a0,a0,1772 # 8020a9b8 <etext+0x9b8>
    802032d4:	ffffd097          	auipc	ra,0xffffd
    802032d8:	e70080e7          	jalr	-400(ra) # 80200144 <panic>

00000000802032dc <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    802032dc:	7179                	addi	sp,sp,-48
    802032de:	f406                	sd	ra,40(sp)
    802032e0:	f022                	sd	s0,32(sp)
    802032e2:	ec26                	sd	s1,24(sp)
    802032e4:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    802032e6:	4501                	li	a0,0
    802032e8:	00000097          	auipc	ra,0x0
    802032ec:	f8c080e7          	jalr	-116(ra) # 80203274 <argraw>
    802032f0:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    802032f2:	ffffd097          	auipc	ra,0xffffd
    802032f6:	2f6080e7          	jalr	758(ra) # 802005e8 <freemem_amount>
    802032fa:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    802032fe:	fffff097          	auipc	ra,0xfffff
    80203302:	60a080e7          	jalr	1546(ra) # 80202908 <procnum>
    80203306:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    8020330a:	4641                	li	a2,16
    8020330c:	fd040593          	addi	a1,s0,-48
    80203310:	8526                	mv	a0,s1
    80203312:	ffffe097          	auipc	ra,0xffffe
    80203316:	0bc080e7          	jalr	188(ra) # 802013ce <copyout2>
    return -1;
  }

  return 0;
    8020331a:	957d                	srai	a0,a0,0x3f
    8020331c:	70a2                	ld	ra,40(sp)
    8020331e:	7402                	ld	s0,32(sp)
    80203320:	64e2                	ld	s1,24(sp)
    80203322:	6145                	addi	sp,sp,48
    80203324:	8082                	ret

0000000080203326 <fetchaddr>:
{
    80203326:	1101                	addi	sp,sp,-32
    80203328:	ec06                	sd	ra,24(sp)
    8020332a:	e822                	sd	s0,16(sp)
    8020332c:	e426                	sd	s1,8(sp)
    8020332e:	e04a                	sd	s2,0(sp)
    80203330:	1000                	addi	s0,sp,32
    80203332:	84aa                	mv	s1,a0
    80203334:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80203336:	fffff097          	auipc	ra,0xfffff
    8020333a:	8e6080e7          	jalr	-1818(ra) # 80201c1c <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    8020333e:	653c                	ld	a5,72(a0)
    80203340:	02f4f763          	bgeu	s1,a5,8020336e <fetchaddr+0x48>
    80203344:	00848713          	addi	a4,s1,8
    80203348:	02e7e563          	bltu	a5,a4,80203372 <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    8020334c:	4621                	li	a2,8
    8020334e:	85a6                	mv	a1,s1
    80203350:	854a                	mv	a0,s2
    80203352:	ffffe097          	auipc	ra,0xffffe
    80203356:	148080e7          	jalr	328(ra) # 8020149a <copyin2>
    8020335a:	00a03533          	snez	a0,a0
    8020335e:	40a00533          	neg	a0,a0
}
    80203362:	60e2                	ld	ra,24(sp)
    80203364:	6442                	ld	s0,16(sp)
    80203366:	64a2                	ld	s1,8(sp)
    80203368:	6902                	ld	s2,0(sp)
    8020336a:	6105                	addi	sp,sp,32
    8020336c:	8082                	ret
    return -1;
    8020336e:	557d                	li	a0,-1
    80203370:	bfcd                	j	80203362 <fetchaddr+0x3c>
    80203372:	557d                	li	a0,-1
    80203374:	b7fd                	j	80203362 <fetchaddr+0x3c>

0000000080203376 <fetchstr>:
{
    80203376:	1101                	addi	sp,sp,-32
    80203378:	ec06                	sd	ra,24(sp)
    8020337a:	e822                	sd	s0,16(sp)
    8020337c:	e426                	sd	s1,8(sp)
    8020337e:	1000                	addi	s0,sp,32
    80203380:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80203382:	85aa                	mv	a1,a0
    80203384:	8526                	mv	a0,s1
    80203386:	ffffe097          	auipc	ra,0xffffe
    8020338a:	222080e7          	jalr	546(ra) # 802015a8 <copyinstr2>
  if(err < 0)
    8020338e:	00054763          	bltz	a0,8020339c <fetchstr+0x26>
  return strlen(buf);
    80203392:	8526                	mv	a0,s1
    80203394:	ffffd097          	auipc	ra,0xffffd
    80203398:	572080e7          	jalr	1394(ra) # 80200906 <strlen>
}
    8020339c:	60e2                	ld	ra,24(sp)
    8020339e:	6442                	ld	s0,16(sp)
    802033a0:	64a2                	ld	s1,8(sp)
    802033a2:	6105                	addi	sp,sp,32
    802033a4:	8082                	ret

00000000802033a6 <argint>:
{
    802033a6:	1101                	addi	sp,sp,-32
    802033a8:	ec06                	sd	ra,24(sp)
    802033aa:	e822                	sd	s0,16(sp)
    802033ac:	e426                	sd	s1,8(sp)
    802033ae:	1000                	addi	s0,sp,32
    802033b0:	84ae                	mv	s1,a1
  *ip = argraw(n);
    802033b2:	00000097          	auipc	ra,0x0
    802033b6:	ec2080e7          	jalr	-318(ra) # 80203274 <argraw>
    802033ba:	c088                	sw	a0,0(s1)
}
    802033bc:	4501                	li	a0,0
    802033be:	60e2                	ld	ra,24(sp)
    802033c0:	6442                	ld	s0,16(sp)
    802033c2:	64a2                	ld	s1,8(sp)
    802033c4:	6105                	addi	sp,sp,32
    802033c6:	8082                	ret

00000000802033c8 <sys_test_proc>:
sys_test_proc(void) {
    802033c8:	1101                	addi	sp,sp,-32
    802033ca:	ec06                	sd	ra,24(sp)
    802033cc:	e822                	sd	s0,16(sp)
    802033ce:	1000                	addi	s0,sp,32
    argint(0, &n);
    802033d0:	fec40593          	addi	a1,s0,-20
    802033d4:	4501                	li	a0,0
    802033d6:	00000097          	auipc	ra,0x0
    802033da:	fd0080e7          	jalr	-48(ra) # 802033a6 <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    802033de:	fffff097          	auipc	ra,0xfffff
    802033e2:	83e080e7          	jalr	-1986(ra) # 80201c1c <myproc>
    802033e6:	8612                	mv	a2,tp
    802033e8:	fec42683          	lw	a3,-20(s0)
    802033ec:	5d0c                	lw	a1,56(a0)
    802033ee:	00007517          	auipc	a0,0x7
    802033f2:	5d250513          	addi	a0,a0,1490 # 8020a9c0 <etext+0x9c0>
    802033f6:	ffffd097          	auipc	ra,0xffffd
    802033fa:	d98080e7          	jalr	-616(ra) # 8020018e <printf>
}
    802033fe:	4501                	li	a0,0
    80203400:	60e2                	ld	ra,24(sp)
    80203402:	6442                	ld	s0,16(sp)
    80203404:	6105                	addi	sp,sp,32
    80203406:	8082                	ret

0000000080203408 <argaddr>:
{
    80203408:	1101                	addi	sp,sp,-32
    8020340a:	ec06                	sd	ra,24(sp)
    8020340c:	e822                	sd	s0,16(sp)
    8020340e:	e426                	sd	s1,8(sp)
    80203410:	1000                	addi	s0,sp,32
    80203412:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80203414:	00000097          	auipc	ra,0x0
    80203418:	e60080e7          	jalr	-416(ra) # 80203274 <argraw>
    8020341c:	e088                	sd	a0,0(s1)
}
    8020341e:	4501                	li	a0,0
    80203420:	60e2                	ld	ra,24(sp)
    80203422:	6442                	ld	s0,16(sp)
    80203424:	64a2                	ld	s1,8(sp)
    80203426:	6105                	addi	sp,sp,32
    80203428:	8082                	ret

000000008020342a <argstr>:
{
    8020342a:	1101                	addi	sp,sp,-32
    8020342c:	ec06                	sd	ra,24(sp)
    8020342e:	e822                	sd	s0,16(sp)
    80203430:	e426                	sd	s1,8(sp)
    80203432:	e04a                	sd	s2,0(sp)
    80203434:	1000                	addi	s0,sp,32
    80203436:	84ae                	mv	s1,a1
    80203438:	8932                	mv	s2,a2
  *ip = argraw(n);
    8020343a:	00000097          	auipc	ra,0x0
    8020343e:	e3a080e7          	jalr	-454(ra) # 80203274 <argraw>
  return fetchstr(addr, buf, max);
    80203442:	864a                	mv	a2,s2
    80203444:	85a6                	mv	a1,s1
    80203446:	00000097          	auipc	ra,0x0
    8020344a:	f30080e7          	jalr	-208(ra) # 80203376 <fetchstr>
}
    8020344e:	60e2                	ld	ra,24(sp)
    80203450:	6442                	ld	s0,16(sp)
    80203452:	64a2                	ld	s1,8(sp)
    80203454:	6902                	ld	s2,0(sp)
    80203456:	6105                	addi	sp,sp,32
    80203458:	8082                	ret

000000008020345a <syscall>:
{
    8020345a:	7179                	addi	sp,sp,-48
    8020345c:	f406                	sd	ra,40(sp)
    8020345e:	f022                	sd	s0,32(sp)
    80203460:	ec26                	sd	s1,24(sp)
    80203462:	e84a                	sd	s2,16(sp)
    80203464:	e44e                	sd	s3,8(sp)
    80203466:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80203468:	ffffe097          	auipc	ra,0xffffe
    8020346c:	7b4080e7          	jalr	1972(ra) # 80201c1c <myproc>
    80203470:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    80203472:	06053903          	ld	s2,96(a0)
    80203476:	0a893783          	ld	a5,168(s2)
    8020347a:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    8020347e:	37fd                	addiw	a5,a5,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc8fff>
    80203480:	20200713          	li	a4,514
    80203484:	04f76a63          	bltu	a4,a5,802034d8 <syscall+0x7e>
    80203488:	00399713          	slli	a4,s3,0x3
    8020348c:	0000c797          	auipc	a5,0xc
    80203490:	c0478793          	addi	a5,a5,-1020 # 8020f090 <syscalls>
    80203494:	97ba                	add	a5,a5,a4
    80203496:	639c                	ld	a5,0(a5)
    80203498:	c3a1                	beqz	a5,802034d8 <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    8020349a:	9782                	jalr	a5
    8020349c:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    802034a0:	47fd                	li	a5,31
    802034a2:	0537ca63          	blt	a5,s3,802034f6 <syscall+0x9c>
    802034a6:	1704a783          	lw	a5,368(s1)
    802034aa:	4137d7bb          	sraw	a5,a5,s3
    802034ae:	8b85                	andi	a5,a5,1
    802034b0:	c3b9                	beqz	a5,802034f6 <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    802034b2:	70b8                	ld	a4,96(s1)
    802034b4:	098e                	slli	s3,s3,0x3
    802034b6:	0000d797          	auipc	a5,0xd
    802034ba:	bfa78793          	addi	a5,a5,-1030 # 802100b0 <sysnames>
    802034be:	97ce                	add	a5,a5,s3
    802034c0:	7b34                	ld	a3,112(a4)
    802034c2:	6390                	ld	a2,0(a5)
    802034c4:	5c8c                	lw	a1,56(s1)
    802034c6:	00007517          	auipc	a0,0x7
    802034ca:	52a50513          	addi	a0,a0,1322 # 8020a9f0 <etext+0x9f0>
    802034ce:	ffffd097          	auipc	ra,0xffffd
    802034d2:	cc0080e7          	jalr	-832(ra) # 8020018e <printf>
    802034d6:	a005                	j	802034f6 <syscall+0x9c>
    printf("pid %d %s: unknown sys call %d\n",
    802034d8:	86ce                	mv	a3,s3
    802034da:	16048613          	addi	a2,s1,352
    802034de:	5c8c                	lw	a1,56(s1)
    802034e0:	00007517          	auipc	a0,0x7
    802034e4:	52850513          	addi	a0,a0,1320 # 8020aa08 <etext+0xa08>
    802034e8:	ffffd097          	auipc	ra,0xffffd
    802034ec:	ca6080e7          	jalr	-858(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    802034f0:	70bc                	ld	a5,96(s1)
    802034f2:	577d                	li	a4,-1
    802034f4:	fbb8                	sd	a4,112(a5)
}
    802034f6:	70a2                	ld	ra,40(sp)
    802034f8:	7402                	ld	s0,32(sp)
    802034fa:	64e2                	ld	s1,24(sp)
    802034fc:	6942                	ld	s2,16(sp)
    802034fe:	69a2                	ld	s3,8(sp)
    80203500:	6145                	addi	sp,sp,48
    80203502:	8082                	ret

0000000080203504 <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    80203504:	da010113          	addi	sp,sp,-608
    80203508:	24113c23          	sd	ra,600(sp)
    8020350c:	24813823          	sd	s0,592(sp)
    80203510:	25213023          	sd	s2,576(sp)
    80203514:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203516:	10400613          	li	a2,260
    8020351a:	eb840593          	addi	a1,s0,-328
    8020351e:	4501                	li	a0,0
    80203520:	00000097          	auipc	ra,0x0
    80203524:	f0a080e7          	jalr	-246(ra) # 8020342a <argstr>
    return -1;
    80203528:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    8020352a:	12054e63          	bltz	a0,80203666 <sys_exec+0x162>
    8020352e:	db040593          	addi	a1,s0,-592
    80203532:	4505                	li	a0,1
    80203534:	00000097          	auipc	ra,0x0
    80203538:	ed4080e7          	jalr	-300(ra) # 80203408 <argaddr>
    8020353c:	12054563          	bltz	a0,80203666 <sys_exec+0x162>
    80203540:	24913423          	sd	s1,584(sp)
    80203544:	23313c23          	sd	s3,568(sp)
    80203548:	23413823          	sd	s4,560(sp)
    8020354c:	23513423          	sd	s5,552(sp)
    80203550:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    80203554:	db840a13          	addi	s4,s0,-584
    80203558:	10000613          	li	a2,256
    8020355c:	4581                	li	a1,0
    8020355e:	8552                	mv	a0,s4
    80203560:	ffffd097          	auipc	ra,0xffffd
    80203564:	22a080e7          	jalr	554(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    80203568:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    8020356a:	89d2                	mv	s3,s4
    8020356c:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8020356e:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80203572:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203576:	00391513          	slli	a0,s2,0x3
    8020357a:	85d6                	mv	a1,s5
    8020357c:	db043783          	ld	a5,-592(s0)
    80203580:	953e                	add	a0,a0,a5
    80203582:	00000097          	auipc	ra,0x0
    80203586:	da4080e7          	jalr	-604(ra) # 80203326 <fetchaddr>
    8020358a:	02054a63          	bltz	a0,802035be <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    8020358e:	da843783          	ld	a5,-600(s0)
    80203592:	cfa9                	beqz	a5,802035ec <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80203594:	ffffd097          	auipc	ra,0xffffd
    80203598:	fee080e7          	jalr	-18(ra) # 80200582 <kalloc>
    8020359c:	85aa                	mv	a1,a0
    8020359e:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    802035a2:	cd11                	beqz	a0,802035be <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    802035a4:	6605                	lui	a2,0x1
    802035a6:	da843503          	ld	a0,-600(s0)
    802035aa:	00000097          	auipc	ra,0x0
    802035ae:	dcc080e7          	jalr	-564(ra) # 80203376 <fetchstr>
    802035b2:	00054663          	bltz	a0,802035be <sys_exec+0xba>
    if(i >= NELEM(argv)){
    802035b6:	0905                	addi	s2,s2,1
    802035b8:	09a1                	addi	s3,s3,8
    802035ba:	fb691ee3          	bne	s2,s6,80203576 <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802035be:	100a0a13          	addi	s4,s4,256
    802035c2:	6088                	ld	a0,0(s1)
    802035c4:	c551                	beqz	a0,80203650 <sys_exec+0x14c>
    kfree(argv[i]);
    802035c6:	ffffd097          	auipc	ra,0xffffd
    802035ca:	ea2080e7          	jalr	-350(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802035ce:	04a1                	addi	s1,s1,8
    802035d0:	ff4499e3          	bne	s1,s4,802035c2 <sys_exec+0xbe>
  return -1;
    802035d4:	597d                	li	s2,-1
    802035d6:	24813483          	ld	s1,584(sp)
    802035da:	23813983          	ld	s3,568(sp)
    802035de:	23013a03          	ld	s4,560(sp)
    802035e2:	22813a83          	ld	s5,552(sp)
    802035e6:	22013b03          	ld	s6,544(sp)
    802035ea:	a8b5                	j	80203666 <sys_exec+0x162>
      argv[i] = 0;
    802035ec:	0009079b          	sext.w	a5,s2
    802035f0:	078e                	slli	a5,a5,0x3
    802035f2:	fc078793          	addi	a5,a5,-64
    802035f6:	97a2                	add	a5,a5,s0
    802035f8:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    802035fc:	db840593          	addi	a1,s0,-584
    80203600:	eb840513          	addi	a0,s0,-328
    80203604:	00001097          	auipc	ra,0x1
    80203608:	5f0080e7          	jalr	1520(ra) # 80204bf4 <exec>
    8020360c:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020360e:	100a0a13          	addi	s4,s4,256
    80203612:	6088                	ld	a0,0(s1)
    80203614:	c11d                	beqz	a0,8020363a <sys_exec+0x136>
    kfree(argv[i]);
    80203616:	ffffd097          	auipc	ra,0xffffd
    8020361a:	e52080e7          	jalr	-430(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020361e:	04a1                	addi	s1,s1,8
    80203620:	ff4499e3          	bne	s1,s4,80203612 <sys_exec+0x10e>
    80203624:	24813483          	ld	s1,584(sp)
    80203628:	23813983          	ld	s3,568(sp)
    8020362c:	23013a03          	ld	s4,560(sp)
    80203630:	22813a83          	ld	s5,552(sp)
    80203634:	22013b03          	ld	s6,544(sp)
    80203638:	a03d                	j	80203666 <sys_exec+0x162>
  return ret;
    8020363a:	24813483          	ld	s1,584(sp)
    8020363e:	23813983          	ld	s3,568(sp)
    80203642:	23013a03          	ld	s4,560(sp)
    80203646:	22813a83          	ld	s5,552(sp)
    8020364a:	22013b03          	ld	s6,544(sp)
    8020364e:	a821                	j	80203666 <sys_exec+0x162>
  return -1;
    80203650:	597d                	li	s2,-1
    80203652:	24813483          	ld	s1,584(sp)
    80203656:	23813983          	ld	s3,568(sp)
    8020365a:	23013a03          	ld	s4,560(sp)
    8020365e:	22813a83          	ld	s5,552(sp)
    80203662:	22013b03          	ld	s6,544(sp)
}
    80203666:	854a                	mv	a0,s2
    80203668:	25813083          	ld	ra,600(sp)
    8020366c:	25013403          	ld	s0,592(sp)
    80203670:	24013903          	ld	s2,576(sp)
    80203674:	26010113          	addi	sp,sp,608
    80203678:	8082                	ret

000000008020367a <sys_exit>:

uint64
sys_exit(void)
{
    8020367a:	1101                	addi	sp,sp,-32
    8020367c:	ec06                	sd	ra,24(sp)
    8020367e:	e822                	sd	s0,16(sp)
    80203680:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    80203682:	fec40593          	addi	a1,s0,-20
    80203686:	4501                	li	a0,0
    80203688:	00000097          	auipc	ra,0x0
    8020368c:	d1e080e7          	jalr	-738(ra) # 802033a6 <argint>
    return -1;
    80203690:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203692:	00054963          	bltz	a0,802036a4 <sys_exit+0x2a>
  exit(n);
    80203696:	fec42503          	lw	a0,-20(s0)
    8020369a:	fffff097          	auipc	ra,0xfffff
    8020369e:	db4080e7          	jalr	-588(ra) # 8020244e <exit>
  return 0;  // not reached
    802036a2:	4781                	li	a5,0
}
    802036a4:	853e                	mv	a0,a5
    802036a6:	60e2                	ld	ra,24(sp)
    802036a8:	6442                	ld	s0,16(sp)
    802036aa:	6105                	addi	sp,sp,32
    802036ac:	8082                	ret

00000000802036ae <sys_getpid>:

uint64
sys_getpid(void)
{
    802036ae:	1141                	addi	sp,sp,-16
    802036b0:	e406                	sd	ra,8(sp)
    802036b2:	e022                	sd	s0,0(sp)
    802036b4:	0800                	addi	s0,sp,16
  return myproc()->pid;
    802036b6:	ffffe097          	auipc	ra,0xffffe
    802036ba:	566080e7          	jalr	1382(ra) # 80201c1c <myproc>
}
    802036be:	5d08                	lw	a0,56(a0)
    802036c0:	60a2                	ld	ra,8(sp)
    802036c2:	6402                	ld	s0,0(sp)
    802036c4:	0141                	addi	sp,sp,16
    802036c6:	8082                	ret

00000000802036c8 <sys_fork>:

uint64
sys_fork(void)
{
    802036c8:	1141                	addi	sp,sp,-16
    802036ca:	e406                	sd	ra,8(sp)
    802036cc:	e022                	sd	s0,0(sp)
    802036ce:	0800                	addi	s0,sp,16
  return clone(17, 0);
    802036d0:	4581                	li	a1,0
    802036d2:	4545                	li	a0,17
    802036d4:	fffff097          	auipc	ra,0xfffff
    802036d8:	966080e7          	jalr	-1690(ra) # 8020203a <clone>
}
    802036dc:	60a2                	ld	ra,8(sp)
    802036de:	6402                	ld	s0,0(sp)
    802036e0:	0141                	addi	sp,sp,16
    802036e2:	8082                	ret

00000000802036e4 <sys_wait4>:

uint64
sys_wait4(void)
{
    802036e4:	1101                	addi	sp,sp,-32
    802036e6:	ec06                	sd	ra,24(sp)
    802036e8:	e822                	sd	s0,16(sp)
    802036ea:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802036ec:	fec40593          	addi	a1,s0,-20
    802036f0:	4501                	li	a0,0
    802036f2:	00000097          	auipc	ra,0x0
    802036f6:	cb4080e7          	jalr	-844(ra) # 802033a6 <argint>
    return -1;
    802036fa:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802036fc:	04054163          	bltz	a0,8020373e <sys_wait4+0x5a>
    80203700:	fe040593          	addi	a1,s0,-32
    80203704:	4505                	li	a0,1
    80203706:	00000097          	auipc	ra,0x0
    8020370a:	d02080e7          	jalr	-766(ra) # 80203408 <argaddr>
    return -1;
    8020370e:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203710:	02054763          	bltz	a0,8020373e <sys_wait4+0x5a>
    80203714:	fe840593          	addi	a1,s0,-24
    80203718:	4509                	li	a0,2
    8020371a:	00000097          	auipc	ra,0x0
    8020371e:	c8c080e7          	jalr	-884(ra) # 802033a6 <argint>
    return -1;
    80203722:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203724:	00054d63          	bltz	a0,8020373e <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    80203728:	fe842603          	lw	a2,-24(s0)
    8020372c:	fe043583          	ld	a1,-32(s0)
    80203730:	fec42503          	lw	a0,-20(s0)
    80203734:	fffff097          	auipc	ra,0xfffff
    80203738:	204080e7          	jalr	516(ra) # 80202938 <wait4>
    8020373c:	87aa                	mv	a5,a0
}
    8020373e:	853e                	mv	a0,a5
    80203740:	60e2                	ld	ra,24(sp)
    80203742:	6442                	ld	s0,16(sp)
    80203744:	6105                	addi	sp,sp,32
    80203746:	8082                	ret

0000000080203748 <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    80203748:	1101                	addi	sp,sp,-32
    8020374a:	ec06                	sd	ra,24(sp)
    8020374c:	e822                	sd	s0,16(sp)
    8020374e:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    80203750:	fe840593          	addi	a1,s0,-24
    80203754:	4501                	li	a0,0
    80203756:	00000097          	auipc	ra,0x0
    8020375a:	cb2080e7          	jalr	-846(ra) # 80203408 <argaddr>
    8020375e:	87aa                	mv	a5,a0
    return -1;
    80203760:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    80203762:	0007c963          	bltz	a5,80203774 <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    80203766:	4601                	li	a2,0
    80203768:	fe843583          	ld	a1,-24(s0)
    8020376c:	fffff097          	auipc	ra,0xfffff
    80203770:	1cc080e7          	jalr	460(ra) # 80202938 <wait4>
}
    80203774:	60e2                	ld	ra,24(sp)
    80203776:	6442                	ld	s0,16(sp)
    80203778:	6105                	addi	sp,sp,32
    8020377a:	8082                	ret

000000008020377c <sys_sbrk>:

uint64
sys_sbrk(void)
{
    8020377c:	7179                	addi	sp,sp,-48
    8020377e:	f406                	sd	ra,40(sp)
    80203780:	f022                	sd	s0,32(sp)
    80203782:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    80203784:	fdc40593          	addi	a1,s0,-36
    80203788:	4501                	li	a0,0
    8020378a:	00000097          	auipc	ra,0x0
    8020378e:	c1c080e7          	jalr	-996(ra) # 802033a6 <argint>
    80203792:	87aa                	mv	a5,a0
    return -1;
    80203794:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    80203796:	0207c263          	bltz	a5,802037ba <sys_sbrk+0x3e>
    8020379a:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    8020379c:	ffffe097          	auipc	ra,0xffffe
    802037a0:	480080e7          	jalr	1152(ra) # 80201c1c <myproc>
    802037a4:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    802037a6:	fdc42503          	lw	a0,-36(s0)
    802037aa:	fffff097          	auipc	ra,0xfffff
    802037ae:	814080e7          	jalr	-2028(ra) # 80201fbe <growproc>
    802037b2:	00054863          	bltz	a0,802037c2 <sys_sbrk+0x46>
    return -1;
  return addr;
    802037b6:	8526                	mv	a0,s1
    802037b8:	64e2                	ld	s1,24(sp)
}
    802037ba:	70a2                	ld	ra,40(sp)
    802037bc:	7402                	ld	s0,32(sp)
    802037be:	6145                	addi	sp,sp,48
    802037c0:	8082                	ret
    return -1;
    802037c2:	557d                	li	a0,-1
    802037c4:	64e2                	ld	s1,24(sp)
    802037c6:	bfd5                	j	802037ba <sys_sbrk+0x3e>

00000000802037c8 <sys_sleep>:

uint64
sys_sleep(void)
{
    802037c8:	7139                	addi	sp,sp,-64
    802037ca:	fc06                	sd	ra,56(sp)
    802037cc:	f822                	sd	s0,48(sp)
    802037ce:	0080                	addi	s0,sp,64
  uint ticks0;
#ifdef SCHEDULER_MLFQ
  int slept = 0;
#endif

  if(argint(0, &n) < 0)
    802037d0:	fcc40593          	addi	a1,s0,-52
    802037d4:	4501                	li	a0,0
    802037d6:	00000097          	auipc	ra,0x0
    802037da:	bd0080e7          	jalr	-1072(ra) # 802033a6 <argint>
    return -1;
    802037de:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802037e0:	06054d63          	bltz	a0,8020385a <sys_sleep+0x92>
    802037e4:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    802037e6:	0000e517          	auipc	a0,0xe
    802037ea:	93253503          	ld	a0,-1742(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037ee:	ffffd097          	auipc	ra,0xffffd
    802037f2:	f00080e7          	jalr	-256(ra) # 802006ee <acquire>
  ticks0 = ticks;
    802037f6:	0000e797          	auipc	a5,0xe
    802037fa:	9327b783          	ld	a5,-1742(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    802037fe:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203802:	fcc42783          	lw	a5,-52(s0)
    80203806:	c3a1                	beqz	a5,80203846 <sys_sleep+0x7e>
    80203808:	f426                	sd	s1,40(sp)
    8020380a:	ec4e                	sd	s3,24(sp)
      if(slept > 0)
        mlfq_account_sleep(myproc(), slept);
#endif
      return -1;
    }
    sleep(&ticks, &tickslock);
    8020380c:	0000e997          	auipc	s3,0xe
    80203810:	90c9b983          	ld	s3,-1780(s3) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203814:	0000e497          	auipc	s1,0xe
    80203818:	9144b483          	ld	s1,-1772(s1) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    8020381c:	ffffe097          	auipc	ra,0xffffe
    80203820:	400080e7          	jalr	1024(ra) # 80201c1c <myproc>
    80203824:	591c                	lw	a5,48(a0)
    80203826:	ef9d                	bnez	a5,80203864 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    80203828:	85ce                	mv	a1,s3
    8020382a:	8526                	mv	a0,s1
    8020382c:	fffff097          	auipc	ra,0xfffff
    80203830:	d68080e7          	jalr	-664(ra) # 80202594 <sleep>
  while(ticks - ticks0 < n){
    80203834:	409c                	lw	a5,0(s1)
    80203836:	412787bb          	subw	a5,a5,s2
    8020383a:	fcc42703          	lw	a4,-52(s0)
    8020383e:	fce7efe3          	bltu	a5,a4,8020381c <sys_sleep+0x54>
    80203842:	74a2                	ld	s1,40(sp)
    80203844:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    80203846:	0000e517          	auipc	a0,0xe
    8020384a:	8d253503          	ld	a0,-1838(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020384e:	ffffd097          	auipc	ra,0xffffd
    80203852:	ef4080e7          	jalr	-268(ra) # 80200742 <release>
#ifdef SCHEDULER_MLFQ
  slept = ticks - ticks0;
  if(slept > 0)
    mlfq_account_sleep(myproc(), slept);
#endif
  return 0;
    80203856:	4781                	li	a5,0
    80203858:	7902                	ld	s2,32(sp)
}
    8020385a:	853e                	mv	a0,a5
    8020385c:	70e2                	ld	ra,56(sp)
    8020385e:	7442                	ld	s0,48(sp)
    80203860:	6121                	addi	sp,sp,64
    80203862:	8082                	ret
      release(&tickslock);
    80203864:	0000e517          	auipc	a0,0xe
    80203868:	8b453503          	ld	a0,-1868(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020386c:	ffffd097          	auipc	ra,0xffffd
    80203870:	ed6080e7          	jalr	-298(ra) # 80200742 <release>
      return -1;
    80203874:	57fd                	li	a5,-1
    80203876:	74a2                	ld	s1,40(sp)
    80203878:	7902                	ld	s2,32(sp)
    8020387a:	69e2                	ld	s3,24(sp)
    8020387c:	bff9                	j	8020385a <sys_sleep+0x92>

000000008020387e <sys_kill>:

uint64
sys_kill(void)
{
    8020387e:	1101                	addi	sp,sp,-32
    80203880:	ec06                	sd	ra,24(sp)
    80203882:	e822                	sd	s0,16(sp)
    80203884:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    80203886:	fec40593          	addi	a1,s0,-20
    8020388a:	4501                	li	a0,0
    8020388c:	00000097          	auipc	ra,0x0
    80203890:	b1a080e7          	jalr	-1254(ra) # 802033a6 <argint>
    80203894:	87aa                	mv	a5,a0
    return -1;
    80203896:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    80203898:	0007c863          	bltz	a5,802038a8 <sys_kill+0x2a>
  return kill(pid);
    8020389c:	fec42503          	lw	a0,-20(s0)
    802038a0:	fffff097          	auipc	ra,0xfffff
    802038a4:	eda080e7          	jalr	-294(ra) # 8020277a <kill>
}
    802038a8:	60e2                	ld	ra,24(sp)
    802038aa:	6442                	ld	s0,16(sp)
    802038ac:	6105                	addi	sp,sp,32
    802038ae:	8082                	ret

00000000802038b0 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    802038b0:	1101                	addi	sp,sp,-32
    802038b2:	ec06                	sd	ra,24(sp)
    802038b4:	e822                	sd	s0,16(sp)
    802038b6:	e426                	sd	s1,8(sp)
    802038b8:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    802038ba:	0000e517          	auipc	a0,0xe
    802038be:	85e53503          	ld	a0,-1954(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    802038c2:	ffffd097          	auipc	ra,0xffffd
    802038c6:	e2c080e7          	jalr	-468(ra) # 802006ee <acquire>
  xticks = ticks;
    802038ca:	0000e797          	auipc	a5,0xe
    802038ce:	85e7b783          	ld	a5,-1954(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    802038d2:	4384                	lw	s1,0(a5)
  release(&tickslock);
    802038d4:	0000e517          	auipc	a0,0xe
    802038d8:	84453503          	ld	a0,-1980(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    802038dc:	ffffd097          	auipc	ra,0xffffd
    802038e0:	e66080e7          	jalr	-410(ra) # 80200742 <release>
  return xticks;
}
    802038e4:	02049513          	slli	a0,s1,0x20
    802038e8:	9101                	srli	a0,a0,0x20
    802038ea:	60e2                	ld	ra,24(sp)
    802038ec:	6442                	ld	s0,16(sp)
    802038ee:	64a2                	ld	s1,8(sp)
    802038f0:	6105                	addi	sp,sp,32
    802038f2:	8082                	ret

00000000802038f4 <sys_trace>:

uint64
sys_trace(void)
{
    802038f4:	1101                	addi	sp,sp,-32
    802038f6:	ec06                	sd	ra,24(sp)
    802038f8:	e822                	sd	s0,16(sp)
    802038fa:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    802038fc:	fec40593          	addi	a1,s0,-20
    80203900:	4501                	li	a0,0
    80203902:	00000097          	auipc	ra,0x0
    80203906:	aa4080e7          	jalr	-1372(ra) # 802033a6 <argint>
    return -1;
    8020390a:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    8020390c:	00054b63          	bltz	a0,80203922 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    80203910:	ffffe097          	auipc	ra,0xffffe
    80203914:	30c080e7          	jalr	780(ra) # 80201c1c <myproc>
    80203918:	fec42783          	lw	a5,-20(s0)
    8020391c:	16f52823          	sw	a5,368(a0)
  return 0;
    80203920:	4781                	li	a5,0
}
    80203922:	853e                	mv	a0,a5
    80203924:	60e2                	ld	ra,24(sp)
    80203926:	6442                	ld	s0,16(sp)
    80203928:	6105                	addi	sp,sp,32
    8020392a:	8082                	ret

000000008020392c <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    8020392c:	7139                	addi	sp,sp,-64
    8020392e:	fc06                	sd	ra,56(sp)
    80203930:	f822                	sd	s0,48(sp)
    80203932:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203934:	fe840593          	addi	a1,s0,-24
    80203938:	4501                	li	a0,0
    8020393a:	00000097          	auipc	ra,0x0
    8020393e:	ace080e7          	jalr	-1330(ra) # 80203408 <argaddr>
    return -1;
    80203942:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    80203944:	04054263          	bltz	a0,80203988 <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    80203948:	0000d797          	auipc	a5,0xd
    8020394c:	7e07b783          	ld	a5,2016(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203950:	0007e783          	lwu	a5,0(a5)
    80203954:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    80203958:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    8020395c:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    80203960:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    80203964:	02000613          	li	a2,32
    80203968:	fc840593          	addi	a1,s0,-56
    8020396c:	fe843503          	ld	a0,-24(s0)
    80203970:	ffffe097          	auipc	ra,0xffffe
    80203974:	a5e080e7          	jalr	-1442(ra) # 802013ce <copyout2>
    80203978:	00054d63          	bltz	a0,80203992 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    8020397c:	0000d797          	auipc	a5,0xd
    80203980:	7ac7b783          	ld	a5,1964(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203984:	0007e783          	lwu	a5,0(a5)
}
    80203988:	853e                	mv	a0,a5
    8020398a:	70e2                	ld	ra,56(sp)
    8020398c:	7442                	ld	s0,48(sp)
    8020398e:	6121                	addi	sp,sp,64
    80203990:	8082                	ret
    return -1;
    80203992:	57fd                	li	a5,-1
    80203994:	bfd5                	j	80203988 <sys_times+0x5c>

0000000080203996 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    80203996:	7125                	addi	sp,sp,-416
    80203998:	ef06                	sd	ra,408(sp)
    8020399a:	eb22                	sd	s0,400(sp)
    8020399c:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    8020399e:	fe840593          	addi	a1,s0,-24
    802039a2:	4501                	li	a0,0
    802039a4:	00000097          	auipc	ra,0x0
    802039a8:	a64080e7          	jalr	-1436(ra) # 80203408 <argaddr>
    802039ac:	87aa                	mv	a5,a0
    return -1;
    802039ae:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    802039b0:	0407cb63          	bltz	a5,80203a06 <sys_uname+0x70>

  struct utsname un = {
    802039b4:	00007797          	auipc	a5,0x7
    802039b8:	53478793          	addi	a5,a5,1332 # 8020aee8 <digits+0x30>
    802039bc:	e6040713          	addi	a4,s0,-416
    802039c0:	00007817          	auipc	a6,0x7
    802039c4:	6a880813          	addi	a6,a6,1704 # 8020b068 <digits+0x1b0>
    802039c8:	6388                	ld	a0,0(a5)
    802039ca:	678c                	ld	a1,8(a5)
    802039cc:	6b90                	ld	a2,16(a5)
    802039ce:	6f94                	ld	a3,24(a5)
    802039d0:	e308                	sd	a0,0(a4)
    802039d2:	e70c                	sd	a1,8(a4)
    802039d4:	eb10                	sd	a2,16(a4)
    802039d6:	ef14                	sd	a3,24(a4)
    802039d8:	02078793          	addi	a5,a5,32
    802039dc:	02070713          	addi	a4,a4,32
    802039e0:	ff0794e3          	bne	a5,a6,802039c8 <sys_uname+0x32>
    802039e4:	4394                	lw	a3,0(a5)
    802039e6:	c314                	sw	a3,0(a4)
    802039e8:	0047d783          	lhu	a5,4(a5)
    802039ec:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    802039f0:	18600613          	li	a2,390
    802039f4:	e6040593          	addi	a1,s0,-416
    802039f8:	fe843503          	ld	a0,-24(s0)
    802039fc:	ffffe097          	auipc	ra,0xffffe
    80203a00:	9d2080e7          	jalr	-1582(ra) # 802013ce <copyout2>
    80203a04:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    80203a06:	60fa                	ld	ra,408(sp)
    80203a08:	645a                	ld	s0,400(sp)
    80203a0a:	611d                	addi	sp,sp,416
    80203a0c:	8082                	ret

0000000080203a0e <sys_getppid>:

uint64
sys_getppid(void)
{
    80203a0e:	1101                	addi	sp,sp,-32
    80203a10:	ec06                	sd	ra,24(sp)
    80203a12:	e822                	sd	s0,16(sp)
    80203a14:	e426                	sd	s1,8(sp)
    80203a16:	e04a                	sd	s2,0(sp)
    80203a18:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80203a1a:	ffffe097          	auipc	ra,0xffffe
    80203a1e:	202080e7          	jalr	514(ra) # 80201c1c <myproc>
    80203a22:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    80203a24:	ffffd097          	auipc	ra,0xffffd
    80203a28:	cca080e7          	jalr	-822(ra) # 802006ee <acquire>
  if(p->parent){
    80203a2c:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    80203a2e:	4901                	li	s2,0
  if(p->parent){
    80203a30:	c399                	beqz	a5,80203a36 <sys_getppid+0x28>
    ppid = p->parent->pid;
    80203a32:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    80203a36:	8526                	mv	a0,s1
    80203a38:	ffffd097          	auipc	ra,0xffffd
    80203a3c:	d0a080e7          	jalr	-758(ra) # 80200742 <release>

  return ppid;
}
    80203a40:	854a                	mv	a0,s2
    80203a42:	60e2                	ld	ra,24(sp)
    80203a44:	6442                	ld	s0,16(sp)
    80203a46:	64a2                	ld	s1,8(sp)
    80203a48:	6902                	ld	s2,0(sp)
    80203a4a:	6105                	addi	sp,sp,32
    80203a4c:	8082                	ret

0000000080203a4e <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    80203a4e:	1141                	addi	sp,sp,-16
    80203a50:	e406                	sd	ra,8(sp)
    80203a52:	e022                	sd	s0,0(sp)
    80203a54:	0800                	addi	s0,sp,16
  yield();
    80203a56:	fffff097          	auipc	ra,0xfffff
    80203a5a:	b02080e7          	jalr	-1278(ra) # 80202558 <yield>
  return 0; // 成功让出后返回 0
}
    80203a5e:	4501                	li	a0,0
    80203a60:	60a2                	ld	ra,8(sp)
    80203a62:	6402                	ld	s0,0(sp)
    80203a64:	0141                	addi	sp,sp,16
    80203a66:	8082                	ret

0000000080203a68 <sys_clone>:

uint64
sys_clone(void)
{
    80203a68:	1101                	addi	sp,sp,-32
    80203a6a:	ec06                	sd	ra,24(sp)
    80203a6c:	e822                	sd	s0,16(sp)
    80203a6e:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a70:	fe840593          	addi	a1,s0,-24
    80203a74:	4501                	li	a0,0
    80203a76:	00000097          	auipc	ra,0x0
    80203a7a:	930080e7          	jalr	-1744(ra) # 802033a6 <argint>
    return -1;
    80203a7e:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a80:	02054563          	bltz	a0,80203aaa <sys_clone+0x42>
    80203a84:	fe040593          	addi	a1,s0,-32
    80203a88:	4505                	li	a0,1
    80203a8a:	00000097          	auipc	ra,0x0
    80203a8e:	97e080e7          	jalr	-1666(ra) # 80203408 <argaddr>
    return -1;
    80203a92:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a94:	00054b63          	bltz	a0,80203aaa <sys_clone+0x42>
  
  return clone(flags, stack);
    80203a98:	fe043583          	ld	a1,-32(s0)
    80203a9c:	fe843503          	ld	a0,-24(s0)
    80203aa0:	ffffe097          	auipc	ra,0xffffe
    80203aa4:	59a080e7          	jalr	1434(ra) # 8020203a <clone>
    80203aa8:	87aa                	mv	a5,a0
}
    80203aaa:	853e                	mv	a0,a5
    80203aac:	60e2                	ld	ra,24(sp)
    80203aae:	6442                	ld	s0,16(sp)
    80203ab0:	6105                	addi	sp,sp,32
    80203ab2:	8082                	ret

0000000080203ab4 <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    80203ab4:	7179                	addi	sp,sp,-48
    80203ab6:	f406                	sd	ra,40(sp)
    80203ab8:	f022                	sd	s0,32(sp)
    80203aba:	ec26                	sd	s1,24(sp)
    80203abc:	e84a                	sd	s2,16(sp)
    80203abe:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    80203ac0:	ffffe097          	auipc	ra,0xffffe
    80203ac4:	15c080e7          	jalr	348(ra) # 80201c1c <myproc>
    80203ac8:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    80203aca:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    80203ace:	fd840593          	addi	a1,s0,-40
    80203ad2:	4501                	li	a0,0
    80203ad4:	00000097          	auipc	ra,0x0
    80203ad8:	934080e7          	jalr	-1740(ra) # 80203408 <argaddr>
    80203adc:	00054563          	bltz	a0,80203ae6 <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    80203ae0:	fd843503          	ld	a0,-40(s0)
    80203ae4:	e901                	bnez	a0,80203af4 <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    80203ae6:	854a                	mv	a0,s2
    80203ae8:	70a2                	ld	ra,40(sp)
    80203aea:	7402                	ld	s0,32(sp)
    80203aec:	64e2                	ld	s1,24(sp)
    80203aee:	6942                	ld	s2,16(sp)
    80203af0:	6145                	addi	sp,sp,48
    80203af2:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    80203af4:	4125053b          	subw	a0,a0,s2
    80203af8:	ffffe097          	auipc	ra,0xffffe
    80203afc:	4c6080e7          	jalr	1222(ra) # 80201fbe <growproc>
    80203b00:	fe0543e3          	bltz	a0,80203ae6 <sys_brk+0x32>
  return p->sz;
    80203b04:	0484b903          	ld	s2,72(s1)
    80203b08:	bff9                	j	80203ae6 <sys_brk+0x32>

0000000080203b0a <sys_gettimeofday>:
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
    80203b0a:	7139                	addi	sp,sp,-64
    80203b0c:	fc06                	sd	ra,56(sp)
    80203b0e:	f822                	sd	s0,48(sp)
    80203b10:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203b12:	fd840593          	addi	a1,s0,-40
    80203b16:	4501                	li	a0,0
    80203b18:	00000097          	auipc	ra,0x0
    80203b1c:	8f0080e7          	jalr	-1808(ra) # 80203408 <argaddr>
    80203b20:	87aa                	mv	a5,a0
    return -1;
    80203b22:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203b24:	0607c763          	bltz	a5,80203b92 <sys_gettimeofday+0x88>
    80203b28:	f426                	sd	s1,40(sp)

  acquire(&tickslock);
    80203b2a:	0000d517          	auipc	a0,0xd
    80203b2e:	5ee53503          	ld	a0,1518(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b32:	ffffd097          	auipc	ra,0xffffd
    80203b36:	bbc080e7          	jalr	-1092(ra) # 802006ee <acquire>
  uint t = ticks;
    80203b3a:	0000d797          	auipc	a5,0xd
    80203b3e:	5ee7b783          	ld	a5,1518(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203b42:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203b44:	0000d517          	auipc	a0,0xd
    80203b48:	5d453503          	ld	a0,1492(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b4c:	ffffd097          	auipc	ra,0xffffd
    80203b50:	bf6080e7          	jalr	-1034(ra) # 80200742 <release>

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
    80203b54:	02049793          	slli	a5,s1,0x20
    80203b58:	9381                	srli	a5,a5,0x20
    80203b5a:	6705                	lui	a4,0x1
    80203b5c:	38870713          	addi	a4,a4,904 # 1388 <_entry-0x801fec78>
    80203b60:	02e787b3          	mul	a5,a5,a4
  tv.sec = usec / 1000000;
    80203b64:	000f4737          	lui	a4,0xf4
    80203b68:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x8010bdc0>
    80203b6c:	02e7d6b3          	divu	a3,a5,a4
    80203b70:	fcd43423          	sd	a3,-56(s0)
  tv.usec = usec % 1000000;
    80203b74:	02e7f7b3          	remu	a5,a5,a4
    80203b78:	fcf43823          	sd	a5,-48(s0)

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    80203b7c:	4641                	li	a2,16
    80203b7e:	fc840593          	addi	a1,s0,-56
    80203b82:	fd843503          	ld	a0,-40(s0)
    80203b86:	ffffe097          	auipc	ra,0xffffe
    80203b8a:	848080e7          	jalr	-1976(ra) # 802013ce <copyout2>
    80203b8e:	957d                	srai	a0,a0,0x3f
    80203b90:	74a2                	ld	s1,40(sp)
    return -1;
  return 0;
}
    80203b92:	70e2                	ld	ra,56(sp)
    80203b94:	7442                	ld	s0,48(sp)
    80203b96:	6121                	addi	sp,sp,64
    80203b98:	8082                	ret

0000000080203b9a <sys_nanosleep>:

uint64
sys_nanosleep(void)
{
    80203b9a:	715d                	addi	sp,sp,-80
    80203b9c:	e486                	sd	ra,72(sp)
    80203b9e:	e0a2                	sd	s0,64(sp)
    80203ba0:	0880                	addi	s0,sp,80
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    80203ba2:	fc840593          	addi	a1,s0,-56
    80203ba6:	4501                	li	a0,0
    80203ba8:	00000097          	auipc	ra,0x0
    80203bac:	860080e7          	jalr	-1952(ra) # 80203408 <argaddr>
    return -1;
    80203bb0:	57fd                	li	a5,-1
  if(argaddr(0, &req_addr) < 0)
    80203bb2:	0a054963          	bltz	a0,80203c64 <sys_nanosleep+0xca>

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203bb6:	4641                	li	a2,16
    80203bb8:	fc843583          	ld	a1,-56(s0)
    80203bbc:	fb840513          	addi	a0,s0,-72
    80203bc0:	ffffe097          	auipc	ra,0xffffe
    80203bc4:	8da080e7          	jalr	-1830(ra) # 8020149a <copyin2>
    return -1;
    80203bc8:	57fd                	li	a5,-1
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203bca:	08054d63          	bltz	a0,80203c64 <sys_nanosleep+0xca>
    80203bce:	f84a                	sd	s2,48(sp)
    80203bd0:	f44e                	sd	s3,40(sp)

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
    80203bd2:	6785                	lui	a5,0x1
    80203bd4:	38778793          	addi	a5,a5,903 # 1387 <_entry-0x801fec79>
    80203bd8:	fc043903          	ld	s2,-64(s0)
    80203bdc:	993e                	add	s2,s2,a5
    80203bde:	6785                	lui	a5,0x1
    80203be0:	38878793          	addi	a5,a5,904 # 1388 <_entry-0x801fec78>
    80203be4:	02f95933          	divu	s2,s2,a5
    80203be8:	0c800793          	li	a5,200
    80203bec:	fb843703          	ld	a4,-72(s0)
    80203bf0:	02e787b3          	mul	a5,a5,a4
    80203bf4:	993e                	add	s2,s2,a5
  acquire(&tickslock);
    80203bf6:	0000d517          	auipc	a0,0xd
    80203bfa:	52253503          	ld	a0,1314(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203bfe:	ffffd097          	auipc	ra,0xffffd
    80203c02:	af0080e7          	jalr	-1296(ra) # 802006ee <acquire>
  uint ticks0 = ticks;
    80203c06:	0000d797          	auipc	a5,0xd
    80203c0a:	5227b783          	ld	a5,1314(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203c0e:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    80203c12:	02090e63          	beqz	s2,80203c4e <sys_nanosleep+0xb4>
    80203c16:	fc26                	sd	s1,56(sp)
    80203c18:	f052                	sd	s4,32(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203c1a:	0000da17          	auipc	s4,0xd
    80203c1e:	4fea3a03          	ld	s4,1278(s4) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203c22:	84be                	mv	s1,a5
    if(myproc()->killed){
    80203c24:	ffffe097          	auipc	ra,0xffffe
    80203c28:	ff8080e7          	jalr	-8(ra) # 80201c1c <myproc>
    80203c2c:	591c                	lw	a5,48(a0)
    80203c2e:	e3a1                	bnez	a5,80203c6e <sys_nanosleep+0xd4>
    sleep(&ticks, &tickslock);
    80203c30:	85d2                	mv	a1,s4
    80203c32:	8526                	mv	a0,s1
    80203c34:	fffff097          	auipc	ra,0xfffff
    80203c38:	960080e7          	jalr	-1696(ra) # 80202594 <sleep>
  while(ticks - ticks0 < wait_ticks){
    80203c3c:	409c                	lw	a5,0(s1)
    80203c3e:	413787bb          	subw	a5,a5,s3
    80203c42:	1782                	slli	a5,a5,0x20
    80203c44:	9381                	srli	a5,a5,0x20
    80203c46:	fd27efe3          	bltu	a5,s2,80203c24 <sys_nanosleep+0x8a>
    80203c4a:	74e2                	ld	s1,56(sp)
    80203c4c:	7a02                	ld	s4,32(sp)
  }
  release(&tickslock);
    80203c4e:	0000d517          	auipc	a0,0xd
    80203c52:	4ca53503          	ld	a0,1226(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203c56:	ffffd097          	auipc	ra,0xffffd
    80203c5a:	aec080e7          	jalr	-1300(ra) # 80200742 <release>
  return 0;
    80203c5e:	4781                	li	a5,0
    80203c60:	7942                	ld	s2,48(sp)
    80203c62:	79a2                	ld	s3,40(sp)
}
    80203c64:	853e                	mv	a0,a5
    80203c66:	60a6                	ld	ra,72(sp)
    80203c68:	6406                	ld	s0,64(sp)
    80203c6a:	6161                	addi	sp,sp,80
    80203c6c:	8082                	ret
      release(&tickslock);
    80203c6e:	0000d517          	auipc	a0,0xd
    80203c72:	4aa53503          	ld	a0,1194(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203c76:	ffffd097          	auipc	ra,0xffffd
    80203c7a:	acc080e7          	jalr	-1332(ra) # 80200742 <release>
      return -1;
    80203c7e:	57fd                	li	a5,-1
    80203c80:	74e2                	ld	s1,56(sp)
    80203c82:	7942                	ld	s2,48(sp)
    80203c84:	79a2                	ld	s3,40(sp)
    80203c86:	7a02                	ld	s4,32(sp)
    80203c88:	bff1                	j	80203c64 <sys_nanosleep+0xca>

0000000080203c8a <sys_mmap>:

uint64
sys_mmap(void)
{
    80203c8a:	715d                	addi	sp,sp,-80
    80203c8c:	e486                	sd	ra,72(sp)
    80203c8e:	e0a2                	sd	s0,64(sp)
    80203c90:	fc26                	sd	s1,56(sp)
    80203c92:	f84a                	sd	s2,48(sp)
    80203c94:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203c96:	ffffe097          	auipc	ra,0xffffe
    80203c9a:	f86080e7          	jalr	-122(ra) # 80201c1c <myproc>
    80203c9e:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203ca0:	fc840593          	addi	a1,s0,-56
    80203ca4:	4501                	li	a0,0
    80203ca6:	fffff097          	auipc	ra,0xfffff
    80203caa:	762080e7          	jalr	1890(ra) # 80203408 <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203cae:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203cb0:	10054c63          	bltz	a0,80203dc8 <sys_mmap+0x13e>
    80203cb4:	fc040593          	addi	a1,s0,-64
    80203cb8:	4505                	li	a0,1
    80203cba:	fffff097          	auipc	ra,0xfffff
    80203cbe:	74e080e7          	jalr	1870(ra) # 80203408 <argaddr>
    80203cc2:	10054363          	bltz	a0,80203dc8 <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203cc6:	fbc40593          	addi	a1,s0,-68
    80203cca:	4509                	li	a0,2
    80203ccc:	fffff097          	auipc	ra,0xfffff
    80203cd0:	6da080e7          	jalr	1754(ra) # 802033a6 <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203cd4:	0e054a63          	bltz	a0,80203dc8 <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203cd8:	fb840593          	addi	a1,s0,-72
    80203cdc:	450d                	li	a0,3
    80203cde:	fffff097          	auipc	ra,0xfffff
    80203ce2:	6c8080e7          	jalr	1736(ra) # 802033a6 <argint>
    80203ce6:	0e054163          	bltz	a0,80203dc8 <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203cea:	fb440593          	addi	a1,s0,-76
    80203cee:	4511                	li	a0,4
    80203cf0:	fffff097          	auipc	ra,0xfffff
    80203cf4:	6b6080e7          	jalr	1718(ra) # 802033a6 <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203cf8:	0c054863          	bltz	a0,80203dc8 <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203cfc:	fb040593          	addi	a1,s0,-80
    80203d00:	4515                	li	a0,5
    80203d02:	fffff097          	auipc	ra,0xfffff
    80203d06:	6a4080e7          	jalr	1700(ra) # 802033a6 <argint>
    80203d0a:	0c054663          	bltz	a0,80203dd6 <sys_mmap+0x14c>

  if (len == 0 || offset % PGSIZE != 0)
    80203d0e:	fc043583          	ld	a1,-64(s0)
    80203d12:	c9dd                	beqz	a1,80203dc8 <sys_mmap+0x13e>
    return -1;
  if (flags & MAP_FIXED)
    80203d14:	fb842783          	lw	a5,-72(s0)
    80203d18:	8bc1                	andi	a5,a5,16
    80203d1a:	fb042703          	lw	a4,-80(s0)
    80203d1e:	1752                	slli	a4,a4,0x34
    80203d20:	9351                	srli	a4,a4,0x34
    80203d22:	8fd9                	or	a5,a5,a4
    80203d24:	e3d5                	bnez	a5,80203dc8 <sys_mmap+0x13e>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    80203d26:	6705                	lui	a4,0x1
    80203d28:	177d                	addi	a4,a4,-1 # fff <_entry-0x801ff001>
    80203d2a:	95ba                	add	a1,a1,a4
    80203d2c:	777d                	lui	a4,0xfffff
    80203d2e:	8df9                	and	a1,a1,a4
    80203d30:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203d34:	17890713          	addi	a4,s2,376
    80203d38:	4641                	li	a2,16
    if (!p->vmas[i].valid) {
    80203d3a:	4314                	lw	a3,0(a4)
    80203d3c:	ca81                	beqz	a3,80203d4c <sys_mmap+0xc2>
  for (int i = 0; i < NVMA; i++) {
    80203d3e:	2785                	addiw	a5,a5,1
    80203d40:	03070713          	addi	a4,a4,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    80203d44:	fec79be3          	bne	a5,a2,80203d3a <sys_mmap+0xb0>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203d48:	54fd                	li	s1,-1
    80203d4a:	a8bd                	j	80203dc8 <sys_mmap+0x13e>
    80203d4c:	f44e                	sd	s3,40(sp)
      v = &p->vmas[i];
    80203d4e:	00179993          	slli	s3,a5,0x1
    80203d52:	99be                	add	s3,s3,a5
    80203d54:	0992                	slli	s3,s3,0x4
    80203d56:	17898993          	addi	s3,s3,376
    80203d5a:	99ca                	add	s3,s3,s2
  if (v == 0)
    80203d5c:	06098f63          	beqz	s3,80203dda <sys_mmap+0x150>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203d60:	854a                	mv	a0,s2
    80203d62:	ffffe097          	auipc	ra,0xffffe
    80203d66:	c7c080e7          	jalr	-900(ra) # 802019de <mmap_find_addr>
    80203d6a:	84aa                	mv	s1,a0
  if (va == 0)
    80203d6c:	c935                	beqz	a0,80203de0 <sys_mmap+0x156>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203d6e:	fb842703          	lw	a4,-72(s0)
    80203d72:	02077793          	andi	a5,a4,32
    80203d76:	efb5                	bnez	a5,80203df2 <sys_mmap+0x168>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203d78:	fb442783          	lw	a5,-76(s0)
    80203d7c:	0007861b          	sext.w	a2,a5
    80203d80:	46bd                	li	a3,15
    80203d82:	06c6e263          	bltu	a3,a2,80203de6 <sys_mmap+0x15c>
    80203d86:	07e9                	addi	a5,a5,26
    80203d88:	078e                	slli	a5,a5,0x3
    80203d8a:	00f90533          	add	a0,s2,a5
    80203d8e:	6508                	ld	a0,8(a0)
    80203d90:	cd31                	beqz	a0,80203dec <sys_mmap+0x162>
      return -1;
  }

  v->start = va;
    80203d92:	0099b423          	sd	s1,8(s3)
  v->end   = va + len;
    80203d96:	fc043783          	ld	a5,-64(s0)
    80203d9a:	97a6                	add	a5,a5,s1
    80203d9c:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203da0:	fbc42783          	lw	a5,-68(s0)
    80203da4:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203da8:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203dac:	fb042783          	lw	a5,-80(s0)
    80203db0:	02f9b423          	sd	a5,40(s3)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203db4:	00000097          	auipc	ra,0x0
    80203db8:	6e8080e7          	jalr	1768(ra) # 8020449c <filedup>
    80203dbc:	02a9b023          	sd	a0,32(s3)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203dc0:	4785                	li	a5,1
    80203dc2:	00f9a023          	sw	a5,0(s3)

  return va;                   // 返回映射的起始地址
    80203dc6:	79a2                	ld	s3,40(sp)
}
    80203dc8:	8526                	mv	a0,s1
    80203dca:	60a6                	ld	ra,72(sp)
    80203dcc:	6406                	ld	s0,64(sp)
    80203dce:	74e2                	ld	s1,56(sp)
    80203dd0:	7942                	ld	s2,48(sp)
    80203dd2:	6161                	addi	sp,sp,80
    80203dd4:	8082                	ret
    return -1;
    80203dd6:	54fd                	li	s1,-1
    80203dd8:	bfc5                	j	80203dc8 <sys_mmap+0x13e>
    return -1;               // VMA 槽已满
    80203dda:	54fd                	li	s1,-1
    80203ddc:	79a2                	ld	s3,40(sp)
    80203dde:	b7ed                	j	80203dc8 <sys_mmap+0x13e>
    return -1;
    80203de0:	54fd                	li	s1,-1
    80203de2:	79a2                	ld	s3,40(sp)
    80203de4:	b7d5                	j	80203dc8 <sys_mmap+0x13e>
      return -1;
    80203de6:	54fd                	li	s1,-1
    80203de8:	79a2                	ld	s3,40(sp)
    80203dea:	bff9                	j	80203dc8 <sys_mmap+0x13e>
    80203dec:	54fd                	li	s1,-1
    80203dee:	79a2                	ld	s3,40(sp)
    80203df0:	bfe1                	j	80203dc8 <sys_mmap+0x13e>
  v->start = va;
    80203df2:	00a9b423          	sd	a0,8(s3)
  v->end   = va + len;
    80203df6:	fc043783          	ld	a5,-64(s0)
    80203dfa:	97aa                	add	a5,a5,a0
    80203dfc:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203e00:	fbc42783          	lw	a5,-68(s0)
    80203e04:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203e08:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203e0c:	fb042783          	lw	a5,-80(s0)
    80203e10:	02f9b423          	sd	a5,40(s3)
    80203e14:	4501                	li	a0,0
    80203e16:	b75d                	j	80203dbc <sys_mmap+0x132>

0000000080203e18 <sys_munmap>:

uint64
sys_munmap(void)
{
    80203e18:	7139                	addi	sp,sp,-64
    80203e1a:	fc06                	sd	ra,56(sp)
    80203e1c:	f822                	sd	s0,48(sp)
    80203e1e:	f04a                	sd	s2,32(sp)
    80203e20:	ec4e                	sd	s3,24(sp)
    80203e22:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203e24:	ffffe097          	auipc	ra,0xffffe
    80203e28:	df8080e7          	jalr	-520(ra) # 80201c1c <myproc>
    80203e2c:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203e2e:	fc840593          	addi	a1,s0,-56
    80203e32:	4501                	li	a0,0
    80203e34:	fffff097          	auipc	ra,0xfffff
    80203e38:	5d4080e7          	jalr	1492(ra) # 80203408 <argaddr>
    return -1;
    80203e3c:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203e3e:	0c054e63          	bltz	a0,80203f1a <sys_munmap+0x102>
    80203e42:	fc440593          	addi	a1,s0,-60
    80203e46:	4505                	li	a0,1
    80203e48:	fffff097          	auipc	ra,0xfffff
    80203e4c:	55e080e7          	jalr	1374(ra) # 802033a6 <argint>
    80203e50:	0c054c63          	bltz	a0,80203f28 <sys_munmap+0x110>

  if (addr % PGSIZE != 0)
    80203e54:	fc843503          	ld	a0,-56(s0)
    80203e58:	03451793          	slli	a5,a0,0x34
    80203e5c:	0347d993          	srli	s3,a5,0x34
    80203e60:	e7f1                	bnez	a5,80203f2c <sys_munmap+0x114>
    return -1;
  len = PGROUNDUP(len);
    80203e62:	fc442783          	lw	a5,-60(s0)
    80203e66:	6685                	lui	a3,0x1
    80203e68:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203e6a:	9ebd                	addw	a3,a3,a5
    80203e6c:	77fd                	lui	a5,0xfffff
    80203e6e:	8efd                	and	a3,a3,a5
    80203e70:	2681                	sext.w	a3,a3
    80203e72:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203e76:	c2d5                	beqz	a3,80203f1a <sys_munmap+0x102>
    80203e78:	f426                	sd	s1,40(sp)
    80203e7a:	17890793          	addi	a5,s2,376
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203e7e:	4481                	li	s1,0
    80203e80:	45c1                	li	a1,16
    80203e82:	a031                	j	80203e8e <sys_munmap+0x76>
    80203e84:	2485                	addiw	s1,s1,1
    80203e86:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    80203e8a:	08b48663          	beq	s1,a1,80203f16 <sys_munmap+0xfe>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203e8e:	4398                	lw	a4,0(a5)
    80203e90:	db75                	beqz	a4,80203e84 <sys_munmap+0x6c>
    80203e92:	6798                	ld	a4,8(a5)
    80203e94:	fee518e3          	bne	a0,a4,80203e84 <sys_munmap+0x6c>
    80203e98:	6b90                	ld	a2,16(a5)
    80203e9a:	40e60733          	sub	a4,a2,a4
    80203e9e:	fed713e3          	bne	a4,a3,80203e84 <sys_munmap+0x6c>
    80203ea2:	e852                	sd	s4,16(sp)
    struct vma *v = &p->vmas[i];
    80203ea4:	00149a13          	slli	s4,s1,0x1
    80203ea8:	009a05b3          	add	a1,s4,s1
    80203eac:	0592                	slli	a1,a1,0x4
    80203eae:	17858593          	addi	a1,a1,376 # 1178 <_entry-0x801fee88>
      vma_writeback(p, v);    // 写回共享映射
    80203eb2:	95ca                	add	a1,a1,s2
    80203eb4:	854a                	mv	a0,s2
    80203eb6:	ffffe097          	auipc	ra,0xffffe
    80203eba:	9ee080e7          	jalr	-1554(ra) # 802018a4 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203ebe:	9a26                	add	s4,s4,s1
    80203ec0:	0a12                	slli	s4,s4,0x4
    80203ec2:	9a4a                	add	s4,s4,s2
    80203ec4:	194a2683          	lw	a3,404(s4)
    80203ec8:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203ecc:	fc442783          	lw	a5,-60(s0)
    80203ed0:	41f7d61b          	sraiw	a2,a5,0x1f
    80203ed4:	0146561b          	srliw	a2,a2,0x14
    80203ed8:	9e3d                	addw	a2,a2,a5
    80203eda:	8a85                	andi	a3,a3,1
    80203edc:	40c6561b          	sraiw	a2,a2,0xc
    80203ee0:	fc843583          	ld	a1,-56(s0)
    80203ee4:	05093503          	ld	a0,80(s2)
    80203ee8:	ffffd097          	auipc	ra,0xffffd
    80203eec:	f5a080e7          	jalr	-166(ra) # 80200e42 <vmunmap>

      if (v->vm_file) {
    80203ef0:	198a3503          	ld	a0,408(s4)
    80203ef4:	c519                	beqz	a0,80203f02 <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203ef6:	00000097          	auipc	ra,0x0
    80203efa:	5f8080e7          	jalr	1528(ra) # 802044ee <fileclose>
        v->vm_file = 0;
    80203efe:	180a3c23          	sd	zero,408(s4)
      }
      v->valid = 0;
    80203f02:	00149793          	slli	a5,s1,0x1
    80203f06:	97a6                	add	a5,a5,s1
    80203f08:	0792                	slli	a5,a5,0x4
    80203f0a:	993e                	add	s2,s2,a5
    80203f0c:	16092c23          	sw	zero,376(s2)
      return 0;
    80203f10:	74a2                	ld	s1,40(sp)
    80203f12:	6a42                	ld	s4,16(sp)
    80203f14:	a019                	j	80203f1a <sys_munmap+0x102>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203f16:	59fd                	li	s3,-1
    80203f18:	74a2                	ld	s1,40(sp)
}
    80203f1a:	854e                	mv	a0,s3
    80203f1c:	70e2                	ld	ra,56(sp)
    80203f1e:	7442                	ld	s0,48(sp)
    80203f20:	7902                	ld	s2,32(sp)
    80203f22:	69e2                	ld	s3,24(sp)
    80203f24:	6121                	addi	sp,sp,64
    80203f26:	8082                	ret
    return -1;
    80203f28:	59fd                	li	s3,-1
    80203f2a:	bfc5                	j	80203f1a <sys_munmap+0x102>
    return -1;
    80203f2c:	59fd                	li	s3,-1
    80203f2e:	b7f5                	j	80203f1a <sys_munmap+0x102>

0000000080203f30 <sys_set_priority>:
#endif

#if defined(SCHEDULER_PRIORITY) || defined(SCHEDULER_MLFQ)
uint64
sys_set_priority(void)
{
    80203f30:	7179                	addi	sp,sp,-48
    80203f32:	f406                	sd	ra,40(sp)
    80203f34:	f022                	sd	s0,32(sp)
    80203f36:	1800                	addi	s0,sp,48
  int priority;
  if(argint(0, &priority) < 0)
    80203f38:	fdc40593          	addi	a1,s0,-36
    80203f3c:	4501                	li	a0,0
    80203f3e:	fffff097          	auipc	ra,0xfffff
    80203f42:	468080e7          	jalr	1128(ra) # 802033a6 <argint>
    return -1;
    80203f46:	57fd                	li	a5,-1
  if(argint(0, &priority) < 0)
    80203f48:	04054063          	bltz	a0,80203f88 <sys_set_priority+0x58>
    80203f4c:	ec26                	sd	s1,24(sp)
  struct proc *p = myproc();
    80203f4e:	ffffe097          	auipc	ra,0xffffe
    80203f52:	cce080e7          	jalr	-818(ra) # 80201c1c <myproc>
    80203f56:	84aa                	mv	s1,a0
#ifdef SCHEDULER_PRIORITY
  if(priority < 0)
    80203f58:	fdc42703          	lw	a4,-36(s0)
    return -1;
    80203f5c:	57fd                	li	a5,-1
  if(priority < 0)
    80203f5e:	02074a63          	bltz	a4,80203f92 <sys_set_priority+0x62>
  acquire(&p->lock);
    80203f62:	ffffc097          	auipc	ra,0xffffc
    80203f66:	78c080e7          	jalr	1932(ra) # 802006ee <acquire>
  p->priority = priority;
    80203f6a:	fdc42783          	lw	a5,-36(s0)
    80203f6e:	16f4aa23          	sw	a5,372(s1)
  release(&p->lock);
    80203f72:	8526                	mv	a0,s1
    80203f74:	ffffc097          	auipc	ra,0xffffc
    80203f78:	7ce080e7          	jalr	1998(ra) # 80200742 <release>
  p->eval_ticks = 0;
  p->cpu_ticks = 0;
  p->sleep_ticks = 0;
  release(&p->lock);
#endif
  yield();
    80203f7c:	ffffe097          	auipc	ra,0xffffe
    80203f80:	5dc080e7          	jalr	1500(ra) # 80202558 <yield>
  return 0;
    80203f84:	4781                	li	a5,0
    80203f86:	64e2                	ld	s1,24(sp)
}
    80203f88:	853e                	mv	a0,a5
    80203f8a:	70a2                	ld	ra,40(sp)
    80203f8c:	7402                	ld	s0,32(sp)
    80203f8e:	6145                	addi	sp,sp,48
    80203f90:	8082                	ret
    80203f92:	64e2                	ld	s1,24(sp)
    80203f94:	bfd5                	j	80203f88 <sys_set_priority+0x58>

0000000080203f96 <sys_get_priority>:

uint64
sys_get_priority(void)
{
    80203f96:	1101                	addi	sp,sp,-32
    80203f98:	ec06                	sd	ra,24(sp)
    80203f9a:	e822                	sd	s0,16(sp)
    80203f9c:	e426                	sd	s1,8(sp)
    80203f9e:	e04a                	sd	s2,0(sp)
    80203fa0:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80203fa2:	ffffe097          	auipc	ra,0xffffe
    80203fa6:	c7a080e7          	jalr	-902(ra) # 80201c1c <myproc>
    80203faa:	84aa                	mv	s1,a0
  acquire(&p->lock);
    80203fac:	ffffc097          	auipc	ra,0xffffc
    80203fb0:	742080e7          	jalr	1858(ra) # 802006ee <acquire>
  int priority = p->priority;
    80203fb4:	1744a903          	lw	s2,372(s1)
  release(&p->lock);
    80203fb8:	8526                	mv	a0,s1
    80203fba:	ffffc097          	auipc	ra,0xffffc
    80203fbe:	788080e7          	jalr	1928(ra) # 80200742 <release>
  return priority;
}
    80203fc2:	854a                	mv	a0,s2
    80203fc4:	60e2                	ld	ra,24(sp)
    80203fc6:	6442                	ld	s0,16(sp)
    80203fc8:	64a2                	ld	s1,8(sp)
    80203fca:	6902                	ld	s2,0(sp)
    80203fcc:	6105                	addi	sp,sp,32
    80203fce:	8082                	ret

0000000080203fd0 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203fd0:	7139                	addi	sp,sp,-64
    80203fd2:	fc06                	sd	ra,56(sp)
    80203fd4:	f822                	sd	s0,48(sp)
    80203fd6:	f426                	sd	s1,40(sp)
    80203fd8:	f04a                	sd	s2,32(sp)
    80203fda:	ec4e                	sd	s3,24(sp)
    80203fdc:	e852                	sd	s4,16(sp)
    80203fde:	e456                	sd	s5,8(sp)
    80203fe0:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203fe2:	00007597          	auipc	a1,0x7
    80203fe6:	bf658593          	addi	a1,a1,-1034 # 8020abd8 <etext+0xbd8>
    80203fea:	00024517          	auipc	a0,0x24
    80203fee:	10650513          	addi	a0,a0,262 # 802280f0 <bcache>
    80203ff2:	ffffc097          	auipc	ra,0xffffc
    80203ff6:	6b8080e7          	jalr	1720(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203ffa:	00028797          	auipc	a5,0x28
    80203ffe:	0f678793          	addi	a5,a5,246 # 8022c0f0 <bcache+0x4000>
    80204002:	00028717          	auipc	a4,0x28
    80204006:	75670713          	addi	a4,a4,1878 # 8022c758 <bcache+0x4668>
    8020400a:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    8020400e:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80204012:	00024497          	auipc	s1,0x24
    80204016:	0f648493          	addi	s1,s1,246 # 80228108 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    8020401a:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    8020401c:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    8020401e:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80204020:	00007a97          	auipc	s5,0x7
    80204024:	bc0a8a93          	addi	s5,s5,-1088 # 8020abe0 <etext+0xbe0>
    b->refcnt = 0;
    80204028:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    8020402c:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80204030:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80204034:	6b893783          	ld	a5,1720(s2)
    80204038:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    8020403a:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    8020403e:	85d6                	mv	a1,s5
    80204040:	01048513          	addi	a0,s1,16
    80204044:	00000097          	auipc	ra,0x0
    80204048:	26c080e7          	jalr	620(ra) # 802042b0 <initsleeplock>
    bcache.head.next->prev = b;
    8020404c:	6b893783          	ld	a5,1720(s2)
    80204050:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80204052:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80204056:	25848493          	addi	s1,s1,600
    8020405a:	fd3497e3          	bne	s1,s3,80204028 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    8020405e:	70e2                	ld	ra,56(sp)
    80204060:	7442                	ld	s0,48(sp)
    80204062:	74a2                	ld	s1,40(sp)
    80204064:	7902                	ld	s2,32(sp)
    80204066:	69e2                	ld	s3,24(sp)
    80204068:	6a42                	ld	s4,16(sp)
    8020406a:	6aa2                	ld	s5,8(sp)
    8020406c:	6121                	addi	sp,sp,64
    8020406e:	8082                	ret

0000000080204070 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80204070:	7179                	addi	sp,sp,-48
    80204072:	f406                	sd	ra,40(sp)
    80204074:	f022                	sd	s0,32(sp)
    80204076:	ec26                	sd	s1,24(sp)
    80204078:	e84a                	sd	s2,16(sp)
    8020407a:	e44e                	sd	s3,8(sp)
    8020407c:	1800                	addi	s0,sp,48
    8020407e:	892a                	mv	s2,a0
    80204080:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80204082:	00024517          	auipc	a0,0x24
    80204086:	06e50513          	addi	a0,a0,110 # 802280f0 <bcache>
    8020408a:	ffffc097          	auipc	ra,0xffffc
    8020408e:	664080e7          	jalr	1636(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80204092:	00028497          	auipc	s1,0x28
    80204096:	7164b483          	ld	s1,1814(s1) # 8022c7a8 <bcache+0x46b8>
    8020409a:	00028797          	auipc	a5,0x28
    8020409e:	6be78793          	addi	a5,a5,1726 # 8022c758 <bcache+0x4668>
    802040a2:	02f48f63          	beq	s1,a5,802040e0 <bread+0x70>
    802040a6:	873e                	mv	a4,a5
    802040a8:	a021                	j	802040b0 <bread+0x40>
    802040aa:	68a4                	ld	s1,80(s1)
    802040ac:	02e48a63          	beq	s1,a4,802040e0 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    802040b0:	449c                	lw	a5,8(s1)
    802040b2:	ff279ce3          	bne	a5,s2,802040aa <bread+0x3a>
    802040b6:	44dc                	lw	a5,12(s1)
    802040b8:	ff3799e3          	bne	a5,s3,802040aa <bread+0x3a>
      b->refcnt++;
    802040bc:	40bc                	lw	a5,64(s1)
    802040be:	2785                	addiw	a5,a5,1
    802040c0:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    802040c2:	00024517          	auipc	a0,0x24
    802040c6:	02e50513          	addi	a0,a0,46 # 802280f0 <bcache>
    802040ca:	ffffc097          	auipc	ra,0xffffc
    802040ce:	678080e7          	jalr	1656(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    802040d2:	01048513          	addi	a0,s1,16
    802040d6:	00000097          	auipc	ra,0x0
    802040da:	214080e7          	jalr	532(ra) # 802042ea <acquiresleep>
      return b;
    802040de:	a8b9                	j	8020413c <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    802040e0:	00028497          	auipc	s1,0x28
    802040e4:	6c04b483          	ld	s1,1728(s1) # 8022c7a0 <bcache+0x46b0>
    802040e8:	00028797          	auipc	a5,0x28
    802040ec:	67078793          	addi	a5,a5,1648 # 8022c758 <bcache+0x4668>
    802040f0:	00f48863          	beq	s1,a5,80204100 <bread+0x90>
    802040f4:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    802040f6:	40bc                	lw	a5,64(s1)
    802040f8:	cf81                	beqz	a5,80204110 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    802040fa:	64a4                	ld	s1,72(s1)
    802040fc:	fee49de3          	bne	s1,a4,802040f6 <bread+0x86>
  panic("bget: no buffers");
    80204100:	00007517          	auipc	a0,0x7
    80204104:	ae850513          	addi	a0,a0,-1304 # 8020abe8 <etext+0xbe8>
    80204108:	ffffc097          	auipc	ra,0xffffc
    8020410c:	03c080e7          	jalr	60(ra) # 80200144 <panic>
      b->dev = dev;
    80204110:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80204114:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80204118:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    8020411c:	4785                	li	a5,1
    8020411e:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80204120:	00024517          	auipc	a0,0x24
    80204124:	fd050513          	addi	a0,a0,-48 # 802280f0 <bcache>
    80204128:	ffffc097          	auipc	ra,0xffffc
    8020412c:	61a080e7          	jalr	1562(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80204130:	01048513          	addi	a0,s1,16
    80204134:	00000097          	auipc	ra,0x0
    80204138:	1b6080e7          	jalr	438(ra) # 802042ea <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    8020413c:	409c                	lw	a5,0(s1)
    8020413e:	cb89                	beqz	a5,80204150 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80204140:	8526                	mv	a0,s1
    80204142:	70a2                	ld	ra,40(sp)
    80204144:	7402                	ld	s0,32(sp)
    80204146:	64e2                	ld	s1,24(sp)
    80204148:	6942                	ld	s2,16(sp)
    8020414a:	69a2                	ld	s3,8(sp)
    8020414c:	6145                	addi	sp,sp,48
    8020414e:	8082                	ret
    disk_read(b);
    80204150:	8526                	mv	a0,s1
    80204152:	00002097          	auipc	ra,0x2
    80204156:	5e0080e7          	jalr	1504(ra) # 80206732 <disk_read>
    b->valid = 1;
    8020415a:	4785                	li	a5,1
    8020415c:	c09c                	sw	a5,0(s1)
  return b;
    8020415e:	b7cd                	j	80204140 <bread+0xd0>

0000000080204160 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80204160:	1101                	addi	sp,sp,-32
    80204162:	ec06                	sd	ra,24(sp)
    80204164:	e822                	sd	s0,16(sp)
    80204166:	e426                	sd	s1,8(sp)
    80204168:	1000                	addi	s0,sp,32
    8020416a:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    8020416c:	0541                	addi	a0,a0,16
    8020416e:	00000097          	auipc	ra,0x0
    80204172:	216080e7          	jalr	534(ra) # 80204384 <holdingsleep>
    80204176:	c919                	beqz	a0,8020418c <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    80204178:	8526                	mv	a0,s1
    8020417a:	00002097          	auipc	ra,0x2
    8020417e:	5d2080e7          	jalr	1490(ra) # 8020674c <disk_write>
}
    80204182:	60e2                	ld	ra,24(sp)
    80204184:	6442                	ld	s0,16(sp)
    80204186:	64a2                	ld	s1,8(sp)
    80204188:	6105                	addi	sp,sp,32
    8020418a:	8082                	ret
    panic("bwrite");
    8020418c:	00007517          	auipc	a0,0x7
    80204190:	a7450513          	addi	a0,a0,-1420 # 8020ac00 <etext+0xc00>
    80204194:	ffffc097          	auipc	ra,0xffffc
    80204198:	fb0080e7          	jalr	-80(ra) # 80200144 <panic>

000000008020419c <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    8020419c:	1101                	addi	sp,sp,-32
    8020419e:	ec06                	sd	ra,24(sp)
    802041a0:	e822                	sd	s0,16(sp)
    802041a2:	e426                	sd	s1,8(sp)
    802041a4:	e04a                	sd	s2,0(sp)
    802041a6:	1000                	addi	s0,sp,32
    802041a8:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802041aa:	01050913          	addi	s2,a0,16
    802041ae:	854a                	mv	a0,s2
    802041b0:	00000097          	auipc	ra,0x0
    802041b4:	1d4080e7          	jalr	468(ra) # 80204384 <holdingsleep>
    802041b8:	c925                	beqz	a0,80204228 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802041ba:	854a                	mv	a0,s2
    802041bc:	00000097          	auipc	ra,0x0
    802041c0:	184080e7          	jalr	388(ra) # 80204340 <releasesleep>

  acquire(&bcache.lock);
    802041c4:	00024517          	auipc	a0,0x24
    802041c8:	f2c50513          	addi	a0,a0,-212 # 802280f0 <bcache>
    802041cc:	ffffc097          	auipc	ra,0xffffc
    802041d0:	522080e7          	jalr	1314(ra) # 802006ee <acquire>
  b->refcnt--;
    802041d4:	40bc                	lw	a5,64(s1)
    802041d6:	37fd                	addiw	a5,a5,-1
    802041d8:	0007871b          	sext.w	a4,a5
    802041dc:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    802041de:	e71d                	bnez	a4,8020420c <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    802041e0:	68b8                	ld	a4,80(s1)
    802041e2:	64bc                	ld	a5,72(s1)
    802041e4:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    802041e6:	68b8                	ld	a4,80(s1)
    802041e8:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    802041ea:	00028797          	auipc	a5,0x28
    802041ee:	f0678793          	addi	a5,a5,-250 # 8022c0f0 <bcache+0x4000>
    802041f2:	6b87b703          	ld	a4,1720(a5)
    802041f6:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    802041f8:	00028717          	auipc	a4,0x28
    802041fc:	56070713          	addi	a4,a4,1376 # 8022c758 <bcache+0x4668>
    80204200:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80204202:	6b87b703          	ld	a4,1720(a5)
    80204206:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80204208:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    8020420c:	00024517          	auipc	a0,0x24
    80204210:	ee450513          	addi	a0,a0,-284 # 802280f0 <bcache>
    80204214:	ffffc097          	auipc	ra,0xffffc
    80204218:	52e080e7          	jalr	1326(ra) # 80200742 <release>
}
    8020421c:	60e2                	ld	ra,24(sp)
    8020421e:	6442                	ld	s0,16(sp)
    80204220:	64a2                	ld	s1,8(sp)
    80204222:	6902                	ld	s2,0(sp)
    80204224:	6105                	addi	sp,sp,32
    80204226:	8082                	ret
    panic("brelse");
    80204228:	00007517          	auipc	a0,0x7
    8020422c:	9e050513          	addi	a0,a0,-1568 # 8020ac08 <etext+0xc08>
    80204230:	ffffc097          	auipc	ra,0xffffc
    80204234:	f14080e7          	jalr	-236(ra) # 80200144 <panic>

0000000080204238 <bpin>:

void
bpin(struct buf *b) {
    80204238:	1101                	addi	sp,sp,-32
    8020423a:	ec06                	sd	ra,24(sp)
    8020423c:	e822                	sd	s0,16(sp)
    8020423e:	e426                	sd	s1,8(sp)
    80204240:	1000                	addi	s0,sp,32
    80204242:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80204244:	00024517          	auipc	a0,0x24
    80204248:	eac50513          	addi	a0,a0,-340 # 802280f0 <bcache>
    8020424c:	ffffc097          	auipc	ra,0xffffc
    80204250:	4a2080e7          	jalr	1186(ra) # 802006ee <acquire>
  b->refcnt++;
    80204254:	40bc                	lw	a5,64(s1)
    80204256:	2785                	addiw	a5,a5,1
    80204258:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    8020425a:	00024517          	auipc	a0,0x24
    8020425e:	e9650513          	addi	a0,a0,-362 # 802280f0 <bcache>
    80204262:	ffffc097          	auipc	ra,0xffffc
    80204266:	4e0080e7          	jalr	1248(ra) # 80200742 <release>
}
    8020426a:	60e2                	ld	ra,24(sp)
    8020426c:	6442                	ld	s0,16(sp)
    8020426e:	64a2                	ld	s1,8(sp)
    80204270:	6105                	addi	sp,sp,32
    80204272:	8082                	ret

0000000080204274 <bunpin>:

void
bunpin(struct buf *b) {
    80204274:	1101                	addi	sp,sp,-32
    80204276:	ec06                	sd	ra,24(sp)
    80204278:	e822                	sd	s0,16(sp)
    8020427a:	e426                	sd	s1,8(sp)
    8020427c:	1000                	addi	s0,sp,32
    8020427e:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80204280:	00024517          	auipc	a0,0x24
    80204284:	e7050513          	addi	a0,a0,-400 # 802280f0 <bcache>
    80204288:	ffffc097          	auipc	ra,0xffffc
    8020428c:	466080e7          	jalr	1126(ra) # 802006ee <acquire>
  b->refcnt--;
    80204290:	40bc                	lw	a5,64(s1)
    80204292:	37fd                	addiw	a5,a5,-1
    80204294:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80204296:	00024517          	auipc	a0,0x24
    8020429a:	e5a50513          	addi	a0,a0,-422 # 802280f0 <bcache>
    8020429e:	ffffc097          	auipc	ra,0xffffc
    802042a2:	4a4080e7          	jalr	1188(ra) # 80200742 <release>
}
    802042a6:	60e2                	ld	ra,24(sp)
    802042a8:	6442                	ld	s0,16(sp)
    802042aa:	64a2                	ld	s1,8(sp)
    802042ac:	6105                	addi	sp,sp,32
    802042ae:	8082                	ret

00000000802042b0 <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802042b0:	1101                	addi	sp,sp,-32
    802042b2:	ec06                	sd	ra,24(sp)
    802042b4:	e822                	sd	s0,16(sp)
    802042b6:	e426                	sd	s1,8(sp)
    802042b8:	e04a                	sd	s2,0(sp)
    802042ba:	1000                	addi	s0,sp,32
    802042bc:	84aa                	mv	s1,a0
    802042be:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    802042c0:	00007597          	auipc	a1,0x7
    802042c4:	95058593          	addi	a1,a1,-1712 # 8020ac10 <etext+0xc10>
    802042c8:	0521                	addi	a0,a0,8
    802042ca:	ffffc097          	auipc	ra,0xffffc
    802042ce:	3e0080e7          	jalr	992(ra) # 802006aa <initlock>
  lk->name = name;
    802042d2:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    802042d6:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802042da:	0204a423          	sw	zero,40(s1)
}
    802042de:	60e2                	ld	ra,24(sp)
    802042e0:	6442                	ld	s0,16(sp)
    802042e2:	64a2                	ld	s1,8(sp)
    802042e4:	6902                	ld	s2,0(sp)
    802042e6:	6105                	addi	sp,sp,32
    802042e8:	8082                	ret

00000000802042ea <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    802042ea:	1101                	addi	sp,sp,-32
    802042ec:	ec06                	sd	ra,24(sp)
    802042ee:	e822                	sd	s0,16(sp)
    802042f0:	e426                	sd	s1,8(sp)
    802042f2:	e04a                	sd	s2,0(sp)
    802042f4:	1000                	addi	s0,sp,32
    802042f6:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802042f8:	00850913          	addi	s2,a0,8
    802042fc:	854a                	mv	a0,s2
    802042fe:	ffffc097          	auipc	ra,0xffffc
    80204302:	3f0080e7          	jalr	1008(ra) # 802006ee <acquire>
  while (lk->locked) {
    80204306:	409c                	lw	a5,0(s1)
    80204308:	cb89                	beqz	a5,8020431a <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    8020430a:	85ca                	mv	a1,s2
    8020430c:	8526                	mv	a0,s1
    8020430e:	ffffe097          	auipc	ra,0xffffe
    80204312:	286080e7          	jalr	646(ra) # 80202594 <sleep>
  while (lk->locked) {
    80204316:	409c                	lw	a5,0(s1)
    80204318:	fbed                	bnez	a5,8020430a <acquiresleep+0x20>
  }
  lk->locked = 1;
    8020431a:	4785                	li	a5,1
    8020431c:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    8020431e:	ffffe097          	auipc	ra,0xffffe
    80204322:	8fe080e7          	jalr	-1794(ra) # 80201c1c <myproc>
    80204326:	5d1c                	lw	a5,56(a0)
    80204328:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    8020432a:	854a                	mv	a0,s2
    8020432c:	ffffc097          	auipc	ra,0xffffc
    80204330:	416080e7          	jalr	1046(ra) # 80200742 <release>
}
    80204334:	60e2                	ld	ra,24(sp)
    80204336:	6442                	ld	s0,16(sp)
    80204338:	64a2                	ld	s1,8(sp)
    8020433a:	6902                	ld	s2,0(sp)
    8020433c:	6105                	addi	sp,sp,32
    8020433e:	8082                	ret

0000000080204340 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80204340:	1101                	addi	sp,sp,-32
    80204342:	ec06                	sd	ra,24(sp)
    80204344:	e822                	sd	s0,16(sp)
    80204346:	e426                	sd	s1,8(sp)
    80204348:	e04a                	sd	s2,0(sp)
    8020434a:	1000                	addi	s0,sp,32
    8020434c:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    8020434e:	00850913          	addi	s2,a0,8
    80204352:	854a                	mv	a0,s2
    80204354:	ffffc097          	auipc	ra,0xffffc
    80204358:	39a080e7          	jalr	922(ra) # 802006ee <acquire>
  lk->locked = 0;
    8020435c:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80204360:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80204364:	8526                	mv	a0,s1
    80204366:	ffffe097          	auipc	ra,0xffffe
    8020436a:	3aa080e7          	jalr	938(ra) # 80202710 <wakeup>
  release(&lk->lk);
    8020436e:	854a                	mv	a0,s2
    80204370:	ffffc097          	auipc	ra,0xffffc
    80204374:	3d2080e7          	jalr	978(ra) # 80200742 <release>
}
    80204378:	60e2                	ld	ra,24(sp)
    8020437a:	6442                	ld	s0,16(sp)
    8020437c:	64a2                	ld	s1,8(sp)
    8020437e:	6902                	ld	s2,0(sp)
    80204380:	6105                	addi	sp,sp,32
    80204382:	8082                	ret

0000000080204384 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80204384:	7179                	addi	sp,sp,-48
    80204386:	f406                	sd	ra,40(sp)
    80204388:	f022                	sd	s0,32(sp)
    8020438a:	ec26                	sd	s1,24(sp)
    8020438c:	e84a                	sd	s2,16(sp)
    8020438e:	1800                	addi	s0,sp,48
    80204390:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80204392:	00850913          	addi	s2,a0,8
    80204396:	854a                	mv	a0,s2
    80204398:	ffffc097          	auipc	ra,0xffffc
    8020439c:	356080e7          	jalr	854(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    802043a0:	409c                	lw	a5,0(s1)
    802043a2:	ef91                	bnez	a5,802043be <holdingsleep+0x3a>
    802043a4:	4481                	li	s1,0
  release(&lk->lk);
    802043a6:	854a                	mv	a0,s2
    802043a8:	ffffc097          	auipc	ra,0xffffc
    802043ac:	39a080e7          	jalr	922(ra) # 80200742 <release>
  return r;
}
    802043b0:	8526                	mv	a0,s1
    802043b2:	70a2                	ld	ra,40(sp)
    802043b4:	7402                	ld	s0,32(sp)
    802043b6:	64e2                	ld	s1,24(sp)
    802043b8:	6942                	ld	s2,16(sp)
    802043ba:	6145                	addi	sp,sp,48
    802043bc:	8082                	ret
    802043be:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    802043c0:	0284a983          	lw	s3,40(s1)
    802043c4:	ffffe097          	auipc	ra,0xffffe
    802043c8:	858080e7          	jalr	-1960(ra) # 80201c1c <myproc>
    802043cc:	5d04                	lw	s1,56(a0)
    802043ce:	413484b3          	sub	s1,s1,s3
    802043d2:	0014b493          	seqz	s1,s1
    802043d6:	69a2                	ld	s3,8(sp)
    802043d8:	b7f9                	j	802043a6 <holdingsleep+0x22>

00000000802043da <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    802043da:	1101                	addi	sp,sp,-32
    802043dc:	ec06                	sd	ra,24(sp)
    802043de:	e822                	sd	s0,16(sp)
    802043e0:	e426                	sd	s1,8(sp)
    802043e2:	e04a                	sd	s2,0(sp)
    802043e4:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    802043e6:	00007597          	auipc	a1,0x7
    802043ea:	83a58593          	addi	a1,a1,-1990 # 8020ac20 <etext+0xc20>
    802043ee:	00028517          	auipc	a0,0x28
    802043f2:	66250513          	addi	a0,a0,1634 # 8022ca50 <ftable>
    802043f6:	ffffc097          	auipc	ra,0xffffc
    802043fa:	2b4080e7          	jalr	692(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802043fe:	00028497          	auipc	s1,0x28
    80204402:	66a48493          	addi	s1,s1,1642 # 8022ca68 <ftable+0x18>
    80204406:	00029917          	auipc	s2,0x29
    8020440a:	60290913          	addi	s2,s2,1538 # 8022da08 <tickslock>
    memset(f, 0, sizeof(struct file));
    8020440e:	02800613          	li	a2,40
    80204412:	4581                	li	a1,0
    80204414:	8526                	mv	a0,s1
    80204416:	ffffc097          	auipc	ra,0xffffc
    8020441a:	374080e7          	jalr	884(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020441e:	02848493          	addi	s1,s1,40
    80204422:	ff2496e3          	bne	s1,s2,8020440e <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80204426:	60e2                	ld	ra,24(sp)
    80204428:	6442                	ld	s0,16(sp)
    8020442a:	64a2                	ld	s1,8(sp)
    8020442c:	6902                	ld	s2,0(sp)
    8020442e:	6105                	addi	sp,sp,32
    80204430:	8082                	ret

0000000080204432 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80204432:	1101                	addi	sp,sp,-32
    80204434:	ec06                	sd	ra,24(sp)
    80204436:	e822                	sd	s0,16(sp)
    80204438:	e426                	sd	s1,8(sp)
    8020443a:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    8020443c:	00028517          	auipc	a0,0x28
    80204440:	61450513          	addi	a0,a0,1556 # 8022ca50 <ftable>
    80204444:	ffffc097          	auipc	ra,0xffffc
    80204448:	2aa080e7          	jalr	682(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020444c:	00028497          	auipc	s1,0x28
    80204450:	61c48493          	addi	s1,s1,1564 # 8022ca68 <ftable+0x18>
    80204454:	00029717          	auipc	a4,0x29
    80204458:	5b470713          	addi	a4,a4,1460 # 8022da08 <tickslock>
    if(f->ref == 0){
    8020445c:	40dc                	lw	a5,4(s1)
    8020445e:	cf99                	beqz	a5,8020447c <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204460:	02848493          	addi	s1,s1,40
    80204464:	fee49ce3          	bne	s1,a4,8020445c <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80204468:	00028517          	auipc	a0,0x28
    8020446c:	5e850513          	addi	a0,a0,1512 # 8022ca50 <ftable>
    80204470:	ffffc097          	auipc	ra,0xffffc
    80204474:	2d2080e7          	jalr	722(ra) # 80200742 <release>
  return NULL;
    80204478:	4481                	li	s1,0
    8020447a:	a819                	j	80204490 <filealloc+0x5e>
      f->ref = 1;
    8020447c:	4785                	li	a5,1
    8020447e:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80204480:	00028517          	auipc	a0,0x28
    80204484:	5d050513          	addi	a0,a0,1488 # 8022ca50 <ftable>
    80204488:	ffffc097          	auipc	ra,0xffffc
    8020448c:	2ba080e7          	jalr	698(ra) # 80200742 <release>
}
    80204490:	8526                	mv	a0,s1
    80204492:	60e2                	ld	ra,24(sp)
    80204494:	6442                	ld	s0,16(sp)
    80204496:	64a2                	ld	s1,8(sp)
    80204498:	6105                	addi	sp,sp,32
    8020449a:	8082                	ret

000000008020449c <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    8020449c:	1101                	addi	sp,sp,-32
    8020449e:	ec06                	sd	ra,24(sp)
    802044a0:	e822                	sd	s0,16(sp)
    802044a2:	e426                	sd	s1,8(sp)
    802044a4:	1000                	addi	s0,sp,32
    802044a6:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    802044a8:	00028517          	auipc	a0,0x28
    802044ac:	5a850513          	addi	a0,a0,1448 # 8022ca50 <ftable>
    802044b0:	ffffc097          	auipc	ra,0xffffc
    802044b4:	23e080e7          	jalr	574(ra) # 802006ee <acquire>
  if(f->ref < 1)
    802044b8:	40dc                	lw	a5,4(s1)
    802044ba:	02f05263          	blez	a5,802044de <filedup+0x42>
    panic("filedup");
  f->ref++;
    802044be:	2785                	addiw	a5,a5,1
    802044c0:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    802044c2:	00028517          	auipc	a0,0x28
    802044c6:	58e50513          	addi	a0,a0,1422 # 8022ca50 <ftable>
    802044ca:	ffffc097          	auipc	ra,0xffffc
    802044ce:	278080e7          	jalr	632(ra) # 80200742 <release>
  return f;
}
    802044d2:	8526                	mv	a0,s1
    802044d4:	60e2                	ld	ra,24(sp)
    802044d6:	6442                	ld	s0,16(sp)
    802044d8:	64a2                	ld	s1,8(sp)
    802044da:	6105                	addi	sp,sp,32
    802044dc:	8082                	ret
    panic("filedup");
    802044de:	00006517          	auipc	a0,0x6
    802044e2:	74a50513          	addi	a0,a0,1866 # 8020ac28 <etext+0xc28>
    802044e6:	ffffc097          	auipc	ra,0xffffc
    802044ea:	c5e080e7          	jalr	-930(ra) # 80200144 <panic>

00000000802044ee <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    802044ee:	7139                	addi	sp,sp,-64
    802044f0:	fc06                	sd	ra,56(sp)
    802044f2:	f822                	sd	s0,48(sp)
    802044f4:	f426                	sd	s1,40(sp)
    802044f6:	0080                	addi	s0,sp,64
    802044f8:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    802044fa:	00028517          	auipc	a0,0x28
    802044fe:	55650513          	addi	a0,a0,1366 # 8022ca50 <ftable>
    80204502:	ffffc097          	auipc	ra,0xffffc
    80204506:	1ec080e7          	jalr	492(ra) # 802006ee <acquire>
  if(f->ref < 1)
    8020450a:	40dc                	lw	a5,4(s1)
    8020450c:	04f05b63          	blez	a5,80204562 <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80204510:	37fd                	addiw	a5,a5,-1
    80204512:	0007871b          	sext.w	a4,a5
    80204516:	c0dc                	sw	a5,4(s1)
    80204518:	06e04163          	bgtz	a4,8020457a <fileclose+0x8c>
    8020451c:	f04a                	sd	s2,32(sp)
    8020451e:	ec4e                	sd	s3,24(sp)
    80204520:	e852                	sd	s4,16(sp)
    80204522:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80204524:	0004a903          	lw	s2,0(s1)
    80204528:	0094ca03          	lbu	s4,9(s1)
    8020452c:	0104b983          	ld	s3,16(s1)
    80204530:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80204534:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80204538:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    8020453c:	00028517          	auipc	a0,0x28
    80204540:	51450513          	addi	a0,a0,1300 # 8022ca50 <ftable>
    80204544:	ffffc097          	auipc	ra,0xffffc
    80204548:	1fe080e7          	jalr	510(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    8020454c:	4785                	li	a5,1
    8020454e:	04f90363          	beq	s2,a5,80204594 <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80204552:	4789                	li	a5,2
    80204554:	04f90b63          	beq	s2,a5,802045aa <fileclose+0xbc>
    80204558:	7902                	ld	s2,32(sp)
    8020455a:	69e2                	ld	s3,24(sp)
    8020455c:	6a42                	ld	s4,16(sp)
    8020455e:	6aa2                	ld	s5,8(sp)
    80204560:	a02d                	j	8020458a <fileclose+0x9c>
    80204562:	f04a                	sd	s2,32(sp)
    80204564:	ec4e                	sd	s3,24(sp)
    80204566:	e852                	sd	s4,16(sp)
    80204568:	e456                	sd	s5,8(sp)
    panic("fileclose");
    8020456a:	00006517          	auipc	a0,0x6
    8020456e:	6c650513          	addi	a0,a0,1734 # 8020ac30 <etext+0xc30>
    80204572:	ffffc097          	auipc	ra,0xffffc
    80204576:	bd2080e7          	jalr	-1070(ra) # 80200144 <panic>
    release(&ftable.lock);
    8020457a:	00028517          	auipc	a0,0x28
    8020457e:	4d650513          	addi	a0,a0,1238 # 8022ca50 <ftable>
    80204582:	ffffc097          	auipc	ra,0xffffc
    80204586:	1c0080e7          	jalr	448(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    8020458a:	70e2                	ld	ra,56(sp)
    8020458c:	7442                	ld	s0,48(sp)
    8020458e:	74a2                	ld	s1,40(sp)
    80204590:	6121                	addi	sp,sp,64
    80204592:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80204594:	85d2                	mv	a1,s4
    80204596:	854e                	mv	a0,s3
    80204598:	00000097          	auipc	ra,0x0
    8020459c:	408080e7          	jalr	1032(ra) # 802049a0 <pipeclose>
    802045a0:	7902                	ld	s2,32(sp)
    802045a2:	69e2                	ld	s3,24(sp)
    802045a4:	6a42                	ld	s4,16(sp)
    802045a6:	6aa2                	ld	s5,8(sp)
    802045a8:	b7cd                	j	8020458a <fileclose+0x9c>
    eput(ff.ep);
    802045aa:	8556                	mv	a0,s5
    802045ac:	00003097          	auipc	ra,0x3
    802045b0:	418080e7          	jalr	1048(ra) # 802079c4 <eput>
    802045b4:	7902                	ld	s2,32(sp)
    802045b6:	69e2                	ld	s3,24(sp)
    802045b8:	6a42                	ld	s4,16(sp)
    802045ba:	6aa2                	ld	s5,8(sp)
    802045bc:	b7f9                	j	8020458a <fileclose+0x9c>

00000000802045be <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    802045be:	4118                	lw	a4,0(a0)
    802045c0:	4789                	li	a5,2
    802045c2:	04f71e63          	bne	a4,a5,8020461e <filestat+0x60>
{
    802045c6:	7171                	addi	sp,sp,-176
    802045c8:	f506                	sd	ra,168(sp)
    802045ca:	f122                	sd	s0,160(sp)
    802045cc:	ed26                	sd	s1,152(sp)
    802045ce:	e94a                	sd	s2,144(sp)
    802045d0:	e54e                	sd	s3,136(sp)
    802045d2:	1900                	addi	s0,sp,176
    802045d4:	84aa                	mv	s1,a0
    802045d6:	892e                	mv	s2,a1
    elock(f->ep);
    802045d8:	6d08                	ld	a0,24(a0)
    802045da:	00003097          	auipc	ra,0x3
    802045de:	366080e7          	jalr	870(ra) # 80207940 <elock>
    estat(f->ep, &st);
    802045e2:	f5840993          	addi	s3,s0,-168
    802045e6:	85ce                	mv	a1,s3
    802045e8:	6c88                	ld	a0,24(s1)
    802045ea:	00003097          	auipc	ra,0x3
    802045ee:	516080e7          	jalr	1302(ra) # 80207b00 <estat>
    eunlock(f->ep);
    802045f2:	6c88                	ld	a0,24(s1)
    802045f4:	00003097          	auipc	ra,0x3
    802045f8:	382080e7          	jalr	898(ra) # 80207976 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    802045fc:	07800613          	li	a2,120
    80204600:	85ce                	mv	a1,s3
    80204602:	854a                	mv	a0,s2
    80204604:	ffffd097          	auipc	ra,0xffffd
    80204608:	dca080e7          	jalr	-566(ra) # 802013ce <copyout2>
    8020460c:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204610:	70aa                	ld	ra,168(sp)
    80204612:	740a                	ld	s0,160(sp)
    80204614:	64ea                	ld	s1,152(sp)
    80204616:	694a                	ld	s2,144(sp)
    80204618:	69aa                	ld	s3,136(sp)
    8020461a:	614d                	addi	sp,sp,176
    8020461c:	8082                	ret
  return -1;
    8020461e:	557d                	li	a0,-1
}
    80204620:	8082                	ret

0000000080204622 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204622:	7179                	addi	sp,sp,-48
    80204624:	f406                	sd	ra,40(sp)
    80204626:	f022                	sd	s0,32(sp)
    80204628:	e84a                	sd	s2,16(sp)
    8020462a:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    8020462c:	00854783          	lbu	a5,8(a0)
    80204630:	cbc5                	beqz	a5,802046e0 <fileread+0xbe>
    80204632:	ec26                	sd	s1,24(sp)
    80204634:	e44e                	sd	s3,8(sp)
    80204636:	84aa                	mv	s1,a0
    80204638:	892e                	mv	s2,a1
    8020463a:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    8020463c:	411c                	lw	a5,0(a0)
    8020463e:	4709                	li	a4,2
    80204640:	04e78c63          	beq	a5,a4,80204698 <fileread+0x76>
    80204644:	470d                	li	a4,3
    80204646:	02e78363          	beq	a5,a4,8020466c <fileread+0x4a>
    8020464a:	4705                	li	a4,1
    8020464c:	08e79263          	bne	a5,a4,802046d0 <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80204650:	6908                	ld	a0,16(a0)
    80204652:	00000097          	auipc	ra,0x0
    80204656:	4b4080e7          	jalr	1204(ra) # 80204b06 <piperead>
    8020465a:	892a                	mv	s2,a0
        break;
    8020465c:	64e2                	ld	s1,24(sp)
    8020465e:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80204660:	854a                	mv	a0,s2
    80204662:	70a2                	ld	ra,40(sp)
    80204664:	7402                	ld	s0,32(sp)
    80204666:	6942                	ld	s2,16(sp)
    80204668:	6145                	addi	sp,sp,48
    8020466a:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    8020466c:	02451783          	lh	a5,36(a0)
    80204670:	03079693          	slli	a3,a5,0x30
    80204674:	92c1                	srli	a3,a3,0x30
    80204676:	4725                	li	a4,9
    80204678:	06d76663          	bltu	a4,a3,802046e4 <fileread+0xc2>
    8020467c:	0792                	slli	a5,a5,0x4
    8020467e:	00028717          	auipc	a4,0x28
    80204682:	33270713          	addi	a4,a4,818 # 8022c9b0 <devsw>
    80204686:	97ba                	add	a5,a5,a4
    80204688:	639c                	ld	a5,0(a5)
    8020468a:	c3ad                	beqz	a5,802046ec <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    8020468c:	4505                	li	a0,1
    8020468e:	9782                	jalr	a5
    80204690:	892a                	mv	s2,a0
        break;
    80204692:	64e2                	ld	s1,24(sp)
    80204694:	69a2                	ld	s3,8(sp)
    80204696:	b7e9                	j	80204660 <fileread+0x3e>
        elock(f->ep);
    80204698:	6d08                	ld	a0,24(a0)
    8020469a:	00003097          	auipc	ra,0x3
    8020469e:	2a6080e7          	jalr	678(ra) # 80207940 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    802046a2:	874e                	mv	a4,s3
    802046a4:	5094                	lw	a3,32(s1)
    802046a6:	864a                	mv	a2,s2
    802046a8:	4585                	li	a1,1
    802046aa:	6c88                	ld	a0,24(s1)
    802046ac:	00003097          	auipc	ra,0x3
    802046b0:	95a080e7          	jalr	-1702(ra) # 80207006 <eread>
    802046b4:	892a                	mv	s2,a0
    802046b6:	00a05563          	blez	a0,802046c0 <fileread+0x9e>
            f->off += r;
    802046ba:	509c                	lw	a5,32(s1)
    802046bc:	9fa9                	addw	a5,a5,a0
    802046be:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    802046c0:	6c88                	ld	a0,24(s1)
    802046c2:	00003097          	auipc	ra,0x3
    802046c6:	2b4080e7          	jalr	692(ra) # 80207976 <eunlock>
        break;
    802046ca:	64e2                	ld	s1,24(sp)
    802046cc:	69a2                	ld	s3,8(sp)
    802046ce:	bf49                	j	80204660 <fileread+0x3e>
      panic("fileread");
    802046d0:	00006517          	auipc	a0,0x6
    802046d4:	57050513          	addi	a0,a0,1392 # 8020ac40 <etext+0xc40>
    802046d8:	ffffc097          	auipc	ra,0xffffc
    802046dc:	a6c080e7          	jalr	-1428(ra) # 80200144 <panic>
    return -1;
    802046e0:	597d                	li	s2,-1
    802046e2:	bfbd                	j	80204660 <fileread+0x3e>
          return -1;
    802046e4:	597d                	li	s2,-1
    802046e6:	64e2                	ld	s1,24(sp)
    802046e8:	69a2                	ld	s3,8(sp)
    802046ea:	bf9d                	j	80204660 <fileread+0x3e>
    802046ec:	597d                	li	s2,-1
    802046ee:	64e2                	ld	s1,24(sp)
    802046f0:	69a2                	ld	s3,8(sp)
    802046f2:	b7bd                	j	80204660 <fileread+0x3e>

00000000802046f4 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    802046f4:	7179                	addi	sp,sp,-48
    802046f6:	f406                	sd	ra,40(sp)
    802046f8:	f022                	sd	s0,32(sp)
    802046fa:	e84a                	sd	s2,16(sp)
    802046fc:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    802046fe:	00954783          	lbu	a5,9(a0)
    80204702:	cfdd                	beqz	a5,802047c0 <filewrite+0xcc>
    80204704:	ec26                	sd	s1,24(sp)
    80204706:	e44e                	sd	s3,8(sp)
    80204708:	84aa                	mv	s1,a0
    8020470a:	892e                	mv	s2,a1
    8020470c:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    8020470e:	411c                	lw	a5,0(a0)
    80204710:	4705                	li	a4,1
    80204712:	04e78a63          	beq	a5,a4,80204766 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80204716:	470d                	li	a4,3
    80204718:	06e78063          	beq	a5,a4,80204778 <filewrite+0x84>
    8020471c:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    8020471e:	4709                	li	a4,2
    80204720:	08e79863          	bne	a5,a4,802047b0 <filewrite+0xbc>
    elock(f->ep);
    80204724:	6d08                	ld	a0,24(a0)
    80204726:	00003097          	auipc	ra,0x3
    8020472a:	21a080e7          	jalr	538(ra) # 80207940 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020472e:	00098a1b          	sext.w	s4,s3
    80204732:	8752                	mv	a4,s4
    80204734:	5094                	lw	a3,32(s1)
    80204736:	864a                	mv	a2,s2
    80204738:	4585                	li	a1,1
    8020473a:	6c88                	ld	a0,24(s1)
    8020473c:	00003097          	auipc	ra,0x3
    80204740:	9d8080e7          	jalr	-1576(ra) # 80207114 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80204744:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80204746:	05350f63          	beq	a0,s3,802047a4 <filewrite+0xb0>
    }
    eunlock(f->ep);
    8020474a:	6c88                	ld	a0,24(s1)
    8020474c:	00003097          	auipc	ra,0x3
    80204750:	22a080e7          	jalr	554(ra) # 80207976 <eunlock>
    80204754:	64e2                	ld	s1,24(sp)
    80204756:	69a2                	ld	s3,8(sp)
    80204758:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    8020475a:	854a                	mv	a0,s2
    8020475c:	70a2                	ld	ra,40(sp)
    8020475e:	7402                	ld	s0,32(sp)
    80204760:	6942                	ld	s2,16(sp)
    80204762:	6145                	addi	sp,sp,48
    80204764:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80204766:	6908                	ld	a0,16(a0)
    80204768:	00000097          	auipc	ra,0x0
    8020476c:	2a8080e7          	jalr	680(ra) # 80204a10 <pipewrite>
    80204770:	892a                	mv	s2,a0
    80204772:	64e2                	ld	s1,24(sp)
    80204774:	69a2                	ld	s3,8(sp)
    80204776:	b7d5                	j	8020475a <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80204778:	02451783          	lh	a5,36(a0)
    8020477c:	03079693          	slli	a3,a5,0x30
    80204780:	92c1                	srli	a3,a3,0x30
    80204782:	4725                	li	a4,9
    80204784:	04d76063          	bltu	a4,a3,802047c4 <filewrite+0xd0>
    80204788:	0792                	slli	a5,a5,0x4
    8020478a:	00028717          	auipc	a4,0x28
    8020478e:	22670713          	addi	a4,a4,550 # 8022c9b0 <devsw>
    80204792:	97ba                	add	a5,a5,a4
    80204794:	679c                	ld	a5,8(a5)
    80204796:	cb9d                	beqz	a5,802047cc <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80204798:	4505                	li	a0,1
    8020479a:	9782                	jalr	a5
    8020479c:	892a                	mv	s2,a0
    8020479e:	64e2                	ld	s1,24(sp)
    802047a0:	69a2                	ld	s3,8(sp)
    802047a2:	bf65                	j	8020475a <filewrite+0x66>
      f->off += n;
    802047a4:	509c                	lw	a5,32(s1)
    802047a6:	014787bb          	addw	a5,a5,s4
    802047aa:	d09c                	sw	a5,32(s1)
      ret = n;
    802047ac:	894e                	mv	s2,s3
    802047ae:	bf71                	j	8020474a <filewrite+0x56>
    panic("filewrite");
    802047b0:	00006517          	auipc	a0,0x6
    802047b4:	4a050513          	addi	a0,a0,1184 # 8020ac50 <etext+0xc50>
    802047b8:	ffffc097          	auipc	ra,0xffffc
    802047bc:	98c080e7          	jalr	-1652(ra) # 80200144 <panic>
    return -1;
    802047c0:	597d                	li	s2,-1
    802047c2:	bf61                	j	8020475a <filewrite+0x66>
      return -1;
    802047c4:	597d                	li	s2,-1
    802047c6:	64e2                	ld	s1,24(sp)
    802047c8:	69a2                	ld	s3,8(sp)
    802047ca:	bf41                	j	8020475a <filewrite+0x66>
    802047cc:	597d                	li	s2,-1
    802047ce:	64e2                	ld	s1,24(sp)
    802047d0:	69a2                	ld	s3,8(sp)
    802047d2:	b761                	j	8020475a <filewrite+0x66>

00000000802047d4 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802047d4:	00854783          	lbu	a5,8(a0)
    802047d8:	cbf9                	beqz	a5,802048ae <dirnext+0xda>
{
    802047da:	dd010113          	addi	sp,sp,-560
    802047de:	22113423          	sd	ra,552(sp)
    802047e2:	22813023          	sd	s0,544(sp)
    802047e6:	20913c23          	sd	s1,536(sp)
    802047ea:	ffd6                	sd	s5,504(sp)
    802047ec:	1c00                	addi	s0,sp,560
    802047ee:	84aa                	mv	s1,a0
    802047f0:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802047f2:	6d18                	ld	a4,24(a0)
    802047f4:	10074783          	lbu	a5,256(a4)
    802047f8:	8bc1                	andi	a5,a5,16
    return -1;
    802047fa:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802047fc:	eb99                	bnez	a5,80204812 <dirnext+0x3e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    802047fe:	22813083          	ld	ra,552(sp)
    80204802:	22013403          	ld	s0,544(sp)
    80204806:	21813483          	ld	s1,536(sp)
    8020480a:	7afe                	ld	s5,504(sp)
    8020480c:	23010113          	addi	sp,sp,560
    80204810:	8082                	ret
    80204812:	21213823          	sd	s2,528(sp)
    80204816:	21313423          	sd	s3,520(sp)
    8020481a:	21413023          	sd	s4,512(sp)
  int count = 0;
    8020481e:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    80204822:	853a                	mv	a0,a4
    80204824:	00003097          	auipc	ra,0x3
    80204828:	11c080e7          	jalr	284(ra) # 80207940 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    8020482c:	ddc40a13          	addi	s4,s0,-548
    80204830:	e5840993          	addi	s3,s0,-424
    80204834:	a801                	j	80204844 <dirnext+0x70>
    f->off += count * 32;
    80204836:	ddc42783          	lw	a5,-548(s0)
    8020483a:	0057979b          	slliw	a5,a5,0x5
    8020483e:	5098                	lw	a4,32(s1)
    80204840:	9fb9                	addw	a5,a5,a4
    80204842:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204844:	86d2                	mv	a3,s4
    80204846:	5090                	lw	a2,32(s1)
    80204848:	85ce                	mv	a1,s3
    8020484a:	6c88                	ld	a0,24(s1)
    8020484c:	00003097          	auipc	ra,0x3
    80204850:	2e2080e7          	jalr	738(ra) # 80207b2e <enext>
    80204854:	892a                	mv	s2,a0
    80204856:	d165                	beqz	a0,80204836 <dirnext+0x62>
  eunlock(f->ep);
    80204858:	6c88                	ld	a0,24(s1)
    8020485a:	00003097          	auipc	ra,0x3
    8020485e:	11c080e7          	jalr	284(ra) # 80207976 <eunlock>
  if (ret == -1)
    80204862:	57fd                	li	a5,-1
    return 0;
    80204864:	4501                	li	a0,0
  if (ret == -1)
    80204866:	04f90663          	beq	s2,a5,802048b2 <dirnext+0xde>
  f->off += count * 32;
    8020486a:	ddc42783          	lw	a5,-548(s0)
    8020486e:	0057979b          	slliw	a5,a5,0x5
    80204872:	5098                	lw	a4,32(s1)
    80204874:	9fb9                	addw	a5,a5,a4
    80204876:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80204878:	de040493          	addi	s1,s0,-544
    8020487c:	85a6                	mv	a1,s1
    8020487e:	e5840513          	addi	a0,s0,-424
    80204882:	00003097          	auipc	ra,0x3
    80204886:	27e080e7          	jalr	638(ra) # 80207b00 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    8020488a:	07800613          	li	a2,120
    8020488e:	85a6                	mv	a1,s1
    80204890:	8556                	mv	a0,s5
    80204892:	ffffd097          	auipc	ra,0xffffd
    80204896:	b3c080e7          	jalr	-1220(ra) # 802013ce <copyout2>
  return 1;
    8020489a:	957d                	srai	a0,a0,0x3f
    8020489c:	00156513          	ori	a0,a0,1
    802048a0:	21013903          	ld	s2,528(sp)
    802048a4:	20813983          	ld	s3,520(sp)
    802048a8:	20013a03          	ld	s4,512(sp)
    802048ac:	bf89                	j	802047fe <dirnext+0x2a>
    return -1;
    802048ae:	557d                	li	a0,-1
    802048b0:	8082                	ret
    802048b2:	21013903          	ld	s2,528(sp)
    802048b6:	20813983          	ld	s3,520(sp)
    802048ba:	20013a03          	ld	s4,512(sp)
    802048be:	b781                	j	802047fe <dirnext+0x2a>

00000000802048c0 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    802048c0:	7179                	addi	sp,sp,-48
    802048c2:	f406                	sd	ra,40(sp)
    802048c4:	f022                	sd	s0,32(sp)
    802048c6:	ec26                	sd	s1,24(sp)
    802048c8:	e052                	sd	s4,0(sp)
    802048ca:	1800                	addi	s0,sp,48
    802048cc:	84aa                	mv	s1,a0
    802048ce:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    802048d0:	0005b023          	sd	zero,0(a1)
    802048d4:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    802048d8:	00000097          	auipc	ra,0x0
    802048dc:	b5a080e7          	jalr	-1190(ra) # 80204432 <filealloc>
    802048e0:	e088                	sd	a0,0(s1)
    802048e2:	cd49                	beqz	a0,8020497c <pipealloc+0xbc>
    802048e4:	00000097          	auipc	ra,0x0
    802048e8:	b4e080e7          	jalr	-1202(ra) # 80204432 <filealloc>
    802048ec:	00aa3023          	sd	a0,0(s4)
    802048f0:	c141                	beqz	a0,80204970 <pipealloc+0xb0>
    802048f2:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    802048f4:	ffffc097          	auipc	ra,0xffffc
    802048f8:	c8e080e7          	jalr	-882(ra) # 80200582 <kalloc>
    802048fc:	892a                	mv	s2,a0
    802048fe:	c13d                	beqz	a0,80204964 <pipealloc+0xa4>
    80204900:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80204902:	4985                	li	s3,1
    80204904:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80204908:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    8020490c:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204910:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80204914:	00006597          	auipc	a1,0x6
    80204918:	17458593          	addi	a1,a1,372 # 8020aa88 <etext+0xa88>
    8020491c:	ffffc097          	auipc	ra,0xffffc
    80204920:	d8e080e7          	jalr	-626(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80204924:	609c                	ld	a5,0(s1)
    80204926:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    8020492a:	609c                	ld	a5,0(s1)
    8020492c:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204930:	609c                	ld	a5,0(s1)
    80204932:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80204936:	609c                	ld	a5,0(s1)
    80204938:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    8020493c:	000a3783          	ld	a5,0(s4)
    80204940:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80204944:	000a3783          	ld	a5,0(s4)
    80204948:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    8020494c:	000a3783          	ld	a5,0(s4)
    80204950:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80204954:	000a3783          	ld	a5,0(s4)
    80204958:	0127b823          	sd	s2,16(a5)
  return 0;
    8020495c:	4501                	li	a0,0
    8020495e:	6942                	ld	s2,16(sp)
    80204960:	69a2                	ld	s3,8(sp)
    80204962:	a03d                	j	80204990 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80204964:	6088                	ld	a0,0(s1)
    80204966:	c119                	beqz	a0,8020496c <pipealloc+0xac>
    80204968:	6942                	ld	s2,16(sp)
    8020496a:	a029                	j	80204974 <pipealloc+0xb4>
    8020496c:	6942                	ld	s2,16(sp)
    8020496e:	a039                	j	8020497c <pipealloc+0xbc>
    80204970:	6088                	ld	a0,0(s1)
    80204972:	c50d                	beqz	a0,8020499c <pipealloc+0xdc>
    fileclose(*f0);
    80204974:	00000097          	auipc	ra,0x0
    80204978:	b7a080e7          	jalr	-1158(ra) # 802044ee <fileclose>
  if(*f1)
    8020497c:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80204980:	557d                	li	a0,-1
  if(*f1)
    80204982:	c799                	beqz	a5,80204990 <pipealloc+0xd0>
    fileclose(*f1);
    80204984:	853e                	mv	a0,a5
    80204986:	00000097          	auipc	ra,0x0
    8020498a:	b68080e7          	jalr	-1176(ra) # 802044ee <fileclose>
  return -1;
    8020498e:	557d                	li	a0,-1
}
    80204990:	70a2                	ld	ra,40(sp)
    80204992:	7402                	ld	s0,32(sp)
    80204994:	64e2                	ld	s1,24(sp)
    80204996:	6a02                	ld	s4,0(sp)
    80204998:	6145                	addi	sp,sp,48
    8020499a:	8082                	ret
  return -1;
    8020499c:	557d                	li	a0,-1
    8020499e:	bfcd                	j	80204990 <pipealloc+0xd0>

00000000802049a0 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    802049a0:	1101                	addi	sp,sp,-32
    802049a2:	ec06                	sd	ra,24(sp)
    802049a4:	e822                	sd	s0,16(sp)
    802049a6:	e426                	sd	s1,8(sp)
    802049a8:	e04a                	sd	s2,0(sp)
    802049aa:	1000                	addi	s0,sp,32
    802049ac:	84aa                	mv	s1,a0
    802049ae:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802049b0:	ffffc097          	auipc	ra,0xffffc
    802049b4:	d3e080e7          	jalr	-706(ra) # 802006ee <acquire>
  if(writable){
    802049b8:	02090d63          	beqz	s2,802049f2 <pipeclose+0x52>
    pi->writeopen = 0;
    802049bc:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    802049c0:	21848513          	addi	a0,s1,536
    802049c4:	ffffe097          	auipc	ra,0xffffe
    802049c8:	d4c080e7          	jalr	-692(ra) # 80202710 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    802049cc:	2204b783          	ld	a5,544(s1)
    802049d0:	eb95                	bnez	a5,80204a04 <pipeclose+0x64>
    release(&pi->lock);
    802049d2:	8526                	mv	a0,s1
    802049d4:	ffffc097          	auipc	ra,0xffffc
    802049d8:	d6e080e7          	jalr	-658(ra) # 80200742 <release>
    kfree((char*)pi);
    802049dc:	8526                	mv	a0,s1
    802049de:	ffffc097          	auipc	ra,0xffffc
    802049e2:	a8a080e7          	jalr	-1398(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    802049e6:	60e2                	ld	ra,24(sp)
    802049e8:	6442                	ld	s0,16(sp)
    802049ea:	64a2                	ld	s1,8(sp)
    802049ec:	6902                	ld	s2,0(sp)
    802049ee:	6105                	addi	sp,sp,32
    802049f0:	8082                	ret
    pi->readopen = 0;
    802049f2:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    802049f6:	21c48513          	addi	a0,s1,540
    802049fa:	ffffe097          	auipc	ra,0xffffe
    802049fe:	d16080e7          	jalr	-746(ra) # 80202710 <wakeup>
    80204a02:	b7e9                	j	802049cc <pipeclose+0x2c>
    release(&pi->lock);
    80204a04:	8526                	mv	a0,s1
    80204a06:	ffffc097          	auipc	ra,0xffffc
    80204a0a:	d3c080e7          	jalr	-708(ra) # 80200742 <release>
}
    80204a0e:	bfe1                	j	802049e6 <pipeclose+0x46>

0000000080204a10 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204a10:	711d                	addi	sp,sp,-96
    80204a12:	ec86                	sd	ra,88(sp)
    80204a14:	e8a2                	sd	s0,80(sp)
    80204a16:	e4a6                	sd	s1,72(sp)
    80204a18:	e0ca                	sd	s2,64(sp)
    80204a1a:	fc4e                	sd	s3,56(sp)
    80204a1c:	f852                	sd	s4,48(sp)
    80204a1e:	f456                	sd	s5,40(sp)
    80204a20:	f05a                	sd	s6,32(sp)
    80204a22:	ec5e                	sd	s7,24(sp)
    80204a24:	1080                	addi	s0,sp,96
    80204a26:	84aa                	mv	s1,a0
    80204a28:	8b2e                	mv	s6,a1
    80204a2a:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204a2c:	ffffd097          	auipc	ra,0xffffd
    80204a30:	1f0080e7          	jalr	496(ra) # 80201c1c <myproc>
    80204a34:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80204a36:	8526                	mv	a0,s1
    80204a38:	ffffc097          	auipc	ra,0xffffc
    80204a3c:	cb6080e7          	jalr	-842(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80204a40:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80204a42:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80204a46:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80204a4a:	09505063          	blez	s5,80204aca <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204a4e:	2184a783          	lw	a5,536(s1)
    80204a52:	21c4a703          	lw	a4,540(s1)
    80204a56:	2007879b          	addiw	a5,a5,512
    80204a5a:	02f71b63          	bne	a4,a5,80204a90 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80204a5e:	2204a783          	lw	a5,544(s1)
    80204a62:	c3c1                	beqz	a5,80204ae2 <pipewrite+0xd2>
    80204a64:	03092783          	lw	a5,48(s2)
    80204a68:	efad                	bnez	a5,80204ae2 <pipewrite+0xd2>
      wakeup(&pi->nread);
    80204a6a:	8552                	mv	a0,s4
    80204a6c:	ffffe097          	auipc	ra,0xffffe
    80204a70:	ca4080e7          	jalr	-860(ra) # 80202710 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80204a74:	85a6                	mv	a1,s1
    80204a76:	854e                	mv	a0,s3
    80204a78:	ffffe097          	auipc	ra,0xffffe
    80204a7c:	b1c080e7          	jalr	-1252(ra) # 80202594 <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204a80:	2184a783          	lw	a5,536(s1)
    80204a84:	21c4a703          	lw	a4,540(s1)
    80204a88:	2007879b          	addiw	a5,a5,512
    80204a8c:	fcf709e3          	beq	a4,a5,80204a5e <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204a90:	4605                	li	a2,1
    80204a92:	85da                	mv	a1,s6
    80204a94:	faf40513          	addi	a0,s0,-81
    80204a98:	ffffd097          	auipc	ra,0xffffd
    80204a9c:	a02080e7          	jalr	-1534(ra) # 8020149a <copyin2>
    80204aa0:	57fd                	li	a5,-1
    80204aa2:	02f50463          	beq	a0,a5,80204aca <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80204aa6:	21c4a783          	lw	a5,540(s1)
    80204aaa:	0017871b          	addiw	a4,a5,1
    80204aae:	20e4ae23          	sw	a4,540(s1)
    80204ab2:	1ff7f793          	andi	a5,a5,511
    80204ab6:	97a6                	add	a5,a5,s1
    80204ab8:	faf44703          	lbu	a4,-81(s0)
    80204abc:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80204ac0:	2b85                	addiw	s7,s7,1
    80204ac2:	0b05                	addi	s6,s6,1
    80204ac4:	f97a95e3          	bne	s5,s7,80204a4e <pipewrite+0x3e>
    80204ac8:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80204aca:	21848513          	addi	a0,s1,536
    80204ace:	ffffe097          	auipc	ra,0xffffe
    80204ad2:	c42080e7          	jalr	-958(ra) # 80202710 <wakeup>
  release(&pi->lock);
    80204ad6:	8526                	mv	a0,s1
    80204ad8:	ffffc097          	auipc	ra,0xffffc
    80204adc:	c6a080e7          	jalr	-918(ra) # 80200742 <release>
  return i;
    80204ae0:	a039                	j	80204aee <pipewrite+0xde>
        release(&pi->lock);
    80204ae2:	8526                	mv	a0,s1
    80204ae4:	ffffc097          	auipc	ra,0xffffc
    80204ae8:	c5e080e7          	jalr	-930(ra) # 80200742 <release>
        return -1;
    80204aec:	5bfd                	li	s7,-1
}
    80204aee:	855e                	mv	a0,s7
    80204af0:	60e6                	ld	ra,88(sp)
    80204af2:	6446                	ld	s0,80(sp)
    80204af4:	64a6                	ld	s1,72(sp)
    80204af6:	6906                	ld	s2,64(sp)
    80204af8:	79e2                	ld	s3,56(sp)
    80204afa:	7a42                	ld	s4,48(sp)
    80204afc:	7aa2                	ld	s5,40(sp)
    80204afe:	7b02                	ld	s6,32(sp)
    80204b00:	6be2                	ld	s7,24(sp)
    80204b02:	6125                	addi	sp,sp,96
    80204b04:	8082                	ret

0000000080204b06 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204b06:	715d                	addi	sp,sp,-80
    80204b08:	e486                	sd	ra,72(sp)
    80204b0a:	e0a2                	sd	s0,64(sp)
    80204b0c:	fc26                	sd	s1,56(sp)
    80204b0e:	f84a                	sd	s2,48(sp)
    80204b10:	f44e                	sd	s3,40(sp)
    80204b12:	f052                	sd	s4,32(sp)
    80204b14:	ec56                	sd	s5,24(sp)
    80204b16:	0880                	addi	s0,sp,80
    80204b18:	84aa                	mv	s1,a0
    80204b1a:	892e                	mv	s2,a1
    80204b1c:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204b1e:	ffffd097          	auipc	ra,0xffffd
    80204b22:	0fe080e7          	jalr	254(ra) # 80201c1c <myproc>
    80204b26:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204b28:	8526                	mv	a0,s1
    80204b2a:	ffffc097          	auipc	ra,0xffffc
    80204b2e:	bc4080e7          	jalr	-1084(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204b32:	2184a703          	lw	a4,536(s1)
    80204b36:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204b3a:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204b3e:	02f71663          	bne	a4,a5,80204b6a <piperead+0x64>
    80204b42:	2244a783          	lw	a5,548(s1)
    80204b46:	cb9d                	beqz	a5,80204b7c <piperead+0x76>
    if(pr->killed){
    80204b48:	0309a783          	lw	a5,48(s3)
    80204b4c:	e38d                	bnez	a5,80204b6e <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204b4e:	85a6                	mv	a1,s1
    80204b50:	8556                	mv	a0,s5
    80204b52:	ffffe097          	auipc	ra,0xffffe
    80204b56:	a42080e7          	jalr	-1470(ra) # 80202594 <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204b5a:	2184a703          	lw	a4,536(s1)
    80204b5e:	21c4a783          	lw	a5,540(s1)
    80204b62:	fef700e3          	beq	a4,a5,80204b42 <piperead+0x3c>
    80204b66:	e85a                	sd	s6,16(sp)
    80204b68:	a819                	j	80204b7e <piperead+0x78>
    80204b6a:	e85a                	sd	s6,16(sp)
    80204b6c:	a809                	j	80204b7e <piperead+0x78>
      release(&pi->lock);
    80204b6e:	8526                	mv	a0,s1
    80204b70:	ffffc097          	auipc	ra,0xffffc
    80204b74:	bd2080e7          	jalr	-1070(ra) # 80200742 <release>
      return -1;
    80204b78:	59fd                	li	s3,-1
    80204b7a:	a09d                	j	80204be0 <piperead+0xda>
    80204b7c:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204b7e:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204b80:	fbf40b13          	addi	s6,s0,-65
    80204b84:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204b86:	05405163          	blez	s4,80204bc8 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80204b8a:	2184a783          	lw	a5,536(s1)
    80204b8e:	21c4a703          	lw	a4,540(s1)
    80204b92:	02f70b63          	beq	a4,a5,80204bc8 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80204b96:	0017871b          	addiw	a4,a5,1
    80204b9a:	20e4ac23          	sw	a4,536(s1)
    80204b9e:	1ff7f793          	andi	a5,a5,511
    80204ba2:	97a6                	add	a5,a5,s1
    80204ba4:	0187c783          	lbu	a5,24(a5)
    80204ba8:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204bac:	4605                	li	a2,1
    80204bae:	85da                	mv	a1,s6
    80204bb0:	854a                	mv	a0,s2
    80204bb2:	ffffd097          	auipc	ra,0xffffd
    80204bb6:	81c080e7          	jalr	-2020(ra) # 802013ce <copyout2>
    80204bba:	01550763          	beq	a0,s5,80204bc8 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204bbe:	2985                	addiw	s3,s3,1
    80204bc0:	0905                	addi	s2,s2,1
    80204bc2:	fd3a14e3          	bne	s4,s3,80204b8a <piperead+0x84>
    80204bc6:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204bc8:	21c48513          	addi	a0,s1,540
    80204bcc:	ffffe097          	auipc	ra,0xffffe
    80204bd0:	b44080e7          	jalr	-1212(ra) # 80202710 <wakeup>
  release(&pi->lock);
    80204bd4:	8526                	mv	a0,s1
    80204bd6:	ffffc097          	auipc	ra,0xffffc
    80204bda:	b6c080e7          	jalr	-1172(ra) # 80200742 <release>
    80204bde:	6b42                	ld	s6,16(sp)
  return i;
}
    80204be0:	854e                	mv	a0,s3
    80204be2:	60a6                	ld	ra,72(sp)
    80204be4:	6406                	ld	s0,64(sp)
    80204be6:	74e2                	ld	s1,56(sp)
    80204be8:	7942                	ld	s2,48(sp)
    80204bea:	79a2                	ld	s3,40(sp)
    80204bec:	7a02                	ld	s4,32(sp)
    80204bee:	6ae2                	ld	s5,24(sp)
    80204bf0:	6161                	addi	sp,sp,80
    80204bf2:	8082                	ret

0000000080204bf4 <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204bf4:	de010113          	addi	sp,sp,-544
    80204bf8:	20113c23          	sd	ra,536(sp)
    80204bfc:	20813823          	sd	s0,528(sp)
    80204c00:	20913423          	sd	s1,520(sp)
    80204c04:	21213023          	sd	s2,512(sp)
    80204c08:	1400                	addi	s0,sp,544
    80204c0a:	892a                	mv	s2,a0
    80204c0c:	dea43423          	sd	a0,-536(s0)
    80204c10:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204c14:	ffffd097          	auipc	ra,0xffffd
    80204c18:	008080e7          	jalr	8(ra) # 80201c1c <myproc>
    80204c1c:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204c1e:	ffffc097          	auipc	ra,0xffffc
    80204c22:	964080e7          	jalr	-1692(ra) # 80200582 <kalloc>
    80204c26:	3c050e63          	beqz	a0,80205002 <exec+0x40e>
    80204c2a:	ffce                	sd	s3,504(sp)
    80204c2c:	f3da                	sd	s6,480(sp)
    80204c2e:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204c30:	6605                	lui	a2,0x1
    80204c32:	6cac                	ld	a1,88(s1)
    80204c34:	ffffc097          	auipc	ra,0xffffc
    80204c38:	bb2080e7          	jalr	-1102(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204c3c:	000b3023          	sd	zero,0(s6)
    80204c40:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204c44:	854a                	mv	a0,s2
    80204c46:	00003097          	auipc	ra,0x3
    80204c4a:	520080e7          	jalr	1312(ra) # 80208166 <ename>
    80204c4e:	89aa                	mv	s3,a0
    80204c50:	3c050063          	beqz	a0,80205010 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204c54:	00003097          	auipc	ra,0x3
    80204c58:	cec080e7          	jalr	-788(ra) # 80207940 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204c5c:	04000713          	li	a4,64
    80204c60:	4681                	li	a3,0
    80204c62:	e4840613          	addi	a2,s0,-440
    80204c66:	4581                	li	a1,0
    80204c68:	854e                	mv	a0,s3
    80204c6a:	00002097          	auipc	ra,0x2
    80204c6e:	39c080e7          	jalr	924(ra) # 80207006 <eread>
    80204c72:	04000793          	li	a5,64
    80204c76:	00f51a63          	bne	a0,a5,80204c8a <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204c7a:	e4842703          	lw	a4,-440(s0)
    80204c7e:	464c47b7          	lui	a5,0x464c4
    80204c82:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204c86:	00f70963          	beq	a4,a5,80204c98 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204c8a:	4581                	li	a1,0
    80204c8c:	855a                	mv	a0,s6
    80204c8e:	ffffd097          	auipc	ra,0xffffd
    80204c92:	a38080e7          	jalr	-1480(ra) # 802016c6 <kvmfree>
  if(ep){
    80204c96:	a60d                	j	80204fb8 <exec+0x3c4>
    80204c98:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204c9a:	8526                	mv	a0,s1
    80204c9c:	ffffd097          	auipc	ra,0xffffd
    80204ca0:	064080e7          	jalr	100(ra) # 80201d00 <proc_pagetable>
    80204ca4:	8baa                	mv	s7,a0
    80204ca6:	36050363          	beqz	a0,8020500c <exec+0x418>
    80204caa:	fbd2                	sd	s4,496(sp)
    80204cac:	f7d6                	sd	s5,488(sp)
    80204cae:	ebe2                	sd	s8,464(sp)
    80204cb0:	e7e6                	sd	s9,456(sp)
    80204cb2:	e3ea                	sd	s10,448(sp)
    80204cb4:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204cb6:	e6842783          	lw	a5,-408(s0)
    80204cba:	e8045703          	lhu	a4,-384(s0)
    80204cbe:	10070663          	beqz	a4,80204dca <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204cc2:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204cc4:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204cc6:	e1040713          	addi	a4,s0,-496
    80204cca:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204cce:	6d05                	lui	s10,0x1
    80204cd0:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    80204cd4:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    80204cd8:	6a85                	lui	s5,0x1
    80204cda:	a885                	j	80204d4a <exec+0x156>
      panic("loadseg: address should exist");
    80204cdc:	00006517          	auipc	a0,0x6
    80204ce0:	f8450513          	addi	a0,a0,-124 # 8020ac60 <etext+0xc60>
    80204ce4:	ffffb097          	auipc	ra,0xffffb
    80204ce8:	460080e7          	jalr	1120(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204cec:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204cee:	8726                	mv	a4,s1
    80204cf0:	012c86bb          	addw	a3,s9,s2
    80204cf4:	4581                	li	a1,0
    80204cf6:	854e                	mv	a0,s3
    80204cf8:	00002097          	auipc	ra,0x2
    80204cfc:	30e080e7          	jalr	782(ra) # 80207006 <eread>
    80204d00:	2501                	sext.w	a0,a0
    80204d02:	28a49463          	bne	s1,a0,80204f8a <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    80204d06:	012a893b          	addw	s2,s5,s2
    80204d0a:	03497563          	bgeu	s2,s4,80204d34 <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204d0e:	02091593          	slli	a1,s2,0x20
    80204d12:	9181                	srli	a1,a1,0x20
    80204d14:	95e2                	add	a1,a1,s8
    80204d16:	855e                	mv	a0,s7
    80204d18:	ffffc097          	auipc	ra,0xffffc
    80204d1c:	eb6080e7          	jalr	-330(ra) # 80200bce <walkaddr>
    80204d20:	862a                	mv	a2,a0
    if(pa == NULL)
    80204d22:	dd4d                	beqz	a0,80204cdc <exec+0xe8>
    if(sz - i < PGSIZE)
    80204d24:	412a04bb          	subw	s1,s4,s2
    80204d28:	0004879b          	sext.w	a5,s1
    80204d2c:	fcfd70e3          	bgeu	s10,a5,80204cec <exec+0xf8>
    80204d30:	84d6                	mv	s1,s5
    80204d32:	bf6d                	j	80204cec <exec+0xf8>
    sz = sz1;
    80204d34:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204d38:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204d3a:	e0843783          	ld	a5,-504(s0)
    80204d3e:	0387879b          	addiw	a5,a5,56
    80204d42:	e8045703          	lhu	a4,-384(s0)
    80204d46:	08edd363          	bge	s11,a4,80204dcc <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204d4a:	2781                	sext.w	a5,a5
    80204d4c:	e0f43423          	sd	a5,-504(s0)
    80204d50:	03800713          	li	a4,56
    80204d54:	86be                	mv	a3,a5
    80204d56:	df043603          	ld	a2,-528(s0)
    80204d5a:	4581                	li	a1,0
    80204d5c:	854e                	mv	a0,s3
    80204d5e:	00002097          	auipc	ra,0x2
    80204d62:	2a8080e7          	jalr	680(ra) # 80207006 <eread>
    80204d66:	03800793          	li	a5,56
    80204d6a:	20f51e63          	bne	a0,a5,80204f86 <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204d6e:	e1042783          	lw	a5,-496(s0)
    80204d72:	4705                	li	a4,1
    80204d74:	fce792e3          	bne	a5,a4,80204d38 <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204d78:	e3843683          	ld	a3,-456(s0)
    80204d7c:	e3043783          	ld	a5,-464(s0)
    80204d80:	26f6e463          	bltu	a3,a5,80204fe8 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204d84:	e2043783          	ld	a5,-480(s0)
    80204d88:	96be                	add	a3,a3,a5
    80204d8a:	26f6e263          	bltu	a3,a5,80204fee <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204d8e:	8626                	mv	a2,s1
    80204d90:	85da                	mv	a1,s6
    80204d92:	855e                	mv	a0,s7
    80204d94:	ffffc097          	auipc	ra,0xffffc
    80204d98:	2c0080e7          	jalr	704(ra) # 80201054 <uvmalloc>
    80204d9c:	e0a43023          	sd	a0,-512(s0)
    80204da0:	24050a63          	beqz	a0,80204ff4 <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    80204da4:	e2043c03          	ld	s8,-480(s0)
    80204da8:	de043783          	ld	a5,-544(s0)
    80204dac:	00fc77b3          	and	a5,s8,a5
    80204db0:	1c079d63          	bnez	a5,80204f8a <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204db4:	e1842c83          	lw	s9,-488(s0)
    80204db8:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204dbc:	000a0463          	beqz	s4,80204dc4 <exec+0x1d0>
    80204dc0:	4901                	li	s2,0
    80204dc2:	b7b1                	j	80204d0e <exec+0x11a>
    sz = sz1;
    80204dc4:	e0043483          	ld	s1,-512(s0)
    80204dc8:	bf85                	j	80204d38 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204dca:	4481                	li	s1,0
  eunlock(ep);
    80204dcc:	854e                	mv	a0,s3
    80204dce:	00003097          	auipc	ra,0x3
    80204dd2:	ba8080e7          	jalr	-1112(ra) # 80207976 <eunlock>
  eput(ep);
    80204dd6:	854e                	mv	a0,s3
    80204dd8:	00003097          	auipc	ra,0x3
    80204ddc:	bec080e7          	jalr	-1044(ra) # 802079c4 <eput>
  p = myproc();
    80204de0:	ffffd097          	auipc	ra,0xffffd
    80204de4:	e3c080e7          	jalr	-452(ra) # 80201c1c <myproc>
    80204de8:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204dea:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204dee:	6985                	lui	s3,0x1
    80204df0:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    80204df2:	99a6                	add	s3,s3,s1
    80204df4:	77fd                	lui	a5,0xfffff
    80204df6:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204dfa:	6689                	lui	a3,0x2
    80204dfc:	96ce                	add	a3,a3,s3
    80204dfe:	864e                	mv	a2,s3
    80204e00:	85da                	mv	a1,s6
    80204e02:	855e                	mv	a0,s7
    80204e04:	ffffc097          	auipc	ra,0xffffc
    80204e08:	250080e7          	jalr	592(ra) # 80201054 <uvmalloc>
    80204e0c:	892a                	mv	s2,a0
    80204e0e:	e0a43023          	sd	a0,-512(s0)
    80204e12:	e509                	bnez	a0,80204e1c <exec+0x228>
  if(pagetable)
    80204e14:	e1343023          	sd	s3,-512(s0)
    80204e18:	4981                	li	s3,0
    80204e1a:	aa85                	j	80204f8a <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204e1c:	75f9                	lui	a1,0xffffe
    80204e1e:	95aa                	add	a1,a1,a0
    80204e20:	855e                	mv	a0,s7
    80204e22:	ffffc097          	auipc	ra,0xffffc
    80204e26:	4ee080e7          	jalr	1262(ra) # 80201310 <uvmclear>
  stackbase = sp - PGSIZE;
    80204e2a:	7c7d                	lui	s8,0xfffff
    80204e2c:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204e2e:	df843783          	ld	a5,-520(s0)
    80204e32:	6388                	ld	a0,0(a5)
    80204e34:	c52d                	beqz	a0,80204e9e <exec+0x2aa>
    80204e36:	e8840993          	addi	s3,s0,-376
    80204e3a:	f8840c93          	addi	s9,s0,-120
    80204e3e:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204e40:	ffffc097          	auipc	ra,0xffffc
    80204e44:	ac6080e7          	jalr	-1338(ra) # 80200906 <strlen>
    80204e48:	0015079b          	addiw	a5,a0,1
    80204e4c:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204e50:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204e54:	1b896363          	bltu	s2,s8,80204ffa <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204e58:	df843d83          	ld	s11,-520(s0)
    80204e5c:	000dba03          	ld	s4,0(s11)
    80204e60:	8552                	mv	a0,s4
    80204e62:	ffffc097          	auipc	ra,0xffffc
    80204e66:	aa4080e7          	jalr	-1372(ra) # 80200906 <strlen>
    80204e6a:	0015069b          	addiw	a3,a0,1
    80204e6e:	8652                	mv	a2,s4
    80204e70:	85ca                	mv	a1,s2
    80204e72:	855e                	mv	a0,s7
    80204e74:	ffffc097          	auipc	ra,0xffffc
    80204e78:	4ce080e7          	jalr	1230(ra) # 80201342 <copyout>
    80204e7c:	18054163          	bltz	a0,80204ffe <exec+0x40a>
    ustack[argc] = sp;
    80204e80:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204e84:	0485                	addi	s1,s1,1
    80204e86:	008d8793          	addi	a5,s11,8
    80204e8a:	def43c23          	sd	a5,-520(s0)
    80204e8e:	008db503          	ld	a0,8(s11)
    80204e92:	c909                	beqz	a0,80204ea4 <exec+0x2b0>
    if(argc >= MAXARG)
    80204e94:	09a1                	addi	s3,s3,8
    80204e96:	fb9995e3          	bne	s3,s9,80204e40 <exec+0x24c>
  ep = 0;
    80204e9a:	4981                	li	s3,0
    80204e9c:	a0fd                	j	80204f8a <exec+0x396>
  sp = sz;
    80204e9e:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    80204ea2:	4481                	li	s1,0
  ustack[argc] = 0;
    80204ea4:	00349793          	slli	a5,s1,0x3
    80204ea8:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdc8f90>
    80204eac:	97a2                	add	a5,a5,s0
    80204eae:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80204eb2:	00148693          	addi	a3,s1,1
    80204eb6:	068e                	slli	a3,a3,0x3
    80204eb8:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204ebc:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80204ec0:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    80204ec4:	f58968e3          	bltu	s2,s8,80204e14 <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204ec8:	e8840613          	addi	a2,s0,-376
    80204ecc:	85ca                	mv	a1,s2
    80204ece:	855e                	mv	a0,s7
    80204ed0:	ffffc097          	auipc	ra,0xffffc
    80204ed4:	472080e7          	jalr	1138(ra) # 80201342 <copyout>
    80204ed8:	12054763          	bltz	a0,80205006 <exec+0x412>
  p->trapframe->a1 = sp;
    80204edc:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80204ee0:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204ee4:	de843783          	ld	a5,-536(s0)
    80204ee8:	0007c703          	lbu	a4,0(a5)
    80204eec:	cf11                	beqz	a4,80204f08 <exec+0x314>
    80204eee:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204ef0:	02f00693          	li	a3,47
    80204ef4:	a039                	j	80204f02 <exec+0x30e>
      last = s+1;
    80204ef6:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    80204efa:	0785                	addi	a5,a5,1
    80204efc:	fff7c703          	lbu	a4,-1(a5)
    80204f00:	c701                	beqz	a4,80204f08 <exec+0x314>
    if(*s == '/')
    80204f02:	fed71ce3          	bne	a4,a3,80204efa <exec+0x306>
    80204f06:	bfc5                	j	80204ef6 <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80204f08:	4641                	li	a2,16
    80204f0a:	de843583          	ld	a1,-536(s0)
    80204f0e:	160a8513          	addi	a0,s5,352
    80204f12:	ffffc097          	auipc	ra,0xffffc
    80204f16:	9c2080e7          	jalr	-1598(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204f1a:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204f1e:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204f22:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80204f26:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204f2a:	e0043783          	ld	a5,-512(s0)
    80204f2e:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204f32:	060ab783          	ld	a5,96(s5)
    80204f36:	e6043703          	ld	a4,-416(s0)
    80204f3a:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204f3c:	060ab783          	ld	a5,96(s5)
    80204f40:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204f44:	85ea                	mv	a1,s10
    80204f46:	ffffd097          	auipc	ra,0xffffd
    80204f4a:	e56080e7          	jalr	-426(ra) # 80201d9c <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204f4e:	058ab783          	ld	a5,88(s5)
    80204f52:	83b1                	srli	a5,a5,0xc
    80204f54:	577d                	li	a4,-1
    80204f56:	177e                	slli	a4,a4,0x3f
    80204f58:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204f5a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204f5e:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204f62:	4581                	li	a1,0
    80204f64:	854e                	mv	a0,s3
    80204f66:	ffffc097          	auipc	ra,0xffffc
    80204f6a:	760080e7          	jalr	1888(ra) # 802016c6 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204f6e:	0004851b          	sext.w	a0,s1
    80204f72:	79fe                	ld	s3,504(sp)
    80204f74:	7a5e                	ld	s4,496(sp)
    80204f76:	7abe                	ld	s5,488(sp)
    80204f78:	7b1e                	ld	s6,480(sp)
    80204f7a:	6bfe                	ld	s7,472(sp)
    80204f7c:	6c5e                	ld	s8,464(sp)
    80204f7e:	6cbe                	ld	s9,456(sp)
    80204f80:	6d1e                	ld	s10,448(sp)
    80204f82:	7dfa                	ld	s11,440(sp)
    80204f84:	a0b9                	j	80204fd2 <exec+0x3de>
    80204f86:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    80204f8a:	e0043583          	ld	a1,-512(s0)
    80204f8e:	855e                	mv	a0,s7
    80204f90:	ffffd097          	auipc	ra,0xffffd
    80204f94:	e0c080e7          	jalr	-500(ra) # 80201d9c <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204f98:	4581                	li	a1,0
    80204f9a:	855a                	mv	a0,s6
    80204f9c:	ffffc097          	auipc	ra,0xffffc
    80204fa0:	72a080e7          	jalr	1834(ra) # 802016c6 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204fa4:	557d                	li	a0,-1
  if(ep){
    80204fa6:	06098f63          	beqz	s3,80205024 <exec+0x430>
    80204faa:	7a5e                	ld	s4,496(sp)
    80204fac:	7abe                	ld	s5,488(sp)
    80204fae:	6bfe                	ld	s7,472(sp)
    80204fb0:	6c5e                	ld	s8,464(sp)
    80204fb2:	6cbe                	ld	s9,456(sp)
    80204fb4:	6d1e                	ld	s10,448(sp)
    80204fb6:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80204fb8:	854e                	mv	a0,s3
    80204fba:	00003097          	auipc	ra,0x3
    80204fbe:	9bc080e7          	jalr	-1604(ra) # 80207976 <eunlock>
    eput(ep);
    80204fc2:	854e                	mv	a0,s3
    80204fc4:	00003097          	auipc	ra,0x3
    80204fc8:	a00080e7          	jalr	-1536(ra) # 802079c4 <eput>
  return -1;
    80204fcc:	557d                	li	a0,-1
    80204fce:	79fe                	ld	s3,504(sp)
    80204fd0:	7b1e                	ld	s6,480(sp)
}
    80204fd2:	21813083          	ld	ra,536(sp)
    80204fd6:	21013403          	ld	s0,528(sp)
    80204fda:	20813483          	ld	s1,520(sp)
    80204fde:	20013903          	ld	s2,512(sp)
    80204fe2:	22010113          	addi	sp,sp,544
    80204fe6:	8082                	ret
    80204fe8:	e0943023          	sd	s1,-512(s0)
    80204fec:	bf79                	j	80204f8a <exec+0x396>
    80204fee:	e0943023          	sd	s1,-512(s0)
    80204ff2:	bf61                	j	80204f8a <exec+0x396>
    80204ff4:	e0943023          	sd	s1,-512(s0)
    80204ff8:	bf49                	j	80204f8a <exec+0x396>
  ep = 0;
    80204ffa:	4981                	li	s3,0
    80204ffc:	b779                	j	80204f8a <exec+0x396>
    80204ffe:	4981                	li	s3,0
  if(pagetable)
    80205000:	b769                	j	80204f8a <exec+0x396>
    return -1;
    80205002:	557d                	li	a0,-1
    80205004:	b7f9                	j	80204fd2 <exec+0x3de>
  sz = sz1;
    80205006:	e0043983          	ld	s3,-512(s0)
    8020500a:	b529                	j	80204e14 <exec+0x220>
    8020500c:	6bfe                	ld	s7,472(sp)
    8020500e:	b9b5                	j	80204c8a <exec+0x96>
    kvmfree(kpagetable, 0);
    80205010:	4581                	li	a1,0
    80205012:	855a                	mv	a0,s6
    80205014:	ffffc097          	auipc	ra,0xffffc
    80205018:	6b2080e7          	jalr	1714(ra) # 802016c6 <kvmfree>
  return -1;
    8020501c:	557d                	li	a0,-1
    8020501e:	79fe                	ld	s3,504(sp)
    80205020:	7b1e                	ld	s6,480(sp)
    80205022:	bf45                	j	80204fd2 <exec+0x3de>
    80205024:	79fe                	ld	s3,504(sp)
    80205026:	7a5e                	ld	s4,496(sp)
    80205028:	7abe                	ld	s5,488(sp)
    8020502a:	7b1e                	ld	s6,480(sp)
    8020502c:	6bfe                	ld	s7,472(sp)
    8020502e:	6c5e                	ld	s8,464(sp)
    80205030:	6cbe                	ld	s9,456(sp)
    80205032:	6d1e                	ld	s10,448(sp)
    80205034:	7dfa                	ld	s11,440(sp)
    80205036:	bf71                	j	80204fd2 <exec+0x3de>

0000000080205038 <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80205038:	7179                	addi	sp,sp,-48
    8020503a:	f406                	sd	ra,40(sp)
    8020503c:	f022                	sd	s0,32(sp)
    8020503e:	ec26                	sd	s1,24(sp)
    80205040:	e84a                	sd	s2,16(sp)
    80205042:	1800                	addi	s0,sp,48
    80205044:	892e                	mv	s2,a1
    80205046:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80205048:	fdc40593          	addi	a1,s0,-36
    8020504c:	ffffe097          	auipc	ra,0xffffe
    80205050:	35a080e7          	jalr	858(ra) # 802033a6 <argint>
    80205054:	04054063          	bltz	a0,80205094 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80205058:	fdc42703          	lw	a4,-36(s0)
    8020505c:	47bd                	li	a5,15
    8020505e:	02e7ed63          	bltu	a5,a4,80205098 <argfd+0x60>
    80205062:	ffffd097          	auipc	ra,0xffffd
    80205066:	bba080e7          	jalr	-1094(ra) # 80201c1c <myproc>
    8020506a:	fdc42703          	lw	a4,-36(s0)
    8020506e:	01a70793          	addi	a5,a4,26
    80205072:	078e                	slli	a5,a5,0x3
    80205074:	953e                	add	a0,a0,a5
    80205076:	651c                	ld	a5,8(a0)
    80205078:	c395                	beqz	a5,8020509c <argfd+0x64>
    return -1;
  if(pfd)
    8020507a:	00090463          	beqz	s2,80205082 <argfd+0x4a>
    *pfd = fd;
    8020507e:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80205082:	4501                	li	a0,0
  if(pf)
    80205084:	c091                	beqz	s1,80205088 <argfd+0x50>
    *pf = f;
    80205086:	e09c                	sd	a5,0(s1)
}
    80205088:	70a2                	ld	ra,40(sp)
    8020508a:	7402                	ld	s0,32(sp)
    8020508c:	64e2                	ld	s1,24(sp)
    8020508e:	6942                	ld	s2,16(sp)
    80205090:	6145                	addi	sp,sp,48
    80205092:	8082                	ret
    return -1;
    80205094:	557d                	li	a0,-1
    80205096:	bfcd                	j	80205088 <argfd+0x50>
    return -1;
    80205098:	557d                	li	a0,-1
    8020509a:	b7fd                	j	80205088 <argfd+0x50>
    8020509c:	557d                	li	a0,-1
    8020509e:	b7ed                	j	80205088 <argfd+0x50>

00000000802050a0 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    802050a0:	1101                	addi	sp,sp,-32
    802050a2:	ec06                	sd	ra,24(sp)
    802050a4:	e822                	sd	s0,16(sp)
    802050a6:	e426                	sd	s1,8(sp)
    802050a8:	1000                	addi	s0,sp,32
    802050aa:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    802050ac:	ffffd097          	auipc	ra,0xffffd
    802050b0:	b70080e7          	jalr	-1168(ra) # 80201c1c <myproc>
    802050b4:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    802050b6:	0d850793          	addi	a5,a0,216
    802050ba:	4501                	li	a0,0
    802050bc:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    802050be:	6398                	ld	a4,0(a5)
    802050c0:	cb19                	beqz	a4,802050d6 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    802050c2:	2505                	addiw	a0,a0,1
    802050c4:	07a1                	addi	a5,a5,8
    802050c6:	fed51ce3          	bne	a0,a3,802050be <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    802050ca:	557d                	li	a0,-1
}
    802050cc:	60e2                	ld	ra,24(sp)
    802050ce:	6442                	ld	s0,16(sp)
    802050d0:	64a2                	ld	s1,8(sp)
    802050d2:	6105                	addi	sp,sp,32
    802050d4:	8082                	ret
      p->ofile[fd] = f;
    802050d6:	01a50793          	addi	a5,a0,26
    802050da:	078e                	slli	a5,a5,0x3
    802050dc:	963e                	add	a2,a2,a5
    802050de:	e604                	sd	s1,8(a2)
      return fd;
    802050e0:	b7f5                	j	802050cc <fdalloc+0x2c>

00000000802050e2 <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    802050e2:	7109                	addi	sp,sp,-384
    802050e4:	fe86                	sd	ra,376(sp)
    802050e6:	faa2                	sd	s0,368(sp)
    802050e8:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    802050ea:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    802050ee:	e8440693          	addi	a3,s0,-380
    802050f2:	04000613          	li	a2,64
    802050f6:	e8840593          	addi	a1,s0,-376
    802050fa:	00003097          	auipc	ra,0x3
    802050fe:	a34080e7          	jalr	-1484(ra) # 80207b2e <enext>
  return ret == -1;
    80205102:	0505                	addi	a0,a0,1
}
    80205104:	00153513          	seqz	a0,a0
    80205108:	70f6                	ld	ra,376(sp)
    8020510a:	7456                	ld	s0,368(sp)
    8020510c:	6119                	addi	sp,sp,384
    8020510e:	8082                	ret

0000000080205110 <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80205110:	7179                	addi	sp,sp,-48
    80205112:	f406                	sd	ra,40(sp)
    80205114:	f022                	sd	s0,32(sp)
    80205116:	ec26                	sd	s1,24(sp)
    80205118:	e84a                	sd	s2,16(sp)
    8020511a:	1800                	addi	s0,sp,48
    8020511c:	84ae                	mv	s1,a1
    8020511e:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80205120:	cd29                	beqz	a0,8020517a <get_abspath+0x6a>
    80205122:	e44e                	sd	s3,8(sp)
    80205124:	89aa                	mv	s3,a0
    80205126:	12053503          	ld	a0,288(a0)
    8020512a:	c539                	beqz	a0,80205178 <get_abspath+0x68>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    8020512c:	00000097          	auipc	ra,0x0
    80205130:	fe4080e7          	jalr	-28(ra) # 80205110 <get_abspath>
    80205134:	06054963          	bltz	a0,802051a6 <get_abspath+0x96>
    int len = strlen(buf);
    80205138:	8526                	mv	a0,s1
    8020513a:	ffffb097          	auipc	ra,0xffffb
    8020513e:	7cc080e7          	jalr	1996(ra) # 80200906 <strlen>
    80205142:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    80205144:	4705                	li	a4,1
    80205146:	00a75e63          	bge	a4,a0,80205162 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    8020514a:	2505                	addiw	a0,a0,1
    8020514c:	07255063          	bge	a0,s2,802051ac <get_abspath+0x9c>
        buf[len++] = '/';
    80205150:	97a6                	add	a5,a5,s1
    80205152:	02f00713          	li	a4,47
    80205156:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    8020515a:	00a487b3          	add	a5,s1,a0
    8020515e:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80205162:	40a9063b          	subw	a2,s2,a0
    80205166:	85ce                	mv	a1,s3
    80205168:	9526                	add	a0,a0,s1
    8020516a:	ffffb097          	auipc	ra,0xffffb
    8020516e:	76a080e7          	jalr	1898(ra) # 802008d4 <safestrcpy>
    return 0;
    80205172:	4501                	li	a0,0
    80205174:	69a2                	ld	s3,8(sp)
    80205176:	a005                	j	80205196 <get_abspath+0x86>
    80205178:	69a2                	ld	s3,8(sp)
        if (size < 2) return -1;
    8020517a:	4785                	li	a5,1
    8020517c:	0327d363          	bge	a5,s2,802051a2 <get_abspath+0x92>
        strncpy(buf, "/", size);
    80205180:	864a                	mv	a2,s2
    80205182:	00005597          	auipc	a1,0x5
    80205186:	4a658593          	addi	a1,a1,1190 # 8020a628 <etext+0x628>
    8020518a:	8526                	mv	a0,s1
    8020518c:	ffffb097          	auipc	ra,0xffffb
    80205190:	70c080e7          	jalr	1804(ra) # 80200898 <strncpy>
        return 0;
    80205194:	4501                	li	a0,0
}
    80205196:	70a2                	ld	ra,40(sp)
    80205198:	7402                	ld	s0,32(sp)
    8020519a:	64e2                	ld	s1,24(sp)
    8020519c:	6942                	ld	s2,16(sp)
    8020519e:	6145                	addi	sp,sp,48
    802051a0:	8082                	ret
        if (size < 2) return -1;
    802051a2:	557d                	li	a0,-1
    802051a4:	bfcd                	j	80205196 <get_abspath+0x86>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    802051a6:	557d                	li	a0,-1
    802051a8:	69a2                	ld	s3,8(sp)
    802051aa:	b7f5                	j	80205196 <get_abspath+0x86>
        if (len + 1 >= size) return -1;
    802051ac:	557d                	li	a0,-1
    802051ae:	69a2                	ld	s3,8(sp)
    802051b0:	b7dd                	j	80205196 <get_abspath+0x86>

00000000802051b2 <sys_dup>:
{
    802051b2:	7179                	addi	sp,sp,-48
    802051b4:	f406                	sd	ra,40(sp)
    802051b6:	f022                	sd	s0,32(sp)
    802051b8:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    802051ba:	fd840613          	addi	a2,s0,-40
    802051be:	4581                	li	a1,0
    802051c0:	4501                	li	a0,0
    802051c2:	00000097          	auipc	ra,0x0
    802051c6:	e76080e7          	jalr	-394(ra) # 80205038 <argfd>
    return -1;
    802051ca:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802051cc:	02054763          	bltz	a0,802051fa <sys_dup+0x48>
    802051d0:	ec26                	sd	s1,24(sp)
    802051d2:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802051d4:	fd843903          	ld	s2,-40(s0)
    802051d8:	854a                	mv	a0,s2
    802051da:	00000097          	auipc	ra,0x0
    802051de:	ec6080e7          	jalr	-314(ra) # 802050a0 <fdalloc>
    802051e2:	84aa                	mv	s1,a0
    return -1;
    802051e4:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    802051e6:	00054f63          	bltz	a0,80205204 <sys_dup+0x52>
  filedup(f);
    802051ea:	854a                	mv	a0,s2
    802051ec:	fffff097          	auipc	ra,0xfffff
    802051f0:	2b0080e7          	jalr	688(ra) # 8020449c <filedup>
  return fd;
    802051f4:	87a6                	mv	a5,s1
    802051f6:	64e2                	ld	s1,24(sp)
    802051f8:	6942                	ld	s2,16(sp)
}
    802051fa:	853e                	mv	a0,a5
    802051fc:	70a2                	ld	ra,40(sp)
    802051fe:	7402                	ld	s0,32(sp)
    80205200:	6145                	addi	sp,sp,48
    80205202:	8082                	ret
    80205204:	64e2                	ld	s1,24(sp)
    80205206:	6942                	ld	s2,16(sp)
    80205208:	bfcd                	j	802051fa <sys_dup+0x48>

000000008020520a <sys_dup2>:
{
    8020520a:	7179                	addi	sp,sp,-48
    8020520c:	f406                	sd	ra,40(sp)
    8020520e:	f022                	sd	s0,32(sp)
    80205210:	ec26                	sd	s1,24(sp)
    80205212:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80205214:	ffffd097          	auipc	ra,0xffffd
    80205218:	a08080e7          	jalr	-1528(ra) # 80201c1c <myproc>
    8020521c:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    8020521e:	fd040613          	addi	a2,s0,-48
    80205222:	fdc40593          	addi	a1,s0,-36
    80205226:	4501                	li	a0,0
    80205228:	00000097          	auipc	ra,0x0
    8020522c:	e10080e7          	jalr	-496(ra) # 80205038 <argfd>
    return -1;
    80205230:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205232:	06054063          	bltz	a0,80205292 <sys_dup2+0x88>
    80205236:	fd840593          	addi	a1,s0,-40
    8020523a:	4505                	li	a0,1
    8020523c:	ffffe097          	auipc	ra,0xffffe
    80205240:	16a080e7          	jalr	362(ra) # 802033a6 <argint>
    80205244:	04054f63          	bltz	a0,802052a2 <sys_dup2+0x98>
  if(newfd < 0 || newfd >= NOFILE)
    80205248:	fd842783          	lw	a5,-40(s0)
    8020524c:	0007861b          	sext.w	a2,a5
    80205250:	46bd                	li	a3,15
    return -1;
    80205252:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    80205254:	02c6ef63          	bltu	a3,a2,80205292 <sys_dup2+0x88>
  if(oldfd == newfd)
    80205258:	fdc42703          	lw	a4,-36(s0)
    8020525c:	04f70163          	beq	a4,a5,8020529e <sys_dup2+0x94>
  if(p->ofile[newfd]){
    80205260:	078e                	slli	a5,a5,0x3
    80205262:	97a6                	add	a5,a5,s1
    80205264:	6fe8                	ld	a0,216(a5)
    80205266:	c519                	beqz	a0,80205274 <sys_dup2+0x6a>
    p->ofile[newfd] = 0;
    80205268:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    8020526c:	fffff097          	auipc	ra,0xfffff
    80205270:	282080e7          	jalr	642(ra) # 802044ee <fileclose>
  p->ofile[newfd] = f;
    80205274:	fd043503          	ld	a0,-48(s0)
    80205278:	fd842703          	lw	a4,-40(s0)
    8020527c:	0769                	addi	a4,a4,26
    8020527e:	070e                	slli	a4,a4,0x3
    80205280:	00e487b3          	add	a5,s1,a4
    80205284:	e788                	sd	a0,8(a5)
  filedup(f);
    80205286:	fffff097          	auipc	ra,0xfffff
    8020528a:	216080e7          	jalr	534(ra) # 8020449c <filedup>
  return newfd;
    8020528e:	fd842703          	lw	a4,-40(s0)
}
    80205292:	853a                	mv	a0,a4
    80205294:	70a2                	ld	ra,40(sp)
    80205296:	7402                	ld	s0,32(sp)
    80205298:	64e2                	ld	s1,24(sp)
    8020529a:	6145                	addi	sp,sp,48
    8020529c:	8082                	ret
    return newfd;
    8020529e:	873e                	mv	a4,a5
    802052a0:	bfcd                	j	80205292 <sys_dup2+0x88>
    return -1;
    802052a2:	577d                	li	a4,-1
    802052a4:	b7fd                	j	80205292 <sys_dup2+0x88>

00000000802052a6 <sys_dup3>:
{
    802052a6:	7179                	addi	sp,sp,-48
    802052a8:	f406                	sd	ra,40(sp)
    802052aa:	f022                	sd	s0,32(sp)
    802052ac:	ec26                	sd	s1,24(sp)
    802052ae:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802052b0:	ffffd097          	auipc	ra,0xffffd
    802052b4:	96c080e7          	jalr	-1684(ra) # 80201c1c <myproc>
    802052b8:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802052ba:	fd040613          	addi	a2,s0,-48
    802052be:	fdc40593          	addi	a1,s0,-36
    802052c2:	4501                	li	a0,0
    802052c4:	00000097          	auipc	ra,0x0
    802052c8:	d74080e7          	jalr	-652(ra) # 80205038 <argfd>
    return -1;
    802052cc:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802052ce:	06054063          	bltz	a0,8020532e <sys_dup3+0x88>
    802052d2:	fd840593          	addi	a1,s0,-40
    802052d6:	4505                	li	a0,1
    802052d8:	ffffe097          	auipc	ra,0xffffe
    802052dc:	0ce080e7          	jalr	206(ra) # 802033a6 <argint>
    802052e0:	04054d63          	bltz	a0,8020533a <sys_dup3+0x94>
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    802052e4:	fd842783          	lw	a5,-40(s0)
    802052e8:	0007861b          	sext.w	a2,a5
    802052ec:	46bd                	li	a3,15
    return -1;
    802052ee:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    802052f0:	02c6ef63          	bltu	a3,a2,8020532e <sys_dup3+0x88>
    802052f4:	fdc42703          	lw	a4,-36(s0)
    802052f8:	04f70363          	beq	a4,a5,8020533e <sys_dup3+0x98>
  if(p->ofile[newfd]) {
    802052fc:	078e                	slli	a5,a5,0x3
    802052fe:	97a6                	add	a5,a5,s1
    80205300:	6fe8                	ld	a0,216(a5)
    80205302:	c519                	beqz	a0,80205310 <sys_dup3+0x6a>
    p->ofile[newfd] = 0;
    80205304:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    80205308:	fffff097          	auipc	ra,0xfffff
    8020530c:	1e6080e7          	jalr	486(ra) # 802044ee <fileclose>
  p->ofile[newfd] = f;
    80205310:	fd043503          	ld	a0,-48(s0)
    80205314:	fd842703          	lw	a4,-40(s0)
    80205318:	0769                	addi	a4,a4,26
    8020531a:	070e                	slli	a4,a4,0x3
    8020531c:	00e487b3          	add	a5,s1,a4
    80205320:	e788                	sd	a0,8(a5)
  filedup(f);
    80205322:	fffff097          	auipc	ra,0xfffff
    80205326:	17a080e7          	jalr	378(ra) # 8020449c <filedup>
  return newfd;
    8020532a:	fd842703          	lw	a4,-40(s0)
}
    8020532e:	853a                	mv	a0,a4
    80205330:	70a2                	ld	ra,40(sp)
    80205332:	7402                	ld	s0,32(sp)
    80205334:	64e2                	ld	s1,24(sp)
    80205336:	6145                	addi	sp,sp,48
    80205338:	8082                	ret
    return -1;
    8020533a:	577d                	li	a4,-1
    8020533c:	bfcd                	j	8020532e <sys_dup3+0x88>
    return -1;
    8020533e:	577d                	li	a4,-1
    80205340:	b7fd                	j	8020532e <sys_dup3+0x88>

0000000080205342 <sys_read>:
{
    80205342:	7179                	addi	sp,sp,-48
    80205344:	f406                	sd	ra,40(sp)
    80205346:	f022                	sd	s0,32(sp)
    80205348:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020534a:	fe840613          	addi	a2,s0,-24
    8020534e:	4581                	li	a1,0
    80205350:	4501                	li	a0,0
    80205352:	00000097          	auipc	ra,0x0
    80205356:	ce6080e7          	jalr	-794(ra) # 80205038 <argfd>
    return -1;
    8020535a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020535c:	04054163          	bltz	a0,8020539e <sys_read+0x5c>
    80205360:	fe440593          	addi	a1,s0,-28
    80205364:	4509                	li	a0,2
    80205366:	ffffe097          	auipc	ra,0xffffe
    8020536a:	040080e7          	jalr	64(ra) # 802033a6 <argint>
    return -1;
    8020536e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205370:	02054763          	bltz	a0,8020539e <sys_read+0x5c>
    80205374:	fd840593          	addi	a1,s0,-40
    80205378:	4505                	li	a0,1
    8020537a:	ffffe097          	auipc	ra,0xffffe
    8020537e:	08e080e7          	jalr	142(ra) # 80203408 <argaddr>
    return -1;
    80205382:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205384:	00054d63          	bltz	a0,8020539e <sys_read+0x5c>
  return fileread(f, p, n);
    80205388:	fe442603          	lw	a2,-28(s0)
    8020538c:	fd843583          	ld	a1,-40(s0)
    80205390:	fe843503          	ld	a0,-24(s0)
    80205394:	fffff097          	auipc	ra,0xfffff
    80205398:	28e080e7          	jalr	654(ra) # 80204622 <fileread>
    8020539c:	87aa                	mv	a5,a0
}
    8020539e:	853e                	mv	a0,a5
    802053a0:	70a2                	ld	ra,40(sp)
    802053a2:	7402                	ld	s0,32(sp)
    802053a4:	6145                	addi	sp,sp,48
    802053a6:	8082                	ret

00000000802053a8 <sys_write>:
{
    802053a8:	7179                	addi	sp,sp,-48
    802053aa:	f406                	sd	ra,40(sp)
    802053ac:	f022                	sd	s0,32(sp)
    802053ae:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802053b0:	fe840613          	addi	a2,s0,-24
    802053b4:	4581                	li	a1,0
    802053b6:	4501                	li	a0,0
    802053b8:	00000097          	auipc	ra,0x0
    802053bc:	c80080e7          	jalr	-896(ra) # 80205038 <argfd>
    return -1;
    802053c0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802053c2:	04054163          	bltz	a0,80205404 <sys_write+0x5c>
    802053c6:	fe440593          	addi	a1,s0,-28
    802053ca:	4509                	li	a0,2
    802053cc:	ffffe097          	auipc	ra,0xffffe
    802053d0:	fda080e7          	jalr	-38(ra) # 802033a6 <argint>
    return -1;
    802053d4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802053d6:	02054763          	bltz	a0,80205404 <sys_write+0x5c>
    802053da:	fd840593          	addi	a1,s0,-40
    802053de:	4505                	li	a0,1
    802053e0:	ffffe097          	auipc	ra,0xffffe
    802053e4:	028080e7          	jalr	40(ra) # 80203408 <argaddr>
    return -1;
    802053e8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802053ea:	00054d63          	bltz	a0,80205404 <sys_write+0x5c>
  return filewrite(f, p, n);
    802053ee:	fe442603          	lw	a2,-28(s0)
    802053f2:	fd843583          	ld	a1,-40(s0)
    802053f6:	fe843503          	ld	a0,-24(s0)
    802053fa:	fffff097          	auipc	ra,0xfffff
    802053fe:	2fa080e7          	jalr	762(ra) # 802046f4 <filewrite>
    80205402:	87aa                	mv	a5,a0
}
    80205404:	853e                	mv	a0,a5
    80205406:	70a2                	ld	ra,40(sp)
    80205408:	7402                	ld	s0,32(sp)
    8020540a:	6145                	addi	sp,sp,48
    8020540c:	8082                	ret

000000008020540e <sys_close>:
{
    8020540e:	1101                	addi	sp,sp,-32
    80205410:	ec06                	sd	ra,24(sp)
    80205412:	e822                	sd	s0,16(sp)
    80205414:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80205416:	fe040613          	addi	a2,s0,-32
    8020541a:	fec40593          	addi	a1,s0,-20
    8020541e:	4501                	li	a0,0
    80205420:	00000097          	auipc	ra,0x0
    80205424:	c18080e7          	jalr	-1000(ra) # 80205038 <argfd>
    return -1;
    80205428:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    8020542a:	02054463          	bltz	a0,80205452 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    8020542e:	ffffc097          	auipc	ra,0xffffc
    80205432:	7ee080e7          	jalr	2030(ra) # 80201c1c <myproc>
    80205436:	fec42783          	lw	a5,-20(s0)
    8020543a:	07e9                	addi	a5,a5,26
    8020543c:	078e                	slli	a5,a5,0x3
    8020543e:	953e                	add	a0,a0,a5
    80205440:	00053423          	sd	zero,8(a0)
  fileclose(f);
    80205444:	fe043503          	ld	a0,-32(s0)
    80205448:	fffff097          	auipc	ra,0xfffff
    8020544c:	0a6080e7          	jalr	166(ra) # 802044ee <fileclose>
  return 0;
    80205450:	4781                	li	a5,0
}
    80205452:	853e                	mv	a0,a5
    80205454:	60e2                	ld	ra,24(sp)
    80205456:	6442                	ld	s0,16(sp)
    80205458:	6105                	addi	sp,sp,32
    8020545a:	8082                	ret

000000008020545c <sys_fstat>:
{
    8020545c:	1101                	addi	sp,sp,-32
    8020545e:	ec06                	sd	ra,24(sp)
    80205460:	e822                	sd	s0,16(sp)
    80205462:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205464:	fe840613          	addi	a2,s0,-24
    80205468:	4581                	li	a1,0
    8020546a:	4501                	li	a0,0
    8020546c:	00000097          	auipc	ra,0x0
    80205470:	bcc080e7          	jalr	-1076(ra) # 80205038 <argfd>
    return -1;
    80205474:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80205476:	02054563          	bltz	a0,802054a0 <sys_fstat+0x44>
    8020547a:	fe040593          	addi	a1,s0,-32
    8020547e:	4505                	li	a0,1
    80205480:	ffffe097          	auipc	ra,0xffffe
    80205484:	f88080e7          	jalr	-120(ra) # 80203408 <argaddr>
    return -1;
    80205488:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020548a:	00054b63          	bltz	a0,802054a0 <sys_fstat+0x44>
  return filestat(f, st);
    8020548e:	fe043583          	ld	a1,-32(s0)
    80205492:	fe843503          	ld	a0,-24(s0)
    80205496:	fffff097          	auipc	ra,0xfffff
    8020549a:	128080e7          	jalr	296(ra) # 802045be <filestat>
    8020549e:	87aa                	mv	a5,a0
}
    802054a0:	853e                	mv	a0,a5
    802054a2:	60e2                	ld	ra,24(sp)
    802054a4:	6442                	ld	s0,16(sp)
    802054a6:	6105                	addi	sp,sp,32
    802054a8:	8082                	ret

00000000802054aa <create>:
{
    802054aa:	7169                	addi	sp,sp,-304
    802054ac:	f606                	sd	ra,296(sp)
    802054ae:	f222                	sd	s0,288(sp)
    802054b0:	ee26                	sd	s1,280(sp)
    802054b2:	ea4a                	sd	s2,272(sp)
    802054b4:	e64e                	sd	s3,264(sp)
    802054b6:	1a00                	addi	s0,sp,304
    802054b8:	89ae                	mv	s3,a1
  if((dp = enameparent(path, name)) == NULL)
    802054ba:	ed040593          	addi	a1,s0,-304
    802054be:	00003097          	auipc	ra,0x3
    802054c2:	cc6080e7          	jalr	-826(ra) # 80208184 <enameparent>
    802054c6:	84aa                	mv	s1,a0
    802054c8:	c545                	beqz	a0,80205570 <create+0xc6>
  elock(dp);
    802054ca:	00002097          	auipc	ra,0x2
    802054ce:	476080e7          	jalr	1142(ra) # 80207940 <elock>
  if (type == T_DIR) {
    802054d2:	fff98613          	addi	a2,s3,-1
    802054d6:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    802054da:	0612                	slli	a2,a2,0x4
    802054dc:	ed040593          	addi	a1,s0,-304
    802054e0:	8526                	mv	a0,s1
    802054e2:	00003097          	auipc	ra,0x3
    802054e6:	990080e7          	jalr	-1648(ra) # 80207e72 <ealloc>
    802054ea:	892a                	mv	s2,a0
    802054ec:	c131                	beqz	a0,80205530 <create+0x86>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802054ee:	4785                	li	a5,1
    802054f0:	04f98b63          	beq	s3,a5,80205546 <create+0x9c>
    802054f4:	4789                	li	a5,2
    802054f6:	00f99663          	bne	s3,a5,80205502 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    802054fa:	10054783          	lbu	a5,256(a0)
    802054fe:	8bc1                	andi	a5,a5,16
    80205500:	e7b9                	bnez	a5,8020554e <create+0xa4>
  eunlock(dp);
    80205502:	8526                	mv	a0,s1
    80205504:	00002097          	auipc	ra,0x2
    80205508:	472080e7          	jalr	1138(ra) # 80207976 <eunlock>
  eput(dp);
    8020550c:	8526                	mv	a0,s1
    8020550e:	00002097          	auipc	ra,0x2
    80205512:	4b6080e7          	jalr	1206(ra) # 802079c4 <eput>
  elock(ep);
    80205516:	854a                	mv	a0,s2
    80205518:	00002097          	auipc	ra,0x2
    8020551c:	428080e7          	jalr	1064(ra) # 80207940 <elock>
}
    80205520:	854a                	mv	a0,s2
    80205522:	70b2                	ld	ra,296(sp)
    80205524:	7412                	ld	s0,288(sp)
    80205526:	64f2                	ld	s1,280(sp)
    80205528:	6952                	ld	s2,272(sp)
    8020552a:	69b2                	ld	s3,264(sp)
    8020552c:	6155                	addi	sp,sp,304
    8020552e:	8082                	ret
    eunlock(dp);
    80205530:	8526                	mv	a0,s1
    80205532:	00002097          	auipc	ra,0x2
    80205536:	444080e7          	jalr	1092(ra) # 80207976 <eunlock>
    eput(dp);
    8020553a:	8526                	mv	a0,s1
    8020553c:	00002097          	auipc	ra,0x2
    80205540:	488080e7          	jalr	1160(ra) # 802079c4 <eput>
    return NULL;
    80205544:	bff1                	j	80205520 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205546:	10054783          	lbu	a5,256(a0)
    8020554a:	8bc1                	andi	a5,a5,16
    8020554c:	fbdd                	bnez	a5,80205502 <create+0x58>
    eunlock(dp);
    8020554e:	8526                	mv	a0,s1
    80205550:	00002097          	auipc	ra,0x2
    80205554:	426080e7          	jalr	1062(ra) # 80207976 <eunlock>
    eput(ep);
    80205558:	854a                	mv	a0,s2
    8020555a:	00002097          	auipc	ra,0x2
    8020555e:	46a080e7          	jalr	1130(ra) # 802079c4 <eput>
    eput(dp);
    80205562:	8526                	mv	a0,s1
    80205564:	00002097          	auipc	ra,0x2
    80205568:	460080e7          	jalr	1120(ra) # 802079c4 <eput>
    return NULL;
    8020556c:	4901                	li	s2,0
    8020556e:	bf4d                	j	80205520 <create+0x76>
    return NULL;
    80205570:	892a                	mv	s2,a0
    80205572:	b77d                	j	80205520 <create+0x76>

0000000080205574 <sys_open>:
{
    80205574:	7129                	addi	sp,sp,-320
    80205576:	fe06                	sd	ra,312(sp)
    80205578:	fa22                	sd	s0,304(sp)
    8020557a:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    8020557c:	10400613          	li	a2,260
    80205580:	ec840593          	addi	a1,s0,-312
    80205584:	4501                	li	a0,0
    80205586:	ffffe097          	auipc	ra,0xffffe
    8020558a:	ea4080e7          	jalr	-348(ra) # 8020342a <argstr>
    8020558e:	87aa                	mv	a5,a0
    return -1;
    80205590:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80205592:	0a07c463          	bltz	a5,8020563a <sys_open+0xc6>
    80205596:	ec440593          	addi	a1,s0,-316
    8020559a:	4505                	li	a0,1
    8020559c:	ffffe097          	auipc	ra,0xffffe
    802055a0:	e0a080e7          	jalr	-502(ra) # 802033a6 <argint>
    802055a4:	10054963          	bltz	a0,802056b6 <sys_open+0x142>
    802055a8:	f24a                	sd	s2,288(sp)
  if(omode & O_CREATE){
    802055aa:	ec442603          	lw	a2,-316(s0)
    802055ae:	20067793          	andi	a5,a2,512
    802055b2:	cbc1                	beqz	a5,80205642 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802055b4:	4589                	li	a1,2
    802055b6:	ec840513          	addi	a0,s0,-312
    802055ba:	00000097          	auipc	ra,0x0
    802055be:	ef0080e7          	jalr	-272(ra) # 802054aa <create>
    802055c2:	892a                	mv	s2,a0
    if(ep == NULL){
    802055c4:	c97d                	beqz	a0,802056ba <sys_open+0x146>
    802055c6:	ee4e                	sd	s3,280(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    802055c8:	fffff097          	auipc	ra,0xfffff
    802055cc:	e6a080e7          	jalr	-406(ra) # 80204432 <filealloc>
    802055d0:	89aa                	mv	s3,a0
    802055d2:	cd55                	beqz	a0,8020568e <sys_open+0x11a>
    802055d4:	f626                	sd	s1,296(sp)
    802055d6:	00000097          	auipc	ra,0x0
    802055da:	aca080e7          	jalr	-1334(ra) # 802050a0 <fdalloc>
    802055de:	84aa                	mv	s1,a0
    802055e0:	0a054163          	bltz	a0,80205682 <sys_open+0x10e>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    802055e4:	10094783          	lbu	a5,256(s2)
    802055e8:	8bc1                	andi	a5,a5,16
    802055ea:	e791                	bnez	a5,802055f6 <sys_open+0x82>
    802055ec:	ec442783          	lw	a5,-316(s0)
    802055f0:	4007f793          	andi	a5,a5,1024
    802055f4:	ebdd                	bnez	a5,802056aa <sys_open+0x136>
  f->type = FD_ENTRY;
    802055f6:	4789                	li	a5,2
    802055f8:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    802055fc:	ec442783          	lw	a5,-316(s0)
    80205600:	0047f693          	andi	a3,a5,4
    80205604:	4701                	li	a4,0
    80205606:	c299                	beqz	a3,8020560c <sys_open+0x98>
    80205608:	10892703          	lw	a4,264(s2)
    8020560c:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80205610:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80205614:	0017c713          	xori	a4,a5,1
    80205618:	8b05                	andi	a4,a4,1
    8020561a:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020561e:	8b8d                	andi	a5,a5,3
    80205620:	00f037b3          	snez	a5,a5
    80205624:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205628:	854a                	mv	a0,s2
    8020562a:	00002097          	auipc	ra,0x2
    8020562e:	34c080e7          	jalr	844(ra) # 80207976 <eunlock>
  return fd;
    80205632:	8526                	mv	a0,s1
    80205634:	74b2                	ld	s1,296(sp)
    80205636:	7912                	ld	s2,288(sp)
    80205638:	69f2                	ld	s3,280(sp)
}
    8020563a:	70f2                	ld	ra,312(sp)
    8020563c:	7452                	ld	s0,304(sp)
    8020563e:	6131                	addi	sp,sp,320
    80205640:	8082                	ret
    if((ep = ename(path)) == NULL){
    80205642:	ec840513          	addi	a0,s0,-312
    80205646:	00003097          	auipc	ra,0x3
    8020564a:	b20080e7          	jalr	-1248(ra) # 80208166 <ename>
    8020564e:	892a                	mv	s2,a0
    80205650:	c925                	beqz	a0,802056c0 <sys_open+0x14c>
    elock(ep);
    80205652:	00002097          	auipc	ra,0x2
    80205656:	2ee080e7          	jalr	750(ra) # 80207940 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    8020565a:	10094783          	lbu	a5,256(s2)
    8020565e:	8bc1                	andi	a5,a5,16
    80205660:	d3bd                	beqz	a5,802055c6 <sys_open+0x52>
    80205662:	ec442783          	lw	a5,-316(s0)
    80205666:	d3a5                	beqz	a5,802055c6 <sys_open+0x52>
      eunlock(ep);
    80205668:	854a                	mv	a0,s2
    8020566a:	00002097          	auipc	ra,0x2
    8020566e:	30c080e7          	jalr	780(ra) # 80207976 <eunlock>
      eput(ep);
    80205672:	854a                	mv	a0,s2
    80205674:	00002097          	auipc	ra,0x2
    80205678:	350080e7          	jalr	848(ra) # 802079c4 <eput>
      return -1;
    8020567c:	557d                	li	a0,-1
    8020567e:	7912                	ld	s2,288(sp)
    80205680:	bf6d                	j	8020563a <sys_open+0xc6>
      fileclose(f);
    80205682:	854e                	mv	a0,s3
    80205684:	fffff097          	auipc	ra,0xfffff
    80205688:	e6a080e7          	jalr	-406(ra) # 802044ee <fileclose>
    8020568c:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    8020568e:	854a                	mv	a0,s2
    80205690:	00002097          	auipc	ra,0x2
    80205694:	2e6080e7          	jalr	742(ra) # 80207976 <eunlock>
    eput(ep);
    80205698:	854a                	mv	a0,s2
    8020569a:	00002097          	auipc	ra,0x2
    8020569e:	32a080e7          	jalr	810(ra) # 802079c4 <eput>
    return -1;
    802056a2:	557d                	li	a0,-1
    802056a4:	7912                	ld	s2,288(sp)
    802056a6:	69f2                	ld	s3,280(sp)
    802056a8:	bf49                	j	8020563a <sys_open+0xc6>
    etrunc(ep);
    802056aa:	854a                	mv	a0,s2
    802056ac:	00002097          	auipc	ra,0x2
    802056b0:	22a080e7          	jalr	554(ra) # 802078d6 <etrunc>
    802056b4:	b789                	j	802055f6 <sys_open+0x82>
    return -1;
    802056b6:	557d                	li	a0,-1
    802056b8:	b749                	j	8020563a <sys_open+0xc6>
      return -1;
    802056ba:	557d                	li	a0,-1
    802056bc:	7912                	ld	s2,288(sp)
    802056be:	bfb5                	j	8020563a <sys_open+0xc6>
      return -1;
    802056c0:	557d                	li	a0,-1
    802056c2:	7912                	ld	s2,288(sp)
    802056c4:	bf9d                	j	8020563a <sys_open+0xc6>

00000000802056c6 <sys_mkdir>:
{
    802056c6:	7169                	addi	sp,sp,-304
    802056c8:	f606                	sd	ra,296(sp)
    802056ca:	f222                	sd	s0,288(sp)
    802056cc:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802056ce:	10400613          	li	a2,260
    802056d2:	ed840593          	addi	a1,s0,-296
    802056d6:	4501                	li	a0,0
    802056d8:	ffffe097          	auipc	ra,0xffffe
    802056dc:	d52080e7          	jalr	-686(ra) # 8020342a <argstr>
    return -1;
    802056e0:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802056e2:	02054863          	bltz	a0,80205712 <sys_mkdir+0x4c>
    802056e6:	ee26                	sd	s1,280(sp)
    802056e8:	4601                	li	a2,0
    802056ea:	4585                	li	a1,1
    802056ec:	ed840513          	addi	a0,s0,-296
    802056f0:	00000097          	auipc	ra,0x0
    802056f4:	dba080e7          	jalr	-582(ra) # 802054aa <create>
    802056f8:	84aa                	mv	s1,a0
    802056fa:	c10d                	beqz	a0,8020571c <sys_mkdir+0x56>
  eunlock(ep);
    802056fc:	00002097          	auipc	ra,0x2
    80205700:	27a080e7          	jalr	634(ra) # 80207976 <eunlock>
  eput(ep);
    80205704:	8526                	mv	a0,s1
    80205706:	00002097          	auipc	ra,0x2
    8020570a:	2be080e7          	jalr	702(ra) # 802079c4 <eput>
  return 0;
    8020570e:	4781                	li	a5,0
    80205710:	64f2                	ld	s1,280(sp)
}
    80205712:	853e                	mv	a0,a5
    80205714:	70b2                	ld	ra,296(sp)
    80205716:	7412                	ld	s0,288(sp)
    80205718:	6155                	addi	sp,sp,304
    8020571a:	8082                	ret
    return -1;
    8020571c:	57fd                	li	a5,-1
    8020571e:	64f2                	ld	s1,280(sp)
    80205720:	bfcd                	j	80205712 <sys_mkdir+0x4c>

0000000080205722 <sys_chdir>:
{
    80205722:	7169                	addi	sp,sp,-304
    80205724:	f606                	sd	ra,296(sp)
    80205726:	f222                	sd	s0,288(sp)
    80205728:	ea4a                	sd	s2,272(sp)
    8020572a:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    8020572c:	ffffc097          	auipc	ra,0xffffc
    80205730:	4f0080e7          	jalr	1264(ra) # 80201c1c <myproc>
    80205734:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205736:	10400613          	li	a2,260
    8020573a:	ed840593          	addi	a1,s0,-296
    8020573e:	4501                	li	a0,0
    80205740:	ffffe097          	auipc	ra,0xffffe
    80205744:	cea080e7          	jalr	-790(ra) # 8020342a <argstr>
    return -1;
    80205748:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    8020574a:	04054263          	bltz	a0,8020578e <sys_chdir+0x6c>
    8020574e:	ee26                	sd	s1,280(sp)
    80205750:	ed840513          	addi	a0,s0,-296
    80205754:	00003097          	auipc	ra,0x3
    80205758:	a12080e7          	jalr	-1518(ra) # 80208166 <ename>
    8020575c:	84aa                	mv	s1,a0
    8020575e:	c939                	beqz	a0,802057b4 <sys_chdir+0x92>
  elock(ep);
    80205760:	00002097          	auipc	ra,0x2
    80205764:	1e0080e7          	jalr	480(ra) # 80207940 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80205768:	1004c783          	lbu	a5,256(s1)
    8020576c:	8bc1                	andi	a5,a5,16
    8020576e:	c795                	beqz	a5,8020579a <sys_chdir+0x78>
  eunlock(ep);
    80205770:	8526                	mv	a0,s1
    80205772:	00002097          	auipc	ra,0x2
    80205776:	204080e7          	jalr	516(ra) # 80207976 <eunlock>
  eput(p->cwd);
    8020577a:	15893503          	ld	a0,344(s2)
    8020577e:	00002097          	auipc	ra,0x2
    80205782:	246080e7          	jalr	582(ra) # 802079c4 <eput>
  p->cwd = ep;
    80205786:	14993c23          	sd	s1,344(s2)
  return 0;
    8020578a:	4781                	li	a5,0
    8020578c:	64f2                	ld	s1,280(sp)
}
    8020578e:	853e                	mv	a0,a5
    80205790:	70b2                	ld	ra,296(sp)
    80205792:	7412                	ld	s0,288(sp)
    80205794:	6952                	ld	s2,272(sp)
    80205796:	6155                	addi	sp,sp,304
    80205798:	8082                	ret
    eunlock(ep);
    8020579a:	8526                	mv	a0,s1
    8020579c:	00002097          	auipc	ra,0x2
    802057a0:	1da080e7          	jalr	474(ra) # 80207976 <eunlock>
    eput(ep);
    802057a4:	8526                	mv	a0,s1
    802057a6:	00002097          	auipc	ra,0x2
    802057aa:	21e080e7          	jalr	542(ra) # 802079c4 <eput>
    return -1;
    802057ae:	57fd                	li	a5,-1
    802057b0:	64f2                	ld	s1,280(sp)
    802057b2:	bff1                	j	8020578e <sys_chdir+0x6c>
    return -1;
    802057b4:	57fd                	li	a5,-1
    802057b6:	64f2                	ld	s1,280(sp)
    802057b8:	bfd9                	j	8020578e <sys_chdir+0x6c>

00000000802057ba <sys_pipe>:
{
    802057ba:	7139                	addi	sp,sp,-64
    802057bc:	fc06                	sd	ra,56(sp)
    802057be:	f822                	sd	s0,48(sp)
    802057c0:	f426                	sd	s1,40(sp)
    802057c2:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    802057c4:	ffffc097          	auipc	ra,0xffffc
    802057c8:	458080e7          	jalr	1112(ra) # 80201c1c <myproc>
    802057cc:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    802057ce:	fd840593          	addi	a1,s0,-40
    802057d2:	4501                	li	a0,0
    802057d4:	ffffe097          	auipc	ra,0xffffe
    802057d8:	c34080e7          	jalr	-972(ra) # 80203408 <argaddr>
    return -1;
    802057dc:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    802057de:	0c054e63          	bltz	a0,802058ba <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    802057e2:	fc840593          	addi	a1,s0,-56
    802057e6:	fd040513          	addi	a0,s0,-48
    802057ea:	fffff097          	auipc	ra,0xfffff
    802057ee:	0d6080e7          	jalr	214(ra) # 802048c0 <pipealloc>
    return -1;
    802057f2:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    802057f4:	0c054363          	bltz	a0,802058ba <sys_pipe+0x100>
  fd0 = -1;
    802057f8:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    802057fc:	fd043503          	ld	a0,-48(s0)
    80205800:	00000097          	auipc	ra,0x0
    80205804:	8a0080e7          	jalr	-1888(ra) # 802050a0 <fdalloc>
    80205808:	fca42223          	sw	a0,-60(s0)
    8020580c:	08054a63          	bltz	a0,802058a0 <sys_pipe+0xe6>
    80205810:	fc843503          	ld	a0,-56(s0)
    80205814:	00000097          	auipc	ra,0x0
    80205818:	88c080e7          	jalr	-1908(ra) # 802050a0 <fdalloc>
    8020581c:	fca42023          	sw	a0,-64(s0)
    80205820:	06054763          	bltz	a0,8020588e <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205824:	4611                	li	a2,4
    80205826:	fc440593          	addi	a1,s0,-60
    8020582a:	fd843503          	ld	a0,-40(s0)
    8020582e:	ffffc097          	auipc	ra,0xffffc
    80205832:	ba0080e7          	jalr	-1120(ra) # 802013ce <copyout2>
    80205836:	00054f63          	bltz	a0,80205854 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    8020583a:	4611                	li	a2,4
    8020583c:	fc040593          	addi	a1,s0,-64
    80205840:	fd843503          	ld	a0,-40(s0)
    80205844:	0511                	addi	a0,a0,4
    80205846:	ffffc097          	auipc	ra,0xffffc
    8020584a:	b88080e7          	jalr	-1144(ra) # 802013ce <copyout2>
  return 0;
    8020584e:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205850:	06055563          	bgez	a0,802058ba <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80205854:	fc442783          	lw	a5,-60(s0)
    80205858:	07e9                	addi	a5,a5,26
    8020585a:	078e                	slli	a5,a5,0x3
    8020585c:	97a6                	add	a5,a5,s1
    8020585e:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80205862:	fc042783          	lw	a5,-64(s0)
    80205866:	07e9                	addi	a5,a5,26
    80205868:	078e                	slli	a5,a5,0x3
    8020586a:	00f48533          	add	a0,s1,a5
    8020586e:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80205872:	fd043503          	ld	a0,-48(s0)
    80205876:	fffff097          	auipc	ra,0xfffff
    8020587a:	c78080e7          	jalr	-904(ra) # 802044ee <fileclose>
    fileclose(wf);
    8020587e:	fc843503          	ld	a0,-56(s0)
    80205882:	fffff097          	auipc	ra,0xfffff
    80205886:	c6c080e7          	jalr	-916(ra) # 802044ee <fileclose>
    return -1;
    8020588a:	57fd                	li	a5,-1
    8020588c:	a03d                	j	802058ba <sys_pipe+0x100>
    if(fd0 >= 0)
    8020588e:	fc442783          	lw	a5,-60(s0)
    80205892:	0007c763          	bltz	a5,802058a0 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80205896:	07e9                	addi	a5,a5,26
    80205898:	078e                	slli	a5,a5,0x3
    8020589a:	97a6                	add	a5,a5,s1
    8020589c:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    802058a0:	fd043503          	ld	a0,-48(s0)
    802058a4:	fffff097          	auipc	ra,0xfffff
    802058a8:	c4a080e7          	jalr	-950(ra) # 802044ee <fileclose>
    fileclose(wf);
    802058ac:	fc843503          	ld	a0,-56(s0)
    802058b0:	fffff097          	auipc	ra,0xfffff
    802058b4:	c3e080e7          	jalr	-962(ra) # 802044ee <fileclose>
    return -1;
    802058b8:	57fd                	li	a5,-1
}
    802058ba:	853e                	mv	a0,a5
    802058bc:	70e2                	ld	ra,56(sp)
    802058be:	7442                	ld	s0,48(sp)
    802058c0:	74a2                	ld	s1,40(sp)
    802058c2:	6121                	addi	sp,sp,64
    802058c4:	8082                	ret

00000000802058c6 <sys_dev>:
{
    802058c6:	7179                	addi	sp,sp,-48
    802058c8:	f406                	sd	ra,40(sp)
    802058ca:	f022                	sd	s0,32(sp)
    802058cc:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    802058ce:	fdc40593          	addi	a1,s0,-36
    802058d2:	4501                	li	a0,0
    802058d4:	ffffe097          	auipc	ra,0xffffe
    802058d8:	ad2080e7          	jalr	-1326(ra) # 802033a6 <argint>
    802058dc:	0a054563          	bltz	a0,80205986 <sys_dev+0xc0>
    802058e0:	fd840593          	addi	a1,s0,-40
    802058e4:	4505                	li	a0,1
    802058e6:	ffffe097          	auipc	ra,0xffffe
    802058ea:	ac0080e7          	jalr	-1344(ra) # 802033a6 <argint>
    802058ee:	0a054163          	bltz	a0,80205990 <sys_dev+0xca>
    802058f2:	fd440593          	addi	a1,s0,-44
    802058f6:	4509                	li	a0,2
    802058f8:	ffffe097          	auipc	ra,0xffffe
    802058fc:	aae080e7          	jalr	-1362(ra) # 802033a6 <argint>
    80205900:	08054a63          	bltz	a0,80205994 <sys_dev+0xce>
  if(omode & O_CREATE){
    80205904:	fdc42783          	lw	a5,-36(s0)
    80205908:	2007f793          	andi	a5,a5,512
    8020590c:	efa1                	bnez	a5,80205964 <sys_dev+0x9e>
  if(major < 0 || major >= NDEV)
    8020590e:	fd842703          	lw	a4,-40(s0)
    80205912:	47a5                	li	a5,9
    return -1;
    80205914:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80205916:	06e7e963          	bltu	a5,a4,80205988 <sys_dev+0xc2>
    8020591a:	ec26                	sd	s1,24(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    8020591c:	fffff097          	auipc	ra,0xfffff
    80205920:	b16080e7          	jalr	-1258(ra) # 80204432 <filealloc>
    80205924:	84aa                	mv	s1,a0
    80205926:	c92d                	beqz	a0,80205998 <sys_dev+0xd2>
    80205928:	fffff097          	auipc	ra,0xfffff
    8020592c:	778080e7          	jalr	1912(ra) # 802050a0 <fdalloc>
    80205930:	04054363          	bltz	a0,80205976 <sys_dev+0xb0>
  f->type = FD_DEVICE;
    80205934:	478d                	li	a5,3
    80205936:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80205938:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    8020593c:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80205940:	fd842783          	lw	a5,-40(s0)
    80205944:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80205948:	fdc42783          	lw	a5,-36(s0)
    8020594c:	0017c713          	xori	a4,a5,1
    80205950:	8b05                	andi	a4,a4,1
    80205952:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205956:	8b8d                	andi	a5,a5,3
    80205958:	00f037b3          	snez	a5,a5
    8020595c:	00f484a3          	sb	a5,9(s1)
  return fd;
    80205960:	64e2                	ld	s1,24(sp)
    80205962:	a01d                	j	80205988 <sys_dev+0xc2>
    80205964:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80205966:	00005517          	auipc	a0,0x5
    8020596a:	31a50513          	addi	a0,a0,794 # 8020ac80 <etext+0xc80>
    8020596e:	ffffa097          	auipc	ra,0xffffa
    80205972:	7d6080e7          	jalr	2006(ra) # 80200144 <panic>
      fileclose(f);
    80205976:	8526                	mv	a0,s1
    80205978:	fffff097          	auipc	ra,0xfffff
    8020597c:	b76080e7          	jalr	-1162(ra) # 802044ee <fileclose>
    return -1;
    80205980:	557d                	li	a0,-1
    80205982:	64e2                	ld	s1,24(sp)
    80205984:	a011                	j	80205988 <sys_dev+0xc2>
    return -1;
    80205986:	557d                	li	a0,-1
}
    80205988:	70a2                	ld	ra,40(sp)
    8020598a:	7402                	ld	s0,32(sp)
    8020598c:	6145                	addi	sp,sp,48
    8020598e:	8082                	ret
    return -1;
    80205990:	557d                	li	a0,-1
    80205992:	bfdd                	j	80205988 <sys_dev+0xc2>
    80205994:	557d                	li	a0,-1
    80205996:	bfcd                	j	80205988 <sys_dev+0xc2>
    return -1;
    80205998:	557d                	li	a0,-1
    8020599a:	64e2                	ld	s1,24(sp)
    8020599c:	b7f5                	j	80205988 <sys_dev+0xc2>

000000008020599e <sys_readdir>:
{
    8020599e:	1101                	addi	sp,sp,-32
    802059a0:	ec06                	sd	ra,24(sp)
    802059a2:	e822                	sd	s0,16(sp)
    802059a4:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802059a6:	fe840613          	addi	a2,s0,-24
    802059aa:	4581                	li	a1,0
    802059ac:	4501                	li	a0,0
    802059ae:	fffff097          	auipc	ra,0xfffff
    802059b2:	68a080e7          	jalr	1674(ra) # 80205038 <argfd>
    return -1;
    802059b6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802059b8:	02054563          	bltz	a0,802059e2 <sys_readdir+0x44>
    802059bc:	fe040593          	addi	a1,s0,-32
    802059c0:	4505                	li	a0,1
    802059c2:	ffffe097          	auipc	ra,0xffffe
    802059c6:	a46080e7          	jalr	-1466(ra) # 80203408 <argaddr>
    return -1;
    802059ca:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    802059cc:	00054b63          	bltz	a0,802059e2 <sys_readdir+0x44>
  return dirnext(f, p);
    802059d0:	fe043583          	ld	a1,-32(s0)
    802059d4:	fe843503          	ld	a0,-24(s0)
    802059d8:	fffff097          	auipc	ra,0xfffff
    802059dc:	dfc080e7          	jalr	-516(ra) # 802047d4 <dirnext>
    802059e0:	87aa                	mv	a5,a0
}
    802059e2:	853e                	mv	a0,a5
    802059e4:	60e2                	ld	ra,24(sp)
    802059e6:	6442                	ld	s0,16(sp)
    802059e8:	6105                	addi	sp,sp,32
    802059ea:	8082                	ret

00000000802059ec <sys_getdents64>:
{
    802059ec:	cf010113          	addi	sp,sp,-784
    802059f0:	30113423          	sd	ra,776(sp)
    802059f4:	30813023          	sd	s0,768(sp)
    802059f8:	2f413023          	sd	s4,736(sp)
    802059fc:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    802059fe:	f8840613          	addi	a2,s0,-120
    80205a02:	4581                	li	a1,0
    80205a04:	4501                	li	a0,0
    80205a06:	fffff097          	auipc	ra,0xfffff
    80205a0a:	632080e7          	jalr	1586(ra) # 80205038 <argfd>
    return -1;
    80205a0e:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205a10:	1c054363          	bltz	a0,80205bd6 <sys_getdents64+0x1ea>
    80205a14:	f8040593          	addi	a1,s0,-128
    80205a18:	4505                	li	a0,1
    80205a1a:	ffffe097          	auipc	ra,0xffffe
    80205a1e:	9ee080e7          	jalr	-1554(ra) # 80203408 <argaddr>
    80205a22:	1a054a63          	bltz	a0,80205bd6 <sys_getdents64+0x1ea>
    80205a26:	f7c40593          	addi	a1,s0,-132
    80205a2a:	4509                	li	a0,2
    80205a2c:	ffffe097          	auipc	ra,0xffffe
    80205a30:	97a080e7          	jalr	-1670(ra) # 802033a6 <argint>
    80205a34:	1a054b63          	bltz	a0,80205bea <sys_getdents64+0x1fe>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205a38:	f7c42783          	lw	a5,-132(s0)
    80205a3c:	1af05963          	blez	a5,80205bee <sys_getdents64+0x202>
    80205a40:	2e913c23          	sd	s1,760(sp)
    80205a44:	f8843483          	ld	s1,-120(s0)
    80205a48:	0084c783          	lbu	a5,8(s1)
    80205a4c:	1a078363          	beqz	a5,80205bf2 <sys_getdents64+0x206>
    80205a50:	6c88                	ld	a0,24(s1)
    80205a52:	10054783          	lbu	a5,256(a0)
    80205a56:	8bc1                	andi	a5,a5,16
    80205a58:	1a078063          	beqz	a5,80205bf8 <sys_getdents64+0x20c>
    80205a5c:	2f213823          	sd	s2,752(sp)
    80205a60:	2f313423          	sd	s3,744(sp)
    80205a64:	2d513c23          	sd	s5,728(sp)
    80205a68:	2d613823          	sd	s6,720(sp)
    80205a6c:	2d713423          	sd	s7,712(sp)
    80205a70:	2d813023          	sd	s8,704(sp)
    80205a74:	2b913c23          	sd	s9,696(sp)
    80205a78:	2ba13823          	sd	s10,688(sp)
    80205a7c:	2bb13423          	sd	s11,680(sp)
  elock(f->ep);
    80205a80:	00002097          	auipc	ra,0x2
    80205a84:	ec0080e7          	jalr	-320(ra) # 80207940 <elock>
  int used = 0;
    80205a88:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    80205a8a:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205a8e:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    80205a92:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    80205a94:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205a98:	4c21                	li	s8,8
    80205a9a:	4c91                	li	s9,4
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205a9c:	d0b40b93          	addi	s7,s0,-757
    80205aa0:	a865                	j	80205b58 <sys_getdents64+0x16c>
      f->off += count * 32;
    80205aa2:	cf442783          	lw	a5,-780(s0)
    80205aa6:	0057979b          	slliw	a5,a5,0x5
    80205aaa:	5098                	lw	a4,32(s1)
    80205aac:	9fb9                	addw	a5,a5,a4
    80205aae:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205ab0:	86ce                	mv	a3,s3
    80205ab2:	5090                	lw	a2,32(s1)
    80205ab4:	85ca                	mv	a1,s2
    80205ab6:	6c88                	ld	a0,24(s1)
    80205ab8:	00002097          	auipc	ra,0x2
    80205abc:	076080e7          	jalr	118(ra) # 80207b2e <enext>
    80205ac0:	d16d                	beqz	a0,80205aa2 <sys_getdents64+0xb6>
    if(ret == -1)
    80205ac2:	0f650163          	beq	a0,s6,80205ba4 <sys_getdents64+0x1b8>
    int namelen = strlen(de.filename);
    80205ac6:	854a                	mv	a0,s2
    80205ac8:	ffffb097          	auipc	ra,0xffffb
    80205acc:	e3e080e7          	jalr	-450(ra) # 80200906 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    80205ad0:	01b50d1b          	addiw	s10,a0,27
    80205ad4:	ff8d7d13          	andi	s10,s10,-8
    80205ad8:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    80205adc:	01aa0d3b          	addw	s10,s4,s10
    80205ae0:	f7c42783          	lw	a5,-132(s0)
    80205ae4:	0da7c063          	blt	a5,s10,80205ba4 <sys_getdents64+0x1b8>
    memset(&out, 0, sizeof(out));
    80205ae8:	11800613          	li	a2,280
    80205aec:	4581                	li	a1,0
    80205aee:	8556                	mv	a0,s5
    80205af0:	ffffb097          	auipc	ra,0xffffb
    80205af4:	c9a080e7          	jalr	-870(ra) # 8020078a <memset>
    out.d_ino = f->off / 32 + 1;
    80205af8:	5098                	lw	a4,32(s1)
    80205afa:	0057579b          	srliw	a5,a4,0x5
    80205afe:	2785                	addiw	a5,a5,1
    80205b00:	1782                	slli	a5,a5,0x20
    80205b02:	9381                	srli	a5,a5,0x20
    80205b04:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    80205b08:	cf442783          	lw	a5,-780(s0)
    80205b0c:	0057979b          	slliw	a5,a5,0x5
    80205b10:	9fb9                	addw	a5,a5,a4
    80205b12:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    80205b14:	1782                	slli	a5,a5,0x20
    80205b16:	9381                	srli	a5,a5,0x20
    80205b18:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    80205b1c:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205b20:	f1044783          	lbu	a5,-240(s0)
    80205b24:	8bc1                	andi	a5,a5,16
    80205b26:	8762                	mv	a4,s8
    80205b28:	c391                	beqz	a5,80205b2c <sys_getdents64+0x140>
    80205b2a:	8766                	mv	a4,s9
    80205b2c:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205b30:	10000613          	li	a2,256
    80205b34:	85ca                	mv	a1,s2
    80205b36:	855e                	mv	a0,s7
    80205b38:	ffffb097          	auipc	ra,0xffffb
    80205b3c:	d9c080e7          	jalr	-612(ra) # 802008d4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    80205b40:	866e                	mv	a2,s11
    80205b42:	85d6                	mv	a1,s5
    80205b44:	f8043503          	ld	a0,-128(s0)
    80205b48:	9552                	add	a0,a0,s4
    80205b4a:	ffffc097          	auipc	ra,0xffffc
    80205b4e:	884080e7          	jalr	-1916(ra) # 802013ce <copyout2>
    80205b52:	00054e63          	bltz	a0,80205b6e <sys_getdents64+0x182>
    used += reclen;
    80205b56:	8a6a                	mv	s4,s10
    int count = 0;
    80205b58:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    80205b5c:	16800613          	li	a2,360
    80205b60:	4581                	li	a1,0
    80205b62:	854a                	mv	a0,s2
    80205b64:	ffffb097          	auipc	ra,0xffffb
    80205b68:	c26080e7          	jalr	-986(ra) # 8020078a <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205b6c:	b791                	j	80205ab0 <sys_getdents64+0xc4>
      eunlock(f->ep);
    80205b6e:	6c88                	ld	a0,24(s1)
    80205b70:	00002097          	auipc	ra,0x2
    80205b74:	e06080e7          	jalr	-506(ra) # 80207976 <eunlock>
      return -1;
    80205b78:	5a7d                	li	s4,-1
    80205b7a:	2f813483          	ld	s1,760(sp)
    80205b7e:	2f013903          	ld	s2,752(sp)
    80205b82:	2e813983          	ld	s3,744(sp)
    80205b86:	2d813a83          	ld	s5,728(sp)
    80205b8a:	2d013b03          	ld	s6,720(sp)
    80205b8e:	2c813b83          	ld	s7,712(sp)
    80205b92:	2c013c03          	ld	s8,704(sp)
    80205b96:	2b813c83          	ld	s9,696(sp)
    80205b9a:	2b013d03          	ld	s10,688(sp)
    80205b9e:	2a813d83          	ld	s11,680(sp)
    80205ba2:	a815                	j	80205bd6 <sys_getdents64+0x1ea>
  eunlock(f->ep);
    80205ba4:	6c88                	ld	a0,24(s1)
    80205ba6:	00002097          	auipc	ra,0x2
    80205baa:	dd0080e7          	jalr	-560(ra) # 80207976 <eunlock>
  return used;
    80205bae:	2f813483          	ld	s1,760(sp)
    80205bb2:	2f013903          	ld	s2,752(sp)
    80205bb6:	2e813983          	ld	s3,744(sp)
    80205bba:	2d813a83          	ld	s5,728(sp)
    80205bbe:	2d013b03          	ld	s6,720(sp)
    80205bc2:	2c813b83          	ld	s7,712(sp)
    80205bc6:	2c013c03          	ld	s8,704(sp)
    80205bca:	2b813c83          	ld	s9,696(sp)
    80205bce:	2b013d03          	ld	s10,688(sp)
    80205bd2:	2a813d83          	ld	s11,680(sp)
}
    80205bd6:	8552                	mv	a0,s4
    80205bd8:	30813083          	ld	ra,776(sp)
    80205bdc:	30013403          	ld	s0,768(sp)
    80205be0:	2e013a03          	ld	s4,736(sp)
    80205be4:	31010113          	addi	sp,sp,784
    80205be8:	8082                	ret
    return -1;
    80205bea:	5a7d                	li	s4,-1
    80205bec:	b7ed                	j	80205bd6 <sys_getdents64+0x1ea>
    return -1;
    80205bee:	5a7d                	li	s4,-1
    80205bf0:	b7dd                	j	80205bd6 <sys_getdents64+0x1ea>
    80205bf2:	2f813483          	ld	s1,760(sp)
    80205bf6:	b7c5                	j	80205bd6 <sys_getdents64+0x1ea>
    80205bf8:	2f813483          	ld	s1,760(sp)
    80205bfc:	bfe9                	j	80205bd6 <sys_getdents64+0x1ea>

0000000080205bfe <sys_getcwd>:
sys_getcwd(void) {
    80205bfe:	714d                	addi	sp,sp,-336
    80205c00:	e686                	sd	ra,328(sp)
    80205c02:	e2a2                	sd	s0,320(sp)
    80205c04:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205c06:	fb840593          	addi	a1,s0,-72
    80205c0a:	4501                	li	a0,0
    80205c0c:	ffffd097          	auipc	ra,0xffffd
    80205c10:	7fc080e7          	jalr	2044(ra) # 80203408 <argaddr>
    return 0;
    80205c14:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205c16:	0c054063          	bltz	a0,80205cd6 <sys_getcwd+0xd8>
    80205c1a:	fb440593          	addi	a1,s0,-76
    80205c1e:	4505                	li	a0,1
    80205c20:	ffffd097          	auipc	ra,0xffffd
    80205c24:	786080e7          	jalr	1926(ra) # 802033a6 <argint>
    return 0;
    80205c28:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205c2a:	0a054663          	bltz	a0,80205cd6 <sys_getcwd+0xd8>
    80205c2e:	fe26                	sd	s1,312(sp)
    80205c30:	f64e                	sd	s3,296(sp)
    80205c32:	f252                	sd	s4,288(sp)
    80205c34:	ee56                	sd	s5,280(sp)
  struct dirent* de = myproc()->cwd;
    80205c36:	ffffc097          	auipc	ra,0xffffc
    80205c3a:	fe6080e7          	jalr	-26(ra) # 80201c1c <myproc>
    80205c3e:	15853483          	ld	s1,344(a0)
  *s = '\0';
    80205c42:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205c46:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80205c4a:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205c4e:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205c52:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205c56:	c3a1                	beqz	a5,80205c96 <sys_getcwd+0x98>
    80205c58:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80205c5a:	8526                	mv	a0,s1
    80205c5c:	ffffb097          	auipc	ra,0xffffb
    80205c60:	caa080e7          	jalr	-854(ra) # 80200906 <strlen>
      s -= len;
    80205c64:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205c68:	09496f63          	bltu	s2,s4,80205d06 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205c6c:	0005061b          	sext.w	a2,a0
    80205c70:	85a6                	mv	a1,s1
    80205c72:	854a                	mv	a0,s2
    80205c74:	ffffb097          	auipc	ra,0xffffb
    80205c78:	b72080e7          	jalr	-1166(ra) # 802007e6 <memmove>
      s--;
    80205c7c:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205c80:	0949ea63          	bltu	s3,s4,80205d14 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80205c84:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205c88:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205c8c:	1204b783          	ld	a5,288(s1)
    80205c90:	f7e9                	bnez	a5,80205c5a <sys_getcwd+0x5c>
    80205c92:	7952                	ld	s2,304(sp)
    80205c94:	a039                	j	80205ca2 <sys_getcwd+0xa4>
    *s = '/';
    80205c96:	02f00793          	li	a5,47
    80205c9a:	faf40923          	sb	a5,-78(s0)
    s--;
    80205c9e:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205ca2:	854e                	mv	a0,s3
    80205ca4:	ffffb097          	auipc	ra,0xffffb
    80205ca8:	c62080e7          	jalr	-926(ra) # 80200906 <strlen>
    80205cac:	0015061b          	addiw	a2,a0,1
    80205cb0:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205cb4:	8626                	mv	a2,s1
    80205cb6:	85ce                	mv	a1,s3
    80205cb8:	eb040513          	addi	a0,s0,-336
    80205cbc:	ffffb097          	auipc	ra,0xffffb
    80205cc0:	b2a080e7          	jalr	-1238(ra) # 802007e6 <memmove>
  if (actual_len > size) {
    80205cc4:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205cc8:	4781                	li	a5,0
  if (actual_len > size) {
    80205cca:	00975b63          	bge	a4,s1,80205ce0 <sys_getcwd+0xe2>
    80205cce:	74f2                	ld	s1,312(sp)
    80205cd0:	79b2                	ld	s3,296(sp)
    80205cd2:	7a12                	ld	s4,288(sp)
    80205cd4:	6af2                	ld	s5,280(sp)
}
    80205cd6:	853e                	mv	a0,a5
    80205cd8:	60b6                	ld	ra,328(sp)
    80205cda:	6416                	ld	s0,320(sp)
    80205cdc:	6171                	addi	sp,sp,336
    80205cde:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80205ce0:	8626                	mv	a2,s1
    80205ce2:	eb040593          	addi	a1,s0,-336
    80205ce6:	fb843503          	ld	a0,-72(s0)
    80205cea:	ffffb097          	auipc	ra,0xffffb
    80205cee:	6e4080e7          	jalr	1764(ra) # 802013ce <copyout2>
    return 0;
    80205cf2:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80205cf4:	02054763          	bltz	a0,80205d22 <sys_getcwd+0x124>
  return addr;
    80205cf8:	fb843783          	ld	a5,-72(s0)
    80205cfc:	74f2                	ld	s1,312(sp)
    80205cfe:	79b2                	ld	s3,296(sp)
    80205d00:	7a12                	ld	s4,288(sp)
    80205d02:	6af2                	ld	s5,280(sp)
    80205d04:	bfc9                	j	80205cd6 <sys_getcwd+0xd8>
        return 0;
    80205d06:	4781                	li	a5,0
    80205d08:	74f2                	ld	s1,312(sp)
    80205d0a:	7952                	ld	s2,304(sp)
    80205d0c:	79b2                	ld	s3,296(sp)
    80205d0e:	7a12                	ld	s4,288(sp)
    80205d10:	6af2                	ld	s5,280(sp)
    80205d12:	b7d1                	j	80205cd6 <sys_getcwd+0xd8>
        return 0;
    80205d14:	4781                	li	a5,0
    80205d16:	74f2                	ld	s1,312(sp)
    80205d18:	7952                	ld	s2,304(sp)
    80205d1a:	79b2                	ld	s3,296(sp)
    80205d1c:	7a12                	ld	s4,288(sp)
    80205d1e:	6af2                	ld	s5,280(sp)
    80205d20:	bf5d                	j	80205cd6 <sys_getcwd+0xd8>
    80205d22:	74f2                	ld	s1,312(sp)
    80205d24:	79b2                	ld	s3,296(sp)
    80205d26:	7a12                	ld	s4,288(sp)
    80205d28:	6af2                	ld	s5,280(sp)
    80205d2a:	b775                	j	80205cd6 <sys_getcwd+0xd8>

0000000080205d2c <sys_remove>:
{
    80205d2c:	7169                	addi	sp,sp,-304
    80205d2e:	f606                	sd	ra,296(sp)
    80205d30:	f222                	sd	s0,288(sp)
    80205d32:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205d34:	10400613          	li	a2,260
    80205d38:	ed840593          	addi	a1,s0,-296
    80205d3c:	4501                	li	a0,0
    80205d3e:	ffffd097          	auipc	ra,0xffffd
    80205d42:	6ec080e7          	jalr	1772(ra) # 8020342a <argstr>
    80205d46:	0ea05463          	blez	a0,80205e2e <sys_remove+0x102>
  char *s = path + len - 1;
    80205d4a:	157d                	addi	a0,a0,-1
    80205d4c:	ed840713          	addi	a4,s0,-296
    80205d50:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205d54:	02f00693          	li	a3,47
    80205d58:	863a                	mv	a2,a4
    80205d5a:	08e7e163          	bltu	a5,a4,80205ddc <sys_remove+0xb0>
    80205d5e:	0007c703          	lbu	a4,0(a5)
    80205d62:	06d71f63          	bne	a4,a3,80205de0 <sys_remove+0xb4>
    s--;
    80205d66:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205d68:	fec7fbe3          	bgeu	a5,a2,80205d5e <sys_remove+0x32>
    80205d6c:	ee26                	sd	s1,280(sp)
  if((ep = ename(path)) == NULL){
    80205d6e:	ed840513          	addi	a0,s0,-296
    80205d72:	00002097          	auipc	ra,0x2
    80205d76:	3f4080e7          	jalr	1012(ra) # 80208166 <ename>
    80205d7a:	84aa                	mv	s1,a0
    80205d7c:	cd5d                	beqz	a0,80205e3a <sys_remove+0x10e>
  elock(ep);
    80205d7e:	00002097          	auipc	ra,0x2
    80205d82:	bc2080e7          	jalr	-1086(ra) # 80207940 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205d86:	1004c783          	lbu	a5,256(s1)
    80205d8a:	8bc1                	andi	a5,a5,16
    80205d8c:	c799                	beqz	a5,80205d9a <sys_remove+0x6e>
    80205d8e:	8526                	mv	a0,s1
    80205d90:	fffff097          	auipc	ra,0xfffff
    80205d94:	352080e7          	jalr	850(ra) # 802050e2 <isdirempty>
    80205d98:	cd35                	beqz	a0,80205e14 <sys_remove+0xe8>
  elock(ep->parent);      // Will this lead to deadlock?
    80205d9a:	1204b503          	ld	a0,288(s1)
    80205d9e:	00002097          	auipc	ra,0x2
    80205da2:	ba2080e7          	jalr	-1118(ra) # 80207940 <elock>
  eremove(ep);
    80205da6:	8526                	mv	a0,s1
    80205da8:	00002097          	auipc	ra,0x2
    80205dac:	a64080e7          	jalr	-1436(ra) # 8020780c <eremove>
  eunlock(ep->parent);
    80205db0:	1204b503          	ld	a0,288(s1)
    80205db4:	00002097          	auipc	ra,0x2
    80205db8:	bc2080e7          	jalr	-1086(ra) # 80207976 <eunlock>
  eunlock(ep);
    80205dbc:	8526                	mv	a0,s1
    80205dbe:	00002097          	auipc	ra,0x2
    80205dc2:	bb8080e7          	jalr	-1096(ra) # 80207976 <eunlock>
  eput(ep);
    80205dc6:	8526                	mv	a0,s1
    80205dc8:	00002097          	auipc	ra,0x2
    80205dcc:	bfc080e7          	jalr	-1028(ra) # 802079c4 <eput>
  return 0;
    80205dd0:	4501                	li	a0,0
    80205dd2:	64f2                	ld	s1,280(sp)
}
    80205dd4:	70b2                	ld	ra,296(sp)
    80205dd6:	7412                	ld	s0,288(sp)
    80205dd8:	6155                	addi	sp,sp,304
    80205dda:	8082                	ret
    80205ddc:	ee26                	sd	s1,280(sp)
    80205dde:	bf41                	j	80205d6e <sys_remove+0x42>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205de0:	ed840713          	addi	a4,s0,-296
    80205de4:	02e7e663          	bltu	a5,a4,80205e10 <sys_remove+0xe4>
    80205de8:	0007c683          	lbu	a3,0(a5)
    80205dec:	02e00713          	li	a4,46
    80205df0:	00e68463          	beq	a3,a4,80205df8 <sys_remove+0xcc>
    80205df4:	ee26                	sd	s1,280(sp)
    80205df6:	bfa5                	j	80205d6e <sys_remove+0x42>
    80205df8:	ed840713          	addi	a4,s0,-296
    80205dfc:	02e78b63          	beq	a5,a4,80205e32 <sys_remove+0x106>
    80205e00:	fff7c703          	lbu	a4,-1(a5)
    80205e04:	02f00793          	li	a5,47
    80205e08:	02f70763          	beq	a4,a5,80205e36 <sys_remove+0x10a>
    80205e0c:	ee26                	sd	s1,280(sp)
    80205e0e:	b785                	j	80205d6e <sys_remove+0x42>
    80205e10:	ee26                	sd	s1,280(sp)
    80205e12:	bfb1                	j	80205d6e <sys_remove+0x42>
      eunlock(ep);
    80205e14:	8526                	mv	a0,s1
    80205e16:	00002097          	auipc	ra,0x2
    80205e1a:	b60080e7          	jalr	-1184(ra) # 80207976 <eunlock>
      eput(ep);
    80205e1e:	8526                	mv	a0,s1
    80205e20:	00002097          	auipc	ra,0x2
    80205e24:	ba4080e7          	jalr	-1116(ra) # 802079c4 <eput>
      return -1;
    80205e28:	557d                	li	a0,-1
    80205e2a:	64f2                	ld	s1,280(sp)
    80205e2c:	b765                	j	80205dd4 <sys_remove+0xa8>
    return -1;
    80205e2e:	557d                	li	a0,-1
    80205e30:	b755                	j	80205dd4 <sys_remove+0xa8>
    return -1;
    80205e32:	557d                	li	a0,-1
    80205e34:	b745                	j	80205dd4 <sys_remove+0xa8>
    80205e36:	557d                	li	a0,-1
    80205e38:	bf71                	j	80205dd4 <sys_remove+0xa8>
    return -1;
    80205e3a:	557d                	li	a0,-1
    80205e3c:	64f2                	ld	s1,280(sp)
    80205e3e:	bf59                	j	80205dd4 <sys_remove+0xa8>

0000000080205e40 <sys_rename>:
{
    80205e40:	db010113          	addi	sp,sp,-592
    80205e44:	24113423          	sd	ra,584(sp)
    80205e48:	24813023          	sd	s0,576(sp)
    80205e4c:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205e4e:	10400613          	li	a2,260
    80205e52:	ec840593          	addi	a1,s0,-312
    80205e56:	4501                	li	a0,0
    80205e58:	ffffd097          	auipc	ra,0xffffd
    80205e5c:	5d2080e7          	jalr	1490(ra) # 8020342a <argstr>
      return -1;
    80205e60:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205e62:	10054163          	bltz	a0,80205f64 <sys_rename+0x124>
    80205e66:	10400613          	li	a2,260
    80205e6a:	dc040593          	addi	a1,s0,-576
    80205e6e:	4505                	li	a0,1
    80205e70:	ffffd097          	auipc	ra,0xffffd
    80205e74:	5ba080e7          	jalr	1466(ra) # 8020342a <argstr>
      return -1;
    80205e78:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205e7a:	0e054563          	bltz	a0,80205f64 <sys_rename+0x124>
    80205e7e:	22913c23          	sd	s1,568(sp)
    80205e82:	23213823          	sd	s2,560(sp)
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205e86:	ec840513          	addi	a0,s0,-312
    80205e8a:	00002097          	auipc	ra,0x2
    80205e8e:	2dc080e7          	jalr	732(ra) # 80208166 <ename>
    80205e92:	84aa                	mv	s1,a0
    80205e94:	1e050563          	beqz	a0,8020607e <sys_rename+0x23e>
    80205e98:	ec840593          	addi	a1,s0,-312
    80205e9c:	dc040513          	addi	a0,s0,-576
    80205ea0:	00002097          	auipc	ra,0x2
    80205ea4:	2e4080e7          	jalr	740(ra) # 80208184 <enameparent>
    80205ea8:	892a                	mv	s2,a0
    80205eaa:	c949                	beqz	a0,80205f3c <sys_rename+0xfc>
    80205eac:	23313423          	sd	s3,552(sp)
      || (name = formatname(old)) == NULL) {
    80205eb0:	ec840513          	addi	a0,s0,-312
    80205eb4:	00001097          	auipc	ra,0x1
    80205eb8:	394080e7          	jalr	916(ra) # 80207248 <formatname>
    80205ebc:	89aa                	mv	s3,a0
    80205ebe:	1a050a63          	beqz	a0,80206072 <sys_rename+0x232>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205ec2:	1b248b63          	beq	s1,s2,80206078 <sys_rename+0x238>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205ec6:	87ca                	mv	a5,s2
    80205ec8:	1207b783          	ld	a5,288(a5)
    80205ecc:	c791                	beqz	a5,80205ed8 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205ece:	fef49de3          	bne	s1,a5,80205ec8 <sys_rename+0x88>
    80205ed2:	22813983          	ld	s3,552(sp)
    80205ed6:	a09d                	j	80205f3c <sys_rename+0xfc>
    80205ed8:	23413023          	sd	s4,544(sp)
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80205edc:	8526                	mv	a0,s1
    80205ede:	00002097          	auipc	ra,0x2
    80205ee2:	a62080e7          	jalr	-1438(ra) # 80207940 <elock>
  elock(pdst);
    80205ee6:	854a                	mv	a0,s2
    80205ee8:	00002097          	auipc	ra,0x2
    80205eec:	a58080e7          	jalr	-1448(ra) # 80207940 <elock>
  dst = dirlookup(pdst, name, &off);
    80205ef0:	dbc40613          	addi	a2,s0,-580
    80205ef4:	85ce                	mv	a1,s3
    80205ef6:	854a                	mv	a0,s2
    80205ef8:	00002097          	auipc	ra,0x2
    80205efc:	e10080e7          	jalr	-496(ra) # 80207d08 <dirlookup>
    80205f00:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205f02:	c15d                	beqz	a0,80205fa8 <sys_rename+0x168>
    eunlock(pdst);
    80205f04:	854a                	mv	a0,s2
    80205f06:	00002097          	auipc	ra,0x2
    80205f0a:	a70080e7          	jalr	-1424(ra) # 80207976 <eunlock>
    if (src == dst) {
    80205f0e:	01448963          	beq	s1,s4,80205f20 <sys_rename+0xe0>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205f12:	1004c783          	lbu	a5,256(s1)
    80205f16:	100a4703          	lbu	a4,256(s4)
    80205f1a:	8ff9                	and	a5,a5,a4
    80205f1c:	8bc1                	andi	a5,a5,16
    80205f1e:	ebb9                	bnez	a5,80205f74 <sys_rename+0x134>
    eunlock(src);
    80205f20:	8526                	mv	a0,s1
    80205f22:	00002097          	auipc	ra,0x2
    80205f26:	a54080e7          	jalr	-1452(ra) # 80207976 <eunlock>
    eput(dst);
    80205f2a:	8552                	mv	a0,s4
    80205f2c:	00002097          	auipc	ra,0x2
    80205f30:	a98080e7          	jalr	-1384(ra) # 802079c4 <eput>
    80205f34:	22813983          	ld	s3,552(sp)
    80205f38:	22013a03          	ld	s4,544(sp)
  if (pdst)
    80205f3c:	00090763          	beqz	s2,80205f4a <sys_rename+0x10a>
    eput(pdst);
    80205f40:	854a                	mv	a0,s2
    80205f42:	00002097          	auipc	ra,0x2
    80205f46:	a82080e7          	jalr	-1406(ra) # 802079c4 <eput>
  return -1;
    80205f4a:	57fd                	li	a5,-1
  if (src)
    80205f4c:	12048b63          	beqz	s1,80206082 <sys_rename+0x242>
    eput(src);
    80205f50:	8526                	mv	a0,s1
    80205f52:	00002097          	auipc	ra,0x2
    80205f56:	a72080e7          	jalr	-1422(ra) # 802079c4 <eput>
  return -1;
    80205f5a:	57fd                	li	a5,-1
    80205f5c:	23813483          	ld	s1,568(sp)
    80205f60:	23013903          	ld	s2,560(sp)
}
    80205f64:	853e                	mv	a0,a5
    80205f66:	24813083          	ld	ra,584(sp)
    80205f6a:	24013403          	ld	s0,576(sp)
    80205f6e:	25010113          	addi	sp,sp,592
    80205f72:	8082                	ret
      elock(dst);
    80205f74:	8552                	mv	a0,s4
    80205f76:	00002097          	auipc	ra,0x2
    80205f7a:	9ca080e7          	jalr	-1590(ra) # 80207940 <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205f7e:	8552                	mv	a0,s4
    80205f80:	fffff097          	auipc	ra,0xfffff
    80205f84:	162080e7          	jalr	354(ra) # 802050e2 <isdirempty>
    80205f88:	cd79                	beqz	a0,80206066 <sys_rename+0x226>
      elock(pdst);
    80205f8a:	854a                	mv	a0,s2
    80205f8c:	00002097          	auipc	ra,0x2
    80205f90:	9b4080e7          	jalr	-1612(ra) # 80207940 <elock>
    eremove(dst);
    80205f94:	8552                	mv	a0,s4
    80205f96:	00002097          	auipc	ra,0x2
    80205f9a:	876080e7          	jalr	-1930(ra) # 8020780c <eremove>
    eunlock(dst);
    80205f9e:	8552                	mv	a0,s4
    80205fa0:	00002097          	auipc	ra,0x2
    80205fa4:	9d6080e7          	jalr	-1578(ra) # 80207976 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80205fa8:	0ff00613          	li	a2,255
    80205fac:	85ce                	mv	a1,s3
    80205fae:	8526                	mv	a0,s1
    80205fb0:	ffffb097          	auipc	ra,0xffffb
    80205fb4:	836080e7          	jalr	-1994(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    80205fb8:	dbc42603          	lw	a2,-580(s0)
    80205fbc:	85a6                	mv	a1,s1
    80205fbe:	854a                	mv	a0,s2
    80205fc0:	00001097          	auipc	ra,0x1
    80205fc4:	348080e7          	jalr	840(ra) # 80207308 <emake>
  if (src->parent != pdst) {
    80205fc8:	1204b783          	ld	a5,288(s1)
    80205fcc:	01278d63          	beq	a5,s2,80205fe6 <sys_rename+0x1a6>
    eunlock(pdst);
    80205fd0:	854a                	mv	a0,s2
    80205fd2:	00002097          	auipc	ra,0x2
    80205fd6:	9a4080e7          	jalr	-1628(ra) # 80207976 <eunlock>
    elock(src->parent);
    80205fda:	1204b503          	ld	a0,288(s1)
    80205fde:	00002097          	auipc	ra,0x2
    80205fe2:	962080e7          	jalr	-1694(ra) # 80207940 <elock>
  eremove(src);
    80205fe6:	8526                	mv	a0,s1
    80205fe8:	00002097          	auipc	ra,0x2
    80205fec:	824080e7          	jalr	-2012(ra) # 8020780c <eremove>
  eunlock(src->parent);
    80205ff0:	1204b503          	ld	a0,288(s1)
    80205ff4:	00002097          	auipc	ra,0x2
    80205ff8:	982080e7          	jalr	-1662(ra) # 80207976 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205ffc:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80206000:	854a                	mv	a0,s2
    80206002:	00001097          	auipc	ra,0x1
    80206006:	6e0080e7          	jalr	1760(ra) # 802076e2 <edup>
    8020600a:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    8020600e:	dbc42783          	lw	a5,-580(s0)
    80206012:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80206016:	4785                	li	a5,1
    80206018:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    8020601c:	8526                	mv	a0,s1
    8020601e:	00002097          	auipc	ra,0x2
    80206022:	958080e7          	jalr	-1704(ra) # 80207976 <eunlock>
  eput(psrc);
    80206026:	854e                	mv	a0,s3
    80206028:	00002097          	auipc	ra,0x2
    8020602c:	99c080e7          	jalr	-1636(ra) # 802079c4 <eput>
  if (dst) {
    80206030:	000a0763          	beqz	s4,8020603e <sys_rename+0x1fe>
    eput(dst);
    80206034:	8552                	mv	a0,s4
    80206036:	00002097          	auipc	ra,0x2
    8020603a:	98e080e7          	jalr	-1650(ra) # 802079c4 <eput>
  eput(pdst);
    8020603e:	854a                	mv	a0,s2
    80206040:	00002097          	auipc	ra,0x2
    80206044:	984080e7          	jalr	-1660(ra) # 802079c4 <eput>
  eput(src);
    80206048:	8526                	mv	a0,s1
    8020604a:	00002097          	auipc	ra,0x2
    8020604e:	97a080e7          	jalr	-1670(ra) # 802079c4 <eput>
  return 0;
    80206052:	4781                	li	a5,0
    80206054:	23813483          	ld	s1,568(sp)
    80206058:	23013903          	ld	s2,560(sp)
    8020605c:	22813983          	ld	s3,552(sp)
    80206060:	22013a03          	ld	s4,544(sp)
    80206064:	b701                	j	80205f64 <sys_rename+0x124>
        eunlock(dst);
    80206066:	8552                	mv	a0,s4
    80206068:	00002097          	auipc	ra,0x2
    8020606c:	90e080e7          	jalr	-1778(ra) # 80207976 <eunlock>
        goto fail;
    80206070:	bd45                	j	80205f20 <sys_rename+0xe0>
    80206072:	22813983          	ld	s3,552(sp)
    80206076:	b5d9                	j	80205f3c <sys_rename+0xfc>
    80206078:	22813983          	ld	s3,552(sp)
    8020607c:	b5c1                	j	80205f3c <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    8020607e:	892a                	mv	s2,a0
  if (dst)
    80206080:	bd75                	j	80205f3c <sys_rename+0xfc>
    80206082:	23813483          	ld	s1,568(sp)
    80206086:	23013903          	ld	s2,560(sp)
    8020608a:	bde9                	j	80205f64 <sys_rename+0x124>

000000008020608c <sys_shutdown>:
uint64 sys_shutdown() {
    8020608c:	1141                	addi	sp,sp,-16
    8020608e:	e422                	sd	s0,8(sp)
    80206090:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80206092:	4501                	li	a0,0
    80206094:	4581                	li	a1,0
    80206096:	4601                	li	a2,0
    80206098:	4681                	li	a3,0
    8020609a:	48a1                	li	a7,8
    8020609c:	00000073          	ecall
}
    802060a0:	4501                	li	a0,0
    802060a2:	6422                	ld	s0,8(sp)
    802060a4:	0141                	addi	sp,sp,16
    802060a6:	8082                	ret

00000000802060a8 <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    802060a8:	14050863          	beqz	a0,802061f8 <get_path+0x150>
int get_path(char *path, int fd) {
    802060ac:	dc010113          	addi	sp,sp,-576
    802060b0:	22113c23          	sd	ra,568(sp)
    802060b4:	22813823          	sd	s0,560(sp)
    802060b8:	23213023          	sd	s2,544(sp)
    802060bc:	21313c23          	sd	s3,536(sp)
    802060c0:	0480                	addi	s0,sp,576
    802060c2:	89aa                	mv	s3,a0
    802060c4:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    802060c6:	00054783          	lbu	a5,0(a0)
    802060ca:	02f00713          	li	a4,47
    802060ce:	4501                	li	a0,0
    802060d0:	10e78063          	beq	a5,a4,802061d0 <get_path+0x128>
    802060d4:	22913423          	sd	s1,552(sp)

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    802060d8:	02e00613          	li	a2,46
    char *rel = path;
    802060dc:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    802060de:	02e00693          	li	a3,46
    802060e2:	00c79b63          	bne	a5,a2,802060f8 <get_path+0x50>
    802060e6:	0014c783          	lbu	a5,1(s1)
    802060ea:	00e79763          	bne	a5,a4,802060f8 <get_path+0x50>
        rel += 2;
    802060ee:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    802060f0:	0004c783          	lbu	a5,0(s1)
    802060f4:	fed789e3          	beq	a5,a3,802060e6 <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    802060f8:	f9c00793          	li	a5,-100
    802060fc:	0ef90563          	beq	s2,a5,802061e6 <get_path+0x13e>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80206100:	0009079b          	sext.w	a5,s2
    80206104:	473d                	li	a4,15
    80206106:	0ef76b63          	bltu	a4,a5,802061fc <get_path+0x154>
        struct file *f = myproc()->ofile[fd];
    8020610a:	ffffc097          	auipc	ra,0xffffc
    8020610e:	b12080e7          	jalr	-1262(ra) # 80201c1c <myproc>
    80206112:	0969                	addi	s2,s2,26
    80206114:	090e                	slli	s2,s2,0x3
    80206116:	954a                	add	a0,a0,s2
    80206118:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    8020611a:	c7ed                	beqz	a5,80206204 <get_path+0x15c>
    8020611c:	6f88                	ld	a0,24(a5)
    8020611e:	10054783          	lbu	a5,256(a0)
    80206122:	8bc1                	andi	a5,a5,16
    80206124:	c7e5                	beqz	a5,8020620c <get_path+0x164>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80206126:	10400613          	li	a2,260
    8020612a:	ec840593          	addi	a1,s0,-312
    8020612e:	fffff097          	auipc	ra,0xfffff
    80206132:	fe2080e7          	jalr	-30(ra) # 80205110 <get_abspath>
    80206136:	0c054f63          	bltz	a0,80206214 <get_path+0x16c>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    8020613a:	10400613          	li	a2,260
    8020613e:	ec840593          	addi	a1,s0,-312
    80206142:	dc040913          	addi	s2,s0,-576
    80206146:	854a                	mv	a0,s2
    80206148:	ffffa097          	auipc	ra,0xffffa
    8020614c:	78c080e7          	jalr	1932(ra) # 802008d4 <safestrcpy>
    int len = strlen(final);
    80206150:	854a                	mv	a0,s2
    80206152:	ffffa097          	auipc	ra,0xffffa
    80206156:	7b4080e7          	jalr	1972(ra) # 80200906 <strlen>
    if (len > 1) {
    8020615a:	4785                	li	a5,1
    8020615c:	08a7dc63          	bge	a5,a0,802061f4 <get_path+0x14c>
        if (len + 1 >= sizeof(final)) return -1;
    80206160:	0015079b          	addiw	a5,a0,1
    80206164:	0007891b          	sext.w	s2,a5
    80206168:	10300713          	li	a4,259
    8020616c:	0b276863          	bltu	a4,s2,8020621c <get_path+0x174>
        final[len++] = '/';
    80206170:	fd050793          	addi	a5,a0,-48
    80206174:	00878533          	add	a0,a5,s0
    80206178:	02f00793          	li	a5,47
    8020617c:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    80206180:	fd090793          	addi	a5,s2,-48
    80206184:	97a2                	add	a5,a5,s0
    80206186:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    8020618a:	8526                	mv	a0,s1
    8020618c:	ffffa097          	auipc	ra,0xffffa
    80206190:	77a080e7          	jalr	1914(ra) # 80200906 <strlen>
    80206194:	0125053b          	addw	a0,a0,s2
    80206198:	10300793          	li	a5,259
    8020619c:	08a7c463          	blt	a5,a0,80206224 <get_path+0x17c>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    802061a0:	10400613          	li	a2,260
    802061a4:	4126063b          	subw	a2,a2,s2
    802061a8:	85a6                	mv	a1,s1
    802061aa:	dc040493          	addi	s1,s0,-576
    802061ae:	01248533          	add	a0,s1,s2
    802061b2:	ffffa097          	auipc	ra,0xffffa
    802061b6:	722080e7          	jalr	1826(ra) # 802008d4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    802061ba:	10400613          	li	a2,260
    802061be:	85a6                	mv	a1,s1
    802061c0:	854e                	mv	a0,s3
    802061c2:	ffffa097          	auipc	ra,0xffffa
    802061c6:	712080e7          	jalr	1810(ra) # 802008d4 <safestrcpy>
    return 0;
    802061ca:	4501                	li	a0,0
    802061cc:	22813483          	ld	s1,552(sp)
}
    802061d0:	23813083          	ld	ra,568(sp)
    802061d4:	23013403          	ld	s0,560(sp)
    802061d8:	22013903          	ld	s2,544(sp)
    802061dc:	21813983          	ld	s3,536(sp)
    802061e0:	24010113          	addi	sp,sp,576
    802061e4:	8082                	ret
        base_de = myproc()->cwd;
    802061e6:	ffffc097          	auipc	ra,0xffffc
    802061ea:	a36080e7          	jalr	-1482(ra) # 80201c1c <myproc>
    802061ee:	15853503          	ld	a0,344(a0)
    802061f2:	bf15                	j	80206126 <get_path+0x7e>
    int len = strlen(final);
    802061f4:	892a                	mv	s2,a0
    802061f6:	bf51                	j	8020618a <get_path+0xe2>
    if (path == 0) return -1;
    802061f8:	557d                	li	a0,-1
}
    802061fa:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    802061fc:	557d                	li	a0,-1
    802061fe:	22813483          	ld	s1,552(sp)
    80206202:	b7f9                	j	802061d0 <get_path+0x128>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80206204:	557d                	li	a0,-1
    80206206:	22813483          	ld	s1,552(sp)
    8020620a:	b7d9                	j	802061d0 <get_path+0x128>
    8020620c:	557d                	li	a0,-1
    8020620e:	22813483          	ld	s1,552(sp)
    80206212:	bf7d                	j	802061d0 <get_path+0x128>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80206214:	557d                	li	a0,-1
    80206216:	22813483          	ld	s1,552(sp)
    8020621a:	bf5d                	j	802061d0 <get_path+0x128>
        if (len + 1 >= sizeof(final)) return -1;
    8020621c:	557d                	li	a0,-1
    8020621e:	22813483          	ld	s1,552(sp)
    80206222:	b77d                	j	802061d0 <get_path+0x128>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80206224:	557d                	li	a0,-1
    80206226:	22813483          	ld	s1,552(sp)
    8020622a:	b75d                	j	802061d0 <get_path+0x128>

000000008020622c <sys_openat>:


  uint64
sys_openat(void)
{
    8020622c:	714d                	addi	sp,sp,-336
    8020622e:	e686                	sd	ra,328(sp)
    80206230:	e2a2                	sd	s0,320(sp)
    80206232:	fe26                	sd	s1,312(sp)
    80206234:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80206236:	ec440593          	addi	a1,s0,-316
    8020623a:	4501                	li	a0,0
    8020623c:	ffffd097          	auipc	ra,0xffffd
    80206240:	16a080e7          	jalr	362(ra) # 802033a6 <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    80206244:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    80206246:	10054163          	bltz	a0,80206348 <sys_openat+0x11c>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    8020624a:	10400613          	li	a2,260
    8020624e:	ec840593          	addi	a1,s0,-312
    80206252:	4505                	li	a0,1
    80206254:	ffffd097          	auipc	ra,0xffffd
    80206258:	1d6080e7          	jalr	470(ra) # 8020342a <argstr>
    if (argint(0, &dirfd) < 0 ||
    8020625c:	0e054663          	bltz	a0,80206348 <sys_openat+0x11c>
        argint(2, &flags) < 0 ||
    80206260:	ec040593          	addi	a1,s0,-320
    80206264:	4509                	li	a0,2
    80206266:	ffffd097          	auipc	ra,0xffffd
    8020626a:	140080e7          	jalr	320(ra) # 802033a6 <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    8020626e:	0c054d63          	bltz	a0,80206348 <sys_openat+0x11c>
        argint(3, &mode) < 0)
    80206272:	ebc40593          	addi	a1,s0,-324
    80206276:	450d                	li	a0,3
    80206278:	ffffd097          	auipc	ra,0xffffd
    8020627c:	12e080e7          	jalr	302(ra) # 802033a6 <argint>
        argint(2, &flags) < 0 ||
    80206280:	0c054463          	bltz	a0,80206348 <sys_openat+0x11c>
    if (strlen(path) == 0)
    80206284:	ec840513          	addi	a0,s0,-312
    80206288:	ffffa097          	auipc	ra,0xffffa
    8020628c:	67e080e7          	jalr	1662(ra) # 80200906 <strlen>
    80206290:	cd45                	beqz	a0,80206348 <sys_openat+0x11c>
        return -1;

    if (get_path(path, dirfd) < 0)
    80206292:	ec442583          	lw	a1,-316(s0)
    80206296:	ec840513          	addi	a0,s0,-312
    8020629a:	00000097          	auipc	ra,0x0
    8020629e:	e0e080e7          	jalr	-498(ra) # 802060a8 <get_path>
    802062a2:	12054363          	bltz	a0,802063c8 <sys_openat+0x19c>
    802062a6:	fa4a                	sd	s2,304(sp)
        return -1;

    if (flags & LINUX_O_CREAT) {
    802062a8:	ec042783          	lw	a5,-320(s0)
    802062ac:	0407f713          	andi	a4,a5,64
    802062b0:	c709                	beqz	a4,802062ba <sys_openat+0x8e>
        flags |= O_CREATE; 
    802062b2:	2007e793          	ori	a5,a5,512
    802062b6:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    802062ba:	ec042783          	lw	a5,-320(s0)
    802062be:	2007f793          	andi	a5,a5,512
    802062c2:	cbc9                	beqz	a5,80206354 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    802062c4:	ebc42603          	lw	a2,-324(s0)
    802062c8:	4589                	li	a1,2
    802062ca:	ec840513          	addi	a0,s0,-312
    802062ce:	fffff097          	auipc	ra,0xfffff
    802062d2:	1dc080e7          	jalr	476(ra) # 802054aa <create>
    802062d6:	892a                	mv	s2,a0
        if (ep == 0)
    802062d8:	c975                	beqz	a0,802063cc <sys_openat+0x1a0>
    802062da:	f64e                	sd	s3,296(sp)
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    802062dc:	ffffe097          	auipc	ra,0xffffe
    802062e0:	156080e7          	jalr	342(ra) # 80204432 <filealloc>
    802062e4:	89aa                	mv	s3,a0
    802062e6:	cd4d                	beqz	a0,802063a0 <sys_openat+0x174>
    802062e8:	fffff097          	auipc	ra,0xfffff
    802062ec:	db8080e7          	jalr	-584(ra) # 802050a0 <fdalloc>
    802062f0:	84aa                	mv	s1,a0
    802062f2:	0a054263          	bltz	a0,80206396 <sys_openat+0x16a>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    802062f6:	10094783          	lbu	a5,256(s2)
    802062fa:	8bc1                	andi	a5,a5,16
    802062fc:	e791                	bnez	a5,80206308 <sys_openat+0xdc>
    802062fe:	ec042783          	lw	a5,-320(s0)
    80206302:	4007f793          	andi	a5,a5,1024
    80206306:	ebdd                	bnez	a5,802063bc <sys_openat+0x190>
        etrunc(ep);

    f->type = FD_ENTRY;
    80206308:	4789                	li	a5,2
    8020630a:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    8020630e:	ec042783          	lw	a5,-320(s0)
    80206312:	0047f693          	andi	a3,a5,4
    80206316:	4701                	li	a4,0
    80206318:	c299                	beqz	a3,8020631e <sys_openat+0xf2>
    8020631a:	10892703          	lw	a4,264(s2)
    8020631e:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    80206322:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80206326:	0017c713          	xori	a4,a5,1
    8020632a:	8b05                	andi	a4,a4,1
    8020632c:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    80206330:	8b8d                	andi	a5,a5,3
    80206332:	00f037b3          	snez	a5,a5
    80206336:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    8020633a:	854a                	mv	a0,s2
    8020633c:	00001097          	auipc	ra,0x1
    80206340:	63a080e7          	jalr	1594(ra) # 80207976 <eunlock>
    return fd;
    80206344:	7952                	ld	s2,304(sp)
    80206346:	79b2                	ld	s3,296(sp)
}
    80206348:	8526                	mv	a0,s1
    8020634a:	60b6                	ld	ra,328(sp)
    8020634c:	6416                	ld	s0,320(sp)
    8020634e:	74f2                	ld	s1,312(sp)
    80206350:	6171                	addi	sp,sp,336
    80206352:	8082                	ret
        if ((ep = ename(path)) == 0)
    80206354:	ec840513          	addi	a0,s0,-312
    80206358:	00002097          	auipc	ra,0x2
    8020635c:	e0e080e7          	jalr	-498(ra) # 80208166 <ename>
    80206360:	892a                	mv	s2,a0
    80206362:	c925                	beqz	a0,802063d2 <sys_openat+0x1a6>
        elock(ep);
    80206364:	00001097          	auipc	ra,0x1
    80206368:	5dc080e7          	jalr	1500(ra) # 80207940 <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    8020636c:	10094783          	lbu	a5,256(s2)
    80206370:	8bc1                	andi	a5,a5,16
    80206372:	d7a5                	beqz	a5,802062da <sys_openat+0xae>
    80206374:	ec042783          	lw	a5,-320(s0)
    80206378:	8b8d                	andi	a5,a5,3
    8020637a:	d3a5                	beqz	a5,802062da <sys_openat+0xae>
            eunlock(ep);
    8020637c:	854a                	mv	a0,s2
    8020637e:	00001097          	auipc	ra,0x1
    80206382:	5f8080e7          	jalr	1528(ra) # 80207976 <eunlock>
            eput(ep);
    80206386:	854a                	mv	a0,s2
    80206388:	00001097          	auipc	ra,0x1
    8020638c:	63c080e7          	jalr	1596(ra) # 802079c4 <eput>
            return -1;
    80206390:	54fd                	li	s1,-1
    80206392:	7952                	ld	s2,304(sp)
    80206394:	bf55                	j	80206348 <sys_openat+0x11c>
        if (f) fileclose(f);
    80206396:	854e                	mv	a0,s3
    80206398:	ffffe097          	auipc	ra,0xffffe
    8020639c:	156080e7          	jalr	342(ra) # 802044ee <fileclose>
        eunlock(ep);
    802063a0:	854a                	mv	a0,s2
    802063a2:	00001097          	auipc	ra,0x1
    802063a6:	5d4080e7          	jalr	1492(ra) # 80207976 <eunlock>
        eput(ep);
    802063aa:	854a                	mv	a0,s2
    802063ac:	00001097          	auipc	ra,0x1
    802063b0:	618080e7          	jalr	1560(ra) # 802079c4 <eput>
        return -1;
    802063b4:	54fd                	li	s1,-1
    802063b6:	7952                	ld	s2,304(sp)
    802063b8:	79b2                	ld	s3,296(sp)
    802063ba:	b779                	j	80206348 <sys_openat+0x11c>
        etrunc(ep);
    802063bc:	854a                	mv	a0,s2
    802063be:	00001097          	auipc	ra,0x1
    802063c2:	518080e7          	jalr	1304(ra) # 802078d6 <etrunc>
    802063c6:	b789                	j	80206308 <sys_openat+0xdc>
        return -1;
    802063c8:	54fd                	li	s1,-1
    802063ca:	bfbd                	j	80206348 <sys_openat+0x11c>
            return -1;
    802063cc:	54fd                	li	s1,-1
    802063ce:	7952                	ld	s2,304(sp)
    802063d0:	bfa5                	j	80206348 <sys_openat+0x11c>
            return -1;
    802063d2:	54fd                	li	s1,-1
    802063d4:	7952                	ld	s2,304(sp)
    802063d6:	bf8d                	j	80206348 <sys_openat+0x11c>

00000000802063d8 <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    802063d8:	7169                	addi	sp,sp,-304
    802063da:	f606                	sd	ra,296(sp)
    802063dc:	f222                	sd	s0,288(sp)
    802063de:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    802063e0:	fdc40593          	addi	a1,s0,-36
    802063e4:	4501                	li	a0,0
    802063e6:	ffffd097          	auipc	ra,0xffffd
    802063ea:	fc0080e7          	jalr	-64(ra) # 802033a6 <argint>
    return -1;
    802063ee:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    802063f0:	06054a63          	bltz	a0,80206464 <sys_mkdirat+0x8c>
    802063f4:	10400613          	li	a2,260
    802063f8:	ed040593          	addi	a1,s0,-304
    802063fc:	4505                	li	a0,1
    802063fe:	ffffd097          	auipc	ra,0xffffd
    80206402:	02c080e7          	jalr	44(ra) # 8020342a <argstr>
    return -1;
    80206406:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206408:	04054e63          	bltz	a0,80206464 <sys_mkdirat+0x8c>
    8020640c:	fd840593          	addi	a1,s0,-40
    80206410:	4509                	li	a0,2
    80206412:	ffffd097          	auipc	ra,0xffffd
    80206416:	f94080e7          	jalr	-108(ra) # 802033a6 <argint>
    return -1;
    8020641a:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    8020641c:	04054463          	bltz	a0,80206464 <sys_mkdirat+0x8c>
  if(get_path(path, dirfd) < 0)
    80206420:	fdc42583          	lw	a1,-36(s0)
    80206424:	ed040513          	addi	a0,s0,-304
    80206428:	00000097          	auipc	ra,0x0
    8020642c:	c80080e7          	jalr	-896(ra) # 802060a8 <get_path>
    return -1;
    80206430:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206432:	02054963          	bltz	a0,80206464 <sys_mkdirat+0x8c>
    80206436:	ee26                	sd	s1,280(sp)
  if((ep = create(path, T_DIR, mode)) == 0)
    80206438:	fd842603          	lw	a2,-40(s0)
    8020643c:	4585                	li	a1,1
    8020643e:	ed040513          	addi	a0,s0,-304
    80206442:	fffff097          	auipc	ra,0xfffff
    80206446:	068080e7          	jalr	104(ra) # 802054aa <create>
    8020644a:	84aa                	mv	s1,a0
    8020644c:	c10d                	beqz	a0,8020646e <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    8020644e:	00001097          	auipc	ra,0x1
    80206452:	528080e7          	jalr	1320(ra) # 80207976 <eunlock>
  eput(ep);
    80206456:	8526                	mv	a0,s1
    80206458:	00001097          	auipc	ra,0x1
    8020645c:	56c080e7          	jalr	1388(ra) # 802079c4 <eput>
  return 0;
    80206460:	4781                	li	a5,0
    80206462:	64f2                	ld	s1,280(sp)
}
    80206464:	853e                	mv	a0,a5
    80206466:	70b2                	ld	ra,296(sp)
    80206468:	7412                	ld	s0,288(sp)
    8020646a:	6155                	addi	sp,sp,304
    8020646c:	8082                	ret
    return -1;
    8020646e:	57fd                	li	a5,-1
    80206470:	64f2                	ld	s1,280(sp)
    80206472:	bfcd                	j	80206464 <sys_mkdirat+0x8c>

0000000080206474 <sys_unlinkat>:

uint64
sys_unlinkat(void)
{
    80206474:	7169                	addi	sp,sp,-304
    80206476:	f606                	sd	ra,296(sp)
    80206478:	f222                	sd	s0,288(sp)
    8020647a:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    8020647c:	fdc40593          	addi	a1,s0,-36
    80206480:	4501                	li	a0,0
    80206482:	ffffd097          	auipc	ra,0xffffd
    80206486:	f24080e7          	jalr	-220(ra) # 802033a6 <argint>
    return -1;
    8020648a:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    8020648c:	02054d63          	bltz	a0,802064c6 <sys_unlinkat+0x52>
    80206490:	10400613          	li	a2,260
    80206494:	ed040593          	addi	a1,s0,-304
    80206498:	4505                	li	a0,1
    8020649a:	ffffd097          	auipc	ra,0xffffd
    8020649e:	f90080e7          	jalr	-112(ra) # 8020342a <argstr>
    return -1;
    802064a2:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802064a4:	02054163          	bltz	a0,802064c6 <sys_unlinkat+0x52>
    802064a8:	fd840593          	addi	a1,s0,-40
    802064ac:	4509                	li	a0,2
    802064ae:	ffffd097          	auipc	ra,0xffffd
    802064b2:	ef8080e7          	jalr	-264(ra) # 802033a6 <argint>
    802064b6:	10054663          	bltz	a0,802065c2 <sys_unlinkat+0x14e>
  if(flags != 0 && flags != 0x200)
    802064ba:	fd842703          	lw	a4,-40(s0)
    802064be:	dff77713          	andi	a4,a4,-513
    return -1;
    802064c2:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    802064c4:	c711                	beqz	a4,802064d0 <sys_unlinkat+0x5c>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    802064c6:	853e                	mv	a0,a5
    802064c8:	70b2                	ld	ra,296(sp)
    802064ca:	7412                	ld	s0,288(sp)
    802064cc:	6155                	addi	sp,sp,304
    802064ce:	8082                	ret
  if(get_path(path, dirfd) < 0)
    802064d0:	fdc42583          	lw	a1,-36(s0)
    802064d4:	ed040513          	addi	a0,s0,-304
    802064d8:	00000097          	auipc	ra,0x0
    802064dc:	bd0080e7          	jalr	-1072(ra) # 802060a8 <get_path>
    return -1;
    802064e0:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    802064e2:	fe0542e3          	bltz	a0,802064c6 <sys_unlinkat+0x52>
    802064e6:	ee26                	sd	s1,280(sp)
  int len = strlen(path);
    802064e8:	ed040493          	addi	s1,s0,-304
    802064ec:	8526                	mv	a0,s1
    802064ee:	ffffa097          	auipc	ra,0xffffa
    802064f2:	418080e7          	jalr	1048(ra) # 80200906 <strlen>
  char *s = path + len - 1;
    802064f6:	157d                	addi	a0,a0,-1
    802064f8:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    802064fa:	02f00713          	li	a4,47
    802064fe:	86a6                	mv	a3,s1
    80206500:	00956963          	bltu	a0,s1,80206512 <sys_unlinkat+0x9e>
    80206504:	00054783          	lbu	a5,0(a0)
    80206508:	06e79963          	bne	a5,a4,8020657a <sys_unlinkat+0x106>
    s--;
    8020650c:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    8020650e:	fed57be3          	bgeu	a0,a3,80206504 <sys_unlinkat+0x90>
  if((ep = ename(path)) == NULL)
    80206512:	ed040513          	addi	a0,s0,-304
    80206516:	00002097          	auipc	ra,0x2
    8020651a:	c50080e7          	jalr	-944(ra) # 80208166 <ename>
    8020651e:	84aa                	mv	s1,a0
    80206520:	c555                	beqz	a0,802065cc <sys_unlinkat+0x158>
  elock(ep);
    80206522:	00001097          	auipc	ra,0x1
    80206526:	41e080e7          	jalr	1054(ra) # 80207940 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020652a:	1004c783          	lbu	a5,256(s1)
    8020652e:	8bc1                	andi	a5,a5,16
    80206530:	c799                	beqz	a5,8020653e <sys_unlinkat+0xca>
    80206532:	8526                	mv	a0,s1
    80206534:	fffff097          	auipc	ra,0xfffff
    80206538:	bae080e7          	jalr	-1106(ra) # 802050e2 <isdirempty>
    8020653c:	c535                	beqz	a0,802065a8 <sys_unlinkat+0x134>
  elock(ep->parent);
    8020653e:	1204b503          	ld	a0,288(s1)
    80206542:	00001097          	auipc	ra,0x1
    80206546:	3fe080e7          	jalr	1022(ra) # 80207940 <elock>
  eremove(ep);
    8020654a:	8526                	mv	a0,s1
    8020654c:	00001097          	auipc	ra,0x1
    80206550:	2c0080e7          	jalr	704(ra) # 8020780c <eremove>
  eunlock(ep->parent);
    80206554:	1204b503          	ld	a0,288(s1)
    80206558:	00001097          	auipc	ra,0x1
    8020655c:	41e080e7          	jalr	1054(ra) # 80207976 <eunlock>
  eunlock(ep);
    80206560:	8526                	mv	a0,s1
    80206562:	00001097          	auipc	ra,0x1
    80206566:	414080e7          	jalr	1044(ra) # 80207976 <eunlock>
  eput(ep);
    8020656a:	8526                	mv	a0,s1
    8020656c:	00001097          	auipc	ra,0x1
    80206570:	458080e7          	jalr	1112(ra) # 802079c4 <eput>
  return 0;
    80206574:	4781                	li	a5,0
    80206576:	64f2                	ld	s1,280(sp)
    80206578:	b7b9                	j	802064c6 <sys_unlinkat+0x52>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    8020657a:	ed040793          	addi	a5,s0,-304
    8020657e:	f8f56ae3          	bltu	a0,a5,80206512 <sys_unlinkat+0x9e>
    80206582:	00054703          	lbu	a4,0(a0)
    80206586:	02e00793          	li	a5,46
    8020658a:	f8f714e3          	bne	a4,a5,80206512 <sys_unlinkat+0x9e>
    8020658e:	ed040793          	addi	a5,s0,-304
    80206592:	02f50a63          	beq	a0,a5,802065c6 <sys_unlinkat+0x152>
    80206596:	fff54703          	lbu	a4,-1(a0)
    8020659a:	02f00793          	li	a5,47
    8020659e:	f6f71ae3          	bne	a4,a5,80206512 <sys_unlinkat+0x9e>
    return -1;
    802065a2:	57fd                	li	a5,-1
    802065a4:	64f2                	ld	s1,280(sp)
    802065a6:	b705                	j	802064c6 <sys_unlinkat+0x52>
    eunlock(ep);
    802065a8:	8526                	mv	a0,s1
    802065aa:	00001097          	auipc	ra,0x1
    802065ae:	3cc080e7          	jalr	972(ra) # 80207976 <eunlock>
    eput(ep);
    802065b2:	8526                	mv	a0,s1
    802065b4:	00001097          	auipc	ra,0x1
    802065b8:	410080e7          	jalr	1040(ra) # 802079c4 <eput>
    return -1;
    802065bc:	57fd                	li	a5,-1
    802065be:	64f2                	ld	s1,280(sp)
    802065c0:	b719                	j	802064c6 <sys_unlinkat+0x52>
    return -1;
    802065c2:	57fd                	li	a5,-1
    802065c4:	b709                	j	802064c6 <sys_unlinkat+0x52>
    return -1;
    802065c6:	57fd                	li	a5,-1
    802065c8:	64f2                	ld	s1,280(sp)
    802065ca:	bdf5                	j	802064c6 <sys_unlinkat+0x52>
    return -1;
    802065cc:	57fd                	li	a5,-1
    802065ce:	64f2                	ld	s1,280(sp)
    802065d0:	bddd                	j	802064c6 <sys_unlinkat+0x52>

00000000802065d2 <sys_mount>:

uint64
sys_mount(void)
{
    802065d2:	1141                	addi	sp,sp,-16
    802065d4:	e422                	sd	s0,8(sp)
    802065d6:	0800                	addi	s0,sp,16
  return 0;
}
    802065d8:	4501                	li	a0,0
    802065da:	6422                	ld	s0,8(sp)
    802065dc:	0141                	addi	sp,sp,16
    802065de:	8082                	ret

00000000802065e0 <sys_umount2>:

uint64
sys_umount2(void)
{
    802065e0:	1141                	addi	sp,sp,-16
    802065e2:	e422                	sd	s0,8(sp)
    802065e4:	0800                	addi	s0,sp,16
  return 0;
}
    802065e6:	4501                	li	a0,0
    802065e8:	6422                	ld	s0,8(sp)
    802065ea:	0141                	addi	sp,sp,16
    802065ec:	8082                	ret
	...

00000000802065f0 <kernelvec>:
    802065f0:	7111                	addi	sp,sp,-256
    802065f2:	e006                	sd	ra,0(sp)
    802065f4:	e40a                	sd	sp,8(sp)
    802065f6:	e80e                	sd	gp,16(sp)
    802065f8:	ec12                	sd	tp,24(sp)
    802065fa:	f016                	sd	t0,32(sp)
    802065fc:	f41a                	sd	t1,40(sp)
    802065fe:	f81e                	sd	t2,48(sp)
    80206600:	fc22                	sd	s0,56(sp)
    80206602:	e0a6                	sd	s1,64(sp)
    80206604:	e4aa                	sd	a0,72(sp)
    80206606:	e8ae                	sd	a1,80(sp)
    80206608:	ecb2                	sd	a2,88(sp)
    8020660a:	f0b6                	sd	a3,96(sp)
    8020660c:	f4ba                	sd	a4,104(sp)
    8020660e:	f8be                	sd	a5,112(sp)
    80206610:	fcc2                	sd	a6,120(sp)
    80206612:	e146                	sd	a7,128(sp)
    80206614:	e54a                	sd	s2,136(sp)
    80206616:	e94e                	sd	s3,144(sp)
    80206618:	ed52                	sd	s4,152(sp)
    8020661a:	f156                	sd	s5,160(sp)
    8020661c:	f55a                	sd	s6,168(sp)
    8020661e:	f95e                	sd	s7,176(sp)
    80206620:	fd62                	sd	s8,184(sp)
    80206622:	e1e6                	sd	s9,192(sp)
    80206624:	e5ea                	sd	s10,200(sp)
    80206626:	e9ee                	sd	s11,208(sp)
    80206628:	edf2                	sd	t3,216(sp)
    8020662a:	f1f6                	sd	t4,224(sp)
    8020662c:	f5fa                	sd	t5,232(sp)
    8020662e:	f9fe                	sd	t6,240(sp)
    80206630:	8f9fc0ef          	jal	80202f28 <kerneltrap>
    80206634:	6082                	ld	ra,0(sp)
    80206636:	6122                	ld	sp,8(sp)
    80206638:	61c2                	ld	gp,16(sp)
    8020663a:	7282                	ld	t0,32(sp)
    8020663c:	7322                	ld	t1,40(sp)
    8020663e:	73c2                	ld	t2,48(sp)
    80206640:	7462                	ld	s0,56(sp)
    80206642:	6486                	ld	s1,64(sp)
    80206644:	6526                	ld	a0,72(sp)
    80206646:	65c6                	ld	a1,80(sp)
    80206648:	6666                	ld	a2,88(sp)
    8020664a:	7686                	ld	a3,96(sp)
    8020664c:	7726                	ld	a4,104(sp)
    8020664e:	77c6                	ld	a5,112(sp)
    80206650:	7866                	ld	a6,120(sp)
    80206652:	688a                	ld	a7,128(sp)
    80206654:	692a                	ld	s2,136(sp)
    80206656:	69ca                	ld	s3,144(sp)
    80206658:	6a6a                	ld	s4,152(sp)
    8020665a:	7a8a                	ld	s5,160(sp)
    8020665c:	7b2a                	ld	s6,168(sp)
    8020665e:	7bca                	ld	s7,176(sp)
    80206660:	7c6a                	ld	s8,184(sp)
    80206662:	6c8e                	ld	s9,192(sp)
    80206664:	6d2e                	ld	s10,200(sp)
    80206666:	6dce                	ld	s11,208(sp)
    80206668:	6e6e                	ld	t3,216(sp)
    8020666a:	7e8e                	ld	t4,224(sp)
    8020666c:	7f2e                	ld	t5,232(sp)
    8020666e:	7fce                	ld	t6,240(sp)
    80206670:	6111                	addi	sp,sp,256
    80206672:	10200073          	sret
	...

000000008020667e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020667e:	1141                	addi	sp,sp,-16
    80206680:	e406                	sd	ra,8(sp)
    80206682:	e022                	sd	s0,0(sp)
    80206684:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80206686:	00004597          	auipc	a1,0x4
    8020668a:	60a58593          	addi	a1,a1,1546 # 8020ac90 <etext+0xc90>
    8020668e:	00027517          	auipc	a0,0x27
    80206692:	37a50513          	addi	a0,a0,890 # 8022da08 <tickslock>
    80206696:	ffffa097          	auipc	ra,0xffffa
    8020669a:	014080e7          	jalr	20(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020669e:	60a2                	ld	ra,8(sp)
    802066a0:	6402                	ld	s0,0(sp)
    802066a2:	0141                	addi	sp,sp,16
    802066a4:	8082                	ret

00000000802066a6 <set_next_timeout>:

void
set_next_timeout() {
    802066a6:	1141                	addi	sp,sp,-16
    802066a8:	e422                	sd	s0,8(sp)
    802066aa:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    802066ac:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    802066b0:	001dc7b7          	lui	a5,0x1dc
    802066b4:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    802066b8:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    802066ba:	4581                	li	a1,0
    802066bc:	4601                	li	a2,0
    802066be:	4681                	li	a3,0
    802066c0:	4881                	li	a7,0
    802066c2:	00000073          	ecall
}
    802066c6:	6422                	ld	s0,8(sp)
    802066c8:	0141                	addi	sp,sp,16
    802066ca:	8082                	ret

00000000802066cc <timer_tick>:

void timer_tick() {
    802066cc:	1101                	addi	sp,sp,-32
    802066ce:	ec06                	sd	ra,24(sp)
    802066d0:	e822                	sd	s0,16(sp)
    802066d2:	e426                	sd	s1,8(sp)
    802066d4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    802066d6:	00027497          	auipc	s1,0x27
    802066da:	33248493          	addi	s1,s1,818 # 8022da08 <tickslock>
    802066de:	8526                	mv	a0,s1
    802066e0:	ffffa097          	auipc	ra,0xffffa
    802066e4:	00e080e7          	jalr	14(ra) # 802006ee <acquire>
    ticks++;
    802066e8:	4c9c                	lw	a5,24(s1)
    802066ea:	2785                	addiw	a5,a5,1
    802066ec:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802066ee:	00027517          	auipc	a0,0x27
    802066f2:	33250513          	addi	a0,a0,818 # 8022da20 <ticks>
    802066f6:	ffffc097          	auipc	ra,0xffffc
    802066fa:	01a080e7          	jalr	26(ra) # 80202710 <wakeup>
    release(&tickslock);
    802066fe:	8526                	mv	a0,s1
    80206700:	ffffa097          	auipc	ra,0xffffa
    80206704:	042080e7          	jalr	66(ra) # 80200742 <release>
    set_next_timeout();
    80206708:	00000097          	auipc	ra,0x0
    8020670c:	f9e080e7          	jalr	-98(ra) # 802066a6 <set_next_timeout>
}
    80206710:	60e2                	ld	ra,24(sp)
    80206712:	6442                	ld	s0,16(sp)
    80206714:	64a2                	ld	s1,8(sp)
    80206716:	6105                	addi	sp,sp,32
    80206718:	8082                	ret

000000008020671a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020671a:	1141                	addi	sp,sp,-16
    8020671c:	e406                	sd	ra,8(sp)
    8020671e:	e022                	sd	s0,0(sp)
    80206720:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80206722:	00002097          	auipc	ra,0x2
    80206726:	f9a080e7          	jalr	-102(ra) # 802086bc <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020672a:	60a2                	ld	ra,8(sp)
    8020672c:	6402                	ld	s0,0(sp)
    8020672e:	0141                	addi	sp,sp,16
    80206730:	8082                	ret

0000000080206732 <disk_read>:

void disk_read(struct buf *b)
{
    80206732:	1141                	addi	sp,sp,-16
    80206734:	e406                	sd	ra,8(sp)
    80206736:	e022                	sd	s0,0(sp)
    80206738:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020673a:	4581                	li	a1,0
    8020673c:	00002097          	auipc	ra,0x2
    80206740:	10e080e7          	jalr	270(ra) # 8020884a <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80206744:	60a2                	ld	ra,8(sp)
    80206746:	6402                	ld	s0,0(sp)
    80206748:	0141                	addi	sp,sp,16
    8020674a:	8082                	ret

000000008020674c <disk_write>:

void disk_write(struct buf *b)
{
    8020674c:	1141                	addi	sp,sp,-16
    8020674e:	e406                	sd	ra,8(sp)
    80206750:	e022                	sd	s0,0(sp)
    80206752:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80206754:	4585                	li	a1,1
    80206756:	00002097          	auipc	ra,0x2
    8020675a:	0f4080e7          	jalr	244(ra) # 8020884a <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020675e:	60a2                	ld	ra,8(sp)
    80206760:	6402                	ld	s0,0(sp)
    80206762:	0141                	addi	sp,sp,16
    80206764:	8082                	ret

0000000080206766 <disk_intr>:

void disk_intr(void)
{
    80206766:	1141                	addi	sp,sp,-16
    80206768:	e406                	sd	ra,8(sp)
    8020676a:	e022                	sd	s0,0(sp)
    8020676c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020676e:	00002097          	auipc	ra,0x2
    80206772:	366080e7          	jalr	870(ra) # 80208ad4 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80206776:	60a2                	ld	ra,8(sp)
    80206778:	6402                	ld	s0,0(sp)
    8020677a:	0141                	addi	sp,sp,16
    8020677c:	8082                	ret

000000008020677e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020677e:	1101                	addi	sp,sp,-32
    80206780:	ec06                	sd	ra,24(sp)
    80206782:	e822                	sd	s0,16(sp)
    80206784:	e426                	sd	s1,8(sp)
    80206786:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80206788:	100007b7          	lui	a5,0x10000
    8020678c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    8020678e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80206790:	00a7ea63          	bltu	a5,a0,802067a4 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206794:	00027797          	auipc	a5,0x27
    80206798:	29c7a783          	lw	a5,668(a5) # 8022da30 <fat+0x8>
    8020679c:	2785                	addiw	a5,a5,1
        return 0;
    8020679e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802067a0:	00a7f863          	bgeu	a5,a0,802067b0 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    802067a4:	8526                	mv	a0,s1
    802067a6:	60e2                	ld	ra,24(sp)
    802067a8:	6442                	ld	s0,16(sp)
    802067aa:	64a2                	ld	s1,8(sp)
    802067ac:	6105                	addi	sp,sp,32
    802067ae:	8082                	ret
    802067b0:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802067b2:	0025149b          	slliw	s1,a0,0x2
    802067b6:	00027917          	auipc	s2,0x27
    802067ba:	27290913          	addi	s2,s2,626 # 8022da28 <fat>
    802067be:	01095783          	lhu	a5,16(s2)
    802067c2:	02f4d7bb          	divuw	a5,s1,a5
    802067c6:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    802067ca:	9dbd                	addw	a1,a1,a5
    802067cc:	4501                	li	a0,0
    802067ce:	ffffe097          	auipc	ra,0xffffe
    802067d2:	8a2080e7          	jalr	-1886(ra) # 80204070 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802067d6:	01095783          	lhu	a5,16(s2)
    802067da:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    802067de:	1482                	slli	s1,s1,0x20
    802067e0:	9081                	srli	s1,s1,0x20
    802067e2:	009507b3          	add	a5,a0,s1
    802067e6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802067e8:	ffffe097          	auipc	ra,0xffffe
    802067ec:	9b4080e7          	jalr	-1612(ra) # 8020419c <brelse>
    return next_clus;
    802067f0:	6902                	ld	s2,0(sp)
    802067f2:	bf4d                	j	802067a4 <read_fat+0x26>

00000000802067f4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    802067f4:	711d                	addi	sp,sp,-96
    802067f6:	ec86                	sd	ra,88(sp)
    802067f8:	e8a2                	sd	s0,80(sp)
    802067fa:	e4a6                	sd	s1,72(sp)
    802067fc:	e0ca                	sd	s2,64(sp)
    802067fe:	fc4e                	sd	s3,56(sp)
    80206800:	f852                	sd	s4,48(sp)
    80206802:	f456                	sd	s5,40(sp)
    80206804:	f05a                	sd	s6,32(sp)
    80206806:	ec5e                	sd	s7,24(sp)
    80206808:	e862                	sd	s8,16(sp)
    8020680a:	e466                	sd	s9,8(sp)
    8020680c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020680e:	00027797          	auipc	a5,0x27
    80206812:	21a78793          	addi	a5,a5,538 # 8022da28 <fat>
    80206816:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020681a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020681e:	539c                	lw	a5,32(a5)
    80206820:	10078263          	beqz	a5,80206924 <alloc_clus+0x130>
    80206824:	0029591b          	srliw	s2,s2,0x2
    80206828:	0009099b          	sext.w	s3,s2
    8020682c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020682e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206832:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206834:	00027c97          	auipc	s9,0x27
    80206838:	1f4c8c93          	addi	s9,s9,500 # 8022da28 <fat>
    8020683c:	a0c9                	j	802068fe <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020683e:	10000737          	lui	a4,0x10000
    80206842:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80206844:	c398                	sw	a4,0(a5)
                bwrite(b);
    80206846:	8552                	mv	a0,s4
    80206848:	ffffe097          	auipc	ra,0xffffe
    8020684c:	918080e7          	jalr	-1768(ra) # 80204160 <bwrite>
                brelse(b);
    80206850:	8552                	mv	a0,s4
    80206852:	ffffe097          	auipc	ra,0xffffe
    80206856:	94a080e7          	jalr	-1718(ra) # 8020419c <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020685a:	0369093b          	mulw	s2,s2,s6
    8020685e:	0099093b          	addw	s2,s2,s1
    80206862:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206866:	00027717          	auipc	a4,0x27
    8020686a:	1c270713          	addi	a4,a4,450 # 8022da28 <fat>
    8020686e:	01274783          	lbu	a5,18(a4)
    80206872:	ffe9099b          	addiw	s3,s2,-2
    80206876:	02f989bb          	mulw	s3,s3,a5
    8020687a:	4318                	lw	a4,0(a4)
    8020687c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206880:	c7b1                	beqz	a5,802068cc <alloc_clus+0xd8>
    80206882:	4901                	li	s2,0
    80206884:	00027a17          	auipc	s4,0x27
    80206888:	1a4a0a13          	addi	s4,s4,420 # 8022da28 <fat>
        b = bread(0, sec++);
    8020688c:	013905bb          	addw	a1,s2,s3
    80206890:	4501                	li	a0,0
    80206892:	ffffd097          	auipc	ra,0xffffd
    80206896:	7de080e7          	jalr	2014(ra) # 80204070 <bread>
    8020689a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020689c:	20000613          	li	a2,512
    802068a0:	4581                	li	a1,0
    802068a2:	05850513          	addi	a0,a0,88
    802068a6:	ffffa097          	auipc	ra,0xffffa
    802068aa:	ee4080e7          	jalr	-284(ra) # 8020078a <memset>
        bwrite(b);
    802068ae:	8526                	mv	a0,s1
    802068b0:	ffffe097          	auipc	ra,0xffffe
    802068b4:	8b0080e7          	jalr	-1872(ra) # 80204160 <bwrite>
        brelse(b);
    802068b8:	8526                	mv	a0,s1
    802068ba:	ffffe097          	auipc	ra,0xffffe
    802068be:	8e2080e7          	jalr	-1822(ra) # 8020419c <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802068c2:	2905                	addiw	s2,s2,1
    802068c4:	012a4783          	lbu	a5,18(s4)
    802068c8:	fcf942e3          	blt	s2,a5,8020688c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    802068cc:	8556                	mv	a0,s5
    802068ce:	60e6                	ld	ra,88(sp)
    802068d0:	6446                	ld	s0,80(sp)
    802068d2:	64a6                	ld	s1,72(sp)
    802068d4:	6906                	ld	s2,64(sp)
    802068d6:	79e2                	ld	s3,56(sp)
    802068d8:	7a42                	ld	s4,48(sp)
    802068da:	7aa2                	ld	s5,40(sp)
    802068dc:	7b02                	ld	s6,32(sp)
    802068de:	6be2                	ld	s7,24(sp)
    802068e0:	6c42                	ld	s8,16(sp)
    802068e2:	6ca2                	ld	s9,8(sp)
    802068e4:	6125                	addi	sp,sp,96
    802068e6:	8082                	ret
        brelse(b);
    802068e8:	8552                	mv	a0,s4
    802068ea:	ffffe097          	auipc	ra,0xffffe
    802068ee:	8b2080e7          	jalr	-1870(ra) # 8020419c <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802068f2:	2b05                	addiw	s6,s6,1
    802068f4:	2b85                	addiw	s7,s7,1
    802068f6:	020ca783          	lw	a5,32(s9)
    802068fa:	02fb7563          	bgeu	s6,a5,80206924 <alloc_clus+0x130>
        b = bread(dev, sec);
    802068fe:	85de                	mv	a1,s7
    80206900:	8556                	mv	a0,s5
    80206902:	ffffd097          	auipc	ra,0xffffd
    80206906:	76e080e7          	jalr	1902(ra) # 80204070 <bread>
    8020690a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020690c:	fc098ee3          	beqz	s3,802068e8 <alloc_clus+0xf4>
    80206910:	05850793          	addi	a5,a0,88
    80206914:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80206916:	4398                	lw	a4,0(a5)
    80206918:	d31d                	beqz	a4,8020683e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020691a:	2485                	addiw	s1,s1,1
    8020691c:	0791                	addi	a5,a5,4
    8020691e:	fe999ce3          	bne	s3,s1,80206916 <alloc_clus+0x122>
    80206922:	b7d9                	j	802068e8 <alloc_clus+0xf4>
    panic("no clusters");
    80206924:	00004517          	auipc	a0,0x4
    80206928:	37450513          	addi	a0,a0,884 # 8020ac98 <etext+0xc98>
    8020692c:	ffffa097          	auipc	ra,0xffffa
    80206930:	818080e7          	jalr	-2024(ra) # 80200144 <panic>

0000000080206934 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206934:	00027797          	auipc	a5,0x27
    80206938:	0fc7a783          	lw	a5,252(a5) # 8022da30 <fat+0x8>
    8020693c:	2785                	addiw	a5,a5,1
    8020693e:	06a7e963          	bltu	a5,a0,802069b0 <write_fat+0x7c>
{
    80206942:	7179                	addi	sp,sp,-48
    80206944:	f406                	sd	ra,40(sp)
    80206946:	f022                	sd	s0,32(sp)
    80206948:	ec26                	sd	s1,24(sp)
    8020694a:	e84a                	sd	s2,16(sp)
    8020694c:	e44e                	sd	s3,8(sp)
    8020694e:	e052                	sd	s4,0(sp)
    80206950:	1800                	addi	s0,sp,48
    80206952:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206954:	0025149b          	slliw	s1,a0,0x2
    80206958:	00027a17          	auipc	s4,0x27
    8020695c:	0d0a0a13          	addi	s4,s4,208 # 8022da28 <fat>
    80206960:	010a5783          	lhu	a5,16(s4)
    80206964:	02f4d7bb          	divuw	a5,s1,a5
    80206968:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020696c:	9dbd                	addw	a1,a1,a5
    8020696e:	4501                	li	a0,0
    80206970:	ffffd097          	auipc	ra,0xffffd
    80206974:	700080e7          	jalr	1792(ra) # 80204070 <bread>
    80206978:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020697a:	010a5783          	lhu	a5,16(s4)
    8020697e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80206982:	1482                	slli	s1,s1,0x20
    80206984:	9081                	srli	s1,s1,0x20
    80206986:	94aa                	add	s1,s1,a0
    80206988:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020698c:	ffffd097          	auipc	ra,0xffffd
    80206990:	7d4080e7          	jalr	2004(ra) # 80204160 <bwrite>
    brelse(b);
    80206994:	854a                	mv	a0,s2
    80206996:	ffffe097          	auipc	ra,0xffffe
    8020699a:	806080e7          	jalr	-2042(ra) # 8020419c <brelse>
    return 0;
    8020699e:	4501                	li	a0,0
}
    802069a0:	70a2                	ld	ra,40(sp)
    802069a2:	7402                	ld	s0,32(sp)
    802069a4:	64e2                	ld	s1,24(sp)
    802069a6:	6942                	ld	s2,16(sp)
    802069a8:	69a2                	ld	s3,8(sp)
    802069aa:	6a02                	ld	s4,0(sp)
    802069ac:	6145                	addi	sp,sp,48
    802069ae:	8082                	ret
        return -1;
    802069b0:	557d                	li	a0,-1
}
    802069b2:	8082                	ret

00000000802069b4 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    802069b4:	715d                	addi	sp,sp,-80
    802069b6:	e486                	sd	ra,72(sp)
    802069b8:	e0a2                	sd	s0,64(sp)
    802069ba:	fc26                	sd	s1,56(sp)
    802069bc:	f84a                	sd	s2,48(sp)
    802069be:	f44e                	sd	s3,40(sp)
    802069c0:	f052                	sd	s4,32(sp)
    802069c2:	e45e                	sd	s7,8(sp)
    802069c4:	0880                	addi	s0,sp,80
    802069c6:	84aa                	mv	s1,a0
    802069c8:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    802069ca:	00027b97          	auipc	s7,0x27
    802069ce:	06abab83          	lw	s7,106(s7) # 8022da34 <fat+0xc>
    802069d2:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802069d6:	11052703          	lw	a4,272(a0)
    802069da:	07377b63          	bgeu	a4,s3,80206a50 <reloc_clus+0x9c>
    802069de:	ec56                	sd	s5,24(sp)
    802069e0:	e85a                	sd	s6,16(sp)
    802069e2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802069e4:	10000ab7          	lui	s5,0x10000
    802069e8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802069ea:	a81d                	j	80206a20 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802069ec:	1144c503          	lbu	a0,276(s1)
    802069f0:	00000097          	auipc	ra,0x0
    802069f4:	e04080e7          	jalr	-508(ra) # 802067f4 <alloc_clus>
    802069f8:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802069fc:	85ca                	mv	a1,s2
    802069fe:	10c4a503          	lw	a0,268(s1)
    80206a02:	00000097          	auipc	ra,0x0
    80206a06:	f32080e7          	jalr	-206(ra) # 80206934 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    80206a0a:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    80206a0e:	1104a783          	lw	a5,272(s1)
    80206a12:	2785                	addiw	a5,a5,1
    80206a14:	0007871b          	sext.w	a4,a5
    80206a18:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    80206a1c:	03377863          	bgeu	a4,s3,80206a4c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80206a20:	10c4a503          	lw	a0,268(s1)
    80206a24:	00000097          	auipc	ra,0x0
    80206a28:	d5a080e7          	jalr	-678(ra) # 8020677e <read_fat>
    80206a2c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206a30:	fd2adde3          	bge	s5,s2,80206a0a <reloc_clus+0x56>
            if (alloc) {
    80206a34:	fa0b1ce3          	bnez	s6,802069ec <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80206a38:	1044a783          	lw	a5,260(s1)
    80206a3c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80206a40:	1004a823          	sw	zero,272(s1)
                return -1;
    80206a44:	557d                	li	a0,-1
    80206a46:	6ae2                	ld	s5,24(sp)
    80206a48:	6b42                	ld	s6,16(sp)
    80206a4a:	a891                	j	80206a9e <reloc_clus+0xea>
    80206a4c:	6ae2                	ld	s5,24(sp)
    80206a4e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80206a50:	04e9f163          	bgeu	s3,a4,80206a92 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80206a54:	1044a783          	lw	a5,260(s1)
    80206a58:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    80206a5c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206a60:	037a6963          	bltu	s4,s7,80206a92 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80206a64:	10000937          	lui	s2,0x10000
    80206a68:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    80206a6a:	10c4a503          	lw	a0,268(s1)
    80206a6e:	00000097          	auipc	ra,0x0
    80206a72:	d10080e7          	jalr	-752(ra) # 8020677e <read_fat>
    80206a76:	2501                	sext.w	a0,a0
    80206a78:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    80206a7c:	02a96a63          	bltu	s2,a0,80206ab0 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80206a80:	1104a783          	lw	a5,272(s1)
    80206a84:	2785                	addiw	a5,a5,1
    80206a86:	0007871b          	sext.w	a4,a5
    80206a8a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206a8e:	fd376ee3          	bltu	a4,s3,80206a6a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80206a92:	00027797          	auipc	a5,0x27
    80206a96:	fa27a783          	lw	a5,-94(a5) # 8022da34 <fat+0xc>
    80206a9a:	02fa753b          	remuw	a0,s4,a5
}
    80206a9e:	60a6                	ld	ra,72(sp)
    80206aa0:	6406                	ld	s0,64(sp)
    80206aa2:	74e2                	ld	s1,56(sp)
    80206aa4:	7942                	ld	s2,48(sp)
    80206aa6:	79a2                	ld	s3,40(sp)
    80206aa8:	7a02                	ld	s4,32(sp)
    80206aaa:	6ba2                	ld	s7,8(sp)
    80206aac:	6161                	addi	sp,sp,80
    80206aae:	8082                	ret
    80206ab0:	ec56                	sd	s5,24(sp)
    80206ab2:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80206ab4:	00004517          	auipc	a0,0x4
    80206ab8:	1f450513          	addi	a0,a0,500 # 8020aca8 <etext+0xca8>
    80206abc:	ffff9097          	auipc	ra,0xffff9
    80206ac0:	688080e7          	jalr	1672(ra) # 80200144 <panic>

0000000080206ac4 <rw_clus>:
{
    80206ac4:	7119                	addi	sp,sp,-128
    80206ac6:	fc86                	sd	ra,120(sp)
    80206ac8:	f8a2                	sd	s0,112(sp)
    80206aca:	e0da                	sd	s6,64(sp)
    80206acc:	f862                	sd	s8,48(sp)
    80206ace:	0100                	addi	s0,sp,128
    80206ad0:	f8c43423          	sd	a2,-120(s0)
    80206ad4:	8b36                	mv	s6,a3
    80206ad6:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80206ad8:	00f706bb          	addw	a3,a4,a5
    80206adc:	00027797          	auipc	a5,0x27
    80206ae0:	f587a783          	lw	a5,-168(a5) # 8022da34 <fat+0xc>
    80206ae4:	04d7ea63          	bltu	a5,a3,80206b38 <rw_clus+0x74>
    80206ae8:	ecce                	sd	s3,88(sp)
    80206aea:	e8d2                	sd	s4,80(sp)
    80206aec:	e4d6                	sd	s5,72(sp)
    80206aee:	f466                	sd	s9,40(sp)
    80206af0:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206af2:	00027797          	auipc	a5,0x27
    80206af6:	f3678793          	addi	a5,a5,-202 # 8022da28 <fat>
    80206afa:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206afe:	ffe5099b          	addiw	s3,a0,-2
    80206b02:	0127c603          	lbu	a2,18(a5)
    80206b06:	02c989bb          	mulw	s3,s3,a2
    80206b0a:	439c                	lw	a5,0(a5)
    80206b0c:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206b10:	02d757bb          	divuw	a5,a4,a3
    80206b14:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80206b18:	02d7773b          	remuw	a4,a4,a3
    80206b1c:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206b20:	100c0763          	beqz	s8,80206c2e <rw_clus+0x16a>
    80206b24:	f4a6                	sd	s1,104(sp)
    80206b26:	f0ca                	sd	s2,96(sp)
    80206b28:	fc5e                	sd	s7,56(sp)
    80206b2a:	f06a                	sd	s10,32(sp)
    80206b2c:	ec6e                	sd	s11,24(sp)
    80206b2e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206b30:	20000d93          	li	s11,512
        if (bad == -1) {
    80206b34:	5d7d                	li	s10,-1
    80206b36:	a89d                	j	80206bac <rw_clus+0xe8>
    80206b38:	f4a6                	sd	s1,104(sp)
    80206b3a:	f0ca                	sd	s2,96(sp)
    80206b3c:	ecce                	sd	s3,88(sp)
    80206b3e:	e8d2                	sd	s4,80(sp)
    80206b40:	e4d6                	sd	s5,72(sp)
    80206b42:	fc5e                	sd	s7,56(sp)
    80206b44:	f466                	sd	s9,40(sp)
    80206b46:	f06a                	sd	s10,32(sp)
    80206b48:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    80206b4a:	00004517          	auipc	a0,0x4
    80206b4e:	16e50513          	addi	a0,a0,366 # 8020acb8 <etext+0xcb8>
    80206b52:	ffff9097          	auipc	ra,0xffff9
    80206b56:	5f2080e7          	jalr	1522(ra) # 80200144 <panic>
                bwrite(bp);
    80206b5a:	854a                	mv	a0,s2
    80206b5c:	ffffd097          	auipc	ra,0xffffd
    80206b60:	604080e7          	jalr	1540(ra) # 80204160 <bwrite>
        brelse(bp);
    80206b64:	854a                	mv	a0,s2
    80206b66:	ffffd097          	auipc	ra,0xffffd
    80206b6a:	636080e7          	jalr	1590(ra) # 8020419c <brelse>
        if (bad == -1) {
    80206b6e:	a02d                	j	80206b98 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80206b70:	05890613          	addi	a2,s2,88
    80206b74:	1682                	slli	a3,a3,0x20
    80206b76:	9281                	srli	a3,a3,0x20
    80206b78:	963a                	add	a2,a2,a4
    80206b7a:	85da                	mv	a1,s6
    80206b7c:	f8843503          	ld	a0,-120(s0)
    80206b80:	ffffc097          	auipc	ra,0xffffc
    80206b84:	c6a080e7          	jalr	-918(ra) # 802027ea <either_copyout>
    80206b88:	8baa                	mv	s7,a0
        brelse(bp);
    80206b8a:	854a                	mv	a0,s2
    80206b8c:	ffffd097          	auipc	ra,0xffffd
    80206b90:	610080e7          	jalr	1552(ra) # 8020419c <brelse>
        if (bad == -1) {
    80206b94:	09ab8f63          	beq	s7,s10,80206c32 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206b98:	01448a3b          	addw	s4,s1,s4
    80206b9c:	01548abb          	addw	s5,s1,s5
    80206ba0:	1482                	slli	s1,s1,0x20
    80206ba2:	9081                	srli	s1,s1,0x20
    80206ba4:	9b26                	add	s6,s6,s1
    80206ba6:	2985                	addiw	s3,s3,1
    80206ba8:	078a7d63          	bgeu	s4,s8,80206c22 <rw_clus+0x15e>
        bp = bread(0, sec);
    80206bac:	85ce                	mv	a1,s3
    80206bae:	4501                	li	a0,0
    80206bb0:	ffffd097          	auipc	ra,0xffffd
    80206bb4:	4c0080e7          	jalr	1216(ra) # 80204070 <bread>
    80206bb8:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    80206bba:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206bbe:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206bc2:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80206bc6:	86be                	mv	a3,a5
    80206bc8:	2781                	sext.w	a5,a5
    80206bca:	0006059b          	sext.w	a1,a2
    80206bce:	00f5f363          	bgeu	a1,a5,80206bd4 <rw_clus+0x110>
    80206bd2:	86b2                	mv	a3,a2
    80206bd4:	0006849b          	sext.w	s1,a3
        if (write) {
    80206bd8:	f80c8ce3          	beqz	s9,80206b70 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206bdc:	05890513          	addi	a0,s2,88
    80206be0:	1682                	slli	a3,a3,0x20
    80206be2:	9281                	srli	a3,a3,0x20
    80206be4:	865a                	mv	a2,s6
    80206be6:	f8843583          	ld	a1,-120(s0)
    80206bea:	953a                	add	a0,a0,a4
    80206bec:	ffffc097          	auipc	ra,0xffffc
    80206bf0:	c34080e7          	jalr	-972(ra) # 80202820 <either_copyin>
    80206bf4:	f7a513e3          	bne	a0,s10,80206b5a <rw_clus+0x96>
        brelse(bp);
    80206bf8:	854a                	mv	a0,s2
    80206bfa:	ffffd097          	auipc	ra,0xffffd
    80206bfe:	5a2080e7          	jalr	1442(ra) # 8020419c <brelse>
    80206c02:	74a6                	ld	s1,104(sp)
    80206c04:	7906                	ld	s2,96(sp)
    80206c06:	7be2                	ld	s7,56(sp)
    80206c08:	7d02                	ld	s10,32(sp)
    80206c0a:	6de2                	ld	s11,24(sp)
}
    80206c0c:	8552                	mv	a0,s4
    80206c0e:	69e6                	ld	s3,88(sp)
    80206c10:	6a46                	ld	s4,80(sp)
    80206c12:	6aa6                	ld	s5,72(sp)
    80206c14:	7ca2                	ld	s9,40(sp)
    80206c16:	70e6                	ld	ra,120(sp)
    80206c18:	7446                	ld	s0,112(sp)
    80206c1a:	6b06                	ld	s6,64(sp)
    80206c1c:	7c42                	ld	s8,48(sp)
    80206c1e:	6109                	addi	sp,sp,128
    80206c20:	8082                	ret
    80206c22:	74a6                	ld	s1,104(sp)
    80206c24:	7906                	ld	s2,96(sp)
    80206c26:	7be2                	ld	s7,56(sp)
    80206c28:	7d02                	ld	s10,32(sp)
    80206c2a:	6de2                	ld	s11,24(sp)
    80206c2c:	b7c5                	j	80206c0c <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206c2e:	8a62                	mv	s4,s8
    80206c30:	bff1                	j	80206c0c <rw_clus+0x148>
    80206c32:	74a6                	ld	s1,104(sp)
    80206c34:	7906                	ld	s2,96(sp)
    80206c36:	7be2                	ld	s7,56(sp)
    80206c38:	7d02                	ld	s10,32(sp)
    80206c3a:	6de2                	ld	s11,24(sp)
    80206c3c:	bfc1                	j	80206c0c <rw_clus+0x148>

0000000080206c3e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    80206c3e:	7139                	addi	sp,sp,-64
    80206c40:	fc06                	sd	ra,56(sp)
    80206c42:	f822                	sd	s0,48(sp)
    80206c44:	f426                	sd	s1,40(sp)
    80206c46:	e852                	sd	s4,16(sp)
    80206c48:	e456                	sd	s5,8(sp)
    80206c4a:	0080                	addi	s0,sp,64
    80206c4c:	8a2a                	mv	s4,a0
    80206c4e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206c50:	00027517          	auipc	a0,0x27
    80206c54:	f6850513          	addi	a0,a0,-152 # 8022dbb8 <ecache>
    80206c58:	ffffa097          	auipc	ra,0xffffa
    80206c5c:	a96080e7          	jalr	-1386(ra) # 802006ee <acquire>
    if (name) {
    80206c60:	080a8163          	beqz	s5,80206ce2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206c64:	00027497          	auipc	s1,0x27
    80206c68:	f144b483          	ld	s1,-236(s1) # 8022db78 <root+0x128>
    80206c6c:	00027797          	auipc	a5,0x27
    80206c70:	de478793          	addi	a5,a5,-540 # 8022da50 <root>
    80206c74:	06f48763          	beq	s1,a5,80206ce2 <eget+0xa4>
    80206c78:	f04a                	sd	s2,32(sp)
    80206c7a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    80206c7c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206c7e:	89be                	mv	s3,a5
    80206c80:	a029                	j	80206c8a <eget+0x4c>
    80206c82:	1284b483          	ld	s1,296(s1)
    80206c86:	05348c63          	beq	s1,s3,80206cde <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    80206c8a:	11649783          	lh	a5,278(s1)
    80206c8e:	ff279ae3          	bne	a5,s2,80206c82 <eget+0x44>
    80206c92:	1204b783          	ld	a5,288(s1)
    80206c96:	ff4796e3          	bne	a5,s4,80206c82 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80206c9a:	0ff00613          	li	a2,255
    80206c9e:	85d6                	mv	a1,s5
    80206ca0:	8526                	mv	a0,s1
    80206ca2:	ffffa097          	auipc	ra,0xffffa
    80206ca6:	bc0080e7          	jalr	-1088(ra) # 80200862 <strncmp>
    80206caa:	fd61                	bnez	a0,80206c82 <eget+0x44>
                if (ep->ref++ == 0) {
    80206cac:	1184a783          	lw	a5,280(s1)
    80206cb0:	0017871b          	addiw	a4,a5,1
    80206cb4:	10e4ac23          	sw	a4,280(s1)
    80206cb8:	eb81                	bnez	a5,80206cc8 <eget+0x8a>
                    ep->parent->ref++;
    80206cba:	1204b703          	ld	a4,288(s1)
    80206cbe:	11872783          	lw	a5,280(a4)
    80206cc2:	2785                	addiw	a5,a5,1
    80206cc4:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206cc8:	00027517          	auipc	a0,0x27
    80206ccc:	ef050513          	addi	a0,a0,-272 # 8022dbb8 <ecache>
    80206cd0:	ffffa097          	auipc	ra,0xffffa
    80206cd4:	a72080e7          	jalr	-1422(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80206cd8:	7902                	ld	s2,32(sp)
    80206cda:	69e2                	ld	s3,24(sp)
    80206cdc:	a0a5                	j	80206d44 <eget+0x106>
    80206cde:	7902                	ld	s2,32(sp)
    80206ce0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206ce2:	00027497          	auipc	s1,0x27
    80206ce6:	e9e4b483          	ld	s1,-354(s1) # 8022db80 <root+0x130>
    80206cea:	00027797          	auipc	a5,0x27
    80206cee:	d6678793          	addi	a5,a5,-666 # 8022da50 <root>
    80206cf2:	00f48a63          	beq	s1,a5,80206d06 <eget+0xc8>
    80206cf6:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206cf8:	1184a783          	lw	a5,280(s1)
    80206cfc:	cf99                	beqz	a5,80206d1a <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206cfe:	1304b483          	ld	s1,304(s1)
    80206d02:	fee49be3          	bne	s1,a4,80206cf8 <eget+0xba>
    80206d06:	f04a                	sd	s2,32(sp)
    80206d08:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206d0a:	00004517          	auipc	a0,0x4
    80206d0e:	fc650513          	addi	a0,a0,-58 # 8020acd0 <etext+0xcd0>
    80206d12:	ffff9097          	auipc	ra,0xffff9
    80206d16:	432080e7          	jalr	1074(ra) # 80200144 <panic>
            ep->ref = 1;
    80206d1a:	4785                	li	a5,1
    80206d1c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206d20:	114a4783          	lbu	a5,276(s4)
    80206d24:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206d28:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206d2c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206d30:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206d34:	00027517          	auipc	a0,0x27
    80206d38:	e8450513          	addi	a0,a0,-380 # 8022dbb8 <ecache>
    80206d3c:	ffffa097          	auipc	ra,0xffffa
    80206d40:	a06080e7          	jalr	-1530(ra) # 80200742 <release>
    return 0;
}
    80206d44:	8526                	mv	a0,s1
    80206d46:	70e2                	ld	ra,56(sp)
    80206d48:	7442                	ld	s0,48(sp)
    80206d4a:	74a2                	ld	s1,40(sp)
    80206d4c:	6a42                	ld	s4,16(sp)
    80206d4e:	6aa2                	ld	s5,8(sp)
    80206d50:	6121                	addi	sp,sp,64
    80206d52:	8082                	ret

0000000080206d54 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206d54:	7139                	addi	sp,sp,-64
    80206d56:	fc06                	sd	ra,56(sp)
    80206d58:	f822                	sd	s0,48(sp)
    80206d5a:	f426                	sd	s1,40(sp)
    80206d5c:	f04a                	sd	s2,32(sp)
    80206d5e:	0080                	addi	s0,sp,64
    80206d60:	84aa                	mv	s1,a0
    80206d62:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206d64:	00b5c703          	lbu	a4,11(a1)
    80206d68:	47bd                	li	a5,15
    80206d6a:	08f70463          	beq	a4,a5,80206df2 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206d6e:	4635                	li	a2,13
    80206d70:	4581                	li	a1,0
    80206d72:	ffffa097          	auipc	ra,0xffffa
    80206d76:	a18080e7          	jalr	-1512(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206d7a:	00094703          	lbu	a4,0(s2)
    80206d7e:	02000793          	li	a5,32
    80206d82:	0af70d63          	beq	a4,a5,80206e3c <read_entry_name+0xe8>
    80206d86:	4785                	li	a5,1
    80206d88:	02000613          	li	a2,32
    80206d8c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206d8e:	00f486b3          	add	a3,s1,a5
    80206d92:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206d96:	0007869b          	sext.w	a3,a5
    80206d9a:	00f90733          	add	a4,s2,a5
    80206d9e:	00074703          	lbu	a4,0(a4)
    80206da2:	00c70563          	beq	a4,a2,80206dac <read_entry_name+0x58>
    80206da6:	0785                	addi	a5,a5,1
    80206da8:	feb793e3          	bne	a5,a1,80206d8e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    80206dac:	00894703          	lbu	a4,8(s2)
    80206db0:	02000793          	li	a5,32
    80206db4:	00f70963          	beq	a4,a5,80206dc6 <read_entry_name+0x72>
            buffer[i++] = '.';
    80206db8:	00d487b3          	add	a5,s1,a3
    80206dbc:	02e00713          	li	a4,46
    80206dc0:	00e78023          	sb	a4,0(a5)
    80206dc4:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206dc6:	00890793          	addi	a5,s2,8
    80206dca:	94b6                	add	s1,s1,a3
    80206dcc:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80206dce:	02000693          	li	a3,32
    80206dd2:	0007c703          	lbu	a4,0(a5)
    80206dd6:	00d70863          	beq	a4,a3,80206de6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    80206dda:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206dde:	0785                	addi	a5,a5,1
    80206de0:	0485                	addi	s1,s1,1
    80206de2:	ff2798e3          	bne	a5,s2,80206dd2 <read_entry_name+0x7e>
        }
    }
}
    80206de6:	70e2                	ld	ra,56(sp)
    80206de8:	7442                	ld	s0,48(sp)
    80206dea:	74a2                	ld	s1,40(sp)
    80206dec:	7902                	ld	s2,32(sp)
    80206dee:	6121                	addi	sp,sp,64
    80206df0:	8082                	ret
    80206df2:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80206df4:	4629                	li	a2,10
    80206df6:	0585                	addi	a1,a1,1
    80206df8:	fc040993          	addi	s3,s0,-64
    80206dfc:	854e                	mv	a0,s3
    80206dfe:	ffffa097          	auipc	ra,0xffffa
    80206e02:	9e8080e7          	jalr	-1560(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80206e06:	4615                	li	a2,5
    80206e08:	85ce                	mv	a1,s3
    80206e0a:	8526                	mv	a0,s1
    80206e0c:	ffffa097          	auipc	ra,0xffffa
    80206e10:	b56080e7          	jalr	-1194(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80206e14:	4619                	li	a2,6
    80206e16:	00e90593          	addi	a1,s2,14
    80206e1a:	00548513          	addi	a0,s1,5
    80206e1e:	ffffa097          	auipc	ra,0xffffa
    80206e22:	b44080e7          	jalr	-1212(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80206e26:	4609                	li	a2,2
    80206e28:	01c90593          	addi	a1,s2,28
    80206e2c:	00b48513          	addi	a0,s1,11
    80206e30:	ffffa097          	auipc	ra,0xffffa
    80206e34:	b32080e7          	jalr	-1230(ra) # 80200962 <snstr>
    80206e38:	69e2                	ld	s3,24(sp)
    80206e3a:	b775                	j	80206de6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206e3c:	4681                	li	a3,0
    80206e3e:	b7bd                	j	80206dac <read_entry_name+0x58>

0000000080206e40 <fat32_init>:
{
    80206e40:	7139                	addi	sp,sp,-64
    80206e42:	fc06                	sd	ra,56(sp)
    80206e44:	f822                	sd	s0,48(sp)
    80206e46:	f426                	sd	s1,40(sp)
    80206e48:	f04a                	sd	s2,32(sp)
    80206e4a:	ec4e                	sd	s3,24(sp)
    80206e4c:	e852                	sd	s4,16(sp)
    80206e4e:	e456                	sd	s5,8(sp)
    80206e50:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206e52:	4581                	li	a1,0
    80206e54:	4501                	li	a0,0
    80206e56:	ffffd097          	auipc	ra,0xffffd
    80206e5a:	21a080e7          	jalr	538(ra) # 80204070 <bread>
    80206e5e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206e60:	4615                	li	a2,5
    80206e62:	00004597          	auipc	a1,0x4
    80206e66:	e8e58593          	addi	a1,a1,-370 # 8020acf0 <etext+0xcf0>
    80206e6a:	0aa50513          	addi	a0,a0,170
    80206e6e:	ffffa097          	auipc	ra,0xffffa
    80206e72:	9f4080e7          	jalr	-1548(ra) # 80200862 <strncmp>
    80206e76:	16051863          	bnez	a0,80206fe6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80206e7a:	00027497          	auipc	s1,0x27
    80206e7e:	bae48493          	addi	s1,s1,-1106 # 8022da28 <fat>
    80206e82:	4609                	li	a2,2
    80206e84:	06390593          	addi	a1,s2,99
    80206e88:	00027517          	auipc	a0,0x27
    80206e8c:	bb050513          	addi	a0,a0,-1104 # 8022da38 <fat+0x10>
    80206e90:	ffffa097          	auipc	ra,0xffffa
    80206e94:	956080e7          	jalr	-1706(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206e98:	06594683          	lbu	a3,101(s2)
    80206e9c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206ea0:	06695603          	lhu	a2,102(s2)
    80206ea4:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206ea8:	06894703          	lbu	a4,104(s2)
    80206eac:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206eb0:	07492783          	lw	a5,116(s2)
    80206eb4:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206eb6:	07892783          	lw	a5,120(s2)
    80206eba:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80206ebc:	07c92583          	lw	a1,124(s2)
    80206ec0:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206ec2:	08492503          	lw	a0,132(s2)
    80206ec6:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206ec8:	02b7073b          	mulw	a4,a4,a1
    80206ecc:	9f31                	addw	a4,a4,a2
    80206ece:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80206ed0:	9f99                	subw	a5,a5,a4
    80206ed2:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80206ed4:	02d7d7bb          	divuw	a5,a5,a3
    80206ed8:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80206eda:	0104d783          	lhu	a5,16(s1)
    80206ede:	02d787bb          	mulw	a5,a5,a3
    80206ee2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80206ee4:	854a                	mv	a0,s2
    80206ee6:	ffffd097          	auipc	ra,0xffffd
    80206eea:	2b6080e7          	jalr	694(ra) # 8020419c <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80206eee:	0104d703          	lhu	a4,16(s1)
    80206ef2:	20000793          	li	a5,512
    80206ef6:	10f71063          	bne	a4,a5,80206ff6 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80206efa:	00004597          	auipc	a1,0x4
    80206efe:	e2e58593          	addi	a1,a1,-466 # 8020ad28 <etext+0xd28>
    80206f02:	00027517          	auipc	a0,0x27
    80206f06:	cb650513          	addi	a0,a0,-842 # 8022dbb8 <ecache>
    80206f0a:	ffff9097          	auipc	ra,0xffff9
    80206f0e:	7a0080e7          	jalr	1952(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80206f12:	00027497          	auipc	s1,0x27
    80206f16:	b1648493          	addi	s1,s1,-1258 # 8022da28 <fat>
    80206f1a:	00027917          	auipc	s2,0x27
    80206f1e:	b3690913          	addi	s2,s2,-1226 # 8022da50 <root>
    80206f22:	16800613          	li	a2,360
    80206f26:	4581                	li	a1,0
    80206f28:	854a                	mv	a0,s2
    80206f2a:	ffffa097          	auipc	ra,0xffffa
    80206f2e:	860080e7          	jalr	-1952(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80206f32:	00004597          	auipc	a1,0x4
    80206f36:	dfe58593          	addi	a1,a1,-514 # 8020ad30 <etext+0xd30>
    80206f3a:	00027517          	auipc	a0,0x27
    80206f3e:	c4e50513          	addi	a0,a0,-946 # 8022db88 <root+0x138>
    80206f42:	ffffd097          	auipc	ra,0xffffd
    80206f46:	36e080e7          	jalr	878(ra) # 802042b0 <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80206f4a:	47d1                	li	a5,20
    80206f4c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206f50:	50dc                	lw	a5,36(s1)
    80206f52:	12f4aa23          	sw	a5,308(s1)
    80206f56:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80206f5a:	4785                	li	a5,1
    80206f5c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206f60:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206f64:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206f68:	00027497          	auipc	s1,0x27
    80206f6c:	c6848493          	addi	s1,s1,-920 # 8022dbd0 <ecache+0x18>
        de->next = root.next;
    80206f70:	00027917          	auipc	s2,0x27
    80206f74:	ab890913          	addi	s2,s2,-1352 # 8022da28 <fat>
        de->prev = &root;
    80206f78:	00027a97          	auipc	s5,0x27
    80206f7c:	ad8a8a93          	addi	s5,s5,-1320 # 8022da50 <root>
        initsleeplock(&de->lock, "entry");
    80206f80:	00004a17          	auipc	s4,0x4
    80206f84:	db0a0a13          	addi	s4,s4,-592 # 8020ad30 <etext+0xd30>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206f88:	0002b997          	auipc	s3,0x2b
    80206f8c:	29898993          	addi	s3,s3,664 # 80232220 <cons>
        de->dev = 0;
    80206f90:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206f94:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206f98:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80206f9c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206fa0:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206fa4:	15093783          	ld	a5,336(s2)
    80206fa8:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80206fac:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206fb0:	85d2                	mv	a1,s4
    80206fb2:	13848513          	addi	a0,s1,312
    80206fb6:	ffffd097          	auipc	ra,0xffffd
    80206fba:	2fa080e7          	jalr	762(ra) # 802042b0 <initsleeplock>
        root.next->prev = de;
    80206fbe:	15093783          	ld	a5,336(s2)
    80206fc2:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206fc6:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206fca:	16848493          	addi	s1,s1,360
    80206fce:	fd3491e3          	bne	s1,s3,80206f90 <fat32_init+0x150>
}
    80206fd2:	4501                	li	a0,0
    80206fd4:	70e2                	ld	ra,56(sp)
    80206fd6:	7442                	ld	s0,48(sp)
    80206fd8:	74a2                	ld	s1,40(sp)
    80206fda:	7902                	ld	s2,32(sp)
    80206fdc:	69e2                	ld	s3,24(sp)
    80206fde:	6a42                	ld	s4,16(sp)
    80206fe0:	6aa2                	ld	s5,8(sp)
    80206fe2:	6121                	addi	sp,sp,64
    80206fe4:	8082                	ret
        panic("not FAT32 volume");
    80206fe6:	00004517          	auipc	a0,0x4
    80206fea:	d1250513          	addi	a0,a0,-750 # 8020acf8 <etext+0xcf8>
    80206fee:	ffff9097          	auipc	ra,0xffff9
    80206ff2:	156080e7          	jalr	342(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80206ff6:	00004517          	auipc	a0,0x4
    80206ffa:	d1a50513          	addi	a0,a0,-742 # 8020ad10 <etext+0xd10>
    80206ffe:	ffff9097          	auipc	ra,0xffff9
    80207002:	146080e7          	jalr	326(ra) # 80200144 <panic>

0000000080207006 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80207006:	10852783          	lw	a5,264(a0)
    8020700a:	10d7e363          	bltu	a5,a3,80207110 <eread+0x10a>
{
    8020700e:	711d                	addi	sp,sp,-96
    80207010:	ec86                	sd	ra,88(sp)
    80207012:	e8a2                	sd	s0,80(sp)
    80207014:	e0ca                	sd	s2,64(sp)
    80207016:	f852                	sd	s4,48(sp)
    80207018:	f456                	sd	s5,40(sp)
    8020701a:	f05a                	sd	s6,32(sp)
    8020701c:	ec5e                	sd	s7,24(sp)
    8020701e:	1080                	addi	s0,sp,96
    80207020:	8a2a                	mv	s4,a0
    80207022:	8bae                	mv	s7,a1
    80207024:	8ab2                	mv	s5,a2
    80207026:	8936                	mv	s2,a3
    80207028:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    8020702a:	9eb9                	addw	a3,a3,a4
        return 0;
    8020702c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    8020702e:	0d26e363          	bltu	a3,s2,802070f4 <eread+0xee>
    80207032:	100a4703          	lbu	a4,256(s4)
    80207036:	8b41                	andi	a4,a4,16
    80207038:	ef55                	bnez	a4,802070f4 <eread+0xee>
    8020703a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    8020703c:	00d7f463          	bgeu	a5,a3,80207044 <eread+0x3e>
        n = entry->file_size - off;
    80207040:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80207044:	10ca2703          	lw	a4,268(s4)
    80207048:	100007b7          	lui	a5,0x10000
    8020704c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    8020704e:	08e7e863          	bltu	a5,a4,802070de <eread+0xd8>
    80207052:	080b0863          	beqz	s6,802070e2 <eread+0xdc>
    80207056:	e4a6                	sd	s1,72(sp)
    80207058:	e862                	sd	s8,16(sp)
    8020705a:	e466                	sd	s9,8(sp)
    8020705c:	e06a                	sd	s10,0(sp)
    8020705e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207060:	00027c97          	auipc	s9,0x27
    80207064:	9c8c8c93          	addi	s9,s9,-1592 # 8022da28 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80207068:	8c3e                	mv	s8,a5
    8020706a:	a82d                	j	802070a4 <eread+0x9e>
        if (n - tot < m) {
    8020706c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80207070:	87ea                	mv	a5,s10
    80207072:	86d6                	mv	a3,s5
    80207074:	865e                	mv	a2,s7
    80207076:	4581                	li	a1,0
    80207078:	10ca2503          	lw	a0,268(s4)
    8020707c:	00000097          	auipc	ra,0x0
    80207080:	a48080e7          	jalr	-1464(ra) # 80206ac4 <rw_clus>
    80207084:	2501                	sext.w	a0,a0
    80207086:	06ad1063          	bne	s10,a0,802070e6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    8020708a:	013489bb          	addw	s3,s1,s3
    8020708e:	0124893b          	addw	s2,s1,s2
    80207092:	1482                	slli	s1,s1,0x20
    80207094:	9081                	srli	s1,s1,0x20
    80207096:	9aa6                	add	s5,s5,s1
    80207098:	10ca2783          	lw	a5,268(s4)
    8020709c:	06fc6563          	bltu	s8,a5,80207106 <eread+0x100>
    802070a0:	0369fa63          	bgeu	s3,s6,802070d4 <eread+0xce>
        reloc_clus(entry, off, 0);
    802070a4:	4601                	li	a2,0
    802070a6:	85ca                	mv	a1,s2
    802070a8:	8552                	mv	a0,s4
    802070aa:	00000097          	auipc	ra,0x0
    802070ae:	90a080e7          	jalr	-1782(ra) # 802069b4 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802070b2:	00cca683          	lw	a3,12(s9)
    802070b6:	02d9763b          	remuw	a2,s2,a3
    802070ba:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    802070be:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802070c2:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    802070c4:	84be                	mv	s1,a5
    802070c6:	2781                	sext.w	a5,a5
    802070c8:	0006861b          	sext.w	a2,a3
    802070cc:	faf670e3          	bgeu	a2,a5,8020706c <eread+0x66>
    802070d0:	84b6                	mv	s1,a3
    802070d2:	bf69                	j	8020706c <eread+0x66>
    802070d4:	64a6                	ld	s1,72(sp)
    802070d6:	6c42                	ld	s8,16(sp)
    802070d8:	6ca2                	ld	s9,8(sp)
    802070da:	6d02                	ld	s10,0(sp)
    802070dc:	a809                	j	802070ee <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    802070de:	4981                	li	s3,0
    802070e0:	a039                	j	802070ee <eread+0xe8>
    802070e2:	89da                	mv	s3,s6
    802070e4:	a029                	j	802070ee <eread+0xe8>
    802070e6:	64a6                	ld	s1,72(sp)
    802070e8:	6c42                	ld	s8,16(sp)
    802070ea:	6ca2                	ld	s9,8(sp)
    802070ec:	6d02                	ld	s10,0(sp)
    return tot;
    802070ee:	0009851b          	sext.w	a0,s3
    802070f2:	79e2                	ld	s3,56(sp)
}
    802070f4:	60e6                	ld	ra,88(sp)
    802070f6:	6446                	ld	s0,80(sp)
    802070f8:	6906                	ld	s2,64(sp)
    802070fa:	7a42                	ld	s4,48(sp)
    802070fc:	7aa2                	ld	s5,40(sp)
    802070fe:	7b02                	ld	s6,32(sp)
    80207100:	6be2                	ld	s7,24(sp)
    80207102:	6125                	addi	sp,sp,96
    80207104:	8082                	ret
    80207106:	64a6                	ld	s1,72(sp)
    80207108:	6c42                	ld	s8,16(sp)
    8020710a:	6ca2                	ld	s9,8(sp)
    8020710c:	6d02                	ld	s10,0(sp)
    8020710e:	b7c5                	j	802070ee <eread+0xe8>
        return 0;
    80207110:	4501                	li	a0,0
}
    80207112:	8082                	ret

0000000080207114 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80207114:	10852783          	lw	a5,264(a0)
    80207118:	12d7e063          	bltu	a5,a3,80207238 <ewrite+0x124>
{
    8020711c:	711d                	addi	sp,sp,-96
    8020711e:	ec86                	sd	ra,88(sp)
    80207120:	e8a2                	sd	s0,80(sp)
    80207122:	e0ca                	sd	s2,64(sp)
    80207124:	f852                	sd	s4,48(sp)
    80207126:	f456                	sd	s5,40(sp)
    80207128:	f05a                	sd	s6,32(sp)
    8020712a:	ec5e                	sd	s7,24(sp)
    8020712c:	1080                	addi	s0,sp,96
    8020712e:	8aaa                	mv	s5,a0
    80207130:	8bae                	mv	s7,a1
    80207132:	8a32                	mv	s4,a2
    80207134:	8936                	mv	s2,a3
    80207136:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80207138:	00e687bb          	addw	a5,a3,a4
    8020713c:	10d7e063          	bltu	a5,a3,8020723c <ewrite+0x128>
    80207140:	02069793          	slli	a5,a3,0x20
    80207144:	9381                	srli	a5,a5,0x20
    80207146:	1702                	slli	a4,a4,0x20
    80207148:	9301                	srli	a4,a4,0x20
    8020714a:	97ba                	add	a5,a5,a4
    8020714c:	577d                	li	a4,-1
    8020714e:	9301                	srli	a4,a4,0x20
    80207150:	0ef76863          	bltu	a4,a5,80207240 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80207154:	10054783          	lbu	a5,256(a0)
    80207158:	8b85                	andi	a5,a5,1
    8020715a:	e7ed                	bnez	a5,80207244 <ewrite+0x130>
    8020715c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    8020715e:	10452783          	lw	a5,260(a0)
    80207162:	cf81                	beqz	a5,8020717a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207164:	0a0b0963          	beqz	s6,80207216 <ewrite+0x102>
    80207168:	e4a6                	sd	s1,72(sp)
    8020716a:	e862                	sd	s8,16(sp)
    8020716c:	e466                	sd	s9,8(sp)
    8020716e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207170:	00027c17          	auipc	s8,0x27
    80207174:	8b8c0c13          	addi	s8,s8,-1864 # 8022da28 <fat>
    80207178:	a891                	j	802071cc <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    8020717a:	11454503          	lbu	a0,276(a0)
    8020717e:	fffff097          	auipc	ra,0xfffff
    80207182:	676080e7          	jalr	1654(ra) # 802067f4 <alloc_clus>
    80207186:	2501                	sext.w	a0,a0
    80207188:	10aaa223          	sw	a0,260(s5)
    8020718c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80207190:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80207194:	4785                	li	a5,1
    80207196:	10fa8aa3          	sb	a5,277(s5)
    8020719a:	b7e9                	j	80207164 <ewrite+0x50>
        if (n - tot < m) {
    8020719c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    802071a0:	87e6                	mv	a5,s9
    802071a2:	86d2                	mv	a3,s4
    802071a4:	865e                	mv	a2,s7
    802071a6:	4585                	li	a1,1
    802071a8:	10caa503          	lw	a0,268(s5)
    802071ac:	00000097          	auipc	ra,0x0
    802071b0:	918080e7          	jalr	-1768(ra) # 80206ac4 <rw_clus>
    802071b4:	2501                	sext.w	a0,a0
    802071b6:	04ac9363          	bne	s9,a0,802071fc <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    802071ba:	013489bb          	addw	s3,s1,s3
    802071be:	0124893b          	addw	s2,s1,s2
    802071c2:	1482                	slli	s1,s1,0x20
    802071c4:	9081                	srli	s1,s1,0x20
    802071c6:	9a26                	add	s4,s4,s1
    802071c8:	0369fa63          	bgeu	s3,s6,802071fc <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    802071cc:	4605                	li	a2,1
    802071ce:	85ca                	mv	a1,s2
    802071d0:	8556                	mv	a0,s5
    802071d2:	fffff097          	auipc	ra,0xfffff
    802071d6:	7e2080e7          	jalr	2018(ra) # 802069b4 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802071da:	00cc2683          	lw	a3,12(s8)
    802071de:	02d9763b          	remuw	a2,s2,a3
    802071e2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    802071e6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802071ea:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    802071ec:	84be                	mv	s1,a5
    802071ee:	2781                	sext.w	a5,a5
    802071f0:	0006861b          	sext.w	a2,a3
    802071f4:	faf674e3          	bgeu	a2,a5,8020719c <ewrite+0x88>
    802071f8:	84b6                	mv	s1,a3
    802071fa:	b74d                	j	8020719c <ewrite+0x88>
        if(off > entry->file_size) {
    802071fc:	108aa783          	lw	a5,264(s5)
    80207200:	0127fd63          	bgeu	a5,s2,8020721a <ewrite+0x106>
            entry->file_size = off;
    80207204:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80207208:	4785                	li	a5,1
    8020720a:	10fa8aa3          	sb	a5,277(s5)
    8020720e:	64a6                	ld	s1,72(sp)
    80207210:	6c42                	ld	s8,16(sp)
    80207212:	6ca2                	ld	s9,8(sp)
    80207214:	a031                	j	80207220 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207216:	89da                	mv	s3,s6
    80207218:	a021                	j	80207220 <ewrite+0x10c>
    8020721a:	64a6                	ld	s1,72(sp)
    8020721c:	6c42                	ld	s8,16(sp)
    8020721e:	6ca2                	ld	s9,8(sp)
    return tot;
    80207220:	0009851b          	sext.w	a0,s3
    80207224:	79e2                	ld	s3,56(sp)
}
    80207226:	60e6                	ld	ra,88(sp)
    80207228:	6446                	ld	s0,80(sp)
    8020722a:	6906                	ld	s2,64(sp)
    8020722c:	7a42                	ld	s4,48(sp)
    8020722e:	7aa2                	ld	s5,40(sp)
    80207230:	7b02                	ld	s6,32(sp)
    80207232:	6be2                	ld	s7,24(sp)
    80207234:	6125                	addi	sp,sp,96
    80207236:	8082                	ret
        return -1;
    80207238:	557d                	li	a0,-1
}
    8020723a:	8082                	ret
        return -1;
    8020723c:	557d                	li	a0,-1
    8020723e:	b7e5                	j	80207226 <ewrite+0x112>
    80207240:	557d                	li	a0,-1
    80207242:	b7d5                	j	80207226 <ewrite+0x112>
    80207244:	557d                	li	a0,-1
    80207246:	b7c5                	j	80207226 <ewrite+0x112>

0000000080207248 <formatname>:
{
    80207248:	7179                	addi	sp,sp,-48
    8020724a:	f406                	sd	ra,40(sp)
    8020724c:	f022                	sd	s0,32(sp)
    8020724e:	ec26                	sd	s1,24(sp)
    80207250:	e84a                	sd	s2,16(sp)
    80207252:	1800                	addi	s0,sp,48
    80207254:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80207256:	02000793          	li	a5,32
    8020725a:	02e00713          	li	a4,46
    8020725e:	a011                	j	80207262 <formatname+0x1a>
    80207260:	0485                	addi	s1,s1,1
    80207262:	0004c583          	lbu	a1,0(s1)
    80207266:	fef58de3          	beq	a1,a5,80207260 <formatname+0x18>
    8020726a:	fee58be3          	beq	a1,a4,80207260 <formatname+0x18>
    for (p = name; *p; p++) {
    8020726e:	c5a9                	beqz	a1,802072b8 <formatname+0x70>
    80207270:	e44e                	sd	s3,8(sp)
    80207272:	e052                	sd	s4,0(sp)
    80207274:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80207276:	49fd                	li	s3,31
    80207278:	0000aa17          	auipc	s4,0xa
    8020727c:	e58a0a13          	addi	s4,s4,-424 # 802110d0 <illegal.1>
    80207280:	04b9f063          	bgeu	s3,a1,802072c0 <formatname+0x78>
    80207284:	8552                	mv	a0,s4
    80207286:	ffff9097          	auipc	ra,0xffff9
    8020728a:	75a080e7          	jalr	1882(ra) # 802009e0 <strchr>
    8020728e:	e131                	bnez	a0,802072d2 <formatname+0x8a>
    for (p = name; *p; p++) {
    80207290:	0905                	addi	s2,s2,1
    80207292:	00094583          	lbu	a1,0(s2)
    80207296:	f5ed                	bnez	a1,80207280 <formatname+0x38>
    80207298:	69a2                	ld	s3,8(sp)
    8020729a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    8020729c:	02000713          	li	a4,32
    802072a0:	86ca                	mv	a3,s2
    while (p-- > name) {
    802072a2:	0124fd63          	bgeu	s1,s2,802072bc <formatname+0x74>
        if (*p != ' ') {
    802072a6:	197d                	addi	s2,s2,-1
    802072a8:	00094783          	lbu	a5,0(s2)
    802072ac:	fee78ae3          	beq	a5,a4,802072a0 <formatname+0x58>
            p[1] = '\0';
    802072b0:	00068023          	sb	zero,0(a3)
    return name;
    802072b4:	8526                	mv	a0,s1
            break;
    802072b6:	a801                	j	802072c6 <formatname+0x7e>
    for (p = name; *p; p++) {
    802072b8:	8926                	mv	s2,s1
    802072ba:	b7cd                	j	8020729c <formatname+0x54>
    return name;
    802072bc:	8526                	mv	a0,s1
    802072be:	a021                	j	802072c6 <formatname+0x7e>
            return 0;
    802072c0:	4501                	li	a0,0
    802072c2:	69a2                	ld	s3,8(sp)
    802072c4:	6a02                	ld	s4,0(sp)
}
    802072c6:	70a2                	ld	ra,40(sp)
    802072c8:	7402                	ld	s0,32(sp)
    802072ca:	64e2                	ld	s1,24(sp)
    802072cc:	6942                	ld	s2,16(sp)
    802072ce:	6145                	addi	sp,sp,48
    802072d0:	8082                	ret
            return 0;
    802072d2:	4501                	li	a0,0
    802072d4:	69a2                	ld	s3,8(sp)
    802072d6:	6a02                	ld	s4,0(sp)
    802072d8:	b7fd                	j	802072c6 <formatname+0x7e>

00000000802072da <cal_checksum>:
{
    802072da:	1141                	addi	sp,sp,-16
    802072dc:	e422                	sd	s0,8(sp)
    802072de:	0800                	addi	s0,sp,16
    802072e0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802072e2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    802072e6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    802072e8:	0015579b          	srliw	a5,a0,0x1
    802072ec:	0075151b          	slliw	a0,a0,0x7
    802072f0:	8fc9                	or	a5,a5,a0
    802072f2:	0705                	addi	a4,a4,1
    802072f4:	fff74683          	lbu	a3,-1(a4)
    802072f8:	97b6                	add	a5,a5,a3
    802072fa:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    802072fe:	fee615e3          	bne	a2,a4,802072e8 <cal_checksum+0xe>
}
    80207302:	6422                	ld	s0,8(sp)
    80207304:	0141                	addi	sp,sp,16
    80207306:	8082                	ret

0000000080207308 <emake>:
{
    80207308:	7131                	addi	sp,sp,-192
    8020730a:	fd06                	sd	ra,184(sp)
    8020730c:	f922                	sd	s0,176(sp)
    8020730e:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207310:	10054783          	lbu	a5,256(a0)
    80207314:	8bc1                	andi	a5,a5,16
    80207316:	cfc9                	beqz	a5,802073b0 <emake+0xa8>
    80207318:	e952                	sd	s4,144(sp)
    8020731a:	f8e2                	sd	s8,112(sp)
    8020731c:	f4e6                	sd	s9,104(sp)
    8020731e:	8a2a                	mv	s4,a0
    80207320:	8cae                	mv	s9,a1
    80207322:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80207324:	01f67793          	andi	a5,a2,31
    80207328:	e7dd                	bnez	a5,802073d6 <emake+0xce>
    memset(&de, 0, sizeof(de));
    8020732a:	02000613          	li	a2,32
    8020732e:	4581                	li	a1,0
    80207330:	f7040513          	addi	a0,s0,-144
    80207334:	ffff9097          	auipc	ra,0xffff9
    80207338:	456080e7          	jalr	1110(ra) # 8020078a <memset>
    if (off <= 32) {
    8020733c:	02000793          	li	a5,32
    80207340:	0d87e763          	bltu	a5,s8,8020740e <emake+0x106>
        if (off == 0) {
    80207344:	0a0c1963          	bnez	s8,802073f6 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80207348:	462d                	li	a2,11
    8020734a:	00004597          	auipc	a1,0x4
    8020734e:	a1658593          	addi	a1,a1,-1514 # 8020ad60 <etext+0xd60>
    80207352:	f7040513          	addi	a0,s0,-144
    80207356:	ffff9097          	auipc	ra,0xffff9
    8020735a:	542080e7          	jalr	1346(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    8020735e:	47c1                	li	a5,16
    80207360:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80207364:	104ca783          	lw	a5,260(s9)
    80207368:	0107d71b          	srliw	a4,a5,0x10
    8020736c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80207370:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80207374:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207378:	4605                	li	a2,1
    8020737a:	85e2                	mv	a1,s8
    8020737c:	8552                	mv	a0,s4
    8020737e:	fffff097          	auipc	ra,0xfffff
    80207382:	636080e7          	jalr	1590(ra) # 802069b4 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207386:	02000793          	li	a5,32
    8020738a:	0005071b          	sext.w	a4,a0
    8020738e:	f7040693          	addi	a3,s0,-144
    80207392:	4601                	li	a2,0
    80207394:	4585                	li	a1,1
    80207396:	10ca2503          	lw	a0,268(s4)
    8020739a:	fffff097          	auipc	ra,0xfffff
    8020739e:	72a080e7          	jalr	1834(ra) # 80206ac4 <rw_clus>
    802073a2:	6a4a                	ld	s4,144(sp)
    802073a4:	7c46                	ld	s8,112(sp)
    802073a6:	7ca6                	ld	s9,104(sp)
}
    802073a8:	70ea                	ld	ra,184(sp)
    802073aa:	744a                	ld	s0,176(sp)
    802073ac:	6129                	addi	sp,sp,192
    802073ae:	8082                	ret
    802073b0:	f526                	sd	s1,168(sp)
    802073b2:	f14a                	sd	s2,160(sp)
    802073b4:	ed4e                	sd	s3,152(sp)
    802073b6:	e952                	sd	s4,144(sp)
    802073b8:	e556                	sd	s5,136(sp)
    802073ba:	e15a                	sd	s6,128(sp)
    802073bc:	fcde                	sd	s7,120(sp)
    802073be:	f8e2                	sd	s8,112(sp)
    802073c0:	f4e6                	sd	s9,104(sp)
    802073c2:	f0ea                	sd	s10,96(sp)
    802073c4:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    802073c6:	00004517          	auipc	a0,0x4
    802073ca:	97250513          	addi	a0,a0,-1678 # 8020ad38 <etext+0xd38>
    802073ce:	ffff9097          	auipc	ra,0xffff9
    802073d2:	d76080e7          	jalr	-650(ra) # 80200144 <panic>
    802073d6:	f526                	sd	s1,168(sp)
    802073d8:	f14a                	sd	s2,160(sp)
    802073da:	ed4e                	sd	s3,152(sp)
    802073dc:	e556                	sd	s5,136(sp)
    802073de:	e15a                	sd	s6,128(sp)
    802073e0:	fcde                	sd	s7,120(sp)
    802073e2:	f0ea                	sd	s10,96(sp)
    802073e4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    802073e6:	00004517          	auipc	a0,0x4
    802073ea:	96250513          	addi	a0,a0,-1694 # 8020ad48 <etext+0xd48>
    802073ee:	ffff9097          	auipc	ra,0xffff9
    802073f2:	d56080e7          	jalr	-682(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    802073f6:	462d                	li	a2,11
    802073f8:	00004597          	auipc	a1,0x4
    802073fc:	97858593          	addi	a1,a1,-1672 # 8020ad70 <etext+0xd70>
    80207400:	f7040513          	addi	a0,s0,-144
    80207404:	ffff9097          	auipc	ra,0xffff9
    80207408:	494080e7          	jalr	1172(ra) # 80200898 <strncpy>
    8020740c:	bf89                	j	8020735e <emake+0x56>
    8020740e:	f526                	sd	s1,168(sp)
    80207410:	f14a                	sd	s2,160(sp)
    80207412:	ed4e                	sd	s3,152(sp)
    80207414:	e556                	sd	s5,136(sp)
    80207416:	e15a                	sd	s6,128(sp)
    80207418:	fcde                	sd	s7,120(sp)
    8020741a:	f0ea                	sd	s10,96(sp)
    8020741c:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    8020741e:	84e6                	mv	s1,s9
    80207420:	8566                	mv	a0,s9
    80207422:	ffff9097          	auipc	ra,0xffff9
    80207426:	4e4080e7          	jalr	1252(ra) # 80200906 <strlen>
    8020742a:	f4a43c23          	sd	a0,-168(s0)
    8020742e:	00c5071b          	addiw	a4,a0,12
    80207432:	47b5                	li	a5,13
    80207434:	02f747bb          	divw	a5,a4,a5
    80207438:	f4f42823          	sw	a5,-176(s0)
    8020743c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80207440:	4631                	li	a2,12
    80207442:	4581                	li	a1,0
    80207444:	f6040513          	addi	a0,s0,-160
    80207448:	ffff9097          	auipc	ra,0xffff9
    8020744c:	342080e7          	jalr	834(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80207450:	8566                	mv	a0,s9
    80207452:	ffff9097          	auipc	ra,0xffff9
    80207456:	4b4080e7          	jalr	1204(ra) # 80200906 <strlen>
    8020745a:	fff5079b          	addiw	a5,a0,-1
    8020745e:	0207cd63          	bltz	a5,80207498 <emake+0x190>
    80207462:	97e6                	add	a5,a5,s9
    80207464:	ffec8693          	addi	a3,s9,-2
    80207468:	96aa                	add	a3,a3,a0
    8020746a:	fff5071b          	addiw	a4,a0,-1
    8020746e:	1702                	slli	a4,a4,0x20
    80207470:	9301                	srli	a4,a4,0x20
    80207472:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80207474:	02e00613          	li	a2,46
    80207478:	89be                	mv	s3,a5
    8020747a:	0007c703          	lbu	a4,0(a5)
    8020747e:	00c70663          	beq	a4,a2,8020748a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80207482:	17fd                	addi	a5,a5,-1
    80207484:	fed79ae3          	bne	a5,a3,80207478 <emake+0x170>
    char c, *p = name;
    80207488:	89e6                	mv	s3,s9
                c = '_';
    8020748a:	4901                	li	s2,0
        if (i == 8 && p) {
    8020748c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    8020748e:	02000b93          	li	s7,32
        if (c == '.') {
    80207492:	02e00d93          	li	s11,46
    80207496:	a8e5                	j	8020758e <emake+0x286>
    char c, *p = name;
    80207498:	89e6                	mv	s3,s9
    8020749a:	bfc5                	j	8020748a <emake+0x182>
        if (i == 8 && p) {
    8020749c:	10098063          	beqz	s3,8020759c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    802074a0:	0985                	addi	s3,s3,1
    802074a2:	0959f763          	bgeu	s3,s5,80207530 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    802074a6:	f6040793          	addi	a5,s0,-160
    802074aa:	97ca                	add	a5,a5,s2
    802074ac:	f6140713          	addi	a4,s0,-159
    802074b0:	974a                	add	a4,a4,s2
    802074b2:	46a9                	li	a3,10
    802074b4:	412686bb          	subw	a3,a3,s2
    802074b8:	1682                	slli	a3,a3,0x20
    802074ba:	9281                	srli	a3,a3,0x20
    802074bc:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    802074be:	02000693          	li	a3,32
    802074c2:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    802074c6:	0785                	addi	a5,a5,1
    802074c8:	fee79de3          	bne	a5,a4,802074c2 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    802074cc:	f6040513          	addi	a0,s0,-160
    802074d0:	00000097          	auipc	ra,0x0
    802074d4:	e0a080e7          	jalr	-502(ra) # 802072da <cal_checksum>
    802074d8:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    802074dc:	47bd                	li	a5,15
    802074de:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    802074e2:	f5843783          	ld	a5,-168(s0)
    802074e6:	14f05763          	blez	a5,80207634 <emake+0x32c>
    802074ea:	f5042783          	lw	a5,-176(s0)
    802074ee:	37fd                	addiw	a5,a5,-1
    802074f0:	f4f42223          	sw	a5,-188(s0)
    802074f4:	00179a9b          	slliw	s5,a5,0x1
    802074f8:	00fa8abb          	addw	s5,s5,a5
    802074fc:	002a9a9b          	slliw	s5,s5,0x2
    80207500:	00fa8abb          	addw	s5,s5,a5
    80207504:	9ae6                	add	s5,s5,s9
    80207506:	89ea                	mv	s3,s10
    80207508:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020750a:	4b05                	li	s6,1
            int end = 0;
    8020750c:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020750e:	f7140793          	addi	a5,s0,-143
    80207512:	f4f43423          	sd	a5,-184(s0)
    80207516:	0ff00493          	li	s1,255
                switch (j) {
    8020751a:	f7e40793          	addi	a5,s0,-130
    8020751e:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80207522:	f8c40793          	addi	a5,s0,-116
    80207526:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020752a:	f7040d93          	addi	s11,s0,-144
    8020752e:	a8d9                	j	80207604 <emake+0x2fc>
                name = p + 1, p = 0;
    80207530:	8ace                	mv	s5,s3
    80207532:	4981                	li	s3,0
    80207534:	a019                	j	8020753a <emake+0x232>
            if (name > p) {                    // last '.'
    80207536:	0159e463          	bltu	s3,s5,8020753e <emake+0x236>
                c = '_';
    8020753a:	87ca                	mv	a5,s2
    8020753c:	a0b9                	j	8020758a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020753e:	4621                	li	a2,8
    80207540:	4126063b          	subw	a2,a2,s2
    80207544:	02000593          	li	a1,32
    80207548:	f6040513          	addi	a0,s0,-160
    8020754c:	954a                	add	a0,a0,s2
    8020754e:	ffff9097          	auipc	ra,0xffff9
    80207552:	23c080e7          	jalr	572(ra) # 8020078a <memset>
                i = 8, p = 0;
    80207556:	4981                	li	s3,0
    80207558:	4921                	li	s2,8
    8020755a:	b7c5                	j	8020753a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    8020755c:	85a6                	mv	a1,s1
    8020755e:	0000a517          	auipc	a0,0xa
    80207562:	b8250513          	addi	a0,a0,-1150 # 802110e0 <illegal.0>
    80207566:	ffff9097          	auipc	ra,0xffff9
    8020756a:	47a080e7          	jalr	1146(ra) # 802009e0 <strchr>
    8020756e:	c119                	beqz	a0,80207574 <emake+0x26c>
                c = '_';
    80207570:	05f00493          	li	s1,95
        shortname[i++] = c;
    80207574:	0019079b          	addiw	a5,s2,1
    80207578:	f9090713          	addi	a4,s2,-112
    8020757c:	00870933          	add	s2,a4,s0
    80207580:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80207584:	4729                	li	a4,10
    80207586:	f4f743e3          	blt	a4,a5,802074cc <emake+0x1c4>
                c = '_';
    8020758a:	84d6                	mv	s1,s5
    8020758c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    8020758e:	00148a93          	addi	s5,s1,1
    80207592:	0004c483          	lbu	s1,0(s1)
    80207596:	d881                	beqz	s1,802074a6 <emake+0x19e>
        if (i == 8 && p) {
    80207598:	f16902e3          	beq	s2,s6,8020749c <emake+0x194>
        if (c == ' ') { continue; }
    8020759c:	f9748fe3          	beq	s1,s7,8020753a <emake+0x232>
        if (c == '.') {
    802075a0:	f9b48be3          	beq	s1,s11,80207536 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    802075a4:	f9f4879b          	addiw	a5,s1,-97
    802075a8:	0ff7f793          	zext.b	a5,a5
    802075ac:	4765                	li	a4,25
    802075ae:	faf767e3          	bltu	a4,a5,8020755c <emake+0x254>
            c += 'A' - 'a';
    802075b2:	3481                	addiw	s1,s1,-32
    802075b4:	0ff4f493          	zext.b	s1,s1
    802075b8:	bf75                	j	80207574 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    802075ba:	0407e793          	ori	a5,a5,64
    802075be:	a0b9                	j	8020760c <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    802075c0:	00054683          	lbu	a3,0(a0)
    802075c4:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    802075c8:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    802075cc:	0505                	addi	a0,a0,1
                    *w++ = 0;
    802075ce:	864a                	mv	a2,s2
    802075d0:	a8cd                	j	802076c2 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    802075d2:	865a                	mv	a2,s6
    802075d4:	85de                	mv	a1,s7
    802075d6:	8552                	mv	a0,s4
    802075d8:	fffff097          	auipc	ra,0xfffff
    802075dc:	3dc080e7          	jalr	988(ra) # 802069b4 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802075e0:	02000793          	li	a5,32
    802075e4:	0005071b          	sext.w	a4,a0
    802075e8:	86ee                	mv	a3,s11
    802075ea:	864a                	mv	a2,s2
    802075ec:	85da                	mv	a1,s6
    802075ee:	10ca2503          	lw	a0,268(s4)
    802075f2:	fffff097          	auipc	ra,0xfffff
    802075f6:	4d2080e7          	jalr	1234(ra) # 80206ac4 <rw_clus>
            off += sizeof(de);
    802075fa:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    802075fe:	1acd                	addi	s5,s5,-13
    80207600:	02098263          	beqz	s3,80207624 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80207604:	0ff9f793          	zext.b	a5,s3
    80207608:	fba789e3          	beq	a5,s10,802075ba <emake+0x2b2>
    8020760c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80207610:	39fd                	addiw	s3,s3,-1
    80207612:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207614:	87da                	mv	a5,s6
            int end = 0;
    80207616:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80207618:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    8020761c:	4895                	li	a7,5
    8020761e:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207620:	4e39                	li	t3,14
    80207622:	a859                	j	802076b8 <emake+0x3b0>
    80207624:	020c0c1b          	addiw	s8,s8,32
    80207628:	f4442783          	lw	a5,-188(s0)
    8020762c:	0057979b          	slliw	a5,a5,0x5
    80207630:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80207634:	02000613          	li	a2,32
    80207638:	4581                	li	a1,0
    8020763a:	f7040493          	addi	s1,s0,-144
    8020763e:	8526                	mv	a0,s1
    80207640:	ffff9097          	auipc	ra,0xffff9
    80207644:	14a080e7          	jalr	330(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80207648:	462d                	li	a2,11
    8020764a:	f6040593          	addi	a1,s0,-160
    8020764e:	8526                	mv	a0,s1
    80207650:	ffff9097          	auipc	ra,0xffff9
    80207654:	248080e7          	jalr	584(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80207658:	100cc783          	lbu	a5,256(s9)
    8020765c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80207660:	104ca783          	lw	a5,260(s9)
    80207664:	0107d71b          	srliw	a4,a5,0x10
    80207668:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    8020766c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80207670:	108ca783          	lw	a5,264(s9)
    80207674:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80207678:	4605                	li	a2,1
    8020767a:	85e2                	mv	a1,s8
    8020767c:	8552                	mv	a0,s4
    8020767e:	fffff097          	auipc	ra,0xfffff
    80207682:	336080e7          	jalr	822(ra) # 802069b4 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207686:	02000793          	li	a5,32
    8020768a:	0005071b          	sext.w	a4,a0
    8020768e:	86a6                	mv	a3,s1
    80207690:	4601                	li	a2,0
    80207692:	4585                	li	a1,1
    80207694:	10ca2503          	lw	a0,268(s4)
    80207698:	fffff097          	auipc	ra,0xfffff
    8020769c:	42c080e7          	jalr	1068(ra) # 80206ac4 <rw_clus>
}
    802076a0:	74aa                	ld	s1,168(sp)
    802076a2:	790a                	ld	s2,160(sp)
    802076a4:	69ea                	ld	s3,152(sp)
    802076a6:	6aaa                	ld	s5,136(sp)
    802076a8:	6b0a                	ld	s6,128(sp)
    802076aa:	7be6                	ld	s7,120(sp)
    802076ac:	7d06                	ld	s10,96(sp)
    802076ae:	6de6                	ld	s11,88(sp)
    802076b0:	b9cd                	j	802073a2 <emake+0x9a>
                switch (j) {
    802076b2:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802076b6:	2785                	addiw	a5,a5,1
                if (end) {
    802076b8:	d581                	beqz	a1,802075c0 <emake+0x2b8>
                    *w++ = 0xff;
    802076ba:	00270813          	addi	a6,a4,2
    802076be:	86a6                	mv	a3,s1
    802076c0:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802076c2:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    802076c6:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    802076ca:	ff1784e3          	beq	a5,a7,802076b2 <emake+0x3aa>
    802076ce:	00678763          	beq	a5,t1,802076dc <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802076d2:	2785                	addiw	a5,a5,1
    802076d4:	efc78fe3          	beq	a5,t3,802075d2 <emake+0x2ca>
    802076d8:	8742                	mv	a4,a6
    802076da:	bff9                	j	802076b8 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    802076dc:	f5043703          	ld	a4,-176(s0)
    802076e0:	bfd9                	j	802076b6 <emake+0x3ae>

00000000802076e2 <edup>:
{
    802076e2:	1101                	addi	sp,sp,-32
    802076e4:	ec06                	sd	ra,24(sp)
    802076e6:	e822                	sd	s0,16(sp)
    802076e8:	e426                	sd	s1,8(sp)
    802076ea:	1000                	addi	s0,sp,32
    802076ec:	84aa                	mv	s1,a0
    if (entry != 0) {
    802076ee:	c515                	beqz	a0,8020771a <edup+0x38>
        acquire(&ecache.lock);
    802076f0:	00026517          	auipc	a0,0x26
    802076f4:	4c850513          	addi	a0,a0,1224 # 8022dbb8 <ecache>
    802076f8:	ffff9097          	auipc	ra,0xffff9
    802076fc:	ff6080e7          	jalr	-10(ra) # 802006ee <acquire>
        entry->ref++;
    80207700:	1184a783          	lw	a5,280(s1)
    80207704:	2785                	addiw	a5,a5,1
    80207706:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020770a:	00026517          	auipc	a0,0x26
    8020770e:	4ae50513          	addi	a0,a0,1198 # 8022dbb8 <ecache>
    80207712:	ffff9097          	auipc	ra,0xffff9
    80207716:	030080e7          	jalr	48(ra) # 80200742 <release>
}
    8020771a:	8526                	mv	a0,s1
    8020771c:	60e2                	ld	ra,24(sp)
    8020771e:	6442                	ld	s0,16(sp)
    80207720:	64a2                	ld	s1,8(sp)
    80207722:	6105                	addi	sp,sp,32
    80207724:	8082                	ret

0000000080207726 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80207726:	11554783          	lbu	a5,277(a0)
    8020772a:	c3e5                	beqz	a5,8020780a <eupdate+0xe4>
{
    8020772c:	711d                	addi	sp,sp,-96
    8020772e:	ec86                	sd	ra,88(sp)
    80207730:	e8a2                	sd	s0,80(sp)
    80207732:	e4a6                	sd	s1,72(sp)
    80207734:	1080                	addi	s0,sp,96
    80207736:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80207738:	11651703          	lh	a4,278(a0)
    8020773c:	4785                	li	a5,1
    8020773e:	00f70763          	beq	a4,a5,8020774c <eupdate+0x26>
}
    80207742:	60e6                	ld	ra,88(sp)
    80207744:	6446                	ld	s0,80(sp)
    80207746:	64a6                	ld	s1,72(sp)
    80207748:	6125                	addi	sp,sp,96
    8020774a:	8082                	ret
    8020774c:	e0ca                	sd	s2,64(sp)
    8020774e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80207750:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80207754:	4601                	li	a2,0
    80207756:	11c52583          	lw	a1,284(a0)
    8020775a:	12053503          	ld	a0,288(a0)
    8020775e:	fffff097          	auipc	ra,0xfffff
    80207762:	256080e7          	jalr	598(ra) # 802069b4 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80207766:	1204b803          	ld	a6,288(s1)
    8020776a:	4785                	li	a5,1
    8020776c:	0005071b          	sext.w	a4,a0
    80207770:	fcc40693          	addi	a3,s0,-52
    80207774:	4601                	li	a2,0
    80207776:	4581                	li	a1,0
    80207778:	10c82503          	lw	a0,268(a6)
    8020777c:	fffff097          	auipc	ra,0xfffff
    80207780:	348080e7          	jalr	840(ra) # 80206ac4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207784:	fcc42583          	lw	a1,-52(s0)
    80207788:	fbf5f593          	andi	a1,a1,-65
    8020778c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80207790:	0055959b          	slliw	a1,a1,0x5
    80207794:	11c4a783          	lw	a5,284(s1)
    80207798:	4601                	li	a2,0
    8020779a:	9dbd                	addw	a1,a1,a5
    8020779c:	1204b503          	ld	a0,288(s1)
    802077a0:	fffff097          	auipc	ra,0xfffff
    802077a4:	214080e7          	jalr	532(ra) # 802069b4 <reloc_clus>
    802077a8:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    802077ac:	1204b503          	ld	a0,288(s1)
    802077b0:	02000793          	li	a5,32
    802077b4:	874e                	mv	a4,s3
    802077b6:	fa840913          	addi	s2,s0,-88
    802077ba:	86ca                	mv	a3,s2
    802077bc:	4601                	li	a2,0
    802077be:	4581                	li	a1,0
    802077c0:	10c52503          	lw	a0,268(a0)
    802077c4:	fffff097          	auipc	ra,0xfffff
    802077c8:	300080e7          	jalr	768(ra) # 80206ac4 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802077cc:	1044a783          	lw	a5,260(s1)
    802077d0:	0107d71b          	srliw	a4,a5,0x10
    802077d4:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    802077d8:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    802077dc:	1084a783          	lw	a5,264(s1)
    802077e0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802077e4:	1204b503          	ld	a0,288(s1)
    802077e8:	02000793          	li	a5,32
    802077ec:	874e                	mv	a4,s3
    802077ee:	86ca                	mv	a3,s2
    802077f0:	4601                	li	a2,0
    802077f2:	4585                	li	a1,1
    802077f4:	10c52503          	lw	a0,268(a0)
    802077f8:	fffff097          	auipc	ra,0xfffff
    802077fc:	2cc080e7          	jalr	716(ra) # 80206ac4 <rw_clus>
    entry->dirty = 0;
    80207800:	10048aa3          	sb	zero,277(s1)
    80207804:	6906                	ld	s2,64(sp)
    80207806:	79e2                	ld	s3,56(sp)
    80207808:	bf2d                	j	80207742 <eupdate+0x1c>
    8020780a:	8082                	ret

000000008020780c <eremove>:
    if (entry->valid != 1) { return; }
    8020780c:	11651703          	lh	a4,278(a0)
    80207810:	4785                	li	a5,1
    80207812:	00f70363          	beq	a4,a5,80207818 <eremove+0xc>
    80207816:	8082                	ret
{
    80207818:	715d                	addi	sp,sp,-80
    8020781a:	e486                	sd	ra,72(sp)
    8020781c:	e0a2                	sd	s0,64(sp)
    8020781e:	fc26                	sd	s1,56(sp)
    80207820:	f84a                	sd	s2,48(sp)
    80207822:	f44e                	sd	s3,40(sp)
    80207824:	f052                	sd	s4,32(sp)
    80207826:	ec56                	sd	s5,24(sp)
    80207828:	0880                	addi	s0,sp,80
    8020782a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020782c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80207830:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207834:	4601                	li	a2,0
    80207836:	85d2                	mv	a1,s4
    80207838:	12053503          	ld	a0,288(a0)
    8020783c:	fffff097          	auipc	ra,0xfffff
    80207840:	178080e7          	jalr	376(ra) # 802069b4 <reloc_clus>
    80207844:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80207848:	1209b503          	ld	a0,288(s3)
    8020784c:	4785                	li	a5,1
    8020784e:	8726                	mv	a4,s1
    80207850:	fbc40693          	addi	a3,s0,-68
    80207854:	4601                	li	a2,0
    80207856:	4581                	li	a1,0
    80207858:	10c52503          	lw	a0,268(a0)
    8020785c:	fffff097          	auipc	ra,0xfffff
    80207860:	268080e7          	jalr	616(ra) # 80206ac4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207864:	fbc42783          	lw	a5,-68(s0)
    80207868:	fbf7f793          	andi	a5,a5,-65
    8020786c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80207870:	5795                	li	a5,-27
    80207872:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80207876:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80207878:	fbb40a93          	addi	s5,s0,-69
    8020787c:	1209b503          	ld	a0,288(s3)
    80207880:	4785                	li	a5,1
    80207882:	8726                	mv	a4,s1
    80207884:	86d6                	mv	a3,s5
    80207886:	4601                	li	a2,0
    80207888:	4585                	li	a1,1
    8020788a:	10c52503          	lw	a0,268(a0)
    8020788e:	fffff097          	auipc	ra,0xfffff
    80207892:	236080e7          	jalr	566(ra) # 80206ac4 <rw_clus>
        off += 32;
    80207896:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    8020789a:	4601                	li	a2,0
    8020789c:	85d2                	mv	a1,s4
    8020789e:	1209b503          	ld	a0,288(s3)
    802078a2:	fffff097          	auipc	ra,0xfffff
    802078a6:	112080e7          	jalr	274(ra) # 802069b4 <reloc_clus>
    802078aa:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    802078ae:	0019079b          	addiw	a5,s2,1
    802078b2:	0007891b          	sext.w	s2,a5
    802078b6:	fbc42703          	lw	a4,-68(s0)
    802078ba:	fd2771e3          	bgeu	a4,s2,8020787c <eremove+0x70>
    entry->valid = -1;
    802078be:	57fd                	li	a5,-1
    802078c0:	10f99b23          	sh	a5,278(s3)
}
    802078c4:	60a6                	ld	ra,72(sp)
    802078c6:	6406                	ld	s0,64(sp)
    802078c8:	74e2                	ld	s1,56(sp)
    802078ca:	7942                	ld	s2,48(sp)
    802078cc:	79a2                	ld	s3,40(sp)
    802078ce:	7a02                	ld	s4,32(sp)
    802078d0:	6ae2                	ld	s5,24(sp)
    802078d2:	6161                	addi	sp,sp,80
    802078d4:	8082                	ret

00000000802078d6 <etrunc>:
{
    802078d6:	7179                	addi	sp,sp,-48
    802078d8:	f406                	sd	ra,40(sp)
    802078da:	f022                	sd	s0,32(sp)
    802078dc:	ec26                	sd	s1,24(sp)
    802078de:	e052                	sd	s4,0(sp)
    802078e0:	1800                	addi	s0,sp,48
    802078e2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802078e4:	10452483          	lw	s1,260(a0)
    802078e8:	ffe4871b          	addiw	a4,s1,-2
    802078ec:	100007b7          	lui	a5,0x10000
    802078f0:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802078f2:	02e7ea63          	bltu	a5,a4,80207926 <etrunc+0x50>
    802078f6:	e84a                	sd	s2,16(sp)
    802078f8:	e44e                	sd	s3,8(sp)
    802078fa:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802078fc:	0004891b          	sext.w	s2,s1
    80207900:	8526                	mv	a0,s1
    80207902:	fffff097          	auipc	ra,0xfffff
    80207906:	e7c080e7          	jalr	-388(ra) # 8020677e <read_fat>
    8020790a:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020790e:	4581                	li	a1,0
    80207910:	854a                	mv	a0,s2
    80207912:	fffff097          	auipc	ra,0xfffff
    80207916:	022080e7          	jalr	34(ra) # 80206934 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    8020791a:	ffe4879b          	addiw	a5,s1,-2
    8020791e:	fcf9ffe3          	bgeu	s3,a5,802078fc <etrunc+0x26>
    80207922:	6942                	ld	s2,16(sp)
    80207924:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80207926:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020792a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020792e:	4785                	li	a5,1
    80207930:	10fa0aa3          	sb	a5,277(s4)
}
    80207934:	70a2                	ld	ra,40(sp)
    80207936:	7402                	ld	s0,32(sp)
    80207938:	64e2                	ld	s1,24(sp)
    8020793a:	6a02                	ld	s4,0(sp)
    8020793c:	6145                	addi	sp,sp,48
    8020793e:	8082                	ret

0000000080207940 <elock>:
{
    80207940:	1141                	addi	sp,sp,-16
    80207942:	e406                	sd	ra,8(sp)
    80207944:	e022                	sd	s0,0(sp)
    80207946:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80207948:	cd19                	beqz	a0,80207966 <elock+0x26>
    8020794a:	11852783          	lw	a5,280(a0)
    8020794e:	00f05c63          	blez	a5,80207966 <elock+0x26>
    acquiresleep(&entry->lock);
    80207952:	13850513          	addi	a0,a0,312
    80207956:	ffffd097          	auipc	ra,0xffffd
    8020795a:	994080e7          	jalr	-1644(ra) # 802042ea <acquiresleep>
}
    8020795e:	60a2                	ld	ra,8(sp)
    80207960:	6402                	ld	s0,0(sp)
    80207962:	0141                	addi	sp,sp,16
    80207964:	8082                	ret
        panic("elock");
    80207966:	00003517          	auipc	a0,0x3
    8020796a:	41a50513          	addi	a0,a0,1050 # 8020ad80 <etext+0xd80>
    8020796e:	ffff8097          	auipc	ra,0xffff8
    80207972:	7d6080e7          	jalr	2006(ra) # 80200144 <panic>

0000000080207976 <eunlock>:
{
    80207976:	1101                	addi	sp,sp,-32
    80207978:	ec06                	sd	ra,24(sp)
    8020797a:	e822                	sd	s0,16(sp)
    8020797c:	e426                	sd	s1,8(sp)
    8020797e:	e04a                	sd	s2,0(sp)
    80207980:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80207982:	c90d                	beqz	a0,802079b4 <eunlock+0x3e>
    80207984:	84aa                	mv	s1,a0
    80207986:	13850913          	addi	s2,a0,312
    8020798a:	854a                	mv	a0,s2
    8020798c:	ffffd097          	auipc	ra,0xffffd
    80207990:	9f8080e7          	jalr	-1544(ra) # 80204384 <holdingsleep>
    80207994:	c105                	beqz	a0,802079b4 <eunlock+0x3e>
    80207996:	1184a783          	lw	a5,280(s1)
    8020799a:	00f05d63          	blez	a5,802079b4 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020799e:	854a                	mv	a0,s2
    802079a0:	ffffd097          	auipc	ra,0xffffd
    802079a4:	9a0080e7          	jalr	-1632(ra) # 80204340 <releasesleep>
}
    802079a8:	60e2                	ld	ra,24(sp)
    802079aa:	6442                	ld	s0,16(sp)
    802079ac:	64a2                	ld	s1,8(sp)
    802079ae:	6902                	ld	s2,0(sp)
    802079b0:	6105                	addi	sp,sp,32
    802079b2:	8082                	ret
        panic("eunlock");
    802079b4:	00003517          	auipc	a0,0x3
    802079b8:	3d450513          	addi	a0,a0,980 # 8020ad88 <etext+0xd88>
    802079bc:	ffff8097          	auipc	ra,0xffff8
    802079c0:	788080e7          	jalr	1928(ra) # 80200144 <panic>

00000000802079c4 <eput>:
{
    802079c4:	1101                	addi	sp,sp,-32
    802079c6:	ec06                	sd	ra,24(sp)
    802079c8:	e822                	sd	s0,16(sp)
    802079ca:	e426                	sd	s1,8(sp)
    802079cc:	1000                	addi	s0,sp,32
    802079ce:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802079d0:	00026517          	auipc	a0,0x26
    802079d4:	1e850513          	addi	a0,a0,488 # 8022dbb8 <ecache>
    802079d8:	ffff9097          	auipc	ra,0xffff9
    802079dc:	d16080e7          	jalr	-746(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802079e0:	00026797          	auipc	a5,0x26
    802079e4:	07078793          	addi	a5,a5,112 # 8022da50 <root>
    802079e8:	00f48a63          	beq	s1,a5,802079fc <eput+0x38>
    802079ec:	11649783          	lh	a5,278(s1)
    802079f0:	c791                	beqz	a5,802079fc <eput+0x38>
    802079f2:	1184a703          	lw	a4,280(s1)
    802079f6:	4785                	li	a5,1
    802079f8:	02f70463          	beq	a4,a5,80207a20 <eput+0x5c>
    entry->ref--;
    802079fc:	1184a783          	lw	a5,280(s1)
    80207a00:	37fd                	addiw	a5,a5,-1
    80207a02:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80207a06:	00026517          	auipc	a0,0x26
    80207a0a:	1b250513          	addi	a0,a0,434 # 8022dbb8 <ecache>
    80207a0e:	ffff9097          	auipc	ra,0xffff9
    80207a12:	d34080e7          	jalr	-716(ra) # 80200742 <release>
}
    80207a16:	60e2                	ld	ra,24(sp)
    80207a18:	6442                	ld	s0,16(sp)
    80207a1a:	64a2                	ld	s1,8(sp)
    80207a1c:	6105                	addi	sp,sp,32
    80207a1e:	8082                	ret
    80207a20:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80207a22:	13848913          	addi	s2,s1,312
    80207a26:	854a                	mv	a0,s2
    80207a28:	ffffd097          	auipc	ra,0xffffd
    80207a2c:	8c2080e7          	jalr	-1854(ra) # 802042ea <acquiresleep>
        entry->next->prev = entry->prev;
    80207a30:	1284b703          	ld	a4,296(s1)
    80207a34:	1304b783          	ld	a5,304(s1)
    80207a38:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    80207a3c:	1284b703          	ld	a4,296(s1)
    80207a40:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80207a44:	00026797          	auipc	a5,0x26
    80207a48:	fe478793          	addi	a5,a5,-28 # 8022da28 <fat>
    80207a4c:	1507b703          	ld	a4,336(a5)
    80207a50:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80207a54:	00026697          	auipc	a3,0x26
    80207a58:	ffc68693          	addi	a3,a3,-4 # 8022da50 <root>
    80207a5c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80207a60:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80207a64:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80207a68:	00026517          	auipc	a0,0x26
    80207a6c:	15050513          	addi	a0,a0,336 # 8022dbb8 <ecache>
    80207a70:	ffff9097          	auipc	ra,0xffff9
    80207a74:	cd2080e7          	jalr	-814(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80207a78:	11649703          	lh	a4,278(s1)
    80207a7c:	57fd                	li	a5,-1
    80207a7e:	06f70463          	beq	a4,a5,80207ae6 <eput+0x122>
            elock(entry->parent);
    80207a82:	1204b503          	ld	a0,288(s1)
    80207a86:	00000097          	auipc	ra,0x0
    80207a8a:	eba080e7          	jalr	-326(ra) # 80207940 <elock>
            eupdate(entry);
    80207a8e:	8526                	mv	a0,s1
    80207a90:	00000097          	auipc	ra,0x0
    80207a94:	c96080e7          	jalr	-874(ra) # 80207726 <eupdate>
            eunlock(entry->parent);
    80207a98:	1204b503          	ld	a0,288(s1)
    80207a9c:	00000097          	auipc	ra,0x0
    80207aa0:	eda080e7          	jalr	-294(ra) # 80207976 <eunlock>
        releasesleep(&entry->lock);
    80207aa4:	854a                	mv	a0,s2
    80207aa6:	ffffd097          	auipc	ra,0xffffd
    80207aaa:	89a080e7          	jalr	-1894(ra) # 80204340 <releasesleep>
        struct dirent *eparent = entry->parent;
    80207aae:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80207ab2:	00026517          	auipc	a0,0x26
    80207ab6:	10650513          	addi	a0,a0,262 # 8022dbb8 <ecache>
    80207aba:	ffff9097          	auipc	ra,0xffff9
    80207abe:	c34080e7          	jalr	-972(ra) # 802006ee <acquire>
        entry->ref--;
    80207ac2:	1184a783          	lw	a5,280(s1)
    80207ac6:	37fd                	addiw	a5,a5,-1
    80207ac8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    80207acc:	00026517          	auipc	a0,0x26
    80207ad0:	0ec50513          	addi	a0,a0,236 # 8022dbb8 <ecache>
    80207ad4:	ffff9097          	auipc	ra,0xffff9
    80207ad8:	c6e080e7          	jalr	-914(ra) # 80200742 <release>
        if (entry->ref == 0) {
    80207adc:	1184a783          	lw	a5,280(s1)
    80207ae0:	cb89                	beqz	a5,80207af2 <eput+0x12e>
    80207ae2:	6902                	ld	s2,0(sp)
    80207ae4:	bf0d                	j	80207a16 <eput+0x52>
            etrunc(entry);
    80207ae6:	8526                	mv	a0,s1
    80207ae8:	00000097          	auipc	ra,0x0
    80207aec:	dee080e7          	jalr	-530(ra) # 802078d6 <etrunc>
    80207af0:	bf55                	j	80207aa4 <eput+0xe0>
            eput(eparent);
    80207af2:	854a                	mv	a0,s2
    80207af4:	00000097          	auipc	ra,0x0
    80207af8:	ed0080e7          	jalr	-304(ra) # 802079c4 <eput>
    80207afc:	6902                	ld	s2,0(sp)
    80207afe:	bf21                	j	80207a16 <eput+0x52>

0000000080207b00 <estat>:
{
    80207b00:	1141                	addi	sp,sp,-16
    80207b02:	e422                	sd	s0,8(sp)
    80207b04:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    80207b06:	11454783          	lbu	a5,276(a0)
    80207b0a:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    80207b0c:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80207b10:	10054783          	lbu	a5,256(a0)
    80207b14:	8bc1                	andi	a5,a5,16
    80207b16:	0017b793          	seqz	a5,a5
    80207b1a:	0785                	addi	a5,a5,1
    80207b1c:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    80207b1e:	4785                	li	a5,1
    80207b20:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    80207b22:	10856783          	lwu	a5,264(a0)
    80207b26:	f99c                	sd	a5,48(a1)
}
    80207b28:	6422                	ld	s0,8(sp)
    80207b2a:	0141                	addi	sp,sp,16
    80207b2c:	8082                	ret

0000000080207b2e <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80207b2e:	7119                	addi	sp,sp,-128
    80207b30:	fc86                	sd	ra,120(sp)
    80207b32:	f8a2                	sd	s0,112(sp)
    80207b34:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207b36:	10054783          	lbu	a5,256(a0)
    80207b3a:	8bc1                	andi	a5,a5,16
    80207b3c:	cf8d                	beqz	a5,80207b76 <enext+0x48>
    80207b3e:	f4a6                	sd	s1,104(sp)
    80207b40:	f0ca                	sd	s2,96(sp)
    80207b42:	ecce                	sd	s3,88(sp)
    80207b44:	e4d6                	sd	s5,72(sp)
    80207b46:	892a                	mv	s2,a0
    80207b48:	89ae                	mv	s3,a1
    80207b4a:	84b2                	mv	s1,a2
    80207b4c:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80207b4e:	11659783          	lh	a5,278(a1)
    80207b52:	e3b9                	bnez	a5,80207b98 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    80207b54:	01f67793          	andi	a5,a2,31
    80207b58:	efa9                	bnez	a5,80207bb2 <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80207b5a:	11651703          	lh	a4,278(a0)
    80207b5e:	4785                	li	a5,1
    80207b60:	557d                	li	a0,-1
    80207b62:	06f70563          	beq	a4,a5,80207bcc <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80207b66:	74a6                	ld	s1,104(sp)
    80207b68:	7906                	ld	s2,96(sp)
    80207b6a:	69e6                	ld	s3,88(sp)
    80207b6c:	6aa6                	ld	s5,72(sp)
    80207b6e:	70e6                	ld	ra,120(sp)
    80207b70:	7446                	ld	s0,112(sp)
    80207b72:	6109                	addi	sp,sp,128
    80207b74:	8082                	ret
    80207b76:	f4a6                	sd	s1,104(sp)
    80207b78:	f0ca                	sd	s2,96(sp)
    80207b7a:	ecce                	sd	s3,88(sp)
    80207b7c:	e8d2                	sd	s4,80(sp)
    80207b7e:	e4d6                	sd	s5,72(sp)
    80207b80:	e0da                	sd	s6,64(sp)
    80207b82:	fc5e                	sd	s7,56(sp)
    80207b84:	f862                	sd	s8,48(sp)
    80207b86:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80207b88:	00003517          	auipc	a0,0x3
    80207b8c:	20850513          	addi	a0,a0,520 # 8020ad90 <etext+0xd90>
    80207b90:	ffff8097          	auipc	ra,0xffff8
    80207b94:	5b4080e7          	jalr	1460(ra) # 80200144 <panic>
    80207b98:	e8d2                	sd	s4,80(sp)
    80207b9a:	e0da                	sd	s6,64(sp)
    80207b9c:	fc5e                	sd	s7,56(sp)
    80207b9e:	f862                	sd	s8,48(sp)
    80207ba0:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    80207ba2:	00003517          	auipc	a0,0x3
    80207ba6:	1fe50513          	addi	a0,a0,510 # 8020ada0 <etext+0xda0>
    80207baa:	ffff8097          	auipc	ra,0xffff8
    80207bae:	59a080e7          	jalr	1434(ra) # 80200144 <panic>
    80207bb2:	e8d2                	sd	s4,80(sp)
    80207bb4:	e0da                	sd	s6,64(sp)
    80207bb6:	fc5e                	sd	s7,56(sp)
    80207bb8:	f862                	sd	s8,48(sp)
    80207bba:	f466                	sd	s9,40(sp)
        panic("enext not align");
    80207bbc:	00003517          	auipc	a0,0x3
    80207bc0:	1f450513          	addi	a0,a0,500 # 8020adb0 <etext+0xdb0>
    80207bc4:	ffff8097          	auipc	ra,0xffff8
    80207bc8:	580080e7          	jalr	1408(ra) # 80200144 <panic>
    80207bcc:	e8d2                	sd	s4,80(sp)
    80207bce:	e0da                	sd	s6,64(sp)
    80207bd0:	fc5e                	sd	s7,56(sp)
    80207bd2:	f862                	sd	s8,48(sp)
    80207bd4:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80207bd6:	10000613          	li	a2,256
    80207bda:	4581                	li	a1,0
    80207bdc:	854e                	mv	a0,s3
    80207bde:	ffff9097          	auipc	ra,0xffff9
    80207be2:	bac080e7          	jalr	-1108(ra) # 8020078a <memset>
    int cnt = 0;
    80207be6:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207be8:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207bea:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80207bee:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207bf2:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207bf4:	a825                	j	80207c2c <enext+0xfe>
            cnt++;
    80207bf6:	2b05                	addiw	s6,s6,1
            continue;
    80207bf8:	a805                	j	80207c28 <enext+0xfa>
            *count = cnt;
    80207bfa:	016aa023          	sw	s6,0(s5)
            return 0;
    80207bfe:	4501                	li	a0,0
    80207c00:	6a46                	ld	s4,80(sp)
    80207c02:	6b06                	ld	s6,64(sp)
    80207c04:	7be2                	ld	s7,56(sp)
    80207c06:	7c42                	ld	s8,48(sp)
    80207c08:	7ca2                	ld	s9,40(sp)
    80207c0a:	bfb1                	j	80207b66 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80207c0c:	fff7079b          	addiw	a5,a4,-1
    80207c10:	0017951b          	slliw	a0,a5,0x1
    80207c14:	9d3d                	addw	a0,a0,a5
    80207c16:	0025151b          	slliw	a0,a0,0x2
    80207c1a:	9d3d                	addw	a0,a0,a5
    80207c1c:	85d2                	mv	a1,s4
    80207c1e:	954e                	add	a0,a0,s3
    80207c20:	fffff097          	auipc	ra,0xfffff
    80207c24:	134080e7          	jalr	308(ra) # 80206d54 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207c28:	0204849b          	addiw	s1,s1,32
    80207c2c:	4601                	li	a2,0
    80207c2e:	85a6                	mv	a1,s1
    80207c30:	854a                	mv	a0,s2
    80207c32:	fffff097          	auipc	ra,0xfffff
    80207c36:	d82080e7          	jalr	-638(ra) # 802069b4 <reloc_clus>
    80207c3a:	0b750363          	beq	a0,s7,80207ce0 <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207c3e:	02000793          	li	a5,32
    80207c42:	0005071b          	sext.w	a4,a0
    80207c46:	86d2                	mv	a3,s4
    80207c48:	4601                	li	a2,0
    80207c4a:	4581                	li	a1,0
    80207c4c:	10c92503          	lw	a0,268(s2)
    80207c50:	fffff097          	auipc	ra,0xfffff
    80207c54:	e74080e7          	jalr	-396(ra) # 80206ac4 <rw_clus>
    80207c58:	2501                	sext.w	a0,a0
    80207c5a:	02000793          	li	a5,32
    80207c5e:	08f51763          	bne	a0,a5,80207cec <enext+0x1be>
    80207c62:	f8044783          	lbu	a5,-128(s0)
    80207c66:	cbd1                	beqz	a5,80207cfa <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80207c68:	f98787e3          	beq	a5,s8,80207bf6 <enext+0xc8>
        } else if (cnt) {
    80207c6c:	f80b17e3          	bnez	s6,80207bfa <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207c70:	f8b44703          	lbu	a4,-117(s0)
    80207c74:	01971d63          	bne	a4,s9,80207c8e <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80207c78:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207c7c:	0407f793          	andi	a5,a5,64
    80207c80:	d7d1                	beqz	a5,80207c0c <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207c82:	0017079b          	addiw	a5,a4,1
    80207c86:	00faa023          	sw	a5,0(s5)
                count = 0;
    80207c8a:	4a81                	li	s5,0
    80207c8c:	b741                	j	80207c0c <enext+0xde>
            if (count) {
    80207c8e:	000a8c63          	beqz	s5,80207ca6 <enext+0x178>
                *count = 1;
    80207c92:	4785                	li	a5,1
    80207c94:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80207c98:	f8040593          	addi	a1,s0,-128
    80207c9c:	854e                	mv	a0,s3
    80207c9e:	fffff097          	auipc	ra,0xfffff
    80207ca2:	0b6080e7          	jalr	182(ra) # 80206d54 <read_entry_name>
    entry->attribute = d->sne.attr;
    80207ca6:	f8b44783          	lbu	a5,-117(s0)
    80207caa:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80207cae:	f9445783          	lhu	a5,-108(s0)
    80207cb2:	0107979b          	slliw	a5,a5,0x10
    80207cb6:	f9a45703          	lhu	a4,-102(s0)
    80207cba:	8fd9                	or	a5,a5,a4
    80207cbc:	2781                	sext.w	a5,a5
    80207cbe:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207cc2:	f9c42703          	lw	a4,-100(s0)
    80207cc6:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80207cca:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80207cce:	1009a823          	sw	zero,272(s3)
            return 1;
    80207cd2:	4505                	li	a0,1
}
    80207cd4:	6a46                	ld	s4,80(sp)
    80207cd6:	6b06                	ld	s6,64(sp)
    80207cd8:	7be2                	ld	s7,56(sp)
    80207cda:	7c42                	ld	s8,48(sp)
    80207cdc:	7ca2                	ld	s9,40(sp)
    80207cde:	b561                	j	80207b66 <enext+0x38>
    80207ce0:	6a46                	ld	s4,80(sp)
    80207ce2:	6b06                	ld	s6,64(sp)
    80207ce4:	7be2                	ld	s7,56(sp)
    80207ce6:	7c42                	ld	s8,48(sp)
    80207ce8:	7ca2                	ld	s9,40(sp)
    80207cea:	bdb5                	j	80207b66 <enext+0x38>
            return -1;
    80207cec:	557d                	li	a0,-1
    80207cee:	6a46                	ld	s4,80(sp)
    80207cf0:	6b06                	ld	s6,64(sp)
    80207cf2:	7be2                	ld	s7,56(sp)
    80207cf4:	7c42                	ld	s8,48(sp)
    80207cf6:	7ca2                	ld	s9,40(sp)
    80207cf8:	b5bd                	j	80207b66 <enext+0x38>
    80207cfa:	557d                	li	a0,-1
    80207cfc:	6a46                	ld	s4,80(sp)
    80207cfe:	6b06                	ld	s6,64(sp)
    80207d00:	7be2                	ld	s7,56(sp)
    80207d02:	7c42                	ld	s8,48(sp)
    80207d04:	7ca2                	ld	s9,40(sp)
    80207d06:	b585                	j	80207b66 <enext+0x38>

0000000080207d08 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80207d08:	711d                	addi	sp,sp,-96
    80207d0a:	ec86                	sd	ra,88(sp)
    80207d0c:	e8a2                	sd	s0,80(sp)
    80207d0e:	e4a6                	sd	s1,72(sp)
    80207d10:	e0ca                	sd	s2,64(sp)
    80207d12:	fc4e                	sd	s3,56(sp)
    80207d14:	f456                	sd	s5,40(sp)
    80207d16:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207d18:	10054783          	lbu	a5,256(a0)
    80207d1c:	8bc1                	andi	a5,a5,16
    80207d1e:	cbb1                	beqz	a5,80207d72 <dirlookup+0x6a>
    80207d20:	84aa                	mv	s1,a0
    80207d22:	89ae                	mv	s3,a1
    80207d24:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80207d26:	0ff00613          	li	a2,255
    80207d2a:	00003597          	auipc	a1,0x3
    80207d2e:	0ae58593          	addi	a1,a1,174 # 8020add8 <etext+0xdd8>
    80207d32:	854e                	mv	a0,s3
    80207d34:	ffff9097          	auipc	ra,0xffff9
    80207d38:	b2e080e7          	jalr	-1234(ra) # 80200862 <strncmp>
    80207d3c:	c531                	beqz	a0,80207d88 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80207d3e:	0ff00613          	li	a2,255
    80207d42:	00003597          	auipc	a1,0x3
    80207d46:	09e58593          	addi	a1,a1,158 # 8020ade0 <etext+0xde0>
    80207d4a:	854e                	mv	a0,s3
    80207d4c:	ffff9097          	auipc	ra,0xffff9
    80207d50:	b16080e7          	jalr	-1258(ra) # 80200862 <strncmp>
    80207d54:	e125                	bnez	a0,80207db4 <dirlookup+0xac>
        if (dp == &root) {
    80207d56:	00026797          	auipc	a5,0x26
    80207d5a:	cfa78793          	addi	a5,a5,-774 # 8022da50 <root>
    80207d5e:	04f48463          	beq	s1,a5,80207da6 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80207d62:	1204b503          	ld	a0,288(s1)
    80207d66:	00000097          	auipc	ra,0x0
    80207d6a:	97c080e7          	jalr	-1668(ra) # 802076e2 <edup>
    80207d6e:	892a                	mv	s2,a0
    80207d70:	a015                	j	80207d94 <dirlookup+0x8c>
    80207d72:	f852                	sd	s4,48(sp)
    80207d74:	f05a                	sd	s6,32(sp)
    80207d76:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80207d78:	00003517          	auipc	a0,0x3
    80207d7c:	04850513          	addi	a0,a0,72 # 8020adc0 <etext+0xdc0>
    80207d80:	ffff8097          	auipc	ra,0xffff8
    80207d84:	3c4080e7          	jalr	964(ra) # 80200144 <panic>
        return edup(dp);
    80207d88:	8526                	mv	a0,s1
    80207d8a:	00000097          	auipc	ra,0x0
    80207d8e:	958080e7          	jalr	-1704(ra) # 802076e2 <edup>
    80207d92:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207d94:	854a                	mv	a0,s2
    80207d96:	60e6                	ld	ra,88(sp)
    80207d98:	6446                	ld	s0,80(sp)
    80207d9a:	64a6                	ld	s1,72(sp)
    80207d9c:	6906                	ld	s2,64(sp)
    80207d9e:	79e2                	ld	s3,56(sp)
    80207da0:	7aa2                	ld	s5,40(sp)
    80207da2:	6125                	addi	sp,sp,96
    80207da4:	8082                	ret
            return edup(&root);
    80207da6:	853e                	mv	a0,a5
    80207da8:	00000097          	auipc	ra,0x0
    80207dac:	93a080e7          	jalr	-1734(ra) # 802076e2 <edup>
    80207db0:	892a                	mv	s2,a0
    80207db2:	b7cd                	j	80207d94 <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207db4:	11649703          	lh	a4,278(s1)
    80207db8:	4785                	li	a5,1
        return NULL;
    80207dba:	4901                	li	s2,0
    if (dp->valid != 1) {
    80207dbc:	fcf71ce3          	bne	a4,a5,80207d94 <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207dc0:	85ce                	mv	a1,s3
    80207dc2:	8526                	mv	a0,s1
    80207dc4:	fffff097          	auipc	ra,0xfffff
    80207dc8:	e7a080e7          	jalr	-390(ra) # 80206c3e <eget>
    80207dcc:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80207dce:	11651703          	lh	a4,278(a0)
    80207dd2:	4785                	li	a5,1
    80207dd4:	fcf700e3          	beq	a4,a5,80207d94 <dirlookup+0x8c>
    80207dd8:	f852                	sd	s4,48(sp)
    80207dda:	f05a                	sd	s6,32(sp)
    80207ddc:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80207dde:	854e                	mv	a0,s3
    80207de0:	ffff9097          	auipc	ra,0xffff9
    80207de4:	b26080e7          	jalr	-1242(ra) # 80200906 <strlen>
    int count = 0;
    80207de8:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80207dec:	4601                	li	a2,0
    80207dee:	4581                	li	a1,0
    80207df0:	8526                	mv	a0,s1
    80207df2:	fffff097          	auipc	ra,0xfffff
    80207df6:	bc2080e7          	jalr	-1086(ra) # 802069b4 <reloc_clus>
    uint off = 0;
    80207dfa:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80207dfc:	fac40b93          	addi	s7,s0,-84
    80207e00:	5b7d                	li	s6,-1
    80207e02:	86de                	mv	a3,s7
    80207e04:	8652                	mv	a2,s4
    80207e06:	85ca                	mv	a1,s2
    80207e08:	8526                	mv	a0,s1
    80207e0a:	00000097          	auipc	ra,0x0
    80207e0e:	d24080e7          	jalr	-732(ra) # 80207b2e <enext>
    80207e12:	05650263          	beq	a0,s6,80207e56 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80207e16:	0ff00613          	li	a2,255
    80207e1a:	85ca                	mv	a1,s2
    80207e1c:	854e                	mv	a0,s3
    80207e1e:	ffff9097          	auipc	ra,0xffff9
    80207e22:	a44080e7          	jalr	-1468(ra) # 80200862 <strncmp>
    80207e26:	c901                	beqz	a0,80207e36 <dirlookup+0x12e>
        off += count << 5;
    80207e28:	fac42783          	lw	a5,-84(s0)
    80207e2c:	0057979b          	slliw	a5,a5,0x5
    80207e30:	01478a3b          	addw	s4,a5,s4
    80207e34:	b7f9                	j	80207e02 <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207e36:	8526                	mv	a0,s1
    80207e38:	00000097          	auipc	ra,0x0
    80207e3c:	8aa080e7          	jalr	-1878(ra) # 802076e2 <edup>
    80207e40:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207e44:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207e48:	4785                	li	a5,1
    80207e4a:	10f91b23          	sh	a5,278(s2)
            return ep;
    80207e4e:	7a42                	ld	s4,48(sp)
    80207e50:	7b02                	ld	s6,32(sp)
    80207e52:	6be2                	ld	s7,24(sp)
    80207e54:	b781                	j	80207d94 <dirlookup+0x8c>
    if (poff) {
    80207e56:	000a8463          	beqz	s5,80207e5e <dirlookup+0x156>
        *poff = off;
    80207e5a:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80207e5e:	854a                	mv	a0,s2
    80207e60:	00000097          	auipc	ra,0x0
    80207e64:	b64080e7          	jalr	-1180(ra) # 802079c4 <eput>
    return NULL;
    80207e68:	4901                	li	s2,0
    80207e6a:	7a42                	ld	s4,48(sp)
    80207e6c:	7b02                	ld	s6,32(sp)
    80207e6e:	6be2                	ld	s7,24(sp)
    80207e70:	b715                	j	80207d94 <dirlookup+0x8c>

0000000080207e72 <ealloc>:
{
    80207e72:	715d                	addi	sp,sp,-80
    80207e74:	e486                	sd	ra,72(sp)
    80207e76:	e0a2                	sd	s0,64(sp)
    80207e78:	f84a                	sd	s2,48(sp)
    80207e7a:	0880                	addi	s0,sp,80
    80207e7c:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80207e7e:	10054783          	lbu	a5,256(a0)
    80207e82:	8bc1                	andi	a5,a5,16
    80207e84:	cba1                	beqz	a5,80207ed4 <ealloc+0x62>
    80207e86:	fc26                	sd	s1,56(sp)
    80207e88:	f052                	sd	s4,32(sp)
    80207e8a:	852e                	mv	a0,a1
    80207e8c:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207e8e:	11691703          	lh	a4,278(s2)
    80207e92:	4785                	li	a5,1
        return NULL;
    80207e94:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207e96:	02f71763          	bne	a4,a5,80207ec4 <ealloc+0x52>
    80207e9a:	f44e                	sd	s3,40(sp)
    80207e9c:	fffff097          	auipc	ra,0xfffff
    80207ea0:	3ac080e7          	jalr	940(ra) # 80207248 <formatname>
    80207ea4:	89aa                	mv	s3,a0
    80207ea6:	10050c63          	beqz	a0,80207fbe <ealloc+0x14c>
    uint off = 0;
    80207eaa:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80207eae:	fbc40613          	addi	a2,s0,-68
    80207eb2:	85aa                	mv	a1,a0
    80207eb4:	854a                	mv	a0,s2
    80207eb6:	00000097          	auipc	ra,0x0
    80207eba:	e52080e7          	jalr	-430(ra) # 80207d08 <dirlookup>
    80207ebe:	84aa                	mv	s1,a0
    80207ec0:	c515                	beqz	a0,80207eec <ealloc+0x7a>
    80207ec2:	79a2                	ld	s3,40(sp)
}
    80207ec4:	8526                	mv	a0,s1
    80207ec6:	74e2                	ld	s1,56(sp)
    80207ec8:	7a02                	ld	s4,32(sp)
    80207eca:	60a6                	ld	ra,72(sp)
    80207ecc:	6406                	ld	s0,64(sp)
    80207ece:	7942                	ld	s2,48(sp)
    80207ed0:	6161                	addi	sp,sp,80
    80207ed2:	8082                	ret
    80207ed4:	fc26                	sd	s1,56(sp)
    80207ed6:	f44e                	sd	s3,40(sp)
    80207ed8:	f052                	sd	s4,32(sp)
    80207eda:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80207edc:	00003517          	auipc	a0,0x3
    80207ee0:	f0c50513          	addi	a0,a0,-244 # 8020ade8 <etext+0xde8>
    80207ee4:	ffff8097          	auipc	ra,0xffff8
    80207ee8:	260080e7          	jalr	608(ra) # 80200144 <panic>
    80207eec:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80207eee:	85ce                	mv	a1,s3
    80207ef0:	854a                	mv	a0,s2
    80207ef2:	fffff097          	auipc	ra,0xfffff
    80207ef6:	d4c080e7          	jalr	-692(ra) # 80206c3e <eget>
    80207efa:	84aa                	mv	s1,a0
    elock(ep);
    80207efc:	00000097          	auipc	ra,0x0
    80207f00:	a44080e7          	jalr	-1468(ra) # 80207940 <elock>
    ep->attribute = attr;
    80207f04:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80207f08:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80207f0c:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80207f10:	854a                	mv	a0,s2
    80207f12:	fffff097          	auipc	ra,0xfffff
    80207f16:	7d0080e7          	jalr	2000(ra) # 802076e2 <edup>
    80207f1a:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80207f1e:	fbc42a83          	lw	s5,-68(s0)
    80207f22:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80207f26:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80207f2a:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80207f2e:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207f32:	0ff00613          	li	a2,255
    80207f36:	85ce                	mv	a1,s3
    80207f38:	8526                	mv	a0,s1
    80207f3a:	ffff9097          	auipc	ra,0xffff9
    80207f3e:	95e080e7          	jalr	-1698(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207f42:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207f46:	47c1                	li	a5,16
    80207f48:	02fa0a63          	beq	s4,a5,80207f7c <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80207f4c:	1004c783          	lbu	a5,256(s1)
    80207f50:	0207e793          	ori	a5,a5,32
    80207f54:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207f58:	8656                	mv	a2,s5
    80207f5a:	85a6                	mv	a1,s1
    80207f5c:	854a                	mv	a0,s2
    80207f5e:	fffff097          	auipc	ra,0xfffff
    80207f62:	3aa080e7          	jalr	938(ra) # 80207308 <emake>
    ep->valid = 1;
    80207f66:	4785                	li	a5,1
    80207f68:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80207f6c:	8526                	mv	a0,s1
    80207f6e:	00000097          	auipc	ra,0x0
    80207f72:	a08080e7          	jalr	-1528(ra) # 80207976 <eunlock>
    return ep;
    80207f76:	79a2                	ld	s3,40(sp)
    80207f78:	6ae2                	ld	s5,24(sp)
    80207f7a:	b7a9                	j	80207ec4 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80207f7c:	1004c783          	lbu	a5,256(s1)
    80207f80:	0107e793          	ori	a5,a5,16
    80207f84:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207f88:	11494503          	lbu	a0,276(s2)
    80207f8c:	fffff097          	auipc	ra,0xfffff
    80207f90:	868080e7          	jalr	-1944(ra) # 802067f4 <alloc_clus>
    80207f94:	2501                	sext.w	a0,a0
    80207f96:	10a4a223          	sw	a0,260(s1)
    80207f9a:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80207f9e:	4601                	li	a2,0
    80207fa0:	85a6                	mv	a1,s1
    80207fa2:	8526                	mv	a0,s1
    80207fa4:	fffff097          	auipc	ra,0xfffff
    80207fa8:	364080e7          	jalr	868(ra) # 80207308 <emake>
        emake(ep, dp, 32);
    80207fac:	02000613          	li	a2,32
    80207fb0:	85ca                	mv	a1,s2
    80207fb2:	8526                	mv	a0,s1
    80207fb4:	fffff097          	auipc	ra,0xfffff
    80207fb8:	354080e7          	jalr	852(ra) # 80207308 <emake>
    80207fbc:	bf71                	j	80207f58 <ealloc+0xe6>
        return NULL;
    80207fbe:	84aa                	mv	s1,a0
    80207fc0:	79a2                	ld	s3,40(sp)
    80207fc2:	b709                	j	80207ec4 <ealloc+0x52>

0000000080207fc4 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80207fc4:	715d                	addi	sp,sp,-80
    80207fc6:	e486                	sd	ra,72(sp)
    80207fc8:	e0a2                	sd	s0,64(sp)
    80207fca:	fc26                	sd	s1,56(sp)
    80207fcc:	f44e                	sd	s3,40(sp)
    80207fce:	ec56                	sd	s5,24(sp)
    80207fd0:	e85a                	sd	s6,16(sp)
    80207fd2:	0880                	addi	s0,sp,80
    80207fd4:	84aa                	mv	s1,a0
    80207fd6:	8b2e                	mv	s6,a1
    80207fd8:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80207fda:	00054783          	lbu	a5,0(a0)
    80207fde:	02f00713          	li	a4,47
    80207fe2:	02e78a63          	beq	a5,a4,80208016 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80207fe6:	4981                	li	s3,0
    } else if (*path != '\0') {
    80207fe8:	c7a5                	beqz	a5,80208050 <lookup_path+0x8c>
    80207fea:	f84a                	sd	s2,48(sp)
    80207fec:	f052                	sd	s4,32(sp)
    80207fee:	e45e                	sd	s7,8(sp)
    80207ff0:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80207ff2:	ffffa097          	auipc	ra,0xffffa
    80207ff6:	c2a080e7          	jalr	-982(ra) # 80201c1c <myproc>
    80207ffa:	15853503          	ld	a0,344(a0)
    80207ffe:	fffff097          	auipc	ra,0xfffff
    80208002:	6e4080e7          	jalr	1764(ra) # 802076e2 <edup>
    80208006:	89aa                	mv	s3,a0
    while (*path == '/') {
    80208008:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    8020800c:	0ff00b93          	li	s7,255
    80208010:	0ff00c13          	li	s8,255
    80208014:	a8f5                	j	80208110 <lookup_path+0x14c>
    80208016:	f84a                	sd	s2,48(sp)
    80208018:	f052                	sd	s4,32(sp)
    8020801a:	e45e                	sd	s7,8(sp)
    8020801c:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    8020801e:	00026517          	auipc	a0,0x26
    80208022:	a3250513          	addi	a0,a0,-1486 # 8022da50 <root>
    80208026:	fffff097          	auipc	ra,0xfffff
    8020802a:	6bc080e7          	jalr	1724(ra) # 802076e2 <edup>
    8020802e:	89aa                	mv	s3,a0
    80208030:	bfe1                	j	80208008 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80208032:	854e                	mv	a0,s3
    80208034:	00000097          	auipc	ra,0x0
    80208038:	942080e7          	jalr	-1726(ra) # 80207976 <eunlock>
            eput(entry);
    8020803c:	854e                	mv	a0,s3
    8020803e:	00000097          	auipc	ra,0x0
    80208042:	986080e7          	jalr	-1658(ra) # 802079c4 <eput>
            return NULL;
    80208046:	4981                	li	s3,0
    80208048:	7942                	ld	s2,48(sp)
    8020804a:	7a02                	ld	s4,32(sp)
    8020804c:	6ba2                	ld	s7,8(sp)
    8020804e:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80208050:	854e                	mv	a0,s3
    80208052:	60a6                	ld	ra,72(sp)
    80208054:	6406                	ld	s0,64(sp)
    80208056:	74e2                	ld	s1,56(sp)
    80208058:	79a2                	ld	s3,40(sp)
    8020805a:	6ae2                	ld	s5,24(sp)
    8020805c:	6b42                	ld	s6,16(sp)
    8020805e:	6161                	addi	sp,sp,80
    80208060:	8082                	ret
            eunlock(entry);
    80208062:	854e                	mv	a0,s3
    80208064:	00000097          	auipc	ra,0x0
    80208068:	912080e7          	jalr	-1774(ra) # 80207976 <eunlock>
            return entry;
    8020806c:	7942                	ld	s2,48(sp)
    8020806e:	7a02                	ld	s4,32(sp)
    80208070:	6ba2                	ld	s7,8(sp)
    80208072:	6c02                	ld	s8,0(sp)
    80208074:	bff1                	j	80208050 <lookup_path+0x8c>
            eunlock(entry);
    80208076:	854e                	mv	a0,s3
    80208078:	00000097          	auipc	ra,0x0
    8020807c:	8fe080e7          	jalr	-1794(ra) # 80207976 <eunlock>
            eput(entry);
    80208080:	854e                	mv	a0,s3
    80208082:	00000097          	auipc	ra,0x0
    80208086:	942080e7          	jalr	-1726(ra) # 802079c4 <eput>
            return NULL;
    8020808a:	89d2                	mv	s3,s4
    8020808c:	7942                	ld	s2,48(sp)
    8020808e:	7a02                	ld	s4,32(sp)
    80208090:	6ba2                	ld	s7,8(sp)
    80208092:	6c02                	ld	s8,0(sp)
    80208094:	bf75                	j	80208050 <lookup_path+0x8c>
    int len = path - s;
    80208096:	40b487b3          	sub	a5,s1,a1
    8020809a:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    8020809c:	2781                	sext.w	a5,a5
    8020809e:	00fbd363          	bge	s7,a5,802080a4 <lookup_path+0xe0>
    802080a2:	8662                	mv	a2,s8
    802080a4:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    802080a8:	97d6                	add	a5,a5,s5
    802080aa:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    802080ae:	2601                	sext.w	a2,a2
    802080b0:	8556                	mv	a0,s5
    802080b2:	ffff8097          	auipc	ra,0xffff8
    802080b6:	734080e7          	jalr	1844(ra) # 802007e6 <memmove>
    while (*path == '/') {
    802080ba:	0004c783          	lbu	a5,0(s1)
    802080be:	01279763          	bne	a5,s2,802080cc <lookup_path+0x108>
        path++;
    802080c2:	0485                	addi	s1,s1,1
    while (*path == '/') {
    802080c4:	0004c783          	lbu	a5,0(s1)
    802080c8:	ff278de3          	beq	a5,s2,802080c2 <lookup_path+0xfe>
        elock(entry);
    802080cc:	854e                	mv	a0,s3
    802080ce:	00000097          	auipc	ra,0x0
    802080d2:	872080e7          	jalr	-1934(ra) # 80207940 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    802080d6:	1009c783          	lbu	a5,256(s3)
    802080da:	8bc1                	andi	a5,a5,16
    802080dc:	dbb9                	beqz	a5,80208032 <lookup_path+0x6e>
        if (parent && *path == '\0') {
    802080de:	000b0563          	beqz	s6,802080e8 <lookup_path+0x124>
    802080e2:	0004c783          	lbu	a5,0(s1)
    802080e6:	dfb5                	beqz	a5,80208062 <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    802080e8:	4601                	li	a2,0
    802080ea:	85d6                	mv	a1,s5
    802080ec:	854e                	mv	a0,s3
    802080ee:	00000097          	auipc	ra,0x0
    802080f2:	c1a080e7          	jalr	-998(ra) # 80207d08 <dirlookup>
    802080f6:	8a2a                	mv	s4,a0
    802080f8:	dd3d                	beqz	a0,80208076 <lookup_path+0xb2>
        eunlock(entry);
    802080fa:	854e                	mv	a0,s3
    802080fc:	00000097          	auipc	ra,0x0
    80208100:	87a080e7          	jalr	-1926(ra) # 80207976 <eunlock>
        eput(entry);
    80208104:	854e                	mv	a0,s3
    80208106:	00000097          	auipc	ra,0x0
    8020810a:	8be080e7          	jalr	-1858(ra) # 802079c4 <eput>
        entry = next;
    8020810e:	89d2                	mv	s3,s4
    while (*path == '/') {
    80208110:	0004c783          	lbu	a5,0(s1)
    80208114:	05279463          	bne	a5,s2,8020815c <lookup_path+0x198>
        path++;
    80208118:	0485                	addi	s1,s1,1
    while (*path == '/') {
    8020811a:	0004c783          	lbu	a5,0(s1)
    8020811e:	ff278de3          	beq	a5,s2,80208118 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80208122:	cb99                	beqz	a5,80208138 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80208124:	85a6                	mv	a1,s1
    80208126:	f72788e3          	beq	a5,s2,80208096 <lookup_path+0xd2>
    8020812a:	d7b5                	beqz	a5,80208096 <lookup_path+0xd2>
        path++;
    8020812c:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    8020812e:	0004c783          	lbu	a5,0(s1)
    80208132:	ff279ce3          	bne	a5,s2,8020812a <lookup_path+0x166>
    80208136:	b785                	j	80208096 <lookup_path+0xd2>
    if (parent) {
    80208138:	000b1763          	bnez	s6,80208146 <lookup_path+0x182>
    8020813c:	7942                	ld	s2,48(sp)
    8020813e:	7a02                	ld	s4,32(sp)
    80208140:	6ba2                	ld	s7,8(sp)
    80208142:	6c02                	ld	s8,0(sp)
    80208144:	b731                	j	80208050 <lookup_path+0x8c>
        eput(entry);
    80208146:	854e                	mv	a0,s3
    80208148:	00000097          	auipc	ra,0x0
    8020814c:	87c080e7          	jalr	-1924(ra) # 802079c4 <eput>
        return NULL;
    80208150:	4981                	li	s3,0
    80208152:	7942                	ld	s2,48(sp)
    80208154:	7a02                	ld	s4,32(sp)
    80208156:	6ba2                	ld	s7,8(sp)
    80208158:	6c02                	ld	s8,0(sp)
    8020815a:	bddd                	j	80208050 <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    8020815c:	dff1                	beqz	a5,80208138 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    8020815e:	0004c783          	lbu	a5,0(s1)
    80208162:	85a6                	mv	a1,s1
    80208164:	b7d9                	j	8020812a <lookup_path+0x166>

0000000080208166 <ename>:

struct dirent *ename(char *path)
{
    80208166:	716d                	addi	sp,sp,-272
    80208168:	e606                	sd	ra,264(sp)
    8020816a:	e222                	sd	s0,256(sp)
    8020816c:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    8020816e:	ef040613          	addi	a2,s0,-272
    80208172:	4581                	li	a1,0
    80208174:	00000097          	auipc	ra,0x0
    80208178:	e50080e7          	jalr	-432(ra) # 80207fc4 <lookup_path>
}
    8020817c:	60b2                	ld	ra,264(sp)
    8020817e:	6412                	ld	s0,256(sp)
    80208180:	6151                	addi	sp,sp,272
    80208182:	8082                	ret

0000000080208184 <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80208184:	1141                	addi	sp,sp,-16
    80208186:	e406                	sd	ra,8(sp)
    80208188:	e022                	sd	s0,0(sp)
    8020818a:	0800                	addi	s0,sp,16
    8020818c:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    8020818e:	4585                	li	a1,1
    80208190:	00000097          	auipc	ra,0x0
    80208194:	e34080e7          	jalr	-460(ra) # 80207fc4 <lookup_path>
}
    80208198:	60a2                	ld	ra,8(sp)
    8020819a:	6402                	ld	s0,0(sp)
    8020819c:	0141                	addi	sp,sp,16
    8020819e:	8082                	ret

00000000802081a0 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    802081a0:	1141                	addi	sp,sp,-16
    802081a2:	e422                	sd	s0,8(sp)
    802081a4:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    802081a6:	00fc37b7          	lui	a5,0xfc3
    802081aa:	07ba                	slli	a5,a5,0xe
    802081ac:	4705                	li	a4,1
    802081ae:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    802081b0:	00fc37b7          	lui	a5,0xfc3
    802081b4:	07ba                	slli	a5,a5,0xe
    802081b6:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    802081b8:	6422                	ld	s0,8(sp)
    802081ba:	0141                	addi	sp,sp,16
    802081bc:	8082                	ret

00000000802081be <plicinithart>:

void
plicinithart(void)
{
    802081be:	1141                	addi	sp,sp,-16
    802081c0:	e406                	sd	ra,8(sp)
    802081c2:	e022                	sd	s0,0(sp)
    802081c4:	0800                	addi	s0,sp,16
  int hart = cpuid();
    802081c6:	ffffa097          	auipc	ra,0xffffa
    802081ca:	a2a080e7          	jalr	-1494(ra) # 80201bf0 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    802081ce:	0085171b          	slliw	a4,a0,0x8
    802081d2:	01f867b7          	lui	a5,0x1f86
    802081d6:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    802081d8:	07b6                	slli	a5,a5,0xd
    802081da:	97ba                	add	a5,a5,a4
    802081dc:	40200713          	li	a4,1026
    802081e0:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    802081e4:	00d5151b          	slliw	a0,a0,0xd
    802081e8:	03f0c7b7          	lui	a5,0x3f0c
    802081ec:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802081f0:	07b2                	slli	a5,a5,0xc
    802081f2:	97aa                	add	a5,a5,a0
    802081f4:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    802081f8:	60a2                	ld	ra,8(sp)
    802081fa:	6402                	ld	s0,0(sp)
    802081fc:	0141                	addi	sp,sp,16
    802081fe:	8082                	ret

0000000080208200 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80208200:	1141                	addi	sp,sp,-16
    80208202:	e406                	sd	ra,8(sp)
    80208204:	e022                	sd	s0,0(sp)
    80208206:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80208208:	ffffa097          	auipc	ra,0xffffa
    8020820c:	9e8080e7          	jalr	-1560(ra) # 80201bf0 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80208210:	00d5151b          	slliw	a0,a0,0xd
    80208214:	03f0c7b7          	lui	a5,0x3f0c
    80208218:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    8020821c:	07b2                	slli	a5,a5,0xc
    8020821e:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80208220:	43c8                	lw	a0,4(a5)
    80208222:	60a2                	ld	ra,8(sp)
    80208224:	6402                	ld	s0,0(sp)
    80208226:	0141                	addi	sp,sp,16
    80208228:	8082                	ret

000000008020822a <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    8020822a:	1101                	addi	sp,sp,-32
    8020822c:	ec06                	sd	ra,24(sp)
    8020822e:	e822                	sd	s0,16(sp)
    80208230:	e426                	sd	s1,8(sp)
    80208232:	1000                	addi	s0,sp,32
    80208234:	84aa                	mv	s1,a0
  int hart = cpuid();
    80208236:	ffffa097          	auipc	ra,0xffffa
    8020823a:	9ba080e7          	jalr	-1606(ra) # 80201bf0 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    8020823e:	00d5151b          	slliw	a0,a0,0xd
    80208242:	03f0c7b7          	lui	a5,0x3f0c
    80208246:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    8020824a:	07b2                	slli	a5,a5,0xc
    8020824c:	97aa                	add	a5,a5,a0
    8020824e:	c3c4                	sw	s1,4(a5)
  #endif
}
    80208250:	60e2                	ld	ra,24(sp)
    80208252:	6442                	ld	s0,16(sp)
    80208254:	64a2                	ld	s1,8(sp)
    80208256:	6105                	addi	sp,sp,32
    80208258:	8082                	ret

000000008020825a <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    8020825a:	715d                	addi	sp,sp,-80
    8020825c:	e486                	sd	ra,72(sp)
    8020825e:	e0a2                	sd	s0,64(sp)
    80208260:	fc26                	sd	s1,56(sp)
    80208262:	f84a                	sd	s2,48(sp)
    80208264:	f44e                	sd	s3,40(sp)
    80208266:	f052                	sd	s4,32(sp)
    80208268:	0880                	addi	s0,sp,80
    8020826a:	8a2a                	mv	s4,a0
    8020826c:	84ae                	mv	s1,a1
    8020826e:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80208270:	0002a517          	auipc	a0,0x2a
    80208274:	fb050513          	addi	a0,a0,-80 # 80232220 <cons>
    80208278:	ffff8097          	auipc	ra,0xffff8
    8020827c:	476080e7          	jalr	1142(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80208280:	05305263          	blez	s3,802082c4 <consolewrite+0x6a>
    80208284:	ec56                	sd	s5,24(sp)
    80208286:	e85a                	sd	s6,16(sp)
    80208288:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    8020828a:	fbf40b13          	addi	s6,s0,-65
    8020828e:	5afd                	li	s5,-1
    80208290:	4685                	li	a3,1
    80208292:	8626                	mv	a2,s1
    80208294:	85d2                	mv	a1,s4
    80208296:	855a                	mv	a0,s6
    80208298:	ffffa097          	auipc	ra,0xffffa
    8020829c:	588080e7          	jalr	1416(ra) # 80202820 <either_copyin>
    802082a0:	03550463          	beq	a0,s5,802082c8 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    802082a4:	fbf44503          	lbu	a0,-65(s0)
    802082a8:	4581                	li	a1,0
    802082aa:	4601                	li	a2,0
    802082ac:	4681                	li	a3,0
    802082ae:	4885                	li	a7,1
    802082b0:	00000073          	ecall
  for(i = 0; i < n; i++){
    802082b4:	2905                	addiw	s2,s2,1
    802082b6:	0485                	addi	s1,s1,1
    802082b8:	fd299ce3          	bne	s3,s2,80208290 <consolewrite+0x36>
    802082bc:	894e                	mv	s2,s3
    802082be:	6ae2                	ld	s5,24(sp)
    802082c0:	6b42                	ld	s6,16(sp)
    802082c2:	a029                	j	802082cc <consolewrite+0x72>
    802082c4:	4901                	li	s2,0
    802082c6:	a019                	j	802082cc <consolewrite+0x72>
    802082c8:	6ae2                	ld	s5,24(sp)
    802082ca:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    802082cc:	0002a517          	auipc	a0,0x2a
    802082d0:	f5450513          	addi	a0,a0,-172 # 80232220 <cons>
    802082d4:	ffff8097          	auipc	ra,0xffff8
    802082d8:	46e080e7          	jalr	1134(ra) # 80200742 <release>

  return i;
}
    802082dc:	854a                	mv	a0,s2
    802082de:	60a6                	ld	ra,72(sp)
    802082e0:	6406                	ld	s0,64(sp)
    802082e2:	74e2                	ld	s1,56(sp)
    802082e4:	7942                	ld	s2,48(sp)
    802082e6:	79a2                	ld	s3,40(sp)
    802082e8:	7a02                	ld	s4,32(sp)
    802082ea:	6161                	addi	sp,sp,80
    802082ec:	8082                	ret

00000000802082ee <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    802082ee:	711d                	addi	sp,sp,-96
    802082f0:	ec86                	sd	ra,88(sp)
    802082f2:	e8a2                	sd	s0,80(sp)
    802082f4:	e4a6                	sd	s1,72(sp)
    802082f6:	e0ca                	sd	s2,64(sp)
    802082f8:	fc4e                	sd	s3,56(sp)
    802082fa:	f852                	sd	s4,48(sp)
    802082fc:	f456                	sd	s5,40(sp)
    802082fe:	f05a                	sd	s6,32(sp)
    80208300:	1080                	addi	s0,sp,96
    80208302:	8aaa                	mv	s5,a0
    80208304:	8a2e                	mv	s4,a1
    80208306:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80208308:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    8020830c:	0002a517          	auipc	a0,0x2a
    80208310:	f1450513          	addi	a0,a0,-236 # 80232220 <cons>
    80208314:	ffff8097          	auipc	ra,0xffff8
    80208318:	3da080e7          	jalr	986(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    8020831c:	0002a497          	auipc	s1,0x2a
    80208320:	f0448493          	addi	s1,s1,-252 # 80232220 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80208324:	0002a917          	auipc	s2,0x2a
    80208328:	f9490913          	addi	s2,s2,-108 # 802322b8 <cons+0x98>
  while(n > 0){
    8020832c:	0d305463          	blez	s3,802083f4 <consoleread+0x106>
    while(cons.r == cons.w){
    80208330:	0984a783          	lw	a5,152(s1)
    80208334:	09c4a703          	lw	a4,156(s1)
    80208338:	0af71963          	bne	a4,a5,802083ea <consoleread+0xfc>
      if(myproc()->killed){
    8020833c:	ffffa097          	auipc	ra,0xffffa
    80208340:	8e0080e7          	jalr	-1824(ra) # 80201c1c <myproc>
    80208344:	591c                	lw	a5,48(a0)
    80208346:	e7ad                	bnez	a5,802083b0 <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80208348:	85a6                	mv	a1,s1
    8020834a:	854a                	mv	a0,s2
    8020834c:	ffffa097          	auipc	ra,0xffffa
    80208350:	248080e7          	jalr	584(ra) # 80202594 <sleep>
    while(cons.r == cons.w){
    80208354:	0984a783          	lw	a5,152(s1)
    80208358:	09c4a703          	lw	a4,156(s1)
    8020835c:	fef700e3          	beq	a4,a5,8020833c <consoleread+0x4e>
    80208360:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    80208362:	0002a717          	auipc	a4,0x2a
    80208366:	ebe70713          	addi	a4,a4,-322 # 80232220 <cons>
    8020836a:	0017869b          	addiw	a3,a5,1
    8020836e:	08d72c23          	sw	a3,152(a4)
    80208372:	07f7f693          	andi	a3,a5,127
    80208376:	9736                	add	a4,a4,a3
    80208378:	01874703          	lbu	a4,24(a4)
    8020837c:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    80208380:	4691                	li	a3,4
    80208382:	04db8a63          	beq	s7,a3,802083d6 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80208386:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    8020838a:	4685                	li	a3,1
    8020838c:	faf40613          	addi	a2,s0,-81
    80208390:	85d2                	mv	a1,s4
    80208392:	8556                	mv	a0,s5
    80208394:	ffffa097          	auipc	ra,0xffffa
    80208398:	456080e7          	jalr	1110(ra) # 802027ea <either_copyout>
    8020839c:	57fd                	li	a5,-1
    8020839e:	04f50a63          	beq	a0,a5,802083f2 <consoleread+0x104>
      break;

    dst++;
    802083a2:	0a05                	addi	s4,s4,1
    --n;
    802083a4:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    802083a6:	47a9                	li	a5,10
    802083a8:	06fb8163          	beq	s7,a5,8020840a <consoleread+0x11c>
    802083ac:	6be2                	ld	s7,24(sp)
    802083ae:	bfbd                	j	8020832c <consoleread+0x3e>
        release(&cons.lock);
    802083b0:	0002a517          	auipc	a0,0x2a
    802083b4:	e7050513          	addi	a0,a0,-400 # 80232220 <cons>
    802083b8:	ffff8097          	auipc	ra,0xffff8
    802083bc:	38a080e7          	jalr	906(ra) # 80200742 <release>
        return -1;
    802083c0:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    802083c2:	60e6                	ld	ra,88(sp)
    802083c4:	6446                	ld	s0,80(sp)
    802083c6:	64a6                	ld	s1,72(sp)
    802083c8:	6906                	ld	s2,64(sp)
    802083ca:	79e2                	ld	s3,56(sp)
    802083cc:	7a42                	ld	s4,48(sp)
    802083ce:	7aa2                	ld	s5,40(sp)
    802083d0:	7b02                	ld	s6,32(sp)
    802083d2:	6125                	addi	sp,sp,96
    802083d4:	8082                	ret
      if(n < target){
    802083d6:	0009871b          	sext.w	a4,s3
    802083da:	01677a63          	bgeu	a4,s6,802083ee <consoleread+0x100>
        cons.r--;
    802083de:	0002a717          	auipc	a4,0x2a
    802083e2:	ecf72d23          	sw	a5,-294(a4) # 802322b8 <cons+0x98>
    802083e6:	6be2                	ld	s7,24(sp)
    802083e8:	a031                	j	802083f4 <consoleread+0x106>
    802083ea:	ec5e                	sd	s7,24(sp)
    802083ec:	bf9d                	j	80208362 <consoleread+0x74>
    802083ee:	6be2                	ld	s7,24(sp)
    802083f0:	a011                	j	802083f4 <consoleread+0x106>
    802083f2:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    802083f4:	0002a517          	auipc	a0,0x2a
    802083f8:	e2c50513          	addi	a0,a0,-468 # 80232220 <cons>
    802083fc:	ffff8097          	auipc	ra,0xffff8
    80208400:	346080e7          	jalr	838(ra) # 80200742 <release>
  return target - n;
    80208404:	413b053b          	subw	a0,s6,s3
    80208408:	bf6d                	j	802083c2 <consoleread+0xd4>
    8020840a:	6be2                	ld	s7,24(sp)
    8020840c:	b7e5                	j	802083f4 <consoleread+0x106>

000000008020840e <consputc>:
void consputc(int c) {
    8020840e:	1141                	addi	sp,sp,-16
    80208410:	e422                	sd	s0,8(sp)
    80208412:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80208414:	10000793          	li	a5,256
    80208418:	00f50b63          	beq	a0,a5,8020842e <consputc+0x20>
    8020841c:	4581                	li	a1,0
    8020841e:	4601                	li	a2,0
    80208420:	4681                	li	a3,0
    80208422:	4885                	li	a7,1
    80208424:	00000073          	ecall
}
    80208428:	6422                	ld	s0,8(sp)
    8020842a:	0141                	addi	sp,sp,16
    8020842c:	8082                	ret
    8020842e:	4521                	li	a0,8
    80208430:	4581                	li	a1,0
    80208432:	4601                	li	a2,0
    80208434:	4681                	li	a3,0
    80208436:	4885                	li	a7,1
    80208438:	00000073          	ecall
    8020843c:	02000513          	li	a0,32
    80208440:	00000073          	ecall
    80208444:	4521                	li	a0,8
    80208446:	00000073          	ecall
}
    8020844a:	bff9                	j	80208428 <consputc+0x1a>

000000008020844c <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    8020844c:	1101                	addi	sp,sp,-32
    8020844e:	ec06                	sd	ra,24(sp)
    80208450:	e822                	sd	s0,16(sp)
    80208452:	e426                	sd	s1,8(sp)
    80208454:	1000                	addi	s0,sp,32
    80208456:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80208458:	0002a517          	auipc	a0,0x2a
    8020845c:	dc850513          	addi	a0,a0,-568 # 80232220 <cons>
    80208460:	ffff8097          	auipc	ra,0xffff8
    80208464:	28e080e7          	jalr	654(ra) # 802006ee <acquire>

  switch(c){
    80208468:	47d5                	li	a5,21
    8020846a:	0af48563          	beq	s1,a5,80208514 <consoleintr+0xc8>
    8020846e:	0297c963          	blt	a5,s1,802084a0 <consoleintr+0x54>
    80208472:	47a1                	li	a5,8
    80208474:	0ef48c63          	beq	s1,a5,8020856c <consoleintr+0x120>
    80208478:	47c1                	li	a5,16
    8020847a:	10f49f63          	bne	s1,a5,80208598 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    8020847e:	ffffa097          	auipc	ra,0xffffa
    80208482:	3d6080e7          	jalr	982(ra) # 80202854 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80208486:	0002a517          	auipc	a0,0x2a
    8020848a:	d9a50513          	addi	a0,a0,-614 # 80232220 <cons>
    8020848e:	ffff8097          	auipc	ra,0xffff8
    80208492:	2b4080e7          	jalr	692(ra) # 80200742 <release>
}
    80208496:	60e2                	ld	ra,24(sp)
    80208498:	6442                	ld	s0,16(sp)
    8020849a:	64a2                	ld	s1,8(sp)
    8020849c:	6105                	addi	sp,sp,32
    8020849e:	8082                	ret
  switch(c){
    802084a0:	07f00793          	li	a5,127
    802084a4:	0cf48463          	beq	s1,a5,8020856c <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802084a8:	0002a717          	auipc	a4,0x2a
    802084ac:	d7870713          	addi	a4,a4,-648 # 80232220 <cons>
    802084b0:	0a072783          	lw	a5,160(a4)
    802084b4:	09872703          	lw	a4,152(a4)
    802084b8:	9f99                	subw	a5,a5,a4
    802084ba:	07f00713          	li	a4,127
    802084be:	fcf764e3          	bltu	a4,a5,80208486 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    802084c2:	47b5                	li	a5,13
    802084c4:	0cf48d63          	beq	s1,a5,8020859e <consoleintr+0x152>
      consputc(c);
    802084c8:	8526                	mv	a0,s1
    802084ca:	00000097          	auipc	ra,0x0
    802084ce:	f44080e7          	jalr	-188(ra) # 8020840e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802084d2:	0002a797          	auipc	a5,0x2a
    802084d6:	d4e78793          	addi	a5,a5,-690 # 80232220 <cons>
    802084da:	0a07a703          	lw	a4,160(a5)
    802084de:	0017069b          	addiw	a3,a4,1
    802084e2:	0006861b          	sext.w	a2,a3
    802084e6:	0ad7a023          	sw	a3,160(a5)
    802084ea:	07f77713          	andi	a4,a4,127
    802084ee:	97ba                	add	a5,a5,a4
    802084f0:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    802084f4:	47a9                	li	a5,10
    802084f6:	0cf48b63          	beq	s1,a5,802085cc <consoleintr+0x180>
    802084fa:	4791                	li	a5,4
    802084fc:	0cf48863          	beq	s1,a5,802085cc <consoleintr+0x180>
    80208500:	0002a797          	auipc	a5,0x2a
    80208504:	db87a783          	lw	a5,-584(a5) # 802322b8 <cons+0x98>
    80208508:	0807879b          	addiw	a5,a5,128
    8020850c:	f6f61de3          	bne	a2,a5,80208486 <consoleintr+0x3a>
    80208510:	863e                	mv	a2,a5
    80208512:	a86d                	j	802085cc <consoleintr+0x180>
    80208514:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80208516:	0002a717          	auipc	a4,0x2a
    8020851a:	d0a70713          	addi	a4,a4,-758 # 80232220 <cons>
    8020851e:	0a072783          	lw	a5,160(a4)
    80208522:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208526:	0002a497          	auipc	s1,0x2a
    8020852a:	cfa48493          	addi	s1,s1,-774 # 80232220 <cons>
    while(cons.e != cons.w &&
    8020852e:	4929                	li	s2,10
    80208530:	02f70a63          	beq	a4,a5,80208564 <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208534:	37fd                	addiw	a5,a5,-1
    80208536:	07f7f713          	andi	a4,a5,127
    8020853a:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    8020853c:	01874703          	lbu	a4,24(a4)
    80208540:	03270463          	beq	a4,s2,80208568 <consoleintr+0x11c>
      cons.e--;
    80208544:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80208548:	10000513          	li	a0,256
    8020854c:	00000097          	auipc	ra,0x0
    80208550:	ec2080e7          	jalr	-318(ra) # 8020840e <consputc>
    while(cons.e != cons.w &&
    80208554:	0a04a783          	lw	a5,160(s1)
    80208558:	09c4a703          	lw	a4,156(s1)
    8020855c:	fcf71ce3          	bne	a4,a5,80208534 <consoleintr+0xe8>
    80208560:	6902                	ld	s2,0(sp)
    80208562:	b715                	j	80208486 <consoleintr+0x3a>
    80208564:	6902                	ld	s2,0(sp)
    80208566:	b705                	j	80208486 <consoleintr+0x3a>
    80208568:	6902                	ld	s2,0(sp)
    8020856a:	bf31                	j	80208486 <consoleintr+0x3a>
    if(cons.e != cons.w){
    8020856c:	0002a717          	auipc	a4,0x2a
    80208570:	cb470713          	addi	a4,a4,-844 # 80232220 <cons>
    80208574:	0a072783          	lw	a5,160(a4)
    80208578:	09c72703          	lw	a4,156(a4)
    8020857c:	f0f705e3          	beq	a4,a5,80208486 <consoleintr+0x3a>
      cons.e--;
    80208580:	37fd                	addiw	a5,a5,-1
    80208582:	0002a717          	auipc	a4,0x2a
    80208586:	d2f72f23          	sw	a5,-706(a4) # 802322c0 <cons+0xa0>
      consputc(BACKSPACE);
    8020858a:	10000513          	li	a0,256
    8020858e:	00000097          	auipc	ra,0x0
    80208592:	e80080e7          	jalr	-384(ra) # 8020840e <consputc>
    80208596:	bdc5                	j	80208486 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208598:	ee0487e3          	beqz	s1,80208486 <consoleintr+0x3a>
    8020859c:	b731                	j	802084a8 <consoleintr+0x5c>
      consputc(c);
    8020859e:	4529                	li	a0,10
    802085a0:	00000097          	auipc	ra,0x0
    802085a4:	e6e080e7          	jalr	-402(ra) # 8020840e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802085a8:	0002a797          	auipc	a5,0x2a
    802085ac:	c7878793          	addi	a5,a5,-904 # 80232220 <cons>
    802085b0:	0a07a703          	lw	a4,160(a5)
    802085b4:	0017069b          	addiw	a3,a4,1
    802085b8:	0006861b          	sext.w	a2,a3
    802085bc:	0ad7a023          	sw	a3,160(a5)
    802085c0:	07f77713          	andi	a4,a4,127
    802085c4:	97ba                	add	a5,a5,a4
    802085c6:	4729                	li	a4,10
    802085c8:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802085cc:	0002a797          	auipc	a5,0x2a
    802085d0:	cec7a823          	sw	a2,-784(a5) # 802322bc <cons+0x9c>
        wakeup(&cons.r);
    802085d4:	0002a517          	auipc	a0,0x2a
    802085d8:	ce450513          	addi	a0,a0,-796 # 802322b8 <cons+0x98>
    802085dc:	ffffa097          	auipc	ra,0xffffa
    802085e0:	134080e7          	jalr	308(ra) # 80202710 <wakeup>
    802085e4:	b54d                	j	80208486 <consoleintr+0x3a>

00000000802085e6 <consoleinit>:

void
consoleinit(void)
{
    802085e6:	1101                	addi	sp,sp,-32
    802085e8:	ec06                	sd	ra,24(sp)
    802085ea:	e822                	sd	s0,16(sp)
    802085ec:	e426                	sd	s1,8(sp)
    802085ee:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    802085f0:	0002a497          	auipc	s1,0x2a
    802085f4:	c3048493          	addi	s1,s1,-976 # 80232220 <cons>
    802085f8:	00003597          	auipc	a1,0x3
    802085fc:	80058593          	addi	a1,a1,-2048 # 8020adf8 <etext+0xdf8>
    80208600:	8526                	mv	a0,s1
    80208602:	ffff8097          	auipc	ra,0xffff8
    80208606:	0a8080e7          	jalr	168(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    8020860a:	0804ac23          	sw	zero,152(s1)
    8020860e:	0804ae23          	sw	zero,156(s1)
    80208612:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208616:	00009797          	auipc	a5,0x9
    8020861a:	b2a7b783          	ld	a5,-1238(a5) # 80211140 <_GLOBAL_OFFSET_TABLE_+0x58>
    8020861e:	00000717          	auipc	a4,0x0
    80208622:	cd070713          	addi	a4,a4,-816 # 802082ee <consoleread>
    80208626:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80208628:	00000717          	auipc	a4,0x0
    8020862c:	c3270713          	addi	a4,a4,-974 # 8020825a <consolewrite>
    80208630:	ef98                	sd	a4,24(a5)
}
    80208632:	60e2                	ld	ra,24(sp)
    80208634:	6442                	ld	s0,16(sp)
    80208636:	64a2                	ld	s1,8(sp)
    80208638:	6105                	addi	sp,sp,32
    8020863a:	8082                	ret

000000008020863c <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    8020863c:	1141                	addi	sp,sp,-16
    8020863e:	e406                	sd	ra,8(sp)
    80208640:	e022                	sd	s0,0(sp)
    80208642:	0800                	addi	s0,sp,16
  if(i >= NUM)
    80208644:	479d                	li	a5,7
    80208646:	04a7cb63          	blt	a5,a0,8020869c <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    8020864a:	0002b717          	auipc	a4,0x2b
    8020864e:	9b670713          	addi	a4,a4,-1610 # 80233000 <disk>
    80208652:	972a                	add	a4,a4,a0
    80208654:	6789                	lui	a5,0x2
    80208656:	97ba                	add	a5,a5,a4
    80208658:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    8020865c:	eba1                	bnez	a5,802086ac <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    8020865e:	00451713          	slli	a4,a0,0x4
    80208662:	0002d797          	auipc	a5,0x2d
    80208666:	99e7b783          	ld	a5,-1634(a5) # 80235000 <disk+0x2000>
    8020866a:	97ba                	add	a5,a5,a4
    8020866c:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    80208670:	0002b717          	auipc	a4,0x2b
    80208674:	99070713          	addi	a4,a4,-1648 # 80233000 <disk>
    80208678:	972a                	add	a4,a4,a0
    8020867a:	6789                	lui	a5,0x2
    8020867c:	97ba                	add	a5,a5,a4
    8020867e:	4705                	li	a4,1
    80208680:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    80208684:	0002d517          	auipc	a0,0x2d
    80208688:	99450513          	addi	a0,a0,-1644 # 80235018 <disk+0x2018>
    8020868c:	ffffa097          	auipc	ra,0xffffa
    80208690:	084080e7          	jalr	132(ra) # 80202710 <wakeup>
}
    80208694:	60a2                	ld	ra,8(sp)
    80208696:	6402                	ld	s0,0(sp)
    80208698:	0141                	addi	sp,sp,16
    8020869a:	8082                	ret
    panic("virtio_disk_intr 1");
    8020869c:	00002517          	auipc	a0,0x2
    802086a0:	76450513          	addi	a0,a0,1892 # 8020ae00 <etext+0xe00>
    802086a4:	ffff8097          	auipc	ra,0xffff8
    802086a8:	aa0080e7          	jalr	-1376(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    802086ac:	00002517          	auipc	a0,0x2
    802086b0:	76c50513          	addi	a0,a0,1900 # 8020ae18 <etext+0xe18>
    802086b4:	ffff8097          	auipc	ra,0xffff8
    802086b8:	a90080e7          	jalr	-1392(ra) # 80200144 <panic>

00000000802086bc <virtio_disk_init>:
{
    802086bc:	1141                	addi	sp,sp,-16
    802086be:	e406                	sd	ra,8(sp)
    802086c0:	e022                	sd	s0,0(sp)
    802086c2:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802086c4:	00002597          	auipc	a1,0x2
    802086c8:	76c58593          	addi	a1,a1,1900 # 8020ae30 <etext+0xe30>
    802086cc:	0002d517          	auipc	a0,0x2d
    802086d0:	9dc50513          	addi	a0,a0,-1572 # 802350a8 <disk+0x20a8>
    802086d4:	ffff8097          	auipc	ra,0xffff8
    802086d8:	fd6080e7          	jalr	-42(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802086dc:	03f107b7          	lui	a5,0x3f10
    802086e0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802086e2:	07b2                	slli	a5,a5,0xc
    802086e4:	4398                	lw	a4,0(a5)
    802086e6:	2701                	sext.w	a4,a4
    802086e8:	747277b7          	lui	a5,0x74727
    802086ec:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    802086f0:	12f71563          	bne	a4,a5,8020881a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802086f4:	03f107b7          	lui	a5,0x3f10
    802086f8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802086fa:	07b2                	slli	a5,a5,0xc
    802086fc:	0791                	addi	a5,a5,4
    802086fe:	439c                	lw	a5,0(a5)
    80208700:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80208702:	4705                	li	a4,1
    80208704:	10e79b63          	bne	a5,a4,8020881a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208708:	03f107b7          	lui	a5,0x3f10
    8020870c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020870e:	07b2                	slli	a5,a5,0xc
    80208710:	07a1                	addi	a5,a5,8
    80208712:	439c                	lw	a5,0(a5)
    80208714:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208716:	4709                	li	a4,2
    80208718:	10e79163          	bne	a5,a4,8020881a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    8020871c:	03f107b7          	lui	a5,0x3f10
    80208720:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208722:	07b2                	slli	a5,a5,0xc
    80208724:	47d8                	lw	a4,12(a5)
    80208726:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208728:	554d47b7          	lui	a5,0x554d4
    8020872c:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    80208730:	0ef71563          	bne	a4,a5,8020881a <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    80208734:	03f107b7          	lui	a5,0x3f10
    80208738:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020873a:	07b2                	slli	a5,a5,0xc
    8020873c:	4705                	li	a4,1
    8020873e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208740:	470d                	li	a4,3
    80208742:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80208744:	03f10737          	lui	a4,0x3f10
    80208748:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    8020874a:	0732                	slli	a4,a4,0xc
    8020874c:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    8020874e:	c7ffe737          	lui	a4,0xc7ffe
    80208752:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc875f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80208756:	8ef9                	and	a3,a3,a4
    80208758:	03f10737          	lui	a4,0x3f10
    8020875c:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    8020875e:	0732                	slli	a4,a4,0xc
    80208760:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208762:	472d                	li	a4,11
    80208764:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80208766:	473d                	li	a4,15
    80208768:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    8020876a:	03f107b7          	lui	a5,0x3f10
    8020876e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208770:	07b2                	slli	a5,a5,0xc
    80208772:	6705                	lui	a4,0x1
    80208774:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80208776:	03f107b7          	lui	a5,0x3f10
    8020877a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020877c:	07b2                	slli	a5,a5,0xc
    8020877e:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    80208782:	03f107b7          	lui	a5,0x3f10
    80208786:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208788:	07b2                	slli	a5,a5,0xc
    8020878a:	03478793          	addi	a5,a5,52
    8020878e:	439c                	lw	a5,0(a5)
    80208790:	2781                	sext.w	a5,a5
  if(max == 0)
    80208792:	cfc1                	beqz	a5,8020882a <virtio_disk_init+0x16e>
  if(max < NUM)
    80208794:	471d                	li	a4,7
    80208796:	0af77263          	bgeu	a4,a5,8020883a <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    8020879a:	03f107b7          	lui	a5,0x3f10
    8020879e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802087a0:	07b2                	slli	a5,a5,0xc
    802087a2:	4721                	li	a4,8
    802087a4:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    802087a6:	6609                	lui	a2,0x2
    802087a8:	4581                	li	a1,0
    802087aa:	0002b517          	auipc	a0,0x2b
    802087ae:	85650513          	addi	a0,a0,-1962 # 80233000 <disk>
    802087b2:	ffff8097          	auipc	ra,0xffff8
    802087b6:	fd8080e7          	jalr	-40(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802087ba:	0002b697          	auipc	a3,0x2b
    802087be:	84668693          	addi	a3,a3,-1978 # 80233000 <disk>
    802087c2:	00c6d713          	srli	a4,a3,0xc
    802087c6:	2701                	sext.w	a4,a4
    802087c8:	03f107b7          	lui	a5,0x3f10
    802087cc:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802087ce:	07b2                	slli	a5,a5,0xc
    802087d0:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    802087d2:	0002d797          	auipc	a5,0x2d
    802087d6:	82e78793          	addi	a5,a5,-2002 # 80235000 <disk+0x2000>
    802087da:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    802087dc:	0002b717          	auipc	a4,0x2b
    802087e0:	8a470713          	addi	a4,a4,-1884 # 80233080 <disk+0x80>
    802087e4:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    802087e6:	0002c717          	auipc	a4,0x2c
    802087ea:	81a70713          	addi	a4,a4,-2022 # 80234000 <disk+0x1000>
    802087ee:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    802087f0:	4705                	li	a4,1
    802087f2:	00e78c23          	sb	a4,24(a5)
    802087f6:	00e78ca3          	sb	a4,25(a5)
    802087fa:	00e78d23          	sb	a4,26(a5)
    802087fe:	00e78da3          	sb	a4,27(a5)
    80208802:	00e78e23          	sb	a4,28(a5)
    80208806:	00e78ea3          	sb	a4,29(a5)
    8020880a:	00e78f23          	sb	a4,30(a5)
    8020880e:	00e78fa3          	sb	a4,31(a5)
}
    80208812:	60a2                	ld	ra,8(sp)
    80208814:	6402                	ld	s0,0(sp)
    80208816:	0141                	addi	sp,sp,16
    80208818:	8082                	ret
    panic("could not find virtio disk");
    8020881a:	00002517          	auipc	a0,0x2
    8020881e:	62650513          	addi	a0,a0,1574 # 8020ae40 <etext+0xe40>
    80208822:	ffff8097          	auipc	ra,0xffff8
    80208826:	922080e7          	jalr	-1758(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    8020882a:	00002517          	auipc	a0,0x2
    8020882e:	63650513          	addi	a0,a0,1590 # 8020ae60 <etext+0xe60>
    80208832:	ffff8097          	auipc	ra,0xffff8
    80208836:	912080e7          	jalr	-1774(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    8020883a:	00002517          	auipc	a0,0x2
    8020883e:	64650513          	addi	a0,a0,1606 # 8020ae80 <etext+0xe80>
    80208842:	ffff8097          	auipc	ra,0xffff8
    80208846:	902080e7          	jalr	-1790(ra) # 80200144 <panic>

000000008020884a <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    8020884a:	7119                	addi	sp,sp,-128
    8020884c:	fc86                	sd	ra,120(sp)
    8020884e:	f8a2                	sd	s0,112(sp)
    80208850:	f4a6                	sd	s1,104(sp)
    80208852:	f0ca                	sd	s2,96(sp)
    80208854:	ecce                	sd	s3,88(sp)
    80208856:	e8d2                	sd	s4,80(sp)
    80208858:	e4d6                	sd	s5,72(sp)
    8020885a:	e0da                	sd	s6,64(sp)
    8020885c:	fc5e                	sd	s7,56(sp)
    8020885e:	f862                	sd	s8,48(sp)
    80208860:	f466                	sd	s9,40(sp)
    80208862:	0100                	addi	s0,sp,128
    80208864:	8a2a                	mv	s4,a0
    80208866:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80208868:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    8020886c:	0002d517          	auipc	a0,0x2d
    80208870:	83c50513          	addi	a0,a0,-1988 # 802350a8 <disk+0x20a8>
    80208874:	ffff8097          	auipc	ra,0xffff8
    80208878:	e7a080e7          	jalr	-390(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    8020887c:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    8020887e:	44a1                	li	s1,8
      disk.free[i] = 0;
    80208880:	0002ab97          	auipc	s7,0x2a
    80208884:	780b8b93          	addi	s7,s7,1920 # 80233000 <disk>
    80208888:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    8020888a:	4a8d                	li	s5,3
    8020888c:	a88d                	j	802088fe <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    8020888e:	00fb8733          	add	a4,s7,a5
    80208892:	975a                	add	a4,a4,s6
    80208894:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80208898:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    8020889a:	0207c563          	bltz	a5,802088c4 <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    8020889e:	2905                	addiw	s2,s2,1
    802088a0:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    802088a2:	19590f63          	beq	s2,s5,80208a40 <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    802088a6:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    802088a8:	0002c717          	auipc	a4,0x2c
    802088ac:	77070713          	addi	a4,a4,1904 # 80235018 <disk+0x2018>
    802088b0:	87ce                	mv	a5,s3
    if(disk.free[i]){
    802088b2:	00074683          	lbu	a3,0(a4)
    802088b6:	fee1                	bnez	a3,8020888e <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    802088b8:	2785                	addiw	a5,a5,1
    802088ba:	0705                	addi	a4,a4,1
    802088bc:	fe979be3          	bne	a5,s1,802088b2 <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    802088c0:	57fd                	li	a5,-1
    802088c2:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802088c4:	03205163          	blez	s2,802088e6 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802088c8:	f9042503          	lw	a0,-112(s0)
    802088cc:	00000097          	auipc	ra,0x0
    802088d0:	d70080e7          	jalr	-656(ra) # 8020863c <free_desc>
      for(int j = 0; j < i; j++)
    802088d4:	4785                	li	a5,1
    802088d6:	0127d863          	bge	a5,s2,802088e6 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802088da:	f9442503          	lw	a0,-108(s0)
    802088de:	00000097          	auipc	ra,0x0
    802088e2:	d5e080e7          	jalr	-674(ra) # 8020863c <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802088e6:	0002c597          	auipc	a1,0x2c
    802088ea:	7c258593          	addi	a1,a1,1986 # 802350a8 <disk+0x20a8>
    802088ee:	0002c517          	auipc	a0,0x2c
    802088f2:	72a50513          	addi	a0,a0,1834 # 80235018 <disk+0x2018>
    802088f6:	ffffa097          	auipc	ra,0xffffa
    802088fa:	c9e080e7          	jalr	-866(ra) # 80202594 <sleep>
  for(int i = 0; i < 3; i++){
    802088fe:	f9040613          	addi	a2,s0,-112
    80208902:	894e                	mv	s2,s3
    80208904:	b74d                	j	802088a6 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80208906:	0002c717          	auipc	a4,0x2c
    8020890a:	6fa73703          	ld	a4,1786(a4) # 80235000 <disk+0x2000>
    8020890e:	973e                	add	a4,a4,a5
    80208910:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80208914:	0002a517          	auipc	a0,0x2a
    80208918:	6ec50513          	addi	a0,a0,1772 # 80233000 <disk>
    8020891c:	0002c717          	auipc	a4,0x2c
    80208920:	6e470713          	addi	a4,a4,1764 # 80235000 <disk+0x2000>
    80208924:	6314                	ld	a3,0(a4)
    80208926:	96be                	add	a3,a3,a5
    80208928:	00c6d603          	lhu	a2,12(a3)
    8020892c:	00166613          	ori	a2,a2,1
    80208930:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    80208934:	f9842683          	lw	a3,-104(s0)
    80208938:	6310                	ld	a2,0(a4)
    8020893a:	97b2                	add	a5,a5,a2
    8020893c:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    80208940:	20048613          	addi	a2,s1,512
    80208944:	0612                	slli	a2,a2,0x4
    80208946:	962a                	add	a2,a2,a0
    80208948:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    8020894c:	00469793          	slli	a5,a3,0x4
    80208950:	630c                	ld	a1,0(a4)
    80208952:	95be                	add	a1,a1,a5
    80208954:	6689                	lui	a3,0x2
    80208956:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    8020895a:	96ce                	add	a3,a3,s3
    8020895c:	96aa                	add	a3,a3,a0
    8020895e:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    80208960:	6314                	ld	a3,0(a4)
    80208962:	96be                	add	a3,a3,a5
    80208964:	4585                	li	a1,1
    80208966:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80208968:	6314                	ld	a3,0(a4)
    8020896a:	96be                	add	a3,a3,a5
    8020896c:	4509                	li	a0,2
    8020896e:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    80208972:	6314                	ld	a3,0(a4)
    80208974:	97b6                	add	a5,a5,a3
    80208976:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    8020897a:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    8020897e:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    80208982:	6714                	ld	a3,8(a4)
    80208984:	0026d783          	lhu	a5,2(a3)
    80208988:	8b9d                	andi	a5,a5,7
    8020898a:	0789                	addi	a5,a5,2
    8020898c:	0786                	slli	a5,a5,0x1
    8020898e:	96be                	add	a3,a3,a5
    80208990:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    80208994:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80208998:	6718                	ld	a4,8(a4)
    8020899a:	00275783          	lhu	a5,2(a4)
    8020899e:	2785                	addiw	a5,a5,1
    802089a0:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    802089a4:	03f107b7          	lui	a5,0x3f10
    802089a8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089aa:	07b2                	slli	a5,a5,0xc
    802089ac:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    802089b0:	004a2783          	lw	a5,4(s4)
    802089b4:	02b79163          	bne	a5,a1,802089d6 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    802089b8:	0002c917          	auipc	s2,0x2c
    802089bc:	6f090913          	addi	s2,s2,1776 # 802350a8 <disk+0x20a8>
  while(b->disk == 1) {
    802089c0:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802089c2:	85ca                	mv	a1,s2
    802089c4:	8552                	mv	a0,s4
    802089c6:	ffffa097          	auipc	ra,0xffffa
    802089ca:	bce080e7          	jalr	-1074(ra) # 80202594 <sleep>
  while(b->disk == 1) {
    802089ce:	004a2783          	lw	a5,4(s4)
    802089d2:	fe9788e3          	beq	a5,s1,802089c2 <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    802089d6:	f9042483          	lw	s1,-112(s0)
    802089da:	20048713          	addi	a4,s1,512
    802089de:	0712                	slli	a4,a4,0x4
    802089e0:	0002a797          	auipc	a5,0x2a
    802089e4:	62078793          	addi	a5,a5,1568 # 80233000 <disk>
    802089e8:	97ba                	add	a5,a5,a4
    802089ea:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802089ee:	0002c917          	auipc	s2,0x2c
    802089f2:	61290913          	addi	s2,s2,1554 # 80235000 <disk+0x2000>
    802089f6:	a019                	j	802089fc <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    802089f8:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802089fc:	8526                	mv	a0,s1
    802089fe:	00000097          	auipc	ra,0x0
    80208a02:	c3e080e7          	jalr	-962(ra) # 8020863c <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208a06:	0492                	slli	s1,s1,0x4
    80208a08:	00093783          	ld	a5,0(s2)
    80208a0c:	97a6                	add	a5,a5,s1
    80208a0e:	00c7d703          	lhu	a4,12(a5)
    80208a12:	8b05                	andi	a4,a4,1
    80208a14:	f375                	bnez	a4,802089f8 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80208a16:	0002c517          	auipc	a0,0x2c
    80208a1a:	69250513          	addi	a0,a0,1682 # 802350a8 <disk+0x20a8>
    80208a1e:	ffff8097          	auipc	ra,0xffff8
    80208a22:	d24080e7          	jalr	-732(ra) # 80200742 <release>
}
    80208a26:	70e6                	ld	ra,120(sp)
    80208a28:	7446                	ld	s0,112(sp)
    80208a2a:	74a6                	ld	s1,104(sp)
    80208a2c:	7906                	ld	s2,96(sp)
    80208a2e:	69e6                	ld	s3,88(sp)
    80208a30:	6a46                	ld	s4,80(sp)
    80208a32:	6aa6                	ld	s5,72(sp)
    80208a34:	6b06                	ld	s6,64(sp)
    80208a36:	7be2                	ld	s7,56(sp)
    80208a38:	7c42                	ld	s8,48(sp)
    80208a3a:	7ca2                	ld	s9,40(sp)
    80208a3c:	6109                	addi	sp,sp,128
    80208a3e:	8082                	ret
  if(write)
    80208a40:	018037b3          	snez	a5,s8
    80208a44:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80208a48:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80208a4c:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    80208a50:	ffff9097          	auipc	ra,0xffff9
    80208a54:	1cc080e7          	jalr	460(ra) # 80201c1c <myproc>
    80208a58:	f9042483          	lw	s1,-112(s0)
    80208a5c:	00449993          	slli	s3,s1,0x4
    80208a60:	0002c917          	auipc	s2,0x2c
    80208a64:	5a090913          	addi	s2,s2,1440 # 80235000 <disk+0x2000>
    80208a68:	00093a83          	ld	s5,0(s2)
    80208a6c:	9ace                	add	s5,s5,s3
    80208a6e:	f8040593          	addi	a1,s0,-128
    80208a72:	6d28                	ld	a0,88(a0)
    80208a74:	ffff8097          	auipc	ra,0xffff8
    80208a78:	19c080e7          	jalr	412(ra) # 80200c10 <kwalkaddr>
    80208a7c:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    80208a80:	00093783          	ld	a5,0(s2)
    80208a84:	97ce                	add	a5,a5,s3
    80208a86:	4741                	li	a4,16
    80208a88:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80208a8a:	00093783          	ld	a5,0(s2)
    80208a8e:	97ce                	add	a5,a5,s3
    80208a90:	4705                	li	a4,1
    80208a92:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80208a96:	f9442783          	lw	a5,-108(s0)
    80208a9a:	00093703          	ld	a4,0(s2)
    80208a9e:	974e                	add	a4,a4,s3
    80208aa0:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    80208aa4:	0792                	slli	a5,a5,0x4
    80208aa6:	00093703          	ld	a4,0(s2)
    80208aaa:	973e                	add	a4,a4,a5
    80208aac:	058a0693          	addi	a3,s4,88
    80208ab0:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    80208ab2:	00093703          	ld	a4,0(s2)
    80208ab6:	973e                	add	a4,a4,a5
    80208ab8:	20000693          	li	a3,512
    80208abc:	c714                	sw	a3,8(a4)
  if(write)
    80208abe:	e40c14e3          	bnez	s8,80208906 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    80208ac2:	0002c717          	auipc	a4,0x2c
    80208ac6:	53e73703          	ld	a4,1342(a4) # 80235000 <disk+0x2000>
    80208aca:	973e                	add	a4,a4,a5
    80208acc:	4689                	li	a3,2
    80208ace:	00d71623          	sh	a3,12(a4)
    80208ad2:	b589                	j	80208914 <virtio_disk_rw+0xca>

0000000080208ad4 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80208ad4:	1101                	addi	sp,sp,-32
    80208ad6:	ec06                	sd	ra,24(sp)
    80208ad8:	e822                	sd	s0,16(sp)
    80208ada:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80208adc:	0002c517          	auipc	a0,0x2c
    80208ae0:	5cc50513          	addi	a0,a0,1484 # 802350a8 <disk+0x20a8>
    80208ae4:	ffff8097          	auipc	ra,0xffff8
    80208ae8:	c0a080e7          	jalr	-1014(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208aec:	0002c717          	auipc	a4,0x2c
    80208af0:	51470713          	addi	a4,a4,1300 # 80235000 <disk+0x2000>
    80208af4:	02075783          	lhu	a5,32(a4)
    80208af8:	6b18                	ld	a4,16(a4)
    80208afa:	00275683          	lhu	a3,2(a4)
    80208afe:	8ebd                	xor	a3,a3,a5
    80208b00:	8a9d                	andi	a3,a3,7
    80208b02:	ceb9                	beqz	a3,80208b60 <virtio_disk_intr+0x8c>
    80208b04:	e426                	sd	s1,8(sp)
    80208b06:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80208b08:	0002a917          	auipc	s2,0x2a
    80208b0c:	4f890913          	addi	s2,s2,1272 # 80233000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208b10:	0002c497          	auipc	s1,0x2c
    80208b14:	4f048493          	addi	s1,s1,1264 # 80235000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80208b18:	078e                	slli	a5,a5,0x3
    80208b1a:	973e                	add	a4,a4,a5
    80208b1c:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80208b1e:	20078713          	addi	a4,a5,512
    80208b22:	0712                	slli	a4,a4,0x4
    80208b24:	974a                	add	a4,a4,s2
    80208b26:	03074703          	lbu	a4,48(a4)
    80208b2a:	e335                	bnez	a4,80208b8e <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80208b2c:	20078793          	addi	a5,a5,512
    80208b30:	0792                	slli	a5,a5,0x4
    80208b32:	97ca                	add	a5,a5,s2
    80208b34:	7798                	ld	a4,40(a5)
    80208b36:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80208b3a:	7788                	ld	a0,40(a5)
    80208b3c:	ffffa097          	auipc	ra,0xffffa
    80208b40:	bd4080e7          	jalr	-1068(ra) # 80202710 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208b44:	0204d783          	lhu	a5,32(s1)
    80208b48:	2785                	addiw	a5,a5,1
    80208b4a:	8b9d                	andi	a5,a5,7
    80208b4c:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208b50:	6898                	ld	a4,16(s1)
    80208b52:	00275683          	lhu	a3,2(a4)
    80208b56:	8a9d                	andi	a3,a3,7
    80208b58:	fcf690e3          	bne	a3,a5,80208b18 <virtio_disk_intr+0x44>
    80208b5c:	64a2                	ld	s1,8(sp)
    80208b5e:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80208b60:	03f107b7          	lui	a5,0x3f10
    80208b64:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208b66:	07b2                	slli	a5,a5,0xc
    80208b68:	53b8                	lw	a4,96(a5)
    80208b6a:	8b0d                	andi	a4,a4,3
    80208b6c:	03f107b7          	lui	a5,0x3f10
    80208b70:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208b72:	07b2                	slli	a5,a5,0xc
    80208b74:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80208b76:	0002c517          	auipc	a0,0x2c
    80208b7a:	53250513          	addi	a0,a0,1330 # 802350a8 <disk+0x20a8>
    80208b7e:	ffff8097          	auipc	ra,0xffff8
    80208b82:	bc4080e7          	jalr	-1084(ra) # 80200742 <release>
}
    80208b86:	60e2                	ld	ra,24(sp)
    80208b88:	6442                	ld	s0,16(sp)
    80208b8a:	6105                	addi	sp,sp,32
    80208b8c:	8082                	ret
      panic("virtio_disk_intr status");
    80208b8e:	00002517          	auipc	a0,0x2
    80208b92:	31250513          	addi	a0,a0,786 # 8020aea0 <etext+0xea0>
    80208b96:	ffff7097          	auipc	ra,0xffff7
    80208b9a:	5ae080e7          	jalr	1454(ra) # 80200144 <panic>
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
