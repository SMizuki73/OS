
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
    8020009a:	5e8080e7          	jalr	1512(ra) # 8020867e <consputc>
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
    802000d0:	5b2080e7          	jalr	1458(ra) # 8020867e <consputc>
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
    80200236:	44c080e7          	jalr	1100(ra) # 8020867e <consputc>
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
    802002ca:	3b8080e7          	jalr	952(ra) # 8020867e <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	3ac080e7          	jalr	940(ra) # 8020867e <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00008097          	auipc	ra,0x8
    802002ea:	398080e7          	jalr	920(ra) # 8020867e <consputc>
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
    80200310:	372080e7          	jalr	882(ra) # 8020867e <consputc>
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
    80200332:	350080e7          	jalr	848(ra) # 8020867e <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00008097          	auipc	ra,0x8
    8020033e:	344080e7          	jalr	836(ra) # 8020867e <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00008097          	auipc	ra,0x8
    80200348:	33a080e7          	jalr	826(ra) # 8020867e <consputc>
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
    8020061a:	6fe080e7          	jalr	1790(ra) # 80201d14 <mycpu>
    8020061e:	5d3c                	lw	a5,120(a0)
    80200620:	cf89                	beqz	a5,8020063a <push_off+0x3c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80200622:	00001097          	auipc	ra,0x1
    80200626:	6f2080e7          	jalr	1778(ra) # 80201d14 <mycpu>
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
    8020063e:	6da080e7          	jalr	1754(ra) # 80201d14 <mycpu>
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
    80200656:	6c2080e7          	jalr	1730(ra) # 80201d14 <mycpu>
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
    802006d8:	640080e7          	jalr	1600(ra) # 80201d14 <mycpu>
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
    80200722:	5f6080e7          	jalr	1526(ra) # 80201d14 <mycpu>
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
    80200a32:	2ce080e7          	jalr	718(ra) # 80202cfc <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00008097          	auipc	ra,0x8
    80200a3a:	9f8080e7          	jalr	-1544(ra) # 8020842e <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	0000a517          	auipc	a0,0xa
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 8020a3e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00002097          	auipc	ra,0x2
    80200a52:	934080e7          	jalr	-1740(ra) # 80202382 <scheduler>
    consoleinit();
    80200a56:	00008097          	auipc	ra,0x8
    80200a5a:	e00080e7          	jalr	-512(ra) # 80208856 <consoleinit>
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
    80200a8a:	e68080e7          	jalr	-408(ra) # 802068ee <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	26e080e7          	jalr	622(ra) # 80202cfc <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	1f8080e7          	jalr	504(ra) # 80201c8e <procinit>
    plicinit();
    80200a9e:	00008097          	auipc	ra,0x8
    80200aa2:	972080e7          	jalr	-1678(ra) # 80208410 <plicinit>
    plicinithart();
    80200aa6:	00008097          	auipc	ra,0x8
    80200aaa:	988080e7          	jalr	-1656(ra) # 8020842e <plicinithart>
    disk_init();
    80200aae:	00006097          	auipc	ra,0x6
    80200ab2:	edc080e7          	jalr	-292(ra) # 8020698a <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	78a080e7          	jalr	1930(ra) # 80204240 <binit>
    fileinit();      // file table
    80200abe:	00004097          	auipc	ra,0x4
    80200ac2:	b8c080e7          	jalr	-1140(ra) # 8020464a <fileinit>
    userinit();      // first user process
    80200ac6:	00001097          	auipc	ra,0x1
    80200aca:	5c0080e7          	jalr	1472(ra) # 80202086 <userinit>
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
    802013e6:	94e080e7          	jalr	-1714(ra) # 80201d30 <myproc>
  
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
    802014ae:	00001097          	auipc	ra,0x1
    802014b2:	882080e7          	jalr	-1918(ra) # 80201d30 <myproc>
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
    802015c0:	774080e7          	jalr	1908(ra) # 80201d30 <myproc>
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
    80201912:	2a2080e7          	jalr	674(ra) # 80207bb0 <elock>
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
    80201938:	00006097          	auipc	ra,0x6
    8020193c:	a4c080e7          	jalr	-1460(ra) # 80207384 <ewrite>
    eunlock(v->vm_file->ep);
    80201940:	709c                	ld	a5,32(s1)
    80201942:	6f88                	ld	a0,24(a5)
    80201944:	00006097          	auipc	ra,0x6
    80201948:	2a2080e7          	jalr	674(ra) # 80207be6 <eunlock>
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
    80201978:	19050493          	addi	s1,a0,400
    8020197c:	49050a13          	addi	s4,a0,1168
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
    802019c4:	d9e080e7          	jalr	-610(ra) # 8020475e <fileclose>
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
    802019f8:	49050613          	addi	a2,a0,1168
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
    80201a1e:	19080793          	addi	a5,a6,400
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

0000000080201a74 <mlfq_try_adjust_priority>:
{
    80201a74:	1141                	addi	sp,sp,-16
    80201a76:	e422                	sd	s0,8(sp)
    80201a78:	0800                	addi	s0,sp,16
  if(p->eval_ticks < MLFQ_EVAL_TICKS)
    80201a7a:	17c52703          	lw	a4,380(a0)
    80201a7e:	4791                	li	a5,4
    80201a80:	08e7d263          	bge	a5,a4,80201b04 <mlfq_try_adjust_priority+0x90>
  int cpu_ticks = p->cpu_ticks;
    80201a84:	18052783          	lw	a5,384(a0)
  int sleep_ticks = p->sleep_ticks;
    80201a88:	18452703          	lw	a4,388(a0)
  if(cpu_ticks > 0 && cpu_ticks >= sleep_ticks * MLFQ_CPU_DOM_RATIO){
    80201a8c:	06f05463          	blez	a5,80201af4 <mlfq_try_adjust_priority+0x80>
    80201a90:	0017169b          	slliw	a3,a4,0x1
    80201a94:	02d7c763          	blt	a5,a3,80201ac2 <mlfq_try_adjust_priority+0x4e>
    if(p->priority < MLFQ_MAX_PRIORITY_LEVEL)
    80201a98:	17452783          	lw	a5,372(a0)
    80201a9c:	474d                	li	a4,19
    80201a9e:	04f74d63          	blt	a4,a5,80201af8 <mlfq_try_adjust_priority+0x84>
      p->priority = mlfq_clamp_priority(p->priority + 1);
    80201aa2:	2785                	addiw	a5,a5,1
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201aa4:	0007871b          	sext.w	a4,a5
    80201aa8:	00e05b63          	blez	a4,80201abe <mlfq_try_adjust_priority+0x4a>
      p->priority = mlfq_clamp_priority(p->priority + 1);
    80201aac:	873e                	mv	a4,a5
    80201aae:	2781                	sext.w	a5,a5
    80201ab0:	46d1                	li	a3,20
    80201ab2:	00f6d363          	bge	a3,a5,80201ab8 <mlfq_try_adjust_priority+0x44>
    80201ab6:	4751                	li	a4,20
    80201ab8:	16e52a23          	sw	a4,372(a0)
    80201abc:	a835                	j	80201af8 <mlfq_try_adjust_priority+0x84>
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201abe:	4785                	li	a5,1
    80201ac0:	b7f5                	j	80201aac <mlfq_try_adjust_priority+0x38>
  } else if(sleep_ticks > 0 && sleep_ticks >= cpu_ticks * MLFQ_SLEEP_DOM_RATIO){
    80201ac2:	0017979b          	slliw	a5,a5,0x1
    80201ac6:	02f74963          	blt	a4,a5,80201af8 <mlfq_try_adjust_priority+0x84>
    if(p->priority > MLFQ_MIN_PRIORITY_LEVEL)
    80201aca:	17452783          	lw	a5,372(a0)
    80201ace:	4705                	li	a4,1
    80201ad0:	02f75463          	bge	a4,a5,80201af8 <mlfq_try_adjust_priority+0x84>
      p->priority = mlfq_clamp_priority(p->priority - 1);
    80201ad4:	37fd                	addiw	a5,a5,-1
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201ad6:	0007871b          	sext.w	a4,a5
    80201ada:	00e05b63          	blez	a4,80201af0 <mlfq_try_adjust_priority+0x7c>
      p->priority = mlfq_clamp_priority(p->priority - 1);
    80201ade:	873e                	mv	a4,a5
    80201ae0:	2781                	sext.w	a5,a5
    80201ae2:	46d1                	li	a3,20
    80201ae4:	00f6d363          	bge	a3,a5,80201aea <mlfq_try_adjust_priority+0x76>
    80201ae8:	4751                	li	a4,20
    80201aea:	16e52a23          	sw	a4,372(a0)
    80201aee:	a029                	j	80201af8 <mlfq_try_adjust_priority+0x84>
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201af0:	4785                	li	a5,1
    80201af2:	b7f5                	j	80201ade <mlfq_try_adjust_priority+0x6a>
  } else if(sleep_ticks > 0 && sleep_ticks >= cpu_ticks * MLFQ_SLEEP_DOM_RATIO){
    80201af4:	fce04be3          	bgtz	a4,80201aca <mlfq_try_adjust_priority+0x56>
  p->eval_ticks = 0;
    80201af8:	16052e23          	sw	zero,380(a0)
  p->cpu_ticks = 0;
    80201afc:	18052023          	sw	zero,384(a0)
  p->sleep_ticks = 0;
    80201b00:	18052223          	sw	zero,388(a0)
}
    80201b04:	6422                	ld	s0,8(sp)
    80201b06:	0141                	addi	sp,sp,16
    80201b08:	8082                	ret

0000000080201b0a <mlfq_clamp_priority>:
{
    80201b0a:	1141                	addi	sp,sp,-16
    80201b0c:	e422                	sd	s0,8(sp)
    80201b0e:	0800                	addi	s0,sp,16
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201b10:	872a                	mv	a4,a0
    80201b12:	00a05d63          	blez	a0,80201b2c <mlfq_clamp_priority+0x22>
    80201b16:	0007079b          	sext.w	a5,a4
    80201b1a:	46d1                	li	a3,20
    80201b1c:	00f6d363          	bge	a3,a5,80201b22 <mlfq_clamp_priority+0x18>
    80201b20:	4751                	li	a4,20
}
    80201b22:	0007051b          	sext.w	a0,a4
    80201b26:	6422                	ld	s0,8(sp)
    80201b28:	0141                	addi	sp,sp,16
    80201b2a:	8082                	ret
  return MIN(MLFQ_MAX_PRIORITY_LEVEL, MAX(MLFQ_MIN_PRIORITY_LEVEL, priority));
    80201b2c:	4705                	li	a4,1
    80201b2e:	b7e5                	j	80201b16 <mlfq_clamp_priority+0xc>

0000000080201b30 <mlfq_account_sleep>:
  if(p == 0 || sleep_ticks <= 0)
    80201b30:	c939                	beqz	a0,80201b86 <mlfq_account_sleep+0x56>
{
    80201b32:	1101                	addi	sp,sp,-32
    80201b34:	ec06                	sd	ra,24(sp)
    80201b36:	e822                	sd	s0,16(sp)
    80201b38:	e426                	sd	s1,8(sp)
    80201b3a:	e04a                	sd	s2,0(sp)
    80201b3c:	1000                	addi	s0,sp,32
    80201b3e:	84aa                	mv	s1,a0
    80201b40:	892e                	mv	s2,a1
  if(p == 0 || sleep_ticks <= 0)
    80201b42:	02b05c63          	blez	a1,80201b7a <mlfq_account_sleep+0x4a>
  acquire(&p->lock);
    80201b46:	fffff097          	auipc	ra,0xfffff
    80201b4a:	ba8080e7          	jalr	-1112(ra) # 802006ee <acquire>
  p->sleep_ticks += sleep_ticks;
    80201b4e:	1844a783          	lw	a5,388(s1)
    80201b52:	012787bb          	addw	a5,a5,s2
    80201b56:	18f4a223          	sw	a5,388(s1)
  p->eval_ticks += sleep_ticks;
    80201b5a:	17c4a783          	lw	a5,380(s1)
    80201b5e:	012787bb          	addw	a5,a5,s2
    80201b62:	16f4ae23          	sw	a5,380(s1)
  mlfq_try_adjust_priority(p);
    80201b66:	8526                	mv	a0,s1
    80201b68:	00000097          	auipc	ra,0x0
    80201b6c:	f0c080e7          	jalr	-244(ra) # 80201a74 <mlfq_try_adjust_priority>
  release(&p->lock);
    80201b70:	8526                	mv	a0,s1
    80201b72:	fffff097          	auipc	ra,0xfffff
    80201b76:	bd0080e7          	jalr	-1072(ra) # 80200742 <release>
}
    80201b7a:	60e2                	ld	ra,24(sp)
    80201b7c:	6442                	ld	s0,16(sp)
    80201b7e:	64a2                	ld	s1,8(sp)
    80201b80:	6902                	ld	s2,0(sp)
    80201b82:	6105                	addi	sp,sp,32
    80201b84:	8082                	ret
    80201b86:	8082                	ret

0000000080201b88 <reg_info>:
void reg_info(void) {
    80201b88:	1141                	addi	sp,sp,-16
    80201b8a:	e406                	sd	ra,8(sp)
    80201b8c:	e022                	sd	s0,0(sp)
    80201b8e:	0800                	addi	s0,sp,16
  printf("register info: {\n");
    80201b90:	00009517          	auipc	a0,0x9
    80201b94:	9d050513          	addi	a0,a0,-1584 # 8020a560 <etext+0x560>
    80201b98:	ffffe097          	auipc	ra,0xffffe
    80201b9c:	5f6080e7          	jalr	1526(ra) # 8020018e <printf>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80201ba0:	100025f3          	csrr	a1,sstatus
  printf("sstatus: %p\n", r_sstatus());
    80201ba4:	00009517          	auipc	a0,0x9
    80201ba8:	9d450513          	addi	a0,a0,-1580 # 8020a578 <etext+0x578>
    80201bac:	ffffe097          	auipc	ra,0xffffe
    80201bb0:	5e2080e7          	jalr	1506(ra) # 8020018e <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    80201bb4:	144025f3          	csrr	a1,sip
  printf("sip: %p\n", r_sip());
    80201bb8:	00009517          	auipc	a0,0x9
    80201bbc:	9d050513          	addi	a0,a0,-1584 # 8020a588 <etext+0x588>
    80201bc0:	ffffe097          	auipc	ra,0xffffe
    80201bc4:	5ce080e7          	jalr	1486(ra) # 8020018e <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    80201bc8:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    80201bcc:	00009517          	auipc	a0,0x9
    80201bd0:	9cc50513          	addi	a0,a0,-1588 # 8020a598 <etext+0x598>
    80201bd4:	ffffe097          	auipc	ra,0xffffe
    80201bd8:	5ba080e7          	jalr	1466(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80201bdc:	141025f3          	csrr	a1,sepc
  printf("sepc: %p\n", r_sepc());
    80201be0:	00009517          	auipc	a0,0x9
    80201be4:	9c850513          	addi	a0,a0,-1592 # 8020a5a8 <etext+0x5a8>
    80201be8:	ffffe097          	auipc	ra,0xffffe
    80201bec:	5a6080e7          	jalr	1446(ra) # 8020018e <printf>
  asm volatile("csrr %0, stvec" : "=r" (x) );
    80201bf0:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80201bf4:	00009517          	auipc	a0,0x9
    80201bf8:	9c450513          	addi	a0,a0,-1596 # 8020a5b8 <etext+0x5b8>
    80201bfc:	ffffe097          	auipc	ra,0xffffe
    80201c00:	592080e7          	jalr	1426(ra) # 8020018e <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80201c04:	180025f3          	csrr	a1,satp
  printf("satp: %p\n", r_satp());
    80201c08:	00009517          	auipc	a0,0x9
    80201c0c:	9c050513          	addi	a0,a0,-1600 # 8020a5c8 <etext+0x5c8>
    80201c10:	ffffe097          	auipc	ra,0xffffe
    80201c14:	57e080e7          	jalr	1406(ra) # 8020018e <printf>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80201c18:	142025f3          	csrr	a1,scause
  printf("scause: %p\n", r_scause());
    80201c1c:	00009517          	auipc	a0,0x9
    80201c20:	9bc50513          	addi	a0,a0,-1604 # 8020a5d8 <etext+0x5d8>
    80201c24:	ffffe097          	auipc	ra,0xffffe
    80201c28:	56a080e7          	jalr	1386(ra) # 8020018e <printf>
  asm volatile("csrr %0, stval" : "=r" (x) );
    80201c2c:	143025f3          	csrr	a1,stval
  printf("stval: %p\n", r_stval());
    80201c30:	00009517          	auipc	a0,0x9
    80201c34:	9b850513          	addi	a0,a0,-1608 # 8020a5e8 <etext+0x5e8>
    80201c38:	ffffe097          	auipc	ra,0xffffe
    80201c3c:	556080e7          	jalr	1366(ra) # 8020018e <printf>
  asm volatile("mv %0, sp" : "=r" (x) );
    80201c40:	858a                	mv	a1,sp
  printf("sp: %p\n", r_sp());
    80201c42:	00009517          	auipc	a0,0x9
    80201c46:	9b650513          	addi	a0,a0,-1610 # 8020a5f8 <etext+0x5f8>
    80201c4a:	ffffe097          	auipc	ra,0xffffe
    80201c4e:	544080e7          	jalr	1348(ra) # 8020018e <printf>
  asm volatile("mv %0, tp" : "=r" (x) );
    80201c52:	8592                	mv	a1,tp
  printf("tp: %p\n", r_tp());
    80201c54:	00009517          	auipc	a0,0x9
    80201c58:	9ac50513          	addi	a0,a0,-1620 # 8020a600 <etext+0x600>
    80201c5c:	ffffe097          	auipc	ra,0xffffe
    80201c60:	532080e7          	jalr	1330(ra) # 8020018e <printf>
  asm volatile("mv %0, ra" : "=r" (x) );
    80201c64:	8586                	mv	a1,ra
  printf("ra: %p\n", r_ra());
    80201c66:	00009517          	auipc	a0,0x9
    80201c6a:	9a250513          	addi	a0,a0,-1630 # 8020a608 <etext+0x608>
    80201c6e:	ffffe097          	auipc	ra,0xffffe
    80201c72:	520080e7          	jalr	1312(ra) # 8020018e <printf>
  printf("}\n");
    80201c76:	00009517          	auipc	a0,0x9
    80201c7a:	99a50513          	addi	a0,a0,-1638 # 8020a610 <etext+0x610>
    80201c7e:	ffffe097          	auipc	ra,0xffffe
    80201c82:	510080e7          	jalr	1296(ra) # 8020018e <printf>
}
    80201c86:	60a2                	ld	ra,8(sp)
    80201c88:	6402                	ld	s0,0(sp)
    80201c8a:	0141                	addi	sp,sp,16
    80201c8c:	8082                	ret

0000000080201c8e <procinit>:
{
    80201c8e:	7179                	addi	sp,sp,-48
    80201c90:	f406                	sd	ra,40(sp)
    80201c92:	f022                	sd	s0,32(sp)
    80201c94:	ec26                	sd	s1,24(sp)
    80201c96:	e84a                	sd	s2,16(sp)
    80201c98:	e44e                	sd	s3,8(sp)
    80201c9a:	1800                	addi	s0,sp,48
  initlock(&pid_lock, "nextpid");
    80201c9c:	00009597          	auipc	a1,0x9
    80201ca0:	97c58593          	addi	a1,a1,-1668 # 8020a618 <etext+0x618>
    80201ca4:	00018517          	auipc	a0,0x18
    80201ca8:	3bc50513          	addi	a0,a0,956 # 8021a060 <pid_lock>
    80201cac:	fffff097          	auipc	ra,0xfffff
    80201cb0:	9fe080e7          	jalr	-1538(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201cb4:	00018497          	auipc	s1,0x18
    80201cb8:	4cc48493          	addi	s1,s1,1228 # 8021a180 <proc>
      initlock(&p->lock, "proc");
    80201cbc:	00009997          	auipc	s3,0x9
    80201cc0:	96498993          	addi	s3,s3,-1692 # 8020a620 <etext+0x620>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201cc4:	00027917          	auipc	s2,0x27
    80201cc8:	8dc90913          	addi	s2,s2,-1828 # 802285a0 <bcache>
      initlock(&p->lock, "proc");
    80201ccc:	85ce                	mv	a1,s3
    80201cce:	8526                	mv	a0,s1
    80201cd0:	fffff097          	auipc	ra,0xfffff
    80201cd4:	9da080e7          	jalr	-1574(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201cd8:	49048493          	addi	s1,s1,1168
    80201cdc:	ff2498e3          	bne	s1,s2,80201ccc <procinit+0x3e>
  memset(cpus, 0, sizeof(cpus));
    80201ce0:	10000613          	li	a2,256
    80201ce4:	4581                	li	a1,0
    80201ce6:	00018517          	auipc	a0,0x18
    80201cea:	39250513          	addi	a0,a0,914 # 8021a078 <cpus>
    80201cee:	fffff097          	auipc	ra,0xfffff
    80201cf2:	a9c080e7          	jalr	-1380(ra) # 8020078a <memset>
}
    80201cf6:	70a2                	ld	ra,40(sp)
    80201cf8:	7402                	ld	s0,32(sp)
    80201cfa:	64e2                	ld	s1,24(sp)
    80201cfc:	6942                	ld	s2,16(sp)
    80201cfe:	69a2                	ld	s3,8(sp)
    80201d00:	6145                	addi	sp,sp,48
    80201d02:	8082                	ret

0000000080201d04 <cpuid>:
{
    80201d04:	1141                	addi	sp,sp,-16
    80201d06:	e422                	sd	s0,8(sp)
    80201d08:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    80201d0a:	8512                	mv	a0,tp
}
    80201d0c:	2501                	sext.w	a0,a0
    80201d0e:	6422                	ld	s0,8(sp)
    80201d10:	0141                	addi	sp,sp,16
    80201d12:	8082                	ret

0000000080201d14 <mycpu>:
mycpu(void) {
    80201d14:	1141                	addi	sp,sp,-16
    80201d16:	e422                	sd	s0,8(sp)
    80201d18:	0800                	addi	s0,sp,16
    80201d1a:	8792                	mv	a5,tp
  struct cpu *c = &cpus[id];
    80201d1c:	2781                	sext.w	a5,a5
    80201d1e:	079e                	slli	a5,a5,0x7
}
    80201d20:	00018517          	auipc	a0,0x18
    80201d24:	35850513          	addi	a0,a0,856 # 8021a078 <cpus>
    80201d28:	953e                	add	a0,a0,a5
    80201d2a:	6422                	ld	s0,8(sp)
    80201d2c:	0141                	addi	sp,sp,16
    80201d2e:	8082                	ret

0000000080201d30 <myproc>:
myproc(void) {
    80201d30:	1101                	addi	sp,sp,-32
    80201d32:	ec06                	sd	ra,24(sp)
    80201d34:	e822                	sd	s0,16(sp)
    80201d36:	e426                	sd	s1,8(sp)
    80201d38:	1000                	addi	s0,sp,32
  push_off();
    80201d3a:	fffff097          	auipc	ra,0xfffff
    80201d3e:	8c4080e7          	jalr	-1852(ra) # 802005fe <push_off>
    80201d42:	8792                	mv	a5,tp
  struct proc *p = c->proc;
    80201d44:	2781                	sext.w	a5,a5
    80201d46:	079e                	slli	a5,a5,0x7
    80201d48:	00018717          	auipc	a4,0x18
    80201d4c:	31870713          	addi	a4,a4,792 # 8021a060 <pid_lock>
    80201d50:	97ba                	add	a5,a5,a4
    80201d52:	6f84                	ld	s1,24(a5)
  pop_off();
    80201d54:	fffff097          	auipc	ra,0xfffff
    80201d58:	8f6080e7          	jalr	-1802(ra) # 8020064a <pop_off>
}
    80201d5c:	8526                	mv	a0,s1
    80201d5e:	60e2                	ld	ra,24(sp)
    80201d60:	6442                	ld	s0,16(sp)
    80201d62:	64a2                	ld	s1,8(sp)
    80201d64:	6105                	addi	sp,sp,32
    80201d66:	8082                	ret

0000000080201d68 <forkret>:
{
    80201d68:	1101                	addi	sp,sp,-32
    80201d6a:	ec06                	sd	ra,24(sp)
    80201d6c:	e822                	sd	s0,16(sp)
    80201d6e:	1000                	addi	s0,sp,32
  release(&myproc()->lock);
    80201d70:	00000097          	auipc	ra,0x0
    80201d74:	fc0080e7          	jalr	-64(ra) # 80201d30 <myproc>
    80201d78:	fffff097          	auipc	ra,0xfffff
    80201d7c:	9ca080e7          	jalr	-1590(ra) # 80200742 <release>
  if (first) {
    80201d80:	0000d797          	auipc	a5,0xd
    80201d84:	2807a783          	lw	a5,640(a5) # 8020f000 <first.1>
    80201d88:	eb89                	bnez	a5,80201d9a <forkret+0x32>
  usertrapret();
    80201d8a:	00001097          	auipc	ra,0x1
    80201d8e:	fae080e7          	jalr	-82(ra) # 80202d38 <usertrapret>
}
    80201d92:	60e2                	ld	ra,24(sp)
    80201d94:	6442                	ld	s0,16(sp)
    80201d96:	6105                	addi	sp,sp,32
    80201d98:	8082                	ret
    80201d9a:	e426                	sd	s1,8(sp)
    first = 0;
    80201d9c:	0000d797          	auipc	a5,0xd
    80201da0:	2607a223          	sw	zero,612(a5) # 8020f000 <first.1>
    fat32_init();
    80201da4:	00005097          	auipc	ra,0x5
    80201da8:	30c080e7          	jalr	780(ra) # 802070b0 <fat32_init>
    myproc()->cwd = ename("/");
    80201dac:	00000097          	auipc	ra,0x0
    80201db0:	f84080e7          	jalr	-124(ra) # 80201d30 <myproc>
    80201db4:	84aa                	mv	s1,a0
    80201db6:	00009517          	auipc	a0,0x9
    80201dba:	87250513          	addi	a0,a0,-1934 # 8020a628 <etext+0x628>
    80201dbe:	00006097          	auipc	ra,0x6
    80201dc2:	618080e7          	jalr	1560(ra) # 802083d6 <ename>
    80201dc6:	14a4bc23          	sd	a0,344(s1)
    80201dca:	64a2                	ld	s1,8(sp)
    80201dcc:	bf7d                	j	80201d8a <forkret+0x22>

0000000080201dce <allocpid>:
allocpid() {
    80201dce:	1101                	addi	sp,sp,-32
    80201dd0:	ec06                	sd	ra,24(sp)
    80201dd2:	e822                	sd	s0,16(sp)
    80201dd4:	e426                	sd	s1,8(sp)
    80201dd6:	e04a                	sd	s2,0(sp)
    80201dd8:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80201dda:	00018917          	auipc	s2,0x18
    80201dde:	28690913          	addi	s2,s2,646 # 8021a060 <pid_lock>
    80201de2:	854a                	mv	a0,s2
    80201de4:	fffff097          	auipc	ra,0xfffff
    80201de8:	90a080e7          	jalr	-1782(ra) # 802006ee <acquire>
  pid = nextpid;
    80201dec:	0000d797          	auipc	a5,0xd
    80201df0:	21478793          	addi	a5,a5,532 # 8020f000 <first.1>
    80201df4:	43c4                	lw	s1,4(a5)
  nextpid = nextpid + 1;
    80201df6:	0014871b          	addiw	a4,s1,1
    80201dfa:	c3d8                	sw	a4,4(a5)
  release(&pid_lock);
    80201dfc:	854a                	mv	a0,s2
    80201dfe:	fffff097          	auipc	ra,0xfffff
    80201e02:	944080e7          	jalr	-1724(ra) # 80200742 <release>
}
    80201e06:	8526                	mv	a0,s1
    80201e08:	60e2                	ld	ra,24(sp)
    80201e0a:	6442                	ld	s0,16(sp)
    80201e0c:	64a2                	ld	s1,8(sp)
    80201e0e:	6902                	ld	s2,0(sp)
    80201e10:	6105                	addi	sp,sp,32
    80201e12:	8082                	ret

0000000080201e14 <proc_pagetable>:
{
    80201e14:	1101                	addi	sp,sp,-32
    80201e16:	ec06                	sd	ra,24(sp)
    80201e18:	e822                	sd	s0,16(sp)
    80201e1a:	e426                	sd	s1,8(sp)
    80201e1c:	e04a                	sd	s2,0(sp)
    80201e1e:	1000                	addi	s0,sp,32
    80201e20:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80201e22:	fffff097          	auipc	ra,0xfffff
    80201e26:	10a080e7          	jalr	266(ra) # 80200f2c <uvmcreate>
    80201e2a:	84aa                	mv	s1,a0
  if(pagetable == 0)
    80201e2c:	c121                	beqz	a0,80201e6c <proc_pagetable+0x58>
  if(mappages(pagetable, TRAMPOLINE, PGSIZE,
    80201e2e:	4729                	li	a4,10
    80201e30:	0000f697          	auipc	a3,0xf
    80201e34:	2c06b683          	ld	a3,704(a3) # 802110f0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80201e38:	6605                	lui	a2,0x1
    80201e3a:	040005b7          	lui	a1,0x4000
    80201e3e:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201e40:	05b2                	slli	a1,a1,0xc
    80201e42:	fffff097          	auipc	ra,0xfffff
    80201e46:	e46080e7          	jalr	-442(ra) # 80200c88 <mappages>
    80201e4a:	02054863          	bltz	a0,80201e7a <proc_pagetable+0x66>
  if(mappages(pagetable, TRAPFRAME, PGSIZE,
    80201e4e:	4719                	li	a4,6
    80201e50:	06093683          	ld	a3,96(s2)
    80201e54:	6605                	lui	a2,0x1
    80201e56:	020005b7          	lui	a1,0x2000
    80201e5a:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201e5c:	05b6                	slli	a1,a1,0xd
    80201e5e:	8526                	mv	a0,s1
    80201e60:	fffff097          	auipc	ra,0xfffff
    80201e64:	e28080e7          	jalr	-472(ra) # 80200c88 <mappages>
    80201e68:	02054163          	bltz	a0,80201e8a <proc_pagetable+0x76>
}
    80201e6c:	8526                	mv	a0,s1
    80201e6e:	60e2                	ld	ra,24(sp)
    80201e70:	6442                	ld	s0,16(sp)
    80201e72:	64a2                	ld	s1,8(sp)
    80201e74:	6902                	ld	s2,0(sp)
    80201e76:	6105                	addi	sp,sp,32
    80201e78:	8082                	ret
    uvmfree(pagetable, 0);
    80201e7a:	4581                	li	a1,0
    80201e7c:	8526                	mv	a0,s1
    80201e7e:	fffff097          	auipc	ra,0xfffff
    80201e82:	344080e7          	jalr	836(ra) # 802011c2 <uvmfree>
    return NULL;
    80201e86:	4481                	li	s1,0
    80201e88:	b7d5                	j	80201e6c <proc_pagetable+0x58>
    vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201e8a:	4681                	li	a3,0
    80201e8c:	4605                	li	a2,1
    80201e8e:	040005b7          	lui	a1,0x4000
    80201e92:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201e94:	05b2                	slli	a1,a1,0xc
    80201e96:	8526                	mv	a0,s1
    80201e98:	fffff097          	auipc	ra,0xfffff
    80201e9c:	faa080e7          	jalr	-86(ra) # 80200e42 <vmunmap>
    uvmfree(pagetable, 0);
    80201ea0:	4581                	li	a1,0
    80201ea2:	8526                	mv	a0,s1
    80201ea4:	fffff097          	auipc	ra,0xfffff
    80201ea8:	31e080e7          	jalr	798(ra) # 802011c2 <uvmfree>
    return NULL;
    80201eac:	4481                	li	s1,0
    80201eae:	bf7d                	j	80201e6c <proc_pagetable+0x58>

0000000080201eb0 <proc_freepagetable>:
{
    80201eb0:	1101                	addi	sp,sp,-32
    80201eb2:	ec06                	sd	ra,24(sp)
    80201eb4:	e822                	sd	s0,16(sp)
    80201eb6:	e426                	sd	s1,8(sp)
    80201eb8:	e04a                	sd	s2,0(sp)
    80201eba:	1000                	addi	s0,sp,32
    80201ebc:	84aa                	mv	s1,a0
    80201ebe:	892e                	mv	s2,a1
  vmunmap(pagetable, TRAMPOLINE, 1, 0);
    80201ec0:	4681                	li	a3,0
    80201ec2:	4605                	li	a2,1
    80201ec4:	040005b7          	lui	a1,0x4000
    80201ec8:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c200001>
    80201eca:	05b2                	slli	a1,a1,0xc
    80201ecc:	fffff097          	auipc	ra,0xfffff
    80201ed0:	f76080e7          	jalr	-138(ra) # 80200e42 <vmunmap>
  vmunmap(pagetable, TRAPFRAME, 1, 0);
    80201ed4:	4681                	li	a3,0
    80201ed6:	4605                	li	a2,1
    80201ed8:	020005b7          	lui	a1,0x2000
    80201edc:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e200001>
    80201ede:	05b6                	slli	a1,a1,0xd
    80201ee0:	8526                	mv	a0,s1
    80201ee2:	fffff097          	auipc	ra,0xfffff
    80201ee6:	f60080e7          	jalr	-160(ra) # 80200e42 <vmunmap>
  uvmfree(pagetable, sz);
    80201eea:	85ca                	mv	a1,s2
    80201eec:	8526                	mv	a0,s1
    80201eee:	fffff097          	auipc	ra,0xfffff
    80201ef2:	2d4080e7          	jalr	724(ra) # 802011c2 <uvmfree>
}
    80201ef6:	60e2                	ld	ra,24(sp)
    80201ef8:	6442                	ld	s0,16(sp)
    80201efa:	64a2                	ld	s1,8(sp)
    80201efc:	6902                	ld	s2,0(sp)
    80201efe:	6105                	addi	sp,sp,32
    80201f00:	8082                	ret

0000000080201f02 <freeproc>:
{
    80201f02:	1101                	addi	sp,sp,-32
    80201f04:	ec06                	sd	ra,24(sp)
    80201f06:	e822                	sd	s0,16(sp)
    80201f08:	e426                	sd	s1,8(sp)
    80201f0a:	1000                	addi	s0,sp,32
    80201f0c:	84aa                	mv	s1,a0
  if(p->trapframe)
    80201f0e:	7128                	ld	a0,96(a0)
    80201f10:	c509                	beqz	a0,80201f1a <freeproc+0x18>
    kfree((void*)p->trapframe);
    80201f12:	ffffe097          	auipc	ra,0xffffe
    80201f16:	556080e7          	jalr	1366(ra) # 80200468 <kfree>
  p->trapframe = 0;
    80201f1a:	0604b023          	sd	zero,96(s1)
  if (p->kpagetable) {
    80201f1e:	6ca8                	ld	a0,88(s1)
    80201f20:	c511                	beqz	a0,80201f2c <freeproc+0x2a>
    kvmfree(p->kpagetable, 1);
    80201f22:	4585                	li	a1,1
    80201f24:	fffff097          	auipc	ra,0xfffff
    80201f28:	7a2080e7          	jalr	1954(ra) # 802016c6 <kvmfree>
  p->kpagetable = 0;
    80201f2c:	0404bc23          	sd	zero,88(s1)
  if(p->pagetable)
    80201f30:	68a8                	ld	a0,80(s1)
    80201f32:	c511                	beqz	a0,80201f3e <freeproc+0x3c>
    proc_freepagetable(p->pagetable, p->sz);
    80201f34:	64ac                	ld	a1,72(s1)
    80201f36:	00000097          	auipc	ra,0x0
    80201f3a:	f7a080e7          	jalr	-134(ra) # 80201eb0 <proc_freepagetable>
  p->pagetable = 0;
    80201f3e:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80201f42:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80201f46:	0204ac23          	sw	zero,56(s1)
  p->parent = 0;
    80201f4a:	0204b023          	sd	zero,32(s1)
  p->name[0] = 0;
    80201f4e:	16048023          	sb	zero,352(s1)
  p->chan = 0;
    80201f52:	0204b423          	sd	zero,40(s1)
  p->killed = 0;
    80201f56:	0204a823          	sw	zero,48(s1)
  p->xstate = 0;
    80201f5a:	0204aa23          	sw	zero,52(s1)
  p->state = UNUSED;
    80201f5e:	0004ac23          	sw	zero,24(s1)
  p->priority = DEFAULT_PRIORITY;
    80201f62:	4795                	li	a5,5
    80201f64:	16f4aa23          	sw	a5,372(s1)
  p->base_priority = DEFAULT_PRIORITY;
    80201f68:	18f4a423          	sw	a5,392(s1)
  p->ticks_used = 0;
    80201f6c:	1604ac23          	sw	zero,376(s1)
  p->eval_ticks = 0;
    80201f70:	1604ae23          	sw	zero,380(s1)
  p->cpu_ticks = 0;
    80201f74:	1804a023          	sw	zero,384(s1)
  p->sleep_ticks = 0;
    80201f78:	1804a223          	sw	zero,388(s1)
}
    80201f7c:	60e2                	ld	ra,24(sp)
    80201f7e:	6442                	ld	s0,16(sp)
    80201f80:	64a2                	ld	s1,8(sp)
    80201f82:	6105                	addi	sp,sp,32
    80201f84:	8082                	ret

0000000080201f86 <allocproc>:
{
    80201f86:	1101                	addi	sp,sp,-32
    80201f88:	ec06                	sd	ra,24(sp)
    80201f8a:	e822                	sd	s0,16(sp)
    80201f8c:	e426                	sd	s1,8(sp)
    80201f8e:	e04a                	sd	s2,0(sp)
    80201f90:	1000                	addi	s0,sp,32
  for(p = proc; p < &proc[NPROC]; p++) {
    80201f92:	00018497          	auipc	s1,0x18
    80201f96:	1ee48493          	addi	s1,s1,494 # 8021a180 <proc>
    80201f9a:	00026917          	auipc	s2,0x26
    80201f9e:	60690913          	addi	s2,s2,1542 # 802285a0 <bcache>
    acquire(&p->lock);
    80201fa2:	8526                	mv	a0,s1
    80201fa4:	ffffe097          	auipc	ra,0xffffe
    80201fa8:	74a080e7          	jalr	1866(ra) # 802006ee <acquire>
    if(p->state == UNUSED) {
    80201fac:	4c9c                	lw	a5,24(s1)
    80201fae:	cf81                	beqz	a5,80201fc6 <allocproc+0x40>
      release(&p->lock);
    80201fb0:	8526                	mv	a0,s1
    80201fb2:	ffffe097          	auipc	ra,0xffffe
    80201fb6:	790080e7          	jalr	1936(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201fba:	49048493          	addi	s1,s1,1168
    80201fbe:	ff2492e3          	bne	s1,s2,80201fa2 <allocproc+0x1c>
  return NULL;
    80201fc2:	4481                	li	s1,0
    80201fc4:	a079                	j	80202052 <allocproc+0xcc>
  p->pid = allocpid();
    80201fc6:	00000097          	auipc	ra,0x0
    80201fca:	e08080e7          	jalr	-504(ra) # 80201dce <allocpid>
    80201fce:	dc88                	sw	a0,56(s1)
  p->priority = DEFAULT_PRIORITY;
    80201fd0:	4795                	li	a5,5
    80201fd2:	16f4aa23          	sw	a5,372(s1)
  p->base_priority = DEFAULT_PRIORITY;
    80201fd6:	18f4a423          	sw	a5,392(s1)
  p->ticks_used = 0;
    80201fda:	1604ac23          	sw	zero,376(s1)
  p->eval_ticks = 0;
    80201fde:	1604ae23          	sw	zero,380(s1)
  p->cpu_ticks = 0;
    80201fe2:	1804a023          	sw	zero,384(s1)
  p->sleep_ticks = 0;
    80201fe6:	1804a223          	sw	zero,388(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201fea:	ffffe097          	auipc	ra,0xffffe
    80201fee:	598080e7          	jalr	1432(ra) # 80200582 <kalloc>
    80201ff2:	892a                	mv	s2,a0
    80201ff4:	f0a8                	sd	a0,96(s1)
    80201ff6:	c52d                	beqz	a0,80202060 <allocproc+0xda>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201ff8:	8526                	mv	a0,s1
    80201ffa:	00000097          	auipc	ra,0x0
    80201ffe:	e1a080e7          	jalr	-486(ra) # 80201e14 <proc_pagetable>
    80202002:	e8a8                	sd	a0,80(s1)
    80202004:	c52d                	beqz	a0,8020206e <allocproc+0xe8>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80202006:	fffff097          	auipc	ra,0xfffff
    8020200a:	71a080e7          	jalr	1818(ra) # 80201720 <proc_kpagetable>
    8020200e:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80202010:	cd39                	beqz	a0,8020206e <allocproc+0xe8>
  p->kstack = VKSTACK;
    80202012:	0fb00793          	li	a5,251
    80202016:	07fa                	slli	a5,a5,0x1e
    80202018:	e0bc                	sd	a5,64(s1)
  for (int i = 0; i < NVMA; i++) {
    8020201a:	19048793          	addi	a5,s1,400
    8020201e:	49048713          	addi	a4,s1,1168
    p->vmas[i].valid = 0;
    80202022:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < NVMA; i++) {
    80202026:	03078793          	addi	a5,a5,48
    8020202a:	fee79ce3          	bne	a5,a4,80202022 <allocproc+0x9c>
  memset(&p->context, 0, sizeof(p->context));
    8020202e:	07000613          	li	a2,112
    80202032:	4581                	li	a1,0
    80202034:	06848513          	addi	a0,s1,104
    80202038:	ffffe097          	auipc	ra,0xffffe
    8020203c:	752080e7          	jalr	1874(ra) # 8020078a <memset>
  p->context.ra = (uint64)forkret;
    80202040:	00000797          	auipc	a5,0x0
    80202044:	d2878793          	addi	a5,a5,-728 # 80201d68 <forkret>
    80202048:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    8020204a:	60bc                	ld	a5,64(s1)
    8020204c:	6705                	lui	a4,0x1
    8020204e:	97ba                	add	a5,a5,a4
    80202050:	f8bc                	sd	a5,112(s1)
}
    80202052:	8526                	mv	a0,s1
    80202054:	60e2                	ld	ra,24(sp)
    80202056:	6442                	ld	s0,16(sp)
    80202058:	64a2                	ld	s1,8(sp)
    8020205a:	6902                	ld	s2,0(sp)
    8020205c:	6105                	addi	sp,sp,32
    8020205e:	8082                	ret
    release(&p->lock);
    80202060:	8526                	mv	a0,s1
    80202062:	ffffe097          	auipc	ra,0xffffe
    80202066:	6e0080e7          	jalr	1760(ra) # 80200742 <release>
    return NULL;
    8020206a:	84ca                	mv	s1,s2
    8020206c:	b7dd                	j	80202052 <allocproc+0xcc>
    freeproc(p);
    8020206e:	8526                	mv	a0,s1
    80202070:	00000097          	auipc	ra,0x0
    80202074:	e92080e7          	jalr	-366(ra) # 80201f02 <freeproc>
    release(&p->lock);
    80202078:	8526                	mv	a0,s1
    8020207a:	ffffe097          	auipc	ra,0xffffe
    8020207e:	6c8080e7          	jalr	1736(ra) # 80200742 <release>
    return NULL;
    80202082:	4481                	li	s1,0
    80202084:	b7f9                	j	80202052 <allocproc+0xcc>

0000000080202086 <userinit>:
{
    80202086:	1101                	addi	sp,sp,-32
    80202088:	ec06                	sd	ra,24(sp)
    8020208a:	e822                	sd	s0,16(sp)
    8020208c:	e426                	sd	s1,8(sp)
    8020208e:	1000                	addi	s0,sp,32
  p = allocproc();
    80202090:	00000097          	auipc	ra,0x0
    80202094:	ef6080e7          	jalr	-266(ra) # 80201f86 <allocproc>
    80202098:	84aa                	mv	s1,a0
  initproc = p;
    8020209a:	00018797          	auipc	a5,0x18
    8020209e:	0ca7bf23          	sd	a0,222(a5) # 8021a178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    802020a2:	06000693          	li	a3,96
    802020a6:	0000d617          	auipc	a2,0xd
    802020aa:	f6260613          	addi	a2,a2,-158 # 8020f008 <initcode>
    802020ae:	6d2c                	ld	a1,88(a0)
    802020b0:	6928                	ld	a0,80(a0)
    802020b2:	fffff097          	auipc	ra,0xfffff
    802020b6:	ea8080e7          	jalr	-344(ra) # 80200f5a <uvminit>
  p->sz = PGSIZE;
    802020ba:	6785                	lui	a5,0x1
    802020bc:	e4bc                	sd	a5,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    802020be:	70b8                	ld	a4,96(s1)
    802020c0:	00073c23          	sd	zero,24(a4) # 1018 <_entry-0x801fefe8>
  p->trapframe->sp = PGSIZE;  // user stack pointer
    802020c4:	70b8                	ld	a4,96(s1)
    802020c6:	fb1c                	sd	a5,48(a4)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    802020c8:	4641                	li	a2,16
    802020ca:	00008597          	auipc	a1,0x8
    802020ce:	56658593          	addi	a1,a1,1382 # 8020a630 <etext+0x630>
    802020d2:	16048513          	addi	a0,s1,352
    802020d6:	ffffe097          	auipc	ra,0xffffe
    802020da:	7fe080e7          	jalr	2046(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    802020de:	4789                	li	a5,2
    802020e0:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    802020e2:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    802020e6:	8526                	mv	a0,s1
    802020e8:	ffffe097          	auipc	ra,0xffffe
    802020ec:	65a080e7          	jalr	1626(ra) # 80200742 <release>
}
    802020f0:	60e2                	ld	ra,24(sp)
    802020f2:	6442                	ld	s0,16(sp)
    802020f4:	64a2                	ld	s1,8(sp)
    802020f6:	6105                	addi	sp,sp,32
    802020f8:	8082                	ret

00000000802020fa <growproc>:
{
    802020fa:	1101                	addi	sp,sp,-32
    802020fc:	ec06                	sd	ra,24(sp)
    802020fe:	e822                	sd	s0,16(sp)
    80202100:	e426                	sd	s1,8(sp)
    80202102:	e04a                	sd	s2,0(sp)
    80202104:	1000                	addi	s0,sp,32
    80202106:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202108:	00000097          	auipc	ra,0x0
    8020210c:	c28080e7          	jalr	-984(ra) # 80201d30 <myproc>
    80202110:	892a                	mv	s2,a0
  sz = p->sz;
    80202112:	6530                	ld	a2,72(a0)
    80202114:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80202118:	00904f63          	bgtz	s1,80202136 <growproc+0x3c>
  } else if(n < 0){
    8020211c:	0204ce63          	bltz	s1,80202158 <growproc+0x5e>
  p->sz = sz;
    80202120:	1782                	slli	a5,a5,0x20
    80202122:	9381                	srli	a5,a5,0x20
    80202124:	04f93423          	sd	a5,72(s2)
  return 0;
    80202128:	4501                	li	a0,0
}
    8020212a:	60e2                	ld	ra,24(sp)
    8020212c:	6442                	ld	s0,16(sp)
    8020212e:	64a2                	ld	s1,8(sp)
    80202130:	6902                	ld	s2,0(sp)
    80202132:	6105                	addi	sp,sp,32
    80202134:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80202136:	00f486bb          	addw	a3,s1,a5
    8020213a:	1682                	slli	a3,a3,0x20
    8020213c:	9281                	srli	a3,a3,0x20
    8020213e:	1602                	slli	a2,a2,0x20
    80202140:	9201                	srli	a2,a2,0x20
    80202142:	6d2c                	ld	a1,88(a0)
    80202144:	6928                	ld	a0,80(a0)
    80202146:	fffff097          	auipc	ra,0xfffff
    8020214a:	f0e080e7          	jalr	-242(ra) # 80201054 <uvmalloc>
    8020214e:	0005079b          	sext.w	a5,a0
    80202152:	f7f9                	bnez	a5,80202120 <growproc+0x26>
      return -1;
    80202154:	557d                	li	a0,-1
    80202156:	bfd1                	j	8020212a <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    80202158:	00f486bb          	addw	a3,s1,a5
    8020215c:	1682                	slli	a3,a3,0x20
    8020215e:	9281                	srli	a3,a3,0x20
    80202160:	1602                	slli	a2,a2,0x20
    80202162:	9201                	srli	a2,a2,0x20
    80202164:	6d2c                	ld	a1,88(a0)
    80202166:	6928                	ld	a0,80(a0)
    80202168:	fffff097          	auipc	ra,0xfffff
    8020216c:	e7c080e7          	jalr	-388(ra) # 80200fe4 <uvmdealloc>
    80202170:	0005079b          	sext.w	a5,a0
    80202174:	b775                	j	80202120 <growproc+0x26>

0000000080202176 <clone>:
{
    80202176:	7139                	addi	sp,sp,-64
    80202178:	fc06                	sd	ra,56(sp)
    8020217a:	f822                	sd	s0,48(sp)
    8020217c:	f426                	sd	s1,40(sp)
    8020217e:	e852                	sd	s4,16(sp)
    80202180:	0080                	addi	s0,sp,64
    80202182:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80202184:	00000097          	auipc	ra,0x0
    80202188:	bac080e7          	jalr	-1108(ra) # 80201d30 <myproc>
    8020218c:	8a2a                	mv	s4,a0
  if((np = allocproc()) == 0){
    8020218e:	00000097          	auipc	ra,0x0
    80202192:	df8080e7          	jalr	-520(ra) # 80201f86 <allocproc>
    80202196:	18050163          	beqz	a0,80202318 <clone+0x1a2>
    8020219a:	ec4e                	sd	s3,24(sp)
    8020219c:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    8020219e:	048a3683          	ld	a3,72(s4)
    802021a2:	6d30                	ld	a2,88(a0)
    802021a4:	692c                	ld	a1,80(a0)
    802021a6:	050a3503          	ld	a0,80(s4)
    802021aa:	fffff097          	auipc	ra,0xfffff
    802021ae:	052080e7          	jalr	82(ra) # 802011fc <uvmcopy>
    802021b2:	06054063          	bltz	a0,80202212 <clone+0x9c>
    802021b6:	f04a                	sd	s2,32(sp)
    802021b8:	e456                	sd	s5,8(sp)
  np->sz = p->sz;
    802021ba:	048a3783          	ld	a5,72(s4)
    802021be:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    802021c2:	060a3683          	ld	a3,96(s4)
    802021c6:	87b6                	mv	a5,a3
    802021c8:	0609b703          	ld	a4,96(s3)
    802021cc:	12068693          	addi	a3,a3,288
    802021d0:	0007b883          	ld	a7,0(a5) # 1000 <_entry-0x801ff000>
    802021d4:	0087b803          	ld	a6,8(a5)
    802021d8:	6b88                	ld	a0,16(a5)
    802021da:	6f90                	ld	a2,24(a5)
    802021dc:	01173023          	sd	a7,0(a4)
    802021e0:	01073423          	sd	a6,8(a4)
    802021e4:	eb08                	sd	a0,16(a4)
    802021e6:	ef10                	sd	a2,24(a4)
    802021e8:	02078793          	addi	a5,a5,32
    802021ec:	02070713          	addi	a4,a4,32
    802021f0:	fed790e3          	bne	a5,a3,802021d0 <clone+0x5a>
  np->trapframe->a0 = 0;
    802021f4:	0609b783          	ld	a5,96(s3)
    802021f8:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    802021fc:	c481                	beqz	s1,80202204 <clone+0x8e>
    np->trapframe->sp = stack;
    802021fe:	0609b783          	ld	a5,96(s3)
    80202202:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    80202204:	0d8a0493          	addi	s1,s4,216
    80202208:	0d898913          	addi	s2,s3,216
    8020220c:	158a0a93          	addi	s5,s4,344
    80202210:	a015                	j	80202234 <clone+0xbe>
    freeproc(np);
    80202212:	854e                	mv	a0,s3
    80202214:	00000097          	auipc	ra,0x0
    80202218:	cee080e7          	jalr	-786(ra) # 80201f02 <freeproc>
    release(&np->lock);
    8020221c:	854e                	mv	a0,s3
    8020221e:	ffffe097          	auipc	ra,0xffffe
    80202222:	524080e7          	jalr	1316(ra) # 80200742 <release>
    return -1;
    80202226:	54fd                	li	s1,-1
    80202228:	69e2                	ld	s3,24(sp)
    8020222a:	a0c5                	j	8020230a <clone+0x194>
  for(int i = 0; i < NOFILE; i++)
    8020222c:	04a1                	addi	s1,s1,8
    8020222e:	0921                	addi	s2,s2,8
    80202230:	01548b63          	beq	s1,s5,80202246 <clone+0xd0>
    if(p->ofile[i])
    80202234:	6088                	ld	a0,0(s1)
    80202236:	d97d                	beqz	a0,8020222c <clone+0xb6>
      np->ofile[i] = filedup(p->ofile[i]);
    80202238:	00002097          	auipc	ra,0x2
    8020223c:	4d4080e7          	jalr	1236(ra) # 8020470c <filedup>
    80202240:	00a93023          	sd	a0,0(s2)
    80202244:	b7e5                	j	8020222c <clone+0xb6>
  np->cwd = edup(p->cwd);
    80202246:	158a3503          	ld	a0,344(s4)
    8020224a:	00005097          	auipc	ra,0x5
    8020224e:	708080e7          	jalr	1800(ra) # 80207952 <edup>
    80202252:	14a9bc23          	sd	a0,344(s3)
  np->priority = p->priority;
    80202256:	174a2783          	lw	a5,372(s4)
    8020225a:	16f9aa23          	sw	a5,372(s3)
  np->base_priority = p->base_priority;
    8020225e:	188a2783          	lw	a5,392(s4)
    80202262:	18f9a423          	sw	a5,392(s3)
  np->ticks_used = 0;
    80202266:	1609ac23          	sw	zero,376(s3)
  np->eval_ticks = 0;
    8020226a:	1609ae23          	sw	zero,380(s3)
  np->cpu_ticks = 0;
    8020226e:	1809a023          	sw	zero,384(s3)
  np->sleep_ticks = 0;
    80202272:	1809a223          	sw	zero,388(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80202276:	4641                	li	a2,16
    80202278:	160a0593          	addi	a1,s4,352
    8020227c:	16098513          	addi	a0,s3,352
    80202280:	ffffe097          	auipc	ra,0xffffe
    80202284:	654080e7          	jalr	1620(ra) # 802008d4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    80202288:	190a0913          	addi	s2,s4,400
    8020228c:	19098493          	addi	s1,s3,400
    80202290:	49098a93          	addi	s5,s3,1168
    80202294:	a039                	j	802022a2 <clone+0x12c>
    80202296:	03090913          	addi	s2,s2,48
    8020229a:	03048493          	addi	s1,s1,48
    8020229e:	03548d63          	beq	s1,s5,802022d8 <clone+0x162>
    if (p->vmas[i].valid) {
    802022a2:	00092783          	lw	a5,0(s2)
    802022a6:	dbe5                	beqz	a5,80202296 <clone+0x120>
      np->vmas[i] = p->vmas[i];
    802022a8:	00093583          	ld	a1,0(s2)
    802022ac:	00893603          	ld	a2,8(s2)
    802022b0:	01093683          	ld	a3,16(s2)
    802022b4:	01893703          	ld	a4,24(s2)
    802022b8:	02093503          	ld	a0,32(s2)
    802022bc:	02893783          	ld	a5,40(s2)
    802022c0:	e08c                	sd	a1,0(s1)
    802022c2:	e490                	sd	a2,8(s1)
    802022c4:	e894                	sd	a3,16(s1)
    802022c6:	ec98                	sd	a4,24(s1)
    802022c8:	f088                	sd	a0,32(s1)
    802022ca:	f49c                	sd	a5,40(s1)
      if (np->vmas[i].vm_file) {
    802022cc:	d569                	beqz	a0,80202296 <clone+0x120>
        filedup(np->vmas[i].vm_file);
    802022ce:	00002097          	auipc	ra,0x2
    802022d2:	43e080e7          	jalr	1086(ra) # 8020470c <filedup>
    802022d6:	b7c1                	j	80202296 <clone+0x120>
  pid = np->pid;
    802022d8:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    802022dc:	854e                	mv	a0,s3
    802022de:	ffffe097          	auipc	ra,0xffffe
    802022e2:	464080e7          	jalr	1124(ra) # 80200742 <release>
  np->parent = p;
    802022e6:	0349b023          	sd	s4,32(s3)
  acquire(&np->lock);
    802022ea:	854e                	mv	a0,s3
    802022ec:	ffffe097          	auipc	ra,0xffffe
    802022f0:	402080e7          	jalr	1026(ra) # 802006ee <acquire>
  np->state = RUNNABLE;
    802022f4:	4789                	li	a5,2
    802022f6:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    802022fa:	854e                	mv	a0,s3
    802022fc:	ffffe097          	auipc	ra,0xffffe
    80202300:	446080e7          	jalr	1094(ra) # 80200742 <release>
  return pid;
    80202304:	7902                	ld	s2,32(sp)
    80202306:	69e2                	ld	s3,24(sp)
    80202308:	6aa2                	ld	s5,8(sp)
}
    8020230a:	8526                	mv	a0,s1
    8020230c:	70e2                	ld	ra,56(sp)
    8020230e:	7442                	ld	s0,48(sp)
    80202310:	74a2                	ld	s1,40(sp)
    80202312:	6a42                	ld	s4,16(sp)
    80202314:	6121                	addi	sp,sp,64
    80202316:	8082                	ret
    return -1;
    80202318:	54fd                	li	s1,-1
    8020231a:	bfc5                	j	8020230a <clone+0x194>

000000008020231c <reparent>:
{
    8020231c:	7179                	addi	sp,sp,-48
    8020231e:	f406                	sd	ra,40(sp)
    80202320:	f022                	sd	s0,32(sp)
    80202322:	ec26                	sd	s1,24(sp)
    80202324:	e84a                	sd	s2,16(sp)
    80202326:	e44e                	sd	s3,8(sp)
    80202328:	e052                	sd	s4,0(sp)
    8020232a:	1800                	addi	s0,sp,48
    8020232c:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    8020232e:	00018497          	auipc	s1,0x18
    80202332:	e5248493          	addi	s1,s1,-430 # 8021a180 <proc>
      pp->parent = initproc;
    80202336:	00018a17          	auipc	s4,0x18
    8020233a:	d2aa0a13          	addi	s4,s4,-726 # 8021a060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    8020233e:	00026997          	auipc	s3,0x26
    80202342:	26298993          	addi	s3,s3,610 # 802285a0 <bcache>
    80202346:	a029                	j	80202350 <reparent+0x34>
    80202348:	49048493          	addi	s1,s1,1168
    8020234c:	03348363          	beq	s1,s3,80202372 <reparent+0x56>
    if(pp->parent == p){
    80202350:	709c                	ld	a5,32(s1)
    80202352:	ff279be3          	bne	a5,s2,80202348 <reparent+0x2c>
      acquire(&pp->lock);
    80202356:	8526                	mv	a0,s1
    80202358:	ffffe097          	auipc	ra,0xffffe
    8020235c:	396080e7          	jalr	918(ra) # 802006ee <acquire>
      pp->parent = initproc;
    80202360:	118a3783          	ld	a5,280(s4)
    80202364:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80202366:	8526                	mv	a0,s1
    80202368:	ffffe097          	auipc	ra,0xffffe
    8020236c:	3da080e7          	jalr	986(ra) # 80200742 <release>
    80202370:	bfe1                	j	80202348 <reparent+0x2c>
}
    80202372:	70a2                	ld	ra,40(sp)
    80202374:	7402                	ld	s0,32(sp)
    80202376:	64e2                	ld	s1,24(sp)
    80202378:	6942                	ld	s2,16(sp)
    8020237a:	69a2                	ld	s3,8(sp)
    8020237c:	6a02                	ld	s4,0(sp)
    8020237e:	6145                	addi	sp,sp,48
    80202380:	8082                	ret

0000000080202382 <scheduler>:
{
    80202382:	711d                	addi	sp,sp,-96
    80202384:	ec86                	sd	ra,88(sp)
    80202386:	e8a2                	sd	s0,80(sp)
    80202388:	e4a6                	sd	s1,72(sp)
    8020238a:	e0ca                	sd	s2,64(sp)
    8020238c:	fc4e                	sd	s3,56(sp)
    8020238e:	f852                	sd	s4,48(sp)
    80202390:	f456                	sd	s5,40(sp)
    80202392:	f05a                	sd	s6,32(sp)
    80202394:	ec5e                	sd	s7,24(sp)
    80202396:	e862                	sd	s8,16(sp)
    80202398:	e466                	sd	s9,8(sp)
    8020239a:	1080                	addi	s0,sp,96
    8020239c:	8792                	mv	a5,tp
  int id = r_tp();
    8020239e:	2781                	sext.w	a5,a5
  c->proc = 0;
    802023a0:	00779c13          	slli	s8,a5,0x7
    802023a4:	00018717          	auipc	a4,0x18
    802023a8:	cbc70713          	addi	a4,a4,-836 # 8021a060 <pid_lock>
    802023ac:	9762                	add	a4,a4,s8
    802023ae:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    802023b2:	00018717          	auipc	a4,0x18
    802023b6:	cce70713          	addi	a4,a4,-818 # 8021a080 <cpus+0x8>
    802023ba:	9c3a                	add	s8,s8,a4
    struct proc *selected = 0;
    802023bc:	4a81                	li	s5,0
    for(p = proc; p < &proc[NPROC]; p++){
    802023be:	00026a17          	auipc	s4,0x26
    802023c2:	1e2a0a13          	addi	s4,s4,482 # 802285a0 <bcache>
        c->proc = p;
    802023c6:	079e                	slli	a5,a5,0x7
    802023c8:	00018b97          	auipc	s7,0x18
    802023cc:	c98b8b93          	addi	s7,s7,-872 # 8021a060 <pid_lock>
    802023d0:	9bbe                	add	s7,s7,a5
        w_satp(MAKE_SATP(p->kpagetable));
    802023d2:	5b7d                	li	s6,-1
    802023d4:	1b7e                	slli	s6,s6,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    802023d6:	0000fc97          	auipc	s9,0xf
    802023da:	d5acbc83          	ld	s9,-678(s9) # 80211130 <_GLOBAL_OFFSET_TABLE_+0x48>
    802023de:	a861                	j	80202476 <scheduler+0xf4>
        release(&p->lock);
    802023e0:	8526                	mv	a0,s1
    802023e2:	ffffe097          	auipc	ra,0xffffe
    802023e6:	360080e7          	jalr	864(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++){
    802023ea:	49048493          	addi	s1,s1,1168
    802023ee:	07448063          	beq	s1,s4,8020244e <scheduler+0xcc>
      acquire(&p->lock);
    802023f2:	8526                	mv	a0,s1
    802023f4:	ffffe097          	auipc	ra,0xffffe
    802023f8:	2fa080e7          	jalr	762(ra) # 802006ee <acquire>
      if(p->state != RUNNABLE){
    802023fc:	4c9c                	lw	a5,24(s1)
    802023fe:	ff3791e3          	bne	a5,s3,802023e0 <scheduler+0x5e>
        (p->priority == selected->priority && p->base_priority < selected->base_priority) ||
    80202402:	04090463          	beqz	s2,8020244a <scheduler+0xc8>
      int better = selected == 0 || p->priority < selected->priority ||
    80202406:	1744a703          	lw	a4,372(s1)
    8020240a:	17492783          	lw	a5,372(s2)
    8020240e:	02f74763          	blt	a4,a5,8020243c <scheduler+0xba>
    80202412:	00f70863          	beq	a4,a5,80202422 <scheduler+0xa0>
      release(&p->lock);
    80202416:	8526                	mv	a0,s1
    80202418:	ffffe097          	auipc	ra,0xffffe
    8020241c:	32a080e7          	jalr	810(ra) # 80200742 <release>
    80202420:	b7e9                	j	802023ea <scheduler+0x68>
        (p->priority == selected->priority && p->base_priority < selected->base_priority) ||
    80202422:	1884a703          	lw	a4,392(s1)
    80202426:	18892783          	lw	a5,392(s2)
    8020242a:	00f74963          	blt	a4,a5,8020243c <scheduler+0xba>
        (p->priority == selected->priority && p->base_priority == selected->base_priority && p->pid < selected->pid);
    8020242e:	fef714e3          	bne	a4,a5,80202416 <scheduler+0x94>
    80202432:	5c98                	lw	a4,56(s1)
    80202434:	03892783          	lw	a5,56(s2)
    80202438:	fcf75fe3          	bge	a4,a5,80202416 <scheduler+0x94>
          release(&selected->lock);
    8020243c:	854a                	mv	a0,s2
    8020243e:	ffffe097          	auipc	ra,0xffffe
    80202442:	304080e7          	jalr	772(ra) # 80200742 <release>
        selected = p;
    80202446:	8926                	mv	s2,s1
    80202448:	b74d                	j	802023ea <scheduler+0x68>
    8020244a:	8926                	mv	s2,s1
    8020244c:	bf79                	j	802023ea <scheduler+0x68>
    if(p != 0){
    8020244e:	00090c63          	beqz	s2,80202466 <scheduler+0xe4>
      if(p->state == RUNNABLE){
    80202452:	01892703          	lw	a4,24(s2)
    80202456:	4789                	li	a5,2
    80202458:	02f70c63          	beq	a4,a5,80202490 <scheduler+0x10e>
      release(&p->lock);
    8020245c:	854a                	mv	a0,s2
    8020245e:	ffffe097          	auipc	ra,0xffffe
    80202462:	2e4080e7          	jalr	740(ra) # 80200742 <release>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202466:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020246a:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020246e:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    80202472:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202476:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020247a:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020247e:	10079073          	csrw	sstatus,a5
    struct proc *selected = 0;
    80202482:	8956                	mv	s2,s5
    for(p = proc; p < &proc[NPROC]; p++){
    80202484:	00018497          	auipc	s1,0x18
    80202488:	cfc48493          	addi	s1,s1,-772 # 8021a180 <proc>
      if(p->state != RUNNABLE){
    8020248c:	4989                	li	s3,2
    8020248e:	b795                	j	802023f2 <scheduler+0x70>
        p->state = RUNNING;
    80202490:	478d                	li	a5,3
    80202492:	00f92c23          	sw	a5,24(s2)
        c->proc = p;
    80202496:	012bbc23          	sd	s2,24(s7)
        w_satp(MAKE_SATP(p->kpagetable));
    8020249a:	05893783          	ld	a5,88(s2)
    8020249e:	83b1                	srli	a5,a5,0xc
    802024a0:	0167e7b3          	or	a5,a5,s6
  asm volatile("csrw satp, %0" : : "r" (x));
    802024a4:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802024a8:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    802024ac:	06890593          	addi	a1,s2,104
    802024b0:	8562                	mv	a0,s8
    802024b2:	00000097          	auipc	ra,0x0
    802024b6:	7e0080e7          	jalr	2016(ra) # 80202c92 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802024ba:	000cb783          	ld	a5,0(s9)
    802024be:	83b1                	srli	a5,a5,0xc
    802024c0:	0167e7b3          	or	a5,a5,s6
  asm volatile("csrw satp, %0" : : "r" (x));
    802024c4:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802024c8:	12000073          	sfence.vma
        c->proc = 0;
    802024cc:	000bbc23          	sd	zero,24(s7)
      release(&p->lock);
    802024d0:	854a                	mv	a0,s2
    802024d2:	ffffe097          	auipc	ra,0xffffe
    802024d6:	270080e7          	jalr	624(ra) # 80200742 <release>
    if(found == 0){
    802024da:	bf71                	j	80202476 <scheduler+0xf4>

00000000802024dc <sched>:
{
    802024dc:	7179                	addi	sp,sp,-48
    802024de:	f406                	sd	ra,40(sp)
    802024e0:	f022                	sd	s0,32(sp)
    802024e2:	ec26                	sd	s1,24(sp)
    802024e4:	e84a                	sd	s2,16(sp)
    802024e6:	e44e                	sd	s3,8(sp)
    802024e8:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802024ea:	00000097          	auipc	ra,0x0
    802024ee:	846080e7          	jalr	-1978(ra) # 80201d30 <myproc>
    802024f2:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    802024f4:	ffffe097          	auipc	ra,0xffffe
    802024f8:	1cc080e7          	jalr	460(ra) # 802006c0 <holding>
    802024fc:	c93d                	beqz	a0,80202572 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    802024fe:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    80202500:	2781                	sext.w	a5,a5
    80202502:	079e                	slli	a5,a5,0x7
    80202504:	00018717          	auipc	a4,0x18
    80202508:	b5c70713          	addi	a4,a4,-1188 # 8021a060 <pid_lock>
    8020250c:	97ba                	add	a5,a5,a4
    8020250e:	0907a703          	lw	a4,144(a5)
    80202512:	4785                	li	a5,1
    80202514:	06f71763          	bne	a4,a5,80202582 <sched+0xa6>
  if(p->state == RUNNING)
    80202518:	4c98                	lw	a4,24(s1)
    8020251a:	478d                	li	a5,3
    8020251c:	06f70b63          	beq	a4,a5,80202592 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202520:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202524:	8b89                	andi	a5,a5,2
  if(intr_get())
    80202526:	efb5                	bnez	a5,802025a2 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202528:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8020252a:	00018917          	auipc	s2,0x18
    8020252e:	b3690913          	addi	s2,s2,-1226 # 8021a060 <pid_lock>
    80202532:	2781                	sext.w	a5,a5
    80202534:	079e                	slli	a5,a5,0x7
    80202536:	97ca                	add	a5,a5,s2
    80202538:	0947a983          	lw	s3,148(a5)
    8020253c:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    8020253e:	2781                	sext.w	a5,a5
    80202540:	079e                	slli	a5,a5,0x7
    80202542:	00018597          	auipc	a1,0x18
    80202546:	b3e58593          	addi	a1,a1,-1218 # 8021a080 <cpus+0x8>
    8020254a:	95be                	add	a1,a1,a5
    8020254c:	06848513          	addi	a0,s1,104
    80202550:	00000097          	auipc	ra,0x0
    80202554:	742080e7          	jalr	1858(ra) # 80202c92 <swtch>
    80202558:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8020255a:	2781                	sext.w	a5,a5
    8020255c:	079e                	slli	a5,a5,0x7
    8020255e:	993e                	add	s2,s2,a5
    80202560:	09392a23          	sw	s3,148(s2)
}
    80202564:	70a2                	ld	ra,40(sp)
    80202566:	7402                	ld	s0,32(sp)
    80202568:	64e2                	ld	s1,24(sp)
    8020256a:	6942                	ld	s2,16(sp)
    8020256c:	69a2                	ld	s3,8(sp)
    8020256e:	6145                	addi	sp,sp,48
    80202570:	8082                	ret
    panic("sched p->lock");
    80202572:	00008517          	auipc	a0,0x8
    80202576:	0ce50513          	addi	a0,a0,206 # 8020a640 <etext+0x640>
    8020257a:	ffffe097          	auipc	ra,0xffffe
    8020257e:	bca080e7          	jalr	-1078(ra) # 80200144 <panic>
    panic("sched locks");
    80202582:	00008517          	auipc	a0,0x8
    80202586:	0ce50513          	addi	a0,a0,206 # 8020a650 <etext+0x650>
    8020258a:	ffffe097          	auipc	ra,0xffffe
    8020258e:	bba080e7          	jalr	-1094(ra) # 80200144 <panic>
    panic("sched running");
    80202592:	00008517          	auipc	a0,0x8
    80202596:	0ce50513          	addi	a0,a0,206 # 8020a660 <etext+0x660>
    8020259a:	ffffe097          	auipc	ra,0xffffe
    8020259e:	baa080e7          	jalr	-1110(ra) # 80200144 <panic>
    panic("sched interruptible");
    802025a2:	00008517          	auipc	a0,0x8
    802025a6:	0ce50513          	addi	a0,a0,206 # 8020a670 <etext+0x670>
    802025aa:	ffffe097          	auipc	ra,0xffffe
    802025ae:	b9a080e7          	jalr	-1126(ra) # 80200144 <panic>

00000000802025b2 <exit>:
{
    802025b2:	7179                	addi	sp,sp,-48
    802025b4:	f406                	sd	ra,40(sp)
    802025b6:	f022                	sd	s0,32(sp)
    802025b8:	ec26                	sd	s1,24(sp)
    802025ba:	e84a                	sd	s2,16(sp)
    802025bc:	e44e                	sd	s3,8(sp)
    802025be:	e052                	sd	s4,0(sp)
    802025c0:	1800                	addi	s0,sp,48
    802025c2:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802025c4:	fffff097          	auipc	ra,0xfffff
    802025c8:	76c080e7          	jalr	1900(ra) # 80201d30 <myproc>
    802025cc:	89aa                	mv	s3,a0
  if(p == initproc)
    802025ce:	00018797          	auipc	a5,0x18
    802025d2:	baa7b783          	ld	a5,-1110(a5) # 8021a178 <initproc>
    802025d6:	0d850493          	addi	s1,a0,216
    802025da:	15850913          	addi	s2,a0,344
    802025de:	02a79363          	bne	a5,a0,80202604 <exit+0x52>
    panic("init exiting");
    802025e2:	00008517          	auipc	a0,0x8
    802025e6:	0a650513          	addi	a0,a0,166 # 8020a688 <etext+0x688>
    802025ea:	ffffe097          	auipc	ra,0xffffe
    802025ee:	b5a080e7          	jalr	-1190(ra) # 80200144 <panic>
      fileclose(f);
    802025f2:	00002097          	auipc	ra,0x2
    802025f6:	16c080e7          	jalr	364(ra) # 8020475e <fileclose>
      p->ofile[fd] = 0;
    802025fa:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    802025fe:	04a1                	addi	s1,s1,8
    80202600:	01248563          	beq	s1,s2,8020260a <exit+0x58>
    if(p->ofile[fd]){
    80202604:	6088                	ld	a0,0(s1)
    80202606:	f575                	bnez	a0,802025f2 <exit+0x40>
    80202608:	bfdd                	j	802025fe <exit+0x4c>
  eput(p->cwd);
    8020260a:	1589b503          	ld	a0,344(s3)
    8020260e:	00005097          	auipc	ra,0x5
    80202612:	626080e7          	jalr	1574(ra) # 80207c34 <eput>
  p->cwd = 0;
    80202616:	1409bc23          	sd	zero,344(s3)
  vma_free(p);
    8020261a:	854e                	mv	a0,s3
    8020261c:	fffff097          	auipc	ra,0xfffff
    80202620:	34a080e7          	jalr	842(ra) # 80201966 <vma_free>
  acquire(&initproc->lock);
    80202624:	00018497          	auipc	s1,0x18
    80202628:	a3c48493          	addi	s1,s1,-1476 # 8021a060 <pid_lock>
    8020262c:	1184b503          	ld	a0,280(s1)
    80202630:	ffffe097          	auipc	ra,0xffffe
    80202634:	0be080e7          	jalr	190(ra) # 802006ee <acquire>
  wakeup1(initproc);
    80202638:	1184b503          	ld	a0,280(s1)
    8020263c:	fffff097          	auipc	ra,0xfffff
    80202640:	3f4080e7          	jalr	1012(ra) # 80201a30 <wakeup1>
  release(&initproc->lock);
    80202644:	1184b503          	ld	a0,280(s1)
    80202648:	ffffe097          	auipc	ra,0xffffe
    8020264c:	0fa080e7          	jalr	250(ra) # 80200742 <release>
  acquire(&p->lock);
    80202650:	854e                	mv	a0,s3
    80202652:	ffffe097          	auipc	ra,0xffffe
    80202656:	09c080e7          	jalr	156(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    8020265a:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    8020265e:	854e                	mv	a0,s3
    80202660:	ffffe097          	auipc	ra,0xffffe
    80202664:	0e2080e7          	jalr	226(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    80202668:	8526                	mv	a0,s1
    8020266a:	ffffe097          	auipc	ra,0xffffe
    8020266e:	084080e7          	jalr	132(ra) # 802006ee <acquire>
  acquire(&p->lock);
    80202672:	854e                	mv	a0,s3
    80202674:	ffffe097          	auipc	ra,0xffffe
    80202678:	07a080e7          	jalr	122(ra) # 802006ee <acquire>
  reparent(p);
    8020267c:	854e                	mv	a0,s3
    8020267e:	00000097          	auipc	ra,0x0
    80202682:	c9e080e7          	jalr	-866(ra) # 8020231c <reparent>
  wakeup1(original_parent);
    80202686:	8526                	mv	a0,s1
    80202688:	fffff097          	auipc	ra,0xfffff
    8020268c:	3a8080e7          	jalr	936(ra) # 80201a30 <wakeup1>
  p->xstate = status;
    80202690:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    80202694:	4791                	li	a5,4
    80202696:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    8020269a:	8526                	mv	a0,s1
    8020269c:	ffffe097          	auipc	ra,0xffffe
    802026a0:	0a6080e7          	jalr	166(ra) # 80200742 <release>
  sched();
    802026a4:	00000097          	auipc	ra,0x0
    802026a8:	e38080e7          	jalr	-456(ra) # 802024dc <sched>
  panic("zombie exit");
    802026ac:	00008517          	auipc	a0,0x8
    802026b0:	fec50513          	addi	a0,a0,-20 # 8020a698 <etext+0x698>
    802026b4:	ffffe097          	auipc	ra,0xffffe
    802026b8:	a90080e7          	jalr	-1392(ra) # 80200144 <panic>

00000000802026bc <yield>:
{
    802026bc:	1101                	addi	sp,sp,-32
    802026be:	ec06                	sd	ra,24(sp)
    802026c0:	e822                	sd	s0,16(sp)
    802026c2:	e426                	sd	s1,8(sp)
    802026c4:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802026c6:	fffff097          	auipc	ra,0xfffff
    802026ca:	66a080e7          	jalr	1642(ra) # 80201d30 <myproc>
    802026ce:	84aa                	mv	s1,a0
  acquire(&p->lock);
    802026d0:	ffffe097          	auipc	ra,0xffffe
    802026d4:	01e080e7          	jalr	30(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    802026d8:	4789                	li	a5,2
    802026da:	cc9c                	sw	a5,24(s1)
  p->ticks_used = 0;
    802026dc:	1604ac23          	sw	zero,376(s1)
  sched();
    802026e0:	00000097          	auipc	ra,0x0
    802026e4:	dfc080e7          	jalr	-516(ra) # 802024dc <sched>
  release(&p->lock);
    802026e8:	8526                	mv	a0,s1
    802026ea:	ffffe097          	auipc	ra,0xffffe
    802026ee:	058080e7          	jalr	88(ra) # 80200742 <release>
}
    802026f2:	60e2                	ld	ra,24(sp)
    802026f4:	6442                	ld	s0,16(sp)
    802026f6:	64a2                	ld	s1,8(sp)
    802026f8:	6105                	addi	sp,sp,32
    802026fa:	8082                	ret

00000000802026fc <mlfq_on_timer_tick>:
{
    802026fc:	1101                	addi	sp,sp,-32
    802026fe:	ec06                	sd	ra,24(sp)
    80202700:	e822                	sd	s0,16(sp)
    80202702:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80202704:	fffff097          	auipc	ra,0xfffff
    80202708:	62c080e7          	jalr	1580(ra) # 80201d30 <myproc>
  if(p == 0 || p->state != RUNNING)
    8020270c:	c901                	beqz	a0,8020271c <mlfq_on_timer_tick+0x20>
    8020270e:	e426                	sd	s1,8(sp)
    80202710:	84aa                	mv	s1,a0
    80202712:	4d18                	lw	a4,24(a0)
    80202714:	478d                	li	a5,3
    80202716:	00f70763          	beq	a4,a5,80202724 <mlfq_on_timer_tick+0x28>
    8020271a:	64a2                	ld	s1,8(sp)
}
    8020271c:	60e2                	ld	ra,24(sp)
    8020271e:	6442                	ld	s0,16(sp)
    80202720:	6105                	addi	sp,sp,32
    80202722:	8082                	ret
    80202724:	e04a                	sd	s2,0(sp)
  acquire(&p->lock);
    80202726:	ffffe097          	auipc	ra,0xffffe
    8020272a:	fc8080e7          	jalr	-56(ra) # 802006ee <acquire>
  p->ticks_used++;
    8020272e:	1784a783          	lw	a5,376(s1)
    80202732:	2785                	addiw	a5,a5,1
    80202734:	0007891b          	sext.w	s2,a5
    80202738:	16f4ac23          	sw	a5,376(s1)
  p->eval_ticks++;
    8020273c:	17c4a783          	lw	a5,380(s1)
    80202740:	2785                	addiw	a5,a5,1
    80202742:	16f4ae23          	sw	a5,380(s1)
  p->cpu_ticks++;
    80202746:	1804a783          	lw	a5,384(s1)
    8020274a:	2785                	addiw	a5,a5,1
    8020274c:	18f4a023          	sw	a5,384(s1)
  mlfq_try_adjust_priority(p);
    80202750:	8526                	mv	a0,s1
    80202752:	fffff097          	auipc	ra,0xfffff
    80202756:	322080e7          	jalr	802(ra) # 80201a74 <mlfq_try_adjust_priority>
  if(p->ticks_used >= mlfq_timeslice_for_priority(p->priority)){
    8020275a:	1744a703          	lw	a4,372(s1)
  if(level <= 2) return 1;
    8020275e:	4689                	li	a3,2
    80202760:	4785                	li	a5,1
    80202762:	00e6de63          	bge	a3,a4,8020277e <mlfq_on_timer_tick+0x82>
  if(level <= 5) return 2;
    80202766:	4695                	li	a3,5
    80202768:	4789                	li	a5,2
    8020276a:	00e6da63          	bge	a3,a4,8020277e <mlfq_on_timer_tick+0x82>
  if(level <= 8) return 3;
    8020276e:	46a1                	li	a3,8
    80202770:	478d                	li	a5,3
    80202772:	00e6d663          	bge	a3,a4,8020277e <mlfq_on_timer_tick+0x82>
  if(level <= 12) return 4;
    80202776:	47b1                	li	a5,12
  return 5;
    80202778:	00e7a7b3          	slt	a5,a5,a4
    8020277c:	0791                	addi	a5,a5,4
  if(p->ticks_used >= mlfq_timeslice_for_priority(p->priority)){
    8020277e:	02f94063          	blt	s2,a5,8020279e <mlfq_on_timer_tick+0xa2>
    p->ticks_used = 0;
    80202782:	1604ac23          	sw	zero,376(s1)
  release(&p->lock);
    80202786:	8526                	mv	a0,s1
    80202788:	ffffe097          	auipc	ra,0xffffe
    8020278c:	fba080e7          	jalr	-70(ra) # 80200742 <release>
    yield();
    80202790:	00000097          	auipc	ra,0x0
    80202794:	f2c080e7          	jalr	-212(ra) # 802026bc <yield>
    80202798:	64a2                	ld	s1,8(sp)
    8020279a:	6902                	ld	s2,0(sp)
    8020279c:	b741                	j	8020271c <mlfq_on_timer_tick+0x20>
  release(&p->lock);
    8020279e:	8526                	mv	a0,s1
    802027a0:	ffffe097          	auipc	ra,0xffffe
    802027a4:	fa2080e7          	jalr	-94(ra) # 80200742 <release>
    802027a8:	64a2                	ld	s1,8(sp)
    802027aa:	6902                	ld	s2,0(sp)
    802027ac:	bf85                	j	8020271c <mlfq_on_timer_tick+0x20>

00000000802027ae <sleep>:
{
    802027ae:	7179                	addi	sp,sp,-48
    802027b0:	f406                	sd	ra,40(sp)
    802027b2:	f022                	sd	s0,32(sp)
    802027b4:	ec26                	sd	s1,24(sp)
    802027b6:	e84a                	sd	s2,16(sp)
    802027b8:	e44e                	sd	s3,8(sp)
    802027ba:	1800                	addi	s0,sp,48
    802027bc:	89aa                	mv	s3,a0
    802027be:	892e                	mv	s2,a1
  struct proc *p = myproc();
    802027c0:	fffff097          	auipc	ra,0xfffff
    802027c4:	570080e7          	jalr	1392(ra) # 80201d30 <myproc>
    802027c8:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    802027ca:	05250863          	beq	a0,s2,8020281a <sleep+0x6c>
    acquire(&p->lock);  //DOC: sleeplock1
    802027ce:	ffffe097          	auipc	ra,0xffffe
    802027d2:	f20080e7          	jalr	-224(ra) # 802006ee <acquire>
    release(lk);
    802027d6:	854a                	mv	a0,s2
    802027d8:	ffffe097          	auipc	ra,0xffffe
    802027dc:	f6a080e7          	jalr	-150(ra) # 80200742 <release>
  p->chan = chan;
    802027e0:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    802027e4:	4785                	li	a5,1
    802027e6:	cc9c                	sw	a5,24(s1)
  p->ticks_used = 0;
    802027e8:	1604ac23          	sw	zero,376(s1)
  sched();
    802027ec:	00000097          	auipc	ra,0x0
    802027f0:	cf0080e7          	jalr	-784(ra) # 802024dc <sched>
  p->chan = 0;
    802027f4:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    802027f8:	8526                	mv	a0,s1
    802027fa:	ffffe097          	auipc	ra,0xffffe
    802027fe:	f48080e7          	jalr	-184(ra) # 80200742 <release>
    acquire(lk);
    80202802:	854a                	mv	a0,s2
    80202804:	ffffe097          	auipc	ra,0xffffe
    80202808:	eea080e7          	jalr	-278(ra) # 802006ee <acquire>
}
    8020280c:	70a2                	ld	ra,40(sp)
    8020280e:	7402                	ld	s0,32(sp)
    80202810:	64e2                	ld	s1,24(sp)
    80202812:	6942                	ld	s2,16(sp)
    80202814:	69a2                	ld	s3,8(sp)
    80202816:	6145                	addi	sp,sp,48
    80202818:	8082                	ret
  p->chan = chan;
    8020281a:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    8020281e:	4785                	li	a5,1
    80202820:	cd1c                	sw	a5,24(a0)
  p->ticks_used = 0;
    80202822:	16052c23          	sw	zero,376(a0)
  sched();
    80202826:	00000097          	auipc	ra,0x0
    8020282a:	cb6080e7          	jalr	-842(ra) # 802024dc <sched>
  p->chan = 0;
    8020282e:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    80202832:	bfe9                	j	8020280c <sleep+0x5e>

0000000080202834 <wait>:
{
    80202834:	715d                	addi	sp,sp,-80
    80202836:	e486                	sd	ra,72(sp)
    80202838:	e0a2                	sd	s0,64(sp)
    8020283a:	fc26                	sd	s1,56(sp)
    8020283c:	f84a                	sd	s2,48(sp)
    8020283e:	f44e                	sd	s3,40(sp)
    80202840:	f052                	sd	s4,32(sp)
    80202842:	ec56                	sd	s5,24(sp)
    80202844:	e85a                	sd	s6,16(sp)
    80202846:	e45e                	sd	s7,8(sp)
    80202848:	0880                	addi	s0,sp,80
    8020284a:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    8020284c:	fffff097          	auipc	ra,0xfffff
    80202850:	4e4080e7          	jalr	1252(ra) # 80201d30 <myproc>
    80202854:	892a                	mv	s2,a0
  acquire(&p->lock);
    80202856:	ffffe097          	auipc	ra,0xffffe
    8020285a:	e98080e7          	jalr	-360(ra) # 802006ee <acquire>
    havekids = 0;
    8020285e:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    80202860:	4a11                	li	s4,4
        havekids = 1;
    80202862:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    80202864:	00026997          	auipc	s3,0x26
    80202868:	d3c98993          	addi	s3,s3,-708 # 802285a0 <bcache>
    8020286c:	a075                	j	80202918 <wait+0xe4>
          pid = np->pid;
    8020286e:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    80202872:	000b0c63          	beqz	s6,8020288a <wait+0x56>
    80202876:	4611                	li	a2,4
    80202878:	03448593          	addi	a1,s1,52
    8020287c:	855a                	mv	a0,s6
    8020287e:	fffff097          	auipc	ra,0xfffff
    80202882:	b50080e7          	jalr	-1200(ra) # 802013ce <copyout2>
    80202886:	02054d63          	bltz	a0,802028c0 <wait+0x8c>
          freeproc(np);
    8020288a:	8526                	mv	a0,s1
    8020288c:	fffff097          	auipc	ra,0xfffff
    80202890:	676080e7          	jalr	1654(ra) # 80201f02 <freeproc>
          release(&np->lock);
    80202894:	8526                	mv	a0,s1
    80202896:	ffffe097          	auipc	ra,0xffffe
    8020289a:	eac080e7          	jalr	-340(ra) # 80200742 <release>
          release(&p->lock);
    8020289e:	854a                	mv	a0,s2
    802028a0:	ffffe097          	auipc	ra,0xffffe
    802028a4:	ea2080e7          	jalr	-350(ra) # 80200742 <release>
}
    802028a8:	854e                	mv	a0,s3
    802028aa:	60a6                	ld	ra,72(sp)
    802028ac:	6406                	ld	s0,64(sp)
    802028ae:	74e2                	ld	s1,56(sp)
    802028b0:	7942                	ld	s2,48(sp)
    802028b2:	79a2                	ld	s3,40(sp)
    802028b4:	7a02                	ld	s4,32(sp)
    802028b6:	6ae2                	ld	s5,24(sp)
    802028b8:	6b42                	ld	s6,16(sp)
    802028ba:	6ba2                	ld	s7,8(sp)
    802028bc:	6161                	addi	sp,sp,80
    802028be:	8082                	ret
            release(&np->lock);
    802028c0:	8526                	mv	a0,s1
    802028c2:	ffffe097          	auipc	ra,0xffffe
    802028c6:	e80080e7          	jalr	-384(ra) # 80200742 <release>
            release(&p->lock);
    802028ca:	854a                	mv	a0,s2
    802028cc:	ffffe097          	auipc	ra,0xffffe
    802028d0:	e76080e7          	jalr	-394(ra) # 80200742 <release>
            return -1;
    802028d4:	59fd                	li	s3,-1
    802028d6:	bfc9                	j	802028a8 <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    802028d8:	49048493          	addi	s1,s1,1168
    802028dc:	03348463          	beq	s1,s3,80202904 <wait+0xd0>
      if(np->parent == p){
    802028e0:	709c                	ld	a5,32(s1)
    802028e2:	ff279be3          	bne	a5,s2,802028d8 <wait+0xa4>
        acquire(&np->lock);
    802028e6:	8526                	mv	a0,s1
    802028e8:	ffffe097          	auipc	ra,0xffffe
    802028ec:	e06080e7          	jalr	-506(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    802028f0:	4c9c                	lw	a5,24(s1)
    802028f2:	f7478ee3          	beq	a5,s4,8020286e <wait+0x3a>
        release(&np->lock);
    802028f6:	8526                	mv	a0,s1
    802028f8:	ffffe097          	auipc	ra,0xffffe
    802028fc:	e4a080e7          	jalr	-438(ra) # 80200742 <release>
        havekids = 1;
    80202900:	8756                	mv	a4,s5
    80202902:	bfd9                	j	802028d8 <wait+0xa4>
    if(!havekids || p->killed){
    80202904:	c305                	beqz	a4,80202924 <wait+0xf0>
    80202906:	03092783          	lw	a5,48(s2)
    8020290a:	ef89                	bnez	a5,80202924 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    8020290c:	85ca                	mv	a1,s2
    8020290e:	854a                	mv	a0,s2
    80202910:	00000097          	auipc	ra,0x0
    80202914:	e9e080e7          	jalr	-354(ra) # 802027ae <sleep>
    havekids = 0;
    80202918:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    8020291a:	00018497          	auipc	s1,0x18
    8020291e:	86648493          	addi	s1,s1,-1946 # 8021a180 <proc>
    80202922:	bf7d                	j	802028e0 <wait+0xac>
      release(&p->lock);
    80202924:	854a                	mv	a0,s2
    80202926:	ffffe097          	auipc	ra,0xffffe
    8020292a:	e1c080e7          	jalr	-484(ra) # 80200742 <release>
      return -1;
    8020292e:	59fd                	li	s3,-1
    80202930:	bfa5                	j	802028a8 <wait+0x74>

0000000080202932 <wakeup>:
{
    80202932:	7139                	addi	sp,sp,-64
    80202934:	fc06                	sd	ra,56(sp)
    80202936:	f822                	sd	s0,48(sp)
    80202938:	f426                	sd	s1,40(sp)
    8020293a:	f04a                	sd	s2,32(sp)
    8020293c:	ec4e                	sd	s3,24(sp)
    8020293e:	e852                	sd	s4,16(sp)
    80202940:	e456                	sd	s5,8(sp)
    80202942:	0080                	addi	s0,sp,64
    80202944:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    80202946:	00018497          	auipc	s1,0x18
    8020294a:	83a48493          	addi	s1,s1,-1990 # 8021a180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    8020294e:	4985                	li	s3,1
      p->state = RUNNABLE;
    80202950:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    80202952:	00026917          	auipc	s2,0x26
    80202956:	c4e90913          	addi	s2,s2,-946 # 802285a0 <bcache>
    8020295a:	a811                	j	8020296e <wakeup+0x3c>
    release(&p->lock);
    8020295c:	8526                	mv	a0,s1
    8020295e:	ffffe097          	auipc	ra,0xffffe
    80202962:	de4080e7          	jalr	-540(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80202966:	49048493          	addi	s1,s1,1168
    8020296a:	03248063          	beq	s1,s2,8020298a <wakeup+0x58>
    acquire(&p->lock);
    8020296e:	8526                	mv	a0,s1
    80202970:	ffffe097          	auipc	ra,0xffffe
    80202974:	d7e080e7          	jalr	-642(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    80202978:	4c9c                	lw	a5,24(s1)
    8020297a:	ff3791e3          	bne	a5,s3,8020295c <wakeup+0x2a>
    8020297e:	749c                	ld	a5,40(s1)
    80202980:	fd479ee3          	bne	a5,s4,8020295c <wakeup+0x2a>
      p->state = RUNNABLE;
    80202984:	0154ac23          	sw	s5,24(s1)
    80202988:	bfd1                	j	8020295c <wakeup+0x2a>
}
    8020298a:	70e2                	ld	ra,56(sp)
    8020298c:	7442                	ld	s0,48(sp)
    8020298e:	74a2                	ld	s1,40(sp)
    80202990:	7902                	ld	s2,32(sp)
    80202992:	69e2                	ld	s3,24(sp)
    80202994:	6a42                	ld	s4,16(sp)
    80202996:	6aa2                	ld	s5,8(sp)
    80202998:	6121                	addi	sp,sp,64
    8020299a:	8082                	ret

000000008020299c <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    8020299c:	7179                	addi	sp,sp,-48
    8020299e:	f406                	sd	ra,40(sp)
    802029a0:	f022                	sd	s0,32(sp)
    802029a2:	ec26                	sd	s1,24(sp)
    802029a4:	e84a                	sd	s2,16(sp)
    802029a6:	e44e                	sd	s3,8(sp)
    802029a8:	1800                	addi	s0,sp,48
    802029aa:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    802029ac:	00017497          	auipc	s1,0x17
    802029b0:	7d448493          	addi	s1,s1,2004 # 8021a180 <proc>
    802029b4:	00026997          	auipc	s3,0x26
    802029b8:	bec98993          	addi	s3,s3,-1044 # 802285a0 <bcache>
    acquire(&p->lock);
    802029bc:	8526                	mv	a0,s1
    802029be:	ffffe097          	auipc	ra,0xffffe
    802029c2:	d30080e7          	jalr	-720(ra) # 802006ee <acquire>
    if(p->pid == pid){
    802029c6:	5c9c                	lw	a5,56(s1)
    802029c8:	01278d63          	beq	a5,s2,802029e2 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    802029cc:	8526                	mv	a0,s1
    802029ce:	ffffe097          	auipc	ra,0xffffe
    802029d2:	d74080e7          	jalr	-652(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    802029d6:	49048493          	addi	s1,s1,1168
    802029da:	ff3491e3          	bne	s1,s3,802029bc <kill+0x20>
  }
  return -1;
    802029de:	557d                	li	a0,-1
    802029e0:	a821                	j	802029f8 <kill+0x5c>
      p->killed = 1;
    802029e2:	4785                	li	a5,1
    802029e4:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    802029e6:	4c98                	lw	a4,24(s1)
    802029e8:	00f70f63          	beq	a4,a5,80202a06 <kill+0x6a>
      release(&p->lock);
    802029ec:	8526                	mv	a0,s1
    802029ee:	ffffe097          	auipc	ra,0xffffe
    802029f2:	d54080e7          	jalr	-684(ra) # 80200742 <release>
      return 0;
    802029f6:	4501                	li	a0,0
}
    802029f8:	70a2                	ld	ra,40(sp)
    802029fa:	7402                	ld	s0,32(sp)
    802029fc:	64e2                	ld	s1,24(sp)
    802029fe:	6942                	ld	s2,16(sp)
    80202a00:	69a2                	ld	s3,8(sp)
    80202a02:	6145                	addi	sp,sp,48
    80202a04:	8082                	ret
        p->state = RUNNABLE;
    80202a06:	4789                	li	a5,2
    80202a08:	cc9c                	sw	a5,24(s1)
    80202a0a:	b7cd                	j	802029ec <kill+0x50>

0000000080202a0c <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80202a0c:	1101                	addi	sp,sp,-32
    80202a0e:	ec06                	sd	ra,24(sp)
    80202a10:	e822                	sd	s0,16(sp)
    80202a12:	e426                	sd	s1,8(sp)
    80202a14:	1000                	addi	s0,sp,32
    80202a16:	84aa                	mv	s1,a0
    80202a18:	852e                	mv	a0,a1
    80202a1a:	85b2                	mv	a1,a2
    80202a1c:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    80202a1e:	c891                	beqz	s1,80202a32 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202a20:	fffff097          	auipc	ra,0xfffff
    80202a24:	9ae080e7          	jalr	-1618(ra) # 802013ce <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80202a28:	60e2                	ld	ra,24(sp)
    80202a2a:	6442                	ld	s0,16(sp)
    80202a2c:	64a2                	ld	s1,8(sp)
    80202a2e:	6105                	addi	sp,sp,32
    80202a30:	8082                	ret
    memmove((char *)dst, src, len);
    80202a32:	0006861b          	sext.w	a2,a3
    80202a36:	ffffe097          	auipc	ra,0xffffe
    80202a3a:	db0080e7          	jalr	-592(ra) # 802007e6 <memmove>
    return 0;
    80202a3e:	8526                	mv	a0,s1
    80202a40:	b7e5                	j	80202a28 <either_copyout+0x1c>

0000000080202a42 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    80202a42:	1101                	addi	sp,sp,-32
    80202a44:	ec06                	sd	ra,24(sp)
    80202a46:	e822                	sd	s0,16(sp)
    80202a48:	e426                	sd	s1,8(sp)
    80202a4a:	1000                	addi	s0,sp,32
    80202a4c:	84ae                	mv	s1,a1
    80202a4e:	85b2                	mv	a1,a2
    80202a50:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    80202a52:	c891                	beqz	s1,80202a66 <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    80202a54:	fffff097          	auipc	ra,0xfffff
    80202a58:	a46080e7          	jalr	-1466(ra) # 8020149a <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    80202a5c:	60e2                	ld	ra,24(sp)
    80202a5e:	6442                	ld	s0,16(sp)
    80202a60:	64a2                	ld	s1,8(sp)
    80202a62:	6105                	addi	sp,sp,32
    80202a64:	8082                	ret
    memmove(dst, (char*)src, len);
    80202a66:	0006861b          	sext.w	a2,a3
    80202a6a:	ffffe097          	auipc	ra,0xffffe
    80202a6e:	d7c080e7          	jalr	-644(ra) # 802007e6 <memmove>
    return 0;
    80202a72:	8526                	mv	a0,s1
    80202a74:	b7e5                	j	80202a5c <either_copyin+0x1a>

0000000080202a76 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    80202a76:	715d                	addi	sp,sp,-80
    80202a78:	e486                	sd	ra,72(sp)
    80202a7a:	e0a2                	sd	s0,64(sp)
    80202a7c:	fc26                	sd	s1,56(sp)
    80202a7e:	f84a                	sd	s2,48(sp)
    80202a80:	f44e                	sd	s3,40(sp)
    80202a82:	f052                	sd	s4,32(sp)
    80202a84:	ec56                	sd	s5,24(sp)
    80202a86:	e85a                	sd	s6,16(sp)
    80202a88:	e45e                	sd	s7,8(sp)
    80202a8a:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    80202a8c:	00008517          	auipc	a0,0x8
    80202a90:	c2450513          	addi	a0,a0,-988 # 8020a6b0 <etext+0x6b0>
    80202a94:	ffffd097          	auipc	ra,0xffffd
    80202a98:	6fa080e7          	jalr	1786(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202a9c:	00018497          	auipc	s1,0x18
    80202aa0:	84448493          	addi	s1,s1,-1980 # 8021a2e0 <proc+0x160>
    80202aa4:	00026917          	auipc	s2,0x26
    80202aa8:	c5c90913          	addi	s2,s2,-932 # 80228700 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202aac:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    80202aae:	00008997          	auipc	s3,0x8
    80202ab2:	bfa98993          	addi	s3,s3,-1030 # 8020a6a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202ab6:	00008a97          	auipc	s5,0x8
    80202aba:	c12a8a93          	addi	s5,s5,-1006 # 8020a6c8 <etext+0x6c8>
    printf("\n");
    80202abe:	00007a17          	auipc	s4,0x7
    80202ac2:	562a0a13          	addi	s4,s4,1378 # 8020a020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202ac6:	0000cb97          	auipc	s7,0xc
    80202aca:	5a2b8b93          	addi	s7,s7,1442 # 8020f068 <states.0>
    80202ace:	a01d                	j	80202af4 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202ad0:	ee86b703          	ld	a4,-280(a3)
    80202ad4:	ed86a583          	lw	a1,-296(a3)
    80202ad8:	8556                	mv	a0,s5
    80202ada:	ffffd097          	auipc	ra,0xffffd
    80202ade:	6b4080e7          	jalr	1716(ra) # 8020018e <printf>
    printf("\n");
    80202ae2:	8552                	mv	a0,s4
    80202ae4:	ffffd097          	auipc	ra,0xffffd
    80202ae8:	6aa080e7          	jalr	1706(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202aec:	49048493          	addi	s1,s1,1168
    80202af0:	03248263          	beq	s1,s2,80202b14 <procdump+0x9e>
    if(p->state == UNUSED)
    80202af4:	86a6                	mv	a3,s1
    80202af6:	eb84a783          	lw	a5,-328(s1)
    80202afa:	dbed                	beqz	a5,80202aec <procdump+0x76>
      state = "???";
    80202afc:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202afe:	fcfb69e3          	bltu	s6,a5,80202ad0 <procdump+0x5a>
    80202b02:	02079713          	slli	a4,a5,0x20
    80202b06:	01d75793          	srli	a5,a4,0x1d
    80202b0a:	97de                	add	a5,a5,s7
    80202b0c:	6390                	ld	a2,0(a5)
    80202b0e:	f269                	bnez	a2,80202ad0 <procdump+0x5a>
      state = "???";
    80202b10:	864e                	mv	a2,s3
    80202b12:	bf7d                	j	80202ad0 <procdump+0x5a>
  }
}
    80202b14:	60a6                	ld	ra,72(sp)
    80202b16:	6406                	ld	s0,64(sp)
    80202b18:	74e2                	ld	s1,56(sp)
    80202b1a:	7942                	ld	s2,48(sp)
    80202b1c:	79a2                	ld	s3,40(sp)
    80202b1e:	7a02                	ld	s4,32(sp)
    80202b20:	6ae2                	ld	s5,24(sp)
    80202b22:	6b42                	ld	s6,16(sp)
    80202b24:	6ba2                	ld	s7,8(sp)
    80202b26:	6161                	addi	sp,sp,80
    80202b28:	8082                	ret

0000000080202b2a <procnum>:

uint64
procnum(void)
{
    80202b2a:	1141                	addi	sp,sp,-16
    80202b2c:	e422                	sd	s0,8(sp)
    80202b2e:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80202b30:	00017797          	auipc	a5,0x17
    80202b34:	65078793          	addi	a5,a5,1616 # 8021a180 <proc>
  int num = 0;
    80202b38:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    80202b3a:	00026697          	auipc	a3,0x26
    80202b3e:	a6668693          	addi	a3,a3,-1434 # 802285a0 <bcache>
    80202b42:	a029                	j	80202b4c <procnum+0x22>
    80202b44:	49078793          	addi	a5,a5,1168
    80202b48:	00d78663          	beq	a5,a3,80202b54 <procnum+0x2a>
    if (p->state != UNUSED) {
    80202b4c:	4f98                	lw	a4,24(a5)
    80202b4e:	db7d                	beqz	a4,80202b44 <procnum+0x1a>
      num++;
    80202b50:	2505                	addiw	a0,a0,1
    80202b52:	bfcd                	j	80202b44 <procnum+0x1a>
    }
  }

  return num;
}
    80202b54:	6422                	ld	s0,8(sp)
    80202b56:	0141                	addi	sp,sp,16
    80202b58:	8082                	ret

0000000080202b5a <wait4>:

int
wait4(int pid, uint64 addr, int options)
{
    80202b5a:	7159                	addi	sp,sp,-112
    80202b5c:	f486                	sd	ra,104(sp)
    80202b5e:	f0a2                	sd	s0,96(sp)
    80202b60:	eca6                	sd	s1,88(sp)
    80202b62:	e8ca                	sd	s2,80(sp)
    80202b64:	e4ce                	sd	s3,72(sp)
    80202b66:	e0d2                	sd	s4,64(sp)
    80202b68:	fc56                	sd	s5,56(sp)
    80202b6a:	f85a                	sd	s6,48(sp)
    80202b6c:	f45e                	sd	s7,40(sp)
    80202b6e:	f062                	sd	s8,32(sp)
    80202b70:	ec66                	sd	s9,24(sp)
    80202b72:	e86a                	sd	s10,16(sp)
    80202b74:	1880                	addi	s0,sp,112
    80202b76:	8a2a                	mv	s4,a0
    80202b78:	8c2e                	mv	s8,a1
    80202b7a:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    80202b7c:	fffff097          	auipc	ra,0xfffff
    80202b80:	1b4080e7          	jalr	436(ra) # 80201d30 <myproc>
    80202b84:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    80202b86:	ffffe097          	auipc	ra,0xffffe
    80202b8a:	b68080e7          	jalr	-1176(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    80202b8e:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    80202b90:	4a91                	li	s5,4
        havekids = 1;
    80202b92:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    80202b94:	00026997          	auipc	s3,0x26
    80202b98:	a0c98993          	addi	s3,s3,-1524 # 802285a0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    80202b9c:	001bfb93          	andi	s7,s7,1
    80202ba0:	a0f1                	j	80202c6c <wait4+0x112>
        acquire(&np->lock);
    80202ba2:	8526                	mv	a0,s1
    80202ba4:	ffffe097          	auipc	ra,0xffffe
    80202ba8:	b4a080e7          	jalr	-1206(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202bac:	4c9c                	lw	a5,24(s1)
    80202bae:	03578563          	beq	a5,s5,80202bd8 <wait4+0x7e>
        release(&np->lock);
    80202bb2:	8526                	mv	a0,s1
    80202bb4:	ffffe097          	auipc	ra,0xffffe
    80202bb8:	b8e080e7          	jalr	-1138(ra) # 80200742 <release>
        havekids = 1;
    80202bbc:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    80202bbe:	49048493          	addi	s1,s1,1168
    80202bc2:	09348863          	beq	s1,s3,80202c52 <wait4+0xf8>
      if(np->parent == p){
    80202bc6:	709c                	ld	a5,32(s1)
    80202bc8:	ff279be3          	bne	a5,s2,80202bbe <wait4+0x64>
        if(pid > 0 && np->pid != pid)
    80202bcc:	fd405be3          	blez	s4,80202ba2 <wait4+0x48>
    80202bd0:	5c9c                	lw	a5,56(s1)
    80202bd2:	fd4788e3          	beq	a5,s4,80202ba2 <wait4+0x48>
    80202bd6:	b7e5                	j	80202bbe <wait4+0x64>
          kidpid = np->pid;
    80202bd8:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    80202bdc:	58dc                	lw	a5,52(s1)
    80202bde:	0087979b          	slliw	a5,a5,0x8
    80202be2:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    80202be6:	000c0c63          	beqz	s8,80202bfe <wait4+0xa4>
    80202bea:	4611                	li	a2,4
    80202bec:	f9c40593          	addi	a1,s0,-100
    80202bf0:	8562                	mv	a0,s8
    80202bf2:	ffffe097          	auipc	ra,0xffffe
    80202bf6:	7dc080e7          	jalr	2012(ra) # 802013ce <copyout2>
    80202bfa:	04054063          	bltz	a0,80202c3a <wait4+0xe0>
          freeproc(np);
    80202bfe:	8526                	mv	a0,s1
    80202c00:	fffff097          	auipc	ra,0xfffff
    80202c04:	302080e7          	jalr	770(ra) # 80201f02 <freeproc>
          release(&np->lock);
    80202c08:	8526                	mv	a0,s1
    80202c0a:	ffffe097          	auipc	ra,0xffffe
    80202c0e:	b38080e7          	jalr	-1224(ra) # 80200742 <release>
          release(&p->lock);
    80202c12:	854a                	mv	a0,s2
    80202c14:	ffffe097          	auipc	ra,0xffffe
    80202c18:	b2e080e7          	jalr	-1234(ra) # 80200742 <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    80202c1c:	856a                	mv	a0,s10
    80202c1e:	70a6                	ld	ra,104(sp)
    80202c20:	7406                	ld	s0,96(sp)
    80202c22:	64e6                	ld	s1,88(sp)
    80202c24:	6946                	ld	s2,80(sp)
    80202c26:	69a6                	ld	s3,72(sp)
    80202c28:	6a06                	ld	s4,64(sp)
    80202c2a:	7ae2                	ld	s5,56(sp)
    80202c2c:	7b42                	ld	s6,48(sp)
    80202c2e:	7ba2                	ld	s7,40(sp)
    80202c30:	7c02                	ld	s8,32(sp)
    80202c32:	6ce2                	ld	s9,24(sp)
    80202c34:	6d42                	ld	s10,16(sp)
    80202c36:	6165                	addi	sp,sp,112
    80202c38:	8082                	ret
            release(&np->lock);
    80202c3a:	8526                	mv	a0,s1
    80202c3c:	ffffe097          	auipc	ra,0xffffe
    80202c40:	b06080e7          	jalr	-1274(ra) # 80200742 <release>
            release(&p->lock);
    80202c44:	854a                	mv	a0,s2
    80202c46:	ffffe097          	auipc	ra,0xffffe
    80202c4a:	afc080e7          	jalr	-1284(ra) # 80200742 <release>
            return -1;
    80202c4e:	5d7d                	li	s10,-1
    80202c50:	b7f1                	j	80202c1c <wait4+0xc2>
    if(!havekids || p->killed){
    80202c52:	c31d                	beqz	a4,80202c78 <wait4+0x11e>
    80202c54:	03092d03          	lw	s10,48(s2)
    80202c58:	020d1063          	bnez	s10,80202c78 <wait4+0x11e>
    if(options & 1){
    80202c5c:	020b9563          	bnez	s7,80202c86 <wait4+0x12c>
    sleep(p, &p->lock);
    80202c60:	85ca                	mv	a1,s2
    80202c62:	854a                	mv	a0,s2
    80202c64:	00000097          	auipc	ra,0x0
    80202c68:	b4a080e7          	jalr	-1206(ra) # 802027ae <sleep>
    havekids = 0;
    80202c6c:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    80202c6e:	00017497          	auipc	s1,0x17
    80202c72:	51248493          	addi	s1,s1,1298 # 8021a180 <proc>
    80202c76:	bf81                	j	80202bc6 <wait4+0x6c>
      release(&p->lock);
    80202c78:	854a                	mv	a0,s2
    80202c7a:	ffffe097          	auipc	ra,0xffffe
    80202c7e:	ac8080e7          	jalr	-1336(ra) # 80200742 <release>
      return -1;
    80202c82:	5d7d                	li	s10,-1
    80202c84:	bf61                	j	80202c1c <wait4+0xc2>
        release(&p->lock);
    80202c86:	854a                	mv	a0,s2
    80202c88:	ffffe097          	auipc	ra,0xffffe
    80202c8c:	aba080e7          	jalr	-1350(ra) # 80200742 <release>
        return 0;
    80202c90:	b771                	j	80202c1c <wait4+0xc2>

0000000080202c92 <swtch>:
    80202c92:	00153023          	sd	ra,0(a0)
    80202c96:	00253423          	sd	sp,8(a0)
    80202c9a:	e900                	sd	s0,16(a0)
    80202c9c:	ed04                	sd	s1,24(a0)
    80202c9e:	03253023          	sd	s2,32(a0)
    80202ca2:	03353423          	sd	s3,40(a0)
    80202ca6:	03453823          	sd	s4,48(a0)
    80202caa:	03553c23          	sd	s5,56(a0)
    80202cae:	05653023          	sd	s6,64(a0)
    80202cb2:	05753423          	sd	s7,72(a0)
    80202cb6:	05853823          	sd	s8,80(a0)
    80202cba:	05953c23          	sd	s9,88(a0)
    80202cbe:	07a53023          	sd	s10,96(a0)
    80202cc2:	07b53423          	sd	s11,104(a0)
    80202cc6:	0005b083          	ld	ra,0(a1)
    80202cca:	0085b103          	ld	sp,8(a1)
    80202cce:	6980                	ld	s0,16(a1)
    80202cd0:	6d84                	ld	s1,24(a1)
    80202cd2:	0205b903          	ld	s2,32(a1)
    80202cd6:	0285b983          	ld	s3,40(a1)
    80202cda:	0305ba03          	ld	s4,48(a1)
    80202cde:	0385ba83          	ld	s5,56(a1)
    80202ce2:	0405bb03          	ld	s6,64(a1)
    80202ce6:	0485bb83          	ld	s7,72(a1)
    80202cea:	0505bc03          	ld	s8,80(a1)
    80202cee:	0585bc83          	ld	s9,88(a1)
    80202cf2:	0605bd03          	ld	s10,96(a1)
    80202cf6:	0685bd83          	ld	s11,104(a1)
    80202cfa:	8082                	ret

0000000080202cfc <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202cfc:	1141                	addi	sp,sp,-16
    80202cfe:	e406                	sd	ra,8(sp)
    80202d00:	e022                	sd	s0,0(sp)
    80202d02:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202d04:	0000e797          	auipc	a5,0xe
    80202d08:	3fc7b783          	ld	a5,1020(a5) # 80211100 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202d0c:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202d10:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202d14:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202d18:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202d1c:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202d20:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202d24:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202d28:	00004097          	auipc	ra,0x4
    80202d2c:	bee080e7          	jalr	-1042(ra) # 80206916 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202d30:	60a2                	ld	ra,8(sp)
    80202d32:	6402                	ld	s0,0(sp)
    80202d34:	0141                	addi	sp,sp,16
    80202d36:	8082                	ret

0000000080202d38 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202d38:	1141                	addi	sp,sp,-16
    80202d3a:	e406                	sd	ra,8(sp)
    80202d3c:	e022                	sd	s0,0(sp)
    80202d3e:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202d40:	fffff097          	auipc	ra,0xfffff
    80202d44:	ff0080e7          	jalr	-16(ra) # 80201d30 <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202d48:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202d4c:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202d4e:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202d52:	0000e697          	auipc	a3,0xe
    80202d56:	39e6b683          	ld	a3,926(a3) # 802110f0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202d5a:	0000e717          	auipc	a4,0xe
    80202d5e:	3c673703          	ld	a4,966(a4) # 80211120 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202d62:	8f15                	sub	a4,a4,a3
    80202d64:	040007b7          	lui	a5,0x4000
    80202d68:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202d6a:	07b2                	slli	a5,a5,0xc
    80202d6c:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202d6e:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202d72:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202d74:	18002673          	csrr	a2,satp
    80202d78:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202d7a:	7130                	ld	a2,96(a0)
    80202d7c:	6138                	ld	a4,64(a0)
    80202d7e:	6585                	lui	a1,0x1
    80202d80:	972e                	add	a4,a4,a1
    80202d82:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80202d84:	7138                	ld	a4,96(a0)
    80202d86:	00000617          	auipc	a2,0x0
    80202d8a:	0fc60613          	addi	a2,a2,252 # 80202e82 <usertrap>
    80202d8e:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202d90:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80202d92:	8612                	mv	a2,tp
    80202d94:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202d96:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202d9a:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202d9e:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202da2:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202da6:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202da8:	6f18                	ld	a4,24(a4)
    80202daa:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202dae:	692c                	ld	a1,80(a0)
    80202db0:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    80202db2:	0000e717          	auipc	a4,0xe
    80202db6:	34673703          	ld	a4,838(a4) # 802110f8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202dba:	8f15                	sub	a4,a4,a3
    80202dbc:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202dbe:	577d                	li	a4,-1
    80202dc0:	177e                	slli	a4,a4,0x3f
    80202dc2:	8dd9                	or	a1,a1,a4
    80202dc4:	02000537          	lui	a0,0x2000
    80202dc8:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202dca:	0536                	slli	a0,a0,0xd
    80202dcc:	9782                	jalr	a5
}
    80202dce:	60a2                	ld	ra,8(sp)
    80202dd0:	6402                	ld	s0,0(sp)
    80202dd2:	0141                	addi	sp,sp,16
    80202dd4:	8082                	ret

0000000080202dd6 <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202dd6:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202dda:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202ddc:	0a07d263          	bgez	a5,80202e80 <devintr+0xaa>
int devintr(void) {
    80202de0:	1101                	addi	sp,sp,-32
    80202de2:	ec06                	sd	ra,24(sp)
    80202de4:	e822                	sd	s0,16(sp)
    80202de6:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202de8:	0ff7f713          	zext.b	a4,a5
    80202dec:	46a5                	li	a3,9
    80202dee:	00d70c63          	beq	a4,a3,80202e06 <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    80202df2:	577d                	li	a4,-1
    80202df4:	177e                	slli	a4,a4,0x3f
    80202df6:	0715                	addi	a4,a4,5
	else { return 0;}
    80202df8:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202dfa:	06e78d63          	beq	a5,a4,80202e74 <devintr+0x9e>
}
    80202dfe:	60e2                	ld	ra,24(sp)
    80202e00:	6442                	ld	s0,16(sp)
    80202e02:	6105                	addi	sp,sp,32
    80202e04:	8082                	ret
    80202e06:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202e08:	00005097          	auipc	ra,0x5
    80202e0c:	668080e7          	jalr	1640(ra) # 80208470 <plic_claim>
    80202e10:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202e12:	47a9                	li	a5,10
    80202e14:	00f50963          	beq	a0,a5,80202e26 <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202e18:	4785                	li	a5,1
    80202e1a:	02f50e63          	beq	a0,a5,80202e56 <devintr+0x80>
		return 1;
    80202e1e:	4505                	li	a0,1
		else if (irq) {
    80202e20:	e0a1                	bnez	s1,80202e60 <devintr+0x8a>
    80202e22:	64a2                	ld	s1,8(sp)
    80202e24:	bfe9                	j	80202dfe <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202e26:	4501                	li	a0,0
    80202e28:	4581                	li	a1,0
    80202e2a:	4601                	li	a2,0
    80202e2c:	4681                	li	a3,0
    80202e2e:	4889                	li	a7,2
    80202e30:	00000073          	ecall
    80202e34:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202e36:	57fd                	li	a5,-1
    80202e38:	00f51a63          	bne	a0,a5,80202e4c <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202e3c:	8526                	mv	a0,s1
    80202e3e:	00005097          	auipc	ra,0x5
    80202e42:	65c080e7          	jalr	1628(ra) # 8020849a <plic_complete>
		return 1;
    80202e46:	4505                	li	a0,1
    80202e48:	64a2                	ld	s1,8(sp)
    80202e4a:	bf55                	j	80202dfe <devintr+0x28>
				consoleintr(c);
    80202e4c:	00006097          	auipc	ra,0x6
    80202e50:	870080e7          	jalr	-1936(ra) # 802086bc <consoleintr>
    80202e54:	b7e5                	j	80202e3c <devintr+0x66>
			disk_intr();
    80202e56:	00004097          	auipc	ra,0x4
    80202e5a:	b80080e7          	jalr	-1152(ra) # 802069d6 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202e5e:	bff9                	j	80202e3c <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    80202e60:	85a6                	mv	a1,s1
    80202e62:	00008517          	auipc	a0,0x8
    80202e66:	89e50513          	addi	a0,a0,-1890 # 8020a700 <etext+0x700>
    80202e6a:	ffffd097          	auipc	ra,0xffffd
    80202e6e:	324080e7          	jalr	804(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    80202e72:	b7e9                	j	80202e3c <devintr+0x66>
		timer_tick();
    80202e74:	00004097          	auipc	ra,0x4
    80202e78:	ac8080e7          	jalr	-1336(ra) # 8020693c <timer_tick>
		return 2;
    80202e7c:	4509                	li	a0,2
    80202e7e:	b741                	j	80202dfe <devintr+0x28>
}
    80202e80:	8082                	ret

0000000080202e82 <usertrap>:
{
    80202e82:	7139                	addi	sp,sp,-64
    80202e84:	fc06                	sd	ra,56(sp)
    80202e86:	f822                	sd	s0,48(sp)
    80202e88:	0080                	addi	s0,sp,64
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202e8a:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202e8e:	1007f793          	andi	a5,a5,256
    80202e92:	e7a5                	bnez	a5,80202efa <usertrap+0x78>
    80202e94:	f426                	sd	s1,40(sp)
    80202e96:	f04a                	sd	s2,32(sp)
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202e98:	0000e797          	auipc	a5,0xe
    80202e9c:	2687b783          	ld	a5,616(a5) # 80211100 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202ea0:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202ea4:	fffff097          	auipc	ra,0xfffff
    80202ea8:	e8c080e7          	jalr	-372(ra) # 80201d30 <myproc>
    80202eac:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202eae:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202eb0:	14102773          	csrr	a4,sepc
    80202eb4:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202eb6:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202eba:	47a1                	li	a5,8
    80202ebc:	06f71263          	bne	a4,a5,80202f20 <usertrap+0x9e>
    if(p->killed)
    80202ec0:	591c                	lw	a5,48(a0)
    80202ec2:	eba9                	bnez	a5,80202f14 <usertrap+0x92>
    p->trapframe->epc += 4;
    80202ec4:	70b8                	ld	a4,96(s1)
    80202ec6:	6f1c                	ld	a5,24(a4)
    80202ec8:	0791                	addi	a5,a5,4
    80202eca:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ecc:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202ed0:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202ed4:	10079073          	csrw	sstatus,a5
    syscall();
    80202ed8:	00000097          	auipc	ra,0x0
    80202edc:	78a080e7          	jalr	1930(ra) # 80203662 <syscall>
  if(p->killed)
    80202ee0:	589c                	lw	a5,48(s1)
    80202ee2:	26079263          	bnez	a5,80203146 <usertrap+0x2c4>
  usertrapret();
    80202ee6:	00000097          	auipc	ra,0x0
    80202eea:	e52080e7          	jalr	-430(ra) # 80202d38 <usertrapret>
    80202eee:	74a2                	ld	s1,40(sp)
    80202ef0:	7902                	ld	s2,32(sp)
}
    80202ef2:	70e2                	ld	ra,56(sp)
    80202ef4:	7442                	ld	s0,48(sp)
    80202ef6:	6121                	addi	sp,sp,64
    80202ef8:	8082                	ret
    80202efa:	f426                	sd	s1,40(sp)
    80202efc:	f04a                	sd	s2,32(sp)
    80202efe:	ec4e                	sd	s3,24(sp)
    80202f00:	e852                	sd	s4,16(sp)
    80202f02:	e456                	sd	s5,8(sp)
    panic("usertrap: not from user mode");
    80202f04:	00008517          	auipc	a0,0x8
    80202f08:	81c50513          	addi	a0,a0,-2020 # 8020a720 <etext+0x720>
    80202f0c:	ffffd097          	auipc	ra,0xffffd
    80202f10:	238080e7          	jalr	568(ra) # 80200144 <panic>
      exit(-1);
    80202f14:	557d                	li	a0,-1
    80202f16:	fffff097          	auipc	ra,0xfffff
    80202f1a:	69c080e7          	jalr	1692(ra) # 802025b2 <exit>
    80202f1e:	b75d                	j	80202ec4 <usertrap+0x42>
  } else if((which_dev = devintr()) != 0){
    80202f20:	00000097          	auipc	ra,0x0
    80202f24:	eb6080e7          	jalr	-330(ra) # 80202dd6 <devintr>
    80202f28:	892a                	mv	s2,a0
    80202f2a:	20051b63          	bnez	a0,80203140 <usertrap+0x2be>
    80202f2e:	ec4e                	sd	s3,24(sp)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202f30:	14202573          	csrr	a0,scause
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202f34:	143029f3          	csrr	s3,stval
    if (scause == 12 || scause == 13 || scause == 15) {
    80202f38:	ff450713          	addi	a4,a0,-12
    80202f3c:	4785                	li	a5,1
    80202f3e:	00e7f563          	bgeu	a5,a4,80202f48 <usertrap+0xc6>
    80202f42:	47bd                	li	a5,15
    80202f44:	1af51563          	bne	a0,a5,802030ee <usertrap+0x26c>
    80202f48:	19048793          	addi	a5,s1,400
{
    80202f4c:	874a                	mv	a4,s2
      for (int i = 0; i < NVMA; i++) {
    80202f4e:	45c1                	li	a1,16
    80202f50:	a025                	j	80202f78 <usertrap+0xf6>
    80202f52:	6a42                	ld	s4,16(sp)
        printf("usertrap(): segfault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202f54:	86ce                	mv	a3,s3
    80202f56:	16048613          	addi	a2,s1,352
    80202f5a:	5c8c                	lw	a1,56(s1)
    80202f5c:	00007517          	auipc	a0,0x7
    80202f60:	7e450513          	addi	a0,a0,2020 # 8020a740 <etext+0x740>
    80202f64:	ffffd097          	auipc	ra,0xffffd
    80202f68:	22a080e7          	jalr	554(ra) # 8020018e <printf>
        p->killed = 1;
    80202f6c:	aa55                	j	80203120 <usertrap+0x29e>
      for (int i = 0; i < NVMA; i++) {
    80202f6e:	2705                	addiw	a4,a4,1
    80202f70:	03078793          	addi	a5,a5,48
    80202f74:	feb700e3          	beq	a4,a1,80202f54 <usertrap+0xd2>
        if (p->vmas[i].valid && stval >= p->vmas[i].start && stval < p->vmas[i].end) {
    80202f78:	4394                	lw	a3,0(a5)
    80202f7a:	daf5                	beqz	a3,80202f6e <usertrap+0xec>
    80202f7c:	6794                	ld	a3,8(a5)
    80202f7e:	fed9e8e3          	bltu	s3,a3,80202f6e <usertrap+0xec>
    80202f82:	6b94                	ld	a3,16(a5)
    80202f84:	fed9f5e3          	bgeu	s3,a3,80202f6e <usertrap+0xec>
    80202f88:	e852                	sd	s4,16(sp)
          v = &p->vmas[i];
    80202f8a:	00171a13          	slli	s4,a4,0x1
    80202f8e:	9a3a                	add	s4,s4,a4
    80202f90:	0a12                	slli	s4,s4,0x4
    80202f92:	190a0a13          	addi	s4,s4,400
    80202f96:	9a26                	add	s4,s4,s1
      if (v == 0) {
    80202f98:	fa0a0de3          	beqz	s4,80202f52 <usertrap+0xd0>
        if (
    80202f9c:	47b1                	li	a5,12
    80202f9e:	02f50763          	beq	a0,a5,80202fcc <usertrap+0x14a>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202fa2:	47b5                	li	a5,13
    80202fa4:	02f50a63          	beq	a0,a5,80202fd8 <usertrap+0x156>
          (scause == 15 && !(v->prot & PROT_WRITE))      // 写缺页，但 VMA 不可写
    80202fa8:	018a2783          	lw	a5,24(s4)
    80202fac:	8b89                	andi	a5,a5,2
    80202fae:	eb9d                	bnez	a5,80202fe4 <usertrap+0x162>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202fb0:	86ce                	mv	a3,s3
    80202fb2:	16048613          	addi	a2,s1,352
    80202fb6:	5c8c                	lw	a1,56(s1)
    80202fb8:	00007517          	auipc	a0,0x7
    80202fbc:	7b050513          	addi	a0,a0,1968 # 8020a768 <etext+0x768>
    80202fc0:	ffffd097          	auipc	ra,0xffffd
    80202fc4:	1ce080e7          	jalr	462(ra) # 8020018e <printf>
          p->killed = 1;
    80202fc8:	6a42                	ld	s4,16(sp)
    80202fca:	aa99                	j	80203120 <usertrap+0x29e>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202fcc:	018a2783          	lw	a5,24(s4)
    80202fd0:	8b91                	andi	a5,a5,4
    80202fd2:	dff9                	beqz	a5,80202fb0 <usertrap+0x12e>
    80202fd4:	e456                	sd	s5,8(sp)
    80202fd6:	a801                	j	80202fe6 <usertrap+0x164>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202fd8:	018a2783          	lw	a5,24(s4)
    80202fdc:	8b85                	andi	a5,a5,1
    80202fde:	dbe9                	beqz	a5,80202fb0 <usertrap+0x12e>
    80202fe0:	e456                	sd	s5,8(sp)
    80202fe2:	a011                	j	80202fe6 <usertrap+0x164>
    80202fe4:	e456                	sd	s5,8(sp)
          char* mem = kalloc(); // 分配一页物理内存
    80202fe6:	ffffd097          	auipc	ra,0xffffd
    80202fea:	59c080e7          	jalr	1436(ra) # 80200582 <kalloc>
    80202fee:	8aaa                	mv	s5,a0
          if (mem == 0) {
    80202ff0:	c945                	beqz	a0,802030a0 <usertrap+0x21e>
          uint64 va_page_start = PGROUNDDOWN(stval); // 计算缺页所在页的起始地址
    80202ff2:	77fd                	lui	a5,0xfffff
    80202ff4:	00f9f9b3          	and	s3,s3,a5
            memset(mem, 0, PGSIZE); 
    80202ff8:	6605                	lui	a2,0x1
    80202ffa:	4581                	li	a1,0
    80202ffc:	ffffd097          	auipc	ra,0xffffd
    80203000:	78e080e7          	jalr	1934(ra) # 8020078a <memset>
            if (v->vm_file) {
    80203004:	020a3783          	ld	a5,32(s4)
    80203008:	cbb1                	beqz	a5,8020305c <usertrap+0x1da>
              elock(v->vm_file->ep); // 必须加锁
    8020300a:	6f88                	ld	a0,24(a5)
    8020300c:	00005097          	auipc	ra,0x5
    80203010:	ba4080e7          	jalr	-1116(ra) # 80207bb0 <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80203014:	028a3783          	ld	a5,40(s4)
    80203018:	97ce                	add	a5,a5,s3
    8020301a:	008a3683          	ld	a3,8(s4)
              v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    8020301e:	020a3703          	ld	a4,32(s4)
    80203022:	6f18                	ld	a4,24(a4)
    80203024:	10472603          	lw	a2,260(a4)
    80203028:	10c72623          	sw	a2,268(a4)
              v->vm_file->ep->clus_cnt = 0;
    8020302c:	020a3703          	ld	a4,32(s4)
    80203030:	6f18                	ld	a4,24(a4)
    80203032:	10072823          	sw	zero,272(a4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80203036:	020a3503          	ld	a0,32(s4)
    8020303a:	6705                	lui	a4,0x1
    8020303c:	40d786bb          	subw	a3,a5,a3
    80203040:	8656                	mv	a2,s5
    80203042:	4581                	li	a1,0
    80203044:	6d08                	ld	a0,24(a0)
    80203046:	00004097          	auipc	ra,0x4
    8020304a:	230080e7          	jalr	560(ra) # 80207276 <eread>
              eunlock(v->vm_file->ep);
    8020304e:	020a3783          	ld	a5,32(s4)
    80203052:	6f88                	ld	a0,24(a5)
    80203054:	00005097          	auipc	ra,0x5
    80203058:	b92080e7          	jalr	-1134(ra) # 80207be6 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    8020305c:	018a2783          	lw	a5,24(s4)
    80203060:	0017f713          	andi	a4,a5,1
    80203064:	4a4d                	li	s4,19
    80203066:	e311                	bnez	a4,8020306a <usertrap+0x1e8>
            int pte_flags = PTE_U | PTE_V; // PTE_V 必须有，PTE_U 表示用户态可访问
    80203068:	4a45                	li	s4,17
            if (v->prot & PROT_WRITE) pte_flags |= PTE_W;
    8020306a:	0027f713          	andi	a4,a5,2
    8020306e:	c319                	beqz	a4,80203074 <usertrap+0x1f2>
    80203070:	004a6a13          	ori	s4,s4,4
            if (v->prot & PROT_EXEC) pte_flags |= PTE_X;
    80203074:	8b91                	andi	a5,a5,4
    80203076:	c399                	beqz	a5,8020307c <usertrap+0x1fa>
    80203078:	008a6a13          	ori	s4,s4,8
            if (mappages(p->pagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags) != 0) {
    8020307c:	8752                	mv	a4,s4
    8020307e:	86d6                	mv	a3,s5
    80203080:	6605                	lui	a2,0x1
    80203082:	85ce                	mv	a1,s3
    80203084:	68a8                	ld	a0,80(s1)
    80203086:	ffffe097          	auipc	ra,0xffffe
    8020308a:	c02080e7          	jalr	-1022(ra) # 80200c88 <mappages>
    8020308e:	c505                	beqz	a0,802030b6 <usertrap+0x234>
              kfree(mem);
    80203090:	8556                	mv	a0,s5
    80203092:	ffffd097          	auipc	ra,0xffffd
    80203096:	3d6080e7          	jalr	982(ra) # 80200468 <kfree>
              p->killed = 1;
    8020309a:	6a42                	ld	s4,16(sp)
    8020309c:	6aa2                	ld	s5,8(sp)
    8020309e:	a049                	j	80203120 <usertrap+0x29e>
            printf("usertrap(): out of memory\n");
    802030a0:	00007517          	auipc	a0,0x7
    802030a4:	6f850513          	addi	a0,a0,1784 # 8020a798 <etext+0x798>
    802030a8:	ffffd097          	auipc	ra,0xffffd
    802030ac:	0e6080e7          	jalr	230(ra) # 8020018e <printf>
            p->killed = 1;
    802030b0:	6a42                	ld	s4,16(sp)
    802030b2:	6aa2                	ld	s5,8(sp)
    802030b4:	a0b5                	j	80203120 <usertrap+0x29e>
            else if (mappages(p->kpagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags & ~PTE_U) != 0) {
    802030b6:	fefa7713          	andi	a4,s4,-17
    802030ba:	86d6                	mv	a3,s5
    802030bc:	6605                	lui	a2,0x1
    802030be:	85ce                	mv	a1,s3
    802030c0:	6ca8                	ld	a0,88(s1)
    802030c2:	ffffe097          	auipc	ra,0xffffe
    802030c6:	bc6080e7          	jalr	-1082(ra) # 80200c88 <mappages>
    802030ca:	e519                	bnez	a0,802030d8 <usertrap+0x256>
  asm volatile("sfence.vma");
    802030cc:	12000073          	sfence.vma
}
    802030d0:	69e2                	ld	s3,24(sp)
    802030d2:	6a42                	ld	s4,16(sp)
    802030d4:	6aa2                	ld	s5,8(sp)
    802030d6:	b529                	j	80202ee0 <usertrap+0x5e>
              vmunmap(p->pagetable, va_page_start, 1, 1); 
    802030d8:	4685                	li	a3,1
    802030da:	4605                	li	a2,1
    802030dc:	85ce                	mv	a1,s3
    802030de:	68a8                	ld	a0,80(s1)
    802030e0:	ffffe097          	auipc	ra,0xffffe
    802030e4:	d62080e7          	jalr	-670(ra) # 80200e42 <vmunmap>
              p->killed = 1;
    802030e8:	6a42                	ld	s4,16(sp)
    802030ea:	6aa2                	ld	s5,8(sp)
    802030ec:	a815                	j	80203120 <usertrap+0x29e>
  asm volatile("csrr %0, scause" : "=r" (x) );
    802030ee:	142025f3          	csrr	a1,scause
      printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    802030f2:	16048693          	addi	a3,s1,352
    802030f6:	5c90                	lw	a2,56(s1)
    802030f8:	00007517          	auipc	a0,0x7
    802030fc:	6c050513          	addi	a0,a0,1728 # 8020a7b8 <etext+0x7b8>
    80203100:	ffffd097          	auipc	ra,0xffffd
    80203104:	08e080e7          	jalr	142(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80203108:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    8020310c:	14302673          	csrr	a2,stval
      printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80203110:	00007517          	auipc	a0,0x7
    80203114:	6d850513          	addi	a0,a0,1752 # 8020a7e8 <etext+0x7e8>
    80203118:	ffffd097          	auipc	ra,0xffffd
    8020311c:	076080e7          	jalr	118(ra) # 8020018e <printf>
            p->killed = 1;
    80203120:	4785                	li	a5,1
    80203122:	d89c                	sw	a5,48(s1)
  if(p->killed)
    80203124:	69e2                	ld	s3,24(sp)
    exit(-1);
    80203126:	557d                	li	a0,-1
    80203128:	fffff097          	auipc	ra,0xfffff
    8020312c:	48a080e7          	jalr	1162(ra) # 802025b2 <exit>
  if(which_dev == 2) {
    80203130:	4789                	li	a5,2
    80203132:	daf91ae3          	bne	s2,a5,80202ee6 <usertrap+0x64>
    mlfq_on_timer_tick();
    80203136:	fffff097          	auipc	ra,0xfffff
    8020313a:	5c6080e7          	jalr	1478(ra) # 802026fc <mlfq_on_timer_tick>
    8020313e:	b365                	j	80202ee6 <usertrap+0x64>
  if(p->killed)
    80203140:	589c                	lw	a5,48(s1)
    80203142:	d7fd                	beqz	a5,80203130 <usertrap+0x2ae>
    80203144:	b7cd                	j	80203126 <usertrap+0x2a4>
    80203146:	4901                	li	s2,0
    80203148:	bff9                	j	80203126 <usertrap+0x2a4>

000000008020314a <kerneltrap>:
kerneltrap() {
    8020314a:	7179                	addi	sp,sp,-48
    8020314c:	f406                	sd	ra,40(sp)
    8020314e:	f022                	sd	s0,32(sp)
    80203150:	ec26                	sd	s1,24(sp)
    80203152:	e84a                	sd	s2,16(sp)
    80203154:	e44e                	sd	s3,8(sp)
    80203156:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80203158:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020315c:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80203160:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80203164:	1004f793          	andi	a5,s1,256
    80203168:	cb85                	beqz	a5,80203198 <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020316a:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    8020316e:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80203170:	ef85                	bnez	a5,802031a8 <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80203172:	00000097          	auipc	ra,0x0
    80203176:	c64080e7          	jalr	-924(ra) # 80202dd6 <devintr>
    8020317a:	cd1d                	beqz	a0,802031b8 <kerneltrap+0x6e>
  if(which_dev == 2) {
    8020317c:	4789                	li	a5,2
    8020317e:	08f50b63          	beq	a0,a5,80203214 <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80203182:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80203186:	10049073          	csrw	sstatus,s1
}
    8020318a:	70a2                	ld	ra,40(sp)
    8020318c:	7402                	ld	s0,32(sp)
    8020318e:	64e2                	ld	s1,24(sp)
    80203190:	6942                	ld	s2,16(sp)
    80203192:	69a2                	ld	s3,8(sp)
    80203194:	6145                	addi	sp,sp,48
    80203196:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80203198:	00007517          	auipc	a0,0x7
    8020319c:	67050513          	addi	a0,a0,1648 # 8020a808 <etext+0x808>
    802031a0:	ffffd097          	auipc	ra,0xffffd
    802031a4:	fa4080e7          	jalr	-92(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    802031a8:	00007517          	auipc	a0,0x7
    802031ac:	68850513          	addi	a0,a0,1672 # 8020a830 <etext+0x830>
    802031b0:	ffffd097          	auipc	ra,0xffffd
    802031b4:	f94080e7          	jalr	-108(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    802031b8:	85ce                	mv	a1,s3
    802031ba:	00007517          	auipc	a0,0x7
    802031be:	69650513          	addi	a0,a0,1686 # 8020a850 <etext+0x850>
    802031c2:	ffffd097          	auipc	ra,0xffffd
    802031c6:	fcc080e7          	jalr	-52(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    802031ca:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    802031ce:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    802031d2:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    802031d4:	00007517          	auipc	a0,0x7
    802031d8:	68c50513          	addi	a0,a0,1676 # 8020a860 <etext+0x860>
    802031dc:	ffffd097          	auipc	ra,0xffffd
    802031e0:	fb2080e7          	jalr	-78(ra) # 8020018e <printf>
    struct proc *p = myproc();
    802031e4:	fffff097          	auipc	ra,0xfffff
    802031e8:	b4c080e7          	jalr	-1204(ra) # 80201d30 <myproc>
    if (p != 0) {
    802031ec:	cd01                	beqz	a0,80203204 <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    802031ee:	16050613          	addi	a2,a0,352
    802031f2:	5d0c                	lw	a1,56(a0)
    802031f4:	00007517          	auipc	a0,0x7
    802031f8:	68c50513          	addi	a0,a0,1676 # 8020a880 <etext+0x880>
    802031fc:	ffffd097          	auipc	ra,0xffffd
    80203200:	f92080e7          	jalr	-110(ra) # 8020018e <printf>
    panic("kerneltrap");
    80203204:	00007517          	auipc	a0,0x7
    80203208:	69450513          	addi	a0,a0,1684 # 8020a898 <etext+0x898>
    8020320c:	ffffd097          	auipc	ra,0xffffd
    80203210:	f38080e7          	jalr	-200(ra) # 80200144 <panic>
    mlfq_on_timer_tick();
    80203214:	fffff097          	auipc	ra,0xfffff
    80203218:	4e8080e7          	jalr	1256(ra) # 802026fc <mlfq_on_timer_tick>
    8020321c:	b79d                	j	80203182 <kerneltrap+0x38>

000000008020321e <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    8020321e:	1101                	addi	sp,sp,-32
    80203220:	ec06                	sd	ra,24(sp)
    80203222:	e822                	sd	s0,16(sp)
    80203224:	e426                	sd	s1,8(sp)
    80203226:	1000                	addi	s0,sp,32
    80203228:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    8020322a:	792c                	ld	a1,112(a0)
    8020322c:	00007517          	auipc	a0,0x7
    80203230:	67c50513          	addi	a0,a0,1660 # 8020a8a8 <etext+0x8a8>
    80203234:	ffffd097          	auipc	ra,0xffffd
    80203238:	f5a080e7          	jalr	-166(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    8020323c:	7cac                	ld	a1,120(s1)
    8020323e:	00007517          	auipc	a0,0x7
    80203242:	67250513          	addi	a0,a0,1650 # 8020a8b0 <etext+0x8b0>
    80203246:	ffffd097          	auipc	ra,0xffffd
    8020324a:	f48080e7          	jalr	-184(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    8020324e:	60cc                	ld	a1,128(s1)
    80203250:	00007517          	auipc	a0,0x7
    80203254:	66850513          	addi	a0,a0,1640 # 8020a8b8 <etext+0x8b8>
    80203258:	ffffd097          	auipc	ra,0xffffd
    8020325c:	f36080e7          	jalr	-202(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80203260:	64cc                	ld	a1,136(s1)
    80203262:	00007517          	auipc	a0,0x7
    80203266:	65e50513          	addi	a0,a0,1630 # 8020a8c0 <etext+0x8c0>
    8020326a:	ffffd097          	auipc	ra,0xffffd
    8020326e:	f24080e7          	jalr	-220(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80203272:	68cc                	ld	a1,144(s1)
    80203274:	00007517          	auipc	a0,0x7
    80203278:	65450513          	addi	a0,a0,1620 # 8020a8c8 <etext+0x8c8>
    8020327c:	ffffd097          	auipc	ra,0xffffd
    80203280:	f12080e7          	jalr	-238(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80203284:	6ccc                	ld	a1,152(s1)
    80203286:	00007517          	auipc	a0,0x7
    8020328a:	64a50513          	addi	a0,a0,1610 # 8020a8d0 <etext+0x8d0>
    8020328e:	ffffd097          	auipc	ra,0xffffd
    80203292:	f00080e7          	jalr	-256(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80203296:	70cc                	ld	a1,160(s1)
    80203298:	00007517          	auipc	a0,0x7
    8020329c:	64050513          	addi	a0,a0,1600 # 8020a8d8 <etext+0x8d8>
    802032a0:	ffffd097          	auipc	ra,0xffffd
    802032a4:	eee080e7          	jalr	-274(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    802032a8:	74cc                	ld	a1,168(s1)
    802032aa:	00007517          	auipc	a0,0x7
    802032ae:	63650513          	addi	a0,a0,1590 # 8020a8e0 <etext+0x8e0>
    802032b2:	ffffd097          	auipc	ra,0xffffd
    802032b6:	edc080e7          	jalr	-292(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    802032ba:	64ac                	ld	a1,72(s1)
    802032bc:	00007517          	auipc	a0,0x7
    802032c0:	62c50513          	addi	a0,a0,1580 # 8020a8e8 <etext+0x8e8>
    802032c4:	ffffd097          	auipc	ra,0xffffd
    802032c8:	eca080e7          	jalr	-310(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    802032cc:	68ac                	ld	a1,80(s1)
    802032ce:	00007517          	auipc	a0,0x7
    802032d2:	62250513          	addi	a0,a0,1570 # 8020a8f0 <etext+0x8f0>
    802032d6:	ffffd097          	auipc	ra,0xffffd
    802032da:	eb8080e7          	jalr	-328(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    802032de:	6cac                	ld	a1,88(s1)
    802032e0:	00007517          	auipc	a0,0x7
    802032e4:	61850513          	addi	a0,a0,1560 # 8020a8f8 <etext+0x8f8>
    802032e8:	ffffd097          	auipc	ra,0xffffd
    802032ec:	ea6080e7          	jalr	-346(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    802032f0:	1004b583          	ld	a1,256(s1)
    802032f4:	00007517          	auipc	a0,0x7
    802032f8:	60c50513          	addi	a0,a0,1548 # 8020a900 <etext+0x900>
    802032fc:	ffffd097          	auipc	ra,0xffffd
    80203300:	e92080e7          	jalr	-366(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80203304:	1084b583          	ld	a1,264(s1)
    80203308:	00007517          	auipc	a0,0x7
    8020330c:	60050513          	addi	a0,a0,1536 # 8020a908 <etext+0x908>
    80203310:	ffffd097          	auipc	ra,0xffffd
    80203314:	e7e080e7          	jalr	-386(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80203318:	1104b583          	ld	a1,272(s1)
    8020331c:	00007517          	auipc	a0,0x7
    80203320:	5f450513          	addi	a0,a0,1524 # 8020a910 <etext+0x910>
    80203324:	ffffd097          	auipc	ra,0xffffd
    80203328:	e6a080e7          	jalr	-406(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    8020332c:	1184b583          	ld	a1,280(s1)
    80203330:	00007517          	auipc	a0,0x7
    80203334:	5e850513          	addi	a0,a0,1512 # 8020a918 <etext+0x918>
    80203338:	ffffd097          	auipc	ra,0xffffd
    8020333c:	e56080e7          	jalr	-426(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80203340:	70ac                	ld	a1,96(s1)
    80203342:	00007517          	auipc	a0,0x7
    80203346:	5de50513          	addi	a0,a0,1502 # 8020a920 <etext+0x920>
    8020334a:	ffffd097          	auipc	ra,0xffffd
    8020334e:	e44080e7          	jalr	-444(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    80203352:	74ac                	ld	a1,104(s1)
    80203354:	00007517          	auipc	a0,0x7
    80203358:	5d450513          	addi	a0,a0,1492 # 8020a928 <etext+0x928>
    8020335c:	ffffd097          	auipc	ra,0xffffd
    80203360:	e32080e7          	jalr	-462(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    80203364:	78cc                	ld	a1,176(s1)
    80203366:	00007517          	auipc	a0,0x7
    8020336a:	5ca50513          	addi	a0,a0,1482 # 8020a930 <etext+0x930>
    8020336e:	ffffd097          	auipc	ra,0xffffd
    80203372:	e20080e7          	jalr	-480(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80203376:	7ccc                	ld	a1,184(s1)
    80203378:	00007517          	auipc	a0,0x7
    8020337c:	5c050513          	addi	a0,a0,1472 # 8020a938 <etext+0x938>
    80203380:	ffffd097          	auipc	ra,0xffffd
    80203384:	e0e080e7          	jalr	-498(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80203388:	60ec                	ld	a1,192(s1)
    8020338a:	00007517          	auipc	a0,0x7
    8020338e:	5b650513          	addi	a0,a0,1462 # 8020a940 <etext+0x940>
    80203392:	ffffd097          	auipc	ra,0xffffd
    80203396:	dfc080e7          	jalr	-516(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    8020339a:	64ec                	ld	a1,200(s1)
    8020339c:	00007517          	auipc	a0,0x7
    802033a0:	5ac50513          	addi	a0,a0,1452 # 8020a948 <etext+0x948>
    802033a4:	ffffd097          	auipc	ra,0xffffd
    802033a8:	dea080e7          	jalr	-534(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    802033ac:	68ec                	ld	a1,208(s1)
    802033ae:	00007517          	auipc	a0,0x7
    802033b2:	5a250513          	addi	a0,a0,1442 # 8020a950 <etext+0x950>
    802033b6:	ffffd097          	auipc	ra,0xffffd
    802033ba:	dd8080e7          	jalr	-552(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    802033be:	6cec                	ld	a1,216(s1)
    802033c0:	00007517          	auipc	a0,0x7
    802033c4:	59850513          	addi	a0,a0,1432 # 8020a958 <etext+0x958>
    802033c8:	ffffd097          	auipc	ra,0xffffd
    802033cc:	dc6080e7          	jalr	-570(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    802033d0:	70ec                	ld	a1,224(s1)
    802033d2:	00007517          	auipc	a0,0x7
    802033d6:	58e50513          	addi	a0,a0,1422 # 8020a960 <etext+0x960>
    802033da:	ffffd097          	auipc	ra,0xffffd
    802033de:	db4080e7          	jalr	-588(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    802033e2:	74ec                	ld	a1,232(s1)
    802033e4:	00007517          	auipc	a0,0x7
    802033e8:	58450513          	addi	a0,a0,1412 # 8020a968 <etext+0x968>
    802033ec:	ffffd097          	auipc	ra,0xffffd
    802033f0:	da2080e7          	jalr	-606(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    802033f4:	78ec                	ld	a1,240(s1)
    802033f6:	00007517          	auipc	a0,0x7
    802033fa:	57a50513          	addi	a0,a0,1402 # 8020a970 <etext+0x970>
    802033fe:	ffffd097          	auipc	ra,0xffffd
    80203402:	d90080e7          	jalr	-624(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80203406:	7cec                	ld	a1,248(s1)
    80203408:	00007517          	auipc	a0,0x7
    8020340c:	57850513          	addi	a0,a0,1400 # 8020a980 <etext+0x980>
    80203410:	ffffd097          	auipc	ra,0xffffd
    80203414:	d7e080e7          	jalr	-642(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80203418:	748c                	ld	a1,40(s1)
    8020341a:	00007517          	auipc	a0,0x7
    8020341e:	1ee50513          	addi	a0,a0,494 # 8020a608 <etext+0x608>
    80203422:	ffffd097          	auipc	ra,0xffffd
    80203426:	d6c080e7          	jalr	-660(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    8020342a:	788c                	ld	a1,48(s1)
    8020342c:	00007517          	auipc	a0,0x7
    80203430:	56450513          	addi	a0,a0,1380 # 8020a990 <etext+0x990>
    80203434:	ffffd097          	auipc	ra,0xffffd
    80203438:	d5a080e7          	jalr	-678(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    8020343c:	7c8c                	ld	a1,56(s1)
    8020343e:	00007517          	auipc	a0,0x7
    80203442:	55a50513          	addi	a0,a0,1370 # 8020a998 <etext+0x998>
    80203446:	ffffd097          	auipc	ra,0xffffd
    8020344a:	d48080e7          	jalr	-696(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    8020344e:	60ac                	ld	a1,64(s1)
    80203450:	00007517          	auipc	a0,0x7
    80203454:	55050513          	addi	a0,a0,1360 # 8020a9a0 <etext+0x9a0>
    80203458:	ffffd097          	auipc	ra,0xffffd
    8020345c:	d36080e7          	jalr	-714(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80203460:	6c8c                	ld	a1,24(s1)
    80203462:	00007517          	auipc	a0,0x7
    80203466:	54650513          	addi	a0,a0,1350 # 8020a9a8 <etext+0x9a8>
    8020346a:	ffffd097          	auipc	ra,0xffffd
    8020346e:	d24080e7          	jalr	-732(ra) # 8020018e <printf>
}
    80203472:	60e2                	ld	ra,24(sp)
    80203474:	6442                	ld	s0,16(sp)
    80203476:	64a2                	ld	s1,8(sp)
    80203478:	6105                	addi	sp,sp,32
    8020347a:	8082                	ret

000000008020347c <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    8020347c:	1101                	addi	sp,sp,-32
    8020347e:	ec06                	sd	ra,24(sp)
    80203480:	e822                	sd	s0,16(sp)
    80203482:	e426                	sd	s1,8(sp)
    80203484:	1000                	addi	s0,sp,32
    80203486:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80203488:	fffff097          	auipc	ra,0xfffff
    8020348c:	8a8080e7          	jalr	-1880(ra) # 80201d30 <myproc>
  switch (n) {
    80203490:	4795                	li	a5,5
    80203492:	0497e163          	bltu	a5,s1,802034d4 <argraw+0x58>
    80203496:	048a                	slli	s1,s1,0x2
    80203498:	00008717          	auipc	a4,0x8
    8020349c:	a3470713          	addi	a4,a4,-1484 # 8020aecc <digits+0x14>
    802034a0:	94ba                	add	s1,s1,a4
    802034a2:	409c                	lw	a5,0(s1)
    802034a4:	97ba                	add	a5,a5,a4
    802034a6:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    802034a8:	713c                	ld	a5,96(a0)
    802034aa:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    802034ac:	60e2                	ld	ra,24(sp)
    802034ae:	6442                	ld	s0,16(sp)
    802034b0:	64a2                	ld	s1,8(sp)
    802034b2:	6105                	addi	sp,sp,32
    802034b4:	8082                	ret
    return p->trapframe->a1;
    802034b6:	713c                	ld	a5,96(a0)
    802034b8:	7fa8                	ld	a0,120(a5)
    802034ba:	bfcd                	j	802034ac <argraw+0x30>
    return p->trapframe->a2;
    802034bc:	713c                	ld	a5,96(a0)
    802034be:	63c8                	ld	a0,128(a5)
    802034c0:	b7f5                	j	802034ac <argraw+0x30>
    return p->trapframe->a3;
    802034c2:	713c                	ld	a5,96(a0)
    802034c4:	67c8                	ld	a0,136(a5)
    802034c6:	b7dd                	j	802034ac <argraw+0x30>
    return p->trapframe->a4;
    802034c8:	713c                	ld	a5,96(a0)
    802034ca:	6bc8                	ld	a0,144(a5)
    802034cc:	b7c5                	j	802034ac <argraw+0x30>
    return p->trapframe->a5;
    802034ce:	713c                	ld	a5,96(a0)
    802034d0:	6fc8                	ld	a0,152(a5)
    802034d2:	bfe9                	j	802034ac <argraw+0x30>
  panic("argraw");
    802034d4:	00007517          	auipc	a0,0x7
    802034d8:	4e450513          	addi	a0,a0,1252 # 8020a9b8 <etext+0x9b8>
    802034dc:	ffffd097          	auipc	ra,0xffffd
    802034e0:	c68080e7          	jalr	-920(ra) # 80200144 <panic>

00000000802034e4 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    802034e4:	7179                	addi	sp,sp,-48
    802034e6:	f406                	sd	ra,40(sp)
    802034e8:	f022                	sd	s0,32(sp)
    802034ea:	ec26                	sd	s1,24(sp)
    802034ec:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    802034ee:	4501                	li	a0,0
    802034f0:	00000097          	auipc	ra,0x0
    802034f4:	f8c080e7          	jalr	-116(ra) # 8020347c <argraw>
    802034f8:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    802034fa:	ffffd097          	auipc	ra,0xffffd
    802034fe:	0ee080e7          	jalr	238(ra) # 802005e8 <freemem_amount>
    80203502:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80203506:	fffff097          	auipc	ra,0xfffff
    8020350a:	624080e7          	jalr	1572(ra) # 80202b2a <procnum>
    8020350e:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80203512:	4641                	li	a2,16
    80203514:	fd040593          	addi	a1,s0,-48
    80203518:	8526                	mv	a0,s1
    8020351a:	ffffe097          	auipc	ra,0xffffe
    8020351e:	eb4080e7          	jalr	-332(ra) # 802013ce <copyout2>
    return -1;
  }

  return 0;
    80203522:	957d                	srai	a0,a0,0x3f
    80203524:	70a2                	ld	ra,40(sp)
    80203526:	7402                	ld	s0,32(sp)
    80203528:	64e2                	ld	s1,24(sp)
    8020352a:	6145                	addi	sp,sp,48
    8020352c:	8082                	ret

000000008020352e <fetchaddr>:
{
    8020352e:	1101                	addi	sp,sp,-32
    80203530:	ec06                	sd	ra,24(sp)
    80203532:	e822                	sd	s0,16(sp)
    80203534:	e426                	sd	s1,8(sp)
    80203536:	e04a                	sd	s2,0(sp)
    80203538:	1000                	addi	s0,sp,32
    8020353a:	84aa                	mv	s1,a0
    8020353c:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020353e:	ffffe097          	auipc	ra,0xffffe
    80203542:	7f2080e7          	jalr	2034(ra) # 80201d30 <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80203546:	653c                	ld	a5,72(a0)
    80203548:	02f4f763          	bgeu	s1,a5,80203576 <fetchaddr+0x48>
    8020354c:	00848713          	addi	a4,s1,8
    80203550:	02e7e563          	bltu	a5,a4,8020357a <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80203554:	4621                	li	a2,8
    80203556:	85a6                	mv	a1,s1
    80203558:	854a                	mv	a0,s2
    8020355a:	ffffe097          	auipc	ra,0xffffe
    8020355e:	f40080e7          	jalr	-192(ra) # 8020149a <copyin2>
    80203562:	00a03533          	snez	a0,a0
    80203566:	40a00533          	neg	a0,a0
}
    8020356a:	60e2                	ld	ra,24(sp)
    8020356c:	6442                	ld	s0,16(sp)
    8020356e:	64a2                	ld	s1,8(sp)
    80203570:	6902                	ld	s2,0(sp)
    80203572:	6105                	addi	sp,sp,32
    80203574:	8082                	ret
    return -1;
    80203576:	557d                	li	a0,-1
    80203578:	bfcd                	j	8020356a <fetchaddr+0x3c>
    8020357a:	557d                	li	a0,-1
    8020357c:	b7fd                	j	8020356a <fetchaddr+0x3c>

000000008020357e <fetchstr>:
{
    8020357e:	1101                	addi	sp,sp,-32
    80203580:	ec06                	sd	ra,24(sp)
    80203582:	e822                	sd	s0,16(sp)
    80203584:	e426                	sd	s1,8(sp)
    80203586:	1000                	addi	s0,sp,32
    80203588:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    8020358a:	85aa                	mv	a1,a0
    8020358c:	8526                	mv	a0,s1
    8020358e:	ffffe097          	auipc	ra,0xffffe
    80203592:	01a080e7          	jalr	26(ra) # 802015a8 <copyinstr2>
  if(err < 0)
    80203596:	00054763          	bltz	a0,802035a4 <fetchstr+0x26>
  return strlen(buf);
    8020359a:	8526                	mv	a0,s1
    8020359c:	ffffd097          	auipc	ra,0xffffd
    802035a0:	36a080e7          	jalr	874(ra) # 80200906 <strlen>
}
    802035a4:	60e2                	ld	ra,24(sp)
    802035a6:	6442                	ld	s0,16(sp)
    802035a8:	64a2                	ld	s1,8(sp)
    802035aa:	6105                	addi	sp,sp,32
    802035ac:	8082                	ret

00000000802035ae <argint>:
{
    802035ae:	1101                	addi	sp,sp,-32
    802035b0:	ec06                	sd	ra,24(sp)
    802035b2:	e822                	sd	s0,16(sp)
    802035b4:	e426                	sd	s1,8(sp)
    802035b6:	1000                	addi	s0,sp,32
    802035b8:	84ae                	mv	s1,a1
  *ip = argraw(n);
    802035ba:	00000097          	auipc	ra,0x0
    802035be:	ec2080e7          	jalr	-318(ra) # 8020347c <argraw>
    802035c2:	c088                	sw	a0,0(s1)
}
    802035c4:	4501                	li	a0,0
    802035c6:	60e2                	ld	ra,24(sp)
    802035c8:	6442                	ld	s0,16(sp)
    802035ca:	64a2                	ld	s1,8(sp)
    802035cc:	6105                	addi	sp,sp,32
    802035ce:	8082                	ret

00000000802035d0 <sys_test_proc>:
sys_test_proc(void) {
    802035d0:	1101                	addi	sp,sp,-32
    802035d2:	ec06                	sd	ra,24(sp)
    802035d4:	e822                	sd	s0,16(sp)
    802035d6:	1000                	addi	s0,sp,32
    argint(0, &n);
    802035d8:	fec40593          	addi	a1,s0,-20
    802035dc:	4501                	li	a0,0
    802035de:	00000097          	auipc	ra,0x0
    802035e2:	fd0080e7          	jalr	-48(ra) # 802035ae <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    802035e6:	ffffe097          	auipc	ra,0xffffe
    802035ea:	74a080e7          	jalr	1866(ra) # 80201d30 <myproc>
    802035ee:	8612                	mv	a2,tp
    802035f0:	fec42683          	lw	a3,-20(s0)
    802035f4:	5d0c                	lw	a1,56(a0)
    802035f6:	00007517          	auipc	a0,0x7
    802035fa:	3ca50513          	addi	a0,a0,970 # 8020a9c0 <etext+0x9c0>
    802035fe:	ffffd097          	auipc	ra,0xffffd
    80203602:	b90080e7          	jalr	-1136(ra) # 8020018e <printf>
}
    80203606:	4501                	li	a0,0
    80203608:	60e2                	ld	ra,24(sp)
    8020360a:	6442                	ld	s0,16(sp)
    8020360c:	6105                	addi	sp,sp,32
    8020360e:	8082                	ret

0000000080203610 <argaddr>:
{
    80203610:	1101                	addi	sp,sp,-32
    80203612:	ec06                	sd	ra,24(sp)
    80203614:	e822                	sd	s0,16(sp)
    80203616:	e426                	sd	s1,8(sp)
    80203618:	1000                	addi	s0,sp,32
    8020361a:	84ae                	mv	s1,a1
  *ip = argraw(n);
    8020361c:	00000097          	auipc	ra,0x0
    80203620:	e60080e7          	jalr	-416(ra) # 8020347c <argraw>
    80203624:	e088                	sd	a0,0(s1)
}
    80203626:	4501                	li	a0,0
    80203628:	60e2                	ld	ra,24(sp)
    8020362a:	6442                	ld	s0,16(sp)
    8020362c:	64a2                	ld	s1,8(sp)
    8020362e:	6105                	addi	sp,sp,32
    80203630:	8082                	ret

0000000080203632 <argstr>:
{
    80203632:	1101                	addi	sp,sp,-32
    80203634:	ec06                	sd	ra,24(sp)
    80203636:	e822                	sd	s0,16(sp)
    80203638:	e426                	sd	s1,8(sp)
    8020363a:	e04a                	sd	s2,0(sp)
    8020363c:	1000                	addi	s0,sp,32
    8020363e:	84ae                	mv	s1,a1
    80203640:	8932                	mv	s2,a2
  *ip = argraw(n);
    80203642:	00000097          	auipc	ra,0x0
    80203646:	e3a080e7          	jalr	-454(ra) # 8020347c <argraw>
  return fetchstr(addr, buf, max);
    8020364a:	864a                	mv	a2,s2
    8020364c:	85a6                	mv	a1,s1
    8020364e:	00000097          	auipc	ra,0x0
    80203652:	f30080e7          	jalr	-208(ra) # 8020357e <fetchstr>
}
    80203656:	60e2                	ld	ra,24(sp)
    80203658:	6442                	ld	s0,16(sp)
    8020365a:	64a2                	ld	s1,8(sp)
    8020365c:	6902                	ld	s2,0(sp)
    8020365e:	6105                	addi	sp,sp,32
    80203660:	8082                	ret

0000000080203662 <syscall>:
{
    80203662:	7179                	addi	sp,sp,-48
    80203664:	f406                	sd	ra,40(sp)
    80203666:	f022                	sd	s0,32(sp)
    80203668:	ec26                	sd	s1,24(sp)
    8020366a:	e84a                	sd	s2,16(sp)
    8020366c:	e44e                	sd	s3,8(sp)
    8020366e:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80203670:	ffffe097          	auipc	ra,0xffffe
    80203674:	6c0080e7          	jalr	1728(ra) # 80201d30 <myproc>
    80203678:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    8020367a:	06053903          	ld	s2,96(a0)
    8020367e:	0a893783          	ld	a5,168(s2)
    80203682:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80203686:	37fd                	addiw	a5,a5,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc8fff>
    80203688:	20200713          	li	a4,514
    8020368c:	04f76a63          	bltu	a4,a5,802036e0 <syscall+0x7e>
    80203690:	00399713          	slli	a4,s3,0x3
    80203694:	0000c797          	auipc	a5,0xc
    80203698:	9fc78793          	addi	a5,a5,-1540 # 8020f090 <syscalls>
    8020369c:	97ba                	add	a5,a5,a4
    8020369e:	639c                	ld	a5,0(a5)
    802036a0:	c3a1                	beqz	a5,802036e0 <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    802036a2:	9782                	jalr	a5
    802036a4:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    802036a8:	47fd                	li	a5,31
    802036aa:	0537ca63          	blt	a5,s3,802036fe <syscall+0x9c>
    802036ae:	1704a783          	lw	a5,368(s1)
    802036b2:	4137d7bb          	sraw	a5,a5,s3
    802036b6:	8b85                	andi	a5,a5,1
    802036b8:	c3b9                	beqz	a5,802036fe <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    802036ba:	70b8                	ld	a4,96(s1)
    802036bc:	098e                	slli	s3,s3,0x3
    802036be:	0000d797          	auipc	a5,0xd
    802036c2:	9f278793          	addi	a5,a5,-1550 # 802100b0 <sysnames>
    802036c6:	97ce                	add	a5,a5,s3
    802036c8:	7b34                	ld	a3,112(a4)
    802036ca:	6390                	ld	a2,0(a5)
    802036cc:	5c8c                	lw	a1,56(s1)
    802036ce:	00007517          	auipc	a0,0x7
    802036d2:	32250513          	addi	a0,a0,802 # 8020a9f0 <etext+0x9f0>
    802036d6:	ffffd097          	auipc	ra,0xffffd
    802036da:	ab8080e7          	jalr	-1352(ra) # 8020018e <printf>
    802036de:	a005                	j	802036fe <syscall+0x9c>
    printf("pid %d %s: unknown sys call %d\n",
    802036e0:	86ce                	mv	a3,s3
    802036e2:	16048613          	addi	a2,s1,352
    802036e6:	5c8c                	lw	a1,56(s1)
    802036e8:	00007517          	auipc	a0,0x7
    802036ec:	32050513          	addi	a0,a0,800 # 8020aa08 <etext+0xa08>
    802036f0:	ffffd097          	auipc	ra,0xffffd
    802036f4:	a9e080e7          	jalr	-1378(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    802036f8:	70bc                	ld	a5,96(s1)
    802036fa:	577d                	li	a4,-1
    802036fc:	fbb8                	sd	a4,112(a5)
}
    802036fe:	70a2                	ld	ra,40(sp)
    80203700:	7402                	ld	s0,32(sp)
    80203702:	64e2                	ld	s1,24(sp)
    80203704:	6942                	ld	s2,16(sp)
    80203706:	69a2                	ld	s3,8(sp)
    80203708:	6145                	addi	sp,sp,48
    8020370a:	8082                	ret

000000008020370c <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    8020370c:	da010113          	addi	sp,sp,-608
    80203710:	24113c23          	sd	ra,600(sp)
    80203714:	24813823          	sd	s0,592(sp)
    80203718:	25213023          	sd	s2,576(sp)
    8020371c:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    8020371e:	10400613          	li	a2,260
    80203722:	eb840593          	addi	a1,s0,-328
    80203726:	4501                	li	a0,0
    80203728:	00000097          	auipc	ra,0x0
    8020372c:	f0a080e7          	jalr	-246(ra) # 80203632 <argstr>
    return -1;
    80203730:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80203732:	12054e63          	bltz	a0,8020386e <sys_exec+0x162>
    80203736:	db040593          	addi	a1,s0,-592
    8020373a:	4505                	li	a0,1
    8020373c:	00000097          	auipc	ra,0x0
    80203740:	ed4080e7          	jalr	-300(ra) # 80203610 <argaddr>
    80203744:	12054563          	bltz	a0,8020386e <sys_exec+0x162>
    80203748:	24913423          	sd	s1,584(sp)
    8020374c:	23313c23          	sd	s3,568(sp)
    80203750:	23413823          	sd	s4,560(sp)
    80203754:	23513423          	sd	s5,552(sp)
    80203758:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    8020375c:	db840a13          	addi	s4,s0,-584
    80203760:	10000613          	li	a2,256
    80203764:	4581                	li	a1,0
    80203766:	8552                	mv	a0,s4
    80203768:	ffffd097          	auipc	ra,0xffffd
    8020376c:	022080e7          	jalr	34(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    80203770:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80203772:	89d2                	mv	s3,s4
    80203774:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203776:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    8020377a:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8020377e:	00391513          	slli	a0,s2,0x3
    80203782:	85d6                	mv	a1,s5
    80203784:	db043783          	ld	a5,-592(s0)
    80203788:	953e                	add	a0,a0,a5
    8020378a:	00000097          	auipc	ra,0x0
    8020378e:	da4080e7          	jalr	-604(ra) # 8020352e <fetchaddr>
    80203792:	02054a63          	bltz	a0,802037c6 <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80203796:	da843783          	ld	a5,-600(s0)
    8020379a:	cfa9                	beqz	a5,802037f4 <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    8020379c:	ffffd097          	auipc	ra,0xffffd
    802037a0:	de6080e7          	jalr	-538(ra) # 80200582 <kalloc>
    802037a4:	85aa                	mv	a1,a0
    802037a6:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    802037aa:	cd11                	beqz	a0,802037c6 <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    802037ac:	6605                	lui	a2,0x1
    802037ae:	da843503          	ld	a0,-600(s0)
    802037b2:	00000097          	auipc	ra,0x0
    802037b6:	dcc080e7          	jalr	-564(ra) # 8020357e <fetchstr>
    802037ba:	00054663          	bltz	a0,802037c6 <sys_exec+0xba>
    if(i >= NELEM(argv)){
    802037be:	0905                	addi	s2,s2,1
    802037c0:	09a1                	addi	s3,s3,8
    802037c2:	fb691ee3          	bne	s2,s6,8020377e <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802037c6:	100a0a13          	addi	s4,s4,256
    802037ca:	6088                	ld	a0,0(s1)
    802037cc:	c551                	beqz	a0,80203858 <sys_exec+0x14c>
    kfree(argv[i]);
    802037ce:	ffffd097          	auipc	ra,0xffffd
    802037d2:	c9a080e7          	jalr	-870(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802037d6:	04a1                	addi	s1,s1,8
    802037d8:	ff4499e3          	bne	s1,s4,802037ca <sys_exec+0xbe>
  return -1;
    802037dc:	597d                	li	s2,-1
    802037de:	24813483          	ld	s1,584(sp)
    802037e2:	23813983          	ld	s3,568(sp)
    802037e6:	23013a03          	ld	s4,560(sp)
    802037ea:	22813a83          	ld	s5,552(sp)
    802037ee:	22013b03          	ld	s6,544(sp)
    802037f2:	a8b5                	j	8020386e <sys_exec+0x162>
      argv[i] = 0;
    802037f4:	0009079b          	sext.w	a5,s2
    802037f8:	078e                	slli	a5,a5,0x3
    802037fa:	fc078793          	addi	a5,a5,-64
    802037fe:	97a2                	add	a5,a5,s0
    80203800:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    80203804:	db840593          	addi	a1,s0,-584
    80203808:	eb840513          	addi	a0,s0,-328
    8020380c:	00001097          	auipc	ra,0x1
    80203810:	658080e7          	jalr	1624(ra) # 80204e64 <exec>
    80203814:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203816:	100a0a13          	addi	s4,s4,256
    8020381a:	6088                	ld	a0,0(s1)
    8020381c:	c11d                	beqz	a0,80203842 <sys_exec+0x136>
    kfree(argv[i]);
    8020381e:	ffffd097          	auipc	ra,0xffffd
    80203822:	c4a080e7          	jalr	-950(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203826:	04a1                	addi	s1,s1,8
    80203828:	ff4499e3          	bne	s1,s4,8020381a <sys_exec+0x10e>
    8020382c:	24813483          	ld	s1,584(sp)
    80203830:	23813983          	ld	s3,568(sp)
    80203834:	23013a03          	ld	s4,560(sp)
    80203838:	22813a83          	ld	s5,552(sp)
    8020383c:	22013b03          	ld	s6,544(sp)
    80203840:	a03d                	j	8020386e <sys_exec+0x162>
  return ret;
    80203842:	24813483          	ld	s1,584(sp)
    80203846:	23813983          	ld	s3,568(sp)
    8020384a:	23013a03          	ld	s4,560(sp)
    8020384e:	22813a83          	ld	s5,552(sp)
    80203852:	22013b03          	ld	s6,544(sp)
    80203856:	a821                	j	8020386e <sys_exec+0x162>
  return -1;
    80203858:	597d                	li	s2,-1
    8020385a:	24813483          	ld	s1,584(sp)
    8020385e:	23813983          	ld	s3,568(sp)
    80203862:	23013a03          	ld	s4,560(sp)
    80203866:	22813a83          	ld	s5,552(sp)
    8020386a:	22013b03          	ld	s6,544(sp)
}
    8020386e:	854a                	mv	a0,s2
    80203870:	25813083          	ld	ra,600(sp)
    80203874:	25013403          	ld	s0,592(sp)
    80203878:	24013903          	ld	s2,576(sp)
    8020387c:	26010113          	addi	sp,sp,608
    80203880:	8082                	ret

0000000080203882 <sys_exit>:

uint64
sys_exit(void)
{
    80203882:	1101                	addi	sp,sp,-32
    80203884:	ec06                	sd	ra,24(sp)
    80203886:	e822                	sd	s0,16(sp)
    80203888:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    8020388a:	fec40593          	addi	a1,s0,-20
    8020388e:	4501                	li	a0,0
    80203890:	00000097          	auipc	ra,0x0
    80203894:	d1e080e7          	jalr	-738(ra) # 802035ae <argint>
    return -1;
    80203898:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    8020389a:	00054963          	bltz	a0,802038ac <sys_exit+0x2a>
  exit(n);
    8020389e:	fec42503          	lw	a0,-20(s0)
    802038a2:	fffff097          	auipc	ra,0xfffff
    802038a6:	d10080e7          	jalr	-752(ra) # 802025b2 <exit>
  return 0;  // not reached
    802038aa:	4781                	li	a5,0
}
    802038ac:	853e                	mv	a0,a5
    802038ae:	60e2                	ld	ra,24(sp)
    802038b0:	6442                	ld	s0,16(sp)
    802038b2:	6105                	addi	sp,sp,32
    802038b4:	8082                	ret

00000000802038b6 <sys_getpid>:

uint64
sys_getpid(void)
{
    802038b6:	1141                	addi	sp,sp,-16
    802038b8:	e406                	sd	ra,8(sp)
    802038ba:	e022                	sd	s0,0(sp)
    802038bc:	0800                	addi	s0,sp,16
  return myproc()->pid;
    802038be:	ffffe097          	auipc	ra,0xffffe
    802038c2:	472080e7          	jalr	1138(ra) # 80201d30 <myproc>
}
    802038c6:	5d08                	lw	a0,56(a0)
    802038c8:	60a2                	ld	ra,8(sp)
    802038ca:	6402                	ld	s0,0(sp)
    802038cc:	0141                	addi	sp,sp,16
    802038ce:	8082                	ret

00000000802038d0 <sys_fork>:

uint64
sys_fork(void)
{
    802038d0:	1141                	addi	sp,sp,-16
    802038d2:	e406                	sd	ra,8(sp)
    802038d4:	e022                	sd	s0,0(sp)
    802038d6:	0800                	addi	s0,sp,16
  return clone(17, 0);
    802038d8:	4581                	li	a1,0
    802038da:	4545                	li	a0,17
    802038dc:	fffff097          	auipc	ra,0xfffff
    802038e0:	89a080e7          	jalr	-1894(ra) # 80202176 <clone>
}
    802038e4:	60a2                	ld	ra,8(sp)
    802038e6:	6402                	ld	s0,0(sp)
    802038e8:	0141                	addi	sp,sp,16
    802038ea:	8082                	ret

00000000802038ec <sys_wait4>:

uint64
sys_wait4(void)
{
    802038ec:	1101                	addi	sp,sp,-32
    802038ee:	ec06                	sd	ra,24(sp)
    802038f0:	e822                	sd	s0,16(sp)
    802038f2:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802038f4:	fec40593          	addi	a1,s0,-20
    802038f8:	4501                	li	a0,0
    802038fa:	00000097          	auipc	ra,0x0
    802038fe:	cb4080e7          	jalr	-844(ra) # 802035ae <argint>
    return -1;
    80203902:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203904:	04054163          	bltz	a0,80203946 <sys_wait4+0x5a>
    80203908:	fe040593          	addi	a1,s0,-32
    8020390c:	4505                	li	a0,1
    8020390e:	00000097          	auipc	ra,0x0
    80203912:	d02080e7          	jalr	-766(ra) # 80203610 <argaddr>
    return -1;
    80203916:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203918:	02054763          	bltz	a0,80203946 <sys_wait4+0x5a>
    8020391c:	fe840593          	addi	a1,s0,-24
    80203920:	4509                	li	a0,2
    80203922:	00000097          	auipc	ra,0x0
    80203926:	c8c080e7          	jalr	-884(ra) # 802035ae <argint>
    return -1;
    8020392a:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    8020392c:	00054d63          	bltz	a0,80203946 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    80203930:	fe842603          	lw	a2,-24(s0)
    80203934:	fe043583          	ld	a1,-32(s0)
    80203938:	fec42503          	lw	a0,-20(s0)
    8020393c:	fffff097          	auipc	ra,0xfffff
    80203940:	21e080e7          	jalr	542(ra) # 80202b5a <wait4>
    80203944:	87aa                	mv	a5,a0
}
    80203946:	853e                	mv	a0,a5
    80203948:	60e2                	ld	ra,24(sp)
    8020394a:	6442                	ld	s0,16(sp)
    8020394c:	6105                	addi	sp,sp,32
    8020394e:	8082                	ret

0000000080203950 <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    80203950:	1101                	addi	sp,sp,-32
    80203952:	ec06                	sd	ra,24(sp)
    80203954:	e822                	sd	s0,16(sp)
    80203956:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    80203958:	fe840593          	addi	a1,s0,-24
    8020395c:	4501                	li	a0,0
    8020395e:	00000097          	auipc	ra,0x0
    80203962:	cb2080e7          	jalr	-846(ra) # 80203610 <argaddr>
    80203966:	87aa                	mv	a5,a0
    return -1;
    80203968:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    8020396a:	0007c963          	bltz	a5,8020397c <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    8020396e:	4601                	li	a2,0
    80203970:	fe843583          	ld	a1,-24(s0)
    80203974:	fffff097          	auipc	ra,0xfffff
    80203978:	1e6080e7          	jalr	486(ra) # 80202b5a <wait4>
}
    8020397c:	60e2                	ld	ra,24(sp)
    8020397e:	6442                	ld	s0,16(sp)
    80203980:	6105                	addi	sp,sp,32
    80203982:	8082                	ret

0000000080203984 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203984:	7179                	addi	sp,sp,-48
    80203986:	f406                	sd	ra,40(sp)
    80203988:	f022                	sd	s0,32(sp)
    8020398a:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    8020398c:	fdc40593          	addi	a1,s0,-36
    80203990:	4501                	li	a0,0
    80203992:	00000097          	auipc	ra,0x0
    80203996:	c1c080e7          	jalr	-996(ra) # 802035ae <argint>
    8020399a:	87aa                	mv	a5,a0
    return -1;
    8020399c:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020399e:	0207c263          	bltz	a5,802039c2 <sys_sbrk+0x3e>
    802039a2:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    802039a4:	ffffe097          	auipc	ra,0xffffe
    802039a8:	38c080e7          	jalr	908(ra) # 80201d30 <myproc>
    802039ac:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    802039ae:	fdc42503          	lw	a0,-36(s0)
    802039b2:	ffffe097          	auipc	ra,0xffffe
    802039b6:	748080e7          	jalr	1864(ra) # 802020fa <growproc>
    802039ba:	00054863          	bltz	a0,802039ca <sys_sbrk+0x46>
    return -1;
  return addr;
    802039be:	8526                	mv	a0,s1
    802039c0:	64e2                	ld	s1,24(sp)
}
    802039c2:	70a2                	ld	ra,40(sp)
    802039c4:	7402                	ld	s0,32(sp)
    802039c6:	6145                	addi	sp,sp,48
    802039c8:	8082                	ret
    return -1;
    802039ca:	557d                	li	a0,-1
    802039cc:	64e2                	ld	s1,24(sp)
    802039ce:	bfd5                	j	802039c2 <sys_sbrk+0x3e>

00000000802039d0 <sys_sleep>:

uint64
sys_sleep(void)
{
    802039d0:	7139                	addi	sp,sp,-64
    802039d2:	fc06                	sd	ra,56(sp)
    802039d4:	f822                	sd	s0,48(sp)
    802039d6:	0080                	addi	s0,sp,64
  uint ticks0;
#ifdef SCHEDULER_MLFQ
  int slept = 0;
#endif

  if(argint(0, &n) < 0)
    802039d8:	fcc40593          	addi	a1,s0,-52
    802039dc:	4501                	li	a0,0
    802039de:	00000097          	auipc	ra,0x0
    802039e2:	bd0080e7          	jalr	-1072(ra) # 802035ae <argint>
    return -1;
    802039e6:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802039e8:	08054663          	bltz	a0,80203a74 <sys_sleep+0xa4>
    802039ec:	f426                	sd	s1,40(sp)
    802039ee:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    802039f0:	0000d517          	auipc	a0,0xd
    802039f4:	72853503          	ld	a0,1832(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    802039f8:	ffffd097          	auipc	ra,0xffffd
    802039fc:	cf6080e7          	jalr	-778(ra) # 802006ee <acquire>
  ticks0 = ticks;
    80203a00:	0000d797          	auipc	a5,0xd
    80203a04:	7287b783          	ld	a5,1832(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203a08:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203a0c:	fcc42783          	lw	a5,-52(s0)
    80203a10:	cf95                	beqz	a5,80203a4c <sys_sleep+0x7c>
    80203a12:	ec4e                	sd	s3,24(sp)
      if(slept > 0)
        mlfq_account_sleep(myproc(), slept);
#endif
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203a14:	0000d997          	auipc	s3,0xd
    80203a18:	7049b983          	ld	s3,1796(s3) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a1c:	0000d497          	auipc	s1,0xd
    80203a20:	70c4b483          	ld	s1,1804(s1) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    80203a24:	ffffe097          	auipc	ra,0xffffe
    80203a28:	30c080e7          	jalr	780(ra) # 80201d30 <myproc>
    80203a2c:	591c                	lw	a5,48(a0)
    80203a2e:	eba1                	bnez	a5,80203a7e <sys_sleep+0xae>
    sleep(&ticks, &tickslock);
    80203a30:	85ce                	mv	a1,s3
    80203a32:	8526                	mv	a0,s1
    80203a34:	fffff097          	auipc	ra,0xfffff
    80203a38:	d7a080e7          	jalr	-646(ra) # 802027ae <sleep>
  while(ticks - ticks0 < n){
    80203a3c:	409c                	lw	a5,0(s1)
    80203a3e:	412787bb          	subw	a5,a5,s2
    80203a42:	fcc42703          	lw	a4,-52(s0)
    80203a46:	fce7efe3          	bltu	a5,a4,80203a24 <sys_sleep+0x54>
    80203a4a:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    80203a4c:	0000d517          	auipc	a0,0xd
    80203a50:	6cc53503          	ld	a0,1740(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a54:	ffffd097          	auipc	ra,0xffffd
    80203a58:	cee080e7          	jalr	-786(ra) # 80200742 <release>
#ifdef SCHEDULER_MLFQ
  slept = ticks - ticks0;
    80203a5c:	0000d797          	auipc	a5,0xd
    80203a60:	6cc7b783          	ld	a5,1740(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203a64:	4384                	lw	s1,0(a5)
    80203a66:	412484bb          	subw	s1,s1,s2
  if(slept > 0)
    mlfq_account_sleep(myproc(), slept);
#endif
  return 0;
    80203a6a:	4781                	li	a5,0
  if(slept > 0)
    80203a6c:	04904d63          	bgtz	s1,80203ac6 <sys_sleep+0xf6>
    80203a70:	74a2                	ld	s1,40(sp)
    80203a72:	7902                	ld	s2,32(sp)
}
    80203a74:	853e                	mv	a0,a5
    80203a76:	70e2                	ld	ra,56(sp)
    80203a78:	7442                	ld	s0,48(sp)
    80203a7a:	6121                	addi	sp,sp,64
    80203a7c:	8082                	ret
      slept = ticks - ticks0;
    80203a7e:	0000d797          	auipc	a5,0xd
    80203a82:	6aa7b783          	ld	a5,1706(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203a86:	4384                	lw	s1,0(a5)
    80203a88:	412484bb          	subw	s1,s1,s2
      release(&tickslock);
    80203a8c:	0000d517          	auipc	a0,0xd
    80203a90:	68c53503          	ld	a0,1676(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203a94:	ffffd097          	auipc	ra,0xffffd
    80203a98:	cae080e7          	jalr	-850(ra) # 80200742 <release>
      return -1;
    80203a9c:	57fd                	li	a5,-1
      if(slept > 0)
    80203a9e:	00904663          	bgtz	s1,80203aaa <sys_sleep+0xda>
    80203aa2:	74a2                	ld	s1,40(sp)
    80203aa4:	7902                	ld	s2,32(sp)
    80203aa6:	69e2                	ld	s3,24(sp)
    80203aa8:	b7f1                	j	80203a74 <sys_sleep+0xa4>
        mlfq_account_sleep(myproc(), slept);
    80203aaa:	ffffe097          	auipc	ra,0xffffe
    80203aae:	286080e7          	jalr	646(ra) # 80201d30 <myproc>
    80203ab2:	85a6                	mv	a1,s1
    80203ab4:	ffffe097          	auipc	ra,0xffffe
    80203ab8:	07c080e7          	jalr	124(ra) # 80201b30 <mlfq_account_sleep>
      return -1;
    80203abc:	57fd                	li	a5,-1
    80203abe:	74a2                	ld	s1,40(sp)
    80203ac0:	7902                	ld	s2,32(sp)
    80203ac2:	69e2                	ld	s3,24(sp)
    80203ac4:	bf45                	j	80203a74 <sys_sleep+0xa4>
    mlfq_account_sleep(myproc(), slept);
    80203ac6:	ffffe097          	auipc	ra,0xffffe
    80203aca:	26a080e7          	jalr	618(ra) # 80201d30 <myproc>
    80203ace:	85a6                	mv	a1,s1
    80203ad0:	ffffe097          	auipc	ra,0xffffe
    80203ad4:	060080e7          	jalr	96(ra) # 80201b30 <mlfq_account_sleep>
  return 0;
    80203ad8:	4781                	li	a5,0
    80203ada:	74a2                	ld	s1,40(sp)
    80203adc:	7902                	ld	s2,32(sp)
    80203ade:	bf59                	j	80203a74 <sys_sleep+0xa4>

0000000080203ae0 <sys_kill>:

uint64
sys_kill(void)
{
    80203ae0:	1101                	addi	sp,sp,-32
    80203ae2:	ec06                	sd	ra,24(sp)
    80203ae4:	e822                	sd	s0,16(sp)
    80203ae6:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    80203ae8:	fec40593          	addi	a1,s0,-20
    80203aec:	4501                	li	a0,0
    80203aee:	00000097          	auipc	ra,0x0
    80203af2:	ac0080e7          	jalr	-1344(ra) # 802035ae <argint>
    80203af6:	87aa                	mv	a5,a0
    return -1;
    80203af8:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    80203afa:	0007c863          	bltz	a5,80203b0a <sys_kill+0x2a>
  return kill(pid);
    80203afe:	fec42503          	lw	a0,-20(s0)
    80203b02:	fffff097          	auipc	ra,0xfffff
    80203b06:	e9a080e7          	jalr	-358(ra) # 8020299c <kill>
}
    80203b0a:	60e2                	ld	ra,24(sp)
    80203b0c:	6442                	ld	s0,16(sp)
    80203b0e:	6105                	addi	sp,sp,32
    80203b10:	8082                	ret

0000000080203b12 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80203b12:	1101                	addi	sp,sp,-32
    80203b14:	ec06                	sd	ra,24(sp)
    80203b16:	e822                	sd	s0,16(sp)
    80203b18:	e426                	sd	s1,8(sp)
    80203b1a:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80203b1c:	0000d517          	auipc	a0,0xd
    80203b20:	5fc53503          	ld	a0,1532(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b24:	ffffd097          	auipc	ra,0xffffd
    80203b28:	bca080e7          	jalr	-1078(ra) # 802006ee <acquire>
  xticks = ticks;
    80203b2c:	0000d797          	auipc	a5,0xd
    80203b30:	5fc7b783          	ld	a5,1532(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203b34:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203b36:	0000d517          	auipc	a0,0xd
    80203b3a:	5e253503          	ld	a0,1506(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b3e:	ffffd097          	auipc	ra,0xffffd
    80203b42:	c04080e7          	jalr	-1020(ra) # 80200742 <release>
  return xticks;
}
    80203b46:	02049513          	slli	a0,s1,0x20
    80203b4a:	9101                	srli	a0,a0,0x20
    80203b4c:	60e2                	ld	ra,24(sp)
    80203b4e:	6442                	ld	s0,16(sp)
    80203b50:	64a2                	ld	s1,8(sp)
    80203b52:	6105                	addi	sp,sp,32
    80203b54:	8082                	ret

0000000080203b56 <sys_trace>:

uint64
sys_trace(void)
{
    80203b56:	1101                	addi	sp,sp,-32
    80203b58:	ec06                	sd	ra,24(sp)
    80203b5a:	e822                	sd	s0,16(sp)
    80203b5c:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    80203b5e:	fec40593          	addi	a1,s0,-20
    80203b62:	4501                	li	a0,0
    80203b64:	00000097          	auipc	ra,0x0
    80203b68:	a4a080e7          	jalr	-1462(ra) # 802035ae <argint>
    return -1;
    80203b6c:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    80203b6e:	00054b63          	bltz	a0,80203b84 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    80203b72:	ffffe097          	auipc	ra,0xffffe
    80203b76:	1be080e7          	jalr	446(ra) # 80201d30 <myproc>
    80203b7a:	fec42783          	lw	a5,-20(s0)
    80203b7e:	16f52823          	sw	a5,368(a0)
  return 0;
    80203b82:	4781                	li	a5,0
}
    80203b84:	853e                	mv	a0,a5
    80203b86:	60e2                	ld	ra,24(sp)
    80203b88:	6442                	ld	s0,16(sp)
    80203b8a:	6105                	addi	sp,sp,32
    80203b8c:	8082                	ret

0000000080203b8e <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    80203b8e:	7139                	addi	sp,sp,-64
    80203b90:	fc06                	sd	ra,56(sp)
    80203b92:	f822                	sd	s0,48(sp)
    80203b94:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203b96:	fe840593          	addi	a1,s0,-24
    80203b9a:	4501                	li	a0,0
    80203b9c:	00000097          	auipc	ra,0x0
    80203ba0:	a74080e7          	jalr	-1420(ra) # 80203610 <argaddr>
    return -1;
    80203ba4:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    80203ba6:	04054263          	bltz	a0,80203bea <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    80203baa:	0000d797          	auipc	a5,0xd
    80203bae:	57e7b783          	ld	a5,1406(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203bb2:	0007e783          	lwu	a5,0(a5)
    80203bb6:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    80203bba:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203bbe:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    80203bc2:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    80203bc6:	02000613          	li	a2,32
    80203bca:	fc840593          	addi	a1,s0,-56
    80203bce:	fe843503          	ld	a0,-24(s0)
    80203bd2:	ffffd097          	auipc	ra,0xffffd
    80203bd6:	7fc080e7          	jalr	2044(ra) # 802013ce <copyout2>
    80203bda:	00054d63          	bltz	a0,80203bf4 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203bde:	0000d797          	auipc	a5,0xd
    80203be2:	54a7b783          	ld	a5,1354(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203be6:	0007e783          	lwu	a5,0(a5)
}
    80203bea:	853e                	mv	a0,a5
    80203bec:	70e2                	ld	ra,56(sp)
    80203bee:	7442                	ld	s0,48(sp)
    80203bf0:	6121                	addi	sp,sp,64
    80203bf2:	8082                	ret
    return -1;
    80203bf4:	57fd                	li	a5,-1
    80203bf6:	bfd5                	j	80203bea <sys_times+0x5c>

0000000080203bf8 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    80203bf8:	7125                	addi	sp,sp,-416
    80203bfa:	ef06                	sd	ra,408(sp)
    80203bfc:	eb22                	sd	s0,400(sp)
    80203bfe:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203c00:	fe840593          	addi	a1,s0,-24
    80203c04:	4501                	li	a0,0
    80203c06:	00000097          	auipc	ra,0x0
    80203c0a:	a0a080e7          	jalr	-1526(ra) # 80203610 <argaddr>
    80203c0e:	87aa                	mv	a5,a0
    return -1;
    80203c10:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203c12:	0407cb63          	bltz	a5,80203c68 <sys_uname+0x70>

  struct utsname un = {
    80203c16:	00007797          	auipc	a5,0x7
    80203c1a:	2d278793          	addi	a5,a5,722 # 8020aee8 <digits+0x30>
    80203c1e:	e6040713          	addi	a4,s0,-416
    80203c22:	00007817          	auipc	a6,0x7
    80203c26:	44680813          	addi	a6,a6,1094 # 8020b068 <digits+0x1b0>
    80203c2a:	6388                	ld	a0,0(a5)
    80203c2c:	678c                	ld	a1,8(a5)
    80203c2e:	6b90                	ld	a2,16(a5)
    80203c30:	6f94                	ld	a3,24(a5)
    80203c32:	e308                	sd	a0,0(a4)
    80203c34:	e70c                	sd	a1,8(a4)
    80203c36:	eb10                	sd	a2,16(a4)
    80203c38:	ef14                	sd	a3,24(a4)
    80203c3a:	02078793          	addi	a5,a5,32
    80203c3e:	02070713          	addi	a4,a4,32
    80203c42:	ff0794e3          	bne	a5,a6,80203c2a <sys_uname+0x32>
    80203c46:	4394                	lw	a3,0(a5)
    80203c48:	c314                	sw	a3,0(a4)
    80203c4a:	0047d783          	lhu	a5,4(a5)
    80203c4e:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    80203c52:	18600613          	li	a2,390
    80203c56:	e6040593          	addi	a1,s0,-416
    80203c5a:	fe843503          	ld	a0,-24(s0)
    80203c5e:	ffffd097          	auipc	ra,0xffffd
    80203c62:	770080e7          	jalr	1904(ra) # 802013ce <copyout2>
    80203c66:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    80203c68:	60fa                	ld	ra,408(sp)
    80203c6a:	645a                	ld	s0,400(sp)
    80203c6c:	611d                	addi	sp,sp,416
    80203c6e:	8082                	ret

0000000080203c70 <sys_getppid>:

uint64
sys_getppid(void)
{
    80203c70:	1101                	addi	sp,sp,-32
    80203c72:	ec06                	sd	ra,24(sp)
    80203c74:	e822                	sd	s0,16(sp)
    80203c76:	e426                	sd	s1,8(sp)
    80203c78:	e04a                	sd	s2,0(sp)
    80203c7a:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80203c7c:	ffffe097          	auipc	ra,0xffffe
    80203c80:	0b4080e7          	jalr	180(ra) # 80201d30 <myproc>
    80203c84:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    80203c86:	ffffd097          	auipc	ra,0xffffd
    80203c8a:	a68080e7          	jalr	-1432(ra) # 802006ee <acquire>
  if(p->parent){
    80203c8e:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    80203c90:	4901                	li	s2,0
  if(p->parent){
    80203c92:	c399                	beqz	a5,80203c98 <sys_getppid+0x28>
    ppid = p->parent->pid;
    80203c94:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    80203c98:	8526                	mv	a0,s1
    80203c9a:	ffffd097          	auipc	ra,0xffffd
    80203c9e:	aa8080e7          	jalr	-1368(ra) # 80200742 <release>

  return ppid;
}
    80203ca2:	854a                	mv	a0,s2
    80203ca4:	60e2                	ld	ra,24(sp)
    80203ca6:	6442                	ld	s0,16(sp)
    80203ca8:	64a2                	ld	s1,8(sp)
    80203caa:	6902                	ld	s2,0(sp)
    80203cac:	6105                	addi	sp,sp,32
    80203cae:	8082                	ret

0000000080203cb0 <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    80203cb0:	1141                	addi	sp,sp,-16
    80203cb2:	e406                	sd	ra,8(sp)
    80203cb4:	e022                	sd	s0,0(sp)
    80203cb6:	0800                	addi	s0,sp,16
  yield();
    80203cb8:	fffff097          	auipc	ra,0xfffff
    80203cbc:	a04080e7          	jalr	-1532(ra) # 802026bc <yield>
  return 0; // 成功让出后返回 0
}
    80203cc0:	4501                	li	a0,0
    80203cc2:	60a2                	ld	ra,8(sp)
    80203cc4:	6402                	ld	s0,0(sp)
    80203cc6:	0141                	addi	sp,sp,16
    80203cc8:	8082                	ret

0000000080203cca <sys_clone>:

uint64
sys_clone(void)
{
    80203cca:	1101                	addi	sp,sp,-32
    80203ccc:	ec06                	sd	ra,24(sp)
    80203cce:	e822                	sd	s0,16(sp)
    80203cd0:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203cd2:	fe840593          	addi	a1,s0,-24
    80203cd6:	4501                	li	a0,0
    80203cd8:	00000097          	auipc	ra,0x0
    80203cdc:	8d6080e7          	jalr	-1834(ra) # 802035ae <argint>
    return -1;
    80203ce0:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203ce2:	02054563          	bltz	a0,80203d0c <sys_clone+0x42>
    80203ce6:	fe040593          	addi	a1,s0,-32
    80203cea:	4505                	li	a0,1
    80203cec:	00000097          	auipc	ra,0x0
    80203cf0:	924080e7          	jalr	-1756(ra) # 80203610 <argaddr>
    return -1;
    80203cf4:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203cf6:	00054b63          	bltz	a0,80203d0c <sys_clone+0x42>
  
  return clone(flags, stack);
    80203cfa:	fe043583          	ld	a1,-32(s0)
    80203cfe:	fe843503          	ld	a0,-24(s0)
    80203d02:	ffffe097          	auipc	ra,0xffffe
    80203d06:	474080e7          	jalr	1140(ra) # 80202176 <clone>
    80203d0a:	87aa                	mv	a5,a0
}
    80203d0c:	853e                	mv	a0,a5
    80203d0e:	60e2                	ld	ra,24(sp)
    80203d10:	6442                	ld	s0,16(sp)
    80203d12:	6105                	addi	sp,sp,32
    80203d14:	8082                	ret

0000000080203d16 <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    80203d16:	7179                	addi	sp,sp,-48
    80203d18:	f406                	sd	ra,40(sp)
    80203d1a:	f022                	sd	s0,32(sp)
    80203d1c:	ec26                	sd	s1,24(sp)
    80203d1e:	e84a                	sd	s2,16(sp)
    80203d20:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    80203d22:	ffffe097          	auipc	ra,0xffffe
    80203d26:	00e080e7          	jalr	14(ra) # 80201d30 <myproc>
    80203d2a:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    80203d2c:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    80203d30:	fd840593          	addi	a1,s0,-40
    80203d34:	4501                	li	a0,0
    80203d36:	00000097          	auipc	ra,0x0
    80203d3a:	8da080e7          	jalr	-1830(ra) # 80203610 <argaddr>
    80203d3e:	00054563          	bltz	a0,80203d48 <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    80203d42:	fd843503          	ld	a0,-40(s0)
    80203d46:	e901                	bnez	a0,80203d56 <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    80203d48:	854a                	mv	a0,s2
    80203d4a:	70a2                	ld	ra,40(sp)
    80203d4c:	7402                	ld	s0,32(sp)
    80203d4e:	64e2                	ld	s1,24(sp)
    80203d50:	6942                	ld	s2,16(sp)
    80203d52:	6145                	addi	sp,sp,48
    80203d54:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    80203d56:	4125053b          	subw	a0,a0,s2
    80203d5a:	ffffe097          	auipc	ra,0xffffe
    80203d5e:	3a0080e7          	jalr	928(ra) # 802020fa <growproc>
    80203d62:	fe0543e3          	bltz	a0,80203d48 <sys_brk+0x32>
  return p->sz;
    80203d66:	0484b903          	ld	s2,72(s1)
    80203d6a:	bff9                	j	80203d48 <sys_brk+0x32>

0000000080203d6c <sys_gettimeofday>:
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
    80203d6c:	7139                	addi	sp,sp,-64
    80203d6e:	fc06                	sd	ra,56(sp)
    80203d70:	f822                	sd	s0,48(sp)
    80203d72:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203d74:	fd840593          	addi	a1,s0,-40
    80203d78:	4501                	li	a0,0
    80203d7a:	00000097          	auipc	ra,0x0
    80203d7e:	896080e7          	jalr	-1898(ra) # 80203610 <argaddr>
    80203d82:	87aa                	mv	a5,a0
    return -1;
    80203d84:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203d86:	0607c763          	bltz	a5,80203df4 <sys_gettimeofday+0x88>
    80203d8a:	f426                	sd	s1,40(sp)

  acquire(&tickslock);
    80203d8c:	0000d517          	auipc	a0,0xd
    80203d90:	38c53503          	ld	a0,908(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203d94:	ffffd097          	auipc	ra,0xffffd
    80203d98:	95a080e7          	jalr	-1702(ra) # 802006ee <acquire>
  uint t = ticks;
    80203d9c:	0000d797          	auipc	a5,0xd
    80203da0:	38c7b783          	ld	a5,908(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203da4:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203da6:	0000d517          	auipc	a0,0xd
    80203daa:	37253503          	ld	a0,882(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203dae:	ffffd097          	auipc	ra,0xffffd
    80203db2:	994080e7          	jalr	-1644(ra) # 80200742 <release>

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
    80203db6:	02049793          	slli	a5,s1,0x20
    80203dba:	9381                	srli	a5,a5,0x20
    80203dbc:	6705                	lui	a4,0x1
    80203dbe:	38870713          	addi	a4,a4,904 # 1388 <_entry-0x801fec78>
    80203dc2:	02e787b3          	mul	a5,a5,a4
  tv.sec = usec / 1000000;
    80203dc6:	000f4737          	lui	a4,0xf4
    80203dca:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x8010bdc0>
    80203dce:	02e7d6b3          	divu	a3,a5,a4
    80203dd2:	fcd43423          	sd	a3,-56(s0)
  tv.usec = usec % 1000000;
    80203dd6:	02e7f7b3          	remu	a5,a5,a4
    80203dda:	fcf43823          	sd	a5,-48(s0)

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    80203dde:	4641                	li	a2,16
    80203de0:	fc840593          	addi	a1,s0,-56
    80203de4:	fd843503          	ld	a0,-40(s0)
    80203de8:	ffffd097          	auipc	ra,0xffffd
    80203dec:	5e6080e7          	jalr	1510(ra) # 802013ce <copyout2>
    80203df0:	957d                	srai	a0,a0,0x3f
    80203df2:	74a2                	ld	s1,40(sp)
    return -1;
  return 0;
}
    80203df4:	70e2                	ld	ra,56(sp)
    80203df6:	7442                	ld	s0,48(sp)
    80203df8:	6121                	addi	sp,sp,64
    80203dfa:	8082                	ret

0000000080203dfc <sys_nanosleep>:

uint64
sys_nanosleep(void)
{
    80203dfc:	715d                	addi	sp,sp,-80
    80203dfe:	e486                	sd	ra,72(sp)
    80203e00:	e0a2                	sd	s0,64(sp)
    80203e02:	0880                	addi	s0,sp,80
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    80203e04:	fc840593          	addi	a1,s0,-56
    80203e08:	4501                	li	a0,0
    80203e0a:	00000097          	auipc	ra,0x0
    80203e0e:	806080e7          	jalr	-2042(ra) # 80203610 <argaddr>
    return -1;
    80203e12:	57fd                	li	a5,-1
  if(argaddr(0, &req_addr) < 0)
    80203e14:	0a054963          	bltz	a0,80203ec6 <sys_nanosleep+0xca>

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203e18:	4641                	li	a2,16
    80203e1a:	fc843583          	ld	a1,-56(s0)
    80203e1e:	fb840513          	addi	a0,s0,-72
    80203e22:	ffffd097          	auipc	ra,0xffffd
    80203e26:	678080e7          	jalr	1656(ra) # 8020149a <copyin2>
    return -1;
    80203e2a:	57fd                	li	a5,-1
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203e2c:	08054d63          	bltz	a0,80203ec6 <sys_nanosleep+0xca>
    80203e30:	f84a                	sd	s2,48(sp)
    80203e32:	f44e                	sd	s3,40(sp)

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
    80203e34:	6785                	lui	a5,0x1
    80203e36:	38778793          	addi	a5,a5,903 # 1387 <_entry-0x801fec79>
    80203e3a:	fc043903          	ld	s2,-64(s0)
    80203e3e:	993e                	add	s2,s2,a5
    80203e40:	6785                	lui	a5,0x1
    80203e42:	38878793          	addi	a5,a5,904 # 1388 <_entry-0x801fec78>
    80203e46:	02f95933          	divu	s2,s2,a5
    80203e4a:	0c800793          	li	a5,200
    80203e4e:	fb843703          	ld	a4,-72(s0)
    80203e52:	02e787b3          	mul	a5,a5,a4
    80203e56:	993e                	add	s2,s2,a5
  acquire(&tickslock);
    80203e58:	0000d517          	auipc	a0,0xd
    80203e5c:	2c053503          	ld	a0,704(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203e60:	ffffd097          	auipc	ra,0xffffd
    80203e64:	88e080e7          	jalr	-1906(ra) # 802006ee <acquire>
  uint ticks0 = ticks;
    80203e68:	0000d797          	auipc	a5,0xd
    80203e6c:	2c07b783          	ld	a5,704(a5) # 80211128 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203e70:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    80203e74:	02090e63          	beqz	s2,80203eb0 <sys_nanosleep+0xb4>
    80203e78:	fc26                	sd	s1,56(sp)
    80203e7a:	f052                	sd	s4,32(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203e7c:	0000da17          	auipc	s4,0xd
    80203e80:	29ca3a03          	ld	s4,668(s4) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203e84:	84be                	mv	s1,a5
    if(myproc()->killed){
    80203e86:	ffffe097          	auipc	ra,0xffffe
    80203e8a:	eaa080e7          	jalr	-342(ra) # 80201d30 <myproc>
    80203e8e:	591c                	lw	a5,48(a0)
    80203e90:	e3a1                	bnez	a5,80203ed0 <sys_nanosleep+0xd4>
    sleep(&ticks, &tickslock);
    80203e92:	85d2                	mv	a1,s4
    80203e94:	8526                	mv	a0,s1
    80203e96:	fffff097          	auipc	ra,0xfffff
    80203e9a:	918080e7          	jalr	-1768(ra) # 802027ae <sleep>
  while(ticks - ticks0 < wait_ticks){
    80203e9e:	409c                	lw	a5,0(s1)
    80203ea0:	413787bb          	subw	a5,a5,s3
    80203ea4:	1782                	slli	a5,a5,0x20
    80203ea6:	9381                	srli	a5,a5,0x20
    80203ea8:	fd27efe3          	bltu	a5,s2,80203e86 <sys_nanosleep+0x8a>
    80203eac:	74e2                	ld	s1,56(sp)
    80203eae:	7a02                	ld	s4,32(sp)
  }
  release(&tickslock);
    80203eb0:	0000d517          	auipc	a0,0xd
    80203eb4:	26853503          	ld	a0,616(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203eb8:	ffffd097          	auipc	ra,0xffffd
    80203ebc:	88a080e7          	jalr	-1910(ra) # 80200742 <release>
  return 0;
    80203ec0:	4781                	li	a5,0
    80203ec2:	7942                	ld	s2,48(sp)
    80203ec4:	79a2                	ld	s3,40(sp)
}
    80203ec6:	853e                	mv	a0,a5
    80203ec8:	60a6                	ld	ra,72(sp)
    80203eca:	6406                	ld	s0,64(sp)
    80203ecc:	6161                	addi	sp,sp,80
    80203ece:	8082                	ret
      release(&tickslock);
    80203ed0:	0000d517          	auipc	a0,0xd
    80203ed4:	24853503          	ld	a0,584(a0) # 80211118 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203ed8:	ffffd097          	auipc	ra,0xffffd
    80203edc:	86a080e7          	jalr	-1942(ra) # 80200742 <release>
      return -1;
    80203ee0:	57fd                	li	a5,-1
    80203ee2:	74e2                	ld	s1,56(sp)
    80203ee4:	7942                	ld	s2,48(sp)
    80203ee6:	79a2                	ld	s3,40(sp)
    80203ee8:	7a02                	ld	s4,32(sp)
    80203eea:	bff1                	j	80203ec6 <sys_nanosleep+0xca>

0000000080203eec <sys_mmap>:

uint64
sys_mmap(void)
{
    80203eec:	715d                	addi	sp,sp,-80
    80203eee:	e486                	sd	ra,72(sp)
    80203ef0:	e0a2                	sd	s0,64(sp)
    80203ef2:	fc26                	sd	s1,56(sp)
    80203ef4:	f84a                	sd	s2,48(sp)
    80203ef6:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203ef8:	ffffe097          	auipc	ra,0xffffe
    80203efc:	e38080e7          	jalr	-456(ra) # 80201d30 <myproc>
    80203f00:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203f02:	fc840593          	addi	a1,s0,-56
    80203f06:	4501                	li	a0,0
    80203f08:	fffff097          	auipc	ra,0xfffff
    80203f0c:	708080e7          	jalr	1800(ra) # 80203610 <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203f10:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203f12:	10054c63          	bltz	a0,8020402a <sys_mmap+0x13e>
    80203f16:	fc040593          	addi	a1,s0,-64
    80203f1a:	4505                	li	a0,1
    80203f1c:	fffff097          	auipc	ra,0xfffff
    80203f20:	6f4080e7          	jalr	1780(ra) # 80203610 <argaddr>
    80203f24:	10054363          	bltz	a0,8020402a <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203f28:	fbc40593          	addi	a1,s0,-68
    80203f2c:	4509                	li	a0,2
    80203f2e:	fffff097          	auipc	ra,0xfffff
    80203f32:	680080e7          	jalr	1664(ra) # 802035ae <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203f36:	0e054a63          	bltz	a0,8020402a <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203f3a:	fb840593          	addi	a1,s0,-72
    80203f3e:	450d                	li	a0,3
    80203f40:	fffff097          	auipc	ra,0xfffff
    80203f44:	66e080e7          	jalr	1646(ra) # 802035ae <argint>
    80203f48:	0e054163          	bltz	a0,8020402a <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203f4c:	fb440593          	addi	a1,s0,-76
    80203f50:	4511                	li	a0,4
    80203f52:	fffff097          	auipc	ra,0xfffff
    80203f56:	65c080e7          	jalr	1628(ra) # 802035ae <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203f5a:	0c054863          	bltz	a0,8020402a <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203f5e:	fb040593          	addi	a1,s0,-80
    80203f62:	4515                	li	a0,5
    80203f64:	fffff097          	auipc	ra,0xfffff
    80203f68:	64a080e7          	jalr	1610(ra) # 802035ae <argint>
    80203f6c:	0c054663          	bltz	a0,80204038 <sys_mmap+0x14c>

  if (len == 0 || offset % PGSIZE != 0)
    80203f70:	fc043583          	ld	a1,-64(s0)
    80203f74:	c9dd                	beqz	a1,8020402a <sys_mmap+0x13e>
    return -1;
  if (flags & MAP_FIXED)
    80203f76:	fb842783          	lw	a5,-72(s0)
    80203f7a:	8bc1                	andi	a5,a5,16
    80203f7c:	fb042703          	lw	a4,-80(s0)
    80203f80:	1752                	slli	a4,a4,0x34
    80203f82:	9351                	srli	a4,a4,0x34
    80203f84:	8fd9                	or	a5,a5,a4
    80203f86:	e3d5                	bnez	a5,8020402a <sys_mmap+0x13e>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    80203f88:	6705                	lui	a4,0x1
    80203f8a:	177d                	addi	a4,a4,-1 # fff <_entry-0x801ff001>
    80203f8c:	95ba                	add	a1,a1,a4
    80203f8e:	777d                	lui	a4,0xfffff
    80203f90:	8df9                	and	a1,a1,a4
    80203f92:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203f96:	19090713          	addi	a4,s2,400
    80203f9a:	4641                	li	a2,16
    if (!p->vmas[i].valid) {
    80203f9c:	4314                	lw	a3,0(a4)
    80203f9e:	ca81                	beqz	a3,80203fae <sys_mmap+0xc2>
  for (int i = 0; i < NVMA; i++) {
    80203fa0:	2785                	addiw	a5,a5,1
    80203fa2:	03070713          	addi	a4,a4,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    80203fa6:	fec79be3          	bne	a5,a2,80203f9c <sys_mmap+0xb0>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203faa:	54fd                	li	s1,-1
    80203fac:	a8bd                	j	8020402a <sys_mmap+0x13e>
    80203fae:	f44e                	sd	s3,40(sp)
      v = &p->vmas[i];
    80203fb0:	00179993          	slli	s3,a5,0x1
    80203fb4:	99be                	add	s3,s3,a5
    80203fb6:	0992                	slli	s3,s3,0x4
    80203fb8:	19098993          	addi	s3,s3,400
    80203fbc:	99ca                	add	s3,s3,s2
  if (v == 0)
    80203fbe:	06098f63          	beqz	s3,8020403c <sys_mmap+0x150>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203fc2:	854a                	mv	a0,s2
    80203fc4:	ffffe097          	auipc	ra,0xffffe
    80203fc8:	a1a080e7          	jalr	-1510(ra) # 802019de <mmap_find_addr>
    80203fcc:	84aa                	mv	s1,a0
  if (va == 0)
    80203fce:	c935                	beqz	a0,80204042 <sys_mmap+0x156>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203fd0:	fb842703          	lw	a4,-72(s0)
    80203fd4:	02077793          	andi	a5,a4,32
    80203fd8:	efb5                	bnez	a5,80204054 <sys_mmap+0x168>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203fda:	fb442783          	lw	a5,-76(s0)
    80203fde:	0007861b          	sext.w	a2,a5
    80203fe2:	46bd                	li	a3,15
    80203fe4:	06c6e263          	bltu	a3,a2,80204048 <sys_mmap+0x15c>
    80203fe8:	07e9                	addi	a5,a5,26
    80203fea:	078e                	slli	a5,a5,0x3
    80203fec:	00f90533          	add	a0,s2,a5
    80203ff0:	6508                	ld	a0,8(a0)
    80203ff2:	cd31                	beqz	a0,8020404e <sys_mmap+0x162>
      return -1;
  }

  v->start = va;
    80203ff4:	0099b423          	sd	s1,8(s3)
  v->end   = va + len;
    80203ff8:	fc043783          	ld	a5,-64(s0)
    80203ffc:	97a6                	add	a5,a5,s1
    80203ffe:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80204002:	fbc42783          	lw	a5,-68(s0)
    80204006:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    8020400a:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    8020400e:	fb042783          	lw	a5,-80(s0)
    80204012:	02f9b423          	sd	a5,40(s3)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80204016:	00000097          	auipc	ra,0x0
    8020401a:	6f6080e7          	jalr	1782(ra) # 8020470c <filedup>
    8020401e:	02a9b023          	sd	a0,32(s3)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80204022:	4785                	li	a5,1
    80204024:	00f9a023          	sw	a5,0(s3)

  return va;                   // 返回映射的起始地址
    80204028:	79a2                	ld	s3,40(sp)
}
    8020402a:	8526                	mv	a0,s1
    8020402c:	60a6                	ld	ra,72(sp)
    8020402e:	6406                	ld	s0,64(sp)
    80204030:	74e2                	ld	s1,56(sp)
    80204032:	7942                	ld	s2,48(sp)
    80204034:	6161                	addi	sp,sp,80
    80204036:	8082                	ret
    return -1;
    80204038:	54fd                	li	s1,-1
    8020403a:	bfc5                	j	8020402a <sys_mmap+0x13e>
    return -1;               // VMA 槽已满
    8020403c:	54fd                	li	s1,-1
    8020403e:	79a2                	ld	s3,40(sp)
    80204040:	b7ed                	j	8020402a <sys_mmap+0x13e>
    return -1;
    80204042:	54fd                	li	s1,-1
    80204044:	79a2                	ld	s3,40(sp)
    80204046:	b7d5                	j	8020402a <sys_mmap+0x13e>
      return -1;
    80204048:	54fd                	li	s1,-1
    8020404a:	79a2                	ld	s3,40(sp)
    8020404c:	bff9                	j	8020402a <sys_mmap+0x13e>
    8020404e:	54fd                	li	s1,-1
    80204050:	79a2                	ld	s3,40(sp)
    80204052:	bfe1                	j	8020402a <sys_mmap+0x13e>
  v->start = va;
    80204054:	00a9b423          	sd	a0,8(s3)
  v->end   = va + len;
    80204058:	fc043783          	ld	a5,-64(s0)
    8020405c:	97aa                	add	a5,a5,a0
    8020405e:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80204062:	fbc42783          	lw	a5,-68(s0)
    80204066:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    8020406a:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    8020406e:	fb042783          	lw	a5,-80(s0)
    80204072:	02f9b423          	sd	a5,40(s3)
    80204076:	4501                	li	a0,0
    80204078:	b75d                	j	8020401e <sys_mmap+0x132>

000000008020407a <sys_munmap>:

uint64
sys_munmap(void)
{
    8020407a:	7139                	addi	sp,sp,-64
    8020407c:	fc06                	sd	ra,56(sp)
    8020407e:	f822                	sd	s0,48(sp)
    80204080:	f04a                	sd	s2,32(sp)
    80204082:	ec4e                	sd	s3,24(sp)
    80204084:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80204086:	ffffe097          	auipc	ra,0xffffe
    8020408a:	caa080e7          	jalr	-854(ra) # 80201d30 <myproc>
    8020408e:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80204090:	fc840593          	addi	a1,s0,-56
    80204094:	4501                	li	a0,0
    80204096:	fffff097          	auipc	ra,0xfffff
    8020409a:	57a080e7          	jalr	1402(ra) # 80203610 <argaddr>
    return -1;
    8020409e:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    802040a0:	0c054e63          	bltz	a0,8020417c <sys_munmap+0x102>
    802040a4:	fc440593          	addi	a1,s0,-60
    802040a8:	4505                	li	a0,1
    802040aa:	fffff097          	auipc	ra,0xfffff
    802040ae:	504080e7          	jalr	1284(ra) # 802035ae <argint>
    802040b2:	0c054c63          	bltz	a0,8020418a <sys_munmap+0x110>

  if (addr % PGSIZE != 0)
    802040b6:	fc843503          	ld	a0,-56(s0)
    802040ba:	03451793          	slli	a5,a0,0x34
    802040be:	0347d993          	srli	s3,a5,0x34
    802040c2:	e7f1                	bnez	a5,8020418e <sys_munmap+0x114>
    return -1;
  len = PGROUNDUP(len);
    802040c4:	fc442783          	lw	a5,-60(s0)
    802040c8:	6685                	lui	a3,0x1
    802040ca:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    802040cc:	9ebd                	addw	a3,a3,a5
    802040ce:	77fd                	lui	a5,0xfffff
    802040d0:	8efd                	and	a3,a3,a5
    802040d2:	2681                	sext.w	a3,a3
    802040d4:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    802040d8:	c2d5                	beqz	a3,8020417c <sys_munmap+0x102>
    802040da:	f426                	sd	s1,40(sp)
    802040dc:	19090793          	addi	a5,s2,400
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    802040e0:	4481                	li	s1,0
    802040e2:	45c1                	li	a1,16
    802040e4:	a031                	j	802040f0 <sys_munmap+0x76>
    802040e6:	2485                	addiw	s1,s1,1
    802040e8:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    802040ec:	08b48663          	beq	s1,a1,80204178 <sys_munmap+0xfe>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    802040f0:	4398                	lw	a4,0(a5)
    802040f2:	db75                	beqz	a4,802040e6 <sys_munmap+0x6c>
    802040f4:	6798                	ld	a4,8(a5)
    802040f6:	fee518e3          	bne	a0,a4,802040e6 <sys_munmap+0x6c>
    802040fa:	6b90                	ld	a2,16(a5)
    802040fc:	40e60733          	sub	a4,a2,a4
    80204100:	fed713e3          	bne	a4,a3,802040e6 <sys_munmap+0x6c>
    80204104:	e852                	sd	s4,16(sp)
    struct vma *v = &p->vmas[i];
    80204106:	00149a13          	slli	s4,s1,0x1
    8020410a:	009a05b3          	add	a1,s4,s1
    8020410e:	0592                	slli	a1,a1,0x4
    80204110:	19058593          	addi	a1,a1,400 # 1190 <_entry-0x801fee70>
      vma_writeback(p, v);    // 写回共享映射
    80204114:	95ca                	add	a1,a1,s2
    80204116:	854a                	mv	a0,s2
    80204118:	ffffd097          	auipc	ra,0xffffd
    8020411c:	78c080e7          	jalr	1932(ra) # 802018a4 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80204120:	9a26                	add	s4,s4,s1
    80204122:	0a12                	slli	s4,s4,0x4
    80204124:	9a4a                	add	s4,s4,s2
    80204126:	1aca2683          	lw	a3,428(s4)
    8020412a:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    8020412e:	fc442783          	lw	a5,-60(s0)
    80204132:	41f7d61b          	sraiw	a2,a5,0x1f
    80204136:	0146561b          	srliw	a2,a2,0x14
    8020413a:	9e3d                	addw	a2,a2,a5
    8020413c:	8a85                	andi	a3,a3,1
    8020413e:	40c6561b          	sraiw	a2,a2,0xc
    80204142:	fc843583          	ld	a1,-56(s0)
    80204146:	05093503          	ld	a0,80(s2)
    8020414a:	ffffd097          	auipc	ra,0xffffd
    8020414e:	cf8080e7          	jalr	-776(ra) # 80200e42 <vmunmap>

      if (v->vm_file) {
    80204152:	1b0a3503          	ld	a0,432(s4)
    80204156:	c519                	beqz	a0,80204164 <sys_munmap+0xea>
        fileclose(v->vm_file);
    80204158:	00000097          	auipc	ra,0x0
    8020415c:	606080e7          	jalr	1542(ra) # 8020475e <fileclose>
        v->vm_file = 0;
    80204160:	1a0a3823          	sd	zero,432(s4)
      }
      v->valid = 0;
    80204164:	00149793          	slli	a5,s1,0x1
    80204168:	97a6                	add	a5,a5,s1
    8020416a:	0792                	slli	a5,a5,0x4
    8020416c:	993e                	add	s2,s2,a5
    8020416e:	18092823          	sw	zero,400(s2)
      return 0;
    80204172:	74a2                	ld	s1,40(sp)
    80204174:	6a42                	ld	s4,16(sp)
    80204176:	a019                	j	8020417c <sys_munmap+0x102>
    }
  }
  return -1;                  // 未找到匹配的映射
    80204178:	59fd                	li	s3,-1
    8020417a:	74a2                	ld	s1,40(sp)
}
    8020417c:	854e                	mv	a0,s3
    8020417e:	70e2                	ld	ra,56(sp)
    80204180:	7442                	ld	s0,48(sp)
    80204182:	7902                	ld	s2,32(sp)
    80204184:	69e2                	ld	s3,24(sp)
    80204186:	6121                	addi	sp,sp,64
    80204188:	8082                	ret
    return -1;
    8020418a:	59fd                	li	s3,-1
    8020418c:	bfc5                	j	8020417c <sys_munmap+0x102>
    return -1;
    8020418e:	59fd                	li	s3,-1
    80204190:	b7f5                	j	8020417c <sys_munmap+0x102>

0000000080204192 <sys_set_priority>:
#endif

#if defined(SCHEDULER_PRIORITY) || defined(SCHEDULER_MLFQ)
uint64
sys_set_priority(void)
{
    80204192:	7179                	addi	sp,sp,-48
    80204194:	f406                	sd	ra,40(sp)
    80204196:	f022                	sd	s0,32(sp)
    80204198:	1800                	addi	s0,sp,48
  int priority;
  if(argint(0, &priority) < 0)
    8020419a:	fdc40593          	addi	a1,s0,-36
    8020419e:	4501                	li	a0,0
    802041a0:	fffff097          	auipc	ra,0xfffff
    802041a4:	40e080e7          	jalr	1038(ra) # 802035ae <argint>
    return -1;
    802041a8:	57fd                	li	a5,-1
  if(argint(0, &priority) < 0)
    802041aa:	04054963          	bltz	a0,802041fc <sys_set_priority+0x6a>
    802041ae:	ec26                	sd	s1,24(sp)
  struct proc *p = myproc();
    802041b0:	ffffe097          	auipc	ra,0xffffe
    802041b4:	b80080e7          	jalr	-1152(ra) # 80201d30 <myproc>
    802041b8:	84aa                	mv	s1,a0
  acquire(&p->lock);
  p->priority = priority;
  release(&p->lock);
#endif
#ifdef SCHEDULER_MLFQ
  acquire(&p->lock);
    802041ba:	ffffc097          	auipc	ra,0xffffc
    802041be:	534080e7          	jalr	1332(ra) # 802006ee <acquire>
  p->priority = mlfq_clamp_priority(priority);
    802041c2:	fdc42503          	lw	a0,-36(s0)
    802041c6:	ffffe097          	auipc	ra,0xffffe
    802041ca:	944080e7          	jalr	-1724(ra) # 80201b0a <mlfq_clamp_priority>
    802041ce:	16a4aa23          	sw	a0,372(s1)
  p->base_priority = p->priority;
    802041d2:	18a4a423          	sw	a0,392(s1)
  p->ticks_used = 0;
    802041d6:	1604ac23          	sw	zero,376(s1)
  p->eval_ticks = 0;
    802041da:	1604ae23          	sw	zero,380(s1)
  p->cpu_ticks = 0;
    802041de:	1804a023          	sw	zero,384(s1)
  p->sleep_ticks = 0;
    802041e2:	1804a223          	sw	zero,388(s1)
  release(&p->lock);
    802041e6:	8526                	mv	a0,s1
    802041e8:	ffffc097          	auipc	ra,0xffffc
    802041ec:	55a080e7          	jalr	1370(ra) # 80200742 <release>
#endif
  yield();
    802041f0:	ffffe097          	auipc	ra,0xffffe
    802041f4:	4cc080e7          	jalr	1228(ra) # 802026bc <yield>
  return 0;
    802041f8:	4781                	li	a5,0
    802041fa:	64e2                	ld	s1,24(sp)
}
    802041fc:	853e                	mv	a0,a5
    802041fe:	70a2                	ld	ra,40(sp)
    80204200:	7402                	ld	s0,32(sp)
    80204202:	6145                	addi	sp,sp,48
    80204204:	8082                	ret

0000000080204206 <sys_get_priority>:

uint64
sys_get_priority(void)
{
    80204206:	1101                	addi	sp,sp,-32
    80204208:	ec06                	sd	ra,24(sp)
    8020420a:	e822                	sd	s0,16(sp)
    8020420c:	e426                	sd	s1,8(sp)
    8020420e:	e04a                	sd	s2,0(sp)
    80204210:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80204212:	ffffe097          	auipc	ra,0xffffe
    80204216:	b1e080e7          	jalr	-1250(ra) # 80201d30 <myproc>
    8020421a:	84aa                	mv	s1,a0
  acquire(&p->lock);
    8020421c:	ffffc097          	auipc	ra,0xffffc
    80204220:	4d2080e7          	jalr	1234(ra) # 802006ee <acquire>
  int priority = p->priority;
    80204224:	1744a903          	lw	s2,372(s1)
  release(&p->lock);
    80204228:	8526                	mv	a0,s1
    8020422a:	ffffc097          	auipc	ra,0xffffc
    8020422e:	518080e7          	jalr	1304(ra) # 80200742 <release>
  return priority;
}
    80204232:	854a                	mv	a0,s2
    80204234:	60e2                	ld	ra,24(sp)
    80204236:	6442                	ld	s0,16(sp)
    80204238:	64a2                	ld	s1,8(sp)
    8020423a:	6902                	ld	s2,0(sp)
    8020423c:	6105                	addi	sp,sp,32
    8020423e:	8082                	ret

0000000080204240 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80204240:	7139                	addi	sp,sp,-64
    80204242:	fc06                	sd	ra,56(sp)
    80204244:	f822                	sd	s0,48(sp)
    80204246:	f426                	sd	s1,40(sp)
    80204248:	f04a                	sd	s2,32(sp)
    8020424a:	ec4e                	sd	s3,24(sp)
    8020424c:	e852                	sd	s4,16(sp)
    8020424e:	e456                	sd	s5,8(sp)
    80204250:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80204252:	00007597          	auipc	a1,0x7
    80204256:	98658593          	addi	a1,a1,-1658 # 8020abd8 <etext+0xbd8>
    8020425a:	00024517          	auipc	a0,0x24
    8020425e:	34650513          	addi	a0,a0,838 # 802285a0 <bcache>
    80204262:	ffffc097          	auipc	ra,0xffffc
    80204266:	448080e7          	jalr	1096(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    8020426a:	00028797          	auipc	a5,0x28
    8020426e:	33678793          	addi	a5,a5,822 # 8022c5a0 <bcache+0x4000>
    80204272:	00029717          	auipc	a4,0x29
    80204276:	99670713          	addi	a4,a4,-1642 # 8022cc08 <bcache+0x4668>
    8020427a:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    8020427e:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80204282:	00024497          	auipc	s1,0x24
    80204286:	33648493          	addi	s1,s1,822 # 802285b8 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    8020428a:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    8020428c:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    8020428e:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80204290:	00007a97          	auipc	s5,0x7
    80204294:	950a8a93          	addi	s5,s5,-1712 # 8020abe0 <etext+0xbe0>
    b->refcnt = 0;
    80204298:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    8020429c:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    802042a0:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    802042a4:	6b893783          	ld	a5,1720(s2)
    802042a8:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    802042aa:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    802042ae:	85d6                	mv	a1,s5
    802042b0:	01048513          	addi	a0,s1,16
    802042b4:	00000097          	auipc	ra,0x0
    802042b8:	26c080e7          	jalr	620(ra) # 80204520 <initsleeplock>
    bcache.head.next->prev = b;
    802042bc:	6b893783          	ld	a5,1720(s2)
    802042c0:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    802042c2:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    802042c6:	25848493          	addi	s1,s1,600
    802042ca:	fd3497e3          	bne	s1,s3,80204298 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    802042ce:	70e2                	ld	ra,56(sp)
    802042d0:	7442                	ld	s0,48(sp)
    802042d2:	74a2                	ld	s1,40(sp)
    802042d4:	7902                	ld	s2,32(sp)
    802042d6:	69e2                	ld	s3,24(sp)
    802042d8:	6a42                	ld	s4,16(sp)
    802042da:	6aa2                	ld	s5,8(sp)
    802042dc:	6121                	addi	sp,sp,64
    802042de:	8082                	ret

00000000802042e0 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    802042e0:	7179                	addi	sp,sp,-48
    802042e2:	f406                	sd	ra,40(sp)
    802042e4:	f022                	sd	s0,32(sp)
    802042e6:	ec26                	sd	s1,24(sp)
    802042e8:	e84a                	sd	s2,16(sp)
    802042ea:	e44e                	sd	s3,8(sp)
    802042ec:	1800                	addi	s0,sp,48
    802042ee:	892a                	mv	s2,a0
    802042f0:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    802042f2:	00024517          	auipc	a0,0x24
    802042f6:	2ae50513          	addi	a0,a0,686 # 802285a0 <bcache>
    802042fa:	ffffc097          	auipc	ra,0xffffc
    802042fe:	3f4080e7          	jalr	1012(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80204302:	00029497          	auipc	s1,0x29
    80204306:	9564b483          	ld	s1,-1706(s1) # 8022cc58 <bcache+0x46b8>
    8020430a:	00029797          	auipc	a5,0x29
    8020430e:	8fe78793          	addi	a5,a5,-1794 # 8022cc08 <bcache+0x4668>
    80204312:	02f48f63          	beq	s1,a5,80204350 <bread+0x70>
    80204316:	873e                	mv	a4,a5
    80204318:	a021                	j	80204320 <bread+0x40>
    8020431a:	68a4                	ld	s1,80(s1)
    8020431c:	02e48a63          	beq	s1,a4,80204350 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80204320:	449c                	lw	a5,8(s1)
    80204322:	ff279ce3          	bne	a5,s2,8020431a <bread+0x3a>
    80204326:	44dc                	lw	a5,12(s1)
    80204328:	ff3799e3          	bne	a5,s3,8020431a <bread+0x3a>
      b->refcnt++;
    8020432c:	40bc                	lw	a5,64(s1)
    8020432e:	2785                	addiw	a5,a5,1
    80204330:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80204332:	00024517          	auipc	a0,0x24
    80204336:	26e50513          	addi	a0,a0,622 # 802285a0 <bcache>
    8020433a:	ffffc097          	auipc	ra,0xffffc
    8020433e:	408080e7          	jalr	1032(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80204342:	01048513          	addi	a0,s1,16
    80204346:	00000097          	auipc	ra,0x0
    8020434a:	214080e7          	jalr	532(ra) # 8020455a <acquiresleep>
      return b;
    8020434e:	a8b9                	j	802043ac <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80204350:	00029497          	auipc	s1,0x29
    80204354:	9004b483          	ld	s1,-1792(s1) # 8022cc50 <bcache+0x46b0>
    80204358:	00029797          	auipc	a5,0x29
    8020435c:	8b078793          	addi	a5,a5,-1872 # 8022cc08 <bcache+0x4668>
    80204360:	00f48863          	beq	s1,a5,80204370 <bread+0x90>
    80204364:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80204366:	40bc                	lw	a5,64(s1)
    80204368:	cf81                	beqz	a5,80204380 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    8020436a:	64a4                	ld	s1,72(s1)
    8020436c:	fee49de3          	bne	s1,a4,80204366 <bread+0x86>
  panic("bget: no buffers");
    80204370:	00007517          	auipc	a0,0x7
    80204374:	87850513          	addi	a0,a0,-1928 # 8020abe8 <etext+0xbe8>
    80204378:	ffffc097          	auipc	ra,0xffffc
    8020437c:	dcc080e7          	jalr	-564(ra) # 80200144 <panic>
      b->dev = dev;
    80204380:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80204384:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80204388:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    8020438c:	4785                	li	a5,1
    8020438e:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80204390:	00024517          	auipc	a0,0x24
    80204394:	21050513          	addi	a0,a0,528 # 802285a0 <bcache>
    80204398:	ffffc097          	auipc	ra,0xffffc
    8020439c:	3aa080e7          	jalr	938(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    802043a0:	01048513          	addi	a0,s1,16
    802043a4:	00000097          	auipc	ra,0x0
    802043a8:	1b6080e7          	jalr	438(ra) # 8020455a <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    802043ac:	409c                	lw	a5,0(s1)
    802043ae:	cb89                	beqz	a5,802043c0 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    802043b0:	8526                	mv	a0,s1
    802043b2:	70a2                	ld	ra,40(sp)
    802043b4:	7402                	ld	s0,32(sp)
    802043b6:	64e2                	ld	s1,24(sp)
    802043b8:	6942                	ld	s2,16(sp)
    802043ba:	69a2                	ld	s3,8(sp)
    802043bc:	6145                	addi	sp,sp,48
    802043be:	8082                	ret
    disk_read(b);
    802043c0:	8526                	mv	a0,s1
    802043c2:	00002097          	auipc	ra,0x2
    802043c6:	5e0080e7          	jalr	1504(ra) # 802069a2 <disk_read>
    b->valid = 1;
    802043ca:	4785                	li	a5,1
    802043cc:	c09c                	sw	a5,0(s1)
  return b;
    802043ce:	b7cd                	j	802043b0 <bread+0xd0>

00000000802043d0 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    802043d0:	1101                	addi	sp,sp,-32
    802043d2:	ec06                	sd	ra,24(sp)
    802043d4:	e822                	sd	s0,16(sp)
    802043d6:	e426                	sd	s1,8(sp)
    802043d8:	1000                	addi	s0,sp,32
    802043da:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802043dc:	0541                	addi	a0,a0,16
    802043de:	00000097          	auipc	ra,0x0
    802043e2:	216080e7          	jalr	534(ra) # 802045f4 <holdingsleep>
    802043e6:	c919                	beqz	a0,802043fc <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    802043e8:	8526                	mv	a0,s1
    802043ea:	00002097          	auipc	ra,0x2
    802043ee:	5d2080e7          	jalr	1490(ra) # 802069bc <disk_write>
}
    802043f2:	60e2                	ld	ra,24(sp)
    802043f4:	6442                	ld	s0,16(sp)
    802043f6:	64a2                	ld	s1,8(sp)
    802043f8:	6105                	addi	sp,sp,32
    802043fa:	8082                	ret
    panic("bwrite");
    802043fc:	00007517          	auipc	a0,0x7
    80204400:	80450513          	addi	a0,a0,-2044 # 8020ac00 <etext+0xc00>
    80204404:	ffffc097          	auipc	ra,0xffffc
    80204408:	d40080e7          	jalr	-704(ra) # 80200144 <panic>

000000008020440c <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    8020440c:	1101                	addi	sp,sp,-32
    8020440e:	ec06                	sd	ra,24(sp)
    80204410:	e822                	sd	s0,16(sp)
    80204412:	e426                	sd	s1,8(sp)
    80204414:	e04a                	sd	s2,0(sp)
    80204416:	1000                	addi	s0,sp,32
    80204418:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    8020441a:	01050913          	addi	s2,a0,16
    8020441e:	854a                	mv	a0,s2
    80204420:	00000097          	auipc	ra,0x0
    80204424:	1d4080e7          	jalr	468(ra) # 802045f4 <holdingsleep>
    80204428:	c925                	beqz	a0,80204498 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    8020442a:	854a                	mv	a0,s2
    8020442c:	00000097          	auipc	ra,0x0
    80204430:	184080e7          	jalr	388(ra) # 802045b0 <releasesleep>

  acquire(&bcache.lock);
    80204434:	00024517          	auipc	a0,0x24
    80204438:	16c50513          	addi	a0,a0,364 # 802285a0 <bcache>
    8020443c:	ffffc097          	auipc	ra,0xffffc
    80204440:	2b2080e7          	jalr	690(ra) # 802006ee <acquire>
  b->refcnt--;
    80204444:	40bc                	lw	a5,64(s1)
    80204446:	37fd                	addiw	a5,a5,-1
    80204448:	0007871b          	sext.w	a4,a5
    8020444c:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    8020444e:	e71d                	bnez	a4,8020447c <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80204450:	68b8                	ld	a4,80(s1)
    80204452:	64bc                	ld	a5,72(s1)
    80204454:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80204456:	68b8                	ld	a4,80(s1)
    80204458:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    8020445a:	00028797          	auipc	a5,0x28
    8020445e:	14678793          	addi	a5,a5,326 # 8022c5a0 <bcache+0x4000>
    80204462:	6b87b703          	ld	a4,1720(a5)
    80204466:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80204468:	00028717          	auipc	a4,0x28
    8020446c:	7a070713          	addi	a4,a4,1952 # 8022cc08 <bcache+0x4668>
    80204470:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80204472:	6b87b703          	ld	a4,1720(a5)
    80204476:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80204478:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    8020447c:	00024517          	auipc	a0,0x24
    80204480:	12450513          	addi	a0,a0,292 # 802285a0 <bcache>
    80204484:	ffffc097          	auipc	ra,0xffffc
    80204488:	2be080e7          	jalr	702(ra) # 80200742 <release>
}
    8020448c:	60e2                	ld	ra,24(sp)
    8020448e:	6442                	ld	s0,16(sp)
    80204490:	64a2                	ld	s1,8(sp)
    80204492:	6902                	ld	s2,0(sp)
    80204494:	6105                	addi	sp,sp,32
    80204496:	8082                	ret
    panic("brelse");
    80204498:	00006517          	auipc	a0,0x6
    8020449c:	77050513          	addi	a0,a0,1904 # 8020ac08 <etext+0xc08>
    802044a0:	ffffc097          	auipc	ra,0xffffc
    802044a4:	ca4080e7          	jalr	-860(ra) # 80200144 <panic>

00000000802044a8 <bpin>:

void
bpin(struct buf *b) {
    802044a8:	1101                	addi	sp,sp,-32
    802044aa:	ec06                	sd	ra,24(sp)
    802044ac:	e822                	sd	s0,16(sp)
    802044ae:	e426                	sd	s1,8(sp)
    802044b0:	1000                	addi	s0,sp,32
    802044b2:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802044b4:	00024517          	auipc	a0,0x24
    802044b8:	0ec50513          	addi	a0,a0,236 # 802285a0 <bcache>
    802044bc:	ffffc097          	auipc	ra,0xffffc
    802044c0:	232080e7          	jalr	562(ra) # 802006ee <acquire>
  b->refcnt++;
    802044c4:	40bc                	lw	a5,64(s1)
    802044c6:	2785                	addiw	a5,a5,1
    802044c8:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802044ca:	00024517          	auipc	a0,0x24
    802044ce:	0d650513          	addi	a0,a0,214 # 802285a0 <bcache>
    802044d2:	ffffc097          	auipc	ra,0xffffc
    802044d6:	270080e7          	jalr	624(ra) # 80200742 <release>
}
    802044da:	60e2                	ld	ra,24(sp)
    802044dc:	6442                	ld	s0,16(sp)
    802044de:	64a2                	ld	s1,8(sp)
    802044e0:	6105                	addi	sp,sp,32
    802044e2:	8082                	ret

00000000802044e4 <bunpin>:

void
bunpin(struct buf *b) {
    802044e4:	1101                	addi	sp,sp,-32
    802044e6:	ec06                	sd	ra,24(sp)
    802044e8:	e822                	sd	s0,16(sp)
    802044ea:	e426                	sd	s1,8(sp)
    802044ec:	1000                	addi	s0,sp,32
    802044ee:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802044f0:	00024517          	auipc	a0,0x24
    802044f4:	0b050513          	addi	a0,a0,176 # 802285a0 <bcache>
    802044f8:	ffffc097          	auipc	ra,0xffffc
    802044fc:	1f6080e7          	jalr	502(ra) # 802006ee <acquire>
  b->refcnt--;
    80204500:	40bc                	lw	a5,64(s1)
    80204502:	37fd                	addiw	a5,a5,-1
    80204504:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80204506:	00024517          	auipc	a0,0x24
    8020450a:	09a50513          	addi	a0,a0,154 # 802285a0 <bcache>
    8020450e:	ffffc097          	auipc	ra,0xffffc
    80204512:	234080e7          	jalr	564(ra) # 80200742 <release>
}
    80204516:	60e2                	ld	ra,24(sp)
    80204518:	6442                	ld	s0,16(sp)
    8020451a:	64a2                	ld	s1,8(sp)
    8020451c:	6105                	addi	sp,sp,32
    8020451e:	8082                	ret

0000000080204520 <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80204520:	1101                	addi	sp,sp,-32
    80204522:	ec06                	sd	ra,24(sp)
    80204524:	e822                	sd	s0,16(sp)
    80204526:	e426                	sd	s1,8(sp)
    80204528:	e04a                	sd	s2,0(sp)
    8020452a:	1000                	addi	s0,sp,32
    8020452c:	84aa                	mv	s1,a0
    8020452e:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80204530:	00006597          	auipc	a1,0x6
    80204534:	6e058593          	addi	a1,a1,1760 # 8020ac10 <etext+0xc10>
    80204538:	0521                	addi	a0,a0,8
    8020453a:	ffffc097          	auipc	ra,0xffffc
    8020453e:	170080e7          	jalr	368(ra) # 802006aa <initlock>
  lk->name = name;
    80204542:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80204546:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    8020454a:	0204a423          	sw	zero,40(s1)
}
    8020454e:	60e2                	ld	ra,24(sp)
    80204550:	6442                	ld	s0,16(sp)
    80204552:	64a2                	ld	s1,8(sp)
    80204554:	6902                	ld	s2,0(sp)
    80204556:	6105                	addi	sp,sp,32
    80204558:	8082                	ret

000000008020455a <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    8020455a:	1101                	addi	sp,sp,-32
    8020455c:	ec06                	sd	ra,24(sp)
    8020455e:	e822                	sd	s0,16(sp)
    80204560:	e426                	sd	s1,8(sp)
    80204562:	e04a                	sd	s2,0(sp)
    80204564:	1000                	addi	s0,sp,32
    80204566:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80204568:	00850913          	addi	s2,a0,8
    8020456c:	854a                	mv	a0,s2
    8020456e:	ffffc097          	auipc	ra,0xffffc
    80204572:	180080e7          	jalr	384(ra) # 802006ee <acquire>
  while (lk->locked) {
    80204576:	409c                	lw	a5,0(s1)
    80204578:	cb89                	beqz	a5,8020458a <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    8020457a:	85ca                	mv	a1,s2
    8020457c:	8526                	mv	a0,s1
    8020457e:	ffffe097          	auipc	ra,0xffffe
    80204582:	230080e7          	jalr	560(ra) # 802027ae <sleep>
  while (lk->locked) {
    80204586:	409c                	lw	a5,0(s1)
    80204588:	fbed                	bnez	a5,8020457a <acquiresleep+0x20>
  }
  lk->locked = 1;
    8020458a:	4785                	li	a5,1
    8020458c:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    8020458e:	ffffd097          	auipc	ra,0xffffd
    80204592:	7a2080e7          	jalr	1954(ra) # 80201d30 <myproc>
    80204596:	5d1c                	lw	a5,56(a0)
    80204598:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    8020459a:	854a                	mv	a0,s2
    8020459c:	ffffc097          	auipc	ra,0xffffc
    802045a0:	1a6080e7          	jalr	422(ra) # 80200742 <release>
}
    802045a4:	60e2                	ld	ra,24(sp)
    802045a6:	6442                	ld	s0,16(sp)
    802045a8:	64a2                	ld	s1,8(sp)
    802045aa:	6902                	ld	s2,0(sp)
    802045ac:	6105                	addi	sp,sp,32
    802045ae:	8082                	ret

00000000802045b0 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    802045b0:	1101                	addi	sp,sp,-32
    802045b2:	ec06                	sd	ra,24(sp)
    802045b4:	e822                	sd	s0,16(sp)
    802045b6:	e426                	sd	s1,8(sp)
    802045b8:	e04a                	sd	s2,0(sp)
    802045ba:	1000                	addi	s0,sp,32
    802045bc:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802045be:	00850913          	addi	s2,a0,8
    802045c2:	854a                	mv	a0,s2
    802045c4:	ffffc097          	auipc	ra,0xffffc
    802045c8:	12a080e7          	jalr	298(ra) # 802006ee <acquire>
  lk->locked = 0;
    802045cc:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802045d0:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802045d4:	8526                	mv	a0,s1
    802045d6:	ffffe097          	auipc	ra,0xffffe
    802045da:	35c080e7          	jalr	860(ra) # 80202932 <wakeup>
  release(&lk->lk);
    802045de:	854a                	mv	a0,s2
    802045e0:	ffffc097          	auipc	ra,0xffffc
    802045e4:	162080e7          	jalr	354(ra) # 80200742 <release>
}
    802045e8:	60e2                	ld	ra,24(sp)
    802045ea:	6442                	ld	s0,16(sp)
    802045ec:	64a2                	ld	s1,8(sp)
    802045ee:	6902                	ld	s2,0(sp)
    802045f0:	6105                	addi	sp,sp,32
    802045f2:	8082                	ret

00000000802045f4 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    802045f4:	7179                	addi	sp,sp,-48
    802045f6:	f406                	sd	ra,40(sp)
    802045f8:	f022                	sd	s0,32(sp)
    802045fa:	ec26                	sd	s1,24(sp)
    802045fc:	e84a                	sd	s2,16(sp)
    802045fe:	1800                	addi	s0,sp,48
    80204600:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80204602:	00850913          	addi	s2,a0,8
    80204606:	854a                	mv	a0,s2
    80204608:	ffffc097          	auipc	ra,0xffffc
    8020460c:	0e6080e7          	jalr	230(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80204610:	409c                	lw	a5,0(s1)
    80204612:	ef91                	bnez	a5,8020462e <holdingsleep+0x3a>
    80204614:	4481                	li	s1,0
  release(&lk->lk);
    80204616:	854a                	mv	a0,s2
    80204618:	ffffc097          	auipc	ra,0xffffc
    8020461c:	12a080e7          	jalr	298(ra) # 80200742 <release>
  return r;
}
    80204620:	8526                	mv	a0,s1
    80204622:	70a2                	ld	ra,40(sp)
    80204624:	7402                	ld	s0,32(sp)
    80204626:	64e2                	ld	s1,24(sp)
    80204628:	6942                	ld	s2,16(sp)
    8020462a:	6145                	addi	sp,sp,48
    8020462c:	8082                	ret
    8020462e:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80204630:	0284a983          	lw	s3,40(s1)
    80204634:	ffffd097          	auipc	ra,0xffffd
    80204638:	6fc080e7          	jalr	1788(ra) # 80201d30 <myproc>
    8020463c:	5d04                	lw	s1,56(a0)
    8020463e:	413484b3          	sub	s1,s1,s3
    80204642:	0014b493          	seqz	s1,s1
    80204646:	69a2                	ld	s3,8(sp)
    80204648:	b7f9                	j	80204616 <holdingsleep+0x22>

000000008020464a <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    8020464a:	1101                	addi	sp,sp,-32
    8020464c:	ec06                	sd	ra,24(sp)
    8020464e:	e822                	sd	s0,16(sp)
    80204650:	e426                	sd	s1,8(sp)
    80204652:	e04a                	sd	s2,0(sp)
    80204654:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80204656:	00006597          	auipc	a1,0x6
    8020465a:	5ca58593          	addi	a1,a1,1482 # 8020ac20 <etext+0xc20>
    8020465e:	00029517          	auipc	a0,0x29
    80204662:	8a250513          	addi	a0,a0,-1886 # 8022cf00 <ftable>
    80204666:	ffffc097          	auipc	ra,0xffffc
    8020466a:	044080e7          	jalr	68(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020466e:	00029497          	auipc	s1,0x29
    80204672:	8aa48493          	addi	s1,s1,-1878 # 8022cf18 <ftable+0x18>
    80204676:	0002a917          	auipc	s2,0x2a
    8020467a:	84290913          	addi	s2,s2,-1982 # 8022deb8 <tickslock>
    memset(f, 0, sizeof(struct file));
    8020467e:	02800613          	li	a2,40
    80204682:	4581                	li	a1,0
    80204684:	8526                	mv	a0,s1
    80204686:	ffffc097          	auipc	ra,0xffffc
    8020468a:	104080e7          	jalr	260(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020468e:	02848493          	addi	s1,s1,40
    80204692:	ff2496e3          	bne	s1,s2,8020467e <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80204696:	60e2                	ld	ra,24(sp)
    80204698:	6442                	ld	s0,16(sp)
    8020469a:	64a2                	ld	s1,8(sp)
    8020469c:	6902                	ld	s2,0(sp)
    8020469e:	6105                	addi	sp,sp,32
    802046a0:	8082                	ret

00000000802046a2 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    802046a2:	1101                	addi	sp,sp,-32
    802046a4:	ec06                	sd	ra,24(sp)
    802046a6:	e822                	sd	s0,16(sp)
    802046a8:	e426                	sd	s1,8(sp)
    802046aa:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    802046ac:	00029517          	auipc	a0,0x29
    802046b0:	85450513          	addi	a0,a0,-1964 # 8022cf00 <ftable>
    802046b4:	ffffc097          	auipc	ra,0xffffc
    802046b8:	03a080e7          	jalr	58(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802046bc:	00029497          	auipc	s1,0x29
    802046c0:	85c48493          	addi	s1,s1,-1956 # 8022cf18 <ftable+0x18>
    802046c4:	00029717          	auipc	a4,0x29
    802046c8:	7f470713          	addi	a4,a4,2036 # 8022deb8 <tickslock>
    if(f->ref == 0){
    802046cc:	40dc                	lw	a5,4(s1)
    802046ce:	cf99                	beqz	a5,802046ec <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802046d0:	02848493          	addi	s1,s1,40
    802046d4:	fee49ce3          	bne	s1,a4,802046cc <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802046d8:	00029517          	auipc	a0,0x29
    802046dc:	82850513          	addi	a0,a0,-2008 # 8022cf00 <ftable>
    802046e0:	ffffc097          	auipc	ra,0xffffc
    802046e4:	062080e7          	jalr	98(ra) # 80200742 <release>
  return NULL;
    802046e8:	4481                	li	s1,0
    802046ea:	a819                	j	80204700 <filealloc+0x5e>
      f->ref = 1;
    802046ec:	4785                	li	a5,1
    802046ee:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    802046f0:	00029517          	auipc	a0,0x29
    802046f4:	81050513          	addi	a0,a0,-2032 # 8022cf00 <ftable>
    802046f8:	ffffc097          	auipc	ra,0xffffc
    802046fc:	04a080e7          	jalr	74(ra) # 80200742 <release>
}
    80204700:	8526                	mv	a0,s1
    80204702:	60e2                	ld	ra,24(sp)
    80204704:	6442                	ld	s0,16(sp)
    80204706:	64a2                	ld	s1,8(sp)
    80204708:	6105                	addi	sp,sp,32
    8020470a:	8082                	ret

000000008020470c <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    8020470c:	1101                	addi	sp,sp,-32
    8020470e:	ec06                	sd	ra,24(sp)
    80204710:	e822                	sd	s0,16(sp)
    80204712:	e426                	sd	s1,8(sp)
    80204714:	1000                	addi	s0,sp,32
    80204716:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80204718:	00028517          	auipc	a0,0x28
    8020471c:	7e850513          	addi	a0,a0,2024 # 8022cf00 <ftable>
    80204720:	ffffc097          	auipc	ra,0xffffc
    80204724:	fce080e7          	jalr	-50(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80204728:	40dc                	lw	a5,4(s1)
    8020472a:	02f05263          	blez	a5,8020474e <filedup+0x42>
    panic("filedup");
  f->ref++;
    8020472e:	2785                	addiw	a5,a5,1
    80204730:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80204732:	00028517          	auipc	a0,0x28
    80204736:	7ce50513          	addi	a0,a0,1998 # 8022cf00 <ftable>
    8020473a:	ffffc097          	auipc	ra,0xffffc
    8020473e:	008080e7          	jalr	8(ra) # 80200742 <release>
  return f;
}
    80204742:	8526                	mv	a0,s1
    80204744:	60e2                	ld	ra,24(sp)
    80204746:	6442                	ld	s0,16(sp)
    80204748:	64a2                	ld	s1,8(sp)
    8020474a:	6105                	addi	sp,sp,32
    8020474c:	8082                	ret
    panic("filedup");
    8020474e:	00006517          	auipc	a0,0x6
    80204752:	4da50513          	addi	a0,a0,1242 # 8020ac28 <etext+0xc28>
    80204756:	ffffc097          	auipc	ra,0xffffc
    8020475a:	9ee080e7          	jalr	-1554(ra) # 80200144 <panic>

000000008020475e <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    8020475e:	7139                	addi	sp,sp,-64
    80204760:	fc06                	sd	ra,56(sp)
    80204762:	f822                	sd	s0,48(sp)
    80204764:	f426                	sd	s1,40(sp)
    80204766:	0080                	addi	s0,sp,64
    80204768:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    8020476a:	00028517          	auipc	a0,0x28
    8020476e:	79650513          	addi	a0,a0,1942 # 8022cf00 <ftable>
    80204772:	ffffc097          	auipc	ra,0xffffc
    80204776:	f7c080e7          	jalr	-132(ra) # 802006ee <acquire>
  if(f->ref < 1)
    8020477a:	40dc                	lw	a5,4(s1)
    8020477c:	04f05b63          	blez	a5,802047d2 <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80204780:	37fd                	addiw	a5,a5,-1
    80204782:	0007871b          	sext.w	a4,a5
    80204786:	c0dc                	sw	a5,4(s1)
    80204788:	06e04163          	bgtz	a4,802047ea <fileclose+0x8c>
    8020478c:	f04a                	sd	s2,32(sp)
    8020478e:	ec4e                	sd	s3,24(sp)
    80204790:	e852                	sd	s4,16(sp)
    80204792:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80204794:	0004a903          	lw	s2,0(s1)
    80204798:	0094ca03          	lbu	s4,9(s1)
    8020479c:	0104b983          	ld	s3,16(s1)
    802047a0:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    802047a4:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    802047a8:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    802047ac:	00028517          	auipc	a0,0x28
    802047b0:	75450513          	addi	a0,a0,1876 # 8022cf00 <ftable>
    802047b4:	ffffc097          	auipc	ra,0xffffc
    802047b8:	f8e080e7          	jalr	-114(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    802047bc:	4785                	li	a5,1
    802047be:	04f90363          	beq	s2,a5,80204804 <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    802047c2:	4789                	li	a5,2
    802047c4:	04f90b63          	beq	s2,a5,8020481a <fileclose+0xbc>
    802047c8:	7902                	ld	s2,32(sp)
    802047ca:	69e2                	ld	s3,24(sp)
    802047cc:	6a42                	ld	s4,16(sp)
    802047ce:	6aa2                	ld	s5,8(sp)
    802047d0:	a02d                	j	802047fa <fileclose+0x9c>
    802047d2:	f04a                	sd	s2,32(sp)
    802047d4:	ec4e                	sd	s3,24(sp)
    802047d6:	e852                	sd	s4,16(sp)
    802047d8:	e456                	sd	s5,8(sp)
    panic("fileclose");
    802047da:	00006517          	auipc	a0,0x6
    802047de:	45650513          	addi	a0,a0,1110 # 8020ac30 <etext+0xc30>
    802047e2:	ffffc097          	auipc	ra,0xffffc
    802047e6:	962080e7          	jalr	-1694(ra) # 80200144 <panic>
    release(&ftable.lock);
    802047ea:	00028517          	auipc	a0,0x28
    802047ee:	71650513          	addi	a0,a0,1814 # 8022cf00 <ftable>
    802047f2:	ffffc097          	auipc	ra,0xffffc
    802047f6:	f50080e7          	jalr	-176(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    802047fa:	70e2                	ld	ra,56(sp)
    802047fc:	7442                	ld	s0,48(sp)
    802047fe:	74a2                	ld	s1,40(sp)
    80204800:	6121                	addi	sp,sp,64
    80204802:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    80204804:	85d2                	mv	a1,s4
    80204806:	854e                	mv	a0,s3
    80204808:	00000097          	auipc	ra,0x0
    8020480c:	408080e7          	jalr	1032(ra) # 80204c10 <pipeclose>
    80204810:	7902                	ld	s2,32(sp)
    80204812:	69e2                	ld	s3,24(sp)
    80204814:	6a42                	ld	s4,16(sp)
    80204816:	6aa2                	ld	s5,8(sp)
    80204818:	b7cd                	j	802047fa <fileclose+0x9c>
    eput(ff.ep);
    8020481a:	8556                	mv	a0,s5
    8020481c:	00003097          	auipc	ra,0x3
    80204820:	418080e7          	jalr	1048(ra) # 80207c34 <eput>
    80204824:	7902                	ld	s2,32(sp)
    80204826:	69e2                	ld	s3,24(sp)
    80204828:	6a42                	ld	s4,16(sp)
    8020482a:	6aa2                	ld	s5,8(sp)
    8020482c:	b7f9                	j	802047fa <fileclose+0x9c>

000000008020482e <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    8020482e:	4118                	lw	a4,0(a0)
    80204830:	4789                	li	a5,2
    80204832:	04f71e63          	bne	a4,a5,8020488e <filestat+0x60>
{
    80204836:	7171                	addi	sp,sp,-176
    80204838:	f506                	sd	ra,168(sp)
    8020483a:	f122                	sd	s0,160(sp)
    8020483c:	ed26                	sd	s1,152(sp)
    8020483e:	e94a                	sd	s2,144(sp)
    80204840:	e54e                	sd	s3,136(sp)
    80204842:	1900                	addi	s0,sp,176
    80204844:	84aa                	mv	s1,a0
    80204846:	892e                	mv	s2,a1
    elock(f->ep);
    80204848:	6d08                	ld	a0,24(a0)
    8020484a:	00003097          	auipc	ra,0x3
    8020484e:	366080e7          	jalr	870(ra) # 80207bb0 <elock>
    estat(f->ep, &st);
    80204852:	f5840993          	addi	s3,s0,-168
    80204856:	85ce                	mv	a1,s3
    80204858:	6c88                	ld	a0,24(s1)
    8020485a:	00003097          	auipc	ra,0x3
    8020485e:	516080e7          	jalr	1302(ra) # 80207d70 <estat>
    eunlock(f->ep);
    80204862:	6c88                	ld	a0,24(s1)
    80204864:	00003097          	auipc	ra,0x3
    80204868:	382080e7          	jalr	898(ra) # 80207be6 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    8020486c:	07800613          	li	a2,120
    80204870:	85ce                	mv	a1,s3
    80204872:	854a                	mv	a0,s2
    80204874:	ffffd097          	auipc	ra,0xffffd
    80204878:	b5a080e7          	jalr	-1190(ra) # 802013ce <copyout2>
    8020487c:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204880:	70aa                	ld	ra,168(sp)
    80204882:	740a                	ld	s0,160(sp)
    80204884:	64ea                	ld	s1,152(sp)
    80204886:	694a                	ld	s2,144(sp)
    80204888:	69aa                	ld	s3,136(sp)
    8020488a:	614d                	addi	sp,sp,176
    8020488c:	8082                	ret
  return -1;
    8020488e:	557d                	li	a0,-1
}
    80204890:	8082                	ret

0000000080204892 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204892:	7179                	addi	sp,sp,-48
    80204894:	f406                	sd	ra,40(sp)
    80204896:	f022                	sd	s0,32(sp)
    80204898:	e84a                	sd	s2,16(sp)
    8020489a:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    8020489c:	00854783          	lbu	a5,8(a0)
    802048a0:	cbc5                	beqz	a5,80204950 <fileread+0xbe>
    802048a2:	ec26                	sd	s1,24(sp)
    802048a4:	e44e                	sd	s3,8(sp)
    802048a6:	84aa                	mv	s1,a0
    802048a8:	892e                	mv	s2,a1
    802048aa:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    802048ac:	411c                	lw	a5,0(a0)
    802048ae:	4709                	li	a4,2
    802048b0:	04e78c63          	beq	a5,a4,80204908 <fileread+0x76>
    802048b4:	470d                	li	a4,3
    802048b6:	02e78363          	beq	a5,a4,802048dc <fileread+0x4a>
    802048ba:	4705                	li	a4,1
    802048bc:	08e79263          	bne	a5,a4,80204940 <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    802048c0:	6908                	ld	a0,16(a0)
    802048c2:	00000097          	auipc	ra,0x0
    802048c6:	4b4080e7          	jalr	1204(ra) # 80204d76 <piperead>
    802048ca:	892a                	mv	s2,a0
        break;
    802048cc:	64e2                	ld	s1,24(sp)
    802048ce:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    802048d0:	854a                	mv	a0,s2
    802048d2:	70a2                	ld	ra,40(sp)
    802048d4:	7402                	ld	s0,32(sp)
    802048d6:	6942                	ld	s2,16(sp)
    802048d8:	6145                	addi	sp,sp,48
    802048da:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    802048dc:	02451783          	lh	a5,36(a0)
    802048e0:	03079693          	slli	a3,a5,0x30
    802048e4:	92c1                	srli	a3,a3,0x30
    802048e6:	4725                	li	a4,9
    802048e8:	06d76663          	bltu	a4,a3,80204954 <fileread+0xc2>
    802048ec:	0792                	slli	a5,a5,0x4
    802048ee:	00028717          	auipc	a4,0x28
    802048f2:	57270713          	addi	a4,a4,1394 # 8022ce60 <devsw>
    802048f6:	97ba                	add	a5,a5,a4
    802048f8:	639c                	ld	a5,0(a5)
    802048fa:	c3ad                	beqz	a5,8020495c <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    802048fc:	4505                	li	a0,1
    802048fe:	9782                	jalr	a5
    80204900:	892a                	mv	s2,a0
        break;
    80204902:	64e2                	ld	s1,24(sp)
    80204904:	69a2                	ld	s3,8(sp)
    80204906:	b7e9                	j	802048d0 <fileread+0x3e>
        elock(f->ep);
    80204908:	6d08                	ld	a0,24(a0)
    8020490a:	00003097          	auipc	ra,0x3
    8020490e:	2a6080e7          	jalr	678(ra) # 80207bb0 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80204912:	874e                	mv	a4,s3
    80204914:	5094                	lw	a3,32(s1)
    80204916:	864a                	mv	a2,s2
    80204918:	4585                	li	a1,1
    8020491a:	6c88                	ld	a0,24(s1)
    8020491c:	00003097          	auipc	ra,0x3
    80204920:	95a080e7          	jalr	-1702(ra) # 80207276 <eread>
    80204924:	892a                	mv	s2,a0
    80204926:	00a05563          	blez	a0,80204930 <fileread+0x9e>
            f->off += r;
    8020492a:	509c                	lw	a5,32(s1)
    8020492c:	9fa9                	addw	a5,a5,a0
    8020492e:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80204930:	6c88                	ld	a0,24(s1)
    80204932:	00003097          	auipc	ra,0x3
    80204936:	2b4080e7          	jalr	692(ra) # 80207be6 <eunlock>
        break;
    8020493a:	64e2                	ld	s1,24(sp)
    8020493c:	69a2                	ld	s3,8(sp)
    8020493e:	bf49                	j	802048d0 <fileread+0x3e>
      panic("fileread");
    80204940:	00006517          	auipc	a0,0x6
    80204944:	30050513          	addi	a0,a0,768 # 8020ac40 <etext+0xc40>
    80204948:	ffffb097          	auipc	ra,0xffffb
    8020494c:	7fc080e7          	jalr	2044(ra) # 80200144 <panic>
    return -1;
    80204950:	597d                	li	s2,-1
    80204952:	bfbd                	j	802048d0 <fileread+0x3e>
          return -1;
    80204954:	597d                	li	s2,-1
    80204956:	64e2                	ld	s1,24(sp)
    80204958:	69a2                	ld	s3,8(sp)
    8020495a:	bf9d                	j	802048d0 <fileread+0x3e>
    8020495c:	597d                	li	s2,-1
    8020495e:	64e2                	ld	s1,24(sp)
    80204960:	69a2                	ld	s3,8(sp)
    80204962:	b7bd                	j	802048d0 <fileread+0x3e>

0000000080204964 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80204964:	7179                	addi	sp,sp,-48
    80204966:	f406                	sd	ra,40(sp)
    80204968:	f022                	sd	s0,32(sp)
    8020496a:	e84a                	sd	s2,16(sp)
    8020496c:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    8020496e:	00954783          	lbu	a5,9(a0)
    80204972:	cfdd                	beqz	a5,80204a30 <filewrite+0xcc>
    80204974:	ec26                	sd	s1,24(sp)
    80204976:	e44e                	sd	s3,8(sp)
    80204978:	84aa                	mv	s1,a0
    8020497a:	892e                	mv	s2,a1
    8020497c:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    8020497e:	411c                	lw	a5,0(a0)
    80204980:	4705                	li	a4,1
    80204982:	04e78a63          	beq	a5,a4,802049d6 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80204986:	470d                	li	a4,3
    80204988:	06e78063          	beq	a5,a4,802049e8 <filewrite+0x84>
    8020498c:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    8020498e:	4709                	li	a4,2
    80204990:	08e79863          	bne	a5,a4,80204a20 <filewrite+0xbc>
    elock(f->ep);
    80204994:	6d08                	ld	a0,24(a0)
    80204996:	00003097          	auipc	ra,0x3
    8020499a:	21a080e7          	jalr	538(ra) # 80207bb0 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020499e:	00098a1b          	sext.w	s4,s3
    802049a2:	8752                	mv	a4,s4
    802049a4:	5094                	lw	a3,32(s1)
    802049a6:	864a                	mv	a2,s2
    802049a8:	4585                	li	a1,1
    802049aa:	6c88                	ld	a0,24(s1)
    802049ac:	00003097          	auipc	ra,0x3
    802049b0:	9d8080e7          	jalr	-1576(ra) # 80207384 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    802049b4:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    802049b6:	05350f63          	beq	a0,s3,80204a14 <filewrite+0xb0>
    }
    eunlock(f->ep);
    802049ba:	6c88                	ld	a0,24(s1)
    802049bc:	00003097          	auipc	ra,0x3
    802049c0:	22a080e7          	jalr	554(ra) # 80207be6 <eunlock>
    802049c4:	64e2                	ld	s1,24(sp)
    802049c6:	69a2                	ld	s3,8(sp)
    802049c8:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    802049ca:	854a                	mv	a0,s2
    802049cc:	70a2                	ld	ra,40(sp)
    802049ce:	7402                	ld	s0,32(sp)
    802049d0:	6942                	ld	s2,16(sp)
    802049d2:	6145                	addi	sp,sp,48
    802049d4:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    802049d6:	6908                	ld	a0,16(a0)
    802049d8:	00000097          	auipc	ra,0x0
    802049dc:	2a8080e7          	jalr	680(ra) # 80204c80 <pipewrite>
    802049e0:	892a                	mv	s2,a0
    802049e2:	64e2                	ld	s1,24(sp)
    802049e4:	69a2                	ld	s3,8(sp)
    802049e6:	b7d5                	j	802049ca <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    802049e8:	02451783          	lh	a5,36(a0)
    802049ec:	03079693          	slli	a3,a5,0x30
    802049f0:	92c1                	srli	a3,a3,0x30
    802049f2:	4725                	li	a4,9
    802049f4:	04d76063          	bltu	a4,a3,80204a34 <filewrite+0xd0>
    802049f8:	0792                	slli	a5,a5,0x4
    802049fa:	00028717          	auipc	a4,0x28
    802049fe:	46670713          	addi	a4,a4,1126 # 8022ce60 <devsw>
    80204a02:	97ba                	add	a5,a5,a4
    80204a04:	679c                	ld	a5,8(a5)
    80204a06:	cb9d                	beqz	a5,80204a3c <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80204a08:	4505                	li	a0,1
    80204a0a:	9782                	jalr	a5
    80204a0c:	892a                	mv	s2,a0
    80204a0e:	64e2                	ld	s1,24(sp)
    80204a10:	69a2                	ld	s3,8(sp)
    80204a12:	bf65                	j	802049ca <filewrite+0x66>
      f->off += n;
    80204a14:	509c                	lw	a5,32(s1)
    80204a16:	014787bb          	addw	a5,a5,s4
    80204a1a:	d09c                	sw	a5,32(s1)
      ret = n;
    80204a1c:	894e                	mv	s2,s3
    80204a1e:	bf71                	j	802049ba <filewrite+0x56>
    panic("filewrite");
    80204a20:	00006517          	auipc	a0,0x6
    80204a24:	23050513          	addi	a0,a0,560 # 8020ac50 <etext+0xc50>
    80204a28:	ffffb097          	auipc	ra,0xffffb
    80204a2c:	71c080e7          	jalr	1820(ra) # 80200144 <panic>
    return -1;
    80204a30:	597d                	li	s2,-1
    80204a32:	bf61                	j	802049ca <filewrite+0x66>
      return -1;
    80204a34:	597d                	li	s2,-1
    80204a36:	64e2                	ld	s1,24(sp)
    80204a38:	69a2                	ld	s3,8(sp)
    80204a3a:	bf41                	j	802049ca <filewrite+0x66>
    80204a3c:	597d                	li	s2,-1
    80204a3e:	64e2                	ld	s1,24(sp)
    80204a40:	69a2                	ld	s3,8(sp)
    80204a42:	b761                	j	802049ca <filewrite+0x66>

0000000080204a44 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204a44:	00854783          	lbu	a5,8(a0)
    80204a48:	cbf9                	beqz	a5,80204b1e <dirnext+0xda>
{
    80204a4a:	dd010113          	addi	sp,sp,-560
    80204a4e:	22113423          	sd	ra,552(sp)
    80204a52:	22813023          	sd	s0,544(sp)
    80204a56:	20913c23          	sd	s1,536(sp)
    80204a5a:	ffd6                	sd	s5,504(sp)
    80204a5c:	1c00                	addi	s0,sp,560
    80204a5e:	84aa                	mv	s1,a0
    80204a60:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204a62:	6d18                	ld	a4,24(a0)
    80204a64:	10074783          	lbu	a5,256(a4)
    80204a68:	8bc1                	andi	a5,a5,16
    return -1;
    80204a6a:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80204a6c:	eb99                	bnez	a5,80204a82 <dirnext+0x3e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80204a6e:	22813083          	ld	ra,552(sp)
    80204a72:	22013403          	ld	s0,544(sp)
    80204a76:	21813483          	ld	s1,536(sp)
    80204a7a:	7afe                	ld	s5,504(sp)
    80204a7c:	23010113          	addi	sp,sp,560
    80204a80:	8082                	ret
    80204a82:	21213823          	sd	s2,528(sp)
    80204a86:	21313423          	sd	s3,520(sp)
    80204a8a:	21413023          	sd	s4,512(sp)
  int count = 0;
    80204a8e:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    80204a92:	853a                	mv	a0,a4
    80204a94:	00003097          	auipc	ra,0x3
    80204a98:	11c080e7          	jalr	284(ra) # 80207bb0 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204a9c:	ddc40a13          	addi	s4,s0,-548
    80204aa0:	e5840993          	addi	s3,s0,-424
    80204aa4:	a801                	j	80204ab4 <dirnext+0x70>
    f->off += count * 32;
    80204aa6:	ddc42783          	lw	a5,-548(s0)
    80204aaa:	0057979b          	slliw	a5,a5,0x5
    80204aae:	5098                	lw	a4,32(s1)
    80204ab0:	9fb9                	addw	a5,a5,a4
    80204ab2:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204ab4:	86d2                	mv	a3,s4
    80204ab6:	5090                	lw	a2,32(s1)
    80204ab8:	85ce                	mv	a1,s3
    80204aba:	6c88                	ld	a0,24(s1)
    80204abc:	00003097          	auipc	ra,0x3
    80204ac0:	2e2080e7          	jalr	738(ra) # 80207d9e <enext>
    80204ac4:	892a                	mv	s2,a0
    80204ac6:	d165                	beqz	a0,80204aa6 <dirnext+0x62>
  eunlock(f->ep);
    80204ac8:	6c88                	ld	a0,24(s1)
    80204aca:	00003097          	auipc	ra,0x3
    80204ace:	11c080e7          	jalr	284(ra) # 80207be6 <eunlock>
  if (ret == -1)
    80204ad2:	57fd                	li	a5,-1
    return 0;
    80204ad4:	4501                	li	a0,0
  if (ret == -1)
    80204ad6:	04f90663          	beq	s2,a5,80204b22 <dirnext+0xde>
  f->off += count * 32;
    80204ada:	ddc42783          	lw	a5,-548(s0)
    80204ade:	0057979b          	slliw	a5,a5,0x5
    80204ae2:	5098                	lw	a4,32(s1)
    80204ae4:	9fb9                	addw	a5,a5,a4
    80204ae6:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80204ae8:	de040493          	addi	s1,s0,-544
    80204aec:	85a6                	mv	a1,s1
    80204aee:	e5840513          	addi	a0,s0,-424
    80204af2:	00003097          	auipc	ra,0x3
    80204af6:	27e080e7          	jalr	638(ra) # 80207d70 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80204afa:	07800613          	li	a2,120
    80204afe:	85a6                	mv	a1,s1
    80204b00:	8556                	mv	a0,s5
    80204b02:	ffffd097          	auipc	ra,0xffffd
    80204b06:	8cc080e7          	jalr	-1844(ra) # 802013ce <copyout2>
  return 1;
    80204b0a:	957d                	srai	a0,a0,0x3f
    80204b0c:	00156513          	ori	a0,a0,1
    80204b10:	21013903          	ld	s2,528(sp)
    80204b14:	20813983          	ld	s3,520(sp)
    80204b18:	20013a03          	ld	s4,512(sp)
    80204b1c:	bf89                	j	80204a6e <dirnext+0x2a>
    return -1;
    80204b1e:	557d                	li	a0,-1
    80204b20:	8082                	ret
    80204b22:	21013903          	ld	s2,528(sp)
    80204b26:	20813983          	ld	s3,520(sp)
    80204b2a:	20013a03          	ld	s4,512(sp)
    80204b2e:	b781                	j	80204a6e <dirnext+0x2a>

0000000080204b30 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80204b30:	7179                	addi	sp,sp,-48
    80204b32:	f406                	sd	ra,40(sp)
    80204b34:	f022                	sd	s0,32(sp)
    80204b36:	ec26                	sd	s1,24(sp)
    80204b38:	e052                	sd	s4,0(sp)
    80204b3a:	1800                	addi	s0,sp,48
    80204b3c:	84aa                	mv	s1,a0
    80204b3e:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80204b40:	0005b023          	sd	zero,0(a1)
    80204b44:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80204b48:	00000097          	auipc	ra,0x0
    80204b4c:	b5a080e7          	jalr	-1190(ra) # 802046a2 <filealloc>
    80204b50:	e088                	sd	a0,0(s1)
    80204b52:	cd49                	beqz	a0,80204bec <pipealloc+0xbc>
    80204b54:	00000097          	auipc	ra,0x0
    80204b58:	b4e080e7          	jalr	-1202(ra) # 802046a2 <filealloc>
    80204b5c:	00aa3023          	sd	a0,0(s4)
    80204b60:	c141                	beqz	a0,80204be0 <pipealloc+0xb0>
    80204b62:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80204b64:	ffffc097          	auipc	ra,0xffffc
    80204b68:	a1e080e7          	jalr	-1506(ra) # 80200582 <kalloc>
    80204b6c:	892a                	mv	s2,a0
    80204b6e:	c13d                	beqz	a0,80204bd4 <pipealloc+0xa4>
    80204b70:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80204b72:	4985                	li	s3,1
    80204b74:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80204b78:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204b7c:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204b80:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80204b84:	00006597          	auipc	a1,0x6
    80204b88:	f0458593          	addi	a1,a1,-252 # 8020aa88 <etext+0xa88>
    80204b8c:	ffffc097          	auipc	ra,0xffffc
    80204b90:	b1e080e7          	jalr	-1250(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80204b94:	609c                	ld	a5,0(s1)
    80204b96:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204b9a:	609c                	ld	a5,0(s1)
    80204b9c:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204ba0:	609c                	ld	a5,0(s1)
    80204ba2:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80204ba6:	609c                	ld	a5,0(s1)
    80204ba8:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204bac:	000a3783          	ld	a5,0(s4)
    80204bb0:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80204bb4:	000a3783          	ld	a5,0(s4)
    80204bb8:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204bbc:	000a3783          	ld	a5,0(s4)
    80204bc0:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80204bc4:	000a3783          	ld	a5,0(s4)
    80204bc8:	0127b823          	sd	s2,16(a5)
  return 0;
    80204bcc:	4501                	li	a0,0
    80204bce:	6942                	ld	s2,16(sp)
    80204bd0:	69a2                	ld	s3,8(sp)
    80204bd2:	a03d                	j	80204c00 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80204bd4:	6088                	ld	a0,0(s1)
    80204bd6:	c119                	beqz	a0,80204bdc <pipealloc+0xac>
    80204bd8:	6942                	ld	s2,16(sp)
    80204bda:	a029                	j	80204be4 <pipealloc+0xb4>
    80204bdc:	6942                	ld	s2,16(sp)
    80204bde:	a039                	j	80204bec <pipealloc+0xbc>
    80204be0:	6088                	ld	a0,0(s1)
    80204be2:	c50d                	beqz	a0,80204c0c <pipealloc+0xdc>
    fileclose(*f0);
    80204be4:	00000097          	auipc	ra,0x0
    80204be8:	b7a080e7          	jalr	-1158(ra) # 8020475e <fileclose>
  if(*f1)
    80204bec:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80204bf0:	557d                	li	a0,-1
  if(*f1)
    80204bf2:	c799                	beqz	a5,80204c00 <pipealloc+0xd0>
    fileclose(*f1);
    80204bf4:	853e                	mv	a0,a5
    80204bf6:	00000097          	auipc	ra,0x0
    80204bfa:	b68080e7          	jalr	-1176(ra) # 8020475e <fileclose>
  return -1;
    80204bfe:	557d                	li	a0,-1
}
    80204c00:	70a2                	ld	ra,40(sp)
    80204c02:	7402                	ld	s0,32(sp)
    80204c04:	64e2                	ld	s1,24(sp)
    80204c06:	6a02                	ld	s4,0(sp)
    80204c08:	6145                	addi	sp,sp,48
    80204c0a:	8082                	ret
  return -1;
    80204c0c:	557d                	li	a0,-1
    80204c0e:	bfcd                	j	80204c00 <pipealloc+0xd0>

0000000080204c10 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80204c10:	1101                	addi	sp,sp,-32
    80204c12:	ec06                	sd	ra,24(sp)
    80204c14:	e822                	sd	s0,16(sp)
    80204c16:	e426                	sd	s1,8(sp)
    80204c18:	e04a                	sd	s2,0(sp)
    80204c1a:	1000                	addi	s0,sp,32
    80204c1c:	84aa                	mv	s1,a0
    80204c1e:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80204c20:	ffffc097          	auipc	ra,0xffffc
    80204c24:	ace080e7          	jalr	-1330(ra) # 802006ee <acquire>
  if(writable){
    80204c28:	02090d63          	beqz	s2,80204c62 <pipeclose+0x52>
    pi->writeopen = 0;
    80204c2c:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80204c30:	21848513          	addi	a0,s1,536
    80204c34:	ffffe097          	auipc	ra,0xffffe
    80204c38:	cfe080e7          	jalr	-770(ra) # 80202932 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    80204c3c:	2204b783          	ld	a5,544(s1)
    80204c40:	eb95                	bnez	a5,80204c74 <pipeclose+0x64>
    release(&pi->lock);
    80204c42:	8526                	mv	a0,s1
    80204c44:	ffffc097          	auipc	ra,0xffffc
    80204c48:	afe080e7          	jalr	-1282(ra) # 80200742 <release>
    kfree((char*)pi);
    80204c4c:	8526                	mv	a0,s1
    80204c4e:	ffffc097          	auipc	ra,0xffffc
    80204c52:	81a080e7          	jalr	-2022(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    80204c56:	60e2                	ld	ra,24(sp)
    80204c58:	6442                	ld	s0,16(sp)
    80204c5a:	64a2                	ld	s1,8(sp)
    80204c5c:	6902                	ld	s2,0(sp)
    80204c5e:	6105                	addi	sp,sp,32
    80204c60:	8082                	ret
    pi->readopen = 0;
    80204c62:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80204c66:	21c48513          	addi	a0,s1,540
    80204c6a:	ffffe097          	auipc	ra,0xffffe
    80204c6e:	cc8080e7          	jalr	-824(ra) # 80202932 <wakeup>
    80204c72:	b7e9                	j	80204c3c <pipeclose+0x2c>
    release(&pi->lock);
    80204c74:	8526                	mv	a0,s1
    80204c76:	ffffc097          	auipc	ra,0xffffc
    80204c7a:	acc080e7          	jalr	-1332(ra) # 80200742 <release>
}
    80204c7e:	bfe1                	j	80204c56 <pipeclose+0x46>

0000000080204c80 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204c80:	711d                	addi	sp,sp,-96
    80204c82:	ec86                	sd	ra,88(sp)
    80204c84:	e8a2                	sd	s0,80(sp)
    80204c86:	e4a6                	sd	s1,72(sp)
    80204c88:	e0ca                	sd	s2,64(sp)
    80204c8a:	fc4e                	sd	s3,56(sp)
    80204c8c:	f852                	sd	s4,48(sp)
    80204c8e:	f456                	sd	s5,40(sp)
    80204c90:	f05a                	sd	s6,32(sp)
    80204c92:	ec5e                	sd	s7,24(sp)
    80204c94:	1080                	addi	s0,sp,96
    80204c96:	84aa                	mv	s1,a0
    80204c98:	8b2e                	mv	s6,a1
    80204c9a:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204c9c:	ffffd097          	auipc	ra,0xffffd
    80204ca0:	094080e7          	jalr	148(ra) # 80201d30 <myproc>
    80204ca4:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80204ca6:	8526                	mv	a0,s1
    80204ca8:	ffffc097          	auipc	ra,0xffffc
    80204cac:	a46080e7          	jalr	-1466(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80204cb0:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80204cb2:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80204cb6:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80204cba:	09505063          	blez	s5,80204d3a <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204cbe:	2184a783          	lw	a5,536(s1)
    80204cc2:	21c4a703          	lw	a4,540(s1)
    80204cc6:	2007879b          	addiw	a5,a5,512
    80204cca:	02f71b63          	bne	a4,a5,80204d00 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80204cce:	2204a783          	lw	a5,544(s1)
    80204cd2:	c3c1                	beqz	a5,80204d52 <pipewrite+0xd2>
    80204cd4:	03092783          	lw	a5,48(s2)
    80204cd8:	efad                	bnez	a5,80204d52 <pipewrite+0xd2>
      wakeup(&pi->nread);
    80204cda:	8552                	mv	a0,s4
    80204cdc:	ffffe097          	auipc	ra,0xffffe
    80204ce0:	c56080e7          	jalr	-938(ra) # 80202932 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80204ce4:	85a6                	mv	a1,s1
    80204ce6:	854e                	mv	a0,s3
    80204ce8:	ffffe097          	auipc	ra,0xffffe
    80204cec:	ac6080e7          	jalr	-1338(ra) # 802027ae <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204cf0:	2184a783          	lw	a5,536(s1)
    80204cf4:	21c4a703          	lw	a4,540(s1)
    80204cf8:	2007879b          	addiw	a5,a5,512
    80204cfc:	fcf709e3          	beq	a4,a5,80204cce <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204d00:	4605                	li	a2,1
    80204d02:	85da                	mv	a1,s6
    80204d04:	faf40513          	addi	a0,s0,-81
    80204d08:	ffffc097          	auipc	ra,0xffffc
    80204d0c:	792080e7          	jalr	1938(ra) # 8020149a <copyin2>
    80204d10:	57fd                	li	a5,-1
    80204d12:	02f50463          	beq	a0,a5,80204d3a <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80204d16:	21c4a783          	lw	a5,540(s1)
    80204d1a:	0017871b          	addiw	a4,a5,1
    80204d1e:	20e4ae23          	sw	a4,540(s1)
    80204d22:	1ff7f793          	andi	a5,a5,511
    80204d26:	97a6                	add	a5,a5,s1
    80204d28:	faf44703          	lbu	a4,-81(s0)
    80204d2c:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80204d30:	2b85                	addiw	s7,s7,1
    80204d32:	0b05                	addi	s6,s6,1
    80204d34:	f97a95e3          	bne	s5,s7,80204cbe <pipewrite+0x3e>
    80204d38:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80204d3a:	21848513          	addi	a0,s1,536
    80204d3e:	ffffe097          	auipc	ra,0xffffe
    80204d42:	bf4080e7          	jalr	-1036(ra) # 80202932 <wakeup>
  release(&pi->lock);
    80204d46:	8526                	mv	a0,s1
    80204d48:	ffffc097          	auipc	ra,0xffffc
    80204d4c:	9fa080e7          	jalr	-1542(ra) # 80200742 <release>
  return i;
    80204d50:	a039                	j	80204d5e <pipewrite+0xde>
        release(&pi->lock);
    80204d52:	8526                	mv	a0,s1
    80204d54:	ffffc097          	auipc	ra,0xffffc
    80204d58:	9ee080e7          	jalr	-1554(ra) # 80200742 <release>
        return -1;
    80204d5c:	5bfd                	li	s7,-1
}
    80204d5e:	855e                	mv	a0,s7
    80204d60:	60e6                	ld	ra,88(sp)
    80204d62:	6446                	ld	s0,80(sp)
    80204d64:	64a6                	ld	s1,72(sp)
    80204d66:	6906                	ld	s2,64(sp)
    80204d68:	79e2                	ld	s3,56(sp)
    80204d6a:	7a42                	ld	s4,48(sp)
    80204d6c:	7aa2                	ld	s5,40(sp)
    80204d6e:	7b02                	ld	s6,32(sp)
    80204d70:	6be2                	ld	s7,24(sp)
    80204d72:	6125                	addi	sp,sp,96
    80204d74:	8082                	ret

0000000080204d76 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80204d76:	715d                	addi	sp,sp,-80
    80204d78:	e486                	sd	ra,72(sp)
    80204d7a:	e0a2                	sd	s0,64(sp)
    80204d7c:	fc26                	sd	s1,56(sp)
    80204d7e:	f84a                	sd	s2,48(sp)
    80204d80:	f44e                	sd	s3,40(sp)
    80204d82:	f052                	sd	s4,32(sp)
    80204d84:	ec56                	sd	s5,24(sp)
    80204d86:	0880                	addi	s0,sp,80
    80204d88:	84aa                	mv	s1,a0
    80204d8a:	892e                	mv	s2,a1
    80204d8c:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204d8e:	ffffd097          	auipc	ra,0xffffd
    80204d92:	fa2080e7          	jalr	-94(ra) # 80201d30 <myproc>
    80204d96:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204d98:	8526                	mv	a0,s1
    80204d9a:	ffffc097          	auipc	ra,0xffffc
    80204d9e:	954080e7          	jalr	-1708(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204da2:	2184a703          	lw	a4,536(s1)
    80204da6:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204daa:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204dae:	02f71663          	bne	a4,a5,80204dda <piperead+0x64>
    80204db2:	2244a783          	lw	a5,548(s1)
    80204db6:	cb9d                	beqz	a5,80204dec <piperead+0x76>
    if(pr->killed){
    80204db8:	0309a783          	lw	a5,48(s3)
    80204dbc:	e38d                	bnez	a5,80204dde <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204dbe:	85a6                	mv	a1,s1
    80204dc0:	8556                	mv	a0,s5
    80204dc2:	ffffe097          	auipc	ra,0xffffe
    80204dc6:	9ec080e7          	jalr	-1556(ra) # 802027ae <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204dca:	2184a703          	lw	a4,536(s1)
    80204dce:	21c4a783          	lw	a5,540(s1)
    80204dd2:	fef700e3          	beq	a4,a5,80204db2 <piperead+0x3c>
    80204dd6:	e85a                	sd	s6,16(sp)
    80204dd8:	a819                	j	80204dee <piperead+0x78>
    80204dda:	e85a                	sd	s6,16(sp)
    80204ddc:	a809                	j	80204dee <piperead+0x78>
      release(&pi->lock);
    80204dde:	8526                	mv	a0,s1
    80204de0:	ffffc097          	auipc	ra,0xffffc
    80204de4:	962080e7          	jalr	-1694(ra) # 80200742 <release>
      return -1;
    80204de8:	59fd                	li	s3,-1
    80204dea:	a09d                	j	80204e50 <piperead+0xda>
    80204dec:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204dee:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204df0:	fbf40b13          	addi	s6,s0,-65
    80204df4:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204df6:	05405163          	blez	s4,80204e38 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80204dfa:	2184a783          	lw	a5,536(s1)
    80204dfe:	21c4a703          	lw	a4,540(s1)
    80204e02:	02f70b63          	beq	a4,a5,80204e38 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80204e06:	0017871b          	addiw	a4,a5,1
    80204e0a:	20e4ac23          	sw	a4,536(s1)
    80204e0e:	1ff7f793          	andi	a5,a5,511
    80204e12:	97a6                	add	a5,a5,s1
    80204e14:	0187c783          	lbu	a5,24(a5)
    80204e18:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204e1c:	4605                	li	a2,1
    80204e1e:	85da                	mv	a1,s6
    80204e20:	854a                	mv	a0,s2
    80204e22:	ffffc097          	auipc	ra,0xffffc
    80204e26:	5ac080e7          	jalr	1452(ra) # 802013ce <copyout2>
    80204e2a:	01550763          	beq	a0,s5,80204e38 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204e2e:	2985                	addiw	s3,s3,1
    80204e30:	0905                	addi	s2,s2,1
    80204e32:	fd3a14e3          	bne	s4,s3,80204dfa <piperead+0x84>
    80204e36:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204e38:	21c48513          	addi	a0,s1,540
    80204e3c:	ffffe097          	auipc	ra,0xffffe
    80204e40:	af6080e7          	jalr	-1290(ra) # 80202932 <wakeup>
  release(&pi->lock);
    80204e44:	8526                	mv	a0,s1
    80204e46:	ffffc097          	auipc	ra,0xffffc
    80204e4a:	8fc080e7          	jalr	-1796(ra) # 80200742 <release>
    80204e4e:	6b42                	ld	s6,16(sp)
  return i;
}
    80204e50:	854e                	mv	a0,s3
    80204e52:	60a6                	ld	ra,72(sp)
    80204e54:	6406                	ld	s0,64(sp)
    80204e56:	74e2                	ld	s1,56(sp)
    80204e58:	7942                	ld	s2,48(sp)
    80204e5a:	79a2                	ld	s3,40(sp)
    80204e5c:	7a02                	ld	s4,32(sp)
    80204e5e:	6ae2                	ld	s5,24(sp)
    80204e60:	6161                	addi	sp,sp,80
    80204e62:	8082                	ret

0000000080204e64 <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204e64:	de010113          	addi	sp,sp,-544
    80204e68:	20113c23          	sd	ra,536(sp)
    80204e6c:	20813823          	sd	s0,528(sp)
    80204e70:	20913423          	sd	s1,520(sp)
    80204e74:	21213023          	sd	s2,512(sp)
    80204e78:	1400                	addi	s0,sp,544
    80204e7a:	892a                	mv	s2,a0
    80204e7c:	dea43423          	sd	a0,-536(s0)
    80204e80:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204e84:	ffffd097          	auipc	ra,0xffffd
    80204e88:	eac080e7          	jalr	-340(ra) # 80201d30 <myproc>
    80204e8c:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204e8e:	ffffb097          	auipc	ra,0xffffb
    80204e92:	6f4080e7          	jalr	1780(ra) # 80200582 <kalloc>
    80204e96:	3c050e63          	beqz	a0,80205272 <exec+0x40e>
    80204e9a:	ffce                	sd	s3,504(sp)
    80204e9c:	f3da                	sd	s6,480(sp)
    80204e9e:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204ea0:	6605                	lui	a2,0x1
    80204ea2:	6cac                	ld	a1,88(s1)
    80204ea4:	ffffc097          	auipc	ra,0xffffc
    80204ea8:	942080e7          	jalr	-1726(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204eac:	000b3023          	sd	zero,0(s6)
    80204eb0:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204eb4:	854a                	mv	a0,s2
    80204eb6:	00003097          	auipc	ra,0x3
    80204eba:	520080e7          	jalr	1312(ra) # 802083d6 <ename>
    80204ebe:	89aa                	mv	s3,a0
    80204ec0:	3c050063          	beqz	a0,80205280 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204ec4:	00003097          	auipc	ra,0x3
    80204ec8:	cec080e7          	jalr	-788(ra) # 80207bb0 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204ecc:	04000713          	li	a4,64
    80204ed0:	4681                	li	a3,0
    80204ed2:	e4840613          	addi	a2,s0,-440
    80204ed6:	4581                	li	a1,0
    80204ed8:	854e                	mv	a0,s3
    80204eda:	00002097          	auipc	ra,0x2
    80204ede:	39c080e7          	jalr	924(ra) # 80207276 <eread>
    80204ee2:	04000793          	li	a5,64
    80204ee6:	00f51a63          	bne	a0,a5,80204efa <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204eea:	e4842703          	lw	a4,-440(s0)
    80204eee:	464c47b7          	lui	a5,0x464c4
    80204ef2:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204ef6:	00f70963          	beq	a4,a5,80204f08 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204efa:	4581                	li	a1,0
    80204efc:	855a                	mv	a0,s6
    80204efe:	ffffc097          	auipc	ra,0xffffc
    80204f02:	7c8080e7          	jalr	1992(ra) # 802016c6 <kvmfree>
  if(ep){
    80204f06:	a60d                	j	80205228 <exec+0x3c4>
    80204f08:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204f0a:	8526                	mv	a0,s1
    80204f0c:	ffffd097          	auipc	ra,0xffffd
    80204f10:	f08080e7          	jalr	-248(ra) # 80201e14 <proc_pagetable>
    80204f14:	8baa                	mv	s7,a0
    80204f16:	36050363          	beqz	a0,8020527c <exec+0x418>
    80204f1a:	fbd2                	sd	s4,496(sp)
    80204f1c:	f7d6                	sd	s5,488(sp)
    80204f1e:	ebe2                	sd	s8,464(sp)
    80204f20:	e7e6                	sd	s9,456(sp)
    80204f22:	e3ea                	sd	s10,448(sp)
    80204f24:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204f26:	e6842783          	lw	a5,-408(s0)
    80204f2a:	e8045703          	lhu	a4,-384(s0)
    80204f2e:	10070663          	beqz	a4,8020503a <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204f32:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204f34:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204f36:	e1040713          	addi	a4,s0,-496
    80204f3a:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204f3e:	6d05                	lui	s10,0x1
    80204f40:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    80204f44:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    80204f48:	6a85                	lui	s5,0x1
    80204f4a:	a885                	j	80204fba <exec+0x156>
      panic("loadseg: address should exist");
    80204f4c:	00006517          	auipc	a0,0x6
    80204f50:	d1450513          	addi	a0,a0,-748 # 8020ac60 <etext+0xc60>
    80204f54:	ffffb097          	auipc	ra,0xffffb
    80204f58:	1f0080e7          	jalr	496(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204f5c:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204f5e:	8726                	mv	a4,s1
    80204f60:	012c86bb          	addw	a3,s9,s2
    80204f64:	4581                	li	a1,0
    80204f66:	854e                	mv	a0,s3
    80204f68:	00002097          	auipc	ra,0x2
    80204f6c:	30e080e7          	jalr	782(ra) # 80207276 <eread>
    80204f70:	2501                	sext.w	a0,a0
    80204f72:	28a49463          	bne	s1,a0,802051fa <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    80204f76:	012a893b          	addw	s2,s5,s2
    80204f7a:	03497563          	bgeu	s2,s4,80204fa4 <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204f7e:	02091593          	slli	a1,s2,0x20
    80204f82:	9181                	srli	a1,a1,0x20
    80204f84:	95e2                	add	a1,a1,s8
    80204f86:	855e                	mv	a0,s7
    80204f88:	ffffc097          	auipc	ra,0xffffc
    80204f8c:	c46080e7          	jalr	-954(ra) # 80200bce <walkaddr>
    80204f90:	862a                	mv	a2,a0
    if(pa == NULL)
    80204f92:	dd4d                	beqz	a0,80204f4c <exec+0xe8>
    if(sz - i < PGSIZE)
    80204f94:	412a04bb          	subw	s1,s4,s2
    80204f98:	0004879b          	sext.w	a5,s1
    80204f9c:	fcfd70e3          	bgeu	s10,a5,80204f5c <exec+0xf8>
    80204fa0:	84d6                	mv	s1,s5
    80204fa2:	bf6d                	j	80204f5c <exec+0xf8>
    sz = sz1;
    80204fa4:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204fa8:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204faa:	e0843783          	ld	a5,-504(s0)
    80204fae:	0387879b          	addiw	a5,a5,56
    80204fb2:	e8045703          	lhu	a4,-384(s0)
    80204fb6:	08edd363          	bge	s11,a4,8020503c <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204fba:	2781                	sext.w	a5,a5
    80204fbc:	e0f43423          	sd	a5,-504(s0)
    80204fc0:	03800713          	li	a4,56
    80204fc4:	86be                	mv	a3,a5
    80204fc6:	df043603          	ld	a2,-528(s0)
    80204fca:	4581                	li	a1,0
    80204fcc:	854e                	mv	a0,s3
    80204fce:	00002097          	auipc	ra,0x2
    80204fd2:	2a8080e7          	jalr	680(ra) # 80207276 <eread>
    80204fd6:	03800793          	li	a5,56
    80204fda:	20f51e63          	bne	a0,a5,802051f6 <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204fde:	e1042783          	lw	a5,-496(s0)
    80204fe2:	4705                	li	a4,1
    80204fe4:	fce792e3          	bne	a5,a4,80204fa8 <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204fe8:	e3843683          	ld	a3,-456(s0)
    80204fec:	e3043783          	ld	a5,-464(s0)
    80204ff0:	26f6e463          	bltu	a3,a5,80205258 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204ff4:	e2043783          	ld	a5,-480(s0)
    80204ff8:	96be                	add	a3,a3,a5
    80204ffa:	26f6e263          	bltu	a3,a5,8020525e <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204ffe:	8626                	mv	a2,s1
    80205000:	85da                	mv	a1,s6
    80205002:	855e                	mv	a0,s7
    80205004:	ffffc097          	auipc	ra,0xffffc
    80205008:	050080e7          	jalr	80(ra) # 80201054 <uvmalloc>
    8020500c:	e0a43023          	sd	a0,-512(s0)
    80205010:	24050a63          	beqz	a0,80205264 <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    80205014:	e2043c03          	ld	s8,-480(s0)
    80205018:	de043783          	ld	a5,-544(s0)
    8020501c:	00fc77b3          	and	a5,s8,a5
    80205020:	1c079d63          	bnez	a5,802051fa <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80205024:	e1842c83          	lw	s9,-488(s0)
    80205028:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    8020502c:	000a0463          	beqz	s4,80205034 <exec+0x1d0>
    80205030:	4901                	li	s2,0
    80205032:	b7b1                	j	80204f7e <exec+0x11a>
    sz = sz1;
    80205034:	e0043483          	ld	s1,-512(s0)
    80205038:	bf85                	j	80204fa8 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    8020503a:	4481                	li	s1,0
  eunlock(ep);
    8020503c:	854e                	mv	a0,s3
    8020503e:	00003097          	auipc	ra,0x3
    80205042:	ba8080e7          	jalr	-1112(ra) # 80207be6 <eunlock>
  eput(ep);
    80205046:	854e                	mv	a0,s3
    80205048:	00003097          	auipc	ra,0x3
    8020504c:	bec080e7          	jalr	-1044(ra) # 80207c34 <eput>
  p = myproc();
    80205050:	ffffd097          	auipc	ra,0xffffd
    80205054:	ce0080e7          	jalr	-800(ra) # 80201d30 <myproc>
    80205058:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    8020505a:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    8020505e:	6985                	lui	s3,0x1
    80205060:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    80205062:	99a6                	add	s3,s3,s1
    80205064:	77fd                	lui	a5,0xfffff
    80205066:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    8020506a:	6689                	lui	a3,0x2
    8020506c:	96ce                	add	a3,a3,s3
    8020506e:	864e                	mv	a2,s3
    80205070:	85da                	mv	a1,s6
    80205072:	855e                	mv	a0,s7
    80205074:	ffffc097          	auipc	ra,0xffffc
    80205078:	fe0080e7          	jalr	-32(ra) # 80201054 <uvmalloc>
    8020507c:	892a                	mv	s2,a0
    8020507e:	e0a43023          	sd	a0,-512(s0)
    80205082:	e509                	bnez	a0,8020508c <exec+0x228>
  if(pagetable)
    80205084:	e1343023          	sd	s3,-512(s0)
    80205088:	4981                	li	s3,0
    8020508a:	aa85                	j	802051fa <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    8020508c:	75f9                	lui	a1,0xffffe
    8020508e:	95aa                	add	a1,a1,a0
    80205090:	855e                	mv	a0,s7
    80205092:	ffffc097          	auipc	ra,0xffffc
    80205096:	27e080e7          	jalr	638(ra) # 80201310 <uvmclear>
  stackbase = sp - PGSIZE;
    8020509a:	7c7d                	lui	s8,0xfffff
    8020509c:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    8020509e:	df843783          	ld	a5,-520(s0)
    802050a2:	6388                	ld	a0,0(a5)
    802050a4:	c52d                	beqz	a0,8020510e <exec+0x2aa>
    802050a6:	e8840993          	addi	s3,s0,-376
    802050aa:	f8840c93          	addi	s9,s0,-120
    802050ae:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    802050b0:	ffffc097          	auipc	ra,0xffffc
    802050b4:	856080e7          	jalr	-1962(ra) # 80200906 <strlen>
    802050b8:	0015079b          	addiw	a5,a0,1
    802050bc:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    802050c0:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    802050c4:	1b896363          	bltu	s2,s8,8020526a <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    802050c8:	df843d83          	ld	s11,-520(s0)
    802050cc:	000dba03          	ld	s4,0(s11)
    802050d0:	8552                	mv	a0,s4
    802050d2:	ffffc097          	auipc	ra,0xffffc
    802050d6:	834080e7          	jalr	-1996(ra) # 80200906 <strlen>
    802050da:	0015069b          	addiw	a3,a0,1
    802050de:	8652                	mv	a2,s4
    802050e0:	85ca                	mv	a1,s2
    802050e2:	855e                	mv	a0,s7
    802050e4:	ffffc097          	auipc	ra,0xffffc
    802050e8:	25e080e7          	jalr	606(ra) # 80201342 <copyout>
    802050ec:	18054163          	bltz	a0,8020526e <exec+0x40a>
    ustack[argc] = sp;
    802050f0:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    802050f4:	0485                	addi	s1,s1,1
    802050f6:	008d8793          	addi	a5,s11,8
    802050fa:	def43c23          	sd	a5,-520(s0)
    802050fe:	008db503          	ld	a0,8(s11)
    80205102:	c909                	beqz	a0,80205114 <exec+0x2b0>
    if(argc >= MAXARG)
    80205104:	09a1                	addi	s3,s3,8
    80205106:	fb9995e3          	bne	s3,s9,802050b0 <exec+0x24c>
  ep = 0;
    8020510a:	4981                	li	s3,0
    8020510c:	a0fd                	j	802051fa <exec+0x396>
  sp = sz;
    8020510e:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    80205112:	4481                	li	s1,0
  ustack[argc] = 0;
    80205114:	00349793          	slli	a5,s1,0x3
    80205118:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdc8f90>
    8020511c:	97a2                	add	a5,a5,s0
    8020511e:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80205122:	00148693          	addi	a3,s1,1
    80205126:	068e                	slli	a3,a3,0x3
    80205128:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    8020512c:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80205130:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    80205134:	f58968e3          	bltu	s2,s8,80205084 <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80205138:	e8840613          	addi	a2,s0,-376
    8020513c:	85ca                	mv	a1,s2
    8020513e:	855e                	mv	a0,s7
    80205140:	ffffc097          	auipc	ra,0xffffc
    80205144:	202080e7          	jalr	514(ra) # 80201342 <copyout>
    80205148:	12054763          	bltz	a0,80205276 <exec+0x412>
  p->trapframe->a1 = sp;
    8020514c:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80205150:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80205154:	de843783          	ld	a5,-536(s0)
    80205158:	0007c703          	lbu	a4,0(a5)
    8020515c:	cf11                	beqz	a4,80205178 <exec+0x314>
    8020515e:	0785                	addi	a5,a5,1
    if(*s == '/')
    80205160:	02f00693          	li	a3,47
    80205164:	a039                	j	80205172 <exec+0x30e>
      last = s+1;
    80205166:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    8020516a:	0785                	addi	a5,a5,1
    8020516c:	fff7c703          	lbu	a4,-1(a5)
    80205170:	c701                	beqz	a4,80205178 <exec+0x314>
    if(*s == '/')
    80205172:	fed71ce3          	bne	a4,a3,8020516a <exec+0x306>
    80205176:	bfc5                	j	80205166 <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80205178:	4641                	li	a2,16
    8020517a:	de843583          	ld	a1,-536(s0)
    8020517e:	160a8513          	addi	a0,s5,352
    80205182:	ffffb097          	auipc	ra,0xffffb
    80205186:	752080e7          	jalr	1874(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    8020518a:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    8020518e:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80205192:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80205196:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    8020519a:	e0043783          	ld	a5,-512(s0)
    8020519e:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    802051a2:	060ab783          	ld	a5,96(s5)
    802051a6:	e6043703          	ld	a4,-416(s0)
    802051aa:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    802051ac:	060ab783          	ld	a5,96(s5)
    802051b0:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    802051b4:	85ea                	mv	a1,s10
    802051b6:	ffffd097          	auipc	ra,0xffffd
    802051ba:	cfa080e7          	jalr	-774(ra) # 80201eb0 <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    802051be:	058ab783          	ld	a5,88(s5)
    802051c2:	83b1                	srli	a5,a5,0xc
    802051c4:	577d                	li	a4,-1
    802051c6:	177e                	slli	a4,a4,0x3f
    802051c8:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    802051ca:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802051ce:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    802051d2:	4581                	li	a1,0
    802051d4:	854e                	mv	a0,s3
    802051d6:	ffffc097          	auipc	ra,0xffffc
    802051da:	4f0080e7          	jalr	1264(ra) # 802016c6 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    802051de:	0004851b          	sext.w	a0,s1
    802051e2:	79fe                	ld	s3,504(sp)
    802051e4:	7a5e                	ld	s4,496(sp)
    802051e6:	7abe                	ld	s5,488(sp)
    802051e8:	7b1e                	ld	s6,480(sp)
    802051ea:	6bfe                	ld	s7,472(sp)
    802051ec:	6c5e                	ld	s8,464(sp)
    802051ee:	6cbe                	ld	s9,456(sp)
    802051f0:	6d1e                	ld	s10,448(sp)
    802051f2:	7dfa                	ld	s11,440(sp)
    802051f4:	a0b9                	j	80205242 <exec+0x3de>
    802051f6:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    802051fa:	e0043583          	ld	a1,-512(s0)
    802051fe:	855e                	mv	a0,s7
    80205200:	ffffd097          	auipc	ra,0xffffd
    80205204:	cb0080e7          	jalr	-848(ra) # 80201eb0 <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80205208:	4581                	li	a1,0
    8020520a:	855a                	mv	a0,s6
    8020520c:	ffffc097          	auipc	ra,0xffffc
    80205210:	4ba080e7          	jalr	1210(ra) # 802016c6 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80205214:	557d                	li	a0,-1
  if(ep){
    80205216:	06098f63          	beqz	s3,80205294 <exec+0x430>
    8020521a:	7a5e                	ld	s4,496(sp)
    8020521c:	7abe                	ld	s5,488(sp)
    8020521e:	6bfe                	ld	s7,472(sp)
    80205220:	6c5e                	ld	s8,464(sp)
    80205222:	6cbe                	ld	s9,456(sp)
    80205224:	6d1e                	ld	s10,448(sp)
    80205226:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80205228:	854e                	mv	a0,s3
    8020522a:	00003097          	auipc	ra,0x3
    8020522e:	9bc080e7          	jalr	-1604(ra) # 80207be6 <eunlock>
    eput(ep);
    80205232:	854e                	mv	a0,s3
    80205234:	00003097          	auipc	ra,0x3
    80205238:	a00080e7          	jalr	-1536(ra) # 80207c34 <eput>
  return -1;
    8020523c:	557d                	li	a0,-1
    8020523e:	79fe                	ld	s3,504(sp)
    80205240:	7b1e                	ld	s6,480(sp)
}
    80205242:	21813083          	ld	ra,536(sp)
    80205246:	21013403          	ld	s0,528(sp)
    8020524a:	20813483          	ld	s1,520(sp)
    8020524e:	20013903          	ld	s2,512(sp)
    80205252:	22010113          	addi	sp,sp,544
    80205256:	8082                	ret
    80205258:	e0943023          	sd	s1,-512(s0)
    8020525c:	bf79                	j	802051fa <exec+0x396>
    8020525e:	e0943023          	sd	s1,-512(s0)
    80205262:	bf61                	j	802051fa <exec+0x396>
    80205264:	e0943023          	sd	s1,-512(s0)
    80205268:	bf49                	j	802051fa <exec+0x396>
  ep = 0;
    8020526a:	4981                	li	s3,0
    8020526c:	b779                	j	802051fa <exec+0x396>
    8020526e:	4981                	li	s3,0
  if(pagetable)
    80205270:	b769                	j	802051fa <exec+0x396>
    return -1;
    80205272:	557d                	li	a0,-1
    80205274:	b7f9                	j	80205242 <exec+0x3de>
  sz = sz1;
    80205276:	e0043983          	ld	s3,-512(s0)
    8020527a:	b529                	j	80205084 <exec+0x220>
    8020527c:	6bfe                	ld	s7,472(sp)
    8020527e:	b9b5                	j	80204efa <exec+0x96>
    kvmfree(kpagetable, 0);
    80205280:	4581                	li	a1,0
    80205282:	855a                	mv	a0,s6
    80205284:	ffffc097          	auipc	ra,0xffffc
    80205288:	442080e7          	jalr	1090(ra) # 802016c6 <kvmfree>
  return -1;
    8020528c:	557d                	li	a0,-1
    8020528e:	79fe                	ld	s3,504(sp)
    80205290:	7b1e                	ld	s6,480(sp)
    80205292:	bf45                	j	80205242 <exec+0x3de>
    80205294:	79fe                	ld	s3,504(sp)
    80205296:	7a5e                	ld	s4,496(sp)
    80205298:	7abe                	ld	s5,488(sp)
    8020529a:	7b1e                	ld	s6,480(sp)
    8020529c:	6bfe                	ld	s7,472(sp)
    8020529e:	6c5e                	ld	s8,464(sp)
    802052a0:	6cbe                	ld	s9,456(sp)
    802052a2:	6d1e                	ld	s10,448(sp)
    802052a4:	7dfa                	ld	s11,440(sp)
    802052a6:	bf71                	j	80205242 <exec+0x3de>

00000000802052a8 <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    802052a8:	7179                	addi	sp,sp,-48
    802052aa:	f406                	sd	ra,40(sp)
    802052ac:	f022                	sd	s0,32(sp)
    802052ae:	ec26                	sd	s1,24(sp)
    802052b0:	e84a                	sd	s2,16(sp)
    802052b2:	1800                	addi	s0,sp,48
    802052b4:	892e                	mv	s2,a1
    802052b6:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    802052b8:	fdc40593          	addi	a1,s0,-36
    802052bc:	ffffe097          	auipc	ra,0xffffe
    802052c0:	2f2080e7          	jalr	754(ra) # 802035ae <argint>
    802052c4:	04054063          	bltz	a0,80205304 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    802052c8:	fdc42703          	lw	a4,-36(s0)
    802052cc:	47bd                	li	a5,15
    802052ce:	02e7ed63          	bltu	a5,a4,80205308 <argfd+0x60>
    802052d2:	ffffd097          	auipc	ra,0xffffd
    802052d6:	a5e080e7          	jalr	-1442(ra) # 80201d30 <myproc>
    802052da:	fdc42703          	lw	a4,-36(s0)
    802052de:	01a70793          	addi	a5,a4,26
    802052e2:	078e                	slli	a5,a5,0x3
    802052e4:	953e                	add	a0,a0,a5
    802052e6:	651c                	ld	a5,8(a0)
    802052e8:	c395                	beqz	a5,8020530c <argfd+0x64>
    return -1;
  if(pfd)
    802052ea:	00090463          	beqz	s2,802052f2 <argfd+0x4a>
    *pfd = fd;
    802052ee:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    802052f2:	4501                	li	a0,0
  if(pf)
    802052f4:	c091                	beqz	s1,802052f8 <argfd+0x50>
    *pf = f;
    802052f6:	e09c                	sd	a5,0(s1)
}
    802052f8:	70a2                	ld	ra,40(sp)
    802052fa:	7402                	ld	s0,32(sp)
    802052fc:	64e2                	ld	s1,24(sp)
    802052fe:	6942                	ld	s2,16(sp)
    80205300:	6145                	addi	sp,sp,48
    80205302:	8082                	ret
    return -1;
    80205304:	557d                	li	a0,-1
    80205306:	bfcd                	j	802052f8 <argfd+0x50>
    return -1;
    80205308:	557d                	li	a0,-1
    8020530a:	b7fd                	j	802052f8 <argfd+0x50>
    8020530c:	557d                	li	a0,-1
    8020530e:	b7ed                	j	802052f8 <argfd+0x50>

0000000080205310 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80205310:	1101                	addi	sp,sp,-32
    80205312:	ec06                	sd	ra,24(sp)
    80205314:	e822                	sd	s0,16(sp)
    80205316:	e426                	sd	s1,8(sp)
    80205318:	1000                	addi	s0,sp,32
    8020531a:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    8020531c:	ffffd097          	auipc	ra,0xffffd
    80205320:	a14080e7          	jalr	-1516(ra) # 80201d30 <myproc>
    80205324:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80205326:	0d850793          	addi	a5,a0,216
    8020532a:	4501                	li	a0,0
    8020532c:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    8020532e:	6398                	ld	a4,0(a5)
    80205330:	cb19                	beqz	a4,80205346 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    80205332:	2505                	addiw	a0,a0,1
    80205334:	07a1                	addi	a5,a5,8
    80205336:	fed51ce3          	bne	a0,a3,8020532e <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    8020533a:	557d                	li	a0,-1
}
    8020533c:	60e2                	ld	ra,24(sp)
    8020533e:	6442                	ld	s0,16(sp)
    80205340:	64a2                	ld	s1,8(sp)
    80205342:	6105                	addi	sp,sp,32
    80205344:	8082                	ret
      p->ofile[fd] = f;
    80205346:	01a50793          	addi	a5,a0,26
    8020534a:	078e                	slli	a5,a5,0x3
    8020534c:	963e                	add	a2,a2,a5
    8020534e:	e604                	sd	s1,8(a2)
      return fd;
    80205350:	b7f5                	j	8020533c <fdalloc+0x2c>

0000000080205352 <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    80205352:	7109                	addi	sp,sp,-384
    80205354:	fe86                	sd	ra,376(sp)
    80205356:	faa2                	sd	s0,368(sp)
    80205358:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    8020535a:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    8020535e:	e8440693          	addi	a3,s0,-380
    80205362:	04000613          	li	a2,64
    80205366:	e8840593          	addi	a1,s0,-376
    8020536a:	00003097          	auipc	ra,0x3
    8020536e:	a34080e7          	jalr	-1484(ra) # 80207d9e <enext>
  return ret == -1;
    80205372:	0505                	addi	a0,a0,1
}
    80205374:	00153513          	seqz	a0,a0
    80205378:	70f6                	ld	ra,376(sp)
    8020537a:	7456                	ld	s0,368(sp)
    8020537c:	6119                	addi	sp,sp,384
    8020537e:	8082                	ret

0000000080205380 <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80205380:	7179                	addi	sp,sp,-48
    80205382:	f406                	sd	ra,40(sp)
    80205384:	f022                	sd	s0,32(sp)
    80205386:	ec26                	sd	s1,24(sp)
    80205388:	e84a                	sd	s2,16(sp)
    8020538a:	1800                	addi	s0,sp,48
    8020538c:	84ae                	mv	s1,a1
    8020538e:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80205390:	cd29                	beqz	a0,802053ea <get_abspath+0x6a>
    80205392:	e44e                	sd	s3,8(sp)
    80205394:	89aa                	mv	s3,a0
    80205396:	12053503          	ld	a0,288(a0)
    8020539a:	c539                	beqz	a0,802053e8 <get_abspath+0x68>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    8020539c:	00000097          	auipc	ra,0x0
    802053a0:	fe4080e7          	jalr	-28(ra) # 80205380 <get_abspath>
    802053a4:	06054963          	bltz	a0,80205416 <get_abspath+0x96>
    int len = strlen(buf);
    802053a8:	8526                	mv	a0,s1
    802053aa:	ffffb097          	auipc	ra,0xffffb
    802053ae:	55c080e7          	jalr	1372(ra) # 80200906 <strlen>
    802053b2:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    802053b4:	4705                	li	a4,1
    802053b6:	00a75e63          	bge	a4,a0,802053d2 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    802053ba:	2505                	addiw	a0,a0,1
    802053bc:	07255063          	bge	a0,s2,8020541c <get_abspath+0x9c>
        buf[len++] = '/';
    802053c0:	97a6                	add	a5,a5,s1
    802053c2:	02f00713          	li	a4,47
    802053c6:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    802053ca:	00a487b3          	add	a5,s1,a0
    802053ce:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    802053d2:	40a9063b          	subw	a2,s2,a0
    802053d6:	85ce                	mv	a1,s3
    802053d8:	9526                	add	a0,a0,s1
    802053da:	ffffb097          	auipc	ra,0xffffb
    802053de:	4fa080e7          	jalr	1274(ra) # 802008d4 <safestrcpy>
    return 0;
    802053e2:	4501                	li	a0,0
    802053e4:	69a2                	ld	s3,8(sp)
    802053e6:	a005                	j	80205406 <get_abspath+0x86>
    802053e8:	69a2                	ld	s3,8(sp)
        if (size < 2) return -1;
    802053ea:	4785                	li	a5,1
    802053ec:	0327d363          	bge	a5,s2,80205412 <get_abspath+0x92>
        strncpy(buf, "/", size);
    802053f0:	864a                	mv	a2,s2
    802053f2:	00005597          	auipc	a1,0x5
    802053f6:	23658593          	addi	a1,a1,566 # 8020a628 <etext+0x628>
    802053fa:	8526                	mv	a0,s1
    802053fc:	ffffb097          	auipc	ra,0xffffb
    80205400:	49c080e7          	jalr	1180(ra) # 80200898 <strncpy>
        return 0;
    80205404:	4501                	li	a0,0
}
    80205406:	70a2                	ld	ra,40(sp)
    80205408:	7402                	ld	s0,32(sp)
    8020540a:	64e2                	ld	s1,24(sp)
    8020540c:	6942                	ld	s2,16(sp)
    8020540e:	6145                	addi	sp,sp,48
    80205410:	8082                	ret
        if (size < 2) return -1;
    80205412:	557d                	li	a0,-1
    80205414:	bfcd                	j	80205406 <get_abspath+0x86>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80205416:	557d                	li	a0,-1
    80205418:	69a2                	ld	s3,8(sp)
    8020541a:	b7f5                	j	80205406 <get_abspath+0x86>
        if (len + 1 >= size) return -1;
    8020541c:	557d                	li	a0,-1
    8020541e:	69a2                	ld	s3,8(sp)
    80205420:	b7dd                	j	80205406 <get_abspath+0x86>

0000000080205422 <sys_dup>:
{
    80205422:	7179                	addi	sp,sp,-48
    80205424:	f406                	sd	ra,40(sp)
    80205426:	f022                	sd	s0,32(sp)
    80205428:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    8020542a:	fd840613          	addi	a2,s0,-40
    8020542e:	4581                	li	a1,0
    80205430:	4501                	li	a0,0
    80205432:	00000097          	auipc	ra,0x0
    80205436:	e76080e7          	jalr	-394(ra) # 802052a8 <argfd>
    return -1;
    8020543a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    8020543c:	02054763          	bltz	a0,8020546a <sys_dup+0x48>
    80205440:	ec26                	sd	s1,24(sp)
    80205442:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    80205444:	fd843903          	ld	s2,-40(s0)
    80205448:	854a                	mv	a0,s2
    8020544a:	00000097          	auipc	ra,0x0
    8020544e:	ec6080e7          	jalr	-314(ra) # 80205310 <fdalloc>
    80205452:	84aa                	mv	s1,a0
    return -1;
    80205454:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80205456:	00054f63          	bltz	a0,80205474 <sys_dup+0x52>
  filedup(f);
    8020545a:	854a                	mv	a0,s2
    8020545c:	fffff097          	auipc	ra,0xfffff
    80205460:	2b0080e7          	jalr	688(ra) # 8020470c <filedup>
  return fd;
    80205464:	87a6                	mv	a5,s1
    80205466:	64e2                	ld	s1,24(sp)
    80205468:	6942                	ld	s2,16(sp)
}
    8020546a:	853e                	mv	a0,a5
    8020546c:	70a2                	ld	ra,40(sp)
    8020546e:	7402                	ld	s0,32(sp)
    80205470:	6145                	addi	sp,sp,48
    80205472:	8082                	ret
    80205474:	64e2                	ld	s1,24(sp)
    80205476:	6942                	ld	s2,16(sp)
    80205478:	bfcd                	j	8020546a <sys_dup+0x48>

000000008020547a <sys_dup2>:
{
    8020547a:	7179                	addi	sp,sp,-48
    8020547c:	f406                	sd	ra,40(sp)
    8020547e:	f022                	sd	s0,32(sp)
    80205480:	ec26                	sd	s1,24(sp)
    80205482:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80205484:	ffffd097          	auipc	ra,0xffffd
    80205488:	8ac080e7          	jalr	-1876(ra) # 80201d30 <myproc>
    8020548c:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    8020548e:	fd040613          	addi	a2,s0,-48
    80205492:	fdc40593          	addi	a1,s0,-36
    80205496:	4501                	li	a0,0
    80205498:	00000097          	auipc	ra,0x0
    8020549c:	e10080e7          	jalr	-496(ra) # 802052a8 <argfd>
    return -1;
    802054a0:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    802054a2:	06054063          	bltz	a0,80205502 <sys_dup2+0x88>
    802054a6:	fd840593          	addi	a1,s0,-40
    802054aa:	4505                	li	a0,1
    802054ac:	ffffe097          	auipc	ra,0xffffe
    802054b0:	102080e7          	jalr	258(ra) # 802035ae <argint>
    802054b4:	04054f63          	bltz	a0,80205512 <sys_dup2+0x98>
  if(newfd < 0 || newfd >= NOFILE)
    802054b8:	fd842783          	lw	a5,-40(s0)
    802054bc:	0007861b          	sext.w	a2,a5
    802054c0:	46bd                	li	a3,15
    return -1;
    802054c2:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE)
    802054c4:	02c6ef63          	bltu	a3,a2,80205502 <sys_dup2+0x88>
  if(oldfd == newfd)
    802054c8:	fdc42703          	lw	a4,-36(s0)
    802054cc:	04f70163          	beq	a4,a5,8020550e <sys_dup2+0x94>
  if(p->ofile[newfd]){
    802054d0:	078e                	slli	a5,a5,0x3
    802054d2:	97a6                	add	a5,a5,s1
    802054d4:	6fe8                	ld	a0,216(a5)
    802054d6:	c519                	beqz	a0,802054e4 <sys_dup2+0x6a>
    p->ofile[newfd] = 0;
    802054d8:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    802054dc:	fffff097          	auipc	ra,0xfffff
    802054e0:	282080e7          	jalr	642(ra) # 8020475e <fileclose>
  p->ofile[newfd] = f;
    802054e4:	fd043503          	ld	a0,-48(s0)
    802054e8:	fd842703          	lw	a4,-40(s0)
    802054ec:	0769                	addi	a4,a4,26
    802054ee:	070e                	slli	a4,a4,0x3
    802054f0:	00e487b3          	add	a5,s1,a4
    802054f4:	e788                	sd	a0,8(a5)
  filedup(f);
    802054f6:	fffff097          	auipc	ra,0xfffff
    802054fa:	216080e7          	jalr	534(ra) # 8020470c <filedup>
  return newfd;
    802054fe:	fd842703          	lw	a4,-40(s0)
}
    80205502:	853a                	mv	a0,a4
    80205504:	70a2                	ld	ra,40(sp)
    80205506:	7402                	ld	s0,32(sp)
    80205508:	64e2                	ld	s1,24(sp)
    8020550a:	6145                	addi	sp,sp,48
    8020550c:	8082                	ret
    return newfd;
    8020550e:	873e                	mv	a4,a5
    80205510:	bfcd                	j	80205502 <sys_dup2+0x88>
    return -1;
    80205512:	577d                	li	a4,-1
    80205514:	b7fd                	j	80205502 <sys_dup2+0x88>

0000000080205516 <sys_dup3>:
{
    80205516:	7179                	addi	sp,sp,-48
    80205518:	f406                	sd	ra,40(sp)
    8020551a:	f022                	sd	s0,32(sp)
    8020551c:	ec26                	sd	s1,24(sp)
    8020551e:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80205520:	ffffd097          	auipc	ra,0xffffd
    80205524:	810080e7          	jalr	-2032(ra) # 80201d30 <myproc>
    80205528:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    8020552a:	fd040613          	addi	a2,s0,-48
    8020552e:	fdc40593          	addi	a1,s0,-36
    80205532:	4501                	li	a0,0
    80205534:	00000097          	auipc	ra,0x0
    80205538:	d74080e7          	jalr	-652(ra) # 802052a8 <argfd>
    return -1;
    8020553c:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    8020553e:	06054063          	bltz	a0,8020559e <sys_dup3+0x88>
    80205542:	fd840593          	addi	a1,s0,-40
    80205546:	4505                	li	a0,1
    80205548:	ffffe097          	auipc	ra,0xffffe
    8020554c:	066080e7          	jalr	102(ra) # 802035ae <argint>
    80205550:	04054d63          	bltz	a0,802055aa <sys_dup3+0x94>
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    80205554:	fd842783          	lw	a5,-40(s0)
    80205558:	0007861b          	sext.w	a2,a5
    8020555c:	46bd                	li	a3,15
    return -1;
    8020555e:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    80205560:	02c6ef63          	bltu	a3,a2,8020559e <sys_dup3+0x88>
    80205564:	fdc42703          	lw	a4,-36(s0)
    80205568:	04f70363          	beq	a4,a5,802055ae <sys_dup3+0x98>
  if(p->ofile[newfd]) {
    8020556c:	078e                	slli	a5,a5,0x3
    8020556e:	97a6                	add	a5,a5,s1
    80205570:	6fe8                	ld	a0,216(a5)
    80205572:	c519                	beqz	a0,80205580 <sys_dup3+0x6a>
    p->ofile[newfd] = 0;
    80205574:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    80205578:	fffff097          	auipc	ra,0xfffff
    8020557c:	1e6080e7          	jalr	486(ra) # 8020475e <fileclose>
  p->ofile[newfd] = f;
    80205580:	fd043503          	ld	a0,-48(s0)
    80205584:	fd842703          	lw	a4,-40(s0)
    80205588:	0769                	addi	a4,a4,26
    8020558a:	070e                	slli	a4,a4,0x3
    8020558c:	00e487b3          	add	a5,s1,a4
    80205590:	e788                	sd	a0,8(a5)
  filedup(f);
    80205592:	fffff097          	auipc	ra,0xfffff
    80205596:	17a080e7          	jalr	378(ra) # 8020470c <filedup>
  return newfd;
    8020559a:	fd842703          	lw	a4,-40(s0)
}
    8020559e:	853a                	mv	a0,a4
    802055a0:	70a2                	ld	ra,40(sp)
    802055a2:	7402                	ld	s0,32(sp)
    802055a4:	64e2                	ld	s1,24(sp)
    802055a6:	6145                	addi	sp,sp,48
    802055a8:	8082                	ret
    return -1;
    802055aa:	577d                	li	a4,-1
    802055ac:	bfcd                	j	8020559e <sys_dup3+0x88>
    return -1;
    802055ae:	577d                	li	a4,-1
    802055b0:	b7fd                	j	8020559e <sys_dup3+0x88>

00000000802055b2 <sys_read>:
{
    802055b2:	7179                	addi	sp,sp,-48
    802055b4:	f406                	sd	ra,40(sp)
    802055b6:	f022                	sd	s0,32(sp)
    802055b8:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802055ba:	fe840613          	addi	a2,s0,-24
    802055be:	4581                	li	a1,0
    802055c0:	4501                	li	a0,0
    802055c2:	00000097          	auipc	ra,0x0
    802055c6:	ce6080e7          	jalr	-794(ra) # 802052a8 <argfd>
    return -1;
    802055ca:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802055cc:	04054163          	bltz	a0,8020560e <sys_read+0x5c>
    802055d0:	fe440593          	addi	a1,s0,-28
    802055d4:	4509                	li	a0,2
    802055d6:	ffffe097          	auipc	ra,0xffffe
    802055da:	fd8080e7          	jalr	-40(ra) # 802035ae <argint>
    return -1;
    802055de:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802055e0:	02054763          	bltz	a0,8020560e <sys_read+0x5c>
    802055e4:	fd840593          	addi	a1,s0,-40
    802055e8:	4505                	li	a0,1
    802055ea:	ffffe097          	auipc	ra,0xffffe
    802055ee:	026080e7          	jalr	38(ra) # 80203610 <argaddr>
    return -1;
    802055f2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802055f4:	00054d63          	bltz	a0,8020560e <sys_read+0x5c>
  return fileread(f, p, n);
    802055f8:	fe442603          	lw	a2,-28(s0)
    802055fc:	fd843583          	ld	a1,-40(s0)
    80205600:	fe843503          	ld	a0,-24(s0)
    80205604:	fffff097          	auipc	ra,0xfffff
    80205608:	28e080e7          	jalr	654(ra) # 80204892 <fileread>
    8020560c:	87aa                	mv	a5,a0
}
    8020560e:	853e                	mv	a0,a5
    80205610:	70a2                	ld	ra,40(sp)
    80205612:	7402                	ld	s0,32(sp)
    80205614:	6145                	addi	sp,sp,48
    80205616:	8082                	ret

0000000080205618 <sys_write>:
{
    80205618:	7179                	addi	sp,sp,-48
    8020561a:	f406                	sd	ra,40(sp)
    8020561c:	f022                	sd	s0,32(sp)
    8020561e:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205620:	fe840613          	addi	a2,s0,-24
    80205624:	4581                	li	a1,0
    80205626:	4501                	li	a0,0
    80205628:	00000097          	auipc	ra,0x0
    8020562c:	c80080e7          	jalr	-896(ra) # 802052a8 <argfd>
    return -1;
    80205630:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205632:	04054163          	bltz	a0,80205674 <sys_write+0x5c>
    80205636:	fe440593          	addi	a1,s0,-28
    8020563a:	4509                	li	a0,2
    8020563c:	ffffe097          	auipc	ra,0xffffe
    80205640:	f72080e7          	jalr	-142(ra) # 802035ae <argint>
    return -1;
    80205644:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205646:	02054763          	bltz	a0,80205674 <sys_write+0x5c>
    8020564a:	fd840593          	addi	a1,s0,-40
    8020564e:	4505                	li	a0,1
    80205650:	ffffe097          	auipc	ra,0xffffe
    80205654:	fc0080e7          	jalr	-64(ra) # 80203610 <argaddr>
    return -1;
    80205658:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020565a:	00054d63          	bltz	a0,80205674 <sys_write+0x5c>
  return filewrite(f, p, n);
    8020565e:	fe442603          	lw	a2,-28(s0)
    80205662:	fd843583          	ld	a1,-40(s0)
    80205666:	fe843503          	ld	a0,-24(s0)
    8020566a:	fffff097          	auipc	ra,0xfffff
    8020566e:	2fa080e7          	jalr	762(ra) # 80204964 <filewrite>
    80205672:	87aa                	mv	a5,a0
}
    80205674:	853e                	mv	a0,a5
    80205676:	70a2                	ld	ra,40(sp)
    80205678:	7402                	ld	s0,32(sp)
    8020567a:	6145                	addi	sp,sp,48
    8020567c:	8082                	ret

000000008020567e <sys_close>:
{
    8020567e:	1101                	addi	sp,sp,-32
    80205680:	ec06                	sd	ra,24(sp)
    80205682:	e822                	sd	s0,16(sp)
    80205684:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80205686:	fe040613          	addi	a2,s0,-32
    8020568a:	fec40593          	addi	a1,s0,-20
    8020568e:	4501                	li	a0,0
    80205690:	00000097          	auipc	ra,0x0
    80205694:	c18080e7          	jalr	-1000(ra) # 802052a8 <argfd>
    return -1;
    80205698:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    8020569a:	02054463          	bltz	a0,802056c2 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    8020569e:	ffffc097          	auipc	ra,0xffffc
    802056a2:	692080e7          	jalr	1682(ra) # 80201d30 <myproc>
    802056a6:	fec42783          	lw	a5,-20(s0)
    802056aa:	07e9                	addi	a5,a5,26
    802056ac:	078e                	slli	a5,a5,0x3
    802056ae:	953e                	add	a0,a0,a5
    802056b0:	00053423          	sd	zero,8(a0)
  fileclose(f);
    802056b4:	fe043503          	ld	a0,-32(s0)
    802056b8:	fffff097          	auipc	ra,0xfffff
    802056bc:	0a6080e7          	jalr	166(ra) # 8020475e <fileclose>
  return 0;
    802056c0:	4781                	li	a5,0
}
    802056c2:	853e                	mv	a0,a5
    802056c4:	60e2                	ld	ra,24(sp)
    802056c6:	6442                	ld	s0,16(sp)
    802056c8:	6105                	addi	sp,sp,32
    802056ca:	8082                	ret

00000000802056cc <sys_fstat>:
{
    802056cc:	1101                	addi	sp,sp,-32
    802056ce:	ec06                	sd	ra,24(sp)
    802056d0:	e822                	sd	s0,16(sp)
    802056d2:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802056d4:	fe840613          	addi	a2,s0,-24
    802056d8:	4581                	li	a1,0
    802056da:	4501                	li	a0,0
    802056dc:	00000097          	auipc	ra,0x0
    802056e0:	bcc080e7          	jalr	-1076(ra) # 802052a8 <argfd>
    return -1;
    802056e4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802056e6:	02054563          	bltz	a0,80205710 <sys_fstat+0x44>
    802056ea:	fe040593          	addi	a1,s0,-32
    802056ee:	4505                	li	a0,1
    802056f0:	ffffe097          	auipc	ra,0xffffe
    802056f4:	f20080e7          	jalr	-224(ra) # 80203610 <argaddr>
    return -1;
    802056f8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802056fa:	00054b63          	bltz	a0,80205710 <sys_fstat+0x44>
  return filestat(f, st);
    802056fe:	fe043583          	ld	a1,-32(s0)
    80205702:	fe843503          	ld	a0,-24(s0)
    80205706:	fffff097          	auipc	ra,0xfffff
    8020570a:	128080e7          	jalr	296(ra) # 8020482e <filestat>
    8020570e:	87aa                	mv	a5,a0
}
    80205710:	853e                	mv	a0,a5
    80205712:	60e2                	ld	ra,24(sp)
    80205714:	6442                	ld	s0,16(sp)
    80205716:	6105                	addi	sp,sp,32
    80205718:	8082                	ret

000000008020571a <create>:
{
    8020571a:	7169                	addi	sp,sp,-304
    8020571c:	f606                	sd	ra,296(sp)
    8020571e:	f222                	sd	s0,288(sp)
    80205720:	ee26                	sd	s1,280(sp)
    80205722:	ea4a                	sd	s2,272(sp)
    80205724:	e64e                	sd	s3,264(sp)
    80205726:	1a00                	addi	s0,sp,304
    80205728:	89ae                	mv	s3,a1
  if((dp = enameparent(path, name)) == NULL)
    8020572a:	ed040593          	addi	a1,s0,-304
    8020572e:	00003097          	auipc	ra,0x3
    80205732:	cc6080e7          	jalr	-826(ra) # 802083f4 <enameparent>
    80205736:	84aa                	mv	s1,a0
    80205738:	c545                	beqz	a0,802057e0 <create+0xc6>
  elock(dp);
    8020573a:	00002097          	auipc	ra,0x2
    8020573e:	476080e7          	jalr	1142(ra) # 80207bb0 <elock>
  if (type == T_DIR) {
    80205742:	fff98613          	addi	a2,s3,-1
    80205746:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    8020574a:	0612                	slli	a2,a2,0x4
    8020574c:	ed040593          	addi	a1,s0,-304
    80205750:	8526                	mv	a0,s1
    80205752:	00003097          	auipc	ra,0x3
    80205756:	990080e7          	jalr	-1648(ra) # 802080e2 <ealloc>
    8020575a:	892a                	mv	s2,a0
    8020575c:	c131                	beqz	a0,802057a0 <create+0x86>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020575e:	4785                	li	a5,1
    80205760:	04f98b63          	beq	s3,a5,802057b6 <create+0x9c>
    80205764:	4789                	li	a5,2
    80205766:	00f99663          	bne	s3,a5,80205772 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    8020576a:	10054783          	lbu	a5,256(a0)
    8020576e:	8bc1                	andi	a5,a5,16
    80205770:	e7b9                	bnez	a5,802057be <create+0xa4>
  eunlock(dp);
    80205772:	8526                	mv	a0,s1
    80205774:	00002097          	auipc	ra,0x2
    80205778:	472080e7          	jalr	1138(ra) # 80207be6 <eunlock>
  eput(dp);
    8020577c:	8526                	mv	a0,s1
    8020577e:	00002097          	auipc	ra,0x2
    80205782:	4b6080e7          	jalr	1206(ra) # 80207c34 <eput>
  elock(ep);
    80205786:	854a                	mv	a0,s2
    80205788:	00002097          	auipc	ra,0x2
    8020578c:	428080e7          	jalr	1064(ra) # 80207bb0 <elock>
}
    80205790:	854a                	mv	a0,s2
    80205792:	70b2                	ld	ra,296(sp)
    80205794:	7412                	ld	s0,288(sp)
    80205796:	64f2                	ld	s1,280(sp)
    80205798:	6952                	ld	s2,272(sp)
    8020579a:	69b2                	ld	s3,264(sp)
    8020579c:	6155                	addi	sp,sp,304
    8020579e:	8082                	ret
    eunlock(dp);
    802057a0:	8526                	mv	a0,s1
    802057a2:	00002097          	auipc	ra,0x2
    802057a6:	444080e7          	jalr	1092(ra) # 80207be6 <eunlock>
    eput(dp);
    802057aa:	8526                	mv	a0,s1
    802057ac:	00002097          	auipc	ra,0x2
    802057b0:	488080e7          	jalr	1160(ra) # 80207c34 <eput>
    return NULL;
    802057b4:	bff1                	j	80205790 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802057b6:	10054783          	lbu	a5,256(a0)
    802057ba:	8bc1                	andi	a5,a5,16
    802057bc:	fbdd                	bnez	a5,80205772 <create+0x58>
    eunlock(dp);
    802057be:	8526                	mv	a0,s1
    802057c0:	00002097          	auipc	ra,0x2
    802057c4:	426080e7          	jalr	1062(ra) # 80207be6 <eunlock>
    eput(ep);
    802057c8:	854a                	mv	a0,s2
    802057ca:	00002097          	auipc	ra,0x2
    802057ce:	46a080e7          	jalr	1130(ra) # 80207c34 <eput>
    eput(dp);
    802057d2:	8526                	mv	a0,s1
    802057d4:	00002097          	auipc	ra,0x2
    802057d8:	460080e7          	jalr	1120(ra) # 80207c34 <eput>
    return NULL;
    802057dc:	4901                	li	s2,0
    802057de:	bf4d                	j	80205790 <create+0x76>
    return NULL;
    802057e0:	892a                	mv	s2,a0
    802057e2:	b77d                	j	80205790 <create+0x76>

00000000802057e4 <sys_open>:
{
    802057e4:	7129                	addi	sp,sp,-320
    802057e6:	fe06                	sd	ra,312(sp)
    802057e8:	fa22                	sd	s0,304(sp)
    802057ea:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802057ec:	10400613          	li	a2,260
    802057f0:	ec840593          	addi	a1,s0,-312
    802057f4:	4501                	li	a0,0
    802057f6:	ffffe097          	auipc	ra,0xffffe
    802057fa:	e3c080e7          	jalr	-452(ra) # 80203632 <argstr>
    802057fe:	87aa                	mv	a5,a0
    return -1;
    80205800:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80205802:	0a07c463          	bltz	a5,802058aa <sys_open+0xc6>
    80205806:	ec440593          	addi	a1,s0,-316
    8020580a:	4505                	li	a0,1
    8020580c:	ffffe097          	auipc	ra,0xffffe
    80205810:	da2080e7          	jalr	-606(ra) # 802035ae <argint>
    80205814:	10054963          	bltz	a0,80205926 <sys_open+0x142>
    80205818:	f24a                	sd	s2,288(sp)
  if(omode & O_CREATE){
    8020581a:	ec442603          	lw	a2,-316(s0)
    8020581e:	20067793          	andi	a5,a2,512
    80205822:	cbc1                	beqz	a5,802058b2 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    80205824:	4589                	li	a1,2
    80205826:	ec840513          	addi	a0,s0,-312
    8020582a:	00000097          	auipc	ra,0x0
    8020582e:	ef0080e7          	jalr	-272(ra) # 8020571a <create>
    80205832:	892a                	mv	s2,a0
    if(ep == NULL){
    80205834:	c97d                	beqz	a0,8020592a <sys_open+0x146>
    80205836:	ee4e                	sd	s3,280(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205838:	fffff097          	auipc	ra,0xfffff
    8020583c:	e6a080e7          	jalr	-406(ra) # 802046a2 <filealloc>
    80205840:	89aa                	mv	s3,a0
    80205842:	cd55                	beqz	a0,802058fe <sys_open+0x11a>
    80205844:	f626                	sd	s1,296(sp)
    80205846:	00000097          	auipc	ra,0x0
    8020584a:	aca080e7          	jalr	-1334(ra) # 80205310 <fdalloc>
    8020584e:	84aa                	mv	s1,a0
    80205850:	0a054163          	bltz	a0,802058f2 <sys_open+0x10e>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    80205854:	10094783          	lbu	a5,256(s2)
    80205858:	8bc1                	andi	a5,a5,16
    8020585a:	e791                	bnez	a5,80205866 <sys_open+0x82>
    8020585c:	ec442783          	lw	a5,-316(s0)
    80205860:	4007f793          	andi	a5,a5,1024
    80205864:	ebdd                	bnez	a5,8020591a <sys_open+0x136>
  f->type = FD_ENTRY;
    80205866:	4789                	li	a5,2
    80205868:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    8020586c:	ec442783          	lw	a5,-316(s0)
    80205870:	0047f693          	andi	a3,a5,4
    80205874:	4701                	li	a4,0
    80205876:	c299                	beqz	a3,8020587c <sys_open+0x98>
    80205878:	10892703          	lw	a4,264(s2)
    8020587c:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80205880:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80205884:	0017c713          	xori	a4,a5,1
    80205888:	8b05                	andi	a4,a4,1
    8020588a:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020588e:	8b8d                	andi	a5,a5,3
    80205890:	00f037b3          	snez	a5,a5
    80205894:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205898:	854a                	mv	a0,s2
    8020589a:	00002097          	auipc	ra,0x2
    8020589e:	34c080e7          	jalr	844(ra) # 80207be6 <eunlock>
  return fd;
    802058a2:	8526                	mv	a0,s1
    802058a4:	74b2                	ld	s1,296(sp)
    802058a6:	7912                	ld	s2,288(sp)
    802058a8:	69f2                	ld	s3,280(sp)
}
    802058aa:	70f2                	ld	ra,312(sp)
    802058ac:	7452                	ld	s0,304(sp)
    802058ae:	6131                	addi	sp,sp,320
    802058b0:	8082                	ret
    if((ep = ename(path)) == NULL){
    802058b2:	ec840513          	addi	a0,s0,-312
    802058b6:	00003097          	auipc	ra,0x3
    802058ba:	b20080e7          	jalr	-1248(ra) # 802083d6 <ename>
    802058be:	892a                	mv	s2,a0
    802058c0:	c925                	beqz	a0,80205930 <sys_open+0x14c>
    elock(ep);
    802058c2:	00002097          	auipc	ra,0x2
    802058c6:	2ee080e7          	jalr	750(ra) # 80207bb0 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    802058ca:	10094783          	lbu	a5,256(s2)
    802058ce:	8bc1                	andi	a5,a5,16
    802058d0:	d3bd                	beqz	a5,80205836 <sys_open+0x52>
    802058d2:	ec442783          	lw	a5,-316(s0)
    802058d6:	d3a5                	beqz	a5,80205836 <sys_open+0x52>
      eunlock(ep);
    802058d8:	854a                	mv	a0,s2
    802058da:	00002097          	auipc	ra,0x2
    802058de:	30c080e7          	jalr	780(ra) # 80207be6 <eunlock>
      eput(ep);
    802058e2:	854a                	mv	a0,s2
    802058e4:	00002097          	auipc	ra,0x2
    802058e8:	350080e7          	jalr	848(ra) # 80207c34 <eput>
      return -1;
    802058ec:	557d                	li	a0,-1
    802058ee:	7912                	ld	s2,288(sp)
    802058f0:	bf6d                	j	802058aa <sys_open+0xc6>
      fileclose(f);
    802058f2:	854e                	mv	a0,s3
    802058f4:	fffff097          	auipc	ra,0xfffff
    802058f8:	e6a080e7          	jalr	-406(ra) # 8020475e <fileclose>
    802058fc:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    802058fe:	854a                	mv	a0,s2
    80205900:	00002097          	auipc	ra,0x2
    80205904:	2e6080e7          	jalr	742(ra) # 80207be6 <eunlock>
    eput(ep);
    80205908:	854a                	mv	a0,s2
    8020590a:	00002097          	auipc	ra,0x2
    8020590e:	32a080e7          	jalr	810(ra) # 80207c34 <eput>
    return -1;
    80205912:	557d                	li	a0,-1
    80205914:	7912                	ld	s2,288(sp)
    80205916:	69f2                	ld	s3,280(sp)
    80205918:	bf49                	j	802058aa <sys_open+0xc6>
    etrunc(ep);
    8020591a:	854a                	mv	a0,s2
    8020591c:	00002097          	auipc	ra,0x2
    80205920:	22a080e7          	jalr	554(ra) # 80207b46 <etrunc>
    80205924:	b789                	j	80205866 <sys_open+0x82>
    return -1;
    80205926:	557d                	li	a0,-1
    80205928:	b749                	j	802058aa <sys_open+0xc6>
      return -1;
    8020592a:	557d                	li	a0,-1
    8020592c:	7912                	ld	s2,288(sp)
    8020592e:	bfb5                	j	802058aa <sys_open+0xc6>
      return -1;
    80205930:	557d                	li	a0,-1
    80205932:	7912                	ld	s2,288(sp)
    80205934:	bf9d                	j	802058aa <sys_open+0xc6>

0000000080205936 <sys_mkdir>:
{
    80205936:	7169                	addi	sp,sp,-304
    80205938:	f606                	sd	ra,296(sp)
    8020593a:	f222                	sd	s0,288(sp)
    8020593c:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    8020593e:	10400613          	li	a2,260
    80205942:	ed840593          	addi	a1,s0,-296
    80205946:	4501                	li	a0,0
    80205948:	ffffe097          	auipc	ra,0xffffe
    8020594c:	cea080e7          	jalr	-790(ra) # 80203632 <argstr>
    return -1;
    80205950:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80205952:	02054863          	bltz	a0,80205982 <sys_mkdir+0x4c>
    80205956:	ee26                	sd	s1,280(sp)
    80205958:	4601                	li	a2,0
    8020595a:	4585                	li	a1,1
    8020595c:	ed840513          	addi	a0,s0,-296
    80205960:	00000097          	auipc	ra,0x0
    80205964:	dba080e7          	jalr	-582(ra) # 8020571a <create>
    80205968:	84aa                	mv	s1,a0
    8020596a:	c10d                	beqz	a0,8020598c <sys_mkdir+0x56>
  eunlock(ep);
    8020596c:	00002097          	auipc	ra,0x2
    80205970:	27a080e7          	jalr	634(ra) # 80207be6 <eunlock>
  eput(ep);
    80205974:	8526                	mv	a0,s1
    80205976:	00002097          	auipc	ra,0x2
    8020597a:	2be080e7          	jalr	702(ra) # 80207c34 <eput>
  return 0;
    8020597e:	4781                	li	a5,0
    80205980:	64f2                	ld	s1,280(sp)
}
    80205982:	853e                	mv	a0,a5
    80205984:	70b2                	ld	ra,296(sp)
    80205986:	7412                	ld	s0,288(sp)
    80205988:	6155                	addi	sp,sp,304
    8020598a:	8082                	ret
    return -1;
    8020598c:	57fd                	li	a5,-1
    8020598e:	64f2                	ld	s1,280(sp)
    80205990:	bfcd                	j	80205982 <sys_mkdir+0x4c>

0000000080205992 <sys_chdir>:
{
    80205992:	7169                	addi	sp,sp,-304
    80205994:	f606                	sd	ra,296(sp)
    80205996:	f222                	sd	s0,288(sp)
    80205998:	ea4a                	sd	s2,272(sp)
    8020599a:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    8020599c:	ffffc097          	auipc	ra,0xffffc
    802059a0:	394080e7          	jalr	916(ra) # 80201d30 <myproc>
    802059a4:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    802059a6:	10400613          	li	a2,260
    802059aa:	ed840593          	addi	a1,s0,-296
    802059ae:	4501                	li	a0,0
    802059b0:	ffffe097          	auipc	ra,0xffffe
    802059b4:	c82080e7          	jalr	-894(ra) # 80203632 <argstr>
    return -1;
    802059b8:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    802059ba:	04054263          	bltz	a0,802059fe <sys_chdir+0x6c>
    802059be:	ee26                	sd	s1,280(sp)
    802059c0:	ed840513          	addi	a0,s0,-296
    802059c4:	00003097          	auipc	ra,0x3
    802059c8:	a12080e7          	jalr	-1518(ra) # 802083d6 <ename>
    802059cc:	84aa                	mv	s1,a0
    802059ce:	c939                	beqz	a0,80205a24 <sys_chdir+0x92>
  elock(ep);
    802059d0:	00002097          	auipc	ra,0x2
    802059d4:	1e0080e7          	jalr	480(ra) # 80207bb0 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    802059d8:	1004c783          	lbu	a5,256(s1)
    802059dc:	8bc1                	andi	a5,a5,16
    802059de:	c795                	beqz	a5,80205a0a <sys_chdir+0x78>
  eunlock(ep);
    802059e0:	8526                	mv	a0,s1
    802059e2:	00002097          	auipc	ra,0x2
    802059e6:	204080e7          	jalr	516(ra) # 80207be6 <eunlock>
  eput(p->cwd);
    802059ea:	15893503          	ld	a0,344(s2)
    802059ee:	00002097          	auipc	ra,0x2
    802059f2:	246080e7          	jalr	582(ra) # 80207c34 <eput>
  p->cwd = ep;
    802059f6:	14993c23          	sd	s1,344(s2)
  return 0;
    802059fa:	4781                	li	a5,0
    802059fc:	64f2                	ld	s1,280(sp)
}
    802059fe:	853e                	mv	a0,a5
    80205a00:	70b2                	ld	ra,296(sp)
    80205a02:	7412                	ld	s0,288(sp)
    80205a04:	6952                	ld	s2,272(sp)
    80205a06:	6155                	addi	sp,sp,304
    80205a08:	8082                	ret
    eunlock(ep);
    80205a0a:	8526                	mv	a0,s1
    80205a0c:	00002097          	auipc	ra,0x2
    80205a10:	1da080e7          	jalr	474(ra) # 80207be6 <eunlock>
    eput(ep);
    80205a14:	8526                	mv	a0,s1
    80205a16:	00002097          	auipc	ra,0x2
    80205a1a:	21e080e7          	jalr	542(ra) # 80207c34 <eput>
    return -1;
    80205a1e:	57fd                	li	a5,-1
    80205a20:	64f2                	ld	s1,280(sp)
    80205a22:	bff1                	j	802059fe <sys_chdir+0x6c>
    return -1;
    80205a24:	57fd                	li	a5,-1
    80205a26:	64f2                	ld	s1,280(sp)
    80205a28:	bfd9                	j	802059fe <sys_chdir+0x6c>

0000000080205a2a <sys_pipe>:
{
    80205a2a:	7139                	addi	sp,sp,-64
    80205a2c:	fc06                	sd	ra,56(sp)
    80205a2e:	f822                	sd	s0,48(sp)
    80205a30:	f426                	sd	s1,40(sp)
    80205a32:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80205a34:	ffffc097          	auipc	ra,0xffffc
    80205a38:	2fc080e7          	jalr	764(ra) # 80201d30 <myproc>
    80205a3c:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    80205a3e:	fd840593          	addi	a1,s0,-40
    80205a42:	4501                	li	a0,0
    80205a44:	ffffe097          	auipc	ra,0xffffe
    80205a48:	bcc080e7          	jalr	-1076(ra) # 80203610 <argaddr>
    return -1;
    80205a4c:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80205a4e:	0c054e63          	bltz	a0,80205b2a <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    80205a52:	fc840593          	addi	a1,s0,-56
    80205a56:	fd040513          	addi	a0,s0,-48
    80205a5a:	fffff097          	auipc	ra,0xfffff
    80205a5e:	0d6080e7          	jalr	214(ra) # 80204b30 <pipealloc>
    return -1;
    80205a62:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80205a64:	0c054363          	bltz	a0,80205b2a <sys_pipe+0x100>
  fd0 = -1;
    80205a68:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80205a6c:	fd043503          	ld	a0,-48(s0)
    80205a70:	00000097          	auipc	ra,0x0
    80205a74:	8a0080e7          	jalr	-1888(ra) # 80205310 <fdalloc>
    80205a78:	fca42223          	sw	a0,-60(s0)
    80205a7c:	08054a63          	bltz	a0,80205b10 <sys_pipe+0xe6>
    80205a80:	fc843503          	ld	a0,-56(s0)
    80205a84:	00000097          	auipc	ra,0x0
    80205a88:	88c080e7          	jalr	-1908(ra) # 80205310 <fdalloc>
    80205a8c:	fca42023          	sw	a0,-64(s0)
    80205a90:	06054763          	bltz	a0,80205afe <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205a94:	4611                	li	a2,4
    80205a96:	fc440593          	addi	a1,s0,-60
    80205a9a:	fd843503          	ld	a0,-40(s0)
    80205a9e:	ffffc097          	auipc	ra,0xffffc
    80205aa2:	930080e7          	jalr	-1744(ra) # 802013ce <copyout2>
    80205aa6:	00054f63          	bltz	a0,80205ac4 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205aaa:	4611                	li	a2,4
    80205aac:	fc040593          	addi	a1,s0,-64
    80205ab0:	fd843503          	ld	a0,-40(s0)
    80205ab4:	0511                	addi	a0,a0,4
    80205ab6:	ffffc097          	auipc	ra,0xffffc
    80205aba:	918080e7          	jalr	-1768(ra) # 802013ce <copyout2>
  return 0;
    80205abe:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80205ac0:	06055563          	bgez	a0,80205b2a <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80205ac4:	fc442783          	lw	a5,-60(s0)
    80205ac8:	07e9                	addi	a5,a5,26
    80205aca:	078e                	slli	a5,a5,0x3
    80205acc:	97a6                	add	a5,a5,s1
    80205ace:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80205ad2:	fc042783          	lw	a5,-64(s0)
    80205ad6:	07e9                	addi	a5,a5,26
    80205ad8:	078e                	slli	a5,a5,0x3
    80205ada:	00f48533          	add	a0,s1,a5
    80205ade:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80205ae2:	fd043503          	ld	a0,-48(s0)
    80205ae6:	fffff097          	auipc	ra,0xfffff
    80205aea:	c78080e7          	jalr	-904(ra) # 8020475e <fileclose>
    fileclose(wf);
    80205aee:	fc843503          	ld	a0,-56(s0)
    80205af2:	fffff097          	auipc	ra,0xfffff
    80205af6:	c6c080e7          	jalr	-916(ra) # 8020475e <fileclose>
    return -1;
    80205afa:	57fd                	li	a5,-1
    80205afc:	a03d                	j	80205b2a <sys_pipe+0x100>
    if(fd0 >= 0)
    80205afe:	fc442783          	lw	a5,-60(s0)
    80205b02:	0007c763          	bltz	a5,80205b10 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80205b06:	07e9                	addi	a5,a5,26
    80205b08:	078e                	slli	a5,a5,0x3
    80205b0a:	97a6                	add	a5,a5,s1
    80205b0c:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80205b10:	fd043503          	ld	a0,-48(s0)
    80205b14:	fffff097          	auipc	ra,0xfffff
    80205b18:	c4a080e7          	jalr	-950(ra) # 8020475e <fileclose>
    fileclose(wf);
    80205b1c:	fc843503          	ld	a0,-56(s0)
    80205b20:	fffff097          	auipc	ra,0xfffff
    80205b24:	c3e080e7          	jalr	-962(ra) # 8020475e <fileclose>
    return -1;
    80205b28:	57fd                	li	a5,-1
}
    80205b2a:	853e                	mv	a0,a5
    80205b2c:	70e2                	ld	ra,56(sp)
    80205b2e:	7442                	ld	s0,48(sp)
    80205b30:	74a2                	ld	s1,40(sp)
    80205b32:	6121                	addi	sp,sp,64
    80205b34:	8082                	ret

0000000080205b36 <sys_dev>:
{
    80205b36:	7179                	addi	sp,sp,-48
    80205b38:	f406                	sd	ra,40(sp)
    80205b3a:	f022                	sd	s0,32(sp)
    80205b3c:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80205b3e:	fdc40593          	addi	a1,s0,-36
    80205b42:	4501                	li	a0,0
    80205b44:	ffffe097          	auipc	ra,0xffffe
    80205b48:	a6a080e7          	jalr	-1430(ra) # 802035ae <argint>
    80205b4c:	0a054563          	bltz	a0,80205bf6 <sys_dev+0xc0>
    80205b50:	fd840593          	addi	a1,s0,-40
    80205b54:	4505                	li	a0,1
    80205b56:	ffffe097          	auipc	ra,0xffffe
    80205b5a:	a58080e7          	jalr	-1448(ra) # 802035ae <argint>
    80205b5e:	0a054163          	bltz	a0,80205c00 <sys_dev+0xca>
    80205b62:	fd440593          	addi	a1,s0,-44
    80205b66:	4509                	li	a0,2
    80205b68:	ffffe097          	auipc	ra,0xffffe
    80205b6c:	a46080e7          	jalr	-1466(ra) # 802035ae <argint>
    80205b70:	08054a63          	bltz	a0,80205c04 <sys_dev+0xce>
  if(omode & O_CREATE){
    80205b74:	fdc42783          	lw	a5,-36(s0)
    80205b78:	2007f793          	andi	a5,a5,512
    80205b7c:	efa1                	bnez	a5,80205bd4 <sys_dev+0x9e>
  if(major < 0 || major >= NDEV)
    80205b7e:	fd842703          	lw	a4,-40(s0)
    80205b82:	47a5                	li	a5,9
    return -1;
    80205b84:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80205b86:	06e7e963          	bltu	a5,a4,80205bf8 <sys_dev+0xc2>
    80205b8a:	ec26                	sd	s1,24(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205b8c:	fffff097          	auipc	ra,0xfffff
    80205b90:	b16080e7          	jalr	-1258(ra) # 802046a2 <filealloc>
    80205b94:	84aa                	mv	s1,a0
    80205b96:	c92d                	beqz	a0,80205c08 <sys_dev+0xd2>
    80205b98:	fffff097          	auipc	ra,0xfffff
    80205b9c:	778080e7          	jalr	1912(ra) # 80205310 <fdalloc>
    80205ba0:	04054363          	bltz	a0,80205be6 <sys_dev+0xb0>
  f->type = FD_DEVICE;
    80205ba4:	478d                	li	a5,3
    80205ba6:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80205ba8:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205bac:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80205bb0:	fd842783          	lw	a5,-40(s0)
    80205bb4:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80205bb8:	fdc42783          	lw	a5,-36(s0)
    80205bbc:	0017c713          	xori	a4,a5,1
    80205bc0:	8b05                	andi	a4,a4,1
    80205bc2:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205bc6:	8b8d                	andi	a5,a5,3
    80205bc8:	00f037b3          	snez	a5,a5
    80205bcc:	00f484a3          	sb	a5,9(s1)
  return fd;
    80205bd0:	64e2                	ld	s1,24(sp)
    80205bd2:	a01d                	j	80205bf8 <sys_dev+0xc2>
    80205bd4:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80205bd6:	00005517          	auipc	a0,0x5
    80205bda:	0aa50513          	addi	a0,a0,170 # 8020ac80 <etext+0xc80>
    80205bde:	ffffa097          	auipc	ra,0xffffa
    80205be2:	566080e7          	jalr	1382(ra) # 80200144 <panic>
      fileclose(f);
    80205be6:	8526                	mv	a0,s1
    80205be8:	fffff097          	auipc	ra,0xfffff
    80205bec:	b76080e7          	jalr	-1162(ra) # 8020475e <fileclose>
    return -1;
    80205bf0:	557d                	li	a0,-1
    80205bf2:	64e2                	ld	s1,24(sp)
    80205bf4:	a011                	j	80205bf8 <sys_dev+0xc2>
    return -1;
    80205bf6:	557d                	li	a0,-1
}
    80205bf8:	70a2                	ld	ra,40(sp)
    80205bfa:	7402                	ld	s0,32(sp)
    80205bfc:	6145                	addi	sp,sp,48
    80205bfe:	8082                	ret
    return -1;
    80205c00:	557d                	li	a0,-1
    80205c02:	bfdd                	j	80205bf8 <sys_dev+0xc2>
    80205c04:	557d                	li	a0,-1
    80205c06:	bfcd                	j	80205bf8 <sys_dev+0xc2>
    return -1;
    80205c08:	557d                	li	a0,-1
    80205c0a:	64e2                	ld	s1,24(sp)
    80205c0c:	b7f5                	j	80205bf8 <sys_dev+0xc2>

0000000080205c0e <sys_readdir>:
{
    80205c0e:	1101                	addi	sp,sp,-32
    80205c10:	ec06                	sd	ra,24(sp)
    80205c12:	e822                	sd	s0,16(sp)
    80205c14:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205c16:	fe840613          	addi	a2,s0,-24
    80205c1a:	4581                	li	a1,0
    80205c1c:	4501                	li	a0,0
    80205c1e:	fffff097          	auipc	ra,0xfffff
    80205c22:	68a080e7          	jalr	1674(ra) # 802052a8 <argfd>
    return -1;
    80205c26:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205c28:	02054563          	bltz	a0,80205c52 <sys_readdir+0x44>
    80205c2c:	fe040593          	addi	a1,s0,-32
    80205c30:	4505                	li	a0,1
    80205c32:	ffffe097          	auipc	ra,0xffffe
    80205c36:	9de080e7          	jalr	-1570(ra) # 80203610 <argaddr>
    return -1;
    80205c3a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205c3c:	00054b63          	bltz	a0,80205c52 <sys_readdir+0x44>
  return dirnext(f, p);
    80205c40:	fe043583          	ld	a1,-32(s0)
    80205c44:	fe843503          	ld	a0,-24(s0)
    80205c48:	fffff097          	auipc	ra,0xfffff
    80205c4c:	dfc080e7          	jalr	-516(ra) # 80204a44 <dirnext>
    80205c50:	87aa                	mv	a5,a0
}
    80205c52:	853e                	mv	a0,a5
    80205c54:	60e2                	ld	ra,24(sp)
    80205c56:	6442                	ld	s0,16(sp)
    80205c58:	6105                	addi	sp,sp,32
    80205c5a:	8082                	ret

0000000080205c5c <sys_getdents64>:
{
    80205c5c:	cf010113          	addi	sp,sp,-784
    80205c60:	30113423          	sd	ra,776(sp)
    80205c64:	30813023          	sd	s0,768(sp)
    80205c68:	2f413023          	sd	s4,736(sp)
    80205c6c:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205c6e:	f8840613          	addi	a2,s0,-120
    80205c72:	4581                	li	a1,0
    80205c74:	4501                	li	a0,0
    80205c76:	fffff097          	auipc	ra,0xfffff
    80205c7a:	632080e7          	jalr	1586(ra) # 802052a8 <argfd>
    return -1;
    80205c7e:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205c80:	1c054363          	bltz	a0,80205e46 <sys_getdents64+0x1ea>
    80205c84:	f8040593          	addi	a1,s0,-128
    80205c88:	4505                	li	a0,1
    80205c8a:	ffffe097          	auipc	ra,0xffffe
    80205c8e:	986080e7          	jalr	-1658(ra) # 80203610 <argaddr>
    80205c92:	1a054a63          	bltz	a0,80205e46 <sys_getdents64+0x1ea>
    80205c96:	f7c40593          	addi	a1,s0,-132
    80205c9a:	4509                	li	a0,2
    80205c9c:	ffffe097          	auipc	ra,0xffffe
    80205ca0:	912080e7          	jalr	-1774(ra) # 802035ae <argint>
    80205ca4:	1a054b63          	bltz	a0,80205e5a <sys_getdents64+0x1fe>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205ca8:	f7c42783          	lw	a5,-132(s0)
    80205cac:	1af05963          	blez	a5,80205e5e <sys_getdents64+0x202>
    80205cb0:	2e913c23          	sd	s1,760(sp)
    80205cb4:	f8843483          	ld	s1,-120(s0)
    80205cb8:	0084c783          	lbu	a5,8(s1)
    80205cbc:	1a078363          	beqz	a5,80205e62 <sys_getdents64+0x206>
    80205cc0:	6c88                	ld	a0,24(s1)
    80205cc2:	10054783          	lbu	a5,256(a0)
    80205cc6:	8bc1                	andi	a5,a5,16
    80205cc8:	1a078063          	beqz	a5,80205e68 <sys_getdents64+0x20c>
    80205ccc:	2f213823          	sd	s2,752(sp)
    80205cd0:	2f313423          	sd	s3,744(sp)
    80205cd4:	2d513c23          	sd	s5,728(sp)
    80205cd8:	2d613823          	sd	s6,720(sp)
    80205cdc:	2d713423          	sd	s7,712(sp)
    80205ce0:	2d813023          	sd	s8,704(sp)
    80205ce4:	2b913c23          	sd	s9,696(sp)
    80205ce8:	2ba13823          	sd	s10,688(sp)
    80205cec:	2bb13423          	sd	s11,680(sp)
  elock(f->ep);
    80205cf0:	00002097          	auipc	ra,0x2
    80205cf4:	ec0080e7          	jalr	-320(ra) # 80207bb0 <elock>
  int used = 0;
    80205cf8:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    80205cfa:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205cfe:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    80205d02:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    80205d04:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205d08:	4c21                	li	s8,8
    80205d0a:	4c91                	li	s9,4
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205d0c:	d0b40b93          	addi	s7,s0,-757
    80205d10:	a865                	j	80205dc8 <sys_getdents64+0x16c>
      f->off += count * 32;
    80205d12:	cf442783          	lw	a5,-780(s0)
    80205d16:	0057979b          	slliw	a5,a5,0x5
    80205d1a:	5098                	lw	a4,32(s1)
    80205d1c:	9fb9                	addw	a5,a5,a4
    80205d1e:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205d20:	86ce                	mv	a3,s3
    80205d22:	5090                	lw	a2,32(s1)
    80205d24:	85ca                	mv	a1,s2
    80205d26:	6c88                	ld	a0,24(s1)
    80205d28:	00002097          	auipc	ra,0x2
    80205d2c:	076080e7          	jalr	118(ra) # 80207d9e <enext>
    80205d30:	d16d                	beqz	a0,80205d12 <sys_getdents64+0xb6>
    if(ret == -1)
    80205d32:	0f650163          	beq	a0,s6,80205e14 <sys_getdents64+0x1b8>
    int namelen = strlen(de.filename);
    80205d36:	854a                	mv	a0,s2
    80205d38:	ffffb097          	auipc	ra,0xffffb
    80205d3c:	bce080e7          	jalr	-1074(ra) # 80200906 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    80205d40:	01b50d1b          	addiw	s10,a0,27
    80205d44:	ff8d7d13          	andi	s10,s10,-8
    80205d48:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    80205d4c:	01aa0d3b          	addw	s10,s4,s10
    80205d50:	f7c42783          	lw	a5,-132(s0)
    80205d54:	0da7c063          	blt	a5,s10,80205e14 <sys_getdents64+0x1b8>
    memset(&out, 0, sizeof(out));
    80205d58:	11800613          	li	a2,280
    80205d5c:	4581                	li	a1,0
    80205d5e:	8556                	mv	a0,s5
    80205d60:	ffffb097          	auipc	ra,0xffffb
    80205d64:	a2a080e7          	jalr	-1494(ra) # 8020078a <memset>
    out.d_ino = f->off / 32 + 1;
    80205d68:	5098                	lw	a4,32(s1)
    80205d6a:	0057579b          	srliw	a5,a4,0x5
    80205d6e:	2785                	addiw	a5,a5,1
    80205d70:	1782                	slli	a5,a5,0x20
    80205d72:	9381                	srli	a5,a5,0x20
    80205d74:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    80205d78:	cf442783          	lw	a5,-780(s0)
    80205d7c:	0057979b          	slliw	a5,a5,0x5
    80205d80:	9fb9                	addw	a5,a5,a4
    80205d82:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    80205d84:	1782                	slli	a5,a5,0x20
    80205d86:	9381                	srli	a5,a5,0x20
    80205d88:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    80205d8c:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    80205d90:	f1044783          	lbu	a5,-240(s0)
    80205d94:	8bc1                	andi	a5,a5,16
    80205d96:	8762                	mv	a4,s8
    80205d98:	c391                	beqz	a5,80205d9c <sys_getdents64+0x140>
    80205d9a:	8766                	mv	a4,s9
    80205d9c:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    80205da0:	10000613          	li	a2,256
    80205da4:	85ca                	mv	a1,s2
    80205da6:	855e                	mv	a0,s7
    80205da8:	ffffb097          	auipc	ra,0xffffb
    80205dac:	b2c080e7          	jalr	-1236(ra) # 802008d4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    80205db0:	866e                	mv	a2,s11
    80205db2:	85d6                	mv	a1,s5
    80205db4:	f8043503          	ld	a0,-128(s0)
    80205db8:	9552                	add	a0,a0,s4
    80205dba:	ffffb097          	auipc	ra,0xffffb
    80205dbe:	614080e7          	jalr	1556(ra) # 802013ce <copyout2>
    80205dc2:	00054e63          	bltz	a0,80205dde <sys_getdents64+0x182>
    used += reclen;
    80205dc6:	8a6a                	mv	s4,s10
    int count = 0;
    80205dc8:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    80205dcc:	16800613          	li	a2,360
    80205dd0:	4581                	li	a1,0
    80205dd2:	854a                	mv	a0,s2
    80205dd4:	ffffb097          	auipc	ra,0xffffb
    80205dd8:	9b6080e7          	jalr	-1610(ra) # 8020078a <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    80205ddc:	b791                	j	80205d20 <sys_getdents64+0xc4>
      eunlock(f->ep);
    80205dde:	6c88                	ld	a0,24(s1)
    80205de0:	00002097          	auipc	ra,0x2
    80205de4:	e06080e7          	jalr	-506(ra) # 80207be6 <eunlock>
      return -1;
    80205de8:	5a7d                	li	s4,-1
    80205dea:	2f813483          	ld	s1,760(sp)
    80205dee:	2f013903          	ld	s2,752(sp)
    80205df2:	2e813983          	ld	s3,744(sp)
    80205df6:	2d813a83          	ld	s5,728(sp)
    80205dfa:	2d013b03          	ld	s6,720(sp)
    80205dfe:	2c813b83          	ld	s7,712(sp)
    80205e02:	2c013c03          	ld	s8,704(sp)
    80205e06:	2b813c83          	ld	s9,696(sp)
    80205e0a:	2b013d03          	ld	s10,688(sp)
    80205e0e:	2a813d83          	ld	s11,680(sp)
    80205e12:	a815                	j	80205e46 <sys_getdents64+0x1ea>
  eunlock(f->ep);
    80205e14:	6c88                	ld	a0,24(s1)
    80205e16:	00002097          	auipc	ra,0x2
    80205e1a:	dd0080e7          	jalr	-560(ra) # 80207be6 <eunlock>
  return used;
    80205e1e:	2f813483          	ld	s1,760(sp)
    80205e22:	2f013903          	ld	s2,752(sp)
    80205e26:	2e813983          	ld	s3,744(sp)
    80205e2a:	2d813a83          	ld	s5,728(sp)
    80205e2e:	2d013b03          	ld	s6,720(sp)
    80205e32:	2c813b83          	ld	s7,712(sp)
    80205e36:	2c013c03          	ld	s8,704(sp)
    80205e3a:	2b813c83          	ld	s9,696(sp)
    80205e3e:	2b013d03          	ld	s10,688(sp)
    80205e42:	2a813d83          	ld	s11,680(sp)
}
    80205e46:	8552                	mv	a0,s4
    80205e48:	30813083          	ld	ra,776(sp)
    80205e4c:	30013403          	ld	s0,768(sp)
    80205e50:	2e013a03          	ld	s4,736(sp)
    80205e54:	31010113          	addi	sp,sp,784
    80205e58:	8082                	ret
    return -1;
    80205e5a:	5a7d                	li	s4,-1
    80205e5c:	b7ed                	j	80205e46 <sys_getdents64+0x1ea>
    return -1;
    80205e5e:	5a7d                	li	s4,-1
    80205e60:	b7dd                	j	80205e46 <sys_getdents64+0x1ea>
    80205e62:	2f813483          	ld	s1,760(sp)
    80205e66:	b7c5                	j	80205e46 <sys_getdents64+0x1ea>
    80205e68:	2f813483          	ld	s1,760(sp)
    80205e6c:	bfe9                	j	80205e46 <sys_getdents64+0x1ea>

0000000080205e6e <sys_getcwd>:
sys_getcwd(void) {
    80205e6e:	714d                	addi	sp,sp,-336
    80205e70:	e686                	sd	ra,328(sp)
    80205e72:	e2a2                	sd	s0,320(sp)
    80205e74:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205e76:	fb840593          	addi	a1,s0,-72
    80205e7a:	4501                	li	a0,0
    80205e7c:	ffffd097          	auipc	ra,0xffffd
    80205e80:	794080e7          	jalr	1940(ra) # 80203610 <argaddr>
    return 0;
    80205e84:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205e86:	0c054063          	bltz	a0,80205f46 <sys_getcwd+0xd8>
    80205e8a:	fb440593          	addi	a1,s0,-76
    80205e8e:	4505                	li	a0,1
    80205e90:	ffffd097          	auipc	ra,0xffffd
    80205e94:	71e080e7          	jalr	1822(ra) # 802035ae <argint>
    return 0;
    80205e98:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205e9a:	0a054663          	bltz	a0,80205f46 <sys_getcwd+0xd8>
    80205e9e:	fe26                	sd	s1,312(sp)
    80205ea0:	f64e                	sd	s3,296(sp)
    80205ea2:	f252                	sd	s4,288(sp)
    80205ea4:	ee56                	sd	s5,280(sp)
  struct dirent* de = myproc()->cwd;
    80205ea6:	ffffc097          	auipc	ra,0xffffc
    80205eaa:	e8a080e7          	jalr	-374(ra) # 80201d30 <myproc>
    80205eae:	15853483          	ld	s1,344(a0)
  *s = '\0';
    80205eb2:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205eb6:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80205eba:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205ebe:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205ec2:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205ec6:	c3a1                	beqz	a5,80205f06 <sys_getcwd+0x98>
    80205ec8:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80205eca:	8526                	mv	a0,s1
    80205ecc:	ffffb097          	auipc	ra,0xffffb
    80205ed0:	a3a080e7          	jalr	-1478(ra) # 80200906 <strlen>
      s -= len;
    80205ed4:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205ed8:	09496f63          	bltu	s2,s4,80205f76 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205edc:	0005061b          	sext.w	a2,a0
    80205ee0:	85a6                	mv	a1,s1
    80205ee2:	854a                	mv	a0,s2
    80205ee4:	ffffb097          	auipc	ra,0xffffb
    80205ee8:	902080e7          	jalr	-1790(ra) # 802007e6 <memmove>
      s--;
    80205eec:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205ef0:	0949ea63          	bltu	s3,s4,80205f84 <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80205ef4:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205ef8:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205efc:	1204b783          	ld	a5,288(s1)
    80205f00:	f7e9                	bnez	a5,80205eca <sys_getcwd+0x5c>
    80205f02:	7952                	ld	s2,304(sp)
    80205f04:	a039                	j	80205f12 <sys_getcwd+0xa4>
    *s = '/';
    80205f06:	02f00793          	li	a5,47
    80205f0a:	faf40923          	sb	a5,-78(s0)
    s--;
    80205f0e:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205f12:	854e                	mv	a0,s3
    80205f14:	ffffb097          	auipc	ra,0xffffb
    80205f18:	9f2080e7          	jalr	-1550(ra) # 80200906 <strlen>
    80205f1c:	0015061b          	addiw	a2,a0,1
    80205f20:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205f24:	8626                	mv	a2,s1
    80205f26:	85ce                	mv	a1,s3
    80205f28:	eb040513          	addi	a0,s0,-336
    80205f2c:	ffffb097          	auipc	ra,0xffffb
    80205f30:	8ba080e7          	jalr	-1862(ra) # 802007e6 <memmove>
  if (actual_len > size) {
    80205f34:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205f38:	4781                	li	a5,0
  if (actual_len > size) {
    80205f3a:	00975b63          	bge	a4,s1,80205f50 <sys_getcwd+0xe2>
    80205f3e:	74f2                	ld	s1,312(sp)
    80205f40:	79b2                	ld	s3,296(sp)
    80205f42:	7a12                	ld	s4,288(sp)
    80205f44:	6af2                	ld	s5,280(sp)
}
    80205f46:	853e                	mv	a0,a5
    80205f48:	60b6                	ld	ra,328(sp)
    80205f4a:	6416                	ld	s0,320(sp)
    80205f4c:	6171                	addi	sp,sp,336
    80205f4e:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80205f50:	8626                	mv	a2,s1
    80205f52:	eb040593          	addi	a1,s0,-336
    80205f56:	fb843503          	ld	a0,-72(s0)
    80205f5a:	ffffb097          	auipc	ra,0xffffb
    80205f5e:	474080e7          	jalr	1140(ra) # 802013ce <copyout2>
    return 0;
    80205f62:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80205f64:	02054763          	bltz	a0,80205f92 <sys_getcwd+0x124>
  return addr;
    80205f68:	fb843783          	ld	a5,-72(s0)
    80205f6c:	74f2                	ld	s1,312(sp)
    80205f6e:	79b2                	ld	s3,296(sp)
    80205f70:	7a12                	ld	s4,288(sp)
    80205f72:	6af2                	ld	s5,280(sp)
    80205f74:	bfc9                	j	80205f46 <sys_getcwd+0xd8>
        return 0;
    80205f76:	4781                	li	a5,0
    80205f78:	74f2                	ld	s1,312(sp)
    80205f7a:	7952                	ld	s2,304(sp)
    80205f7c:	79b2                	ld	s3,296(sp)
    80205f7e:	7a12                	ld	s4,288(sp)
    80205f80:	6af2                	ld	s5,280(sp)
    80205f82:	b7d1                	j	80205f46 <sys_getcwd+0xd8>
        return 0;
    80205f84:	4781                	li	a5,0
    80205f86:	74f2                	ld	s1,312(sp)
    80205f88:	7952                	ld	s2,304(sp)
    80205f8a:	79b2                	ld	s3,296(sp)
    80205f8c:	7a12                	ld	s4,288(sp)
    80205f8e:	6af2                	ld	s5,280(sp)
    80205f90:	bf5d                	j	80205f46 <sys_getcwd+0xd8>
    80205f92:	74f2                	ld	s1,312(sp)
    80205f94:	79b2                	ld	s3,296(sp)
    80205f96:	7a12                	ld	s4,288(sp)
    80205f98:	6af2                	ld	s5,280(sp)
    80205f9a:	b775                	j	80205f46 <sys_getcwd+0xd8>

0000000080205f9c <sys_remove>:
{
    80205f9c:	7169                	addi	sp,sp,-304
    80205f9e:	f606                	sd	ra,296(sp)
    80205fa0:	f222                	sd	s0,288(sp)
    80205fa2:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205fa4:	10400613          	li	a2,260
    80205fa8:	ed840593          	addi	a1,s0,-296
    80205fac:	4501                	li	a0,0
    80205fae:	ffffd097          	auipc	ra,0xffffd
    80205fb2:	684080e7          	jalr	1668(ra) # 80203632 <argstr>
    80205fb6:	0ea05463          	blez	a0,8020609e <sys_remove+0x102>
  char *s = path + len - 1;
    80205fba:	157d                	addi	a0,a0,-1
    80205fbc:	ed840713          	addi	a4,s0,-296
    80205fc0:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205fc4:	02f00693          	li	a3,47
    80205fc8:	863a                	mv	a2,a4
    80205fca:	08e7e163          	bltu	a5,a4,8020604c <sys_remove+0xb0>
    80205fce:	0007c703          	lbu	a4,0(a5)
    80205fd2:	06d71f63          	bne	a4,a3,80206050 <sys_remove+0xb4>
    s--;
    80205fd6:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205fd8:	fec7fbe3          	bgeu	a5,a2,80205fce <sys_remove+0x32>
    80205fdc:	ee26                	sd	s1,280(sp)
  if((ep = ename(path)) == NULL){
    80205fde:	ed840513          	addi	a0,s0,-296
    80205fe2:	00002097          	auipc	ra,0x2
    80205fe6:	3f4080e7          	jalr	1012(ra) # 802083d6 <ename>
    80205fea:	84aa                	mv	s1,a0
    80205fec:	cd5d                	beqz	a0,802060aa <sys_remove+0x10e>
  elock(ep);
    80205fee:	00002097          	auipc	ra,0x2
    80205ff2:	bc2080e7          	jalr	-1086(ra) # 80207bb0 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205ff6:	1004c783          	lbu	a5,256(s1)
    80205ffa:	8bc1                	andi	a5,a5,16
    80205ffc:	c799                	beqz	a5,8020600a <sys_remove+0x6e>
    80205ffe:	8526                	mv	a0,s1
    80206000:	fffff097          	auipc	ra,0xfffff
    80206004:	352080e7          	jalr	850(ra) # 80205352 <isdirempty>
    80206008:	cd35                	beqz	a0,80206084 <sys_remove+0xe8>
  elock(ep->parent);      // Will this lead to deadlock?
    8020600a:	1204b503          	ld	a0,288(s1)
    8020600e:	00002097          	auipc	ra,0x2
    80206012:	ba2080e7          	jalr	-1118(ra) # 80207bb0 <elock>
  eremove(ep);
    80206016:	8526                	mv	a0,s1
    80206018:	00002097          	auipc	ra,0x2
    8020601c:	a64080e7          	jalr	-1436(ra) # 80207a7c <eremove>
  eunlock(ep->parent);
    80206020:	1204b503          	ld	a0,288(s1)
    80206024:	00002097          	auipc	ra,0x2
    80206028:	bc2080e7          	jalr	-1086(ra) # 80207be6 <eunlock>
  eunlock(ep);
    8020602c:	8526                	mv	a0,s1
    8020602e:	00002097          	auipc	ra,0x2
    80206032:	bb8080e7          	jalr	-1096(ra) # 80207be6 <eunlock>
  eput(ep);
    80206036:	8526                	mv	a0,s1
    80206038:	00002097          	auipc	ra,0x2
    8020603c:	bfc080e7          	jalr	-1028(ra) # 80207c34 <eput>
  return 0;
    80206040:	4501                	li	a0,0
    80206042:	64f2                	ld	s1,280(sp)
}
    80206044:	70b2                	ld	ra,296(sp)
    80206046:	7412                	ld	s0,288(sp)
    80206048:	6155                	addi	sp,sp,304
    8020604a:	8082                	ret
    8020604c:	ee26                	sd	s1,280(sp)
    8020604e:	bf41                	j	80205fde <sys_remove+0x42>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80206050:	ed840713          	addi	a4,s0,-296
    80206054:	02e7e663          	bltu	a5,a4,80206080 <sys_remove+0xe4>
    80206058:	0007c683          	lbu	a3,0(a5)
    8020605c:	02e00713          	li	a4,46
    80206060:	00e68463          	beq	a3,a4,80206068 <sys_remove+0xcc>
    80206064:	ee26                	sd	s1,280(sp)
    80206066:	bfa5                	j	80205fde <sys_remove+0x42>
    80206068:	ed840713          	addi	a4,s0,-296
    8020606c:	02e78b63          	beq	a5,a4,802060a2 <sys_remove+0x106>
    80206070:	fff7c703          	lbu	a4,-1(a5)
    80206074:	02f00793          	li	a5,47
    80206078:	02f70763          	beq	a4,a5,802060a6 <sys_remove+0x10a>
    8020607c:	ee26                	sd	s1,280(sp)
    8020607e:	b785                	j	80205fde <sys_remove+0x42>
    80206080:	ee26                	sd	s1,280(sp)
    80206082:	bfb1                	j	80205fde <sys_remove+0x42>
      eunlock(ep);
    80206084:	8526                	mv	a0,s1
    80206086:	00002097          	auipc	ra,0x2
    8020608a:	b60080e7          	jalr	-1184(ra) # 80207be6 <eunlock>
      eput(ep);
    8020608e:	8526                	mv	a0,s1
    80206090:	00002097          	auipc	ra,0x2
    80206094:	ba4080e7          	jalr	-1116(ra) # 80207c34 <eput>
      return -1;
    80206098:	557d                	li	a0,-1
    8020609a:	64f2                	ld	s1,280(sp)
    8020609c:	b765                	j	80206044 <sys_remove+0xa8>
    return -1;
    8020609e:	557d                	li	a0,-1
    802060a0:	b755                	j	80206044 <sys_remove+0xa8>
    return -1;
    802060a2:	557d                	li	a0,-1
    802060a4:	b745                	j	80206044 <sys_remove+0xa8>
    802060a6:	557d                	li	a0,-1
    802060a8:	bf71                	j	80206044 <sys_remove+0xa8>
    return -1;
    802060aa:	557d                	li	a0,-1
    802060ac:	64f2                	ld	s1,280(sp)
    802060ae:	bf59                	j	80206044 <sys_remove+0xa8>

00000000802060b0 <sys_rename>:
{
    802060b0:	db010113          	addi	sp,sp,-592
    802060b4:	24113423          	sd	ra,584(sp)
    802060b8:	24813023          	sd	s0,576(sp)
    802060bc:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802060be:	10400613          	li	a2,260
    802060c2:	ec840593          	addi	a1,s0,-312
    802060c6:	4501                	li	a0,0
    802060c8:	ffffd097          	auipc	ra,0xffffd
    802060cc:	56a080e7          	jalr	1386(ra) # 80203632 <argstr>
      return -1;
    802060d0:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802060d2:	10054163          	bltz	a0,802061d4 <sys_rename+0x124>
    802060d6:	10400613          	li	a2,260
    802060da:	dc040593          	addi	a1,s0,-576
    802060de:	4505                	li	a0,1
    802060e0:	ffffd097          	auipc	ra,0xffffd
    802060e4:	552080e7          	jalr	1362(ra) # 80203632 <argstr>
      return -1;
    802060e8:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    802060ea:	0e054563          	bltz	a0,802061d4 <sys_rename+0x124>
    802060ee:	22913c23          	sd	s1,568(sp)
    802060f2:	23213823          	sd	s2,560(sp)
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    802060f6:	ec840513          	addi	a0,s0,-312
    802060fa:	00002097          	auipc	ra,0x2
    802060fe:	2dc080e7          	jalr	732(ra) # 802083d6 <ename>
    80206102:	84aa                	mv	s1,a0
    80206104:	1e050563          	beqz	a0,802062ee <sys_rename+0x23e>
    80206108:	ec840593          	addi	a1,s0,-312
    8020610c:	dc040513          	addi	a0,s0,-576
    80206110:	00002097          	auipc	ra,0x2
    80206114:	2e4080e7          	jalr	740(ra) # 802083f4 <enameparent>
    80206118:	892a                	mv	s2,a0
    8020611a:	c949                	beqz	a0,802061ac <sys_rename+0xfc>
    8020611c:	23313423          	sd	s3,552(sp)
      || (name = formatname(old)) == NULL) {
    80206120:	ec840513          	addi	a0,s0,-312
    80206124:	00001097          	auipc	ra,0x1
    80206128:	394080e7          	jalr	916(ra) # 802074b8 <formatname>
    8020612c:	89aa                	mv	s3,a0
    8020612e:	1a050a63          	beqz	a0,802062e2 <sys_rename+0x232>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80206132:	1b248b63          	beq	s1,s2,802062e8 <sys_rename+0x238>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80206136:	87ca                	mv	a5,s2
    80206138:	1207b783          	ld	a5,288(a5)
    8020613c:	c791                	beqz	a5,80206148 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    8020613e:	fef49de3          	bne	s1,a5,80206138 <sys_rename+0x88>
    80206142:	22813983          	ld	s3,552(sp)
    80206146:	a09d                	j	802061ac <sys_rename+0xfc>
    80206148:	23413023          	sd	s4,544(sp)
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    8020614c:	8526                	mv	a0,s1
    8020614e:	00002097          	auipc	ra,0x2
    80206152:	a62080e7          	jalr	-1438(ra) # 80207bb0 <elock>
  elock(pdst);
    80206156:	854a                	mv	a0,s2
    80206158:	00002097          	auipc	ra,0x2
    8020615c:	a58080e7          	jalr	-1448(ra) # 80207bb0 <elock>
  dst = dirlookup(pdst, name, &off);
    80206160:	dbc40613          	addi	a2,s0,-580
    80206164:	85ce                	mv	a1,s3
    80206166:	854a                	mv	a0,s2
    80206168:	00002097          	auipc	ra,0x2
    8020616c:	e10080e7          	jalr	-496(ra) # 80207f78 <dirlookup>
    80206170:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80206172:	c15d                	beqz	a0,80206218 <sys_rename+0x168>
    eunlock(pdst);
    80206174:	854a                	mv	a0,s2
    80206176:	00002097          	auipc	ra,0x2
    8020617a:	a70080e7          	jalr	-1424(ra) # 80207be6 <eunlock>
    if (src == dst) {
    8020617e:	01448963          	beq	s1,s4,80206190 <sys_rename+0xe0>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80206182:	1004c783          	lbu	a5,256(s1)
    80206186:	100a4703          	lbu	a4,256(s4)
    8020618a:	8ff9                	and	a5,a5,a4
    8020618c:	8bc1                	andi	a5,a5,16
    8020618e:	ebb9                	bnez	a5,802061e4 <sys_rename+0x134>
    eunlock(src);
    80206190:	8526                	mv	a0,s1
    80206192:	00002097          	auipc	ra,0x2
    80206196:	a54080e7          	jalr	-1452(ra) # 80207be6 <eunlock>
    eput(dst);
    8020619a:	8552                	mv	a0,s4
    8020619c:	00002097          	auipc	ra,0x2
    802061a0:	a98080e7          	jalr	-1384(ra) # 80207c34 <eput>
    802061a4:	22813983          	ld	s3,552(sp)
    802061a8:	22013a03          	ld	s4,544(sp)
  if (pdst)
    802061ac:	00090763          	beqz	s2,802061ba <sys_rename+0x10a>
    eput(pdst);
    802061b0:	854a                	mv	a0,s2
    802061b2:	00002097          	auipc	ra,0x2
    802061b6:	a82080e7          	jalr	-1406(ra) # 80207c34 <eput>
  return -1;
    802061ba:	57fd                	li	a5,-1
  if (src)
    802061bc:	12048b63          	beqz	s1,802062f2 <sys_rename+0x242>
    eput(src);
    802061c0:	8526                	mv	a0,s1
    802061c2:	00002097          	auipc	ra,0x2
    802061c6:	a72080e7          	jalr	-1422(ra) # 80207c34 <eput>
  return -1;
    802061ca:	57fd                	li	a5,-1
    802061cc:	23813483          	ld	s1,568(sp)
    802061d0:	23013903          	ld	s2,560(sp)
}
    802061d4:	853e                	mv	a0,a5
    802061d6:	24813083          	ld	ra,584(sp)
    802061da:	24013403          	ld	s0,576(sp)
    802061de:	25010113          	addi	sp,sp,592
    802061e2:	8082                	ret
      elock(dst);
    802061e4:	8552                	mv	a0,s4
    802061e6:	00002097          	auipc	ra,0x2
    802061ea:	9ca080e7          	jalr	-1590(ra) # 80207bb0 <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    802061ee:	8552                	mv	a0,s4
    802061f0:	fffff097          	auipc	ra,0xfffff
    802061f4:	162080e7          	jalr	354(ra) # 80205352 <isdirempty>
    802061f8:	cd79                	beqz	a0,802062d6 <sys_rename+0x226>
      elock(pdst);
    802061fa:	854a                	mv	a0,s2
    802061fc:	00002097          	auipc	ra,0x2
    80206200:	9b4080e7          	jalr	-1612(ra) # 80207bb0 <elock>
    eremove(dst);
    80206204:	8552                	mv	a0,s4
    80206206:	00002097          	auipc	ra,0x2
    8020620a:	876080e7          	jalr	-1930(ra) # 80207a7c <eremove>
    eunlock(dst);
    8020620e:	8552                	mv	a0,s4
    80206210:	00002097          	auipc	ra,0x2
    80206214:	9d6080e7          	jalr	-1578(ra) # 80207be6 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80206218:	0ff00613          	li	a2,255
    8020621c:	85ce                	mv	a1,s3
    8020621e:	8526                	mv	a0,s1
    80206220:	ffffa097          	auipc	ra,0xffffa
    80206224:	5c6080e7          	jalr	1478(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    80206228:	dbc42603          	lw	a2,-580(s0)
    8020622c:	85a6                	mv	a1,s1
    8020622e:	854a                	mv	a0,s2
    80206230:	00001097          	auipc	ra,0x1
    80206234:	348080e7          	jalr	840(ra) # 80207578 <emake>
  if (src->parent != pdst) {
    80206238:	1204b783          	ld	a5,288(s1)
    8020623c:	01278d63          	beq	a5,s2,80206256 <sys_rename+0x1a6>
    eunlock(pdst);
    80206240:	854a                	mv	a0,s2
    80206242:	00002097          	auipc	ra,0x2
    80206246:	9a4080e7          	jalr	-1628(ra) # 80207be6 <eunlock>
    elock(src->parent);
    8020624a:	1204b503          	ld	a0,288(s1)
    8020624e:	00002097          	auipc	ra,0x2
    80206252:	962080e7          	jalr	-1694(ra) # 80207bb0 <elock>
  eremove(src);
    80206256:	8526                	mv	a0,s1
    80206258:	00002097          	auipc	ra,0x2
    8020625c:	824080e7          	jalr	-2012(ra) # 80207a7c <eremove>
  eunlock(src->parent);
    80206260:	1204b503          	ld	a0,288(s1)
    80206264:	00002097          	auipc	ra,0x2
    80206268:	982080e7          	jalr	-1662(ra) # 80207be6 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    8020626c:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80206270:	854a                	mv	a0,s2
    80206272:	00001097          	auipc	ra,0x1
    80206276:	6e0080e7          	jalr	1760(ra) # 80207952 <edup>
    8020627a:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    8020627e:	dbc42783          	lw	a5,-580(s0)
    80206282:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80206286:	4785                	li	a5,1
    80206288:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    8020628c:	8526                	mv	a0,s1
    8020628e:	00002097          	auipc	ra,0x2
    80206292:	958080e7          	jalr	-1704(ra) # 80207be6 <eunlock>
  eput(psrc);
    80206296:	854e                	mv	a0,s3
    80206298:	00002097          	auipc	ra,0x2
    8020629c:	99c080e7          	jalr	-1636(ra) # 80207c34 <eput>
  if (dst) {
    802062a0:	000a0763          	beqz	s4,802062ae <sys_rename+0x1fe>
    eput(dst);
    802062a4:	8552                	mv	a0,s4
    802062a6:	00002097          	auipc	ra,0x2
    802062aa:	98e080e7          	jalr	-1650(ra) # 80207c34 <eput>
  eput(pdst);
    802062ae:	854a                	mv	a0,s2
    802062b0:	00002097          	auipc	ra,0x2
    802062b4:	984080e7          	jalr	-1660(ra) # 80207c34 <eput>
  eput(src);
    802062b8:	8526                	mv	a0,s1
    802062ba:	00002097          	auipc	ra,0x2
    802062be:	97a080e7          	jalr	-1670(ra) # 80207c34 <eput>
  return 0;
    802062c2:	4781                	li	a5,0
    802062c4:	23813483          	ld	s1,568(sp)
    802062c8:	23013903          	ld	s2,560(sp)
    802062cc:	22813983          	ld	s3,552(sp)
    802062d0:	22013a03          	ld	s4,544(sp)
    802062d4:	b701                	j	802061d4 <sys_rename+0x124>
        eunlock(dst);
    802062d6:	8552                	mv	a0,s4
    802062d8:	00002097          	auipc	ra,0x2
    802062dc:	90e080e7          	jalr	-1778(ra) # 80207be6 <eunlock>
        goto fail;
    802062e0:	bd45                	j	80206190 <sys_rename+0xe0>
    802062e2:	22813983          	ld	s3,552(sp)
    802062e6:	b5d9                	j	802061ac <sys_rename+0xfc>
    802062e8:	22813983          	ld	s3,552(sp)
    802062ec:	b5c1                	j	802061ac <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    802062ee:	892a                	mv	s2,a0
  if (dst)
    802062f0:	bd75                	j	802061ac <sys_rename+0xfc>
    802062f2:	23813483          	ld	s1,568(sp)
    802062f6:	23013903          	ld	s2,560(sp)
    802062fa:	bde9                	j	802061d4 <sys_rename+0x124>

00000000802062fc <sys_shutdown>:
uint64 sys_shutdown() {
    802062fc:	1141                	addi	sp,sp,-16
    802062fe:	e422                	sd	s0,8(sp)
    80206300:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80206302:	4501                	li	a0,0
    80206304:	4581                	li	a1,0
    80206306:	4601                	li	a2,0
    80206308:	4681                	li	a3,0
    8020630a:	48a1                	li	a7,8
    8020630c:	00000073          	ecall
}
    80206310:	4501                	li	a0,0
    80206312:	6422                	ld	s0,8(sp)
    80206314:	0141                	addi	sp,sp,16
    80206316:	8082                	ret

0000000080206318 <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80206318:	14050863          	beqz	a0,80206468 <get_path+0x150>
int get_path(char *path, int fd) {
    8020631c:	dc010113          	addi	sp,sp,-576
    80206320:	22113c23          	sd	ra,568(sp)
    80206324:	22813823          	sd	s0,560(sp)
    80206328:	23213023          	sd	s2,544(sp)
    8020632c:	21313c23          	sd	s3,536(sp)
    80206330:	0480                	addi	s0,sp,576
    80206332:	89aa                	mv	s3,a0
    80206334:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    80206336:	00054783          	lbu	a5,0(a0)
    8020633a:	02f00713          	li	a4,47
    8020633e:	4501                	li	a0,0
    80206340:	10e78063          	beq	a5,a4,80206440 <get_path+0x128>
    80206344:	22913423          	sd	s1,552(sp)

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    80206348:	02e00613          	li	a2,46
    char *rel = path;
    8020634c:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    8020634e:	02e00693          	li	a3,46
    80206352:	00c79b63          	bne	a5,a2,80206368 <get_path+0x50>
    80206356:	0014c783          	lbu	a5,1(s1)
    8020635a:	00e79763          	bne	a5,a4,80206368 <get_path+0x50>
        rel += 2;
    8020635e:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    80206360:	0004c783          	lbu	a5,0(s1)
    80206364:	fed789e3          	beq	a5,a3,80206356 <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80206368:	f9c00793          	li	a5,-100
    8020636c:	0ef90563          	beq	s2,a5,80206456 <get_path+0x13e>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80206370:	0009079b          	sext.w	a5,s2
    80206374:	473d                	li	a4,15
    80206376:	0ef76b63          	bltu	a4,a5,8020646c <get_path+0x154>
        struct file *f = myproc()->ofile[fd];
    8020637a:	ffffc097          	auipc	ra,0xffffc
    8020637e:	9b6080e7          	jalr	-1610(ra) # 80201d30 <myproc>
    80206382:	0969                	addi	s2,s2,26
    80206384:	090e                	slli	s2,s2,0x3
    80206386:	954a                	add	a0,a0,s2
    80206388:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    8020638a:	c7ed                	beqz	a5,80206474 <get_path+0x15c>
    8020638c:	6f88                	ld	a0,24(a5)
    8020638e:	10054783          	lbu	a5,256(a0)
    80206392:	8bc1                	andi	a5,a5,16
    80206394:	c7e5                	beqz	a5,8020647c <get_path+0x164>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80206396:	10400613          	li	a2,260
    8020639a:	ec840593          	addi	a1,s0,-312
    8020639e:	fffff097          	auipc	ra,0xfffff
    802063a2:	fe2080e7          	jalr	-30(ra) # 80205380 <get_abspath>
    802063a6:	0c054f63          	bltz	a0,80206484 <get_path+0x16c>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    802063aa:	10400613          	li	a2,260
    802063ae:	ec840593          	addi	a1,s0,-312
    802063b2:	dc040913          	addi	s2,s0,-576
    802063b6:	854a                	mv	a0,s2
    802063b8:	ffffa097          	auipc	ra,0xffffa
    802063bc:	51c080e7          	jalr	1308(ra) # 802008d4 <safestrcpy>
    int len = strlen(final);
    802063c0:	854a                	mv	a0,s2
    802063c2:	ffffa097          	auipc	ra,0xffffa
    802063c6:	544080e7          	jalr	1348(ra) # 80200906 <strlen>
    if (len > 1) {
    802063ca:	4785                	li	a5,1
    802063cc:	08a7dc63          	bge	a5,a0,80206464 <get_path+0x14c>
        if (len + 1 >= sizeof(final)) return -1;
    802063d0:	0015079b          	addiw	a5,a0,1
    802063d4:	0007891b          	sext.w	s2,a5
    802063d8:	10300713          	li	a4,259
    802063dc:	0b276863          	bltu	a4,s2,8020648c <get_path+0x174>
        final[len++] = '/';
    802063e0:	fd050793          	addi	a5,a0,-48
    802063e4:	00878533          	add	a0,a5,s0
    802063e8:	02f00793          	li	a5,47
    802063ec:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    802063f0:	fd090793          	addi	a5,s2,-48
    802063f4:	97a2                	add	a5,a5,s0
    802063f6:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    802063fa:	8526                	mv	a0,s1
    802063fc:	ffffa097          	auipc	ra,0xffffa
    80206400:	50a080e7          	jalr	1290(ra) # 80200906 <strlen>
    80206404:	0125053b          	addw	a0,a0,s2
    80206408:	10300793          	li	a5,259
    8020640c:	08a7c463          	blt	a5,a0,80206494 <get_path+0x17c>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    80206410:	10400613          	li	a2,260
    80206414:	4126063b          	subw	a2,a2,s2
    80206418:	85a6                	mv	a1,s1
    8020641a:	dc040493          	addi	s1,s0,-576
    8020641e:	01248533          	add	a0,s1,s2
    80206422:	ffffa097          	auipc	ra,0xffffa
    80206426:	4b2080e7          	jalr	1202(ra) # 802008d4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    8020642a:	10400613          	li	a2,260
    8020642e:	85a6                	mv	a1,s1
    80206430:	854e                	mv	a0,s3
    80206432:	ffffa097          	auipc	ra,0xffffa
    80206436:	4a2080e7          	jalr	1186(ra) # 802008d4 <safestrcpy>
    return 0;
    8020643a:	4501                	li	a0,0
    8020643c:	22813483          	ld	s1,552(sp)
}
    80206440:	23813083          	ld	ra,568(sp)
    80206444:	23013403          	ld	s0,560(sp)
    80206448:	22013903          	ld	s2,544(sp)
    8020644c:	21813983          	ld	s3,536(sp)
    80206450:	24010113          	addi	sp,sp,576
    80206454:	8082                	ret
        base_de = myproc()->cwd;
    80206456:	ffffc097          	auipc	ra,0xffffc
    8020645a:	8da080e7          	jalr	-1830(ra) # 80201d30 <myproc>
    8020645e:	15853503          	ld	a0,344(a0)
    80206462:	bf15                	j	80206396 <get_path+0x7e>
    int len = strlen(final);
    80206464:	892a                	mv	s2,a0
    80206466:	bf51                	j	802063fa <get_path+0xe2>
    if (path == 0) return -1;
    80206468:	557d                	li	a0,-1
}
    8020646a:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    8020646c:	557d                	li	a0,-1
    8020646e:	22813483          	ld	s1,552(sp)
    80206472:	b7f9                	j	80206440 <get_path+0x128>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80206474:	557d                	li	a0,-1
    80206476:	22813483          	ld	s1,552(sp)
    8020647a:	b7d9                	j	80206440 <get_path+0x128>
    8020647c:	557d                	li	a0,-1
    8020647e:	22813483          	ld	s1,552(sp)
    80206482:	bf7d                	j	80206440 <get_path+0x128>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80206484:	557d                	li	a0,-1
    80206486:	22813483          	ld	s1,552(sp)
    8020648a:	bf5d                	j	80206440 <get_path+0x128>
        if (len + 1 >= sizeof(final)) return -1;
    8020648c:	557d                	li	a0,-1
    8020648e:	22813483          	ld	s1,552(sp)
    80206492:	b77d                	j	80206440 <get_path+0x128>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80206494:	557d                	li	a0,-1
    80206496:	22813483          	ld	s1,552(sp)
    8020649a:	b75d                	j	80206440 <get_path+0x128>

000000008020649c <sys_openat>:


  uint64
sys_openat(void)
{
    8020649c:	714d                	addi	sp,sp,-336
    8020649e:	e686                	sd	ra,328(sp)
    802064a0:	e2a2                	sd	s0,320(sp)
    802064a2:	fe26                	sd	s1,312(sp)
    802064a4:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    802064a6:	ec440593          	addi	a1,s0,-316
    802064aa:	4501                	li	a0,0
    802064ac:	ffffd097          	auipc	ra,0xffffd
    802064b0:	102080e7          	jalr	258(ra) # 802035ae <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    802064b4:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    802064b6:	10054163          	bltz	a0,802065b8 <sys_openat+0x11c>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    802064ba:	10400613          	li	a2,260
    802064be:	ec840593          	addi	a1,s0,-312
    802064c2:	4505                	li	a0,1
    802064c4:	ffffd097          	auipc	ra,0xffffd
    802064c8:	16e080e7          	jalr	366(ra) # 80203632 <argstr>
    if (argint(0, &dirfd) < 0 ||
    802064cc:	0e054663          	bltz	a0,802065b8 <sys_openat+0x11c>
        argint(2, &flags) < 0 ||
    802064d0:	ec040593          	addi	a1,s0,-320
    802064d4:	4509                	li	a0,2
    802064d6:	ffffd097          	auipc	ra,0xffffd
    802064da:	0d8080e7          	jalr	216(ra) # 802035ae <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    802064de:	0c054d63          	bltz	a0,802065b8 <sys_openat+0x11c>
        argint(3, &mode) < 0)
    802064e2:	ebc40593          	addi	a1,s0,-324
    802064e6:	450d                	li	a0,3
    802064e8:	ffffd097          	auipc	ra,0xffffd
    802064ec:	0c6080e7          	jalr	198(ra) # 802035ae <argint>
        argint(2, &flags) < 0 ||
    802064f0:	0c054463          	bltz	a0,802065b8 <sys_openat+0x11c>
    if (strlen(path) == 0)
    802064f4:	ec840513          	addi	a0,s0,-312
    802064f8:	ffffa097          	auipc	ra,0xffffa
    802064fc:	40e080e7          	jalr	1038(ra) # 80200906 <strlen>
    80206500:	cd45                	beqz	a0,802065b8 <sys_openat+0x11c>
        return -1;

    if (get_path(path, dirfd) < 0)
    80206502:	ec442583          	lw	a1,-316(s0)
    80206506:	ec840513          	addi	a0,s0,-312
    8020650a:	00000097          	auipc	ra,0x0
    8020650e:	e0e080e7          	jalr	-498(ra) # 80206318 <get_path>
    80206512:	12054363          	bltz	a0,80206638 <sys_openat+0x19c>
    80206516:	fa4a                	sd	s2,304(sp)
        return -1;

    if (flags & LINUX_O_CREAT) {
    80206518:	ec042783          	lw	a5,-320(s0)
    8020651c:	0407f713          	andi	a4,a5,64
    80206520:	c709                	beqz	a4,8020652a <sys_openat+0x8e>
        flags |= O_CREATE; 
    80206522:	2007e793          	ori	a5,a5,512
    80206526:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    8020652a:	ec042783          	lw	a5,-320(s0)
    8020652e:	2007f793          	andi	a5,a5,512
    80206532:	cbc9                	beqz	a5,802065c4 <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    80206534:	ebc42603          	lw	a2,-324(s0)
    80206538:	4589                	li	a1,2
    8020653a:	ec840513          	addi	a0,s0,-312
    8020653e:	fffff097          	auipc	ra,0xfffff
    80206542:	1dc080e7          	jalr	476(ra) # 8020571a <create>
    80206546:	892a                	mv	s2,a0
        if (ep == 0)
    80206548:	c975                	beqz	a0,8020663c <sys_openat+0x1a0>
    8020654a:	f64e                	sd	s3,296(sp)
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    8020654c:	ffffe097          	auipc	ra,0xffffe
    80206550:	156080e7          	jalr	342(ra) # 802046a2 <filealloc>
    80206554:	89aa                	mv	s3,a0
    80206556:	cd4d                	beqz	a0,80206610 <sys_openat+0x174>
    80206558:	fffff097          	auipc	ra,0xfffff
    8020655c:	db8080e7          	jalr	-584(ra) # 80205310 <fdalloc>
    80206560:	84aa                	mv	s1,a0
    80206562:	0a054263          	bltz	a0,80206606 <sys_openat+0x16a>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    80206566:	10094783          	lbu	a5,256(s2)
    8020656a:	8bc1                	andi	a5,a5,16
    8020656c:	e791                	bnez	a5,80206578 <sys_openat+0xdc>
    8020656e:	ec042783          	lw	a5,-320(s0)
    80206572:	4007f793          	andi	a5,a5,1024
    80206576:	ebdd                	bnez	a5,8020662c <sys_openat+0x190>
        etrunc(ep);

    f->type = FD_ENTRY;
    80206578:	4789                	li	a5,2
    8020657a:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    8020657e:	ec042783          	lw	a5,-320(s0)
    80206582:	0047f693          	andi	a3,a5,4
    80206586:	4701                	li	a4,0
    80206588:	c299                	beqz	a3,8020658e <sys_openat+0xf2>
    8020658a:	10892703          	lw	a4,264(s2)
    8020658e:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    80206592:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80206596:	0017c713          	xori	a4,a5,1
    8020659a:	8b05                	andi	a4,a4,1
    8020659c:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    802065a0:	8b8d                	andi	a5,a5,3
    802065a2:	00f037b3          	snez	a5,a5
    802065a6:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    802065aa:	854a                	mv	a0,s2
    802065ac:	00001097          	auipc	ra,0x1
    802065b0:	63a080e7          	jalr	1594(ra) # 80207be6 <eunlock>
    return fd;
    802065b4:	7952                	ld	s2,304(sp)
    802065b6:	79b2                	ld	s3,296(sp)
}
    802065b8:	8526                	mv	a0,s1
    802065ba:	60b6                	ld	ra,328(sp)
    802065bc:	6416                	ld	s0,320(sp)
    802065be:	74f2                	ld	s1,312(sp)
    802065c0:	6171                	addi	sp,sp,336
    802065c2:	8082                	ret
        if ((ep = ename(path)) == 0)
    802065c4:	ec840513          	addi	a0,s0,-312
    802065c8:	00002097          	auipc	ra,0x2
    802065cc:	e0e080e7          	jalr	-498(ra) # 802083d6 <ename>
    802065d0:	892a                	mv	s2,a0
    802065d2:	c925                	beqz	a0,80206642 <sys_openat+0x1a6>
        elock(ep);
    802065d4:	00001097          	auipc	ra,0x1
    802065d8:	5dc080e7          	jalr	1500(ra) # 80207bb0 <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    802065dc:	10094783          	lbu	a5,256(s2)
    802065e0:	8bc1                	andi	a5,a5,16
    802065e2:	d7a5                	beqz	a5,8020654a <sys_openat+0xae>
    802065e4:	ec042783          	lw	a5,-320(s0)
    802065e8:	8b8d                	andi	a5,a5,3
    802065ea:	d3a5                	beqz	a5,8020654a <sys_openat+0xae>
            eunlock(ep);
    802065ec:	854a                	mv	a0,s2
    802065ee:	00001097          	auipc	ra,0x1
    802065f2:	5f8080e7          	jalr	1528(ra) # 80207be6 <eunlock>
            eput(ep);
    802065f6:	854a                	mv	a0,s2
    802065f8:	00001097          	auipc	ra,0x1
    802065fc:	63c080e7          	jalr	1596(ra) # 80207c34 <eput>
            return -1;
    80206600:	54fd                	li	s1,-1
    80206602:	7952                	ld	s2,304(sp)
    80206604:	bf55                	j	802065b8 <sys_openat+0x11c>
        if (f) fileclose(f);
    80206606:	854e                	mv	a0,s3
    80206608:	ffffe097          	auipc	ra,0xffffe
    8020660c:	156080e7          	jalr	342(ra) # 8020475e <fileclose>
        eunlock(ep);
    80206610:	854a                	mv	a0,s2
    80206612:	00001097          	auipc	ra,0x1
    80206616:	5d4080e7          	jalr	1492(ra) # 80207be6 <eunlock>
        eput(ep);
    8020661a:	854a                	mv	a0,s2
    8020661c:	00001097          	auipc	ra,0x1
    80206620:	618080e7          	jalr	1560(ra) # 80207c34 <eput>
        return -1;
    80206624:	54fd                	li	s1,-1
    80206626:	7952                	ld	s2,304(sp)
    80206628:	79b2                	ld	s3,296(sp)
    8020662a:	b779                	j	802065b8 <sys_openat+0x11c>
        etrunc(ep);
    8020662c:	854a                	mv	a0,s2
    8020662e:	00001097          	auipc	ra,0x1
    80206632:	518080e7          	jalr	1304(ra) # 80207b46 <etrunc>
    80206636:	b789                	j	80206578 <sys_openat+0xdc>
        return -1;
    80206638:	54fd                	li	s1,-1
    8020663a:	bfbd                	j	802065b8 <sys_openat+0x11c>
            return -1;
    8020663c:	54fd                	li	s1,-1
    8020663e:	7952                	ld	s2,304(sp)
    80206640:	bfa5                	j	802065b8 <sys_openat+0x11c>
            return -1;
    80206642:	54fd                	li	s1,-1
    80206644:	7952                	ld	s2,304(sp)
    80206646:	bf8d                	j	802065b8 <sys_openat+0x11c>

0000000080206648 <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    80206648:	7169                	addi	sp,sp,-304
    8020664a:	f606                	sd	ra,296(sp)
    8020664c:	f222                	sd	s0,288(sp)
    8020664e:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206650:	fdc40593          	addi	a1,s0,-36
    80206654:	4501                	li	a0,0
    80206656:	ffffd097          	auipc	ra,0xffffd
    8020665a:	f58080e7          	jalr	-168(ra) # 802035ae <argint>
    return -1;
    8020665e:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206660:	06054a63          	bltz	a0,802066d4 <sys_mkdirat+0x8c>
    80206664:	10400613          	li	a2,260
    80206668:	ed040593          	addi	a1,s0,-304
    8020666c:	4505                	li	a0,1
    8020666e:	ffffd097          	auipc	ra,0xffffd
    80206672:	fc4080e7          	jalr	-60(ra) # 80203632 <argstr>
    return -1;
    80206676:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206678:	04054e63          	bltz	a0,802066d4 <sys_mkdirat+0x8c>
    8020667c:	fd840593          	addi	a1,s0,-40
    80206680:	4509                	li	a0,2
    80206682:	ffffd097          	auipc	ra,0xffffd
    80206686:	f2c080e7          	jalr	-212(ra) # 802035ae <argint>
    return -1;
    8020668a:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    8020668c:	04054463          	bltz	a0,802066d4 <sys_mkdirat+0x8c>
  if(get_path(path, dirfd) < 0)
    80206690:	fdc42583          	lw	a1,-36(s0)
    80206694:	ed040513          	addi	a0,s0,-304
    80206698:	00000097          	auipc	ra,0x0
    8020669c:	c80080e7          	jalr	-896(ra) # 80206318 <get_path>
    return -1;
    802066a0:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    802066a2:	02054963          	bltz	a0,802066d4 <sys_mkdirat+0x8c>
    802066a6:	ee26                	sd	s1,280(sp)
  if((ep = create(path, T_DIR, mode)) == 0)
    802066a8:	fd842603          	lw	a2,-40(s0)
    802066ac:	4585                	li	a1,1
    802066ae:	ed040513          	addi	a0,s0,-304
    802066b2:	fffff097          	auipc	ra,0xfffff
    802066b6:	068080e7          	jalr	104(ra) # 8020571a <create>
    802066ba:	84aa                	mv	s1,a0
    802066bc:	c10d                	beqz	a0,802066de <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    802066be:	00001097          	auipc	ra,0x1
    802066c2:	528080e7          	jalr	1320(ra) # 80207be6 <eunlock>
  eput(ep);
    802066c6:	8526                	mv	a0,s1
    802066c8:	00001097          	auipc	ra,0x1
    802066cc:	56c080e7          	jalr	1388(ra) # 80207c34 <eput>
  return 0;
    802066d0:	4781                	li	a5,0
    802066d2:	64f2                	ld	s1,280(sp)
}
    802066d4:	853e                	mv	a0,a5
    802066d6:	70b2                	ld	ra,296(sp)
    802066d8:	7412                	ld	s0,288(sp)
    802066da:	6155                	addi	sp,sp,304
    802066dc:	8082                	ret
    return -1;
    802066de:	57fd                	li	a5,-1
    802066e0:	64f2                	ld	s1,280(sp)
    802066e2:	bfcd                	j	802066d4 <sys_mkdirat+0x8c>

00000000802066e4 <sys_unlinkat>:

uint64
sys_unlinkat(void)
{
    802066e4:	7169                	addi	sp,sp,-304
    802066e6:	f606                	sd	ra,296(sp)
    802066e8:	f222                	sd	s0,288(sp)
    802066ea:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802066ec:	fdc40593          	addi	a1,s0,-36
    802066f0:	4501                	li	a0,0
    802066f2:	ffffd097          	auipc	ra,0xffffd
    802066f6:	ebc080e7          	jalr	-324(ra) # 802035ae <argint>
    return -1;
    802066fa:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802066fc:	02054d63          	bltz	a0,80206736 <sys_unlinkat+0x52>
    80206700:	10400613          	li	a2,260
    80206704:	ed040593          	addi	a1,s0,-304
    80206708:	4505                	li	a0,1
    8020670a:	ffffd097          	auipc	ra,0xffffd
    8020670e:	f28080e7          	jalr	-216(ra) # 80203632 <argstr>
    return -1;
    80206712:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    80206714:	02054163          	bltz	a0,80206736 <sys_unlinkat+0x52>
    80206718:	fd840593          	addi	a1,s0,-40
    8020671c:	4509                	li	a0,2
    8020671e:	ffffd097          	auipc	ra,0xffffd
    80206722:	e90080e7          	jalr	-368(ra) # 802035ae <argint>
    80206726:	10054663          	bltz	a0,80206832 <sys_unlinkat+0x14e>
  if(flags != 0 && flags != 0x200)
    8020672a:	fd842703          	lw	a4,-40(s0)
    8020672e:	dff77713          	andi	a4,a4,-513
    return -1;
    80206732:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    80206734:	c711                	beqz	a4,80206740 <sys_unlinkat+0x5c>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    80206736:	853e                	mv	a0,a5
    80206738:	70b2                	ld	ra,296(sp)
    8020673a:	7412                	ld	s0,288(sp)
    8020673c:	6155                	addi	sp,sp,304
    8020673e:	8082                	ret
  if(get_path(path, dirfd) < 0)
    80206740:	fdc42583          	lw	a1,-36(s0)
    80206744:	ed040513          	addi	a0,s0,-304
    80206748:	00000097          	auipc	ra,0x0
    8020674c:	bd0080e7          	jalr	-1072(ra) # 80206318 <get_path>
    return -1;
    80206750:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    80206752:	fe0542e3          	bltz	a0,80206736 <sys_unlinkat+0x52>
    80206756:	ee26                	sd	s1,280(sp)
  int len = strlen(path);
    80206758:	ed040493          	addi	s1,s0,-304
    8020675c:	8526                	mv	a0,s1
    8020675e:	ffffa097          	auipc	ra,0xffffa
    80206762:	1a8080e7          	jalr	424(ra) # 80200906 <strlen>
  char *s = path + len - 1;
    80206766:	157d                	addi	a0,a0,-1
    80206768:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    8020676a:	02f00713          	li	a4,47
    8020676e:	86a6                	mv	a3,s1
    80206770:	00956963          	bltu	a0,s1,80206782 <sys_unlinkat+0x9e>
    80206774:	00054783          	lbu	a5,0(a0)
    80206778:	06e79963          	bne	a5,a4,802067ea <sys_unlinkat+0x106>
    s--;
    8020677c:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    8020677e:	fed57be3          	bgeu	a0,a3,80206774 <sys_unlinkat+0x90>
  if((ep = ename(path)) == NULL)
    80206782:	ed040513          	addi	a0,s0,-304
    80206786:	00002097          	auipc	ra,0x2
    8020678a:	c50080e7          	jalr	-944(ra) # 802083d6 <ename>
    8020678e:	84aa                	mv	s1,a0
    80206790:	c555                	beqz	a0,8020683c <sys_unlinkat+0x158>
  elock(ep);
    80206792:	00001097          	auipc	ra,0x1
    80206796:	41e080e7          	jalr	1054(ra) # 80207bb0 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    8020679a:	1004c783          	lbu	a5,256(s1)
    8020679e:	8bc1                	andi	a5,a5,16
    802067a0:	c799                	beqz	a5,802067ae <sys_unlinkat+0xca>
    802067a2:	8526                	mv	a0,s1
    802067a4:	fffff097          	auipc	ra,0xfffff
    802067a8:	bae080e7          	jalr	-1106(ra) # 80205352 <isdirempty>
    802067ac:	c535                	beqz	a0,80206818 <sys_unlinkat+0x134>
  elock(ep->parent);
    802067ae:	1204b503          	ld	a0,288(s1)
    802067b2:	00001097          	auipc	ra,0x1
    802067b6:	3fe080e7          	jalr	1022(ra) # 80207bb0 <elock>
  eremove(ep);
    802067ba:	8526                	mv	a0,s1
    802067bc:	00001097          	auipc	ra,0x1
    802067c0:	2c0080e7          	jalr	704(ra) # 80207a7c <eremove>
  eunlock(ep->parent);
    802067c4:	1204b503          	ld	a0,288(s1)
    802067c8:	00001097          	auipc	ra,0x1
    802067cc:	41e080e7          	jalr	1054(ra) # 80207be6 <eunlock>
  eunlock(ep);
    802067d0:	8526                	mv	a0,s1
    802067d2:	00001097          	auipc	ra,0x1
    802067d6:	414080e7          	jalr	1044(ra) # 80207be6 <eunlock>
  eput(ep);
    802067da:	8526                	mv	a0,s1
    802067dc:	00001097          	auipc	ra,0x1
    802067e0:	458080e7          	jalr	1112(ra) # 80207c34 <eput>
  return 0;
    802067e4:	4781                	li	a5,0
    802067e6:	64f2                	ld	s1,280(sp)
    802067e8:	b7b9                	j	80206736 <sys_unlinkat+0x52>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    802067ea:	ed040793          	addi	a5,s0,-304
    802067ee:	f8f56ae3          	bltu	a0,a5,80206782 <sys_unlinkat+0x9e>
    802067f2:	00054703          	lbu	a4,0(a0)
    802067f6:	02e00793          	li	a5,46
    802067fa:	f8f714e3          	bne	a4,a5,80206782 <sys_unlinkat+0x9e>
    802067fe:	ed040793          	addi	a5,s0,-304
    80206802:	02f50a63          	beq	a0,a5,80206836 <sys_unlinkat+0x152>
    80206806:	fff54703          	lbu	a4,-1(a0)
    8020680a:	02f00793          	li	a5,47
    8020680e:	f6f71ae3          	bne	a4,a5,80206782 <sys_unlinkat+0x9e>
    return -1;
    80206812:	57fd                	li	a5,-1
    80206814:	64f2                	ld	s1,280(sp)
    80206816:	b705                	j	80206736 <sys_unlinkat+0x52>
    eunlock(ep);
    80206818:	8526                	mv	a0,s1
    8020681a:	00001097          	auipc	ra,0x1
    8020681e:	3cc080e7          	jalr	972(ra) # 80207be6 <eunlock>
    eput(ep);
    80206822:	8526                	mv	a0,s1
    80206824:	00001097          	auipc	ra,0x1
    80206828:	410080e7          	jalr	1040(ra) # 80207c34 <eput>
    return -1;
    8020682c:	57fd                	li	a5,-1
    8020682e:	64f2                	ld	s1,280(sp)
    80206830:	b719                	j	80206736 <sys_unlinkat+0x52>
    return -1;
    80206832:	57fd                	li	a5,-1
    80206834:	b709                	j	80206736 <sys_unlinkat+0x52>
    return -1;
    80206836:	57fd                	li	a5,-1
    80206838:	64f2                	ld	s1,280(sp)
    8020683a:	bdf5                	j	80206736 <sys_unlinkat+0x52>
    return -1;
    8020683c:	57fd                	li	a5,-1
    8020683e:	64f2                	ld	s1,280(sp)
    80206840:	bddd                	j	80206736 <sys_unlinkat+0x52>

0000000080206842 <sys_mount>:

uint64
sys_mount(void)
{
    80206842:	1141                	addi	sp,sp,-16
    80206844:	e422                	sd	s0,8(sp)
    80206846:	0800                	addi	s0,sp,16
  return 0;
}
    80206848:	4501                	li	a0,0
    8020684a:	6422                	ld	s0,8(sp)
    8020684c:	0141                	addi	sp,sp,16
    8020684e:	8082                	ret

0000000080206850 <sys_umount2>:

uint64
sys_umount2(void)
{
    80206850:	1141                	addi	sp,sp,-16
    80206852:	e422                	sd	s0,8(sp)
    80206854:	0800                	addi	s0,sp,16
  return 0;
}
    80206856:	4501                	li	a0,0
    80206858:	6422                	ld	s0,8(sp)
    8020685a:	0141                	addi	sp,sp,16
    8020685c:	8082                	ret
	...

0000000080206860 <kernelvec>:
    80206860:	7111                	addi	sp,sp,-256
    80206862:	e006                	sd	ra,0(sp)
    80206864:	e40a                	sd	sp,8(sp)
    80206866:	e80e                	sd	gp,16(sp)
    80206868:	ec12                	sd	tp,24(sp)
    8020686a:	f016                	sd	t0,32(sp)
    8020686c:	f41a                	sd	t1,40(sp)
    8020686e:	f81e                	sd	t2,48(sp)
    80206870:	fc22                	sd	s0,56(sp)
    80206872:	e0a6                	sd	s1,64(sp)
    80206874:	e4aa                	sd	a0,72(sp)
    80206876:	e8ae                	sd	a1,80(sp)
    80206878:	ecb2                	sd	a2,88(sp)
    8020687a:	f0b6                	sd	a3,96(sp)
    8020687c:	f4ba                	sd	a4,104(sp)
    8020687e:	f8be                	sd	a5,112(sp)
    80206880:	fcc2                	sd	a6,120(sp)
    80206882:	e146                	sd	a7,128(sp)
    80206884:	e54a                	sd	s2,136(sp)
    80206886:	e94e                	sd	s3,144(sp)
    80206888:	ed52                	sd	s4,152(sp)
    8020688a:	f156                	sd	s5,160(sp)
    8020688c:	f55a                	sd	s6,168(sp)
    8020688e:	f95e                	sd	s7,176(sp)
    80206890:	fd62                	sd	s8,184(sp)
    80206892:	e1e6                	sd	s9,192(sp)
    80206894:	e5ea                	sd	s10,200(sp)
    80206896:	e9ee                	sd	s11,208(sp)
    80206898:	edf2                	sd	t3,216(sp)
    8020689a:	f1f6                	sd	t4,224(sp)
    8020689c:	f5fa                	sd	t5,232(sp)
    8020689e:	f9fe                	sd	t6,240(sp)
    802068a0:	8abfc0ef          	jal	8020314a <kerneltrap>
    802068a4:	6082                	ld	ra,0(sp)
    802068a6:	6122                	ld	sp,8(sp)
    802068a8:	61c2                	ld	gp,16(sp)
    802068aa:	7282                	ld	t0,32(sp)
    802068ac:	7322                	ld	t1,40(sp)
    802068ae:	73c2                	ld	t2,48(sp)
    802068b0:	7462                	ld	s0,56(sp)
    802068b2:	6486                	ld	s1,64(sp)
    802068b4:	6526                	ld	a0,72(sp)
    802068b6:	65c6                	ld	a1,80(sp)
    802068b8:	6666                	ld	a2,88(sp)
    802068ba:	7686                	ld	a3,96(sp)
    802068bc:	7726                	ld	a4,104(sp)
    802068be:	77c6                	ld	a5,112(sp)
    802068c0:	7866                	ld	a6,120(sp)
    802068c2:	688a                	ld	a7,128(sp)
    802068c4:	692a                	ld	s2,136(sp)
    802068c6:	69ca                	ld	s3,144(sp)
    802068c8:	6a6a                	ld	s4,152(sp)
    802068ca:	7a8a                	ld	s5,160(sp)
    802068cc:	7b2a                	ld	s6,168(sp)
    802068ce:	7bca                	ld	s7,176(sp)
    802068d0:	7c6a                	ld	s8,184(sp)
    802068d2:	6c8e                	ld	s9,192(sp)
    802068d4:	6d2e                	ld	s10,200(sp)
    802068d6:	6dce                	ld	s11,208(sp)
    802068d8:	6e6e                	ld	t3,216(sp)
    802068da:	7e8e                	ld	t4,224(sp)
    802068dc:	7f2e                	ld	t5,232(sp)
    802068de:	7fce                	ld	t6,240(sp)
    802068e0:	6111                	addi	sp,sp,256
    802068e2:	10200073          	sret
	...

00000000802068ee <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    802068ee:	1141                	addi	sp,sp,-16
    802068f0:	e406                	sd	ra,8(sp)
    802068f2:	e022                	sd	s0,0(sp)
    802068f4:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    802068f6:	00004597          	auipc	a1,0x4
    802068fa:	39a58593          	addi	a1,a1,922 # 8020ac90 <etext+0xc90>
    802068fe:	00027517          	auipc	a0,0x27
    80206902:	5ba50513          	addi	a0,a0,1466 # 8022deb8 <tickslock>
    80206906:	ffffa097          	auipc	ra,0xffffa
    8020690a:	da4080e7          	jalr	-604(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020690e:	60a2                	ld	ra,8(sp)
    80206910:	6402                	ld	s0,0(sp)
    80206912:	0141                	addi	sp,sp,16
    80206914:	8082                	ret

0000000080206916 <set_next_timeout>:

void
set_next_timeout() {
    80206916:	1141                	addi	sp,sp,-16
    80206918:	e422                	sd	s0,8(sp)
    8020691a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020691c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80206920:	001dc7b7          	lui	a5,0x1dc
    80206924:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80206928:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020692a:	4581                	li	a1,0
    8020692c:	4601                	li	a2,0
    8020692e:	4681                	li	a3,0
    80206930:	4881                	li	a7,0
    80206932:	00000073          	ecall
}
    80206936:	6422                	ld	s0,8(sp)
    80206938:	0141                	addi	sp,sp,16
    8020693a:	8082                	ret

000000008020693c <timer_tick>:

void timer_tick() {
    8020693c:	1101                	addi	sp,sp,-32
    8020693e:	ec06                	sd	ra,24(sp)
    80206940:	e822                	sd	s0,16(sp)
    80206942:	e426                	sd	s1,8(sp)
    80206944:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80206946:	00027497          	auipc	s1,0x27
    8020694a:	57248493          	addi	s1,s1,1394 # 8022deb8 <tickslock>
    8020694e:	8526                	mv	a0,s1
    80206950:	ffffa097          	auipc	ra,0xffffa
    80206954:	d9e080e7          	jalr	-610(ra) # 802006ee <acquire>
    ticks++;
    80206958:	4c9c                	lw	a5,24(s1)
    8020695a:	2785                	addiw	a5,a5,1
    8020695c:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    8020695e:	00027517          	auipc	a0,0x27
    80206962:	57250513          	addi	a0,a0,1394 # 8022ded0 <ticks>
    80206966:	ffffc097          	auipc	ra,0xffffc
    8020696a:	fcc080e7          	jalr	-52(ra) # 80202932 <wakeup>
    release(&tickslock);
    8020696e:	8526                	mv	a0,s1
    80206970:	ffffa097          	auipc	ra,0xffffa
    80206974:	dd2080e7          	jalr	-558(ra) # 80200742 <release>
    set_next_timeout();
    80206978:	00000097          	auipc	ra,0x0
    8020697c:	f9e080e7          	jalr	-98(ra) # 80206916 <set_next_timeout>
}
    80206980:	60e2                	ld	ra,24(sp)
    80206982:	6442                	ld	s0,16(sp)
    80206984:	64a2                	ld	s1,8(sp)
    80206986:	6105                	addi	sp,sp,32
    80206988:	8082                	ret

000000008020698a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020698a:	1141                	addi	sp,sp,-16
    8020698c:	e406                	sd	ra,8(sp)
    8020698e:	e022                	sd	s0,0(sp)
    80206990:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80206992:	00002097          	auipc	ra,0x2
    80206996:	f9a080e7          	jalr	-102(ra) # 8020892c <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020699a:	60a2                	ld	ra,8(sp)
    8020699c:	6402                	ld	s0,0(sp)
    8020699e:	0141                	addi	sp,sp,16
    802069a0:	8082                	ret

00000000802069a2 <disk_read>:

void disk_read(struct buf *b)
{
    802069a2:	1141                	addi	sp,sp,-16
    802069a4:	e406                	sd	ra,8(sp)
    802069a6:	e022                	sd	s0,0(sp)
    802069a8:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    802069aa:	4581                	li	a1,0
    802069ac:	00002097          	auipc	ra,0x2
    802069b0:	10e080e7          	jalr	270(ra) # 80208aba <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    802069b4:	60a2                	ld	ra,8(sp)
    802069b6:	6402                	ld	s0,0(sp)
    802069b8:	0141                	addi	sp,sp,16
    802069ba:	8082                	ret

00000000802069bc <disk_write>:

void disk_write(struct buf *b)
{
    802069bc:	1141                	addi	sp,sp,-16
    802069be:	e406                	sd	ra,8(sp)
    802069c0:	e022                	sd	s0,0(sp)
    802069c2:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    802069c4:	4585                	li	a1,1
    802069c6:	00002097          	auipc	ra,0x2
    802069ca:	0f4080e7          	jalr	244(ra) # 80208aba <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    802069ce:	60a2                	ld	ra,8(sp)
    802069d0:	6402                	ld	s0,0(sp)
    802069d2:	0141                	addi	sp,sp,16
    802069d4:	8082                	ret

00000000802069d6 <disk_intr>:

void disk_intr(void)
{
    802069d6:	1141                	addi	sp,sp,-16
    802069d8:	e406                	sd	ra,8(sp)
    802069da:	e022                	sd	s0,0(sp)
    802069dc:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    802069de:	00002097          	auipc	ra,0x2
    802069e2:	366080e7          	jalr	870(ra) # 80208d44 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    802069e6:	60a2                	ld	ra,8(sp)
    802069e8:	6402                	ld	s0,0(sp)
    802069ea:	0141                	addi	sp,sp,16
    802069ec:	8082                	ret

00000000802069ee <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    802069ee:	1101                	addi	sp,sp,-32
    802069f0:	ec06                	sd	ra,24(sp)
    802069f2:	e822                	sd	s0,16(sp)
    802069f4:	e426                	sd	s1,8(sp)
    802069f6:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    802069f8:	100007b7          	lui	a5,0x10000
    802069fc:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    802069fe:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80206a00:	00a7ea63          	bltu	a5,a0,80206a14 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206a04:	00027797          	auipc	a5,0x27
    80206a08:	4dc7a783          	lw	a5,1244(a5) # 8022dee0 <fat+0x8>
    80206a0c:	2785                	addiw	a5,a5,1
        return 0;
    80206a0e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206a10:	00a7f863          	bgeu	a5,a0,80206a20 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80206a14:	8526                	mv	a0,s1
    80206a16:	60e2                	ld	ra,24(sp)
    80206a18:	6442                	ld	s0,16(sp)
    80206a1a:	64a2                	ld	s1,8(sp)
    80206a1c:	6105                	addi	sp,sp,32
    80206a1e:	8082                	ret
    80206a20:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206a22:	0025149b          	slliw	s1,a0,0x2
    80206a26:	00027917          	auipc	s2,0x27
    80206a2a:	4b290913          	addi	s2,s2,1202 # 8022ded8 <fat>
    80206a2e:	01095783          	lhu	a5,16(s2)
    80206a32:	02f4d7bb          	divuw	a5,s1,a5
    80206a36:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    80206a3a:	9dbd                	addw	a1,a1,a5
    80206a3c:	4501                	li	a0,0
    80206a3e:	ffffe097          	auipc	ra,0xffffe
    80206a42:	8a2080e7          	jalr	-1886(ra) # 802042e0 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80206a46:	01095783          	lhu	a5,16(s2)
    80206a4a:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    80206a4e:	1482                	slli	s1,s1,0x20
    80206a50:	9081                	srli	s1,s1,0x20
    80206a52:	009507b3          	add	a5,a0,s1
    80206a56:	4fa4                	lw	s1,88(a5)
    brelse(b);
    80206a58:	ffffe097          	auipc	ra,0xffffe
    80206a5c:	9b4080e7          	jalr	-1612(ra) # 8020440c <brelse>
    return next_clus;
    80206a60:	6902                	ld	s2,0(sp)
    80206a62:	bf4d                	j	80206a14 <read_fat+0x26>

0000000080206a64 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80206a64:	711d                	addi	sp,sp,-96
    80206a66:	ec86                	sd	ra,88(sp)
    80206a68:	e8a2                	sd	s0,80(sp)
    80206a6a:	e4a6                	sd	s1,72(sp)
    80206a6c:	e0ca                	sd	s2,64(sp)
    80206a6e:	fc4e                	sd	s3,56(sp)
    80206a70:	f852                	sd	s4,48(sp)
    80206a72:	f456                	sd	s5,40(sp)
    80206a74:	f05a                	sd	s6,32(sp)
    80206a76:	ec5e                	sd	s7,24(sp)
    80206a78:	e862                	sd	s8,16(sp)
    80206a7a:	e466                	sd	s9,8(sp)
    80206a7c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    80206a7e:	00027797          	auipc	a5,0x27
    80206a82:	45a78793          	addi	a5,a5,1114 # 8022ded8 <fat>
    80206a86:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    80206a8a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206a8e:	539c                	lw	a5,32(a5)
    80206a90:	10078263          	beqz	a5,80206b94 <alloc_clus+0x130>
    80206a94:	0029591b          	srliw	s2,s2,0x2
    80206a98:	0009099b          	sext.w	s3,s2
    80206a9c:	4b01                	li	s6,0
        b = bread(dev, sec);
    80206a9e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206aa2:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206aa4:	00027c97          	auipc	s9,0x27
    80206aa8:	434c8c93          	addi	s9,s9,1076 # 8022ded8 <fat>
    80206aac:	a0c9                	j	80206b6e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    80206aae:	10000737          	lui	a4,0x10000
    80206ab2:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80206ab4:	c398                	sw	a4,0(a5)
                bwrite(b);
    80206ab6:	8552                	mv	a0,s4
    80206ab8:	ffffe097          	auipc	ra,0xffffe
    80206abc:	918080e7          	jalr	-1768(ra) # 802043d0 <bwrite>
                brelse(b);
    80206ac0:	8552                	mv	a0,s4
    80206ac2:	ffffe097          	auipc	ra,0xffffe
    80206ac6:	94a080e7          	jalr	-1718(ra) # 8020440c <brelse>
                uint32 clus = i * ent_per_sec + j;
    80206aca:	0369093b          	mulw	s2,s2,s6
    80206ace:	0099093b          	addw	s2,s2,s1
    80206ad2:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206ad6:	00027717          	auipc	a4,0x27
    80206ada:	40270713          	addi	a4,a4,1026 # 8022ded8 <fat>
    80206ade:	01274783          	lbu	a5,18(a4)
    80206ae2:	ffe9099b          	addiw	s3,s2,-2
    80206ae6:	02f989bb          	mulw	s3,s3,a5
    80206aea:	4318                	lw	a4,0(a4)
    80206aec:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206af0:	c7b1                	beqz	a5,80206b3c <alloc_clus+0xd8>
    80206af2:	4901                	li	s2,0
    80206af4:	00027a17          	auipc	s4,0x27
    80206af8:	3e4a0a13          	addi	s4,s4,996 # 8022ded8 <fat>
        b = bread(0, sec++);
    80206afc:	013905bb          	addw	a1,s2,s3
    80206b00:	4501                	li	a0,0
    80206b02:	ffffd097          	auipc	ra,0xffffd
    80206b06:	7de080e7          	jalr	2014(ra) # 802042e0 <bread>
    80206b0a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    80206b0c:	20000613          	li	a2,512
    80206b10:	4581                	li	a1,0
    80206b12:	05850513          	addi	a0,a0,88
    80206b16:	ffffa097          	auipc	ra,0xffffa
    80206b1a:	c74080e7          	jalr	-908(ra) # 8020078a <memset>
        bwrite(b);
    80206b1e:	8526                	mv	a0,s1
    80206b20:	ffffe097          	auipc	ra,0xffffe
    80206b24:	8b0080e7          	jalr	-1872(ra) # 802043d0 <bwrite>
        brelse(b);
    80206b28:	8526                	mv	a0,s1
    80206b2a:	ffffe097          	auipc	ra,0xffffe
    80206b2e:	8e2080e7          	jalr	-1822(ra) # 8020440c <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206b32:	2905                	addiw	s2,s2,1
    80206b34:	012a4783          	lbu	a5,18(s4)
    80206b38:	fcf942e3          	blt	s2,a5,80206afc <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    80206b3c:	8556                	mv	a0,s5
    80206b3e:	60e6                	ld	ra,88(sp)
    80206b40:	6446                	ld	s0,80(sp)
    80206b42:	64a6                	ld	s1,72(sp)
    80206b44:	6906                	ld	s2,64(sp)
    80206b46:	79e2                	ld	s3,56(sp)
    80206b48:	7a42                	ld	s4,48(sp)
    80206b4a:	7aa2                	ld	s5,40(sp)
    80206b4c:	7b02                	ld	s6,32(sp)
    80206b4e:	6be2                	ld	s7,24(sp)
    80206b50:	6c42                	ld	s8,16(sp)
    80206b52:	6ca2                	ld	s9,8(sp)
    80206b54:	6125                	addi	sp,sp,96
    80206b56:	8082                	ret
        brelse(b);
    80206b58:	8552                	mv	a0,s4
    80206b5a:	ffffe097          	auipc	ra,0xffffe
    80206b5e:	8b2080e7          	jalr	-1870(ra) # 8020440c <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206b62:	2b05                	addiw	s6,s6,1
    80206b64:	2b85                	addiw	s7,s7,1
    80206b66:	020ca783          	lw	a5,32(s9)
    80206b6a:	02fb7563          	bgeu	s6,a5,80206b94 <alloc_clus+0x130>
        b = bread(dev, sec);
    80206b6e:	85de                	mv	a1,s7
    80206b70:	8556                	mv	a0,s5
    80206b72:	ffffd097          	auipc	ra,0xffffd
    80206b76:	76e080e7          	jalr	1902(ra) # 802042e0 <bread>
    80206b7a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206b7c:	fc098ee3          	beqz	s3,80206b58 <alloc_clus+0xf4>
    80206b80:	05850793          	addi	a5,a0,88
    80206b84:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80206b86:	4398                	lw	a4,0(a5)
    80206b88:	d31d                	beqz	a4,80206aae <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206b8a:	2485                	addiw	s1,s1,1
    80206b8c:	0791                	addi	a5,a5,4
    80206b8e:	fe999ce3          	bne	s3,s1,80206b86 <alloc_clus+0x122>
    80206b92:	b7d9                	j	80206b58 <alloc_clus+0xf4>
    panic("no clusters");
    80206b94:	00004517          	auipc	a0,0x4
    80206b98:	10450513          	addi	a0,a0,260 # 8020ac98 <etext+0xc98>
    80206b9c:	ffff9097          	auipc	ra,0xffff9
    80206ba0:	5a8080e7          	jalr	1448(ra) # 80200144 <panic>

0000000080206ba4 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206ba4:	00027797          	auipc	a5,0x27
    80206ba8:	33c7a783          	lw	a5,828(a5) # 8022dee0 <fat+0x8>
    80206bac:	2785                	addiw	a5,a5,1
    80206bae:	06a7e963          	bltu	a5,a0,80206c20 <write_fat+0x7c>
{
    80206bb2:	7179                	addi	sp,sp,-48
    80206bb4:	f406                	sd	ra,40(sp)
    80206bb6:	f022                	sd	s0,32(sp)
    80206bb8:	ec26                	sd	s1,24(sp)
    80206bba:	e84a                	sd	s2,16(sp)
    80206bbc:	e44e                	sd	s3,8(sp)
    80206bbe:	e052                	sd	s4,0(sp)
    80206bc0:	1800                	addi	s0,sp,48
    80206bc2:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206bc4:	0025149b          	slliw	s1,a0,0x2
    80206bc8:	00027a17          	auipc	s4,0x27
    80206bcc:	310a0a13          	addi	s4,s4,784 # 8022ded8 <fat>
    80206bd0:	010a5783          	lhu	a5,16(s4)
    80206bd4:	02f4d7bb          	divuw	a5,s1,a5
    80206bd8:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    80206bdc:	9dbd                	addw	a1,a1,a5
    80206bde:	4501                	li	a0,0
    80206be0:	ffffd097          	auipc	ra,0xffffd
    80206be4:	700080e7          	jalr	1792(ra) # 802042e0 <bread>
    80206be8:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80206bea:	010a5783          	lhu	a5,16(s4)
    80206bee:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80206bf2:	1482                	slli	s1,s1,0x20
    80206bf4:	9081                	srli	s1,s1,0x20
    80206bf6:	94aa                	add	s1,s1,a0
    80206bf8:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    80206bfc:	ffffd097          	auipc	ra,0xffffd
    80206c00:	7d4080e7          	jalr	2004(ra) # 802043d0 <bwrite>
    brelse(b);
    80206c04:	854a                	mv	a0,s2
    80206c06:	ffffe097          	auipc	ra,0xffffe
    80206c0a:	806080e7          	jalr	-2042(ra) # 8020440c <brelse>
    return 0;
    80206c0e:	4501                	li	a0,0
}
    80206c10:	70a2                	ld	ra,40(sp)
    80206c12:	7402                	ld	s0,32(sp)
    80206c14:	64e2                	ld	s1,24(sp)
    80206c16:	6942                	ld	s2,16(sp)
    80206c18:	69a2                	ld	s3,8(sp)
    80206c1a:	6a02                	ld	s4,0(sp)
    80206c1c:	6145                	addi	sp,sp,48
    80206c1e:	8082                	ret
        return -1;
    80206c20:	557d                	li	a0,-1
}
    80206c22:	8082                	ret

0000000080206c24 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80206c24:	715d                	addi	sp,sp,-80
    80206c26:	e486                	sd	ra,72(sp)
    80206c28:	e0a2                	sd	s0,64(sp)
    80206c2a:	fc26                	sd	s1,56(sp)
    80206c2c:	f84a                	sd	s2,48(sp)
    80206c2e:	f44e                	sd	s3,40(sp)
    80206c30:	f052                	sd	s4,32(sp)
    80206c32:	e45e                	sd	s7,8(sp)
    80206c34:	0880                	addi	s0,sp,80
    80206c36:	84aa                	mv	s1,a0
    80206c38:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    80206c3a:	00027b97          	auipc	s7,0x27
    80206c3e:	2aabab83          	lw	s7,682(s7) # 8022dee4 <fat+0xc>
    80206c42:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    80206c46:	11052703          	lw	a4,272(a0)
    80206c4a:	07377b63          	bgeu	a4,s3,80206cc0 <reloc_clus+0x9c>
    80206c4e:	ec56                	sd	s5,24(sp)
    80206c50:	e85a                	sd	s6,16(sp)
    80206c52:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    80206c54:	10000ab7          	lui	s5,0x10000
    80206c58:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    80206c5a:	a81d                	j	80206c90 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    80206c5c:	1144c503          	lbu	a0,276(s1)
    80206c60:	00000097          	auipc	ra,0x0
    80206c64:	e04080e7          	jalr	-508(ra) # 80206a64 <alloc_clus>
    80206c68:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    80206c6c:	85ca                	mv	a1,s2
    80206c6e:	10c4a503          	lw	a0,268(s1)
    80206c72:	00000097          	auipc	ra,0x0
    80206c76:	f32080e7          	jalr	-206(ra) # 80206ba4 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    80206c7a:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    80206c7e:	1104a783          	lw	a5,272(s1)
    80206c82:	2785                	addiw	a5,a5,1
    80206c84:	0007871b          	sext.w	a4,a5
    80206c88:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    80206c8c:	03377863          	bgeu	a4,s3,80206cbc <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80206c90:	10c4a503          	lw	a0,268(s1)
    80206c94:	00000097          	auipc	ra,0x0
    80206c98:	d5a080e7          	jalr	-678(ra) # 802069ee <read_fat>
    80206c9c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206ca0:	fd2adde3          	bge	s5,s2,80206c7a <reloc_clus+0x56>
            if (alloc) {
    80206ca4:	fa0b1ce3          	bnez	s6,80206c5c <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80206ca8:	1044a783          	lw	a5,260(s1)
    80206cac:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80206cb0:	1004a823          	sw	zero,272(s1)
                return -1;
    80206cb4:	557d                	li	a0,-1
    80206cb6:	6ae2                	ld	s5,24(sp)
    80206cb8:	6b42                	ld	s6,16(sp)
    80206cba:	a891                	j	80206d0e <reloc_clus+0xea>
    80206cbc:	6ae2                	ld	s5,24(sp)
    80206cbe:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80206cc0:	04e9f163          	bgeu	s3,a4,80206d02 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80206cc4:	1044a783          	lw	a5,260(s1)
    80206cc8:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    80206ccc:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206cd0:	037a6963          	bltu	s4,s7,80206d02 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80206cd4:	10000937          	lui	s2,0x10000
    80206cd8:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    80206cda:	10c4a503          	lw	a0,268(s1)
    80206cde:	00000097          	auipc	ra,0x0
    80206ce2:	d10080e7          	jalr	-752(ra) # 802069ee <read_fat>
    80206ce6:	2501                	sext.w	a0,a0
    80206ce8:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    80206cec:	02a96a63          	bltu	s2,a0,80206d20 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80206cf0:	1104a783          	lw	a5,272(s1)
    80206cf4:	2785                	addiw	a5,a5,1
    80206cf6:	0007871b          	sext.w	a4,a5
    80206cfa:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    80206cfe:	fd376ee3          	bltu	a4,s3,80206cda <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80206d02:	00027797          	auipc	a5,0x27
    80206d06:	1e27a783          	lw	a5,482(a5) # 8022dee4 <fat+0xc>
    80206d0a:	02fa753b          	remuw	a0,s4,a5
}
    80206d0e:	60a6                	ld	ra,72(sp)
    80206d10:	6406                	ld	s0,64(sp)
    80206d12:	74e2                	ld	s1,56(sp)
    80206d14:	7942                	ld	s2,48(sp)
    80206d16:	79a2                	ld	s3,40(sp)
    80206d18:	7a02                	ld	s4,32(sp)
    80206d1a:	6ba2                	ld	s7,8(sp)
    80206d1c:	6161                	addi	sp,sp,80
    80206d1e:	8082                	ret
    80206d20:	ec56                	sd	s5,24(sp)
    80206d22:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80206d24:	00004517          	auipc	a0,0x4
    80206d28:	f8450513          	addi	a0,a0,-124 # 8020aca8 <etext+0xca8>
    80206d2c:	ffff9097          	auipc	ra,0xffff9
    80206d30:	418080e7          	jalr	1048(ra) # 80200144 <panic>

0000000080206d34 <rw_clus>:
{
    80206d34:	7119                	addi	sp,sp,-128
    80206d36:	fc86                	sd	ra,120(sp)
    80206d38:	f8a2                	sd	s0,112(sp)
    80206d3a:	e0da                	sd	s6,64(sp)
    80206d3c:	f862                	sd	s8,48(sp)
    80206d3e:	0100                	addi	s0,sp,128
    80206d40:	f8c43423          	sd	a2,-120(s0)
    80206d44:	8b36                	mv	s6,a3
    80206d46:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80206d48:	00f706bb          	addw	a3,a4,a5
    80206d4c:	00027797          	auipc	a5,0x27
    80206d50:	1987a783          	lw	a5,408(a5) # 8022dee4 <fat+0xc>
    80206d54:	04d7ea63          	bltu	a5,a3,80206da8 <rw_clus+0x74>
    80206d58:	ecce                	sd	s3,88(sp)
    80206d5a:	e8d2                	sd	s4,80(sp)
    80206d5c:	e4d6                	sd	s5,72(sp)
    80206d5e:	f466                	sd	s9,40(sp)
    80206d60:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206d62:	00027797          	auipc	a5,0x27
    80206d66:	17678793          	addi	a5,a5,374 # 8022ded8 <fat>
    80206d6a:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80206d6e:	ffe5099b          	addiw	s3,a0,-2
    80206d72:	0127c603          	lbu	a2,18(a5)
    80206d76:	02c989bb          	mulw	s3,s3,a2
    80206d7a:	439c                	lw	a5,0(a5)
    80206d7c:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206d80:	02d757bb          	divuw	a5,a4,a3
    80206d84:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80206d88:	02d7773b          	remuw	a4,a4,a3
    80206d8c:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206d90:	100c0763          	beqz	s8,80206e9e <rw_clus+0x16a>
    80206d94:	f4a6                	sd	s1,104(sp)
    80206d96:	f0ca                	sd	s2,96(sp)
    80206d98:	fc5e                	sd	s7,56(sp)
    80206d9a:	f06a                	sd	s10,32(sp)
    80206d9c:	ec6e                	sd	s11,24(sp)
    80206d9e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206da0:	20000d93          	li	s11,512
        if (bad == -1) {
    80206da4:	5d7d                	li	s10,-1
    80206da6:	a89d                	j	80206e1c <rw_clus+0xe8>
    80206da8:	f4a6                	sd	s1,104(sp)
    80206daa:	f0ca                	sd	s2,96(sp)
    80206dac:	ecce                	sd	s3,88(sp)
    80206dae:	e8d2                	sd	s4,80(sp)
    80206db0:	e4d6                	sd	s5,72(sp)
    80206db2:	fc5e                	sd	s7,56(sp)
    80206db4:	f466                	sd	s9,40(sp)
    80206db6:	f06a                	sd	s10,32(sp)
    80206db8:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    80206dba:	00004517          	auipc	a0,0x4
    80206dbe:	efe50513          	addi	a0,a0,-258 # 8020acb8 <etext+0xcb8>
    80206dc2:	ffff9097          	auipc	ra,0xffff9
    80206dc6:	382080e7          	jalr	898(ra) # 80200144 <panic>
                bwrite(bp);
    80206dca:	854a                	mv	a0,s2
    80206dcc:	ffffd097          	auipc	ra,0xffffd
    80206dd0:	604080e7          	jalr	1540(ra) # 802043d0 <bwrite>
        brelse(bp);
    80206dd4:	854a                	mv	a0,s2
    80206dd6:	ffffd097          	auipc	ra,0xffffd
    80206dda:	636080e7          	jalr	1590(ra) # 8020440c <brelse>
        if (bad == -1) {
    80206dde:	a02d                	j	80206e08 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80206de0:	05890613          	addi	a2,s2,88
    80206de4:	1682                	slli	a3,a3,0x20
    80206de6:	9281                	srli	a3,a3,0x20
    80206de8:	963a                	add	a2,a2,a4
    80206dea:	85da                	mv	a1,s6
    80206dec:	f8843503          	ld	a0,-120(s0)
    80206df0:	ffffc097          	auipc	ra,0xffffc
    80206df4:	c1c080e7          	jalr	-996(ra) # 80202a0c <either_copyout>
    80206df8:	8baa                	mv	s7,a0
        brelse(bp);
    80206dfa:	854a                	mv	a0,s2
    80206dfc:	ffffd097          	auipc	ra,0xffffd
    80206e00:	610080e7          	jalr	1552(ra) # 8020440c <brelse>
        if (bad == -1) {
    80206e04:	09ab8f63          	beq	s7,s10,80206ea2 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206e08:	01448a3b          	addw	s4,s1,s4
    80206e0c:	01548abb          	addw	s5,s1,s5
    80206e10:	1482                	slli	s1,s1,0x20
    80206e12:	9081                	srli	s1,s1,0x20
    80206e14:	9b26                	add	s6,s6,s1
    80206e16:	2985                	addiw	s3,s3,1
    80206e18:	078a7d63          	bgeu	s4,s8,80206e92 <rw_clus+0x15e>
        bp = bread(0, sec);
    80206e1c:	85ce                	mv	a1,s3
    80206e1e:	4501                	li	a0,0
    80206e20:	ffffd097          	auipc	ra,0xffffd
    80206e24:	4c0080e7          	jalr	1216(ra) # 802042e0 <bread>
    80206e28:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    80206e2a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206e2e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206e32:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80206e36:	86be                	mv	a3,a5
    80206e38:	2781                	sext.w	a5,a5
    80206e3a:	0006059b          	sext.w	a1,a2
    80206e3e:	00f5f363          	bgeu	a1,a5,80206e44 <rw_clus+0x110>
    80206e42:	86b2                	mv	a3,a2
    80206e44:	0006849b          	sext.w	s1,a3
        if (write) {
    80206e48:	f80c8ce3          	beqz	s9,80206de0 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206e4c:	05890513          	addi	a0,s2,88
    80206e50:	1682                	slli	a3,a3,0x20
    80206e52:	9281                	srli	a3,a3,0x20
    80206e54:	865a                	mv	a2,s6
    80206e56:	f8843583          	ld	a1,-120(s0)
    80206e5a:	953a                	add	a0,a0,a4
    80206e5c:	ffffc097          	auipc	ra,0xffffc
    80206e60:	be6080e7          	jalr	-1050(ra) # 80202a42 <either_copyin>
    80206e64:	f7a513e3          	bne	a0,s10,80206dca <rw_clus+0x96>
        brelse(bp);
    80206e68:	854a                	mv	a0,s2
    80206e6a:	ffffd097          	auipc	ra,0xffffd
    80206e6e:	5a2080e7          	jalr	1442(ra) # 8020440c <brelse>
    80206e72:	74a6                	ld	s1,104(sp)
    80206e74:	7906                	ld	s2,96(sp)
    80206e76:	7be2                	ld	s7,56(sp)
    80206e78:	7d02                	ld	s10,32(sp)
    80206e7a:	6de2                	ld	s11,24(sp)
}
    80206e7c:	8552                	mv	a0,s4
    80206e7e:	69e6                	ld	s3,88(sp)
    80206e80:	6a46                	ld	s4,80(sp)
    80206e82:	6aa6                	ld	s5,72(sp)
    80206e84:	7ca2                	ld	s9,40(sp)
    80206e86:	70e6                	ld	ra,120(sp)
    80206e88:	7446                	ld	s0,112(sp)
    80206e8a:	6b06                	ld	s6,64(sp)
    80206e8c:	7c42                	ld	s8,48(sp)
    80206e8e:	6109                	addi	sp,sp,128
    80206e90:	8082                	ret
    80206e92:	74a6                	ld	s1,104(sp)
    80206e94:	7906                	ld	s2,96(sp)
    80206e96:	7be2                	ld	s7,56(sp)
    80206e98:	7d02                	ld	s10,32(sp)
    80206e9a:	6de2                	ld	s11,24(sp)
    80206e9c:	b7c5                	j	80206e7c <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206e9e:	8a62                	mv	s4,s8
    80206ea0:	bff1                	j	80206e7c <rw_clus+0x148>
    80206ea2:	74a6                	ld	s1,104(sp)
    80206ea4:	7906                	ld	s2,96(sp)
    80206ea6:	7be2                	ld	s7,56(sp)
    80206ea8:	7d02                	ld	s10,32(sp)
    80206eaa:	6de2                	ld	s11,24(sp)
    80206eac:	bfc1                	j	80206e7c <rw_clus+0x148>

0000000080206eae <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    80206eae:	7139                	addi	sp,sp,-64
    80206eb0:	fc06                	sd	ra,56(sp)
    80206eb2:	f822                	sd	s0,48(sp)
    80206eb4:	f426                	sd	s1,40(sp)
    80206eb6:	e852                	sd	s4,16(sp)
    80206eb8:	e456                	sd	s5,8(sp)
    80206eba:	0080                	addi	s0,sp,64
    80206ebc:	8a2a                	mv	s4,a0
    80206ebe:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206ec0:	00027517          	auipc	a0,0x27
    80206ec4:	1a850513          	addi	a0,a0,424 # 8022e068 <ecache>
    80206ec8:	ffffa097          	auipc	ra,0xffffa
    80206ecc:	826080e7          	jalr	-2010(ra) # 802006ee <acquire>
    if (name) {
    80206ed0:	080a8163          	beqz	s5,80206f52 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206ed4:	00027497          	auipc	s1,0x27
    80206ed8:	1544b483          	ld	s1,340(s1) # 8022e028 <root+0x128>
    80206edc:	00027797          	auipc	a5,0x27
    80206ee0:	02478793          	addi	a5,a5,36 # 8022df00 <root>
    80206ee4:	06f48763          	beq	s1,a5,80206f52 <eget+0xa4>
    80206ee8:	f04a                	sd	s2,32(sp)
    80206eea:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    80206eec:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206eee:	89be                	mv	s3,a5
    80206ef0:	a029                	j	80206efa <eget+0x4c>
    80206ef2:	1284b483          	ld	s1,296(s1)
    80206ef6:	05348c63          	beq	s1,s3,80206f4e <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    80206efa:	11649783          	lh	a5,278(s1)
    80206efe:	ff279ae3          	bne	a5,s2,80206ef2 <eget+0x44>
    80206f02:	1204b783          	ld	a5,288(s1)
    80206f06:	ff4796e3          	bne	a5,s4,80206ef2 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80206f0a:	0ff00613          	li	a2,255
    80206f0e:	85d6                	mv	a1,s5
    80206f10:	8526                	mv	a0,s1
    80206f12:	ffffa097          	auipc	ra,0xffffa
    80206f16:	950080e7          	jalr	-1712(ra) # 80200862 <strncmp>
    80206f1a:	fd61                	bnez	a0,80206ef2 <eget+0x44>
                if (ep->ref++ == 0) {
    80206f1c:	1184a783          	lw	a5,280(s1)
    80206f20:	0017871b          	addiw	a4,a5,1
    80206f24:	10e4ac23          	sw	a4,280(s1)
    80206f28:	eb81                	bnez	a5,80206f38 <eget+0x8a>
                    ep->parent->ref++;
    80206f2a:	1204b703          	ld	a4,288(s1)
    80206f2e:	11872783          	lw	a5,280(a4)
    80206f32:	2785                	addiw	a5,a5,1
    80206f34:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206f38:	00027517          	auipc	a0,0x27
    80206f3c:	13050513          	addi	a0,a0,304 # 8022e068 <ecache>
    80206f40:	ffffa097          	auipc	ra,0xffffa
    80206f44:	802080e7          	jalr	-2046(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80206f48:	7902                	ld	s2,32(sp)
    80206f4a:	69e2                	ld	s3,24(sp)
    80206f4c:	a0a5                	j	80206fb4 <eget+0x106>
    80206f4e:	7902                	ld	s2,32(sp)
    80206f50:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206f52:	00027497          	auipc	s1,0x27
    80206f56:	0de4b483          	ld	s1,222(s1) # 8022e030 <root+0x130>
    80206f5a:	00027797          	auipc	a5,0x27
    80206f5e:	fa678793          	addi	a5,a5,-90 # 8022df00 <root>
    80206f62:	00f48a63          	beq	s1,a5,80206f76 <eget+0xc8>
    80206f66:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206f68:	1184a783          	lw	a5,280(s1)
    80206f6c:	cf99                	beqz	a5,80206f8a <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206f6e:	1304b483          	ld	s1,304(s1)
    80206f72:	fee49be3          	bne	s1,a4,80206f68 <eget+0xba>
    80206f76:	f04a                	sd	s2,32(sp)
    80206f78:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206f7a:	00004517          	auipc	a0,0x4
    80206f7e:	d5650513          	addi	a0,a0,-682 # 8020acd0 <etext+0xcd0>
    80206f82:	ffff9097          	auipc	ra,0xffff9
    80206f86:	1c2080e7          	jalr	450(ra) # 80200144 <panic>
            ep->ref = 1;
    80206f8a:	4785                	li	a5,1
    80206f8c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206f90:	114a4783          	lbu	a5,276(s4)
    80206f94:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206f98:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206f9c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206fa0:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206fa4:	00027517          	auipc	a0,0x27
    80206fa8:	0c450513          	addi	a0,a0,196 # 8022e068 <ecache>
    80206fac:	ffff9097          	auipc	ra,0xffff9
    80206fb0:	796080e7          	jalr	1942(ra) # 80200742 <release>
    return 0;
}
    80206fb4:	8526                	mv	a0,s1
    80206fb6:	70e2                	ld	ra,56(sp)
    80206fb8:	7442                	ld	s0,48(sp)
    80206fba:	74a2                	ld	s1,40(sp)
    80206fbc:	6a42                	ld	s4,16(sp)
    80206fbe:	6aa2                	ld	s5,8(sp)
    80206fc0:	6121                	addi	sp,sp,64
    80206fc2:	8082                	ret

0000000080206fc4 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206fc4:	7139                	addi	sp,sp,-64
    80206fc6:	fc06                	sd	ra,56(sp)
    80206fc8:	f822                	sd	s0,48(sp)
    80206fca:	f426                	sd	s1,40(sp)
    80206fcc:	f04a                	sd	s2,32(sp)
    80206fce:	0080                	addi	s0,sp,64
    80206fd0:	84aa                	mv	s1,a0
    80206fd2:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206fd4:	00b5c703          	lbu	a4,11(a1)
    80206fd8:	47bd                	li	a5,15
    80206fda:	08f70463          	beq	a4,a5,80207062 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206fde:	4635                	li	a2,13
    80206fe0:	4581                	li	a1,0
    80206fe2:	ffff9097          	auipc	ra,0xffff9
    80206fe6:	7a8080e7          	jalr	1960(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206fea:	00094703          	lbu	a4,0(s2)
    80206fee:	02000793          	li	a5,32
    80206ff2:	0af70d63          	beq	a4,a5,802070ac <read_entry_name+0xe8>
    80206ff6:	4785                	li	a5,1
    80206ff8:	02000613          	li	a2,32
    80206ffc:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206ffe:	00f486b3          	add	a3,s1,a5
    80207002:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80207006:	0007869b          	sext.w	a3,a5
    8020700a:	00f90733          	add	a4,s2,a5
    8020700e:	00074703          	lbu	a4,0(a4)
    80207012:	00c70563          	beq	a4,a2,8020701c <read_entry_name+0x58>
    80207016:	0785                	addi	a5,a5,1
    80207018:	feb793e3          	bne	a5,a1,80206ffe <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    8020701c:	00894703          	lbu	a4,8(s2)
    80207020:	02000793          	li	a5,32
    80207024:	00f70963          	beq	a4,a5,80207036 <read_entry_name+0x72>
            buffer[i++] = '.';
    80207028:	00d487b3          	add	a5,s1,a3
    8020702c:	02e00713          	li	a4,46
    80207030:	00e78023          	sb	a4,0(a5)
    80207034:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80207036:	00890793          	addi	a5,s2,8
    8020703a:	94b6                	add	s1,s1,a3
    8020703c:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    8020703e:	02000693          	li	a3,32
    80207042:	0007c703          	lbu	a4,0(a5)
    80207046:	00d70863          	beq	a4,a3,80207056 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    8020704a:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    8020704e:	0785                	addi	a5,a5,1
    80207050:	0485                	addi	s1,s1,1
    80207052:	ff2798e3          	bne	a5,s2,80207042 <read_entry_name+0x7e>
        }
    }
}
    80207056:	70e2                	ld	ra,56(sp)
    80207058:	7442                	ld	s0,48(sp)
    8020705a:	74a2                	ld	s1,40(sp)
    8020705c:	7902                	ld	s2,32(sp)
    8020705e:	6121                	addi	sp,sp,64
    80207060:	8082                	ret
    80207062:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80207064:	4629                	li	a2,10
    80207066:	0585                	addi	a1,a1,1
    80207068:	fc040993          	addi	s3,s0,-64
    8020706c:	854e                	mv	a0,s3
    8020706e:	ffff9097          	auipc	ra,0xffff9
    80207072:	778080e7          	jalr	1912(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80207076:	4615                	li	a2,5
    80207078:	85ce                	mv	a1,s3
    8020707a:	8526                	mv	a0,s1
    8020707c:	ffffa097          	auipc	ra,0xffffa
    80207080:	8e6080e7          	jalr	-1818(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80207084:	4619                	li	a2,6
    80207086:	00e90593          	addi	a1,s2,14
    8020708a:	00548513          	addi	a0,s1,5
    8020708e:	ffffa097          	auipc	ra,0xffffa
    80207092:	8d4080e7          	jalr	-1836(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80207096:	4609                	li	a2,2
    80207098:	01c90593          	addi	a1,s2,28
    8020709c:	00b48513          	addi	a0,s1,11
    802070a0:	ffffa097          	auipc	ra,0xffffa
    802070a4:	8c2080e7          	jalr	-1854(ra) # 80200962 <snstr>
    802070a8:	69e2                	ld	s3,24(sp)
    802070aa:	b775                	j	80207056 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    802070ac:	4681                	li	a3,0
    802070ae:	b7bd                	j	8020701c <read_entry_name+0x58>

00000000802070b0 <fat32_init>:
{
    802070b0:	7139                	addi	sp,sp,-64
    802070b2:	fc06                	sd	ra,56(sp)
    802070b4:	f822                	sd	s0,48(sp)
    802070b6:	f426                	sd	s1,40(sp)
    802070b8:	f04a                	sd	s2,32(sp)
    802070ba:	ec4e                	sd	s3,24(sp)
    802070bc:	e852                	sd	s4,16(sp)
    802070be:	e456                	sd	s5,8(sp)
    802070c0:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    802070c2:	4581                	li	a1,0
    802070c4:	4501                	li	a0,0
    802070c6:	ffffd097          	auipc	ra,0xffffd
    802070ca:	21a080e7          	jalr	538(ra) # 802042e0 <bread>
    802070ce:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    802070d0:	4615                	li	a2,5
    802070d2:	00004597          	auipc	a1,0x4
    802070d6:	c1e58593          	addi	a1,a1,-994 # 8020acf0 <etext+0xcf0>
    802070da:	0aa50513          	addi	a0,a0,170
    802070de:	ffff9097          	auipc	ra,0xffff9
    802070e2:	784080e7          	jalr	1924(ra) # 80200862 <strncmp>
    802070e6:	16051863          	bnez	a0,80207256 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    802070ea:	00027497          	auipc	s1,0x27
    802070ee:	dee48493          	addi	s1,s1,-530 # 8022ded8 <fat>
    802070f2:	4609                	li	a2,2
    802070f4:	06390593          	addi	a1,s2,99
    802070f8:	00027517          	auipc	a0,0x27
    802070fc:	df050513          	addi	a0,a0,-528 # 8022dee8 <fat+0x10>
    80207100:	ffff9097          	auipc	ra,0xffff9
    80207104:	6e6080e7          	jalr	1766(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80207108:	06594683          	lbu	a3,101(s2)
    8020710c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80207110:	06695603          	lhu	a2,102(s2)
    80207114:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80207118:	06894703          	lbu	a4,104(s2)
    8020711c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80207120:	07492783          	lw	a5,116(s2)
    80207124:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80207126:	07892783          	lw	a5,120(s2)
    8020712a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    8020712c:	07c92583          	lw	a1,124(s2)
    80207130:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80207132:	08492503          	lw	a0,132(s2)
    80207136:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80207138:	02b7073b          	mulw	a4,a4,a1
    8020713c:	9f31                	addw	a4,a4,a2
    8020713e:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80207140:	9f99                	subw	a5,a5,a4
    80207142:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80207144:	02d7d7bb          	divuw	a5,a5,a3
    80207148:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    8020714a:	0104d783          	lhu	a5,16(s1)
    8020714e:	02d787bb          	mulw	a5,a5,a3
    80207152:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80207154:	854a                	mv	a0,s2
    80207156:	ffffd097          	auipc	ra,0xffffd
    8020715a:	2b6080e7          	jalr	694(ra) # 8020440c <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    8020715e:	0104d703          	lhu	a4,16(s1)
    80207162:	20000793          	li	a5,512
    80207166:	10f71063          	bne	a4,a5,80207266 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    8020716a:	00004597          	auipc	a1,0x4
    8020716e:	bbe58593          	addi	a1,a1,-1090 # 8020ad28 <etext+0xd28>
    80207172:	00027517          	auipc	a0,0x27
    80207176:	ef650513          	addi	a0,a0,-266 # 8022e068 <ecache>
    8020717a:	ffff9097          	auipc	ra,0xffff9
    8020717e:	530080e7          	jalr	1328(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80207182:	00027497          	auipc	s1,0x27
    80207186:	d5648493          	addi	s1,s1,-682 # 8022ded8 <fat>
    8020718a:	00027917          	auipc	s2,0x27
    8020718e:	d7690913          	addi	s2,s2,-650 # 8022df00 <root>
    80207192:	16800613          	li	a2,360
    80207196:	4581                	li	a1,0
    80207198:	854a                	mv	a0,s2
    8020719a:	ffff9097          	auipc	ra,0xffff9
    8020719e:	5f0080e7          	jalr	1520(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    802071a2:	00004597          	auipc	a1,0x4
    802071a6:	b8e58593          	addi	a1,a1,-1138 # 8020ad30 <etext+0xd30>
    802071aa:	00027517          	auipc	a0,0x27
    802071ae:	e8e50513          	addi	a0,a0,-370 # 8022e038 <root+0x138>
    802071b2:	ffffd097          	auipc	ra,0xffffd
    802071b6:	36e080e7          	jalr	878(ra) # 80204520 <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    802071ba:	47d1                	li	a5,20
    802071bc:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    802071c0:	50dc                	lw	a5,36(s1)
    802071c2:	12f4aa23          	sw	a5,308(s1)
    802071c6:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    802071ca:	4785                	li	a5,1
    802071cc:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    802071d0:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    802071d4:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    802071d8:	00027497          	auipc	s1,0x27
    802071dc:	ea848493          	addi	s1,s1,-344 # 8022e080 <ecache+0x18>
        de->next = root.next;
    802071e0:	00027917          	auipc	s2,0x27
    802071e4:	cf890913          	addi	s2,s2,-776 # 8022ded8 <fat>
        de->prev = &root;
    802071e8:	00027a97          	auipc	s5,0x27
    802071ec:	d18a8a93          	addi	s5,s5,-744 # 8022df00 <root>
        initsleeplock(&de->lock, "entry");
    802071f0:	00004a17          	auipc	s4,0x4
    802071f4:	b40a0a13          	addi	s4,s4,-1216 # 8020ad30 <etext+0xd30>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    802071f8:	0002b997          	auipc	s3,0x2b
    802071fc:	4d898993          	addi	s3,s3,1240 # 802326d0 <cons>
        de->dev = 0;
    80207200:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80207204:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80207208:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    8020720c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80207210:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80207214:	15093783          	ld	a5,336(s2)
    80207218:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    8020721c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80207220:	85d2                	mv	a1,s4
    80207222:	13848513          	addi	a0,s1,312
    80207226:	ffffd097          	auipc	ra,0xffffd
    8020722a:	2fa080e7          	jalr	762(ra) # 80204520 <initsleeplock>
        root.next->prev = de;
    8020722e:	15093783          	ld	a5,336(s2)
    80207232:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80207236:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    8020723a:	16848493          	addi	s1,s1,360
    8020723e:	fd3491e3          	bne	s1,s3,80207200 <fat32_init+0x150>
}
    80207242:	4501                	li	a0,0
    80207244:	70e2                	ld	ra,56(sp)
    80207246:	7442                	ld	s0,48(sp)
    80207248:	74a2                	ld	s1,40(sp)
    8020724a:	7902                	ld	s2,32(sp)
    8020724c:	69e2                	ld	s3,24(sp)
    8020724e:	6a42                	ld	s4,16(sp)
    80207250:	6aa2                	ld	s5,8(sp)
    80207252:	6121                	addi	sp,sp,64
    80207254:	8082                	ret
        panic("not FAT32 volume");
    80207256:	00004517          	auipc	a0,0x4
    8020725a:	aa250513          	addi	a0,a0,-1374 # 8020acf8 <etext+0xcf8>
    8020725e:	ffff9097          	auipc	ra,0xffff9
    80207262:	ee6080e7          	jalr	-282(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80207266:	00004517          	auipc	a0,0x4
    8020726a:	aaa50513          	addi	a0,a0,-1366 # 8020ad10 <etext+0xd10>
    8020726e:	ffff9097          	auipc	ra,0xffff9
    80207272:	ed6080e7          	jalr	-298(ra) # 80200144 <panic>

0000000080207276 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80207276:	10852783          	lw	a5,264(a0)
    8020727a:	10d7e363          	bltu	a5,a3,80207380 <eread+0x10a>
{
    8020727e:	711d                	addi	sp,sp,-96
    80207280:	ec86                	sd	ra,88(sp)
    80207282:	e8a2                	sd	s0,80(sp)
    80207284:	e0ca                	sd	s2,64(sp)
    80207286:	f852                	sd	s4,48(sp)
    80207288:	f456                	sd	s5,40(sp)
    8020728a:	f05a                	sd	s6,32(sp)
    8020728c:	ec5e                	sd	s7,24(sp)
    8020728e:	1080                	addi	s0,sp,96
    80207290:	8a2a                	mv	s4,a0
    80207292:	8bae                	mv	s7,a1
    80207294:	8ab2                	mv	s5,a2
    80207296:	8936                	mv	s2,a3
    80207298:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    8020729a:	9eb9                	addw	a3,a3,a4
        return 0;
    8020729c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    8020729e:	0d26e363          	bltu	a3,s2,80207364 <eread+0xee>
    802072a2:	100a4703          	lbu	a4,256(s4)
    802072a6:	8b41                	andi	a4,a4,16
    802072a8:	ef55                	bnez	a4,80207364 <eread+0xee>
    802072aa:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    802072ac:	00d7f463          	bgeu	a5,a3,802072b4 <eread+0x3e>
        n = entry->file_size - off;
    802072b0:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    802072b4:	10ca2703          	lw	a4,268(s4)
    802072b8:	100007b7          	lui	a5,0x10000
    802072bc:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    802072be:	08e7e863          	bltu	a5,a4,8020734e <eread+0xd8>
    802072c2:	080b0863          	beqz	s6,80207352 <eread+0xdc>
    802072c6:	e4a6                	sd	s1,72(sp)
    802072c8:	e862                	sd	s8,16(sp)
    802072ca:	e466                	sd	s9,8(sp)
    802072cc:	e06a                	sd	s10,0(sp)
    802072ce:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802072d0:	00027c97          	auipc	s9,0x27
    802072d4:	c08c8c93          	addi	s9,s9,-1016 # 8022ded8 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    802072d8:	8c3e                	mv	s8,a5
    802072da:	a82d                	j	80207314 <eread+0x9e>
        if (n - tot < m) {
    802072dc:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    802072e0:	87ea                	mv	a5,s10
    802072e2:	86d6                	mv	a3,s5
    802072e4:	865e                	mv	a2,s7
    802072e6:	4581                	li	a1,0
    802072e8:	10ca2503          	lw	a0,268(s4)
    802072ec:	00000097          	auipc	ra,0x0
    802072f0:	a48080e7          	jalr	-1464(ra) # 80206d34 <rw_clus>
    802072f4:	2501                	sext.w	a0,a0
    802072f6:	06ad1063          	bne	s10,a0,80207356 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    802072fa:	013489bb          	addw	s3,s1,s3
    802072fe:	0124893b          	addw	s2,s1,s2
    80207302:	1482                	slli	s1,s1,0x20
    80207304:	9081                	srli	s1,s1,0x20
    80207306:	9aa6                	add	s5,s5,s1
    80207308:	10ca2783          	lw	a5,268(s4)
    8020730c:	06fc6563          	bltu	s8,a5,80207376 <eread+0x100>
    80207310:	0369fa63          	bgeu	s3,s6,80207344 <eread+0xce>
        reloc_clus(entry, off, 0);
    80207314:	4601                	li	a2,0
    80207316:	85ca                	mv	a1,s2
    80207318:	8552                	mv	a0,s4
    8020731a:	00000097          	auipc	ra,0x0
    8020731e:	90a080e7          	jalr	-1782(ra) # 80206c24 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207322:	00cca683          	lw	a3,12(s9)
    80207326:	02d9763b          	remuw	a2,s2,a3
    8020732a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    8020732e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80207332:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80207334:	84be                	mv	s1,a5
    80207336:	2781                	sext.w	a5,a5
    80207338:	0006861b          	sext.w	a2,a3
    8020733c:	faf670e3          	bgeu	a2,a5,802072dc <eread+0x66>
    80207340:	84b6                	mv	s1,a3
    80207342:	bf69                	j	802072dc <eread+0x66>
    80207344:	64a6                	ld	s1,72(sp)
    80207346:	6c42                	ld	s8,16(sp)
    80207348:	6ca2                	ld	s9,8(sp)
    8020734a:	6d02                	ld	s10,0(sp)
    8020734c:	a809                	j	8020735e <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    8020734e:	4981                	li	s3,0
    80207350:	a039                	j	8020735e <eread+0xe8>
    80207352:	89da                	mv	s3,s6
    80207354:	a029                	j	8020735e <eread+0xe8>
    80207356:	64a6                	ld	s1,72(sp)
    80207358:	6c42                	ld	s8,16(sp)
    8020735a:	6ca2                	ld	s9,8(sp)
    8020735c:	6d02                	ld	s10,0(sp)
    return tot;
    8020735e:	0009851b          	sext.w	a0,s3
    80207362:	79e2                	ld	s3,56(sp)
}
    80207364:	60e6                	ld	ra,88(sp)
    80207366:	6446                	ld	s0,80(sp)
    80207368:	6906                	ld	s2,64(sp)
    8020736a:	7a42                	ld	s4,48(sp)
    8020736c:	7aa2                	ld	s5,40(sp)
    8020736e:	7b02                	ld	s6,32(sp)
    80207370:	6be2                	ld	s7,24(sp)
    80207372:	6125                	addi	sp,sp,96
    80207374:	8082                	ret
    80207376:	64a6                	ld	s1,72(sp)
    80207378:	6c42                	ld	s8,16(sp)
    8020737a:	6ca2                	ld	s9,8(sp)
    8020737c:	6d02                	ld	s10,0(sp)
    8020737e:	b7c5                	j	8020735e <eread+0xe8>
        return 0;
    80207380:	4501                	li	a0,0
}
    80207382:	8082                	ret

0000000080207384 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80207384:	10852783          	lw	a5,264(a0)
    80207388:	12d7e063          	bltu	a5,a3,802074a8 <ewrite+0x124>
{
    8020738c:	711d                	addi	sp,sp,-96
    8020738e:	ec86                	sd	ra,88(sp)
    80207390:	e8a2                	sd	s0,80(sp)
    80207392:	e0ca                	sd	s2,64(sp)
    80207394:	f852                	sd	s4,48(sp)
    80207396:	f456                	sd	s5,40(sp)
    80207398:	f05a                	sd	s6,32(sp)
    8020739a:	ec5e                	sd	s7,24(sp)
    8020739c:	1080                	addi	s0,sp,96
    8020739e:	8aaa                	mv	s5,a0
    802073a0:	8bae                	mv	s7,a1
    802073a2:	8a32                	mv	s4,a2
    802073a4:	8936                	mv	s2,a3
    802073a6:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    802073a8:	00e687bb          	addw	a5,a3,a4
    802073ac:	10d7e063          	bltu	a5,a3,802074ac <ewrite+0x128>
    802073b0:	02069793          	slli	a5,a3,0x20
    802073b4:	9381                	srli	a5,a5,0x20
    802073b6:	1702                	slli	a4,a4,0x20
    802073b8:	9301                	srli	a4,a4,0x20
    802073ba:	97ba                	add	a5,a5,a4
    802073bc:	577d                	li	a4,-1
    802073be:	9301                	srli	a4,a4,0x20
    802073c0:	0ef76863          	bltu	a4,a5,802074b0 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    802073c4:	10054783          	lbu	a5,256(a0)
    802073c8:	8b85                	andi	a5,a5,1
    802073ca:	e7ed                	bnez	a5,802074b4 <ewrite+0x130>
    802073cc:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    802073ce:	10452783          	lw	a5,260(a0)
    802073d2:	cf81                	beqz	a5,802073ea <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    802073d4:	0a0b0963          	beqz	s6,80207486 <ewrite+0x102>
    802073d8:	e4a6                	sd	s1,72(sp)
    802073da:	e862                	sd	s8,16(sp)
    802073dc:	e466                	sd	s9,8(sp)
    802073de:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    802073e0:	00027c17          	auipc	s8,0x27
    802073e4:	af8c0c13          	addi	s8,s8,-1288 # 8022ded8 <fat>
    802073e8:	a891                	j	8020743c <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    802073ea:	11454503          	lbu	a0,276(a0)
    802073ee:	fffff097          	auipc	ra,0xfffff
    802073f2:	676080e7          	jalr	1654(ra) # 80206a64 <alloc_clus>
    802073f6:	2501                	sext.w	a0,a0
    802073f8:	10aaa223          	sw	a0,260(s5)
    802073fc:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80207400:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80207404:	4785                	li	a5,1
    80207406:	10fa8aa3          	sb	a5,277(s5)
    8020740a:	b7e9                	j	802073d4 <ewrite+0x50>
        if (n - tot < m) {
    8020740c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80207410:	87e6                	mv	a5,s9
    80207412:	86d2                	mv	a3,s4
    80207414:	865e                	mv	a2,s7
    80207416:	4585                	li	a1,1
    80207418:	10caa503          	lw	a0,268(s5)
    8020741c:	00000097          	auipc	ra,0x0
    80207420:	918080e7          	jalr	-1768(ra) # 80206d34 <rw_clus>
    80207424:	2501                	sext.w	a0,a0
    80207426:	04ac9363          	bne	s9,a0,8020746c <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    8020742a:	013489bb          	addw	s3,s1,s3
    8020742e:	0124893b          	addw	s2,s1,s2
    80207432:	1482                	slli	s1,s1,0x20
    80207434:	9081                	srli	s1,s1,0x20
    80207436:	9a26                	add	s4,s4,s1
    80207438:	0369fa63          	bgeu	s3,s6,8020746c <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    8020743c:	4605                	li	a2,1
    8020743e:	85ca                	mv	a1,s2
    80207440:	8556                	mv	a0,s5
    80207442:	fffff097          	auipc	ra,0xfffff
    80207446:	7e2080e7          	jalr	2018(ra) # 80206c24 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    8020744a:	00cc2683          	lw	a3,12(s8)
    8020744e:	02d9763b          	remuw	a2,s2,a3
    80207452:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80207456:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    8020745a:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    8020745c:	84be                	mv	s1,a5
    8020745e:	2781                	sext.w	a5,a5
    80207460:	0006861b          	sext.w	a2,a3
    80207464:	faf674e3          	bgeu	a2,a5,8020740c <ewrite+0x88>
    80207468:	84b6                	mv	s1,a3
    8020746a:	b74d                	j	8020740c <ewrite+0x88>
        if(off > entry->file_size) {
    8020746c:	108aa783          	lw	a5,264(s5)
    80207470:	0127fd63          	bgeu	a5,s2,8020748a <ewrite+0x106>
            entry->file_size = off;
    80207474:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80207478:	4785                	li	a5,1
    8020747a:	10fa8aa3          	sb	a5,277(s5)
    8020747e:	64a6                	ld	s1,72(sp)
    80207480:	6c42                	ld	s8,16(sp)
    80207482:	6ca2                	ld	s9,8(sp)
    80207484:	a031                	j	80207490 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207486:	89da                	mv	s3,s6
    80207488:	a021                	j	80207490 <ewrite+0x10c>
    8020748a:	64a6                	ld	s1,72(sp)
    8020748c:	6c42                	ld	s8,16(sp)
    8020748e:	6ca2                	ld	s9,8(sp)
    return tot;
    80207490:	0009851b          	sext.w	a0,s3
    80207494:	79e2                	ld	s3,56(sp)
}
    80207496:	60e6                	ld	ra,88(sp)
    80207498:	6446                	ld	s0,80(sp)
    8020749a:	6906                	ld	s2,64(sp)
    8020749c:	7a42                	ld	s4,48(sp)
    8020749e:	7aa2                	ld	s5,40(sp)
    802074a0:	7b02                	ld	s6,32(sp)
    802074a2:	6be2                	ld	s7,24(sp)
    802074a4:	6125                	addi	sp,sp,96
    802074a6:	8082                	ret
        return -1;
    802074a8:	557d                	li	a0,-1
}
    802074aa:	8082                	ret
        return -1;
    802074ac:	557d                	li	a0,-1
    802074ae:	b7e5                	j	80207496 <ewrite+0x112>
    802074b0:	557d                	li	a0,-1
    802074b2:	b7d5                	j	80207496 <ewrite+0x112>
    802074b4:	557d                	li	a0,-1
    802074b6:	b7c5                	j	80207496 <ewrite+0x112>

00000000802074b8 <formatname>:
{
    802074b8:	7179                	addi	sp,sp,-48
    802074ba:	f406                	sd	ra,40(sp)
    802074bc:	f022                	sd	s0,32(sp)
    802074be:	ec26                	sd	s1,24(sp)
    802074c0:	e84a                	sd	s2,16(sp)
    802074c2:	1800                	addi	s0,sp,48
    802074c4:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    802074c6:	02000793          	li	a5,32
    802074ca:	02e00713          	li	a4,46
    802074ce:	a011                	j	802074d2 <formatname+0x1a>
    802074d0:	0485                	addi	s1,s1,1
    802074d2:	0004c583          	lbu	a1,0(s1)
    802074d6:	fef58de3          	beq	a1,a5,802074d0 <formatname+0x18>
    802074da:	fee58be3          	beq	a1,a4,802074d0 <formatname+0x18>
    for (p = name; *p; p++) {
    802074de:	c5a9                	beqz	a1,80207528 <formatname+0x70>
    802074e0:	e44e                	sd	s3,8(sp)
    802074e2:	e052                	sd	s4,0(sp)
    802074e4:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    802074e6:	49fd                	li	s3,31
    802074e8:	0000aa17          	auipc	s4,0xa
    802074ec:	be8a0a13          	addi	s4,s4,-1048 # 802110d0 <illegal.1>
    802074f0:	04b9f063          	bgeu	s3,a1,80207530 <formatname+0x78>
    802074f4:	8552                	mv	a0,s4
    802074f6:	ffff9097          	auipc	ra,0xffff9
    802074fa:	4ea080e7          	jalr	1258(ra) # 802009e0 <strchr>
    802074fe:	e131                	bnez	a0,80207542 <formatname+0x8a>
    for (p = name; *p; p++) {
    80207500:	0905                	addi	s2,s2,1
    80207502:	00094583          	lbu	a1,0(s2)
    80207506:	f5ed                	bnez	a1,802074f0 <formatname+0x38>
    80207508:	69a2                	ld	s3,8(sp)
    8020750a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    8020750c:	02000713          	li	a4,32
    80207510:	86ca                	mv	a3,s2
    while (p-- > name) {
    80207512:	0124fd63          	bgeu	s1,s2,8020752c <formatname+0x74>
        if (*p != ' ') {
    80207516:	197d                	addi	s2,s2,-1
    80207518:	00094783          	lbu	a5,0(s2)
    8020751c:	fee78ae3          	beq	a5,a4,80207510 <formatname+0x58>
            p[1] = '\0';
    80207520:	00068023          	sb	zero,0(a3)
    return name;
    80207524:	8526                	mv	a0,s1
            break;
    80207526:	a801                	j	80207536 <formatname+0x7e>
    for (p = name; *p; p++) {
    80207528:	8926                	mv	s2,s1
    8020752a:	b7cd                	j	8020750c <formatname+0x54>
    return name;
    8020752c:	8526                	mv	a0,s1
    8020752e:	a021                	j	80207536 <formatname+0x7e>
            return 0;
    80207530:	4501                	li	a0,0
    80207532:	69a2                	ld	s3,8(sp)
    80207534:	6a02                	ld	s4,0(sp)
}
    80207536:	70a2                	ld	ra,40(sp)
    80207538:	7402                	ld	s0,32(sp)
    8020753a:	64e2                	ld	s1,24(sp)
    8020753c:	6942                	ld	s2,16(sp)
    8020753e:	6145                	addi	sp,sp,48
    80207540:	8082                	ret
            return 0;
    80207542:	4501                	li	a0,0
    80207544:	69a2                	ld	s3,8(sp)
    80207546:	6a02                	ld	s4,0(sp)
    80207548:	b7fd                	j	80207536 <formatname+0x7e>

000000008020754a <cal_checksum>:
{
    8020754a:	1141                	addi	sp,sp,-16
    8020754c:	e422                	sd	s0,8(sp)
    8020754e:	0800                	addi	s0,sp,16
    80207550:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80207552:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80207556:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80207558:	0015579b          	srliw	a5,a0,0x1
    8020755c:	0075151b          	slliw	a0,a0,0x7
    80207560:	8fc9                	or	a5,a5,a0
    80207562:	0705                	addi	a4,a4,1
    80207564:	fff74683          	lbu	a3,-1(a4)
    80207568:	97b6                	add	a5,a5,a3
    8020756a:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    8020756e:	fee615e3          	bne	a2,a4,80207558 <cal_checksum+0xe>
}
    80207572:	6422                	ld	s0,8(sp)
    80207574:	0141                	addi	sp,sp,16
    80207576:	8082                	ret

0000000080207578 <emake>:
{
    80207578:	7131                	addi	sp,sp,-192
    8020757a:	fd06                	sd	ra,184(sp)
    8020757c:	f922                	sd	s0,176(sp)
    8020757e:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207580:	10054783          	lbu	a5,256(a0)
    80207584:	8bc1                	andi	a5,a5,16
    80207586:	cfc9                	beqz	a5,80207620 <emake+0xa8>
    80207588:	e952                	sd	s4,144(sp)
    8020758a:	f8e2                	sd	s8,112(sp)
    8020758c:	f4e6                	sd	s9,104(sp)
    8020758e:	8a2a                	mv	s4,a0
    80207590:	8cae                	mv	s9,a1
    80207592:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80207594:	01f67793          	andi	a5,a2,31
    80207598:	e7dd                	bnez	a5,80207646 <emake+0xce>
    memset(&de, 0, sizeof(de));
    8020759a:	02000613          	li	a2,32
    8020759e:	4581                	li	a1,0
    802075a0:	f7040513          	addi	a0,s0,-144
    802075a4:	ffff9097          	auipc	ra,0xffff9
    802075a8:	1e6080e7          	jalr	486(ra) # 8020078a <memset>
    if (off <= 32) {
    802075ac:	02000793          	li	a5,32
    802075b0:	0d87e763          	bltu	a5,s8,8020767e <emake+0x106>
        if (off == 0) {
    802075b4:	0a0c1963          	bnez	s8,80207666 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    802075b8:	462d                	li	a2,11
    802075ba:	00003597          	auipc	a1,0x3
    802075be:	7a658593          	addi	a1,a1,1958 # 8020ad60 <etext+0xd60>
    802075c2:	f7040513          	addi	a0,s0,-144
    802075c6:	ffff9097          	auipc	ra,0xffff9
    802075ca:	2d2080e7          	jalr	722(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    802075ce:	47c1                	li	a5,16
    802075d0:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    802075d4:	104ca783          	lw	a5,260(s9)
    802075d8:	0107d71b          	srliw	a4,a5,0x10
    802075dc:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    802075e0:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    802075e4:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    802075e8:	4605                	li	a2,1
    802075ea:	85e2                	mv	a1,s8
    802075ec:	8552                	mv	a0,s4
    802075ee:	fffff097          	auipc	ra,0xfffff
    802075f2:	636080e7          	jalr	1590(ra) # 80206c24 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802075f6:	02000793          	li	a5,32
    802075fa:	0005071b          	sext.w	a4,a0
    802075fe:	f7040693          	addi	a3,s0,-144
    80207602:	4601                	li	a2,0
    80207604:	4585                	li	a1,1
    80207606:	10ca2503          	lw	a0,268(s4)
    8020760a:	fffff097          	auipc	ra,0xfffff
    8020760e:	72a080e7          	jalr	1834(ra) # 80206d34 <rw_clus>
    80207612:	6a4a                	ld	s4,144(sp)
    80207614:	7c46                	ld	s8,112(sp)
    80207616:	7ca6                	ld	s9,104(sp)
}
    80207618:	70ea                	ld	ra,184(sp)
    8020761a:	744a                	ld	s0,176(sp)
    8020761c:	6129                	addi	sp,sp,192
    8020761e:	8082                	ret
    80207620:	f526                	sd	s1,168(sp)
    80207622:	f14a                	sd	s2,160(sp)
    80207624:	ed4e                	sd	s3,152(sp)
    80207626:	e952                	sd	s4,144(sp)
    80207628:	e556                	sd	s5,136(sp)
    8020762a:	e15a                	sd	s6,128(sp)
    8020762c:	fcde                	sd	s7,120(sp)
    8020762e:	f8e2                	sd	s8,112(sp)
    80207630:	f4e6                	sd	s9,104(sp)
    80207632:	f0ea                	sd	s10,96(sp)
    80207634:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80207636:	00003517          	auipc	a0,0x3
    8020763a:	70250513          	addi	a0,a0,1794 # 8020ad38 <etext+0xd38>
    8020763e:	ffff9097          	auipc	ra,0xffff9
    80207642:	b06080e7          	jalr	-1274(ra) # 80200144 <panic>
    80207646:	f526                	sd	s1,168(sp)
    80207648:	f14a                	sd	s2,160(sp)
    8020764a:	ed4e                	sd	s3,152(sp)
    8020764c:	e556                	sd	s5,136(sp)
    8020764e:	e15a                	sd	s6,128(sp)
    80207650:	fcde                	sd	s7,120(sp)
    80207652:	f0ea                	sd	s10,96(sp)
    80207654:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80207656:	00003517          	auipc	a0,0x3
    8020765a:	6f250513          	addi	a0,a0,1778 # 8020ad48 <etext+0xd48>
    8020765e:	ffff9097          	auipc	ra,0xffff9
    80207662:	ae6080e7          	jalr	-1306(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80207666:	462d                	li	a2,11
    80207668:	00003597          	auipc	a1,0x3
    8020766c:	70858593          	addi	a1,a1,1800 # 8020ad70 <etext+0xd70>
    80207670:	f7040513          	addi	a0,s0,-144
    80207674:	ffff9097          	auipc	ra,0xffff9
    80207678:	224080e7          	jalr	548(ra) # 80200898 <strncpy>
    8020767c:	bf89                	j	802075ce <emake+0x56>
    8020767e:	f526                	sd	s1,168(sp)
    80207680:	f14a                	sd	s2,160(sp)
    80207682:	ed4e                	sd	s3,152(sp)
    80207684:	e556                	sd	s5,136(sp)
    80207686:	e15a                	sd	s6,128(sp)
    80207688:	fcde                	sd	s7,120(sp)
    8020768a:	f0ea                	sd	s10,96(sp)
    8020768c:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    8020768e:	84e6                	mv	s1,s9
    80207690:	8566                	mv	a0,s9
    80207692:	ffff9097          	auipc	ra,0xffff9
    80207696:	274080e7          	jalr	628(ra) # 80200906 <strlen>
    8020769a:	f4a43c23          	sd	a0,-168(s0)
    8020769e:	00c5071b          	addiw	a4,a0,12
    802076a2:	47b5                	li	a5,13
    802076a4:	02f747bb          	divw	a5,a4,a5
    802076a8:	f4f42823          	sw	a5,-176(s0)
    802076ac:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    802076b0:	4631                	li	a2,12
    802076b2:	4581                	li	a1,0
    802076b4:	f6040513          	addi	a0,s0,-160
    802076b8:	ffff9097          	auipc	ra,0xffff9
    802076bc:	0d2080e7          	jalr	210(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802076c0:	8566                	mv	a0,s9
    802076c2:	ffff9097          	auipc	ra,0xffff9
    802076c6:	244080e7          	jalr	580(ra) # 80200906 <strlen>
    802076ca:	fff5079b          	addiw	a5,a0,-1
    802076ce:	0207cd63          	bltz	a5,80207708 <emake+0x190>
    802076d2:	97e6                	add	a5,a5,s9
    802076d4:	ffec8693          	addi	a3,s9,-2
    802076d8:	96aa                	add	a3,a3,a0
    802076da:	fff5071b          	addiw	a4,a0,-1
    802076de:	1702                	slli	a4,a4,0x20
    802076e0:	9301                	srli	a4,a4,0x20
    802076e2:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    802076e4:	02e00613          	li	a2,46
    802076e8:	89be                	mv	s3,a5
    802076ea:	0007c703          	lbu	a4,0(a5)
    802076ee:	00c70663          	beq	a4,a2,802076fa <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802076f2:	17fd                	addi	a5,a5,-1
    802076f4:	fed79ae3          	bne	a5,a3,802076e8 <emake+0x170>
    char c, *p = name;
    802076f8:	89e6                	mv	s3,s9
                c = '_';
    802076fa:	4901                	li	s2,0
        if (i == 8 && p) {
    802076fc:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    802076fe:	02000b93          	li	s7,32
        if (c == '.') {
    80207702:	02e00d93          	li	s11,46
    80207706:	a8e5                	j	802077fe <emake+0x286>
    char c, *p = name;
    80207708:	89e6                	mv	s3,s9
    8020770a:	bfc5                	j	802076fa <emake+0x182>
        if (i == 8 && p) {
    8020770c:	10098063          	beqz	s3,8020780c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80207710:	0985                	addi	s3,s3,1
    80207712:	0959f763          	bgeu	s3,s5,802077a0 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80207716:	f6040793          	addi	a5,s0,-160
    8020771a:	97ca                	add	a5,a5,s2
    8020771c:	f6140713          	addi	a4,s0,-159
    80207720:	974a                	add	a4,a4,s2
    80207722:	46a9                	li	a3,10
    80207724:	412686bb          	subw	a3,a3,s2
    80207728:	1682                	slli	a3,a3,0x20
    8020772a:	9281                	srli	a3,a3,0x20
    8020772c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    8020772e:	02000693          	li	a3,32
    80207732:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80207736:	0785                	addi	a5,a5,1
    80207738:	fee79de3          	bne	a5,a4,80207732 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    8020773c:	f6040513          	addi	a0,s0,-160
    80207740:	00000097          	auipc	ra,0x0
    80207744:	e0a080e7          	jalr	-502(ra) # 8020754a <cal_checksum>
    80207748:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    8020774c:	47bd                	li	a5,15
    8020774e:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80207752:	f5843783          	ld	a5,-168(s0)
    80207756:	14f05763          	blez	a5,802078a4 <emake+0x32c>
    8020775a:	f5042783          	lw	a5,-176(s0)
    8020775e:	37fd                	addiw	a5,a5,-1
    80207760:	f4f42223          	sw	a5,-188(s0)
    80207764:	00179a9b          	slliw	s5,a5,0x1
    80207768:	00fa8abb          	addw	s5,s5,a5
    8020776c:	002a9a9b          	slliw	s5,s5,0x2
    80207770:	00fa8abb          	addw	s5,s5,a5
    80207774:	9ae6                	add	s5,s5,s9
    80207776:	89ea                	mv	s3,s10
    80207778:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020777a:	4b05                	li	s6,1
            int end = 0;
    8020777c:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020777e:	f7140793          	addi	a5,s0,-143
    80207782:	f4f43423          	sd	a5,-184(s0)
    80207786:	0ff00493          	li	s1,255
                switch (j) {
    8020778a:	f7e40793          	addi	a5,s0,-130
    8020778e:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80207792:	f8c40793          	addi	a5,s0,-116
    80207796:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020779a:	f7040d93          	addi	s11,s0,-144
    8020779e:	a8d9                	j	80207874 <emake+0x2fc>
                name = p + 1, p = 0;
    802077a0:	8ace                	mv	s5,s3
    802077a2:	4981                	li	s3,0
    802077a4:	a019                	j	802077aa <emake+0x232>
            if (name > p) {                    // last '.'
    802077a6:	0159e463          	bltu	s3,s5,802077ae <emake+0x236>
                c = '_';
    802077aa:	87ca                	mv	a5,s2
    802077ac:	a0b9                	j	802077fa <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    802077ae:	4621                	li	a2,8
    802077b0:	4126063b          	subw	a2,a2,s2
    802077b4:	02000593          	li	a1,32
    802077b8:	f6040513          	addi	a0,s0,-160
    802077bc:	954a                	add	a0,a0,s2
    802077be:	ffff9097          	auipc	ra,0xffff9
    802077c2:	fcc080e7          	jalr	-52(ra) # 8020078a <memset>
                i = 8, p = 0;
    802077c6:	4981                	li	s3,0
    802077c8:	4921                	li	s2,8
    802077ca:	b7c5                	j	802077aa <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    802077cc:	85a6                	mv	a1,s1
    802077ce:	0000a517          	auipc	a0,0xa
    802077d2:	91250513          	addi	a0,a0,-1774 # 802110e0 <illegal.0>
    802077d6:	ffff9097          	auipc	ra,0xffff9
    802077da:	20a080e7          	jalr	522(ra) # 802009e0 <strchr>
    802077de:	c119                	beqz	a0,802077e4 <emake+0x26c>
                c = '_';
    802077e0:	05f00493          	li	s1,95
        shortname[i++] = c;
    802077e4:	0019079b          	addiw	a5,s2,1
    802077e8:	f9090713          	addi	a4,s2,-112
    802077ec:	00870933          	add	s2,a4,s0
    802077f0:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802077f4:	4729                	li	a4,10
    802077f6:	f4f743e3          	blt	a4,a5,8020773c <emake+0x1c4>
                c = '_';
    802077fa:	84d6                	mv	s1,s5
    802077fc:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802077fe:	00148a93          	addi	s5,s1,1
    80207802:	0004c483          	lbu	s1,0(s1)
    80207806:	d881                	beqz	s1,80207716 <emake+0x19e>
        if (i == 8 && p) {
    80207808:	f16902e3          	beq	s2,s6,8020770c <emake+0x194>
        if (c == ' ') { continue; }
    8020780c:	f9748fe3          	beq	s1,s7,802077aa <emake+0x232>
        if (c == '.') {
    80207810:	f9b48be3          	beq	s1,s11,802077a6 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80207814:	f9f4879b          	addiw	a5,s1,-97
    80207818:	0ff7f793          	zext.b	a5,a5
    8020781c:	4765                	li	a4,25
    8020781e:	faf767e3          	bltu	a4,a5,802077cc <emake+0x254>
            c += 'A' - 'a';
    80207822:	3481                	addiw	s1,s1,-32
    80207824:	0ff4f493          	zext.b	s1,s1
    80207828:	bf75                	j	802077e4 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020782a:	0407e793          	ori	a5,a5,64
    8020782e:	a0b9                	j	8020787c <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    80207830:	00054683          	lbu	a3,0(a0)
    80207834:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    80207838:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    8020783c:	0505                	addi	a0,a0,1
                    *w++ = 0;
    8020783e:	864a                	mv	a2,s2
    80207840:	a8cd                	j	80207932 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    80207842:	865a                	mv	a2,s6
    80207844:	85de                	mv	a1,s7
    80207846:	8552                	mv	a0,s4
    80207848:	fffff097          	auipc	ra,0xfffff
    8020784c:	3dc080e7          	jalr	988(ra) # 80206c24 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    80207850:	02000793          	li	a5,32
    80207854:	0005071b          	sext.w	a4,a0
    80207858:	86ee                	mv	a3,s11
    8020785a:	864a                	mv	a2,s2
    8020785c:	85da                	mv	a1,s6
    8020785e:	10ca2503          	lw	a0,268(s4)
    80207862:	fffff097          	auipc	ra,0xfffff
    80207866:	4d2080e7          	jalr	1234(ra) # 80206d34 <rw_clus>
            off += sizeof(de);
    8020786a:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    8020786e:	1acd                	addi	s5,s5,-13
    80207870:	02098263          	beqz	s3,80207894 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80207874:	0ff9f793          	zext.b	a5,s3
    80207878:	fba789e3          	beq	a5,s10,8020782a <emake+0x2b2>
    8020787c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80207880:	39fd                	addiw	s3,s3,-1
    80207882:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207884:	87da                	mv	a5,s6
            int end = 0;
    80207886:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80207888:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    8020788c:	4895                	li	a7,5
    8020788e:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207890:	4e39                	li	t3,14
    80207892:	a859                	j	80207928 <emake+0x3b0>
    80207894:	020c0c1b          	addiw	s8,s8,32
    80207898:	f4442783          	lw	a5,-188(s0)
    8020789c:	0057979b          	slliw	a5,a5,0x5
    802078a0:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    802078a4:	02000613          	li	a2,32
    802078a8:	4581                	li	a1,0
    802078aa:	f7040493          	addi	s1,s0,-144
    802078ae:	8526                	mv	a0,s1
    802078b0:	ffff9097          	auipc	ra,0xffff9
    802078b4:	eda080e7          	jalr	-294(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    802078b8:	462d                	li	a2,11
    802078ba:	f6040593          	addi	a1,s0,-160
    802078be:	8526                	mv	a0,s1
    802078c0:	ffff9097          	auipc	ra,0xffff9
    802078c4:	fd8080e7          	jalr	-40(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    802078c8:	100cc783          	lbu	a5,256(s9)
    802078cc:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    802078d0:	104ca783          	lw	a5,260(s9)
    802078d4:	0107d71b          	srliw	a4,a5,0x10
    802078d8:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    802078dc:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    802078e0:	108ca783          	lw	a5,264(s9)
    802078e4:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    802078e8:	4605                	li	a2,1
    802078ea:	85e2                	mv	a1,s8
    802078ec:	8552                	mv	a0,s4
    802078ee:	fffff097          	auipc	ra,0xfffff
    802078f2:	336080e7          	jalr	822(ra) # 80206c24 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802078f6:	02000793          	li	a5,32
    802078fa:	0005071b          	sext.w	a4,a0
    802078fe:	86a6                	mv	a3,s1
    80207900:	4601                	li	a2,0
    80207902:	4585                	li	a1,1
    80207904:	10ca2503          	lw	a0,268(s4)
    80207908:	fffff097          	auipc	ra,0xfffff
    8020790c:	42c080e7          	jalr	1068(ra) # 80206d34 <rw_clus>
}
    80207910:	74aa                	ld	s1,168(sp)
    80207912:	790a                	ld	s2,160(sp)
    80207914:	69ea                	ld	s3,152(sp)
    80207916:	6aaa                	ld	s5,136(sp)
    80207918:	6b0a                	ld	s6,128(sp)
    8020791a:	7be6                	ld	s7,120(sp)
    8020791c:	7d06                	ld	s10,96(sp)
    8020791e:	6de6                	ld	s11,88(sp)
    80207920:	b9cd                	j	80207612 <emake+0x9a>
                switch (j) {
    80207922:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207926:	2785                	addiw	a5,a5,1
                if (end) {
    80207928:	d581                	beqz	a1,80207830 <emake+0x2b8>
                    *w++ = 0xff;
    8020792a:	00270813          	addi	a6,a4,2
    8020792e:	86a6                	mv	a3,s1
    80207930:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80207932:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    80207936:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    8020793a:	ff1784e3          	beq	a5,a7,80207922 <emake+0x3aa>
    8020793e:	00678763          	beq	a5,t1,8020794c <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207942:	2785                	addiw	a5,a5,1
    80207944:	efc78fe3          	beq	a5,t3,80207842 <emake+0x2ca>
    80207948:	8742                	mv	a4,a6
    8020794a:	bff9                	j	80207928 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    8020794c:	f5043703          	ld	a4,-176(s0)
    80207950:	bfd9                	j	80207926 <emake+0x3ae>

0000000080207952 <edup>:
{
    80207952:	1101                	addi	sp,sp,-32
    80207954:	ec06                	sd	ra,24(sp)
    80207956:	e822                	sd	s0,16(sp)
    80207958:	e426                	sd	s1,8(sp)
    8020795a:	1000                	addi	s0,sp,32
    8020795c:	84aa                	mv	s1,a0
    if (entry != 0) {
    8020795e:	c515                	beqz	a0,8020798a <edup+0x38>
        acquire(&ecache.lock);
    80207960:	00026517          	auipc	a0,0x26
    80207964:	70850513          	addi	a0,a0,1800 # 8022e068 <ecache>
    80207968:	ffff9097          	auipc	ra,0xffff9
    8020796c:	d86080e7          	jalr	-634(ra) # 802006ee <acquire>
        entry->ref++;
    80207970:	1184a783          	lw	a5,280(s1)
    80207974:	2785                	addiw	a5,a5,1
    80207976:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020797a:	00026517          	auipc	a0,0x26
    8020797e:	6ee50513          	addi	a0,a0,1774 # 8022e068 <ecache>
    80207982:	ffff9097          	auipc	ra,0xffff9
    80207986:	dc0080e7          	jalr	-576(ra) # 80200742 <release>
}
    8020798a:	8526                	mv	a0,s1
    8020798c:	60e2                	ld	ra,24(sp)
    8020798e:	6442                	ld	s0,16(sp)
    80207990:	64a2                	ld	s1,8(sp)
    80207992:	6105                	addi	sp,sp,32
    80207994:	8082                	ret

0000000080207996 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80207996:	11554783          	lbu	a5,277(a0)
    8020799a:	c3e5                	beqz	a5,80207a7a <eupdate+0xe4>
{
    8020799c:	711d                	addi	sp,sp,-96
    8020799e:	ec86                	sd	ra,88(sp)
    802079a0:	e8a2                	sd	s0,80(sp)
    802079a2:	e4a6                	sd	s1,72(sp)
    802079a4:	1080                	addi	s0,sp,96
    802079a6:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    802079a8:	11651703          	lh	a4,278(a0)
    802079ac:	4785                	li	a5,1
    802079ae:	00f70763          	beq	a4,a5,802079bc <eupdate+0x26>
}
    802079b2:	60e6                	ld	ra,88(sp)
    802079b4:	6446                	ld	s0,80(sp)
    802079b6:	64a6                	ld	s1,72(sp)
    802079b8:	6125                	addi	sp,sp,96
    802079ba:	8082                	ret
    802079bc:	e0ca                	sd	s2,64(sp)
    802079be:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    802079c0:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    802079c4:	4601                	li	a2,0
    802079c6:	11c52583          	lw	a1,284(a0)
    802079ca:	12053503          	ld	a0,288(a0)
    802079ce:	fffff097          	auipc	ra,0xfffff
    802079d2:	256080e7          	jalr	598(ra) # 80206c24 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    802079d6:	1204b803          	ld	a6,288(s1)
    802079da:	4785                	li	a5,1
    802079dc:	0005071b          	sext.w	a4,a0
    802079e0:	fcc40693          	addi	a3,s0,-52
    802079e4:	4601                	li	a2,0
    802079e6:	4581                	li	a1,0
    802079e8:	10c82503          	lw	a0,268(a6)
    802079ec:	fffff097          	auipc	ra,0xfffff
    802079f0:	348080e7          	jalr	840(ra) # 80206d34 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802079f4:	fcc42583          	lw	a1,-52(s0)
    802079f8:	fbf5f593          	andi	a1,a1,-65
    802079fc:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80207a00:	0055959b          	slliw	a1,a1,0x5
    80207a04:	11c4a783          	lw	a5,284(s1)
    80207a08:	4601                	li	a2,0
    80207a0a:	9dbd                	addw	a1,a1,a5
    80207a0c:	1204b503          	ld	a0,288(s1)
    80207a10:	fffff097          	auipc	ra,0xfffff
    80207a14:	214080e7          	jalr	532(ra) # 80206c24 <reloc_clus>
    80207a18:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    80207a1c:	1204b503          	ld	a0,288(s1)
    80207a20:	02000793          	li	a5,32
    80207a24:	874e                	mv	a4,s3
    80207a26:	fa840913          	addi	s2,s0,-88
    80207a2a:	86ca                	mv	a3,s2
    80207a2c:	4601                	li	a2,0
    80207a2e:	4581                	li	a1,0
    80207a30:	10c52503          	lw	a0,268(a0)
    80207a34:	fffff097          	auipc	ra,0xfffff
    80207a38:	300080e7          	jalr	768(ra) # 80206d34 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    80207a3c:	1044a783          	lw	a5,260(s1)
    80207a40:	0107d71b          	srliw	a4,a5,0x10
    80207a44:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    80207a48:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    80207a4c:	1084a783          	lw	a5,264(s1)
    80207a50:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207a54:	1204b503          	ld	a0,288(s1)
    80207a58:	02000793          	li	a5,32
    80207a5c:	874e                	mv	a4,s3
    80207a5e:	86ca                	mv	a3,s2
    80207a60:	4601                	li	a2,0
    80207a62:	4585                	li	a1,1
    80207a64:	10c52503          	lw	a0,268(a0)
    80207a68:	fffff097          	auipc	ra,0xfffff
    80207a6c:	2cc080e7          	jalr	716(ra) # 80206d34 <rw_clus>
    entry->dirty = 0;
    80207a70:	10048aa3          	sb	zero,277(s1)
    80207a74:	6906                	ld	s2,64(sp)
    80207a76:	79e2                	ld	s3,56(sp)
    80207a78:	bf2d                	j	802079b2 <eupdate+0x1c>
    80207a7a:	8082                	ret

0000000080207a7c <eremove>:
    if (entry->valid != 1) { return; }
    80207a7c:	11651703          	lh	a4,278(a0)
    80207a80:	4785                	li	a5,1
    80207a82:	00f70363          	beq	a4,a5,80207a88 <eremove+0xc>
    80207a86:	8082                	ret
{
    80207a88:	715d                	addi	sp,sp,-80
    80207a8a:	e486                	sd	ra,72(sp)
    80207a8c:	e0a2                	sd	s0,64(sp)
    80207a8e:	fc26                	sd	s1,56(sp)
    80207a90:	f84a                	sd	s2,48(sp)
    80207a92:	f44e                	sd	s3,40(sp)
    80207a94:	f052                	sd	s4,32(sp)
    80207a96:	ec56                	sd	s5,24(sp)
    80207a98:	0880                	addi	s0,sp,80
    80207a9a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    80207a9c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80207aa0:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207aa4:	4601                	li	a2,0
    80207aa6:	85d2                	mv	a1,s4
    80207aa8:	12053503          	ld	a0,288(a0)
    80207aac:	fffff097          	auipc	ra,0xfffff
    80207ab0:	178080e7          	jalr	376(ra) # 80206c24 <reloc_clus>
    80207ab4:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80207ab8:	1209b503          	ld	a0,288(s3)
    80207abc:	4785                	li	a5,1
    80207abe:	8726                	mv	a4,s1
    80207ac0:	fbc40693          	addi	a3,s0,-68
    80207ac4:	4601                	li	a2,0
    80207ac6:	4581                	li	a1,0
    80207ac8:	10c52503          	lw	a0,268(a0)
    80207acc:	fffff097          	auipc	ra,0xfffff
    80207ad0:	268080e7          	jalr	616(ra) # 80206d34 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80207ad4:	fbc42783          	lw	a5,-68(s0)
    80207ad8:	fbf7f793          	andi	a5,a5,-65
    80207adc:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80207ae0:	5795                	li	a5,-27
    80207ae2:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80207ae6:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80207ae8:	fbb40a93          	addi	s5,s0,-69
    80207aec:	1209b503          	ld	a0,288(s3)
    80207af0:	4785                	li	a5,1
    80207af2:	8726                	mv	a4,s1
    80207af4:	86d6                	mv	a3,s5
    80207af6:	4601                	li	a2,0
    80207af8:	4585                	li	a1,1
    80207afa:	10c52503          	lw	a0,268(a0)
    80207afe:	fffff097          	auipc	ra,0xfffff
    80207b02:	236080e7          	jalr	566(ra) # 80206d34 <rw_clus>
        off += 32;
    80207b06:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    80207b0a:	4601                	li	a2,0
    80207b0c:	85d2                	mv	a1,s4
    80207b0e:	1209b503          	ld	a0,288(s3)
    80207b12:	fffff097          	auipc	ra,0xfffff
    80207b16:	112080e7          	jalr	274(ra) # 80206c24 <reloc_clus>
    80207b1a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    80207b1e:	0019079b          	addiw	a5,s2,1
    80207b22:	0007891b          	sext.w	s2,a5
    80207b26:	fbc42703          	lw	a4,-68(s0)
    80207b2a:	fd2771e3          	bgeu	a4,s2,80207aec <eremove+0x70>
    entry->valid = -1;
    80207b2e:	57fd                	li	a5,-1
    80207b30:	10f99b23          	sh	a5,278(s3)
}
    80207b34:	60a6                	ld	ra,72(sp)
    80207b36:	6406                	ld	s0,64(sp)
    80207b38:	74e2                	ld	s1,56(sp)
    80207b3a:	7942                	ld	s2,48(sp)
    80207b3c:	79a2                	ld	s3,40(sp)
    80207b3e:	7a02                	ld	s4,32(sp)
    80207b40:	6ae2                	ld	s5,24(sp)
    80207b42:	6161                	addi	sp,sp,80
    80207b44:	8082                	ret

0000000080207b46 <etrunc>:
{
    80207b46:	7179                	addi	sp,sp,-48
    80207b48:	f406                	sd	ra,40(sp)
    80207b4a:	f022                	sd	s0,32(sp)
    80207b4c:	ec26                	sd	s1,24(sp)
    80207b4e:	e052                	sd	s4,0(sp)
    80207b50:	1800                	addi	s0,sp,48
    80207b52:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207b54:	10452483          	lw	s1,260(a0)
    80207b58:	ffe4871b          	addiw	a4,s1,-2
    80207b5c:	100007b7          	lui	a5,0x10000
    80207b60:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80207b62:	02e7ea63          	bltu	a5,a4,80207b96 <etrunc+0x50>
    80207b66:	e84a                	sd	s2,16(sp)
    80207b68:	e44e                	sd	s3,8(sp)
    80207b6a:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    80207b6c:	0004891b          	sext.w	s2,s1
    80207b70:	8526                	mv	a0,s1
    80207b72:	fffff097          	auipc	ra,0xfffff
    80207b76:	e7c080e7          	jalr	-388(ra) # 802069ee <read_fat>
    80207b7a:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    80207b7e:	4581                	li	a1,0
    80207b80:	854a                	mv	a0,s2
    80207b82:	fffff097          	auipc	ra,0xfffff
    80207b86:	022080e7          	jalr	34(ra) # 80206ba4 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207b8a:	ffe4879b          	addiw	a5,s1,-2
    80207b8e:	fcf9ffe3          	bgeu	s3,a5,80207b6c <etrunc+0x26>
    80207b92:	6942                	ld	s2,16(sp)
    80207b94:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80207b96:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    80207b9a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    80207b9e:	4785                	li	a5,1
    80207ba0:	10fa0aa3          	sb	a5,277(s4)
}
    80207ba4:	70a2                	ld	ra,40(sp)
    80207ba6:	7402                	ld	s0,32(sp)
    80207ba8:	64e2                	ld	s1,24(sp)
    80207baa:	6a02                	ld	s4,0(sp)
    80207bac:	6145                	addi	sp,sp,48
    80207bae:	8082                	ret

0000000080207bb0 <elock>:
{
    80207bb0:	1141                	addi	sp,sp,-16
    80207bb2:	e406                	sd	ra,8(sp)
    80207bb4:	e022                	sd	s0,0(sp)
    80207bb6:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80207bb8:	cd19                	beqz	a0,80207bd6 <elock+0x26>
    80207bba:	11852783          	lw	a5,280(a0)
    80207bbe:	00f05c63          	blez	a5,80207bd6 <elock+0x26>
    acquiresleep(&entry->lock);
    80207bc2:	13850513          	addi	a0,a0,312
    80207bc6:	ffffd097          	auipc	ra,0xffffd
    80207bca:	994080e7          	jalr	-1644(ra) # 8020455a <acquiresleep>
}
    80207bce:	60a2                	ld	ra,8(sp)
    80207bd0:	6402                	ld	s0,0(sp)
    80207bd2:	0141                	addi	sp,sp,16
    80207bd4:	8082                	ret
        panic("elock");
    80207bd6:	00003517          	auipc	a0,0x3
    80207bda:	1aa50513          	addi	a0,a0,426 # 8020ad80 <etext+0xd80>
    80207bde:	ffff8097          	auipc	ra,0xffff8
    80207be2:	566080e7          	jalr	1382(ra) # 80200144 <panic>

0000000080207be6 <eunlock>:
{
    80207be6:	1101                	addi	sp,sp,-32
    80207be8:	ec06                	sd	ra,24(sp)
    80207bea:	e822                	sd	s0,16(sp)
    80207bec:	e426                	sd	s1,8(sp)
    80207bee:	e04a                	sd	s2,0(sp)
    80207bf0:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80207bf2:	c90d                	beqz	a0,80207c24 <eunlock+0x3e>
    80207bf4:	84aa                	mv	s1,a0
    80207bf6:	13850913          	addi	s2,a0,312
    80207bfa:	854a                	mv	a0,s2
    80207bfc:	ffffd097          	auipc	ra,0xffffd
    80207c00:	9f8080e7          	jalr	-1544(ra) # 802045f4 <holdingsleep>
    80207c04:	c105                	beqz	a0,80207c24 <eunlock+0x3e>
    80207c06:	1184a783          	lw	a5,280(s1)
    80207c0a:	00f05d63          	blez	a5,80207c24 <eunlock+0x3e>
    releasesleep(&entry->lock);
    80207c0e:	854a                	mv	a0,s2
    80207c10:	ffffd097          	auipc	ra,0xffffd
    80207c14:	9a0080e7          	jalr	-1632(ra) # 802045b0 <releasesleep>
}
    80207c18:	60e2                	ld	ra,24(sp)
    80207c1a:	6442                	ld	s0,16(sp)
    80207c1c:	64a2                	ld	s1,8(sp)
    80207c1e:	6902                	ld	s2,0(sp)
    80207c20:	6105                	addi	sp,sp,32
    80207c22:	8082                	ret
        panic("eunlock");
    80207c24:	00003517          	auipc	a0,0x3
    80207c28:	16450513          	addi	a0,a0,356 # 8020ad88 <etext+0xd88>
    80207c2c:	ffff8097          	auipc	ra,0xffff8
    80207c30:	518080e7          	jalr	1304(ra) # 80200144 <panic>

0000000080207c34 <eput>:
{
    80207c34:	1101                	addi	sp,sp,-32
    80207c36:	ec06                	sd	ra,24(sp)
    80207c38:	e822                	sd	s0,16(sp)
    80207c3a:	e426                	sd	s1,8(sp)
    80207c3c:	1000                	addi	s0,sp,32
    80207c3e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80207c40:	00026517          	auipc	a0,0x26
    80207c44:	42850513          	addi	a0,a0,1064 # 8022e068 <ecache>
    80207c48:	ffff9097          	auipc	ra,0xffff9
    80207c4c:	aa6080e7          	jalr	-1370(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    80207c50:	00026797          	auipc	a5,0x26
    80207c54:	2b078793          	addi	a5,a5,688 # 8022df00 <root>
    80207c58:	00f48a63          	beq	s1,a5,80207c6c <eput+0x38>
    80207c5c:	11649783          	lh	a5,278(s1)
    80207c60:	c791                	beqz	a5,80207c6c <eput+0x38>
    80207c62:	1184a703          	lw	a4,280(s1)
    80207c66:	4785                	li	a5,1
    80207c68:	02f70463          	beq	a4,a5,80207c90 <eput+0x5c>
    entry->ref--;
    80207c6c:	1184a783          	lw	a5,280(s1)
    80207c70:	37fd                	addiw	a5,a5,-1
    80207c72:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80207c76:	00026517          	auipc	a0,0x26
    80207c7a:	3f250513          	addi	a0,a0,1010 # 8022e068 <ecache>
    80207c7e:	ffff9097          	auipc	ra,0xffff9
    80207c82:	ac4080e7          	jalr	-1340(ra) # 80200742 <release>
}
    80207c86:	60e2                	ld	ra,24(sp)
    80207c88:	6442                	ld	s0,16(sp)
    80207c8a:	64a2                	ld	s1,8(sp)
    80207c8c:	6105                	addi	sp,sp,32
    80207c8e:	8082                	ret
    80207c90:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80207c92:	13848913          	addi	s2,s1,312
    80207c96:	854a                	mv	a0,s2
    80207c98:	ffffd097          	auipc	ra,0xffffd
    80207c9c:	8c2080e7          	jalr	-1854(ra) # 8020455a <acquiresleep>
        entry->next->prev = entry->prev;
    80207ca0:	1284b703          	ld	a4,296(s1)
    80207ca4:	1304b783          	ld	a5,304(s1)
    80207ca8:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    80207cac:	1284b703          	ld	a4,296(s1)
    80207cb0:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80207cb4:	00026797          	auipc	a5,0x26
    80207cb8:	22478793          	addi	a5,a5,548 # 8022ded8 <fat>
    80207cbc:	1507b703          	ld	a4,336(a5)
    80207cc0:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80207cc4:	00026697          	auipc	a3,0x26
    80207cc8:	23c68693          	addi	a3,a3,572 # 8022df00 <root>
    80207ccc:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80207cd0:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80207cd4:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80207cd8:	00026517          	auipc	a0,0x26
    80207cdc:	39050513          	addi	a0,a0,912 # 8022e068 <ecache>
    80207ce0:	ffff9097          	auipc	ra,0xffff9
    80207ce4:	a62080e7          	jalr	-1438(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80207ce8:	11649703          	lh	a4,278(s1)
    80207cec:	57fd                	li	a5,-1
    80207cee:	06f70463          	beq	a4,a5,80207d56 <eput+0x122>
            elock(entry->parent);
    80207cf2:	1204b503          	ld	a0,288(s1)
    80207cf6:	00000097          	auipc	ra,0x0
    80207cfa:	eba080e7          	jalr	-326(ra) # 80207bb0 <elock>
            eupdate(entry);
    80207cfe:	8526                	mv	a0,s1
    80207d00:	00000097          	auipc	ra,0x0
    80207d04:	c96080e7          	jalr	-874(ra) # 80207996 <eupdate>
            eunlock(entry->parent);
    80207d08:	1204b503          	ld	a0,288(s1)
    80207d0c:	00000097          	auipc	ra,0x0
    80207d10:	eda080e7          	jalr	-294(ra) # 80207be6 <eunlock>
        releasesleep(&entry->lock);
    80207d14:	854a                	mv	a0,s2
    80207d16:	ffffd097          	auipc	ra,0xffffd
    80207d1a:	89a080e7          	jalr	-1894(ra) # 802045b0 <releasesleep>
        struct dirent *eparent = entry->parent;
    80207d1e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80207d22:	00026517          	auipc	a0,0x26
    80207d26:	34650513          	addi	a0,a0,838 # 8022e068 <ecache>
    80207d2a:	ffff9097          	auipc	ra,0xffff9
    80207d2e:	9c4080e7          	jalr	-1596(ra) # 802006ee <acquire>
        entry->ref--;
    80207d32:	1184a783          	lw	a5,280(s1)
    80207d36:	37fd                	addiw	a5,a5,-1
    80207d38:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    80207d3c:	00026517          	auipc	a0,0x26
    80207d40:	32c50513          	addi	a0,a0,812 # 8022e068 <ecache>
    80207d44:	ffff9097          	auipc	ra,0xffff9
    80207d48:	9fe080e7          	jalr	-1538(ra) # 80200742 <release>
        if (entry->ref == 0) {
    80207d4c:	1184a783          	lw	a5,280(s1)
    80207d50:	cb89                	beqz	a5,80207d62 <eput+0x12e>
    80207d52:	6902                	ld	s2,0(sp)
    80207d54:	bf0d                	j	80207c86 <eput+0x52>
            etrunc(entry);
    80207d56:	8526                	mv	a0,s1
    80207d58:	00000097          	auipc	ra,0x0
    80207d5c:	dee080e7          	jalr	-530(ra) # 80207b46 <etrunc>
    80207d60:	bf55                	j	80207d14 <eput+0xe0>
            eput(eparent);
    80207d62:	854a                	mv	a0,s2
    80207d64:	00000097          	auipc	ra,0x0
    80207d68:	ed0080e7          	jalr	-304(ra) # 80207c34 <eput>
    80207d6c:	6902                	ld	s2,0(sp)
    80207d6e:	bf21                	j	80207c86 <eput+0x52>

0000000080207d70 <estat>:
{
    80207d70:	1141                	addi	sp,sp,-16
    80207d72:	e422                	sd	s0,8(sp)
    80207d74:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    80207d76:	11454783          	lbu	a5,276(a0)
    80207d7a:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    80207d7c:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80207d80:	10054783          	lbu	a5,256(a0)
    80207d84:	8bc1                	andi	a5,a5,16
    80207d86:	0017b793          	seqz	a5,a5
    80207d8a:	0785                	addi	a5,a5,1
    80207d8c:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    80207d8e:	4785                	li	a5,1
    80207d90:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    80207d92:	10856783          	lwu	a5,264(a0)
    80207d96:	f99c                	sd	a5,48(a1)
}
    80207d98:	6422                	ld	s0,8(sp)
    80207d9a:	0141                	addi	sp,sp,16
    80207d9c:	8082                	ret

0000000080207d9e <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80207d9e:	7119                	addi	sp,sp,-128
    80207da0:	fc86                	sd	ra,120(sp)
    80207da2:	f8a2                	sd	s0,112(sp)
    80207da4:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207da6:	10054783          	lbu	a5,256(a0)
    80207daa:	8bc1                	andi	a5,a5,16
    80207dac:	cf8d                	beqz	a5,80207de6 <enext+0x48>
    80207dae:	f4a6                	sd	s1,104(sp)
    80207db0:	f0ca                	sd	s2,96(sp)
    80207db2:	ecce                	sd	s3,88(sp)
    80207db4:	e4d6                	sd	s5,72(sp)
    80207db6:	892a                	mv	s2,a0
    80207db8:	89ae                	mv	s3,a1
    80207dba:	84b2                	mv	s1,a2
    80207dbc:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80207dbe:	11659783          	lh	a5,278(a1)
    80207dc2:	e3b9                	bnez	a5,80207e08 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    80207dc4:	01f67793          	andi	a5,a2,31
    80207dc8:	efa9                	bnez	a5,80207e22 <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80207dca:	11651703          	lh	a4,278(a0)
    80207dce:	4785                	li	a5,1
    80207dd0:	557d                	li	a0,-1
    80207dd2:	06f70563          	beq	a4,a5,80207e3c <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80207dd6:	74a6                	ld	s1,104(sp)
    80207dd8:	7906                	ld	s2,96(sp)
    80207dda:	69e6                	ld	s3,88(sp)
    80207ddc:	6aa6                	ld	s5,72(sp)
    80207dde:	70e6                	ld	ra,120(sp)
    80207de0:	7446                	ld	s0,112(sp)
    80207de2:	6109                	addi	sp,sp,128
    80207de4:	8082                	ret
    80207de6:	f4a6                	sd	s1,104(sp)
    80207de8:	f0ca                	sd	s2,96(sp)
    80207dea:	ecce                	sd	s3,88(sp)
    80207dec:	e8d2                	sd	s4,80(sp)
    80207dee:	e4d6                	sd	s5,72(sp)
    80207df0:	e0da                	sd	s6,64(sp)
    80207df2:	fc5e                	sd	s7,56(sp)
    80207df4:	f862                	sd	s8,48(sp)
    80207df6:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80207df8:	00003517          	auipc	a0,0x3
    80207dfc:	f9850513          	addi	a0,a0,-104 # 8020ad90 <etext+0xd90>
    80207e00:	ffff8097          	auipc	ra,0xffff8
    80207e04:	344080e7          	jalr	836(ra) # 80200144 <panic>
    80207e08:	e8d2                	sd	s4,80(sp)
    80207e0a:	e0da                	sd	s6,64(sp)
    80207e0c:	fc5e                	sd	s7,56(sp)
    80207e0e:	f862                	sd	s8,48(sp)
    80207e10:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    80207e12:	00003517          	auipc	a0,0x3
    80207e16:	f8e50513          	addi	a0,a0,-114 # 8020ada0 <etext+0xda0>
    80207e1a:	ffff8097          	auipc	ra,0xffff8
    80207e1e:	32a080e7          	jalr	810(ra) # 80200144 <panic>
    80207e22:	e8d2                	sd	s4,80(sp)
    80207e24:	e0da                	sd	s6,64(sp)
    80207e26:	fc5e                	sd	s7,56(sp)
    80207e28:	f862                	sd	s8,48(sp)
    80207e2a:	f466                	sd	s9,40(sp)
        panic("enext not align");
    80207e2c:	00003517          	auipc	a0,0x3
    80207e30:	f8450513          	addi	a0,a0,-124 # 8020adb0 <etext+0xdb0>
    80207e34:	ffff8097          	auipc	ra,0xffff8
    80207e38:	310080e7          	jalr	784(ra) # 80200144 <panic>
    80207e3c:	e8d2                	sd	s4,80(sp)
    80207e3e:	e0da                	sd	s6,64(sp)
    80207e40:	fc5e                	sd	s7,56(sp)
    80207e42:	f862                	sd	s8,48(sp)
    80207e44:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80207e46:	10000613          	li	a2,256
    80207e4a:	4581                	li	a1,0
    80207e4c:	854e                	mv	a0,s3
    80207e4e:	ffff9097          	auipc	ra,0xffff9
    80207e52:	93c080e7          	jalr	-1732(ra) # 8020078a <memset>
    int cnt = 0;
    80207e56:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207e58:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207e5a:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80207e5e:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207e62:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207e64:	a825                	j	80207e9c <enext+0xfe>
            cnt++;
    80207e66:	2b05                	addiw	s6,s6,1
            continue;
    80207e68:	a805                	j	80207e98 <enext+0xfa>
            *count = cnt;
    80207e6a:	016aa023          	sw	s6,0(s5)
            return 0;
    80207e6e:	4501                	li	a0,0
    80207e70:	6a46                	ld	s4,80(sp)
    80207e72:	6b06                	ld	s6,64(sp)
    80207e74:	7be2                	ld	s7,56(sp)
    80207e76:	7c42                	ld	s8,48(sp)
    80207e78:	7ca2                	ld	s9,40(sp)
    80207e7a:	bfb1                	j	80207dd6 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80207e7c:	fff7079b          	addiw	a5,a4,-1
    80207e80:	0017951b          	slliw	a0,a5,0x1
    80207e84:	9d3d                	addw	a0,a0,a5
    80207e86:	0025151b          	slliw	a0,a0,0x2
    80207e8a:	9d3d                	addw	a0,a0,a5
    80207e8c:	85d2                	mv	a1,s4
    80207e8e:	954e                	add	a0,a0,s3
    80207e90:	fffff097          	auipc	ra,0xfffff
    80207e94:	134080e7          	jalr	308(ra) # 80206fc4 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207e98:	0204849b          	addiw	s1,s1,32
    80207e9c:	4601                	li	a2,0
    80207e9e:	85a6                	mv	a1,s1
    80207ea0:	854a                	mv	a0,s2
    80207ea2:	fffff097          	auipc	ra,0xfffff
    80207ea6:	d82080e7          	jalr	-638(ra) # 80206c24 <reloc_clus>
    80207eaa:	0b750363          	beq	a0,s7,80207f50 <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207eae:	02000793          	li	a5,32
    80207eb2:	0005071b          	sext.w	a4,a0
    80207eb6:	86d2                	mv	a3,s4
    80207eb8:	4601                	li	a2,0
    80207eba:	4581                	li	a1,0
    80207ebc:	10c92503          	lw	a0,268(s2)
    80207ec0:	fffff097          	auipc	ra,0xfffff
    80207ec4:	e74080e7          	jalr	-396(ra) # 80206d34 <rw_clus>
    80207ec8:	2501                	sext.w	a0,a0
    80207eca:	02000793          	li	a5,32
    80207ece:	08f51763          	bne	a0,a5,80207f5c <enext+0x1be>
    80207ed2:	f8044783          	lbu	a5,-128(s0)
    80207ed6:	cbd1                	beqz	a5,80207f6a <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80207ed8:	f98787e3          	beq	a5,s8,80207e66 <enext+0xc8>
        } else if (cnt) {
    80207edc:	f80b17e3          	bnez	s6,80207e6a <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207ee0:	f8b44703          	lbu	a4,-117(s0)
    80207ee4:	01971d63          	bne	a4,s9,80207efe <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80207ee8:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207eec:	0407f793          	andi	a5,a5,64
    80207ef0:	d7d1                	beqz	a5,80207e7c <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207ef2:	0017079b          	addiw	a5,a4,1
    80207ef6:	00faa023          	sw	a5,0(s5)
                count = 0;
    80207efa:	4a81                	li	s5,0
    80207efc:	b741                	j	80207e7c <enext+0xde>
            if (count) {
    80207efe:	000a8c63          	beqz	s5,80207f16 <enext+0x178>
                *count = 1;
    80207f02:	4785                	li	a5,1
    80207f04:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80207f08:	f8040593          	addi	a1,s0,-128
    80207f0c:	854e                	mv	a0,s3
    80207f0e:	fffff097          	auipc	ra,0xfffff
    80207f12:	0b6080e7          	jalr	182(ra) # 80206fc4 <read_entry_name>
    entry->attribute = d->sne.attr;
    80207f16:	f8b44783          	lbu	a5,-117(s0)
    80207f1a:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80207f1e:	f9445783          	lhu	a5,-108(s0)
    80207f22:	0107979b          	slliw	a5,a5,0x10
    80207f26:	f9a45703          	lhu	a4,-102(s0)
    80207f2a:	8fd9                	or	a5,a5,a4
    80207f2c:	2781                	sext.w	a5,a5
    80207f2e:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207f32:	f9c42703          	lw	a4,-100(s0)
    80207f36:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80207f3a:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80207f3e:	1009a823          	sw	zero,272(s3)
            return 1;
    80207f42:	4505                	li	a0,1
}
    80207f44:	6a46                	ld	s4,80(sp)
    80207f46:	6b06                	ld	s6,64(sp)
    80207f48:	7be2                	ld	s7,56(sp)
    80207f4a:	7c42                	ld	s8,48(sp)
    80207f4c:	7ca2                	ld	s9,40(sp)
    80207f4e:	b561                	j	80207dd6 <enext+0x38>
    80207f50:	6a46                	ld	s4,80(sp)
    80207f52:	6b06                	ld	s6,64(sp)
    80207f54:	7be2                	ld	s7,56(sp)
    80207f56:	7c42                	ld	s8,48(sp)
    80207f58:	7ca2                	ld	s9,40(sp)
    80207f5a:	bdb5                	j	80207dd6 <enext+0x38>
            return -1;
    80207f5c:	557d                	li	a0,-1
    80207f5e:	6a46                	ld	s4,80(sp)
    80207f60:	6b06                	ld	s6,64(sp)
    80207f62:	7be2                	ld	s7,56(sp)
    80207f64:	7c42                	ld	s8,48(sp)
    80207f66:	7ca2                	ld	s9,40(sp)
    80207f68:	b5bd                	j	80207dd6 <enext+0x38>
    80207f6a:	557d                	li	a0,-1
    80207f6c:	6a46                	ld	s4,80(sp)
    80207f6e:	6b06                	ld	s6,64(sp)
    80207f70:	7be2                	ld	s7,56(sp)
    80207f72:	7c42                	ld	s8,48(sp)
    80207f74:	7ca2                	ld	s9,40(sp)
    80207f76:	b585                	j	80207dd6 <enext+0x38>

0000000080207f78 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80207f78:	711d                	addi	sp,sp,-96
    80207f7a:	ec86                	sd	ra,88(sp)
    80207f7c:	e8a2                	sd	s0,80(sp)
    80207f7e:	e4a6                	sd	s1,72(sp)
    80207f80:	e0ca                	sd	s2,64(sp)
    80207f82:	fc4e                	sd	s3,56(sp)
    80207f84:	f456                	sd	s5,40(sp)
    80207f86:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207f88:	10054783          	lbu	a5,256(a0)
    80207f8c:	8bc1                	andi	a5,a5,16
    80207f8e:	cbb1                	beqz	a5,80207fe2 <dirlookup+0x6a>
    80207f90:	84aa                	mv	s1,a0
    80207f92:	89ae                	mv	s3,a1
    80207f94:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80207f96:	0ff00613          	li	a2,255
    80207f9a:	00003597          	auipc	a1,0x3
    80207f9e:	e3e58593          	addi	a1,a1,-450 # 8020add8 <etext+0xdd8>
    80207fa2:	854e                	mv	a0,s3
    80207fa4:	ffff9097          	auipc	ra,0xffff9
    80207fa8:	8be080e7          	jalr	-1858(ra) # 80200862 <strncmp>
    80207fac:	c531                	beqz	a0,80207ff8 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80207fae:	0ff00613          	li	a2,255
    80207fb2:	00003597          	auipc	a1,0x3
    80207fb6:	e2e58593          	addi	a1,a1,-466 # 8020ade0 <etext+0xde0>
    80207fba:	854e                	mv	a0,s3
    80207fbc:	ffff9097          	auipc	ra,0xffff9
    80207fc0:	8a6080e7          	jalr	-1882(ra) # 80200862 <strncmp>
    80207fc4:	e125                	bnez	a0,80208024 <dirlookup+0xac>
        if (dp == &root) {
    80207fc6:	00026797          	auipc	a5,0x26
    80207fca:	f3a78793          	addi	a5,a5,-198 # 8022df00 <root>
    80207fce:	04f48463          	beq	s1,a5,80208016 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80207fd2:	1204b503          	ld	a0,288(s1)
    80207fd6:	00000097          	auipc	ra,0x0
    80207fda:	97c080e7          	jalr	-1668(ra) # 80207952 <edup>
    80207fde:	892a                	mv	s2,a0
    80207fe0:	a015                	j	80208004 <dirlookup+0x8c>
    80207fe2:	f852                	sd	s4,48(sp)
    80207fe4:	f05a                	sd	s6,32(sp)
    80207fe6:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80207fe8:	00003517          	auipc	a0,0x3
    80207fec:	dd850513          	addi	a0,a0,-552 # 8020adc0 <etext+0xdc0>
    80207ff0:	ffff8097          	auipc	ra,0xffff8
    80207ff4:	154080e7          	jalr	340(ra) # 80200144 <panic>
        return edup(dp);
    80207ff8:	8526                	mv	a0,s1
    80207ffa:	00000097          	auipc	ra,0x0
    80207ffe:	958080e7          	jalr	-1704(ra) # 80207952 <edup>
    80208002:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80208004:	854a                	mv	a0,s2
    80208006:	60e6                	ld	ra,88(sp)
    80208008:	6446                	ld	s0,80(sp)
    8020800a:	64a6                	ld	s1,72(sp)
    8020800c:	6906                	ld	s2,64(sp)
    8020800e:	79e2                	ld	s3,56(sp)
    80208010:	7aa2                	ld	s5,40(sp)
    80208012:	6125                	addi	sp,sp,96
    80208014:	8082                	ret
            return edup(&root);
    80208016:	853e                	mv	a0,a5
    80208018:	00000097          	auipc	ra,0x0
    8020801c:	93a080e7          	jalr	-1734(ra) # 80207952 <edup>
    80208020:	892a                	mv	s2,a0
    80208022:	b7cd                	j	80208004 <dirlookup+0x8c>
    if (dp->valid != 1) {
    80208024:	11649703          	lh	a4,278(s1)
    80208028:	4785                	li	a5,1
        return NULL;
    8020802a:	4901                	li	s2,0
    if (dp->valid != 1) {
    8020802c:	fcf71ce3          	bne	a4,a5,80208004 <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80208030:	85ce                	mv	a1,s3
    80208032:	8526                	mv	a0,s1
    80208034:	fffff097          	auipc	ra,0xfffff
    80208038:	e7a080e7          	jalr	-390(ra) # 80206eae <eget>
    8020803c:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    8020803e:	11651703          	lh	a4,278(a0)
    80208042:	4785                	li	a5,1
    80208044:	fcf700e3          	beq	a4,a5,80208004 <dirlookup+0x8c>
    80208048:	f852                	sd	s4,48(sp)
    8020804a:	f05a                	sd	s6,32(sp)
    8020804c:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    8020804e:	854e                	mv	a0,s3
    80208050:	ffff9097          	auipc	ra,0xffff9
    80208054:	8b6080e7          	jalr	-1866(ra) # 80200906 <strlen>
    int count = 0;
    80208058:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    8020805c:	4601                	li	a2,0
    8020805e:	4581                	li	a1,0
    80208060:	8526                	mv	a0,s1
    80208062:	fffff097          	auipc	ra,0xfffff
    80208066:	bc2080e7          	jalr	-1086(ra) # 80206c24 <reloc_clus>
    uint off = 0;
    8020806a:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    8020806c:	fac40b93          	addi	s7,s0,-84
    80208070:	5b7d                	li	s6,-1
    80208072:	86de                	mv	a3,s7
    80208074:	8652                	mv	a2,s4
    80208076:	85ca                	mv	a1,s2
    80208078:	8526                	mv	a0,s1
    8020807a:	00000097          	auipc	ra,0x0
    8020807e:	d24080e7          	jalr	-732(ra) # 80207d9e <enext>
    80208082:	05650263          	beq	a0,s6,802080c6 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80208086:	0ff00613          	li	a2,255
    8020808a:	85ca                	mv	a1,s2
    8020808c:	854e                	mv	a0,s3
    8020808e:	ffff8097          	auipc	ra,0xffff8
    80208092:	7d4080e7          	jalr	2004(ra) # 80200862 <strncmp>
    80208096:	c901                	beqz	a0,802080a6 <dirlookup+0x12e>
        off += count << 5;
    80208098:	fac42783          	lw	a5,-84(s0)
    8020809c:	0057979b          	slliw	a5,a5,0x5
    802080a0:	01478a3b          	addw	s4,a5,s4
    802080a4:	b7f9                	j	80208072 <dirlookup+0xfa>
            ep->parent = edup(dp);
    802080a6:	8526                	mv	a0,s1
    802080a8:	00000097          	auipc	ra,0x0
    802080ac:	8aa080e7          	jalr	-1878(ra) # 80207952 <edup>
    802080b0:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    802080b4:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    802080b8:	4785                	li	a5,1
    802080ba:	10f91b23          	sh	a5,278(s2)
            return ep;
    802080be:	7a42                	ld	s4,48(sp)
    802080c0:	7b02                	ld	s6,32(sp)
    802080c2:	6be2                	ld	s7,24(sp)
    802080c4:	b781                	j	80208004 <dirlookup+0x8c>
    if (poff) {
    802080c6:	000a8463          	beqz	s5,802080ce <dirlookup+0x156>
        *poff = off;
    802080ca:	014aa023          	sw	s4,0(s5)
    eput(ep);
    802080ce:	854a                	mv	a0,s2
    802080d0:	00000097          	auipc	ra,0x0
    802080d4:	b64080e7          	jalr	-1180(ra) # 80207c34 <eput>
    return NULL;
    802080d8:	4901                	li	s2,0
    802080da:	7a42                	ld	s4,48(sp)
    802080dc:	7b02                	ld	s6,32(sp)
    802080de:	6be2                	ld	s7,24(sp)
    802080e0:	b715                	j	80208004 <dirlookup+0x8c>

00000000802080e2 <ealloc>:
{
    802080e2:	715d                	addi	sp,sp,-80
    802080e4:	e486                	sd	ra,72(sp)
    802080e6:	e0a2                	sd	s0,64(sp)
    802080e8:	f84a                	sd	s2,48(sp)
    802080ea:	0880                	addi	s0,sp,80
    802080ec:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    802080ee:	10054783          	lbu	a5,256(a0)
    802080f2:	8bc1                	andi	a5,a5,16
    802080f4:	cba1                	beqz	a5,80208144 <ealloc+0x62>
    802080f6:	fc26                	sd	s1,56(sp)
    802080f8:	f052                	sd	s4,32(sp)
    802080fa:	852e                	mv	a0,a1
    802080fc:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    802080fe:	11691703          	lh	a4,278(s2)
    80208102:	4785                	li	a5,1
        return NULL;
    80208104:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80208106:	02f71763          	bne	a4,a5,80208134 <ealloc+0x52>
    8020810a:	f44e                	sd	s3,40(sp)
    8020810c:	fffff097          	auipc	ra,0xfffff
    80208110:	3ac080e7          	jalr	940(ra) # 802074b8 <formatname>
    80208114:	89aa                	mv	s3,a0
    80208116:	10050c63          	beqz	a0,8020822e <ealloc+0x14c>
    uint off = 0;
    8020811a:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    8020811e:	fbc40613          	addi	a2,s0,-68
    80208122:	85aa                	mv	a1,a0
    80208124:	854a                	mv	a0,s2
    80208126:	00000097          	auipc	ra,0x0
    8020812a:	e52080e7          	jalr	-430(ra) # 80207f78 <dirlookup>
    8020812e:	84aa                	mv	s1,a0
    80208130:	c515                	beqz	a0,8020815c <ealloc+0x7a>
    80208132:	79a2                	ld	s3,40(sp)
}
    80208134:	8526                	mv	a0,s1
    80208136:	74e2                	ld	s1,56(sp)
    80208138:	7a02                	ld	s4,32(sp)
    8020813a:	60a6                	ld	ra,72(sp)
    8020813c:	6406                	ld	s0,64(sp)
    8020813e:	7942                	ld	s2,48(sp)
    80208140:	6161                	addi	sp,sp,80
    80208142:	8082                	ret
    80208144:	fc26                	sd	s1,56(sp)
    80208146:	f44e                	sd	s3,40(sp)
    80208148:	f052                	sd	s4,32(sp)
    8020814a:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    8020814c:	00003517          	auipc	a0,0x3
    80208150:	c9c50513          	addi	a0,a0,-868 # 8020ade8 <etext+0xde8>
    80208154:	ffff8097          	auipc	ra,0xffff8
    80208158:	ff0080e7          	jalr	-16(ra) # 80200144 <panic>
    8020815c:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    8020815e:	85ce                	mv	a1,s3
    80208160:	854a                	mv	a0,s2
    80208162:	fffff097          	auipc	ra,0xfffff
    80208166:	d4c080e7          	jalr	-692(ra) # 80206eae <eget>
    8020816a:	84aa                	mv	s1,a0
    elock(ep);
    8020816c:	00000097          	auipc	ra,0x0
    80208170:	a44080e7          	jalr	-1468(ra) # 80207bb0 <elock>
    ep->attribute = attr;
    80208174:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80208178:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    8020817c:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80208180:	854a                	mv	a0,s2
    80208182:	fffff097          	auipc	ra,0xfffff
    80208186:	7d0080e7          	jalr	2000(ra) # 80207952 <edup>
    8020818a:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    8020818e:	fbc42a83          	lw	s5,-68(s0)
    80208192:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80208196:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    8020819a:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    8020819e:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    802081a2:	0ff00613          	li	a2,255
    802081a6:	85ce                	mv	a1,s3
    802081a8:	8526                	mv	a0,s1
    802081aa:	ffff8097          	auipc	ra,0xffff8
    802081ae:	6ee080e7          	jalr	1774(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    802081b2:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    802081b6:	47c1                	li	a5,16
    802081b8:	02fa0a63          	beq	s4,a5,802081ec <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    802081bc:	1004c783          	lbu	a5,256(s1)
    802081c0:	0207e793          	ori	a5,a5,32
    802081c4:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    802081c8:	8656                	mv	a2,s5
    802081ca:	85a6                	mv	a1,s1
    802081cc:	854a                	mv	a0,s2
    802081ce:	fffff097          	auipc	ra,0xfffff
    802081d2:	3aa080e7          	jalr	938(ra) # 80207578 <emake>
    ep->valid = 1;
    802081d6:	4785                	li	a5,1
    802081d8:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    802081dc:	8526                	mv	a0,s1
    802081de:	00000097          	auipc	ra,0x0
    802081e2:	a08080e7          	jalr	-1528(ra) # 80207be6 <eunlock>
    return ep;
    802081e6:	79a2                	ld	s3,40(sp)
    802081e8:	6ae2                	ld	s5,24(sp)
    802081ea:	b7a9                	j	80208134 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    802081ec:	1004c783          	lbu	a5,256(s1)
    802081f0:	0107e793          	ori	a5,a5,16
    802081f4:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    802081f8:	11494503          	lbu	a0,276(s2)
    802081fc:	fffff097          	auipc	ra,0xfffff
    80208200:	868080e7          	jalr	-1944(ra) # 80206a64 <alloc_clus>
    80208204:	2501                	sext.w	a0,a0
    80208206:	10a4a223          	sw	a0,260(s1)
    8020820a:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    8020820e:	4601                	li	a2,0
    80208210:	85a6                	mv	a1,s1
    80208212:	8526                	mv	a0,s1
    80208214:	fffff097          	auipc	ra,0xfffff
    80208218:	364080e7          	jalr	868(ra) # 80207578 <emake>
        emake(ep, dp, 32);
    8020821c:	02000613          	li	a2,32
    80208220:	85ca                	mv	a1,s2
    80208222:	8526                	mv	a0,s1
    80208224:	fffff097          	auipc	ra,0xfffff
    80208228:	354080e7          	jalr	852(ra) # 80207578 <emake>
    8020822c:	bf71                	j	802081c8 <ealloc+0xe6>
        return NULL;
    8020822e:	84aa                	mv	s1,a0
    80208230:	79a2                	ld	s3,40(sp)
    80208232:	b709                	j	80208134 <ealloc+0x52>

0000000080208234 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80208234:	715d                	addi	sp,sp,-80
    80208236:	e486                	sd	ra,72(sp)
    80208238:	e0a2                	sd	s0,64(sp)
    8020823a:	fc26                	sd	s1,56(sp)
    8020823c:	f44e                	sd	s3,40(sp)
    8020823e:	ec56                	sd	s5,24(sp)
    80208240:	e85a                	sd	s6,16(sp)
    80208242:	0880                	addi	s0,sp,80
    80208244:	84aa                	mv	s1,a0
    80208246:	8b2e                	mv	s6,a1
    80208248:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    8020824a:	00054783          	lbu	a5,0(a0)
    8020824e:	02f00713          	li	a4,47
    80208252:	02e78a63          	beq	a5,a4,80208286 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80208256:	4981                	li	s3,0
    } else if (*path != '\0') {
    80208258:	c7a5                	beqz	a5,802082c0 <lookup_path+0x8c>
    8020825a:	f84a                	sd	s2,48(sp)
    8020825c:	f052                	sd	s4,32(sp)
    8020825e:	e45e                	sd	s7,8(sp)
    80208260:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80208262:	ffffa097          	auipc	ra,0xffffa
    80208266:	ace080e7          	jalr	-1330(ra) # 80201d30 <myproc>
    8020826a:	15853503          	ld	a0,344(a0)
    8020826e:	fffff097          	auipc	ra,0xfffff
    80208272:	6e4080e7          	jalr	1764(ra) # 80207952 <edup>
    80208276:	89aa                	mv	s3,a0
    while (*path == '/') {
    80208278:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    8020827c:	0ff00b93          	li	s7,255
    80208280:	0ff00c13          	li	s8,255
    80208284:	a8f5                	j	80208380 <lookup_path+0x14c>
    80208286:	f84a                	sd	s2,48(sp)
    80208288:	f052                	sd	s4,32(sp)
    8020828a:	e45e                	sd	s7,8(sp)
    8020828c:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    8020828e:	00026517          	auipc	a0,0x26
    80208292:	c7250513          	addi	a0,a0,-910 # 8022df00 <root>
    80208296:	fffff097          	auipc	ra,0xfffff
    8020829a:	6bc080e7          	jalr	1724(ra) # 80207952 <edup>
    8020829e:	89aa                	mv	s3,a0
    802082a0:	bfe1                	j	80208278 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    802082a2:	854e                	mv	a0,s3
    802082a4:	00000097          	auipc	ra,0x0
    802082a8:	942080e7          	jalr	-1726(ra) # 80207be6 <eunlock>
            eput(entry);
    802082ac:	854e                	mv	a0,s3
    802082ae:	00000097          	auipc	ra,0x0
    802082b2:	986080e7          	jalr	-1658(ra) # 80207c34 <eput>
            return NULL;
    802082b6:	4981                	li	s3,0
    802082b8:	7942                	ld	s2,48(sp)
    802082ba:	7a02                	ld	s4,32(sp)
    802082bc:	6ba2                	ld	s7,8(sp)
    802082be:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    802082c0:	854e                	mv	a0,s3
    802082c2:	60a6                	ld	ra,72(sp)
    802082c4:	6406                	ld	s0,64(sp)
    802082c6:	74e2                	ld	s1,56(sp)
    802082c8:	79a2                	ld	s3,40(sp)
    802082ca:	6ae2                	ld	s5,24(sp)
    802082cc:	6b42                	ld	s6,16(sp)
    802082ce:	6161                	addi	sp,sp,80
    802082d0:	8082                	ret
            eunlock(entry);
    802082d2:	854e                	mv	a0,s3
    802082d4:	00000097          	auipc	ra,0x0
    802082d8:	912080e7          	jalr	-1774(ra) # 80207be6 <eunlock>
            return entry;
    802082dc:	7942                	ld	s2,48(sp)
    802082de:	7a02                	ld	s4,32(sp)
    802082e0:	6ba2                	ld	s7,8(sp)
    802082e2:	6c02                	ld	s8,0(sp)
    802082e4:	bff1                	j	802082c0 <lookup_path+0x8c>
            eunlock(entry);
    802082e6:	854e                	mv	a0,s3
    802082e8:	00000097          	auipc	ra,0x0
    802082ec:	8fe080e7          	jalr	-1794(ra) # 80207be6 <eunlock>
            eput(entry);
    802082f0:	854e                	mv	a0,s3
    802082f2:	00000097          	auipc	ra,0x0
    802082f6:	942080e7          	jalr	-1726(ra) # 80207c34 <eput>
            return NULL;
    802082fa:	89d2                	mv	s3,s4
    802082fc:	7942                	ld	s2,48(sp)
    802082fe:	7a02                	ld	s4,32(sp)
    80208300:	6ba2                	ld	s7,8(sp)
    80208302:	6c02                	ld	s8,0(sp)
    80208304:	bf75                	j	802082c0 <lookup_path+0x8c>
    int len = path - s;
    80208306:	40b487b3          	sub	a5,s1,a1
    8020830a:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    8020830c:	2781                	sext.w	a5,a5
    8020830e:	00fbd363          	bge	s7,a5,80208314 <lookup_path+0xe0>
    80208312:	8662                	mv	a2,s8
    80208314:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80208318:	97d6                	add	a5,a5,s5
    8020831a:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    8020831e:	2601                	sext.w	a2,a2
    80208320:	8556                	mv	a0,s5
    80208322:	ffff8097          	auipc	ra,0xffff8
    80208326:	4c4080e7          	jalr	1220(ra) # 802007e6 <memmove>
    while (*path == '/') {
    8020832a:	0004c783          	lbu	a5,0(s1)
    8020832e:	01279763          	bne	a5,s2,8020833c <lookup_path+0x108>
        path++;
    80208332:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80208334:	0004c783          	lbu	a5,0(s1)
    80208338:	ff278de3          	beq	a5,s2,80208332 <lookup_path+0xfe>
        elock(entry);
    8020833c:	854e                	mv	a0,s3
    8020833e:	00000097          	auipc	ra,0x0
    80208342:	872080e7          	jalr	-1934(ra) # 80207bb0 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80208346:	1009c783          	lbu	a5,256(s3)
    8020834a:	8bc1                	andi	a5,a5,16
    8020834c:	dbb9                	beqz	a5,802082a2 <lookup_path+0x6e>
        if (parent && *path == '\0') {
    8020834e:	000b0563          	beqz	s6,80208358 <lookup_path+0x124>
    80208352:	0004c783          	lbu	a5,0(s1)
    80208356:	dfb5                	beqz	a5,802082d2 <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80208358:	4601                	li	a2,0
    8020835a:	85d6                	mv	a1,s5
    8020835c:	854e                	mv	a0,s3
    8020835e:	00000097          	auipc	ra,0x0
    80208362:	c1a080e7          	jalr	-998(ra) # 80207f78 <dirlookup>
    80208366:	8a2a                	mv	s4,a0
    80208368:	dd3d                	beqz	a0,802082e6 <lookup_path+0xb2>
        eunlock(entry);
    8020836a:	854e                	mv	a0,s3
    8020836c:	00000097          	auipc	ra,0x0
    80208370:	87a080e7          	jalr	-1926(ra) # 80207be6 <eunlock>
        eput(entry);
    80208374:	854e                	mv	a0,s3
    80208376:	00000097          	auipc	ra,0x0
    8020837a:	8be080e7          	jalr	-1858(ra) # 80207c34 <eput>
        entry = next;
    8020837e:	89d2                	mv	s3,s4
    while (*path == '/') {
    80208380:	0004c783          	lbu	a5,0(s1)
    80208384:	05279463          	bne	a5,s2,802083cc <lookup_path+0x198>
        path++;
    80208388:	0485                	addi	s1,s1,1
    while (*path == '/') {
    8020838a:	0004c783          	lbu	a5,0(s1)
    8020838e:	ff278de3          	beq	a5,s2,80208388 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80208392:	cb99                	beqz	a5,802083a8 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80208394:	85a6                	mv	a1,s1
    80208396:	f72788e3          	beq	a5,s2,80208306 <lookup_path+0xd2>
    8020839a:	d7b5                	beqz	a5,80208306 <lookup_path+0xd2>
        path++;
    8020839c:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    8020839e:	0004c783          	lbu	a5,0(s1)
    802083a2:	ff279ce3          	bne	a5,s2,8020839a <lookup_path+0x166>
    802083a6:	b785                	j	80208306 <lookup_path+0xd2>
    if (parent) {
    802083a8:	000b1763          	bnez	s6,802083b6 <lookup_path+0x182>
    802083ac:	7942                	ld	s2,48(sp)
    802083ae:	7a02                	ld	s4,32(sp)
    802083b0:	6ba2                	ld	s7,8(sp)
    802083b2:	6c02                	ld	s8,0(sp)
    802083b4:	b731                	j	802082c0 <lookup_path+0x8c>
        eput(entry);
    802083b6:	854e                	mv	a0,s3
    802083b8:	00000097          	auipc	ra,0x0
    802083bc:	87c080e7          	jalr	-1924(ra) # 80207c34 <eput>
        return NULL;
    802083c0:	4981                	li	s3,0
    802083c2:	7942                	ld	s2,48(sp)
    802083c4:	7a02                	ld	s4,32(sp)
    802083c6:	6ba2                	ld	s7,8(sp)
    802083c8:	6c02                	ld	s8,0(sp)
    802083ca:	bddd                	j	802082c0 <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    802083cc:	dff1                	beqz	a5,802083a8 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    802083ce:	0004c783          	lbu	a5,0(s1)
    802083d2:	85a6                	mv	a1,s1
    802083d4:	b7d9                	j	8020839a <lookup_path+0x166>

00000000802083d6 <ename>:

struct dirent *ename(char *path)
{
    802083d6:	716d                	addi	sp,sp,-272
    802083d8:	e606                	sd	ra,264(sp)
    802083da:	e222                	sd	s0,256(sp)
    802083dc:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    802083de:	ef040613          	addi	a2,s0,-272
    802083e2:	4581                	li	a1,0
    802083e4:	00000097          	auipc	ra,0x0
    802083e8:	e50080e7          	jalr	-432(ra) # 80208234 <lookup_path>
}
    802083ec:	60b2                	ld	ra,264(sp)
    802083ee:	6412                	ld	s0,256(sp)
    802083f0:	6151                	addi	sp,sp,272
    802083f2:	8082                	ret

00000000802083f4 <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    802083f4:	1141                	addi	sp,sp,-16
    802083f6:	e406                	sd	ra,8(sp)
    802083f8:	e022                	sd	s0,0(sp)
    802083fa:	0800                	addi	s0,sp,16
    802083fc:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    802083fe:	4585                	li	a1,1
    80208400:	00000097          	auipc	ra,0x0
    80208404:	e34080e7          	jalr	-460(ra) # 80208234 <lookup_path>
}
    80208408:	60a2                	ld	ra,8(sp)
    8020840a:	6402                	ld	s0,0(sp)
    8020840c:	0141                	addi	sp,sp,16
    8020840e:	8082                	ret

0000000080208410 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80208410:	1141                	addi	sp,sp,-16
    80208412:	e422                	sd	s0,8(sp)
    80208414:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80208416:	00fc37b7          	lui	a5,0xfc3
    8020841a:	07ba                	slli	a5,a5,0xe
    8020841c:	4705                	li	a4,1
    8020841e:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80208420:	00fc37b7          	lui	a5,0xfc3
    80208424:	07ba                	slli	a5,a5,0xe
    80208426:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80208428:	6422                	ld	s0,8(sp)
    8020842a:	0141                	addi	sp,sp,16
    8020842c:	8082                	ret

000000008020842e <plicinithart>:

void
plicinithart(void)
{
    8020842e:	1141                	addi	sp,sp,-16
    80208430:	e406                	sd	ra,8(sp)
    80208432:	e022                	sd	s0,0(sp)
    80208434:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80208436:	ffffa097          	auipc	ra,0xffffa
    8020843a:	8ce080e7          	jalr	-1842(ra) # 80201d04 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    8020843e:	0085171b          	slliw	a4,a0,0x8
    80208442:	01f867b7          	lui	a5,0x1f86
    80208446:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80208448:	07b6                	slli	a5,a5,0xd
    8020844a:	97ba                	add	a5,a5,a4
    8020844c:	40200713          	li	a4,1026
    80208450:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80208454:	00d5151b          	slliw	a0,a0,0xd
    80208458:	03f0c7b7          	lui	a5,0x3f0c
    8020845c:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80208460:	07b2                	slli	a5,a5,0xc
    80208462:	97aa                	add	a5,a5,a0
    80208464:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80208468:	60a2                	ld	ra,8(sp)
    8020846a:	6402                	ld	s0,0(sp)
    8020846c:	0141                	addi	sp,sp,16
    8020846e:	8082                	ret

0000000080208470 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80208470:	1141                	addi	sp,sp,-16
    80208472:	e406                	sd	ra,8(sp)
    80208474:	e022                	sd	s0,0(sp)
    80208476:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80208478:	ffffa097          	auipc	ra,0xffffa
    8020847c:	88c080e7          	jalr	-1908(ra) # 80201d04 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80208480:	00d5151b          	slliw	a0,a0,0xd
    80208484:	03f0c7b7          	lui	a5,0x3f0c
    80208488:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    8020848c:	07b2                	slli	a5,a5,0xc
    8020848e:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80208490:	43c8                	lw	a0,4(a5)
    80208492:	60a2                	ld	ra,8(sp)
    80208494:	6402                	ld	s0,0(sp)
    80208496:	0141                	addi	sp,sp,16
    80208498:	8082                	ret

000000008020849a <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    8020849a:	1101                	addi	sp,sp,-32
    8020849c:	ec06                	sd	ra,24(sp)
    8020849e:	e822                	sd	s0,16(sp)
    802084a0:	e426                	sd	s1,8(sp)
    802084a2:	1000                	addi	s0,sp,32
    802084a4:	84aa                	mv	s1,a0
  int hart = cpuid();
    802084a6:	ffffa097          	auipc	ra,0xffffa
    802084aa:	85e080e7          	jalr	-1954(ra) # 80201d04 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    802084ae:	00d5151b          	slliw	a0,a0,0xd
    802084b2:	03f0c7b7          	lui	a5,0x3f0c
    802084b6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802084ba:	07b2                	slli	a5,a5,0xc
    802084bc:	97aa                	add	a5,a5,a0
    802084be:	c3c4                	sw	s1,4(a5)
  #endif
}
    802084c0:	60e2                	ld	ra,24(sp)
    802084c2:	6442                	ld	s0,16(sp)
    802084c4:	64a2                	ld	s1,8(sp)
    802084c6:	6105                	addi	sp,sp,32
    802084c8:	8082                	ret

00000000802084ca <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    802084ca:	715d                	addi	sp,sp,-80
    802084cc:	e486                	sd	ra,72(sp)
    802084ce:	e0a2                	sd	s0,64(sp)
    802084d0:	fc26                	sd	s1,56(sp)
    802084d2:	f84a                	sd	s2,48(sp)
    802084d4:	f44e                	sd	s3,40(sp)
    802084d6:	f052                	sd	s4,32(sp)
    802084d8:	0880                	addi	s0,sp,80
    802084da:	8a2a                	mv	s4,a0
    802084dc:	84ae                	mv	s1,a1
    802084de:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    802084e0:	0002a517          	auipc	a0,0x2a
    802084e4:	1f050513          	addi	a0,a0,496 # 802326d0 <cons>
    802084e8:	ffff8097          	auipc	ra,0xffff8
    802084ec:	206080e7          	jalr	518(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    802084f0:	05305263          	blez	s3,80208534 <consolewrite+0x6a>
    802084f4:	ec56                	sd	s5,24(sp)
    802084f6:	e85a                	sd	s6,16(sp)
    802084f8:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    802084fa:	fbf40b13          	addi	s6,s0,-65
    802084fe:	5afd                	li	s5,-1
    80208500:	4685                	li	a3,1
    80208502:	8626                	mv	a2,s1
    80208504:	85d2                	mv	a1,s4
    80208506:	855a                	mv	a0,s6
    80208508:	ffffa097          	auipc	ra,0xffffa
    8020850c:	53a080e7          	jalr	1338(ra) # 80202a42 <either_copyin>
    80208510:	03550463          	beq	a0,s5,80208538 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80208514:	fbf44503          	lbu	a0,-65(s0)
    80208518:	4581                	li	a1,0
    8020851a:	4601                	li	a2,0
    8020851c:	4681                	li	a3,0
    8020851e:	4885                	li	a7,1
    80208520:	00000073          	ecall
  for(i = 0; i < n; i++){
    80208524:	2905                	addiw	s2,s2,1
    80208526:	0485                	addi	s1,s1,1
    80208528:	fd299ce3          	bne	s3,s2,80208500 <consolewrite+0x36>
    8020852c:	894e                	mv	s2,s3
    8020852e:	6ae2                	ld	s5,24(sp)
    80208530:	6b42                	ld	s6,16(sp)
    80208532:	a029                	j	8020853c <consolewrite+0x72>
    80208534:	4901                	li	s2,0
    80208536:	a019                	j	8020853c <consolewrite+0x72>
    80208538:	6ae2                	ld	s5,24(sp)
    8020853a:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    8020853c:	0002a517          	auipc	a0,0x2a
    80208540:	19450513          	addi	a0,a0,404 # 802326d0 <cons>
    80208544:	ffff8097          	auipc	ra,0xffff8
    80208548:	1fe080e7          	jalr	510(ra) # 80200742 <release>

  return i;
}
    8020854c:	854a                	mv	a0,s2
    8020854e:	60a6                	ld	ra,72(sp)
    80208550:	6406                	ld	s0,64(sp)
    80208552:	74e2                	ld	s1,56(sp)
    80208554:	7942                	ld	s2,48(sp)
    80208556:	79a2                	ld	s3,40(sp)
    80208558:	7a02                	ld	s4,32(sp)
    8020855a:	6161                	addi	sp,sp,80
    8020855c:	8082                	ret

000000008020855e <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    8020855e:	711d                	addi	sp,sp,-96
    80208560:	ec86                	sd	ra,88(sp)
    80208562:	e8a2                	sd	s0,80(sp)
    80208564:	e4a6                	sd	s1,72(sp)
    80208566:	e0ca                	sd	s2,64(sp)
    80208568:	fc4e                	sd	s3,56(sp)
    8020856a:	f852                	sd	s4,48(sp)
    8020856c:	f456                	sd	s5,40(sp)
    8020856e:	f05a                	sd	s6,32(sp)
    80208570:	1080                	addi	s0,sp,96
    80208572:	8aaa                	mv	s5,a0
    80208574:	8a2e                	mv	s4,a1
    80208576:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80208578:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    8020857c:	0002a517          	auipc	a0,0x2a
    80208580:	15450513          	addi	a0,a0,340 # 802326d0 <cons>
    80208584:	ffff8097          	auipc	ra,0xffff8
    80208588:	16a080e7          	jalr	362(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    8020858c:	0002a497          	auipc	s1,0x2a
    80208590:	14448493          	addi	s1,s1,324 # 802326d0 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80208594:	0002a917          	auipc	s2,0x2a
    80208598:	1d490913          	addi	s2,s2,468 # 80232768 <cons+0x98>
  while(n > 0){
    8020859c:	0d305463          	blez	s3,80208664 <consoleread+0x106>
    while(cons.r == cons.w){
    802085a0:	0984a783          	lw	a5,152(s1)
    802085a4:	09c4a703          	lw	a4,156(s1)
    802085a8:	0af71963          	bne	a4,a5,8020865a <consoleread+0xfc>
      if(myproc()->killed){
    802085ac:	ffff9097          	auipc	ra,0xffff9
    802085b0:	784080e7          	jalr	1924(ra) # 80201d30 <myproc>
    802085b4:	591c                	lw	a5,48(a0)
    802085b6:	e7ad                	bnez	a5,80208620 <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    802085b8:	85a6                	mv	a1,s1
    802085ba:	854a                	mv	a0,s2
    802085bc:	ffffa097          	auipc	ra,0xffffa
    802085c0:	1f2080e7          	jalr	498(ra) # 802027ae <sleep>
    while(cons.r == cons.w){
    802085c4:	0984a783          	lw	a5,152(s1)
    802085c8:	09c4a703          	lw	a4,156(s1)
    802085cc:	fef700e3          	beq	a4,a5,802085ac <consoleread+0x4e>
    802085d0:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    802085d2:	0002a717          	auipc	a4,0x2a
    802085d6:	0fe70713          	addi	a4,a4,254 # 802326d0 <cons>
    802085da:	0017869b          	addiw	a3,a5,1
    802085de:	08d72c23          	sw	a3,152(a4)
    802085e2:	07f7f693          	andi	a3,a5,127
    802085e6:	9736                	add	a4,a4,a3
    802085e8:	01874703          	lbu	a4,24(a4)
    802085ec:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    802085f0:	4691                	li	a3,4
    802085f2:	04db8a63          	beq	s7,a3,80208646 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    802085f6:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    802085fa:	4685                	li	a3,1
    802085fc:	faf40613          	addi	a2,s0,-81
    80208600:	85d2                	mv	a1,s4
    80208602:	8556                	mv	a0,s5
    80208604:	ffffa097          	auipc	ra,0xffffa
    80208608:	408080e7          	jalr	1032(ra) # 80202a0c <either_copyout>
    8020860c:	57fd                	li	a5,-1
    8020860e:	04f50a63          	beq	a0,a5,80208662 <consoleread+0x104>
      break;

    dst++;
    80208612:	0a05                	addi	s4,s4,1
    --n;
    80208614:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80208616:	47a9                	li	a5,10
    80208618:	06fb8163          	beq	s7,a5,8020867a <consoleread+0x11c>
    8020861c:	6be2                	ld	s7,24(sp)
    8020861e:	bfbd                	j	8020859c <consoleread+0x3e>
        release(&cons.lock);
    80208620:	0002a517          	auipc	a0,0x2a
    80208624:	0b050513          	addi	a0,a0,176 # 802326d0 <cons>
    80208628:	ffff8097          	auipc	ra,0xffff8
    8020862c:	11a080e7          	jalr	282(ra) # 80200742 <release>
        return -1;
    80208630:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80208632:	60e6                	ld	ra,88(sp)
    80208634:	6446                	ld	s0,80(sp)
    80208636:	64a6                	ld	s1,72(sp)
    80208638:	6906                	ld	s2,64(sp)
    8020863a:	79e2                	ld	s3,56(sp)
    8020863c:	7a42                	ld	s4,48(sp)
    8020863e:	7aa2                	ld	s5,40(sp)
    80208640:	7b02                	ld	s6,32(sp)
    80208642:	6125                	addi	sp,sp,96
    80208644:	8082                	ret
      if(n < target){
    80208646:	0009871b          	sext.w	a4,s3
    8020864a:	01677a63          	bgeu	a4,s6,8020865e <consoleread+0x100>
        cons.r--;
    8020864e:	0002a717          	auipc	a4,0x2a
    80208652:	10f72d23          	sw	a5,282(a4) # 80232768 <cons+0x98>
    80208656:	6be2                	ld	s7,24(sp)
    80208658:	a031                	j	80208664 <consoleread+0x106>
    8020865a:	ec5e                	sd	s7,24(sp)
    8020865c:	bf9d                	j	802085d2 <consoleread+0x74>
    8020865e:	6be2                	ld	s7,24(sp)
    80208660:	a011                	j	80208664 <consoleread+0x106>
    80208662:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80208664:	0002a517          	auipc	a0,0x2a
    80208668:	06c50513          	addi	a0,a0,108 # 802326d0 <cons>
    8020866c:	ffff8097          	auipc	ra,0xffff8
    80208670:	0d6080e7          	jalr	214(ra) # 80200742 <release>
  return target - n;
    80208674:	413b053b          	subw	a0,s6,s3
    80208678:	bf6d                	j	80208632 <consoleread+0xd4>
    8020867a:	6be2                	ld	s7,24(sp)
    8020867c:	b7e5                	j	80208664 <consoleread+0x106>

000000008020867e <consputc>:
void consputc(int c) {
    8020867e:	1141                	addi	sp,sp,-16
    80208680:	e422                	sd	s0,8(sp)
    80208682:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80208684:	10000793          	li	a5,256
    80208688:	00f50b63          	beq	a0,a5,8020869e <consputc+0x20>
    8020868c:	4581                	li	a1,0
    8020868e:	4601                	li	a2,0
    80208690:	4681                	li	a3,0
    80208692:	4885                	li	a7,1
    80208694:	00000073          	ecall
}
    80208698:	6422                	ld	s0,8(sp)
    8020869a:	0141                	addi	sp,sp,16
    8020869c:	8082                	ret
    8020869e:	4521                	li	a0,8
    802086a0:	4581                	li	a1,0
    802086a2:	4601                	li	a2,0
    802086a4:	4681                	li	a3,0
    802086a6:	4885                	li	a7,1
    802086a8:	00000073          	ecall
    802086ac:	02000513          	li	a0,32
    802086b0:	00000073          	ecall
    802086b4:	4521                	li	a0,8
    802086b6:	00000073          	ecall
}
    802086ba:	bff9                	j	80208698 <consputc+0x1a>

00000000802086bc <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    802086bc:	1101                	addi	sp,sp,-32
    802086be:	ec06                	sd	ra,24(sp)
    802086c0:	e822                	sd	s0,16(sp)
    802086c2:	e426                	sd	s1,8(sp)
    802086c4:	1000                	addi	s0,sp,32
    802086c6:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    802086c8:	0002a517          	auipc	a0,0x2a
    802086cc:	00850513          	addi	a0,a0,8 # 802326d0 <cons>
    802086d0:	ffff8097          	auipc	ra,0xffff8
    802086d4:	01e080e7          	jalr	30(ra) # 802006ee <acquire>

  switch(c){
    802086d8:	47d5                	li	a5,21
    802086da:	0af48563          	beq	s1,a5,80208784 <consoleintr+0xc8>
    802086de:	0297c963          	blt	a5,s1,80208710 <consoleintr+0x54>
    802086e2:	47a1                	li	a5,8
    802086e4:	0ef48c63          	beq	s1,a5,802087dc <consoleintr+0x120>
    802086e8:	47c1                	li	a5,16
    802086ea:	10f49f63          	bne	s1,a5,80208808 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    802086ee:	ffffa097          	auipc	ra,0xffffa
    802086f2:	388080e7          	jalr	904(ra) # 80202a76 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    802086f6:	0002a517          	auipc	a0,0x2a
    802086fa:	fda50513          	addi	a0,a0,-38 # 802326d0 <cons>
    802086fe:	ffff8097          	auipc	ra,0xffff8
    80208702:	044080e7          	jalr	68(ra) # 80200742 <release>
}
    80208706:	60e2                	ld	ra,24(sp)
    80208708:	6442                	ld	s0,16(sp)
    8020870a:	64a2                	ld	s1,8(sp)
    8020870c:	6105                	addi	sp,sp,32
    8020870e:	8082                	ret
  switch(c){
    80208710:	07f00793          	li	a5,127
    80208714:	0cf48463          	beq	s1,a5,802087dc <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208718:	0002a717          	auipc	a4,0x2a
    8020871c:	fb870713          	addi	a4,a4,-72 # 802326d0 <cons>
    80208720:	0a072783          	lw	a5,160(a4)
    80208724:	09872703          	lw	a4,152(a4)
    80208728:	9f99                	subw	a5,a5,a4
    8020872a:	07f00713          	li	a4,127
    8020872e:	fcf764e3          	bltu	a4,a5,802086f6 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    80208732:	47b5                	li	a5,13
    80208734:	0cf48d63          	beq	s1,a5,8020880e <consoleintr+0x152>
      consputc(c);
    80208738:	8526                	mv	a0,s1
    8020873a:	00000097          	auipc	ra,0x0
    8020873e:	f44080e7          	jalr	-188(ra) # 8020867e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208742:	0002a797          	auipc	a5,0x2a
    80208746:	f8e78793          	addi	a5,a5,-114 # 802326d0 <cons>
    8020874a:	0a07a703          	lw	a4,160(a5)
    8020874e:	0017069b          	addiw	a3,a4,1
    80208752:	0006861b          	sext.w	a2,a3
    80208756:	0ad7a023          	sw	a3,160(a5)
    8020875a:	07f77713          	andi	a4,a4,127
    8020875e:	97ba                	add	a5,a5,a4
    80208760:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    80208764:	47a9                	li	a5,10
    80208766:	0cf48b63          	beq	s1,a5,8020883c <consoleintr+0x180>
    8020876a:	4791                	li	a5,4
    8020876c:	0cf48863          	beq	s1,a5,8020883c <consoleintr+0x180>
    80208770:	0002a797          	auipc	a5,0x2a
    80208774:	ff87a783          	lw	a5,-8(a5) # 80232768 <cons+0x98>
    80208778:	0807879b          	addiw	a5,a5,128
    8020877c:	f6f61de3          	bne	a2,a5,802086f6 <consoleintr+0x3a>
    80208780:	863e                	mv	a2,a5
    80208782:	a86d                	j	8020883c <consoleintr+0x180>
    80208784:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80208786:	0002a717          	auipc	a4,0x2a
    8020878a:	f4a70713          	addi	a4,a4,-182 # 802326d0 <cons>
    8020878e:	0a072783          	lw	a5,160(a4)
    80208792:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208796:	0002a497          	auipc	s1,0x2a
    8020879a:	f3a48493          	addi	s1,s1,-198 # 802326d0 <cons>
    while(cons.e != cons.w &&
    8020879e:	4929                	li	s2,10
    802087a0:	02f70a63          	beq	a4,a5,802087d4 <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    802087a4:	37fd                	addiw	a5,a5,-1
    802087a6:	07f7f713          	andi	a4,a5,127
    802087aa:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    802087ac:	01874703          	lbu	a4,24(a4)
    802087b0:	03270463          	beq	a4,s2,802087d8 <consoleintr+0x11c>
      cons.e--;
    802087b4:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    802087b8:	10000513          	li	a0,256
    802087bc:	00000097          	auipc	ra,0x0
    802087c0:	ec2080e7          	jalr	-318(ra) # 8020867e <consputc>
    while(cons.e != cons.w &&
    802087c4:	0a04a783          	lw	a5,160(s1)
    802087c8:	09c4a703          	lw	a4,156(s1)
    802087cc:	fcf71ce3          	bne	a4,a5,802087a4 <consoleintr+0xe8>
    802087d0:	6902                	ld	s2,0(sp)
    802087d2:	b715                	j	802086f6 <consoleintr+0x3a>
    802087d4:	6902                	ld	s2,0(sp)
    802087d6:	b705                	j	802086f6 <consoleintr+0x3a>
    802087d8:	6902                	ld	s2,0(sp)
    802087da:	bf31                	j	802086f6 <consoleintr+0x3a>
    if(cons.e != cons.w){
    802087dc:	0002a717          	auipc	a4,0x2a
    802087e0:	ef470713          	addi	a4,a4,-268 # 802326d0 <cons>
    802087e4:	0a072783          	lw	a5,160(a4)
    802087e8:	09c72703          	lw	a4,156(a4)
    802087ec:	f0f705e3          	beq	a4,a5,802086f6 <consoleintr+0x3a>
      cons.e--;
    802087f0:	37fd                	addiw	a5,a5,-1
    802087f2:	0002a717          	auipc	a4,0x2a
    802087f6:	f6f72f23          	sw	a5,-130(a4) # 80232770 <cons+0xa0>
      consputc(BACKSPACE);
    802087fa:	10000513          	li	a0,256
    802087fe:	00000097          	auipc	ra,0x0
    80208802:	e80080e7          	jalr	-384(ra) # 8020867e <consputc>
    80208806:	bdc5                	j	802086f6 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208808:	ee0487e3          	beqz	s1,802086f6 <consoleintr+0x3a>
    8020880c:	b731                	j	80208718 <consoleintr+0x5c>
      consputc(c);
    8020880e:	4529                	li	a0,10
    80208810:	00000097          	auipc	ra,0x0
    80208814:	e6e080e7          	jalr	-402(ra) # 8020867e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208818:	0002a797          	auipc	a5,0x2a
    8020881c:	eb878793          	addi	a5,a5,-328 # 802326d0 <cons>
    80208820:	0a07a703          	lw	a4,160(a5)
    80208824:	0017069b          	addiw	a3,a4,1
    80208828:	0006861b          	sext.w	a2,a3
    8020882c:	0ad7a023          	sw	a3,160(a5)
    80208830:	07f77713          	andi	a4,a4,127
    80208834:	97ba                	add	a5,a5,a4
    80208836:	4729                	li	a4,10
    80208838:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    8020883c:	0002a797          	auipc	a5,0x2a
    80208840:	f2c7a823          	sw	a2,-208(a5) # 8023276c <cons+0x9c>
        wakeup(&cons.r);
    80208844:	0002a517          	auipc	a0,0x2a
    80208848:	f2450513          	addi	a0,a0,-220 # 80232768 <cons+0x98>
    8020884c:	ffffa097          	auipc	ra,0xffffa
    80208850:	0e6080e7          	jalr	230(ra) # 80202932 <wakeup>
    80208854:	b54d                	j	802086f6 <consoleintr+0x3a>

0000000080208856 <consoleinit>:

void
consoleinit(void)
{
    80208856:	1101                	addi	sp,sp,-32
    80208858:	ec06                	sd	ra,24(sp)
    8020885a:	e822                	sd	s0,16(sp)
    8020885c:	e426                	sd	s1,8(sp)
    8020885e:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    80208860:	0002a497          	auipc	s1,0x2a
    80208864:	e7048493          	addi	s1,s1,-400 # 802326d0 <cons>
    80208868:	00002597          	auipc	a1,0x2
    8020886c:	59058593          	addi	a1,a1,1424 # 8020adf8 <etext+0xdf8>
    80208870:	8526                	mv	a0,s1
    80208872:	ffff8097          	auipc	ra,0xffff8
    80208876:	e38080e7          	jalr	-456(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    8020887a:	0804ac23          	sw	zero,152(s1)
    8020887e:	0804ae23          	sw	zero,156(s1)
    80208882:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208886:	00009797          	auipc	a5,0x9
    8020888a:	8ba7b783          	ld	a5,-1862(a5) # 80211140 <_GLOBAL_OFFSET_TABLE_+0x58>
    8020888e:	00000717          	auipc	a4,0x0
    80208892:	cd070713          	addi	a4,a4,-816 # 8020855e <consoleread>
    80208896:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80208898:	00000717          	auipc	a4,0x0
    8020889c:	c3270713          	addi	a4,a4,-974 # 802084ca <consolewrite>
    802088a0:	ef98                	sd	a4,24(a5)
}
    802088a2:	60e2                	ld	ra,24(sp)
    802088a4:	6442                	ld	s0,16(sp)
    802088a6:	64a2                	ld	s1,8(sp)
    802088a8:	6105                	addi	sp,sp,32
    802088aa:	8082                	ret

00000000802088ac <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    802088ac:	1141                	addi	sp,sp,-16
    802088ae:	e406                	sd	ra,8(sp)
    802088b0:	e022                	sd	s0,0(sp)
    802088b2:	0800                	addi	s0,sp,16
  if(i >= NUM)
    802088b4:	479d                	li	a5,7
    802088b6:	04a7cb63          	blt	a5,a0,8020890c <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    802088ba:	0002a717          	auipc	a4,0x2a
    802088be:	74670713          	addi	a4,a4,1862 # 80233000 <disk>
    802088c2:	972a                	add	a4,a4,a0
    802088c4:	6789                	lui	a5,0x2
    802088c6:	97ba                	add	a5,a5,a4
    802088c8:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    802088cc:	eba1                	bnez	a5,8020891c <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    802088ce:	00451713          	slli	a4,a0,0x4
    802088d2:	0002c797          	auipc	a5,0x2c
    802088d6:	72e7b783          	ld	a5,1838(a5) # 80235000 <disk+0x2000>
    802088da:	97ba                	add	a5,a5,a4
    802088dc:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    802088e0:	0002a717          	auipc	a4,0x2a
    802088e4:	72070713          	addi	a4,a4,1824 # 80233000 <disk>
    802088e8:	972a                	add	a4,a4,a0
    802088ea:	6789                	lui	a5,0x2
    802088ec:	97ba                	add	a5,a5,a4
    802088ee:	4705                	li	a4,1
    802088f0:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802088f4:	0002c517          	auipc	a0,0x2c
    802088f8:	72450513          	addi	a0,a0,1828 # 80235018 <disk+0x2018>
    802088fc:	ffffa097          	auipc	ra,0xffffa
    80208900:	036080e7          	jalr	54(ra) # 80202932 <wakeup>
}
    80208904:	60a2                	ld	ra,8(sp)
    80208906:	6402                	ld	s0,0(sp)
    80208908:	0141                	addi	sp,sp,16
    8020890a:	8082                	ret
    panic("virtio_disk_intr 1");
    8020890c:	00002517          	auipc	a0,0x2
    80208910:	4f450513          	addi	a0,a0,1268 # 8020ae00 <etext+0xe00>
    80208914:	ffff8097          	auipc	ra,0xffff8
    80208918:	830080e7          	jalr	-2000(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    8020891c:	00002517          	auipc	a0,0x2
    80208920:	4fc50513          	addi	a0,a0,1276 # 8020ae18 <etext+0xe18>
    80208924:	ffff8097          	auipc	ra,0xffff8
    80208928:	820080e7          	jalr	-2016(ra) # 80200144 <panic>

000000008020892c <virtio_disk_init>:
{
    8020892c:	1141                	addi	sp,sp,-16
    8020892e:	e406                	sd	ra,8(sp)
    80208930:	e022                	sd	s0,0(sp)
    80208932:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    80208934:	00002597          	auipc	a1,0x2
    80208938:	4fc58593          	addi	a1,a1,1276 # 8020ae30 <etext+0xe30>
    8020893c:	0002c517          	auipc	a0,0x2c
    80208940:	76c50513          	addi	a0,a0,1900 # 802350a8 <disk+0x20a8>
    80208944:	ffff8097          	auipc	ra,0xffff8
    80208948:	d66080e7          	jalr	-666(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020894c:	03f107b7          	lui	a5,0x3f10
    80208950:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208952:	07b2                	slli	a5,a5,0xc
    80208954:	4398                	lw	a4,0(a5)
    80208956:	2701                	sext.w	a4,a4
    80208958:	747277b7          	lui	a5,0x74727
    8020895c:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    80208960:	12f71563          	bne	a4,a5,80208a8a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208964:	03f107b7          	lui	a5,0x3f10
    80208968:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020896a:	07b2                	slli	a5,a5,0xc
    8020896c:	0791                	addi	a5,a5,4
    8020896e:	439c                	lw	a5,0(a5)
    80208970:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80208972:	4705                	li	a4,1
    80208974:	10e79b63          	bne	a5,a4,80208a8a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208978:	03f107b7          	lui	a5,0x3f10
    8020897c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020897e:	07b2                	slli	a5,a5,0xc
    80208980:	07a1                	addi	a5,a5,8
    80208982:	439c                	lw	a5,0(a5)
    80208984:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208986:	4709                	li	a4,2
    80208988:	10e79163          	bne	a5,a4,80208a8a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    8020898c:	03f107b7          	lui	a5,0x3f10
    80208990:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208992:	07b2                	slli	a5,a5,0xc
    80208994:	47d8                	lw	a4,12(a5)
    80208996:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208998:	554d47b7          	lui	a5,0x554d4
    8020899c:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    802089a0:	0ef71563          	bne	a4,a5,80208a8a <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    802089a4:	03f107b7          	lui	a5,0x3f10
    802089a8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089aa:	07b2                	slli	a5,a5,0xc
    802089ac:	4705                	li	a4,1
    802089ae:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802089b0:	470d                	li	a4,3
    802089b2:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    802089b4:	03f10737          	lui	a4,0x3f10
    802089b8:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802089ba:	0732                	slli	a4,a4,0xc
    802089bc:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    802089be:	c7ffe737          	lui	a4,0xc7ffe
    802089c2:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc875f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    802089c6:	8ef9                	and	a3,a3,a4
    802089c8:	03f10737          	lui	a4,0x3f10
    802089cc:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802089ce:	0732                	slli	a4,a4,0xc
    802089d0:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    802089d2:	472d                	li	a4,11
    802089d4:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802089d6:	473d                	li	a4,15
    802089d8:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    802089da:	03f107b7          	lui	a5,0x3f10
    802089de:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089e0:	07b2                	slli	a5,a5,0xc
    802089e2:	6705                	lui	a4,0x1
    802089e4:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802089e6:	03f107b7          	lui	a5,0x3f10
    802089ea:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089ec:	07b2                	slli	a5,a5,0xc
    802089ee:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802089f2:	03f107b7          	lui	a5,0x3f10
    802089f6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089f8:	07b2                	slli	a5,a5,0xc
    802089fa:	03478793          	addi	a5,a5,52
    802089fe:	439c                	lw	a5,0(a5)
    80208a00:	2781                	sext.w	a5,a5
  if(max == 0)
    80208a02:	cfc1                	beqz	a5,80208a9a <virtio_disk_init+0x16e>
  if(max < NUM)
    80208a04:	471d                	li	a4,7
    80208a06:	0af77263          	bgeu	a4,a5,80208aaa <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80208a0a:	03f107b7          	lui	a5,0x3f10
    80208a0e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208a10:	07b2                	slli	a5,a5,0xc
    80208a12:	4721                	li	a4,8
    80208a14:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80208a16:	6609                	lui	a2,0x2
    80208a18:	4581                	li	a1,0
    80208a1a:	0002a517          	auipc	a0,0x2a
    80208a1e:	5e650513          	addi	a0,a0,1510 # 80233000 <disk>
    80208a22:	ffff8097          	auipc	ra,0xffff8
    80208a26:	d68080e7          	jalr	-664(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    80208a2a:	0002a697          	auipc	a3,0x2a
    80208a2e:	5d668693          	addi	a3,a3,1494 # 80233000 <disk>
    80208a32:	00c6d713          	srli	a4,a3,0xc
    80208a36:	2701                	sext.w	a4,a4
    80208a38:	03f107b7          	lui	a5,0x3f10
    80208a3c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208a3e:	07b2                	slli	a5,a5,0xc
    80208a40:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    80208a42:	0002c797          	auipc	a5,0x2c
    80208a46:	5be78793          	addi	a5,a5,1470 # 80235000 <disk+0x2000>
    80208a4a:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    80208a4c:	0002a717          	auipc	a4,0x2a
    80208a50:	63470713          	addi	a4,a4,1588 # 80233080 <disk+0x80>
    80208a54:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80208a56:	0002b717          	auipc	a4,0x2b
    80208a5a:	5aa70713          	addi	a4,a4,1450 # 80234000 <disk+0x1000>
    80208a5e:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    80208a60:	4705                	li	a4,1
    80208a62:	00e78c23          	sb	a4,24(a5)
    80208a66:	00e78ca3          	sb	a4,25(a5)
    80208a6a:	00e78d23          	sb	a4,26(a5)
    80208a6e:	00e78da3          	sb	a4,27(a5)
    80208a72:	00e78e23          	sb	a4,28(a5)
    80208a76:	00e78ea3          	sb	a4,29(a5)
    80208a7a:	00e78f23          	sb	a4,30(a5)
    80208a7e:	00e78fa3          	sb	a4,31(a5)
}
    80208a82:	60a2                	ld	ra,8(sp)
    80208a84:	6402                	ld	s0,0(sp)
    80208a86:	0141                	addi	sp,sp,16
    80208a88:	8082                	ret
    panic("could not find virtio disk");
    80208a8a:	00002517          	auipc	a0,0x2
    80208a8e:	3b650513          	addi	a0,a0,950 # 8020ae40 <etext+0xe40>
    80208a92:	ffff7097          	auipc	ra,0xffff7
    80208a96:	6b2080e7          	jalr	1714(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80208a9a:	00002517          	auipc	a0,0x2
    80208a9e:	3c650513          	addi	a0,a0,966 # 8020ae60 <etext+0xe60>
    80208aa2:	ffff7097          	auipc	ra,0xffff7
    80208aa6:	6a2080e7          	jalr	1698(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80208aaa:	00002517          	auipc	a0,0x2
    80208aae:	3d650513          	addi	a0,a0,982 # 8020ae80 <etext+0xe80>
    80208ab2:	ffff7097          	auipc	ra,0xffff7
    80208ab6:	692080e7          	jalr	1682(ra) # 80200144 <panic>

0000000080208aba <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80208aba:	7119                	addi	sp,sp,-128
    80208abc:	fc86                	sd	ra,120(sp)
    80208abe:	f8a2                	sd	s0,112(sp)
    80208ac0:	f4a6                	sd	s1,104(sp)
    80208ac2:	f0ca                	sd	s2,96(sp)
    80208ac4:	ecce                	sd	s3,88(sp)
    80208ac6:	e8d2                	sd	s4,80(sp)
    80208ac8:	e4d6                	sd	s5,72(sp)
    80208aca:	e0da                	sd	s6,64(sp)
    80208acc:	fc5e                	sd	s7,56(sp)
    80208ace:	f862                	sd	s8,48(sp)
    80208ad0:	f466                	sd	s9,40(sp)
    80208ad2:	0100                	addi	s0,sp,128
    80208ad4:	8a2a                	mv	s4,a0
    80208ad6:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80208ad8:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    80208adc:	0002c517          	auipc	a0,0x2c
    80208ae0:	5cc50513          	addi	a0,a0,1484 # 802350a8 <disk+0x20a8>
    80208ae4:	ffff8097          	auipc	ra,0xffff8
    80208ae8:	c0a080e7          	jalr	-1014(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    80208aec:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    80208aee:	44a1                	li	s1,8
      disk.free[i] = 0;
    80208af0:	0002ab97          	auipc	s7,0x2a
    80208af4:	510b8b93          	addi	s7,s7,1296 # 80233000 <disk>
    80208af8:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    80208afa:	4a8d                	li	s5,3
    80208afc:	a88d                	j	80208b6e <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    80208afe:	00fb8733          	add	a4,s7,a5
    80208b02:	975a                	add	a4,a4,s6
    80208b04:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80208b08:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80208b0a:	0207c563          	bltz	a5,80208b34 <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    80208b0e:	2905                	addiw	s2,s2,1
    80208b10:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    80208b12:	19590f63          	beq	s2,s5,80208cb0 <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    80208b16:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80208b18:	0002c717          	auipc	a4,0x2c
    80208b1c:	50070713          	addi	a4,a4,1280 # 80235018 <disk+0x2018>
    80208b20:	87ce                	mv	a5,s3
    if(disk.free[i]){
    80208b22:	00074683          	lbu	a3,0(a4)
    80208b26:	fee1                	bnez	a3,80208afe <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    80208b28:	2785                	addiw	a5,a5,1
    80208b2a:	0705                	addi	a4,a4,1
    80208b2c:	fe979be3          	bne	a5,s1,80208b22 <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    80208b30:	57fd                	li	a5,-1
    80208b32:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    80208b34:	03205163          	blez	s2,80208b56 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80208b38:	f9042503          	lw	a0,-112(s0)
    80208b3c:	00000097          	auipc	ra,0x0
    80208b40:	d70080e7          	jalr	-656(ra) # 802088ac <free_desc>
      for(int j = 0; j < i; j++)
    80208b44:	4785                	li	a5,1
    80208b46:	0127d863          	bge	a5,s2,80208b56 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80208b4a:	f9442503          	lw	a0,-108(s0)
    80208b4e:	00000097          	auipc	ra,0x0
    80208b52:	d5e080e7          	jalr	-674(ra) # 802088ac <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80208b56:	0002c597          	auipc	a1,0x2c
    80208b5a:	55258593          	addi	a1,a1,1362 # 802350a8 <disk+0x20a8>
    80208b5e:	0002c517          	auipc	a0,0x2c
    80208b62:	4ba50513          	addi	a0,a0,1210 # 80235018 <disk+0x2018>
    80208b66:	ffffa097          	auipc	ra,0xffffa
    80208b6a:	c48080e7          	jalr	-952(ra) # 802027ae <sleep>
  for(int i = 0; i < 3; i++){
    80208b6e:	f9040613          	addi	a2,s0,-112
    80208b72:	894e                	mv	s2,s3
    80208b74:	b74d                	j	80208b16 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80208b76:	0002c717          	auipc	a4,0x2c
    80208b7a:	48a73703          	ld	a4,1162(a4) # 80235000 <disk+0x2000>
    80208b7e:	973e                	add	a4,a4,a5
    80208b80:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80208b84:	0002a517          	auipc	a0,0x2a
    80208b88:	47c50513          	addi	a0,a0,1148 # 80233000 <disk>
    80208b8c:	0002c717          	auipc	a4,0x2c
    80208b90:	47470713          	addi	a4,a4,1140 # 80235000 <disk+0x2000>
    80208b94:	6314                	ld	a3,0(a4)
    80208b96:	96be                	add	a3,a3,a5
    80208b98:	00c6d603          	lhu	a2,12(a3)
    80208b9c:	00166613          	ori	a2,a2,1
    80208ba0:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    80208ba4:	f9842683          	lw	a3,-104(s0)
    80208ba8:	6310                	ld	a2,0(a4)
    80208baa:	97b2                	add	a5,a5,a2
    80208bac:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    80208bb0:	20048613          	addi	a2,s1,512
    80208bb4:	0612                	slli	a2,a2,0x4
    80208bb6:	962a                	add	a2,a2,a0
    80208bb8:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80208bbc:	00469793          	slli	a5,a3,0x4
    80208bc0:	630c                	ld	a1,0(a4)
    80208bc2:	95be                	add	a1,a1,a5
    80208bc4:	6689                	lui	a3,0x2
    80208bc6:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80208bca:	96ce                	add	a3,a3,s3
    80208bcc:	96aa                	add	a3,a3,a0
    80208bce:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    80208bd0:	6314                	ld	a3,0(a4)
    80208bd2:	96be                	add	a3,a3,a5
    80208bd4:	4585                	li	a1,1
    80208bd6:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80208bd8:	6314                	ld	a3,0(a4)
    80208bda:	96be                	add	a3,a3,a5
    80208bdc:	4509                	li	a0,2
    80208bde:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    80208be2:	6314                	ld	a3,0(a4)
    80208be4:	97b6                	add	a5,a5,a3
    80208be6:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80208bea:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    80208bee:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    80208bf2:	6714                	ld	a3,8(a4)
    80208bf4:	0026d783          	lhu	a5,2(a3)
    80208bf8:	8b9d                	andi	a5,a5,7
    80208bfa:	0789                	addi	a5,a5,2
    80208bfc:	0786                	slli	a5,a5,0x1
    80208bfe:	96be                	add	a3,a3,a5
    80208c00:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    80208c04:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80208c08:	6718                	ld	a4,8(a4)
    80208c0a:	00275783          	lhu	a5,2(a4)
    80208c0e:	2785                	addiw	a5,a5,1
    80208c10:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80208c14:	03f107b7          	lui	a5,0x3f10
    80208c18:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208c1a:	07b2                	slli	a5,a5,0xc
    80208c1c:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80208c20:	004a2783          	lw	a5,4(s4)
    80208c24:	02b79163          	bne	a5,a1,80208c46 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    80208c28:	0002c917          	auipc	s2,0x2c
    80208c2c:	48090913          	addi	s2,s2,1152 # 802350a8 <disk+0x20a8>
  while(b->disk == 1) {
    80208c30:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    80208c32:	85ca                	mv	a1,s2
    80208c34:	8552                	mv	a0,s4
    80208c36:	ffffa097          	auipc	ra,0xffffa
    80208c3a:	b78080e7          	jalr	-1160(ra) # 802027ae <sleep>
  while(b->disk == 1) {
    80208c3e:	004a2783          	lw	a5,4(s4)
    80208c42:	fe9788e3          	beq	a5,s1,80208c32 <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    80208c46:	f9042483          	lw	s1,-112(s0)
    80208c4a:	20048713          	addi	a4,s1,512
    80208c4e:	0712                	slli	a4,a4,0x4
    80208c50:	0002a797          	auipc	a5,0x2a
    80208c54:	3b078793          	addi	a5,a5,944 # 80233000 <disk>
    80208c58:	97ba                	add	a5,a5,a4
    80208c5a:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208c5e:	0002c917          	auipc	s2,0x2c
    80208c62:	3a290913          	addi	s2,s2,930 # 80235000 <disk+0x2000>
    80208c66:	a019                	j	80208c6c <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    80208c68:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    80208c6c:	8526                	mv	a0,s1
    80208c6e:	00000097          	auipc	ra,0x0
    80208c72:	c3e080e7          	jalr	-962(ra) # 802088ac <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208c76:	0492                	slli	s1,s1,0x4
    80208c78:	00093783          	ld	a5,0(s2)
    80208c7c:	97a6                	add	a5,a5,s1
    80208c7e:	00c7d703          	lhu	a4,12(a5)
    80208c82:	8b05                	andi	a4,a4,1
    80208c84:	f375                	bnez	a4,80208c68 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80208c86:	0002c517          	auipc	a0,0x2c
    80208c8a:	42250513          	addi	a0,a0,1058 # 802350a8 <disk+0x20a8>
    80208c8e:	ffff8097          	auipc	ra,0xffff8
    80208c92:	ab4080e7          	jalr	-1356(ra) # 80200742 <release>
}
    80208c96:	70e6                	ld	ra,120(sp)
    80208c98:	7446                	ld	s0,112(sp)
    80208c9a:	74a6                	ld	s1,104(sp)
    80208c9c:	7906                	ld	s2,96(sp)
    80208c9e:	69e6                	ld	s3,88(sp)
    80208ca0:	6a46                	ld	s4,80(sp)
    80208ca2:	6aa6                	ld	s5,72(sp)
    80208ca4:	6b06                	ld	s6,64(sp)
    80208ca6:	7be2                	ld	s7,56(sp)
    80208ca8:	7c42                	ld	s8,48(sp)
    80208caa:	7ca2                	ld	s9,40(sp)
    80208cac:	6109                	addi	sp,sp,128
    80208cae:	8082                	ret
  if(write)
    80208cb0:	018037b3          	snez	a5,s8
    80208cb4:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80208cb8:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80208cbc:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    80208cc0:	ffff9097          	auipc	ra,0xffff9
    80208cc4:	070080e7          	jalr	112(ra) # 80201d30 <myproc>
    80208cc8:	f9042483          	lw	s1,-112(s0)
    80208ccc:	00449993          	slli	s3,s1,0x4
    80208cd0:	0002c917          	auipc	s2,0x2c
    80208cd4:	33090913          	addi	s2,s2,816 # 80235000 <disk+0x2000>
    80208cd8:	00093a83          	ld	s5,0(s2)
    80208cdc:	9ace                	add	s5,s5,s3
    80208cde:	f8040593          	addi	a1,s0,-128
    80208ce2:	6d28                	ld	a0,88(a0)
    80208ce4:	ffff8097          	auipc	ra,0xffff8
    80208ce8:	f2c080e7          	jalr	-212(ra) # 80200c10 <kwalkaddr>
    80208cec:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    80208cf0:	00093783          	ld	a5,0(s2)
    80208cf4:	97ce                	add	a5,a5,s3
    80208cf6:	4741                	li	a4,16
    80208cf8:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80208cfa:	00093783          	ld	a5,0(s2)
    80208cfe:	97ce                	add	a5,a5,s3
    80208d00:	4705                	li	a4,1
    80208d02:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80208d06:	f9442783          	lw	a5,-108(s0)
    80208d0a:	00093703          	ld	a4,0(s2)
    80208d0e:	974e                	add	a4,a4,s3
    80208d10:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    80208d14:	0792                	slli	a5,a5,0x4
    80208d16:	00093703          	ld	a4,0(s2)
    80208d1a:	973e                	add	a4,a4,a5
    80208d1c:	058a0693          	addi	a3,s4,88
    80208d20:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    80208d22:	00093703          	ld	a4,0(s2)
    80208d26:	973e                	add	a4,a4,a5
    80208d28:	20000693          	li	a3,512
    80208d2c:	c714                	sw	a3,8(a4)
  if(write)
    80208d2e:	e40c14e3          	bnez	s8,80208b76 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    80208d32:	0002c717          	auipc	a4,0x2c
    80208d36:	2ce73703          	ld	a4,718(a4) # 80235000 <disk+0x2000>
    80208d3a:	973e                	add	a4,a4,a5
    80208d3c:	4689                	li	a3,2
    80208d3e:	00d71623          	sh	a3,12(a4)
    80208d42:	b589                	j	80208b84 <virtio_disk_rw+0xca>

0000000080208d44 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80208d44:	1101                	addi	sp,sp,-32
    80208d46:	ec06                	sd	ra,24(sp)
    80208d48:	e822                	sd	s0,16(sp)
    80208d4a:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80208d4c:	0002c517          	auipc	a0,0x2c
    80208d50:	35c50513          	addi	a0,a0,860 # 802350a8 <disk+0x20a8>
    80208d54:	ffff8097          	auipc	ra,0xffff8
    80208d58:	99a080e7          	jalr	-1638(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208d5c:	0002c717          	auipc	a4,0x2c
    80208d60:	2a470713          	addi	a4,a4,676 # 80235000 <disk+0x2000>
    80208d64:	02075783          	lhu	a5,32(a4)
    80208d68:	6b18                	ld	a4,16(a4)
    80208d6a:	00275683          	lhu	a3,2(a4)
    80208d6e:	8ebd                	xor	a3,a3,a5
    80208d70:	8a9d                	andi	a3,a3,7
    80208d72:	ceb9                	beqz	a3,80208dd0 <virtio_disk_intr+0x8c>
    80208d74:	e426                	sd	s1,8(sp)
    80208d76:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80208d78:	0002a917          	auipc	s2,0x2a
    80208d7c:	28890913          	addi	s2,s2,648 # 80233000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208d80:	0002c497          	auipc	s1,0x2c
    80208d84:	28048493          	addi	s1,s1,640 # 80235000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80208d88:	078e                	slli	a5,a5,0x3
    80208d8a:	973e                	add	a4,a4,a5
    80208d8c:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80208d8e:	20078713          	addi	a4,a5,512
    80208d92:	0712                	slli	a4,a4,0x4
    80208d94:	974a                	add	a4,a4,s2
    80208d96:	03074703          	lbu	a4,48(a4)
    80208d9a:	e335                	bnez	a4,80208dfe <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80208d9c:	20078793          	addi	a5,a5,512
    80208da0:	0792                	slli	a5,a5,0x4
    80208da2:	97ca                	add	a5,a5,s2
    80208da4:	7798                	ld	a4,40(a5)
    80208da6:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80208daa:	7788                	ld	a0,40(a5)
    80208dac:	ffffa097          	auipc	ra,0xffffa
    80208db0:	b86080e7          	jalr	-1146(ra) # 80202932 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208db4:	0204d783          	lhu	a5,32(s1)
    80208db8:	2785                	addiw	a5,a5,1
    80208dba:	8b9d                	andi	a5,a5,7
    80208dbc:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80208dc0:	6898                	ld	a4,16(s1)
    80208dc2:	00275683          	lhu	a3,2(a4)
    80208dc6:	8a9d                	andi	a3,a3,7
    80208dc8:	fcf690e3          	bne	a3,a5,80208d88 <virtio_disk_intr+0x44>
    80208dcc:	64a2                	ld	s1,8(sp)
    80208dce:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80208dd0:	03f107b7          	lui	a5,0x3f10
    80208dd4:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208dd6:	07b2                	slli	a5,a5,0xc
    80208dd8:	53b8                	lw	a4,96(a5)
    80208dda:	8b0d                	andi	a4,a4,3
    80208ddc:	03f107b7          	lui	a5,0x3f10
    80208de0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208de2:	07b2                	slli	a5,a5,0xc
    80208de4:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80208de6:	0002c517          	auipc	a0,0x2c
    80208dea:	2c250513          	addi	a0,a0,706 # 802350a8 <disk+0x20a8>
    80208dee:	ffff8097          	auipc	ra,0xffff8
    80208df2:	954080e7          	jalr	-1708(ra) # 80200742 <release>
}
    80208df6:	60e2                	ld	ra,24(sp)
    80208df8:	6442                	ld	s0,16(sp)
    80208dfa:	6105                	addi	sp,sp,32
    80208dfc:	8082                	ret
      panic("virtio_disk_intr status");
    80208dfe:	00002517          	auipc	a0,0x2
    80208e02:	0a250513          	addi	a0,a0,162 # 8020aea0 <etext+0xea0>
    80208e06:	ffff7097          	auipc	ra,0xffff7
    80208e0a:	33e080e7          	jalr	830(ra) # 80200144 <panic>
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
