
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000e117          	auipc	sp,0xe
    8020000a:	b9a13103          	ld	sp,-1126(sp) # 8020dba0 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    80200038:	d4c60613          	addi	a2,a2,-692 # 80209d80 <digits>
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
    8020009a:	e72080e7          	jalr	-398(ra) # 80206f08 <consputc>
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
    802000d0:	e3c080e7          	jalr	-452(ra) # 80206f08 <consputc>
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
    80200184:	00016717          	auipc	a4,0x16
    80200188:	e6f72e23          	sw	a5,-388(a4) # 80216000 <panicked>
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
    802001ae:	00016d17          	auipc	s10,0x16
    802001b2:	e72d2d03          	lw	s10,-398(s10) # 80216020 <pr+0x18>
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
    802001f0:	b94a8a93          	addi	s5,s5,-1132 # 80209d80 <digits>
    switch(c){
    802001f4:	07300c13          	li	s8,115
    802001f8:	06400d93          	li	s11,100
    802001fc:	a0b1                	j	80200248 <printf+0xba>
    acquire(&pr.lock);
    802001fe:	00016517          	auipc	a0,0x16
    80200202:	e0a50513          	addi	a0,a0,-502 # 80216008 <pr>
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
    80200236:	cd6080e7          	jalr	-810(ra) # 80206f08 <consputc>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    8020023a:	2985                	addiw	s3,s3,1
    8020023c:	013a07b3          	add	a5,s4,s3
    80200240:	0007c503          	lbu	a0,0(a5) # fffffffffffff000 <ebss_clear+0xffffffff7fdd7000>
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
    802002ca:	c42080e7          	jalr	-958(ra) # 80206f08 <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00007097          	auipc	ra,0x7
    802002d6:	c36080e7          	jalr	-970(ra) # 80206f08 <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00007097          	auipc	ra,0x7
    802002ea:	c22080e7          	jalr	-990(ra) # 80206f08 <consputc>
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
    80200310:	bfc080e7          	jalr	-1028(ra) # 80206f08 <consputc>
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
    80200332:	bda080e7          	jalr	-1062(ra) # 80206f08 <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00007097          	auipc	ra,0x7
    8020033e:	bce080e7          	jalr	-1074(ra) # 80206f08 <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00007097          	auipc	ra,0x7
    80200348:	bc4080e7          	jalr	-1084(ra) # 80206f08 <consputc>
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
    80200384:	00016517          	auipc	a0,0x16
    80200388:	c8450513          	addi	a0,a0,-892 # 80216008 <pr>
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
    802003a6:	00016517          	auipc	a0,0x16
    802003aa:	c6250513          	addi	a0,a0,-926 # 80216008 <pr>
    802003ae:	00000097          	auipc	ra,0x0
    802003b2:	2fc080e7          	jalr	764(ra) # 802006aa <initlock>
  pr.locking = 1;   // changed, used to be 1
    802003b6:	4785                	li	a5,1
    802003b8:	00016717          	auipc	a4,0x16
    802003bc:	c6f72423          	sw	a5,-920(a4) # 80216020 <pr+0x18>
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
    8020047c:	0000d797          	auipc	a5,0xd
    80200480:	6fc7b783          	ld	a5,1788(a5) # 8020db78 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020049e:	00016917          	auipc	s2,0x16
    802004a2:	b8a90913          	addi	s2,s2,-1142 # 80216028 <kmem>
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
    80200540:	00016497          	auipc	s1,0x16
    80200544:	ae848493          	addi	s1,s1,-1304 # 80216028 <kmem>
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
    80200568:	0000d517          	auipc	a0,0xd
    8020056c:	61053503          	ld	a0,1552(a0) # 8020db78 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    8020058c:	00016497          	auipc	s1,0x16
    80200590:	a9c48493          	addi	s1,s1,-1380 # 80216028 <kmem>
    80200594:	8526                	mv	a0,s1
    80200596:	00000097          	auipc	ra,0x0
    8020059a:	158080e7          	jalr	344(ra) # 802006ee <acquire>
  r = kmem.freelist;
    8020059e:	6c84                	ld	s1,24(s1)
  if(r) {
    802005a0:	c89d                	beqz	s1,802005d6 <kalloc+0x54>
    kmem.freelist = r->next;
    802005a2:	609c                	ld	a5,0(s1)
    802005a4:	00016517          	auipc	a0,0x16
    802005a8:	a8450513          	addi	a0,a0,-1404 # 80216028 <kmem>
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
    802005d6:	00016517          	auipc	a0,0x16
    802005da:	a5250513          	addi	a0,a0,-1454 # 80216028 <kmem>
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
    802005ee:	00016517          	auipc	a0,0x16
    802005f2:	a5a53503          	ld	a0,-1446(a0) # 80216048 <kmem+0x20>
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
    8020083a:	177d                	addi	a4,a4,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdd6fff>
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
    80200a12:	00015717          	auipc	a4,0x15
    80200a16:	63e70713          	addi	a4,a4,1598 # 80216050 <started>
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
    80200a32:	ce8080e7          	jalr	-792(ra) # 80202716 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00006097          	auipc	ra,0x6
    80200a3a:	282080e7          	jalr	642(ra) # 80206cb8 <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	00009517          	auipc	a0,0x9
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 802093e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	5be080e7          	jalr	1470(ra) # 8020200c <scheduler>
    consoleinit();
    80200a56:	00006097          	auipc	ra,0x6
    80200a5a:	68a080e7          	jalr	1674(ra) # 802070e0 <consoleinit>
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
    80200a86:	00004097          	auipc	ra,0x4
    80200a8a:	6d8080e7          	jalr	1752(ra) # 8020515e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	c88080e7          	jalr	-888(ra) # 80202716 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	f56080e7          	jalr	-170(ra) # 802019ec <procinit>
    plicinit();
    80200a9e:	00006097          	auipc	ra,0x6
    80200aa2:	1fc080e7          	jalr	508(ra) # 80206c9a <plicinit>
    plicinithart();
    80200aa6:	00006097          	auipc	ra,0x6
    80200aaa:	212080e7          	jalr	530(ra) # 80206cb8 <plicinithart>
    disk_init();
    80200aae:	00004097          	auipc	ra,0x4
    80200ab2:	74c080e7          	jalr	1868(ra) # 802051fa <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	954080e7          	jalr	-1708(ra) # 8020340a <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	d56080e7          	jalr	-682(ra) # 80203814 <fileinit>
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
    80200afa:	00015717          	auipc	a4,0x15
    80200afe:	54f72b23          	sw	a5,1366(a4) # 80216050 <started>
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
    80200b0a:	00015797          	auipc	a5,0x15
    80200b0e:	54e7b783          	ld	a5,1358(a5) # 80216058 <kernel_pagetable>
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
    80200b88:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <ebss_clear+0xffffffff7fdd6ff7>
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
    80200c70:	00015517          	auipc	a0,0x15
    80200c74:	3e853503          	ld	a0,1000(a0) # 80216058 <kernel_pagetable>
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
    80200d24:	00015517          	auipc	a0,0x15
    80200d28:	33453503          	ld	a0,820(a0) # 80216058 <kernel_pagetable>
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
    80200d60:	00015717          	auipc	a4,0x15
    80200d64:	2ea73c23          	sd	a0,760(a4) # 80216058 <kernel_pagetable>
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
    80200de4:	0000d497          	auipc	s1,0xd
    80200de8:	d8c4b483          	ld	s1,-628(s1) # 8020db70 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e20:	0000d597          	auipc	a1,0xd
    80200e24:	d385b583          	ld	a1,-712(a1) # 8020db58 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    8020157a:	00074703          	lbu	a4,0(a4) # fffffffffffff000 <ebss_clear+0xffffffff7fdd7000>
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
    80201736:	00015597          	auipc	a1,0x15
    8020173a:	9225b583          	ld	a1,-1758(a1) # 80216058 <kernel_pagetable>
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
    802017fa:	0aa1                	addi	s5,s5,8 # fffffffffffff008 <ebss_clear+0xffffffff7fdd7008>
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
    80201a02:	00014517          	auipc	a0,0x14
    80201a06:	65e50513          	addi	a0,a0,1630 # 80216060 <pid_lock>
    80201a0a:	fffff097          	auipc	ra,0xfffff
    80201a0e:	ca0080e7          	jalr	-864(ra) # 802006aa <initlock>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201a12:	00014497          	auipc	s1,0x14
    80201a16:	76e48493          	addi	s1,s1,1902 # 80216180 <proc>
      initlock(&p->lock, "proc");
    80201a1a:	00008997          	auipc	s3,0x8
    80201a1e:	c0698993          	addi	s3,s3,-1018 # 80209620 <etext+0x620>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201a22:	00019917          	auipc	s2,0x19
    80201a26:	0ce90913          	addi	s2,s2,206 # 8021aaf0 <bcache>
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
    80201a44:	00014517          	auipc	a0,0x14
    80201a48:	63450513          	addi	a0,a0,1588 # 80216078 <cpus>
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
    80201a7e:	00014517          	auipc	a0,0x14
    80201a82:	5fa50513          	addi	a0,a0,1530 # 80216078 <cpus>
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
    80201aa6:	00014717          	auipc	a4,0x14
    80201aaa:	5ba70713          	addi	a4,a4,1466 # 80216060 <pid_lock>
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
    80201aec:	c6a080e7          	jalr	-918(ra) # 80202752 <usertrapret>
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
    80201b06:	e1e080e7          	jalr	-482(ra) # 80205920 <fat32_init>
    myproc()->cwd = ename("/");
    80201b0a:	00000097          	auipc	ra,0x0
    80201b0e:	f84080e7          	jalr	-124(ra) # 80201a8e <myproc>
    80201b12:	84aa                	mv	s1,a0
    80201b14:	00008517          	auipc	a0,0x8
    80201b18:	b1450513          	addi	a0,a0,-1260 # 80209628 <etext+0x628>
    80201b1c:	00005097          	auipc	ra,0x5
    80201b20:	144080e7          	jalr	324(ra) # 80206c60 <ename>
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
    80201b38:	00014917          	auipc	s2,0x14
    80201b3c:	52890913          	addi	s2,s2,1320 # 80216060 <pid_lock>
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
    80201b8e:	0000c697          	auipc	a3,0xc
    80201b92:	fca6b683          	ld	a3,-54(a3) # 8020db58 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201cd6:	00014497          	auipc	s1,0x14
    80201cda:	4aa48493          	addi	s1,s1,1194 # 80216180 <proc>
    80201cde:	00019917          	auipc	s2,0x19
    80201ce2:	e1290913          	addi	s2,s2,-494 # 8021aaf0 <bcache>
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
    80201da4:	1000                	addi	s0,sp,32
  p = allocproc();
    80201da6:	00000097          	auipc	ra,0x0
    80201daa:	f24080e7          	jalr	-220(ra) # 80201cca <allocproc>
    80201dae:	84aa                	mv	s1,a0
  initproc = p;
    80201db0:	00014797          	auipc	a5,0x14
    80201db4:	3ca7b423          	sd	a0,968(a5) # 80216178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201db8:	03400693          	li	a3,52
    80201dbc:	0000b617          	auipc	a2,0xb
    80201dc0:	24c60613          	addi	a2,a2,588 # 8020d008 <initcode>
    80201dc4:	6d2c                	ld	a1,88(a0)
    80201dc6:	6928                	ld	a0,80(a0)
    80201dc8:	fffff097          	auipc	ra,0xfffff
    80201dcc:	17c080e7          	jalr	380(ra) # 80200f44 <uvminit>
  p->sz = PGSIZE;
    80201dd0:	6785                	lui	a5,0x1
    80201dd2:	e4bc                	sd	a5,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201dd4:	70b8                	ld	a4,96(s1)
    80201dd6:	00073c23          	sd	zero,24(a4) # 1018 <_entry-0x801fefe8>
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201dda:	70b8                	ld	a4,96(s1)
    80201ddc:	fb1c                	sd	a5,48(a4)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201dde:	4641                	li	a2,16
    80201de0:	00008597          	auipc	a1,0x8
    80201de4:	85058593          	addi	a1,a1,-1968 # 80209630 <etext+0x630>
    80201de8:	16048513          	addi	a0,s1,352
    80201dec:	fffff097          	auipc	ra,0xfffff
    80201df0:	ae8080e7          	jalr	-1304(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    80201df4:	4789                	li	a5,2
    80201df6:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201df8:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    80201dfc:	8526                	mv	a0,s1
    80201dfe:	fffff097          	auipc	ra,0xfffff
    80201e02:	944080e7          	jalr	-1724(ra) # 80200742 <release>
}
    80201e06:	60e2                	ld	ra,24(sp)
    80201e08:	6442                	ld	s0,16(sp)
    80201e0a:	64a2                	ld	s1,8(sp)
    80201e0c:	6105                	addi	sp,sp,32
    80201e0e:	8082                	ret

0000000080201e10 <growproc>:
{
    80201e10:	1101                	addi	sp,sp,-32
    80201e12:	ec06                	sd	ra,24(sp)
    80201e14:	e822                	sd	s0,16(sp)
    80201e16:	e426                	sd	s1,8(sp)
    80201e18:	e04a                	sd	s2,0(sp)
    80201e1a:	1000                	addi	s0,sp,32
    80201e1c:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201e1e:	00000097          	auipc	ra,0x0
    80201e22:	c70080e7          	jalr	-912(ra) # 80201a8e <myproc>
    80201e26:	892a                	mv	s2,a0
  sz = p->sz;
    80201e28:	6530                	ld	a2,72(a0)
    80201e2a:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201e2e:	00904f63          	bgtz	s1,80201e4c <growproc+0x3c>
  } else if(n < 0){
    80201e32:	0204ce63          	bltz	s1,80201e6e <growproc+0x5e>
  p->sz = sz;
    80201e36:	1782                	slli	a5,a5,0x20
    80201e38:	9381                	srli	a5,a5,0x20
    80201e3a:	04f93423          	sd	a5,72(s2)
  return 0;
    80201e3e:	4501                	li	a0,0
}
    80201e40:	60e2                	ld	ra,24(sp)
    80201e42:	6442                	ld	s0,16(sp)
    80201e44:	64a2                	ld	s1,8(sp)
    80201e46:	6902                	ld	s2,0(sp)
    80201e48:	6105                	addi	sp,sp,32
    80201e4a:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201e4c:	00f486bb          	addw	a3,s1,a5
    80201e50:	1682                	slli	a3,a3,0x20
    80201e52:	9281                	srli	a3,a3,0x20
    80201e54:	1602                	slli	a2,a2,0x20
    80201e56:	9201                	srli	a2,a2,0x20
    80201e58:	6d2c                	ld	a1,88(a0)
    80201e5a:	6928                	ld	a0,80(a0)
    80201e5c:	fffff097          	auipc	ra,0xfffff
    80201e60:	1e2080e7          	jalr	482(ra) # 8020103e <uvmalloc>
    80201e64:	0005079b          	sext.w	a5,a0
    80201e68:	f7f9                	bnez	a5,80201e36 <growproc+0x26>
      return -1;
    80201e6a:	557d                	li	a0,-1
    80201e6c:	bfd1                	j	80201e40 <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    80201e6e:	00f486bb          	addw	a3,s1,a5
    80201e72:	1682                	slli	a3,a3,0x20
    80201e74:	9281                	srli	a3,a3,0x20
    80201e76:	1602                	slli	a2,a2,0x20
    80201e78:	9201                	srli	a2,a2,0x20
    80201e7a:	6d2c                	ld	a1,88(a0)
    80201e7c:	6928                	ld	a0,80(a0)
    80201e7e:	fffff097          	auipc	ra,0xfffff
    80201e82:	150080e7          	jalr	336(ra) # 80200fce <uvmdealloc>
    80201e86:	0005079b          	sext.w	a5,a0
    80201e8a:	b775                	j	80201e36 <growproc+0x26>

0000000080201e8c <fork>:
{
    80201e8c:	7139                	addi	sp,sp,-64
    80201e8e:	fc06                	sd	ra,56(sp)
    80201e90:	f822                	sd	s0,48(sp)
    80201e92:	f426                	sd	s1,40(sp)
    80201e94:	e456                	sd	s5,8(sp)
    80201e96:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80201e98:	00000097          	auipc	ra,0x0
    80201e9c:	bf6080e7          	jalr	-1034(ra) # 80201a8e <myproc>
    80201ea0:	8aaa                	mv	s5,a0
  if((np = allocproc()) == NULL){
    80201ea2:	00000097          	auipc	ra,0x0
    80201ea6:	e28080e7          	jalr	-472(ra) # 80201cca <allocproc>
    80201eaa:	cd65                	beqz	a0,80201fa2 <fork+0x116>
    80201eac:	e852                	sd	s4,16(sp)
    80201eae:	8a2a                	mv	s4,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80201eb0:	048ab683          	ld	a3,72(s5)
    80201eb4:	6d30                	ld	a2,88(a0)
    80201eb6:	692c                	ld	a1,80(a0)
    80201eb8:	050ab503          	ld	a0,80(s5)
    80201ebc:	fffff097          	auipc	ra,0xfffff
    80201ec0:	32a080e7          	jalr	810(ra) # 802011e6 <uvmcopy>
    80201ec4:	06054063          	bltz	a0,80201f24 <fork+0x98>
    80201ec8:	f04a                	sd	s2,32(sp)
    80201eca:	ec4e                	sd	s3,24(sp)
  np->sz = p->sz;
    80201ecc:	048ab783          	ld	a5,72(s5)
    80201ed0:	04fa3423          	sd	a5,72(s4)
  np->parent = p;
    80201ed4:	035a3023          	sd	s5,32(s4)
  np->tmask = p->tmask;
    80201ed8:	170aa783          	lw	a5,368(s5)
    80201edc:	16fa2823          	sw	a5,368(s4)
  *(np->trapframe) = *(p->trapframe);
    80201ee0:	060ab683          	ld	a3,96(s5)
    80201ee4:	87b6                	mv	a5,a3
    80201ee6:	060a3703          	ld	a4,96(s4)
    80201eea:	12068693          	addi	a3,a3,288
    80201eee:	0007b803          	ld	a6,0(a5) # 1000 <_entry-0x801ff000>
    80201ef2:	6788                	ld	a0,8(a5)
    80201ef4:	6b8c                	ld	a1,16(a5)
    80201ef6:	6f90                	ld	a2,24(a5)
    80201ef8:	01073023          	sd	a6,0(a4)
    80201efc:	e708                	sd	a0,8(a4)
    80201efe:	eb0c                	sd	a1,16(a4)
    80201f00:	ef10                	sd	a2,24(a4)
    80201f02:	02078793          	addi	a5,a5,32
    80201f06:	02070713          	addi	a4,a4,32
    80201f0a:	fed792e3          	bne	a5,a3,80201eee <fork+0x62>
  np->trapframe->a0 = 0;
    80201f0e:	060a3783          	ld	a5,96(s4)
    80201f12:	0607b823          	sd	zero,112(a5)
  for(i = 0; i < NOFILE; i++)
    80201f16:	0d8a8493          	addi	s1,s5,216
    80201f1a:	0d8a0913          	addi	s2,s4,216
    80201f1e:	158a8993          	addi	s3,s5,344
    80201f22:	a015                	j	80201f46 <fork+0xba>
    freeproc(np);
    80201f24:	8552                	mv	a0,s4
    80201f26:	00000097          	auipc	ra,0x0
    80201f2a:	d3a080e7          	jalr	-710(ra) # 80201c60 <freeproc>
    release(&np->lock);
    80201f2e:	8552                	mv	a0,s4
    80201f30:	fffff097          	auipc	ra,0xfffff
    80201f34:	812080e7          	jalr	-2030(ra) # 80200742 <release>
    return -1;
    80201f38:	54fd                	li	s1,-1
    80201f3a:	6a42                	ld	s4,16(sp)
    80201f3c:	a8a1                	j	80201f94 <fork+0x108>
  for(i = 0; i < NOFILE; i++)
    80201f3e:	04a1                	addi	s1,s1,8
    80201f40:	0921                	addi	s2,s2,8
    80201f42:	01348b63          	beq	s1,s3,80201f58 <fork+0xcc>
    if(p->ofile[i])
    80201f46:	6088                	ld	a0,0(s1)
    80201f48:	d97d                	beqz	a0,80201f3e <fork+0xb2>
      np->ofile[i] = filedup(p->ofile[i]);
    80201f4a:	00002097          	auipc	ra,0x2
    80201f4e:	98c080e7          	jalr	-1652(ra) # 802038d6 <filedup>
    80201f52:	00a93023          	sd	a0,0(s2)
    80201f56:	b7e5                	j	80201f3e <fork+0xb2>
  np->cwd = edup(p->cwd);
    80201f58:	158ab503          	ld	a0,344(s5)
    80201f5c:	00004097          	auipc	ra,0x4
    80201f60:	266080e7          	jalr	614(ra) # 802061c2 <edup>
    80201f64:	14aa3c23          	sd	a0,344(s4)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80201f68:	4641                	li	a2,16
    80201f6a:	160a8593          	addi	a1,s5,352
    80201f6e:	160a0513          	addi	a0,s4,352
    80201f72:	fffff097          	auipc	ra,0xfffff
    80201f76:	962080e7          	jalr	-1694(ra) # 802008d4 <safestrcpy>
  pid = np->pid;
    80201f7a:	038a2483          	lw	s1,56(s4)
  np->state = RUNNABLE;
    80201f7e:	4789                	li	a5,2
    80201f80:	00fa2c23          	sw	a5,24(s4)
  release(&np->lock);
    80201f84:	8552                	mv	a0,s4
    80201f86:	ffffe097          	auipc	ra,0xffffe
    80201f8a:	7bc080e7          	jalr	1980(ra) # 80200742 <release>
  return pid;
    80201f8e:	7902                	ld	s2,32(sp)
    80201f90:	69e2                	ld	s3,24(sp)
    80201f92:	6a42                	ld	s4,16(sp)
}
    80201f94:	8526                	mv	a0,s1
    80201f96:	70e2                	ld	ra,56(sp)
    80201f98:	7442                	ld	s0,48(sp)
    80201f9a:	74a2                	ld	s1,40(sp)
    80201f9c:	6aa2                	ld	s5,8(sp)
    80201f9e:	6121                	addi	sp,sp,64
    80201fa0:	8082                	ret
    return -1;
    80201fa2:	54fd                	li	s1,-1
    80201fa4:	bfc5                	j	80201f94 <fork+0x108>

0000000080201fa6 <reparent>:
{
    80201fa6:	7179                	addi	sp,sp,-48
    80201fa8:	f406                	sd	ra,40(sp)
    80201faa:	f022                	sd	s0,32(sp)
    80201fac:	ec26                	sd	s1,24(sp)
    80201fae:	e84a                	sd	s2,16(sp)
    80201fb0:	e44e                	sd	s3,8(sp)
    80201fb2:	e052                	sd	s4,0(sp)
    80201fb4:	1800                	addi	s0,sp,48
    80201fb6:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fb8:	00014497          	auipc	s1,0x14
    80201fbc:	1c848493          	addi	s1,s1,456 # 80216180 <proc>
      pp->parent = initproc;
    80201fc0:	00014a17          	auipc	s4,0x14
    80201fc4:	0a0a0a13          	addi	s4,s4,160 # 80216060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fc8:	00019997          	auipc	s3,0x19
    80201fcc:	b2898993          	addi	s3,s3,-1240 # 8021aaf0 <bcache>
    80201fd0:	a029                	j	80201fda <reparent+0x34>
    80201fd2:	17848493          	addi	s1,s1,376
    80201fd6:	03348363          	beq	s1,s3,80201ffc <reparent+0x56>
    if(pp->parent == p){
    80201fda:	709c                	ld	a5,32(s1)
    80201fdc:	ff279be3          	bne	a5,s2,80201fd2 <reparent+0x2c>
      acquire(&pp->lock);
    80201fe0:	8526                	mv	a0,s1
    80201fe2:	ffffe097          	auipc	ra,0xffffe
    80201fe6:	70c080e7          	jalr	1804(ra) # 802006ee <acquire>
      pp->parent = initproc;
    80201fea:	118a3783          	ld	a5,280(s4)
    80201fee:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80201ff0:	8526                	mv	a0,s1
    80201ff2:	ffffe097          	auipc	ra,0xffffe
    80201ff6:	750080e7          	jalr	1872(ra) # 80200742 <release>
    80201ffa:	bfe1                	j	80201fd2 <reparent+0x2c>
}
    80201ffc:	70a2                	ld	ra,40(sp)
    80201ffe:	7402                	ld	s0,32(sp)
    80202000:	64e2                	ld	s1,24(sp)
    80202002:	6942                	ld	s2,16(sp)
    80202004:	69a2                	ld	s3,8(sp)
    80202006:	6a02                	ld	s4,0(sp)
    80202008:	6145                	addi	sp,sp,48
    8020200a:	8082                	ret

000000008020200c <scheduler>:
{
    8020200c:	715d                	addi	sp,sp,-80
    8020200e:	e486                	sd	ra,72(sp)
    80202010:	e0a2                	sd	s0,64(sp)
    80202012:	fc26                	sd	s1,56(sp)
    80202014:	f84a                	sd	s2,48(sp)
    80202016:	f44e                	sd	s3,40(sp)
    80202018:	f052                	sd	s4,32(sp)
    8020201a:	ec56                	sd	s5,24(sp)
    8020201c:	e85a                	sd	s6,16(sp)
    8020201e:	e45e                	sd	s7,8(sp)
    80202020:	e062                	sd	s8,0(sp)
    80202022:	0880                	addi	s0,sp,80
    80202024:	8792                	mv	a5,tp
  int id = r_tp();
    80202026:	2781                	sext.w	a5,a5
  c->proc = 0;
    80202028:	00779b13          	slli	s6,a5,0x7
    8020202c:	00014717          	auipc	a4,0x14
    80202030:	03470713          	addi	a4,a4,52 # 80216060 <pid_lock>
    80202034:	975a                	add	a4,a4,s6
    80202036:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    8020203a:	00014717          	auipc	a4,0x14
    8020203e:	04670713          	addi	a4,a4,70 # 80216080 <cpus+0x8>
    80202042:	9b3a                	add	s6,s6,a4
        c->proc = p;
    80202044:	079e                	slli	a5,a5,0x7
    80202046:	00014a97          	auipc	s5,0x14
    8020204a:	01aa8a93          	addi	s5,s5,26 # 80216060 <pid_lock>
    8020204e:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    80202050:	5a7d                	li	s4,-1
    80202052:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    80202054:	0000cb97          	auipc	s7,0xc
    80202058:	b44bbb83          	ld	s7,-1212(s7) # 8020db98 <_GLOBAL_OFFSET_TABLE_+0x48>
    8020205c:	a8a5                	j	802020d4 <scheduler+0xc8>
      release(&p->lock);
    8020205e:	8526                	mv	a0,s1
    80202060:	ffffe097          	auipc	ra,0xffffe
    80202064:	6e2080e7          	jalr	1762(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++) {
    80202068:	17848493          	addi	s1,s1,376
    8020206c:	05248a63          	beq	s1,s2,802020c0 <scheduler+0xb4>
      acquire(&p->lock);
    80202070:	8526                	mv	a0,s1
    80202072:	ffffe097          	auipc	ra,0xffffe
    80202076:	67c080e7          	jalr	1660(ra) # 802006ee <acquire>
      if(p->state == RUNNABLE) {
    8020207a:	4c9c                	lw	a5,24(s1)
    8020207c:	ff3791e3          	bne	a5,s3,8020205e <scheduler+0x52>
        p->state = RUNNING;
    80202080:	478d                	li	a5,3
    80202082:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    80202084:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    80202088:	6cbc                	ld	a5,88(s1)
    8020208a:	83b1                	srli	a5,a5,0xc
    8020208c:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    80202090:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80202094:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    80202098:	06848593          	addi	a1,s1,104
    8020209c:	855a                	mv	a0,s6
    8020209e:	00000097          	auipc	ra,0x0
    802020a2:	60e080e7          	jalr	1550(ra) # 802026ac <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802020a6:	000bb783          	ld	a5,0(s7)
    802020aa:	83b1                	srli	a5,a5,0xc
    802020ac:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802020b0:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802020b4:	12000073          	sfence.vma
        c->proc = 0;
    802020b8:	000abc23          	sd	zero,24(s5)
        found = 1;
    802020bc:	4c05                	li	s8,1
    802020be:	b745                	j	8020205e <scheduler+0x52>
    if(found == 0) {
    802020c0:	000c1a63          	bnez	s8,802020d4 <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020c4:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020c8:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802020cc:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    802020d0:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020d4:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020d8:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802020dc:	10079073          	csrw	sstatus,a5
    int found = 0;
    802020e0:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++) {
    802020e2:	00014497          	auipc	s1,0x14
    802020e6:	09e48493          	addi	s1,s1,158 # 80216180 <proc>
      if(p->state == RUNNABLE) {
    802020ea:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++) {
    802020ec:	00019917          	auipc	s2,0x19
    802020f0:	a0490913          	addi	s2,s2,-1532 # 8021aaf0 <bcache>
    802020f4:	bfb5                	j	80202070 <scheduler+0x64>

00000000802020f6 <sched>:
{
    802020f6:	7179                	addi	sp,sp,-48
    802020f8:	f406                	sd	ra,40(sp)
    802020fa:	f022                	sd	s0,32(sp)
    802020fc:	ec26                	sd	s1,24(sp)
    802020fe:	e84a                	sd	s2,16(sp)
    80202100:	e44e                	sd	s3,8(sp)
    80202102:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80202104:	00000097          	auipc	ra,0x0
    80202108:	98a080e7          	jalr	-1654(ra) # 80201a8e <myproc>
    8020210c:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    8020210e:	ffffe097          	auipc	ra,0xffffe
    80202112:	5b2080e7          	jalr	1458(ra) # 802006c0 <holding>
    80202116:	c93d                	beqz	a0,8020218c <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202118:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    8020211a:	2781                	sext.w	a5,a5
    8020211c:	079e                	slli	a5,a5,0x7
    8020211e:	00014717          	auipc	a4,0x14
    80202122:	f4270713          	addi	a4,a4,-190 # 80216060 <pid_lock>
    80202126:	97ba                	add	a5,a5,a4
    80202128:	0907a703          	lw	a4,144(a5)
    8020212c:	4785                	li	a5,1
    8020212e:	06f71763          	bne	a4,a5,8020219c <sched+0xa6>
  if(p->state == RUNNING)
    80202132:	4c98                	lw	a4,24(s1)
    80202134:	478d                	li	a5,3
    80202136:	06f70b63          	beq	a4,a5,802021ac <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020213a:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    8020213e:	8b89                	andi	a5,a5,2
  if(intr_get())
    80202140:	efb5                	bnez	a5,802021bc <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202142:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    80202144:	00014917          	auipc	s2,0x14
    80202148:	f1c90913          	addi	s2,s2,-228 # 80216060 <pid_lock>
    8020214c:	2781                	sext.w	a5,a5
    8020214e:	079e                	slli	a5,a5,0x7
    80202150:	97ca                	add	a5,a5,s2
    80202152:	0947a983          	lw	s3,148(a5)
    80202156:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80202158:	2781                	sext.w	a5,a5
    8020215a:	079e                	slli	a5,a5,0x7
    8020215c:	00014597          	auipc	a1,0x14
    80202160:	f2458593          	addi	a1,a1,-220 # 80216080 <cpus+0x8>
    80202164:	95be                	add	a1,a1,a5
    80202166:	06848513          	addi	a0,s1,104
    8020216a:	00000097          	auipc	ra,0x0
    8020216e:	542080e7          	jalr	1346(ra) # 802026ac <swtch>
    80202172:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    80202174:	2781                	sext.w	a5,a5
    80202176:	079e                	slli	a5,a5,0x7
    80202178:	993e                	add	s2,s2,a5
    8020217a:	09392a23          	sw	s3,148(s2)
}
    8020217e:	70a2                	ld	ra,40(sp)
    80202180:	7402                	ld	s0,32(sp)
    80202182:	64e2                	ld	s1,24(sp)
    80202184:	6942                	ld	s2,16(sp)
    80202186:	69a2                	ld	s3,8(sp)
    80202188:	6145                	addi	sp,sp,48
    8020218a:	8082                	ret
    panic("sched p->lock");
    8020218c:	00007517          	auipc	a0,0x7
    80202190:	4b450513          	addi	a0,a0,1204 # 80209640 <etext+0x640>
    80202194:	ffffe097          	auipc	ra,0xffffe
    80202198:	fb0080e7          	jalr	-80(ra) # 80200144 <panic>
    panic("sched locks");
    8020219c:	00007517          	auipc	a0,0x7
    802021a0:	4b450513          	addi	a0,a0,1204 # 80209650 <etext+0x650>
    802021a4:	ffffe097          	auipc	ra,0xffffe
    802021a8:	fa0080e7          	jalr	-96(ra) # 80200144 <panic>
    panic("sched running");
    802021ac:	00007517          	auipc	a0,0x7
    802021b0:	4b450513          	addi	a0,a0,1204 # 80209660 <etext+0x660>
    802021b4:	ffffe097          	auipc	ra,0xffffe
    802021b8:	f90080e7          	jalr	-112(ra) # 80200144 <panic>
    panic("sched interruptible");
    802021bc:	00007517          	auipc	a0,0x7
    802021c0:	4b450513          	addi	a0,a0,1204 # 80209670 <etext+0x670>
    802021c4:	ffffe097          	auipc	ra,0xffffe
    802021c8:	f80080e7          	jalr	-128(ra) # 80200144 <panic>

00000000802021cc <exit>:
{
    802021cc:	7179                	addi	sp,sp,-48
    802021ce:	f406                	sd	ra,40(sp)
    802021d0:	f022                	sd	s0,32(sp)
    802021d2:	ec26                	sd	s1,24(sp)
    802021d4:	e84a                	sd	s2,16(sp)
    802021d6:	e44e                	sd	s3,8(sp)
    802021d8:	e052                	sd	s4,0(sp)
    802021da:	1800                	addi	s0,sp,48
    802021dc:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802021de:	00000097          	auipc	ra,0x0
    802021e2:	8b0080e7          	jalr	-1872(ra) # 80201a8e <myproc>
    802021e6:	89aa                	mv	s3,a0
  if(p == initproc)
    802021e8:	00014797          	auipc	a5,0x14
    802021ec:	f907b783          	ld	a5,-112(a5) # 80216178 <initproc>
    802021f0:	0d850493          	addi	s1,a0,216
    802021f4:	15850913          	addi	s2,a0,344
    802021f8:	02a79363          	bne	a5,a0,8020221e <exit+0x52>
    panic("init exiting");
    802021fc:	00007517          	auipc	a0,0x7
    80202200:	48c50513          	addi	a0,a0,1164 # 80209688 <etext+0x688>
    80202204:	ffffe097          	auipc	ra,0xffffe
    80202208:	f40080e7          	jalr	-192(ra) # 80200144 <panic>
      fileclose(f);
    8020220c:	00001097          	auipc	ra,0x1
    80202210:	71c080e7          	jalr	1820(ra) # 80203928 <fileclose>
      p->ofile[fd] = 0;
    80202214:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    80202218:	04a1                	addi	s1,s1,8
    8020221a:	01248563          	beq	s1,s2,80202224 <exit+0x58>
    if(p->ofile[fd]){
    8020221e:	6088                	ld	a0,0(s1)
    80202220:	f575                	bnez	a0,8020220c <exit+0x40>
    80202222:	bfdd                	j	80202218 <exit+0x4c>
  eput(p->cwd);
    80202224:	1589b503          	ld	a0,344(s3)
    80202228:	00004097          	auipc	ra,0x4
    8020222c:	27c080e7          	jalr	636(ra) # 802064a4 <eput>
  p->cwd = 0;
    80202230:	1409bc23          	sd	zero,344(s3)
  acquire(&initproc->lock);
    80202234:	00014497          	auipc	s1,0x14
    80202238:	e2c48493          	addi	s1,s1,-468 # 80216060 <pid_lock>
    8020223c:	1184b503          	ld	a0,280(s1)
    80202240:	ffffe097          	auipc	ra,0xffffe
    80202244:	4ae080e7          	jalr	1198(ra) # 802006ee <acquire>
  wakeup1(initproc);
    80202248:	1184b503          	ld	a0,280(s1)
    8020224c:	fffff097          	auipc	ra,0xfffff
    80202250:	656080e7          	jalr	1622(ra) # 802018a2 <wakeup1>
  release(&initproc->lock);
    80202254:	1184b503          	ld	a0,280(s1)
    80202258:	ffffe097          	auipc	ra,0xffffe
    8020225c:	4ea080e7          	jalr	1258(ra) # 80200742 <release>
  acquire(&p->lock);
    80202260:	854e                	mv	a0,s3
    80202262:	ffffe097          	auipc	ra,0xffffe
    80202266:	48c080e7          	jalr	1164(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    8020226a:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    8020226e:	854e                	mv	a0,s3
    80202270:	ffffe097          	auipc	ra,0xffffe
    80202274:	4d2080e7          	jalr	1234(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    80202278:	8526                	mv	a0,s1
    8020227a:	ffffe097          	auipc	ra,0xffffe
    8020227e:	474080e7          	jalr	1140(ra) # 802006ee <acquire>
  acquire(&p->lock);
    80202282:	854e                	mv	a0,s3
    80202284:	ffffe097          	auipc	ra,0xffffe
    80202288:	46a080e7          	jalr	1130(ra) # 802006ee <acquire>
  reparent(p);
    8020228c:	854e                	mv	a0,s3
    8020228e:	00000097          	auipc	ra,0x0
    80202292:	d18080e7          	jalr	-744(ra) # 80201fa6 <reparent>
  wakeup1(original_parent);
    80202296:	8526                	mv	a0,s1
    80202298:	fffff097          	auipc	ra,0xfffff
    8020229c:	60a080e7          	jalr	1546(ra) # 802018a2 <wakeup1>
  p->xstate = status;
    802022a0:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    802022a4:	4791                	li	a5,4
    802022a6:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    802022aa:	8526                	mv	a0,s1
    802022ac:	ffffe097          	auipc	ra,0xffffe
    802022b0:	496080e7          	jalr	1174(ra) # 80200742 <release>
  sched();
    802022b4:	00000097          	auipc	ra,0x0
    802022b8:	e42080e7          	jalr	-446(ra) # 802020f6 <sched>
  panic("zombie exit");
    802022bc:	00007517          	auipc	a0,0x7
    802022c0:	3dc50513          	addi	a0,a0,988 # 80209698 <etext+0x698>
    802022c4:	ffffe097          	auipc	ra,0xffffe
    802022c8:	e80080e7          	jalr	-384(ra) # 80200144 <panic>

00000000802022cc <yield>:
{
    802022cc:	1101                	addi	sp,sp,-32
    802022ce:	ec06                	sd	ra,24(sp)
    802022d0:	e822                	sd	s0,16(sp)
    802022d2:	e426                	sd	s1,8(sp)
    802022d4:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802022d6:	fffff097          	auipc	ra,0xfffff
    802022da:	7b8080e7          	jalr	1976(ra) # 80201a8e <myproc>
    802022de:	84aa                	mv	s1,a0
  acquire(&p->lock);
    802022e0:	ffffe097          	auipc	ra,0xffffe
    802022e4:	40e080e7          	jalr	1038(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    802022e8:	4789                	li	a5,2
    802022ea:	cc9c                	sw	a5,24(s1)
  sched();
    802022ec:	00000097          	auipc	ra,0x0
    802022f0:	e0a080e7          	jalr	-502(ra) # 802020f6 <sched>
  release(&p->lock);
    802022f4:	8526                	mv	a0,s1
    802022f6:	ffffe097          	auipc	ra,0xffffe
    802022fa:	44c080e7          	jalr	1100(ra) # 80200742 <release>
}
    802022fe:	60e2                	ld	ra,24(sp)
    80202300:	6442                	ld	s0,16(sp)
    80202302:	64a2                	ld	s1,8(sp)
    80202304:	6105                	addi	sp,sp,32
    80202306:	8082                	ret

0000000080202308 <sleep>:
{
    80202308:	7179                	addi	sp,sp,-48
    8020230a:	f406                	sd	ra,40(sp)
    8020230c:	f022                	sd	s0,32(sp)
    8020230e:	ec26                	sd	s1,24(sp)
    80202310:	e84a                	sd	s2,16(sp)
    80202312:	e44e                	sd	s3,8(sp)
    80202314:	1800                	addi	s0,sp,48
    80202316:	89aa                	mv	s3,a0
    80202318:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020231a:	fffff097          	auipc	ra,0xfffff
    8020231e:	774080e7          	jalr	1908(ra) # 80201a8e <myproc>
    80202322:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    80202324:	05250663          	beq	a0,s2,80202370 <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    80202328:	ffffe097          	auipc	ra,0xffffe
    8020232c:	3c6080e7          	jalr	966(ra) # 802006ee <acquire>
    release(lk);
    80202330:	854a                	mv	a0,s2
    80202332:	ffffe097          	auipc	ra,0xffffe
    80202336:	410080e7          	jalr	1040(ra) # 80200742 <release>
  p->chan = chan;
    8020233a:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    8020233e:	4785                	li	a5,1
    80202340:	cc9c                	sw	a5,24(s1)
  sched();
    80202342:	00000097          	auipc	ra,0x0
    80202346:	db4080e7          	jalr	-588(ra) # 802020f6 <sched>
  p->chan = 0;
    8020234a:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    8020234e:	8526                	mv	a0,s1
    80202350:	ffffe097          	auipc	ra,0xffffe
    80202354:	3f2080e7          	jalr	1010(ra) # 80200742 <release>
    acquire(lk);
    80202358:	854a                	mv	a0,s2
    8020235a:	ffffe097          	auipc	ra,0xffffe
    8020235e:	394080e7          	jalr	916(ra) # 802006ee <acquire>
}
    80202362:	70a2                	ld	ra,40(sp)
    80202364:	7402                	ld	s0,32(sp)
    80202366:	64e2                	ld	s1,24(sp)
    80202368:	6942                	ld	s2,16(sp)
    8020236a:	69a2                	ld	s3,8(sp)
    8020236c:	6145                	addi	sp,sp,48
    8020236e:	8082                	ret
  p->chan = chan;
    80202370:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    80202374:	4785                	li	a5,1
    80202376:	cd1c                	sw	a5,24(a0)
  sched();
    80202378:	00000097          	auipc	ra,0x0
    8020237c:	d7e080e7          	jalr	-642(ra) # 802020f6 <sched>
  p->chan = 0;
    80202380:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    80202384:	bff9                	j	80202362 <sleep+0x5a>

0000000080202386 <wait>:
{
    80202386:	715d                	addi	sp,sp,-80
    80202388:	e486                	sd	ra,72(sp)
    8020238a:	e0a2                	sd	s0,64(sp)
    8020238c:	fc26                	sd	s1,56(sp)
    8020238e:	f84a                	sd	s2,48(sp)
    80202390:	f44e                	sd	s3,40(sp)
    80202392:	f052                	sd	s4,32(sp)
    80202394:	ec56                	sd	s5,24(sp)
    80202396:	e85a                	sd	s6,16(sp)
    80202398:	e45e                	sd	s7,8(sp)
    8020239a:	0880                	addi	s0,sp,80
    8020239c:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    8020239e:	fffff097          	auipc	ra,0xfffff
    802023a2:	6f0080e7          	jalr	1776(ra) # 80201a8e <myproc>
    802023a6:	892a                	mv	s2,a0
  acquire(&p->lock);
    802023a8:	ffffe097          	auipc	ra,0xffffe
    802023ac:	346080e7          	jalr	838(ra) # 802006ee <acquire>
    havekids = 0;
    802023b0:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    802023b2:	4a11                	li	s4,4
        havekids = 1;
    802023b4:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    802023b6:	00018997          	auipc	s3,0x18
    802023ba:	73a98993          	addi	s3,s3,1850 # 8021aaf0 <bcache>
    802023be:	a075                	j	8020246a <wait+0xe4>
          pid = np->pid;
    802023c0:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802023c4:	000b0c63          	beqz	s6,802023dc <wait+0x56>
    802023c8:	4611                	li	a2,4
    802023ca:	03448593          	addi	a1,s1,52
    802023ce:	855a                	mv	a0,s6
    802023d0:	fffff097          	auipc	ra,0xfffff
    802023d4:	fe8080e7          	jalr	-24(ra) # 802013b8 <copyout2>
    802023d8:	02054d63          	bltz	a0,80202412 <wait+0x8c>
          freeproc(np);
    802023dc:	8526                	mv	a0,s1
    802023de:	00000097          	auipc	ra,0x0
    802023e2:	882080e7          	jalr	-1918(ra) # 80201c60 <freeproc>
          release(&np->lock);
    802023e6:	8526                	mv	a0,s1
    802023e8:	ffffe097          	auipc	ra,0xffffe
    802023ec:	35a080e7          	jalr	858(ra) # 80200742 <release>
          release(&p->lock);
    802023f0:	854a                	mv	a0,s2
    802023f2:	ffffe097          	auipc	ra,0xffffe
    802023f6:	350080e7          	jalr	848(ra) # 80200742 <release>
}
    802023fa:	854e                	mv	a0,s3
    802023fc:	60a6                	ld	ra,72(sp)
    802023fe:	6406                	ld	s0,64(sp)
    80202400:	74e2                	ld	s1,56(sp)
    80202402:	7942                	ld	s2,48(sp)
    80202404:	79a2                	ld	s3,40(sp)
    80202406:	7a02                	ld	s4,32(sp)
    80202408:	6ae2                	ld	s5,24(sp)
    8020240a:	6b42                	ld	s6,16(sp)
    8020240c:	6ba2                	ld	s7,8(sp)
    8020240e:	6161                	addi	sp,sp,80
    80202410:	8082                	ret
            release(&np->lock);
    80202412:	8526                	mv	a0,s1
    80202414:	ffffe097          	auipc	ra,0xffffe
    80202418:	32e080e7          	jalr	814(ra) # 80200742 <release>
            release(&p->lock);
    8020241c:	854a                	mv	a0,s2
    8020241e:	ffffe097          	auipc	ra,0xffffe
    80202422:	324080e7          	jalr	804(ra) # 80200742 <release>
            return -1;
    80202426:	59fd                	li	s3,-1
    80202428:	bfc9                	j	802023fa <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    8020242a:	17848493          	addi	s1,s1,376
    8020242e:	03348463          	beq	s1,s3,80202456 <wait+0xd0>
      if(np->parent == p){
    80202432:	709c                	ld	a5,32(s1)
    80202434:	ff279be3          	bne	a5,s2,8020242a <wait+0xa4>
        acquire(&np->lock);
    80202438:	8526                	mv	a0,s1
    8020243a:	ffffe097          	auipc	ra,0xffffe
    8020243e:	2b4080e7          	jalr	692(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202442:	4c9c                	lw	a5,24(s1)
    80202444:	f7478ee3          	beq	a5,s4,802023c0 <wait+0x3a>
        release(&np->lock);
    80202448:	8526                	mv	a0,s1
    8020244a:	ffffe097          	auipc	ra,0xffffe
    8020244e:	2f8080e7          	jalr	760(ra) # 80200742 <release>
        havekids = 1;
    80202452:	8756                	mv	a4,s5
    80202454:	bfd9                	j	8020242a <wait+0xa4>
    if(!havekids || p->killed){
    80202456:	c305                	beqz	a4,80202476 <wait+0xf0>
    80202458:	03092783          	lw	a5,48(s2)
    8020245c:	ef89                	bnez	a5,80202476 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    8020245e:	85ca                	mv	a1,s2
    80202460:	854a                	mv	a0,s2
    80202462:	00000097          	auipc	ra,0x0
    80202466:	ea6080e7          	jalr	-346(ra) # 80202308 <sleep>
    havekids = 0;
    8020246a:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    8020246c:	00014497          	auipc	s1,0x14
    80202470:	d1448493          	addi	s1,s1,-748 # 80216180 <proc>
    80202474:	bf7d                	j	80202432 <wait+0xac>
      release(&p->lock);
    80202476:	854a                	mv	a0,s2
    80202478:	ffffe097          	auipc	ra,0xffffe
    8020247c:	2ca080e7          	jalr	714(ra) # 80200742 <release>
      return -1;
    80202480:	59fd                	li	s3,-1
    80202482:	bfa5                	j	802023fa <wait+0x74>

0000000080202484 <wakeup>:
{
    80202484:	7139                	addi	sp,sp,-64
    80202486:	fc06                	sd	ra,56(sp)
    80202488:	f822                	sd	s0,48(sp)
    8020248a:	f426                	sd	s1,40(sp)
    8020248c:	f04a                	sd	s2,32(sp)
    8020248e:	ec4e                	sd	s3,24(sp)
    80202490:	e852                	sd	s4,16(sp)
    80202492:	e456                	sd	s5,8(sp)
    80202494:	0080                	addi	s0,sp,64
    80202496:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    80202498:	00014497          	auipc	s1,0x14
    8020249c:	ce848493          	addi	s1,s1,-792 # 80216180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    802024a0:	4985                	li	s3,1
      p->state = RUNNABLE;
    802024a2:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    802024a4:	00018917          	auipc	s2,0x18
    802024a8:	64c90913          	addi	s2,s2,1612 # 8021aaf0 <bcache>
    802024ac:	a811                	j	802024c0 <wakeup+0x3c>
    release(&p->lock);
    802024ae:	8526                	mv	a0,s1
    802024b0:	ffffe097          	auipc	ra,0xffffe
    802024b4:	292080e7          	jalr	658(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    802024b8:	17848493          	addi	s1,s1,376
    802024bc:	03248063          	beq	s1,s2,802024dc <wakeup+0x58>
    acquire(&p->lock);
    802024c0:	8526                	mv	a0,s1
    802024c2:	ffffe097          	auipc	ra,0xffffe
    802024c6:	22c080e7          	jalr	556(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    802024ca:	4c9c                	lw	a5,24(s1)
    802024cc:	ff3791e3          	bne	a5,s3,802024ae <wakeup+0x2a>
    802024d0:	749c                	ld	a5,40(s1)
    802024d2:	fd479ee3          	bne	a5,s4,802024ae <wakeup+0x2a>
      p->state = RUNNABLE;
    802024d6:	0154ac23          	sw	s5,24(s1)
    802024da:	bfd1                	j	802024ae <wakeup+0x2a>
}
    802024dc:	70e2                	ld	ra,56(sp)
    802024de:	7442                	ld	s0,48(sp)
    802024e0:	74a2                	ld	s1,40(sp)
    802024e2:	7902                	ld	s2,32(sp)
    802024e4:	69e2                	ld	s3,24(sp)
    802024e6:	6a42                	ld	s4,16(sp)
    802024e8:	6aa2                	ld	s5,8(sp)
    802024ea:	6121                	addi	sp,sp,64
    802024ec:	8082                	ret

00000000802024ee <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    802024ee:	7179                	addi	sp,sp,-48
    802024f0:	f406                	sd	ra,40(sp)
    802024f2:	f022                	sd	s0,32(sp)
    802024f4:	ec26                	sd	s1,24(sp)
    802024f6:	e84a                	sd	s2,16(sp)
    802024f8:	e44e                	sd	s3,8(sp)
    802024fa:	1800                	addi	s0,sp,48
    802024fc:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    802024fe:	00014497          	auipc	s1,0x14
    80202502:	c8248493          	addi	s1,s1,-894 # 80216180 <proc>
    80202506:	00018997          	auipc	s3,0x18
    8020250a:	5ea98993          	addi	s3,s3,1514 # 8021aaf0 <bcache>
    acquire(&p->lock);
    8020250e:	8526                	mv	a0,s1
    80202510:	ffffe097          	auipc	ra,0xffffe
    80202514:	1de080e7          	jalr	478(ra) # 802006ee <acquire>
    if(p->pid == pid){
    80202518:	5c9c                	lw	a5,56(s1)
    8020251a:	01278d63          	beq	a5,s2,80202534 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    8020251e:	8526                	mv	a0,s1
    80202520:	ffffe097          	auipc	ra,0xffffe
    80202524:	222080e7          	jalr	546(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    80202528:	17848493          	addi	s1,s1,376
    8020252c:	ff3491e3          	bne	s1,s3,8020250e <kill+0x20>
  }
  return -1;
    80202530:	557d                	li	a0,-1
    80202532:	a821                	j	8020254a <kill+0x5c>
      p->killed = 1;
    80202534:	4785                	li	a5,1
    80202536:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    80202538:	4c98                	lw	a4,24(s1)
    8020253a:	00f70f63          	beq	a4,a5,80202558 <kill+0x6a>
      release(&p->lock);
    8020253e:	8526                	mv	a0,s1
    80202540:	ffffe097          	auipc	ra,0xffffe
    80202544:	202080e7          	jalr	514(ra) # 80200742 <release>
      return 0;
    80202548:	4501                	li	a0,0
}
    8020254a:	70a2                	ld	ra,40(sp)
    8020254c:	7402                	ld	s0,32(sp)
    8020254e:	64e2                	ld	s1,24(sp)
    80202550:	6942                	ld	s2,16(sp)
    80202552:	69a2                	ld	s3,8(sp)
    80202554:	6145                	addi	sp,sp,48
    80202556:	8082                	ret
        p->state = RUNNABLE;
    80202558:	4789                	li	a5,2
    8020255a:	cc9c                	sw	a5,24(s1)
    8020255c:	b7cd                	j	8020253e <kill+0x50>

000000008020255e <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    8020255e:	1101                	addi	sp,sp,-32
    80202560:	ec06                	sd	ra,24(sp)
    80202562:	e822                	sd	s0,16(sp)
    80202564:	e426                	sd	s1,8(sp)
    80202566:	1000                	addi	s0,sp,32
    80202568:	84aa                	mv	s1,a0
    8020256a:	852e                	mv	a0,a1
    8020256c:	85b2                	mv	a1,a2
    8020256e:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    80202570:	c891                	beqz	s1,80202584 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202572:	fffff097          	auipc	ra,0xfffff
    80202576:	e46080e7          	jalr	-442(ra) # 802013b8 <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    8020257a:	60e2                	ld	ra,24(sp)
    8020257c:	6442                	ld	s0,16(sp)
    8020257e:	64a2                	ld	s1,8(sp)
    80202580:	6105                	addi	sp,sp,32
    80202582:	8082                	ret
    memmove((char *)dst, src, len);
    80202584:	0006861b          	sext.w	a2,a3
    80202588:	ffffe097          	auipc	ra,0xffffe
    8020258c:	25e080e7          	jalr	606(ra) # 802007e6 <memmove>
    return 0;
    80202590:	8526                	mv	a0,s1
    80202592:	b7e5                	j	8020257a <either_copyout+0x1c>

0000000080202594 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    80202594:	1101                	addi	sp,sp,-32
    80202596:	ec06                	sd	ra,24(sp)
    80202598:	e822                	sd	s0,16(sp)
    8020259a:	e426                	sd	s1,8(sp)
    8020259c:	1000                	addi	s0,sp,32
    8020259e:	84ae                	mv	s1,a1
    802025a0:	85b2                	mv	a1,a2
    802025a2:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    802025a4:	c891                	beqz	s1,802025b8 <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    802025a6:	fffff097          	auipc	ra,0xfffff
    802025aa:	ef2080e7          	jalr	-270(ra) # 80201498 <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    802025ae:	60e2                	ld	ra,24(sp)
    802025b0:	6442                	ld	s0,16(sp)
    802025b2:	64a2                	ld	s1,8(sp)
    802025b4:	6105                	addi	sp,sp,32
    802025b6:	8082                	ret
    memmove(dst, (char*)src, len);
    802025b8:	0006861b          	sext.w	a2,a3
    802025bc:	ffffe097          	auipc	ra,0xffffe
    802025c0:	22a080e7          	jalr	554(ra) # 802007e6 <memmove>
    return 0;
    802025c4:	8526                	mv	a0,s1
    802025c6:	b7e5                	j	802025ae <either_copyin+0x1a>

00000000802025c8 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    802025c8:	715d                	addi	sp,sp,-80
    802025ca:	e486                	sd	ra,72(sp)
    802025cc:	e0a2                	sd	s0,64(sp)
    802025ce:	fc26                	sd	s1,56(sp)
    802025d0:	f84a                	sd	s2,48(sp)
    802025d2:	f44e                	sd	s3,40(sp)
    802025d4:	f052                	sd	s4,32(sp)
    802025d6:	ec56                	sd	s5,24(sp)
    802025d8:	e85a                	sd	s6,16(sp)
    802025da:	e45e                	sd	s7,8(sp)
    802025dc:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    802025de:	00007517          	auipc	a0,0x7
    802025e2:	0d250513          	addi	a0,a0,210 # 802096b0 <etext+0x6b0>
    802025e6:	ffffe097          	auipc	ra,0xffffe
    802025ea:	ba8080e7          	jalr	-1112(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    802025ee:	00014497          	auipc	s1,0x14
    802025f2:	cf248493          	addi	s1,s1,-782 # 802162e0 <proc+0x160>
    802025f6:	00018917          	auipc	s2,0x18
    802025fa:	65a90913          	addi	s2,s2,1626 # 8021ac50 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    802025fe:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    80202600:	00007997          	auipc	s3,0x7
    80202604:	0a898993          	addi	s3,s3,168 # 802096a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202608:	00007a97          	auipc	s5,0x7
    8020260c:	0c0a8a93          	addi	s5,s5,192 # 802096c8 <etext+0x6c8>
    printf("\n");
    80202610:	00007a17          	auipc	s4,0x7
    80202614:	a10a0a13          	addi	s4,s4,-1520 # 80209020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202618:	0000bb97          	auipc	s7,0xb
    8020261c:	a28b8b93          	addi	s7,s7,-1496 # 8020d040 <states.0>
    80202620:	a01d                	j	80202646 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202622:	ee86b703          	ld	a4,-280(a3)
    80202626:	ed86a583          	lw	a1,-296(a3)
    8020262a:	8556                	mv	a0,s5
    8020262c:	ffffe097          	auipc	ra,0xffffe
    80202630:	b62080e7          	jalr	-1182(ra) # 8020018e <printf>
    printf("\n");
    80202634:	8552                	mv	a0,s4
    80202636:	ffffe097          	auipc	ra,0xffffe
    8020263a:	b58080e7          	jalr	-1192(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    8020263e:	17848493          	addi	s1,s1,376
    80202642:	03248263          	beq	s1,s2,80202666 <procdump+0x9e>
    if(p->state == UNUSED)
    80202646:	86a6                	mv	a3,s1
    80202648:	eb84a783          	lw	a5,-328(s1)
    8020264c:	dbed                	beqz	a5,8020263e <procdump+0x76>
      state = "???";
    8020264e:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202650:	fcfb69e3          	bltu	s6,a5,80202622 <procdump+0x5a>
    80202654:	02079713          	slli	a4,a5,0x20
    80202658:	01d75793          	srli	a5,a4,0x1d
    8020265c:	97de                	add	a5,a5,s7
    8020265e:	6390                	ld	a2,0(a5)
    80202660:	f269                	bnez	a2,80202622 <procdump+0x5a>
      state = "???";
    80202662:	864e                	mv	a2,s3
    80202664:	bf7d                	j	80202622 <procdump+0x5a>
  }
}
    80202666:	60a6                	ld	ra,72(sp)
    80202668:	6406                	ld	s0,64(sp)
    8020266a:	74e2                	ld	s1,56(sp)
    8020266c:	7942                	ld	s2,48(sp)
    8020266e:	79a2                	ld	s3,40(sp)
    80202670:	7a02                	ld	s4,32(sp)
    80202672:	6ae2                	ld	s5,24(sp)
    80202674:	6b42                	ld	s6,16(sp)
    80202676:	6ba2                	ld	s7,8(sp)
    80202678:	6161                	addi	sp,sp,80
    8020267a:	8082                	ret

000000008020267c <procnum>:

uint64
procnum(void)
{
    8020267c:	1141                	addi	sp,sp,-16
    8020267e:	e422                	sd	s0,8(sp)
    80202680:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80202682:	00014797          	auipc	a5,0x14
    80202686:	afe78793          	addi	a5,a5,-1282 # 80216180 <proc>
  int num = 0;
    8020268a:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    8020268c:	00018697          	auipc	a3,0x18
    80202690:	46468693          	addi	a3,a3,1124 # 8021aaf0 <bcache>
    80202694:	a029                	j	8020269e <procnum+0x22>
    80202696:	17878793          	addi	a5,a5,376
    8020269a:	00d78663          	beq	a5,a3,802026a6 <procnum+0x2a>
    if (p->state != UNUSED) {
    8020269e:	4f98                	lw	a4,24(a5)
    802026a0:	db7d                	beqz	a4,80202696 <procnum+0x1a>
      num++;
    802026a2:	2505                	addiw	a0,a0,1
    802026a4:	bfcd                	j	80202696 <procnum+0x1a>
    }
  }

  return num;
}
    802026a6:	6422                	ld	s0,8(sp)
    802026a8:	0141                	addi	sp,sp,16
    802026aa:	8082                	ret

00000000802026ac <swtch>:
    802026ac:	00153023          	sd	ra,0(a0)
    802026b0:	00253423          	sd	sp,8(a0)
    802026b4:	e900                	sd	s0,16(a0)
    802026b6:	ed04                	sd	s1,24(a0)
    802026b8:	03253023          	sd	s2,32(a0)
    802026bc:	03353423          	sd	s3,40(a0)
    802026c0:	03453823          	sd	s4,48(a0)
    802026c4:	03553c23          	sd	s5,56(a0)
    802026c8:	05653023          	sd	s6,64(a0)
    802026cc:	05753423          	sd	s7,72(a0)
    802026d0:	05853823          	sd	s8,80(a0)
    802026d4:	05953c23          	sd	s9,88(a0)
    802026d8:	07a53023          	sd	s10,96(a0)
    802026dc:	07b53423          	sd	s11,104(a0)
    802026e0:	0005b083          	ld	ra,0(a1)
    802026e4:	0085b103          	ld	sp,8(a1)
    802026e8:	6980                	ld	s0,16(a1)
    802026ea:	6d84                	ld	s1,24(a1)
    802026ec:	0205b903          	ld	s2,32(a1)
    802026f0:	0285b983          	ld	s3,40(a1)
    802026f4:	0305ba03          	ld	s4,48(a1)
    802026f8:	0385ba83          	ld	s5,56(a1)
    802026fc:	0405bb03          	ld	s6,64(a1)
    80202700:	0485bb83          	ld	s7,72(a1)
    80202704:	0505bc03          	ld	s8,80(a1)
    80202708:	0585bc83          	ld	s9,88(a1)
    8020270c:	0605bd03          	ld	s10,96(a1)
    80202710:	0685bd83          	ld	s11,104(a1)
    80202714:	8082                	ret

0000000080202716 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202716:	1141                	addi	sp,sp,-16
    80202718:	e406                	sd	ra,8(sp)
    8020271a:	e022                	sd	s0,0(sp)
    8020271c:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    8020271e:	0000b797          	auipc	a5,0xb
    80202722:	44a7b783          	ld	a5,1098(a5) # 8020db68 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202726:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020272a:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    8020272e:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202732:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202736:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    8020273a:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    8020273e:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202742:	00003097          	auipc	ra,0x3
    80202746:	a44080e7          	jalr	-1468(ra) # 80205186 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    8020274a:	60a2                	ld	ra,8(sp)
    8020274c:	6402                	ld	s0,0(sp)
    8020274e:	0141                	addi	sp,sp,16
    80202750:	8082                	ret

0000000080202752 <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202752:	1141                	addi	sp,sp,-16
    80202754:	e406                	sd	ra,8(sp)
    80202756:	e022                	sd	s0,0(sp)
    80202758:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    8020275a:	fffff097          	auipc	ra,0xfffff
    8020275e:	334080e7          	jalr	820(ra) # 80201a8e <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202762:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202766:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202768:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    8020276c:	0000b697          	auipc	a3,0xb
    80202770:	3ec6b683          	ld	a3,1004(a3) # 8020db58 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202774:	0000b717          	auipc	a4,0xb
    80202778:	41473703          	ld	a4,1044(a4) # 8020db88 <_GLOBAL_OFFSET_TABLE_+0x38>
    8020277c:	8f15                	sub	a4,a4,a3
    8020277e:	040007b7          	lui	a5,0x4000
    80202782:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202784:	07b2                	slli	a5,a5,0xc
    80202786:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202788:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    8020278c:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    8020278e:	18002673          	csrr	a2,satp
    80202792:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202794:	7130                	ld	a2,96(a0)
    80202796:	6138                	ld	a4,64(a0)
    80202798:	6585                	lui	a1,0x1
    8020279a:	972e                	add	a4,a4,a1
    8020279c:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    8020279e:	7138                	ld	a4,96(a0)
    802027a0:	00000617          	auipc	a2,0x0
    802027a4:	0fc60613          	addi	a2,a2,252 # 8020289c <usertrap>
    802027a8:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    802027aa:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    802027ac:	8612                	mv	a2,tp
    802027ae:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802027b0:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    802027b4:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    802027b8:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802027bc:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    802027c0:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    802027c2:	6f18                	ld	a4,24(a4)
    802027c4:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    802027c8:	692c                	ld	a1,80(a0)
    802027ca:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    802027cc:	0000b717          	auipc	a4,0xb
    802027d0:	39473703          	ld	a4,916(a4) # 8020db60 <_GLOBAL_OFFSET_TABLE_+0x10>
    802027d4:	8f15                	sub	a4,a4,a3
    802027d6:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    802027d8:	577d                	li	a4,-1
    802027da:	177e                	slli	a4,a4,0x3f
    802027dc:	8dd9                	or	a1,a1,a4
    802027de:	02000537          	lui	a0,0x2000
    802027e2:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    802027e4:	0536                	slli	a0,a0,0xd
    802027e6:	9782                	jalr	a5
}
    802027e8:	60a2                	ld	ra,8(sp)
    802027ea:	6402                	ld	s0,0(sp)
    802027ec:	0141                	addi	sp,sp,16
    802027ee:	8082                	ret

00000000802027f0 <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    802027f0:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    802027f4:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    802027f6:	0a07d263          	bgez	a5,8020289a <devintr+0xaa>
int devintr(void) {
    802027fa:	1101                	addi	sp,sp,-32
    802027fc:	ec06                	sd	ra,24(sp)
    802027fe:	e822                	sd	s0,16(sp)
    80202800:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202802:	0ff7f713          	zext.b	a4,a5
    80202806:	46a5                	li	a3,9
    80202808:	00d70c63          	beq	a4,a3,80202820 <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    8020280c:	577d                	li	a4,-1
    8020280e:	177e                	slli	a4,a4,0x3f
    80202810:	0715                	addi	a4,a4,5
	else { return 0;}
    80202812:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202814:	06e78d63          	beq	a5,a4,8020288e <devintr+0x9e>
}
    80202818:	60e2                	ld	ra,24(sp)
    8020281a:	6442                	ld	s0,16(sp)
    8020281c:	6105                	addi	sp,sp,32
    8020281e:	8082                	ret
    80202820:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202822:	00004097          	auipc	ra,0x4
    80202826:	4d8080e7          	jalr	1240(ra) # 80206cfa <plic_claim>
    8020282a:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    8020282c:	47a9                	li	a5,10
    8020282e:	00f50963          	beq	a0,a5,80202840 <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202832:	4785                	li	a5,1
    80202834:	02f50e63          	beq	a0,a5,80202870 <devintr+0x80>
		return 1;
    80202838:	4505                	li	a0,1
		else if (irq) {
    8020283a:	e0a1                	bnez	s1,8020287a <devintr+0x8a>
    8020283c:	64a2                	ld	s1,8(sp)
    8020283e:	bfe9                	j	80202818 <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202840:	4501                	li	a0,0
    80202842:	4581                	li	a1,0
    80202844:	4601                	li	a2,0
    80202846:	4681                	li	a3,0
    80202848:	4889                	li	a7,2
    8020284a:	00000073          	ecall
    8020284e:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202850:	57fd                	li	a5,-1
    80202852:	00f51a63          	bne	a0,a5,80202866 <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202856:	8526                	mv	a0,s1
    80202858:	00004097          	auipc	ra,0x4
    8020285c:	4cc080e7          	jalr	1228(ra) # 80206d24 <plic_complete>
		return 1;
    80202860:	4505                	li	a0,1
    80202862:	64a2                	ld	s1,8(sp)
    80202864:	bf55                	j	80202818 <devintr+0x28>
				consoleintr(c);
    80202866:	00004097          	auipc	ra,0x4
    8020286a:	6e0080e7          	jalr	1760(ra) # 80206f46 <consoleintr>
    8020286e:	b7e5                	j	80202856 <devintr+0x66>
			disk_intr();
    80202870:	00003097          	auipc	ra,0x3
    80202874:	9d6080e7          	jalr	-1578(ra) # 80205246 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202878:	bff9                	j	80202856 <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    8020287a:	85a6                	mv	a1,s1
    8020287c:	00007517          	auipc	a0,0x7
    80202880:	e8450513          	addi	a0,a0,-380 # 80209700 <etext+0x700>
    80202884:	ffffe097          	auipc	ra,0xffffe
    80202888:	90a080e7          	jalr	-1782(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    8020288c:	b7e9                	j	80202856 <devintr+0x66>
		timer_tick();
    8020288e:	00003097          	auipc	ra,0x3
    80202892:	91e080e7          	jalr	-1762(ra) # 802051ac <timer_tick>
		return 2;
    80202896:	4509                	li	a0,2
    80202898:	b741                	j	80202818 <devintr+0x28>
}
    8020289a:	8082                	ret

000000008020289c <usertrap>:
{
    8020289c:	1101                	addi	sp,sp,-32
    8020289e:	ec06                	sd	ra,24(sp)
    802028a0:	e822                	sd	s0,16(sp)
    802028a2:	e426                	sd	s1,8(sp)
    802028a4:	e04a                	sd	s2,0(sp)
    802028a6:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028a8:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    802028ac:	1007f793          	andi	a5,a5,256
    802028b0:	e3ad                	bnez	a5,80202912 <usertrap+0x76>
  asm volatile("csrw stvec, %0" : : "r" (x));
    802028b2:	0000b797          	auipc	a5,0xb
    802028b6:	2b67b783          	ld	a5,694(a5) # 8020db68 <_GLOBAL_OFFSET_TABLE_+0x18>
    802028ba:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    802028be:	fffff097          	auipc	ra,0xfffff
    802028c2:	1d0080e7          	jalr	464(ra) # 80201a8e <myproc>
    802028c6:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    802028c8:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    802028ca:	14102773          	csrr	a4,sepc
    802028ce:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    802028d0:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    802028d4:	47a1                	li	a5,8
    802028d6:	04f71c63          	bne	a4,a5,8020292e <usertrap+0x92>
    if(p->killed)
    802028da:	591c                	lw	a5,48(a0)
    802028dc:	e3b9                	bnez	a5,80202922 <usertrap+0x86>
    p->trapframe->epc += 4;
    802028de:	70b8                	ld	a4,96(s1)
    802028e0:	6f1c                	ld	a5,24(a4)
    802028e2:	0791                	addi	a5,a5,4
    802028e4:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028e6:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802028ea:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802028ee:	10079073          	csrw	sstatus,a5
    syscall();
    802028f2:	00000097          	auipc	ra,0x0
    802028f6:	5d4080e7          	jalr	1492(ra) # 80202ec6 <syscall>
  if(p->killed)
    802028fa:	589c                	lw	a5,48(s1)
    802028fc:	ebd1                	bnez	a5,80202990 <usertrap+0xf4>
  usertrapret();
    802028fe:	00000097          	auipc	ra,0x0
    80202902:	e54080e7          	jalr	-428(ra) # 80202752 <usertrapret>
}
    80202906:	60e2                	ld	ra,24(sp)
    80202908:	6442                	ld	s0,16(sp)
    8020290a:	64a2                	ld	s1,8(sp)
    8020290c:	6902                	ld	s2,0(sp)
    8020290e:	6105                	addi	sp,sp,32
    80202910:	8082                	ret
    panic("usertrap: not from user mode");
    80202912:	00007517          	auipc	a0,0x7
    80202916:	e0e50513          	addi	a0,a0,-498 # 80209720 <etext+0x720>
    8020291a:	ffffe097          	auipc	ra,0xffffe
    8020291e:	82a080e7          	jalr	-2006(ra) # 80200144 <panic>
      exit(-1);
    80202922:	557d                	li	a0,-1
    80202924:	00000097          	auipc	ra,0x0
    80202928:	8a8080e7          	jalr	-1880(ra) # 802021cc <exit>
    8020292c:	bf4d                	j	802028de <usertrap+0x42>
  else if((which_dev = devintr()) != 0){
    8020292e:	00000097          	auipc	ra,0x0
    80202932:	ec2080e7          	jalr	-318(ra) # 802027f0 <devintr>
    80202936:	892a                	mv	s2,a0
    80202938:	c501                	beqz	a0,80202940 <usertrap+0xa4>
  if(p->killed)
    8020293a:	589c                	lw	a5,48(s1)
    8020293c:	c3b1                	beqz	a5,80202980 <usertrap+0xe4>
    8020293e:	a825                	j	80202976 <usertrap+0xda>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202940:	142025f3          	csrr	a1,scause
    printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202944:	16048693          	addi	a3,s1,352
    80202948:	5c90                	lw	a2,56(s1)
    8020294a:	00007517          	auipc	a0,0x7
    8020294e:	df650513          	addi	a0,a0,-522 # 80209740 <etext+0x740>
    80202952:	ffffe097          	auipc	ra,0xffffe
    80202956:	83c080e7          	jalr	-1988(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    8020295a:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    8020295e:	14302673          	csrr	a2,stval
    printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202962:	00007517          	auipc	a0,0x7
    80202966:	e0e50513          	addi	a0,a0,-498 # 80209770 <etext+0x770>
    8020296a:	ffffe097          	auipc	ra,0xffffe
    8020296e:	824080e7          	jalr	-2012(ra) # 8020018e <printf>
    p->killed = 1;
    80202972:	4785                	li	a5,1
    80202974:	d89c                	sw	a5,48(s1)
    exit(-1);
    80202976:	557d                	li	a0,-1
    80202978:	00000097          	auipc	ra,0x0
    8020297c:	854080e7          	jalr	-1964(ra) # 802021cc <exit>
  if(which_dev == 2)
    80202980:	4789                	li	a5,2
    80202982:	f6f91ee3          	bne	s2,a5,802028fe <usertrap+0x62>
    yield();
    80202986:	00000097          	auipc	ra,0x0
    8020298a:	946080e7          	jalr	-1722(ra) # 802022cc <yield>
    8020298e:	bf85                	j	802028fe <usertrap+0x62>
  int which_dev = 0;
    80202990:	4901                	li	s2,0
    80202992:	b7d5                	j	80202976 <usertrap+0xda>

0000000080202994 <kerneltrap>:
kerneltrap() {
    80202994:	7179                	addi	sp,sp,-48
    80202996:	f406                	sd	ra,40(sp)
    80202998:	f022                	sd	s0,32(sp)
    8020299a:	ec26                	sd	s1,24(sp)
    8020299c:	e84a                	sd	s2,16(sp)
    8020299e:	e44e                	sd	s3,8(sp)
    802029a0:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    802029a2:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802029a6:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    802029aa:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    802029ae:	1004f793          	andi	a5,s1,256
    802029b2:	cb85                	beqz	a5,802029e2 <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802029b4:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    802029b8:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    802029ba:	ef85                	bnez	a5,802029f2 <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    802029bc:	00000097          	auipc	ra,0x0
    802029c0:	e34080e7          	jalr	-460(ra) # 802027f0 <devintr>
    802029c4:	cd1d                	beqz	a0,80202a02 <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    802029c6:	4789                	li	a5,2
    802029c8:	08f50b63          	beq	a0,a5,80202a5e <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    802029cc:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802029d0:	10049073          	csrw	sstatus,s1
}
    802029d4:	70a2                	ld	ra,40(sp)
    802029d6:	7402                	ld	s0,32(sp)
    802029d8:	64e2                	ld	s1,24(sp)
    802029da:	6942                	ld	s2,16(sp)
    802029dc:	69a2                	ld	s3,8(sp)
    802029de:	6145                	addi	sp,sp,48
    802029e0:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    802029e2:	00007517          	auipc	a0,0x7
    802029e6:	dae50513          	addi	a0,a0,-594 # 80209790 <etext+0x790>
    802029ea:	ffffd097          	auipc	ra,0xffffd
    802029ee:	75a080e7          	jalr	1882(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    802029f2:	00007517          	auipc	a0,0x7
    802029f6:	dc650513          	addi	a0,a0,-570 # 802097b8 <etext+0x7b8>
    802029fa:	ffffd097          	auipc	ra,0xffffd
    802029fe:	74a080e7          	jalr	1866(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202a02:	85ce                	mv	a1,s3
    80202a04:	00007517          	auipc	a0,0x7
    80202a08:	dd450513          	addi	a0,a0,-556 # 802097d8 <etext+0x7d8>
    80202a0c:	ffffd097          	auipc	ra,0xffffd
    80202a10:	782080e7          	jalr	1922(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202a14:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202a18:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202a1c:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202a1e:	00007517          	auipc	a0,0x7
    80202a22:	dca50513          	addi	a0,a0,-566 # 802097e8 <etext+0x7e8>
    80202a26:	ffffd097          	auipc	ra,0xffffd
    80202a2a:	768080e7          	jalr	1896(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202a2e:	fffff097          	auipc	ra,0xfffff
    80202a32:	060080e7          	jalr	96(ra) # 80201a8e <myproc>
    if (p != 0) {
    80202a36:	cd01                	beqz	a0,80202a4e <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202a38:	16050613          	addi	a2,a0,352
    80202a3c:	5d0c                	lw	a1,56(a0)
    80202a3e:	00007517          	auipc	a0,0x7
    80202a42:	dca50513          	addi	a0,a0,-566 # 80209808 <etext+0x808>
    80202a46:	ffffd097          	auipc	ra,0xffffd
    80202a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202a4e:	00007517          	auipc	a0,0x7
    80202a52:	dd250513          	addi	a0,a0,-558 # 80209820 <etext+0x820>
    80202a56:	ffffd097          	auipc	ra,0xffffd
    80202a5a:	6ee080e7          	jalr	1774(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202a5e:	fffff097          	auipc	ra,0xfffff
    80202a62:	030080e7          	jalr	48(ra) # 80201a8e <myproc>
    80202a66:	d13d                	beqz	a0,802029cc <kerneltrap+0x38>
    80202a68:	fffff097          	auipc	ra,0xfffff
    80202a6c:	026080e7          	jalr	38(ra) # 80201a8e <myproc>
    80202a70:	4d18                	lw	a4,24(a0)
    80202a72:	478d                	li	a5,3
    80202a74:	f4f71ce3          	bne	a4,a5,802029cc <kerneltrap+0x38>
    yield();
    80202a78:	00000097          	auipc	ra,0x0
    80202a7c:	854080e7          	jalr	-1964(ra) # 802022cc <yield>
    80202a80:	b7b1                	j	802029cc <kerneltrap+0x38>

0000000080202a82 <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202a82:	1101                	addi	sp,sp,-32
    80202a84:	ec06                	sd	ra,24(sp)
    80202a86:	e822                	sd	s0,16(sp)
    80202a88:	e426                	sd	s1,8(sp)
    80202a8a:	1000                	addi	s0,sp,32
    80202a8c:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202a8e:	792c                	ld	a1,112(a0)
    80202a90:	00007517          	auipc	a0,0x7
    80202a94:	da050513          	addi	a0,a0,-608 # 80209830 <etext+0x830>
    80202a98:	ffffd097          	auipc	ra,0xffffd
    80202a9c:	6f6080e7          	jalr	1782(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202aa0:	7cac                	ld	a1,120(s1)
    80202aa2:	00007517          	auipc	a0,0x7
    80202aa6:	d9650513          	addi	a0,a0,-618 # 80209838 <etext+0x838>
    80202aaa:	ffffd097          	auipc	ra,0xffffd
    80202aae:	6e4080e7          	jalr	1764(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202ab2:	60cc                	ld	a1,128(s1)
    80202ab4:	00007517          	auipc	a0,0x7
    80202ab8:	d8c50513          	addi	a0,a0,-628 # 80209840 <etext+0x840>
    80202abc:	ffffd097          	auipc	ra,0xffffd
    80202ac0:	6d2080e7          	jalr	1746(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202ac4:	64cc                	ld	a1,136(s1)
    80202ac6:	00007517          	auipc	a0,0x7
    80202aca:	d8250513          	addi	a0,a0,-638 # 80209848 <etext+0x848>
    80202ace:	ffffd097          	auipc	ra,0xffffd
    80202ad2:	6c0080e7          	jalr	1728(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202ad6:	68cc                	ld	a1,144(s1)
    80202ad8:	00007517          	auipc	a0,0x7
    80202adc:	d7850513          	addi	a0,a0,-648 # 80209850 <etext+0x850>
    80202ae0:	ffffd097          	auipc	ra,0xffffd
    80202ae4:	6ae080e7          	jalr	1710(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202ae8:	6ccc                	ld	a1,152(s1)
    80202aea:	00007517          	auipc	a0,0x7
    80202aee:	d6e50513          	addi	a0,a0,-658 # 80209858 <etext+0x858>
    80202af2:	ffffd097          	auipc	ra,0xffffd
    80202af6:	69c080e7          	jalr	1692(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202afa:	70cc                	ld	a1,160(s1)
    80202afc:	00007517          	auipc	a0,0x7
    80202b00:	d6450513          	addi	a0,a0,-668 # 80209860 <etext+0x860>
    80202b04:	ffffd097          	auipc	ra,0xffffd
    80202b08:	68a080e7          	jalr	1674(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80202b0c:	74cc                	ld	a1,168(s1)
    80202b0e:	00007517          	auipc	a0,0x7
    80202b12:	d5a50513          	addi	a0,a0,-678 # 80209868 <etext+0x868>
    80202b16:	ffffd097          	auipc	ra,0xffffd
    80202b1a:	678080e7          	jalr	1656(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80202b1e:	64ac                	ld	a1,72(s1)
    80202b20:	00007517          	auipc	a0,0x7
    80202b24:	d5050513          	addi	a0,a0,-688 # 80209870 <etext+0x870>
    80202b28:	ffffd097          	auipc	ra,0xffffd
    80202b2c:	666080e7          	jalr	1638(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    80202b30:	68ac                	ld	a1,80(s1)
    80202b32:	00007517          	auipc	a0,0x7
    80202b36:	d4650513          	addi	a0,a0,-698 # 80209878 <etext+0x878>
    80202b3a:	ffffd097          	auipc	ra,0xffffd
    80202b3e:	654080e7          	jalr	1620(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    80202b42:	6cac                	ld	a1,88(s1)
    80202b44:	00007517          	auipc	a0,0x7
    80202b48:	d3c50513          	addi	a0,a0,-708 # 80209880 <etext+0x880>
    80202b4c:	ffffd097          	auipc	ra,0xffffd
    80202b50:	642080e7          	jalr	1602(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    80202b54:	1004b583          	ld	a1,256(s1)
    80202b58:	00007517          	auipc	a0,0x7
    80202b5c:	d3050513          	addi	a0,a0,-720 # 80209888 <etext+0x888>
    80202b60:	ffffd097          	auipc	ra,0xffffd
    80202b64:	62e080e7          	jalr	1582(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80202b68:	1084b583          	ld	a1,264(s1)
    80202b6c:	00007517          	auipc	a0,0x7
    80202b70:	d2450513          	addi	a0,a0,-732 # 80209890 <etext+0x890>
    80202b74:	ffffd097          	auipc	ra,0xffffd
    80202b78:	61a080e7          	jalr	1562(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80202b7c:	1104b583          	ld	a1,272(s1)
    80202b80:	00007517          	auipc	a0,0x7
    80202b84:	d1850513          	addi	a0,a0,-744 # 80209898 <etext+0x898>
    80202b88:	ffffd097          	auipc	ra,0xffffd
    80202b8c:	606080e7          	jalr	1542(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    80202b90:	1184b583          	ld	a1,280(s1)
    80202b94:	00007517          	auipc	a0,0x7
    80202b98:	d0c50513          	addi	a0,a0,-756 # 802098a0 <etext+0x8a0>
    80202b9c:	ffffd097          	auipc	ra,0xffffd
    80202ba0:	5f2080e7          	jalr	1522(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80202ba4:	70ac                	ld	a1,96(s1)
    80202ba6:	00007517          	auipc	a0,0x7
    80202baa:	d0250513          	addi	a0,a0,-766 # 802098a8 <etext+0x8a8>
    80202bae:	ffffd097          	auipc	ra,0xffffd
    80202bb2:	5e0080e7          	jalr	1504(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    80202bb6:	74ac                	ld	a1,104(s1)
    80202bb8:	00007517          	auipc	a0,0x7
    80202bbc:	cf850513          	addi	a0,a0,-776 # 802098b0 <etext+0x8b0>
    80202bc0:	ffffd097          	auipc	ra,0xffffd
    80202bc4:	5ce080e7          	jalr	1486(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    80202bc8:	78cc                	ld	a1,176(s1)
    80202bca:	00007517          	auipc	a0,0x7
    80202bce:	cee50513          	addi	a0,a0,-786 # 802098b8 <etext+0x8b8>
    80202bd2:	ffffd097          	auipc	ra,0xffffd
    80202bd6:	5bc080e7          	jalr	1468(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80202bda:	7ccc                	ld	a1,184(s1)
    80202bdc:	00007517          	auipc	a0,0x7
    80202be0:	ce450513          	addi	a0,a0,-796 # 802098c0 <etext+0x8c0>
    80202be4:	ffffd097          	auipc	ra,0xffffd
    80202be8:	5aa080e7          	jalr	1450(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80202bec:	60ec                	ld	a1,192(s1)
    80202bee:	00007517          	auipc	a0,0x7
    80202bf2:	cda50513          	addi	a0,a0,-806 # 802098c8 <etext+0x8c8>
    80202bf6:	ffffd097          	auipc	ra,0xffffd
    80202bfa:	598080e7          	jalr	1432(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80202bfe:	64ec                	ld	a1,200(s1)
    80202c00:	00007517          	auipc	a0,0x7
    80202c04:	cd050513          	addi	a0,a0,-816 # 802098d0 <etext+0x8d0>
    80202c08:	ffffd097          	auipc	ra,0xffffd
    80202c0c:	586080e7          	jalr	1414(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    80202c10:	68ec                	ld	a1,208(s1)
    80202c12:	00007517          	auipc	a0,0x7
    80202c16:	cc650513          	addi	a0,a0,-826 # 802098d8 <etext+0x8d8>
    80202c1a:	ffffd097          	auipc	ra,0xffffd
    80202c1e:	574080e7          	jalr	1396(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    80202c22:	6cec                	ld	a1,216(s1)
    80202c24:	00007517          	auipc	a0,0x7
    80202c28:	cbc50513          	addi	a0,a0,-836 # 802098e0 <etext+0x8e0>
    80202c2c:	ffffd097          	auipc	ra,0xffffd
    80202c30:	562080e7          	jalr	1378(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    80202c34:	70ec                	ld	a1,224(s1)
    80202c36:	00007517          	auipc	a0,0x7
    80202c3a:	cb250513          	addi	a0,a0,-846 # 802098e8 <etext+0x8e8>
    80202c3e:	ffffd097          	auipc	ra,0xffffd
    80202c42:	550080e7          	jalr	1360(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80202c46:	74ec                	ld	a1,232(s1)
    80202c48:	00007517          	auipc	a0,0x7
    80202c4c:	ca850513          	addi	a0,a0,-856 # 802098f0 <etext+0x8f0>
    80202c50:	ffffd097          	auipc	ra,0xffffd
    80202c54:	53e080e7          	jalr	1342(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80202c58:	78ec                	ld	a1,240(s1)
    80202c5a:	00007517          	auipc	a0,0x7
    80202c5e:	c9e50513          	addi	a0,a0,-866 # 802098f8 <etext+0x8f8>
    80202c62:	ffffd097          	auipc	ra,0xffffd
    80202c66:	52c080e7          	jalr	1324(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80202c6a:	7cec                	ld	a1,248(s1)
    80202c6c:	00007517          	auipc	a0,0x7
    80202c70:	c9c50513          	addi	a0,a0,-868 # 80209908 <etext+0x908>
    80202c74:	ffffd097          	auipc	ra,0xffffd
    80202c78:	51a080e7          	jalr	1306(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80202c7c:	748c                	ld	a1,40(s1)
    80202c7e:	00007517          	auipc	a0,0x7
    80202c82:	98a50513          	addi	a0,a0,-1654 # 80209608 <etext+0x608>
    80202c86:	ffffd097          	auipc	ra,0xffffd
    80202c8a:	508080e7          	jalr	1288(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80202c8e:	788c                	ld	a1,48(s1)
    80202c90:	00007517          	auipc	a0,0x7
    80202c94:	c8850513          	addi	a0,a0,-888 # 80209918 <etext+0x918>
    80202c98:	ffffd097          	auipc	ra,0xffffd
    80202c9c:	4f6080e7          	jalr	1270(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    80202ca0:	7c8c                	ld	a1,56(s1)
    80202ca2:	00007517          	auipc	a0,0x7
    80202ca6:	c7e50513          	addi	a0,a0,-898 # 80209920 <etext+0x920>
    80202caa:	ffffd097          	auipc	ra,0xffffd
    80202cae:	4e4080e7          	jalr	1252(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    80202cb2:	60ac                	ld	a1,64(s1)
    80202cb4:	00007517          	auipc	a0,0x7
    80202cb8:	c7450513          	addi	a0,a0,-908 # 80209928 <etext+0x928>
    80202cbc:	ffffd097          	auipc	ra,0xffffd
    80202cc0:	4d2080e7          	jalr	1234(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80202cc4:	6c8c                	ld	a1,24(s1)
    80202cc6:	00007517          	auipc	a0,0x7
    80202cca:	c6a50513          	addi	a0,a0,-918 # 80209930 <etext+0x930>
    80202cce:	ffffd097          	auipc	ra,0xffffd
    80202cd2:	4c0080e7          	jalr	1216(ra) # 8020018e <printf>
}
    80202cd6:	60e2                	ld	ra,24(sp)
    80202cd8:	6442                	ld	s0,16(sp)
    80202cda:	64a2                	ld	s1,8(sp)
    80202cdc:	6105                	addi	sp,sp,32
    80202cde:	8082                	ret

0000000080202ce0 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80202ce0:	1101                	addi	sp,sp,-32
    80202ce2:	ec06                	sd	ra,24(sp)
    80202ce4:	e822                	sd	s0,16(sp)
    80202ce6:	e426                	sd	s1,8(sp)
    80202ce8:	1000                	addi	s0,sp,32
    80202cea:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202cec:	fffff097          	auipc	ra,0xfffff
    80202cf0:	da2080e7          	jalr	-606(ra) # 80201a8e <myproc>
  switch (n) {
    80202cf4:	4795                	li	a5,5
    80202cf6:	0497e163          	bltu	a5,s1,80202d38 <argraw+0x58>
    80202cfa:	048a                	slli	s1,s1,0x2
    80202cfc:	00007717          	auipc	a4,0x7
    80202d00:	09870713          	addi	a4,a4,152 # 80209d94 <digits+0x14>
    80202d04:	94ba                	add	s1,s1,a4
    80202d06:	409c                	lw	a5,0(s1)
    80202d08:	97ba                	add	a5,a5,a4
    80202d0a:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80202d0c:	713c                	ld	a5,96(a0)
    80202d0e:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80202d10:	60e2                	ld	ra,24(sp)
    80202d12:	6442                	ld	s0,16(sp)
    80202d14:	64a2                	ld	s1,8(sp)
    80202d16:	6105                	addi	sp,sp,32
    80202d18:	8082                	ret
    return p->trapframe->a1;
    80202d1a:	713c                	ld	a5,96(a0)
    80202d1c:	7fa8                	ld	a0,120(a5)
    80202d1e:	bfcd                	j	80202d10 <argraw+0x30>
    return p->trapframe->a2;
    80202d20:	713c                	ld	a5,96(a0)
    80202d22:	63c8                	ld	a0,128(a5)
    80202d24:	b7f5                	j	80202d10 <argraw+0x30>
    return p->trapframe->a3;
    80202d26:	713c                	ld	a5,96(a0)
    80202d28:	67c8                	ld	a0,136(a5)
    80202d2a:	b7dd                	j	80202d10 <argraw+0x30>
    return p->trapframe->a4;
    80202d2c:	713c                	ld	a5,96(a0)
    80202d2e:	6bc8                	ld	a0,144(a5)
    80202d30:	b7c5                	j	80202d10 <argraw+0x30>
    return p->trapframe->a5;
    80202d32:	713c                	ld	a5,96(a0)
    80202d34:	6fc8                	ld	a0,152(a5)
    80202d36:	bfe9                	j	80202d10 <argraw+0x30>
  panic("argraw");
    80202d38:	00007517          	auipc	a0,0x7
    80202d3c:	c0850513          	addi	a0,a0,-1016 # 80209940 <etext+0x940>
    80202d40:	ffffd097          	auipc	ra,0xffffd
    80202d44:	404080e7          	jalr	1028(ra) # 80200144 <panic>

0000000080202d48 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80202d48:	7179                	addi	sp,sp,-48
    80202d4a:	f406                	sd	ra,40(sp)
    80202d4c:	f022                	sd	s0,32(sp)
    80202d4e:	ec26                	sd	s1,24(sp)
    80202d50:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    80202d52:	4501                	li	a0,0
    80202d54:	00000097          	auipc	ra,0x0
    80202d58:	f8c080e7          	jalr	-116(ra) # 80202ce0 <argraw>
    80202d5c:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80202d5e:	ffffe097          	auipc	ra,0xffffe
    80202d62:	88a080e7          	jalr	-1910(ra) # 802005e8 <freemem_amount>
    80202d66:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80202d6a:	00000097          	auipc	ra,0x0
    80202d6e:	912080e7          	jalr	-1774(ra) # 8020267c <procnum>
    80202d72:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80202d76:	4641                	li	a2,16
    80202d78:	fd040593          	addi	a1,s0,-48
    80202d7c:	8526                	mv	a0,s1
    80202d7e:	ffffe097          	auipc	ra,0xffffe
    80202d82:	63a080e7          	jalr	1594(ra) # 802013b8 <copyout2>
    return -1;
  }

  return 0;
    80202d86:	957d                	srai	a0,a0,0x3f
    80202d88:	70a2                	ld	ra,40(sp)
    80202d8a:	7402                	ld	s0,32(sp)
    80202d8c:	64e2                	ld	s1,24(sp)
    80202d8e:	6145                	addi	sp,sp,48
    80202d90:	8082                	ret

0000000080202d92 <fetchaddr>:
{
    80202d92:	1101                	addi	sp,sp,-32
    80202d94:	ec06                	sd	ra,24(sp)
    80202d96:	e822                	sd	s0,16(sp)
    80202d98:	e426                	sd	s1,8(sp)
    80202d9a:	e04a                	sd	s2,0(sp)
    80202d9c:	1000                	addi	s0,sp,32
    80202d9e:	84aa                	mv	s1,a0
    80202da0:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202da2:	fffff097          	auipc	ra,0xfffff
    80202da6:	cec080e7          	jalr	-788(ra) # 80201a8e <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80202daa:	653c                	ld	a5,72(a0)
    80202dac:	02f4f763          	bgeu	s1,a5,80202dda <fetchaddr+0x48>
    80202db0:	00848713          	addi	a4,s1,8
    80202db4:	02e7e563          	bltu	a5,a4,80202dde <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80202db8:	4621                	li	a2,8
    80202dba:	85a6                	mv	a1,s1
    80202dbc:	854a                	mv	a0,s2
    80202dbe:	ffffe097          	auipc	ra,0xffffe
    80202dc2:	6da080e7          	jalr	1754(ra) # 80201498 <copyin2>
    80202dc6:	00a03533          	snez	a0,a0
    80202dca:	40a00533          	neg	a0,a0
}
    80202dce:	60e2                	ld	ra,24(sp)
    80202dd0:	6442                	ld	s0,16(sp)
    80202dd2:	64a2                	ld	s1,8(sp)
    80202dd4:	6902                	ld	s2,0(sp)
    80202dd6:	6105                	addi	sp,sp,32
    80202dd8:	8082                	ret
    return -1;
    80202dda:	557d                	li	a0,-1
    80202ddc:	bfcd                	j	80202dce <fetchaddr+0x3c>
    80202dde:	557d                	li	a0,-1
    80202de0:	b7fd                	j	80202dce <fetchaddr+0x3c>

0000000080202de2 <fetchstr>:
{
    80202de2:	1101                	addi	sp,sp,-32
    80202de4:	ec06                	sd	ra,24(sp)
    80202de6:	e822                	sd	s0,16(sp)
    80202de8:	e426                	sd	s1,8(sp)
    80202dea:	1000                	addi	s0,sp,32
    80202dec:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80202dee:	85aa                	mv	a1,a0
    80202df0:	8526                	mv	a0,s1
    80202df2:	ffffe097          	auipc	ra,0xffffe
    80202df6:	7b4080e7          	jalr	1972(ra) # 802015a6 <copyinstr2>
  if(err < 0)
    80202dfa:	00054763          	bltz	a0,80202e08 <fetchstr+0x26>
  return strlen(buf);
    80202dfe:	8526                	mv	a0,s1
    80202e00:	ffffe097          	auipc	ra,0xffffe
    80202e04:	b06080e7          	jalr	-1274(ra) # 80200906 <strlen>
}
    80202e08:	60e2                	ld	ra,24(sp)
    80202e0a:	6442                	ld	s0,16(sp)
    80202e0c:	64a2                	ld	s1,8(sp)
    80202e0e:	6105                	addi	sp,sp,32
    80202e10:	8082                	ret

0000000080202e12 <argint>:
{
    80202e12:	1101                	addi	sp,sp,-32
    80202e14:	ec06                	sd	ra,24(sp)
    80202e16:	e822                	sd	s0,16(sp)
    80202e18:	e426                	sd	s1,8(sp)
    80202e1a:	1000                	addi	s0,sp,32
    80202e1c:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202e1e:	00000097          	auipc	ra,0x0
    80202e22:	ec2080e7          	jalr	-318(ra) # 80202ce0 <argraw>
    80202e26:	c088                	sw	a0,0(s1)
}
    80202e28:	4501                	li	a0,0
    80202e2a:	60e2                	ld	ra,24(sp)
    80202e2c:	6442                	ld	s0,16(sp)
    80202e2e:	64a2                	ld	s1,8(sp)
    80202e30:	6105                	addi	sp,sp,32
    80202e32:	8082                	ret

0000000080202e34 <sys_test_proc>:
sys_test_proc(void) {
    80202e34:	1101                	addi	sp,sp,-32
    80202e36:	ec06                	sd	ra,24(sp)
    80202e38:	e822                	sd	s0,16(sp)
    80202e3a:	1000                	addi	s0,sp,32
    argint(0, &n);
    80202e3c:	fec40593          	addi	a1,s0,-20
    80202e40:	4501                	li	a0,0
    80202e42:	00000097          	auipc	ra,0x0
    80202e46:	fd0080e7          	jalr	-48(ra) # 80202e12 <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80202e4a:	fffff097          	auipc	ra,0xfffff
    80202e4e:	c44080e7          	jalr	-956(ra) # 80201a8e <myproc>
    80202e52:	8612                	mv	a2,tp
    80202e54:	fec42683          	lw	a3,-20(s0)
    80202e58:	5d0c                	lw	a1,56(a0)
    80202e5a:	00007517          	auipc	a0,0x7
    80202e5e:	aee50513          	addi	a0,a0,-1298 # 80209948 <etext+0x948>
    80202e62:	ffffd097          	auipc	ra,0xffffd
    80202e66:	32c080e7          	jalr	812(ra) # 8020018e <printf>
}
    80202e6a:	4501                	li	a0,0
    80202e6c:	60e2                	ld	ra,24(sp)
    80202e6e:	6442                	ld	s0,16(sp)
    80202e70:	6105                	addi	sp,sp,32
    80202e72:	8082                	ret

0000000080202e74 <argaddr>:
{
    80202e74:	1101                	addi	sp,sp,-32
    80202e76:	ec06                	sd	ra,24(sp)
    80202e78:	e822                	sd	s0,16(sp)
    80202e7a:	e426                	sd	s1,8(sp)
    80202e7c:	1000                	addi	s0,sp,32
    80202e7e:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202e80:	00000097          	auipc	ra,0x0
    80202e84:	e60080e7          	jalr	-416(ra) # 80202ce0 <argraw>
    80202e88:	e088                	sd	a0,0(s1)
}
    80202e8a:	4501                	li	a0,0
    80202e8c:	60e2                	ld	ra,24(sp)
    80202e8e:	6442                	ld	s0,16(sp)
    80202e90:	64a2                	ld	s1,8(sp)
    80202e92:	6105                	addi	sp,sp,32
    80202e94:	8082                	ret

0000000080202e96 <argstr>:
{
    80202e96:	1101                	addi	sp,sp,-32
    80202e98:	ec06                	sd	ra,24(sp)
    80202e9a:	e822                	sd	s0,16(sp)
    80202e9c:	e426                	sd	s1,8(sp)
    80202e9e:	e04a                	sd	s2,0(sp)
    80202ea0:	1000                	addi	s0,sp,32
    80202ea2:	84ae                	mv	s1,a1
    80202ea4:	8932                	mv	s2,a2
  *ip = argraw(n);
    80202ea6:	00000097          	auipc	ra,0x0
    80202eaa:	e3a080e7          	jalr	-454(ra) # 80202ce0 <argraw>
  return fetchstr(addr, buf, max);
    80202eae:	864a                	mv	a2,s2
    80202eb0:	85a6                	mv	a1,s1
    80202eb2:	00000097          	auipc	ra,0x0
    80202eb6:	f30080e7          	jalr	-208(ra) # 80202de2 <fetchstr>
}
    80202eba:	60e2                	ld	ra,24(sp)
    80202ebc:	6442                	ld	s0,16(sp)
    80202ebe:	64a2                	ld	s1,8(sp)
    80202ec0:	6902                	ld	s2,0(sp)
    80202ec2:	6105                	addi	sp,sp,32
    80202ec4:	8082                	ret

0000000080202ec6 <syscall>:
{
    80202ec6:	7179                	addi	sp,sp,-48
    80202ec8:	f406                	sd	ra,40(sp)
    80202eca:	f022                	sd	s0,32(sp)
    80202ecc:	ec26                	sd	s1,24(sp)
    80202ece:	e84a                	sd	s2,16(sp)
    80202ed0:	e44e                	sd	s3,8(sp)
    80202ed2:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80202ed4:	fffff097          	auipc	ra,0xfffff
    80202ed8:	bba080e7          	jalr	-1094(ra) # 80201a8e <myproc>
    80202edc:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    80202ede:	06053903          	ld	s2,96(a0)
    80202ee2:	0a893783          	ld	a5,168(s2)
    80202ee6:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80202eea:	37fd                	addiw	a5,a5,-1
    80202eec:	0ab00713          	li	a4,171
    80202ef0:	04f76763          	bltu	a4,a5,80202f3e <syscall+0x78>
    80202ef4:	00399713          	slli	a4,s3,0x3
    80202ef8:	0000a797          	auipc	a5,0xa
    80202efc:	17078793          	addi	a5,a5,368 # 8020d068 <syscalls>
    80202f00:	97ba                	add	a5,a5,a4
    80202f02:	639c                	ld	a5,0(a5)
    80202f04:	cf8d                	beqz	a5,80202f3e <syscall+0x78>
    p->trapframe->a0 = syscalls[num]();
    80202f06:	9782                	jalr	a5
    80202f08:	06a93823          	sd	a0,112(s2)
    if ((p->tmask & (1 << num)) != 0) {
    80202f0c:	1704a783          	lw	a5,368(s1)
    80202f10:	4137d7bb          	sraw	a5,a5,s3
    80202f14:	8b85                	andi	a5,a5,1
    80202f16:	c3b9                	beqz	a5,80202f5c <syscall+0x96>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80202f18:	70b8                	ld	a4,96(s1)
    80202f1a:	098e                	slli	s3,s3,0x3
    80202f1c:	0000a797          	auipc	a5,0xa
    80202f20:	6b478793          	addi	a5,a5,1716 # 8020d5d0 <sysnames>
    80202f24:	97ce                	add	a5,a5,s3
    80202f26:	7b34                	ld	a3,112(a4)
    80202f28:	6390                	ld	a2,0(a5)
    80202f2a:	5c8c                	lw	a1,56(s1)
    80202f2c:	00007517          	auipc	a0,0x7
    80202f30:	a4c50513          	addi	a0,a0,-1460 # 80209978 <etext+0x978>
    80202f34:	ffffd097          	auipc	ra,0xffffd
    80202f38:	25a080e7          	jalr	602(ra) # 8020018e <printf>
    80202f3c:	a005                	j	80202f5c <syscall+0x96>
    printf("pid %d %s: unknown sys call %d\n",
    80202f3e:	86ce                	mv	a3,s3
    80202f40:	16048613          	addi	a2,s1,352
    80202f44:	5c8c                	lw	a1,56(s1)
    80202f46:	00007517          	auipc	a0,0x7
    80202f4a:	a4a50513          	addi	a0,a0,-1462 # 80209990 <etext+0x990>
    80202f4e:	ffffd097          	auipc	ra,0xffffd
    80202f52:	240080e7          	jalr	576(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80202f56:	70bc                	ld	a5,96(s1)
    80202f58:	577d                	li	a4,-1
    80202f5a:	fbb8                	sd	a4,112(a5)
}
    80202f5c:	70a2                	ld	ra,40(sp)
    80202f5e:	7402                	ld	s0,32(sp)
    80202f60:	64e2                	ld	s1,24(sp)
    80202f62:	6942                	ld	s2,16(sp)
    80202f64:	69a2                	ld	s3,8(sp)
    80202f66:	6145                	addi	sp,sp,48
    80202f68:	8082                	ret

0000000080202f6a <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    80202f6a:	da010113          	addi	sp,sp,-608
    80202f6e:	24113c23          	sd	ra,600(sp)
    80202f72:	24813823          	sd	s0,592(sp)
    80202f76:	25213023          	sd	s2,576(sp)
    80202f7a:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80202f7c:	10400613          	li	a2,260
    80202f80:	eb840593          	addi	a1,s0,-328
    80202f84:	4501                	li	a0,0
    80202f86:	00000097          	auipc	ra,0x0
    80202f8a:	f10080e7          	jalr	-240(ra) # 80202e96 <argstr>
    return -1;
    80202f8e:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80202f90:	12054e63          	bltz	a0,802030cc <sys_exec+0x162>
    80202f94:	db040593          	addi	a1,s0,-592
    80202f98:	4505                	li	a0,1
    80202f9a:	00000097          	auipc	ra,0x0
    80202f9e:	eda080e7          	jalr	-294(ra) # 80202e74 <argaddr>
    80202fa2:	12054563          	bltz	a0,802030cc <sys_exec+0x162>
    80202fa6:	24913423          	sd	s1,584(sp)
    80202faa:	23313c23          	sd	s3,568(sp)
    80202fae:	23413823          	sd	s4,560(sp)
    80202fb2:	23513423          	sd	s5,552(sp)
    80202fb6:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    80202fba:	db840a13          	addi	s4,s0,-584
    80202fbe:	10000613          	li	a2,256
    80202fc2:	4581                	li	a1,0
    80202fc4:	8552                	mv	a0,s4
    80202fc6:	ffffd097          	auipc	ra,0xffffd
    80202fca:	7c4080e7          	jalr	1988(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    80202fce:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80202fd0:	89d2                	mv	s3,s4
    80202fd2:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80202fd4:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80202fd8:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80202fdc:	00391513          	slli	a0,s2,0x3
    80202fe0:	85d6                	mv	a1,s5
    80202fe2:	db043783          	ld	a5,-592(s0)
    80202fe6:	953e                	add	a0,a0,a5
    80202fe8:	00000097          	auipc	ra,0x0
    80202fec:	daa080e7          	jalr	-598(ra) # 80202d92 <fetchaddr>
    80202ff0:	02054a63          	bltz	a0,80203024 <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80202ff4:	da843783          	ld	a5,-600(s0)
    80202ff8:	cfa9                	beqz	a5,80203052 <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80202ffa:	ffffd097          	auipc	ra,0xffffd
    80202ffe:	588080e7          	jalr	1416(ra) # 80200582 <kalloc>
    80203002:	85aa                	mv	a1,a0
    80203004:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203008:	cd11                	beqz	a0,80203024 <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    8020300a:	6605                	lui	a2,0x1
    8020300c:	da843503          	ld	a0,-600(s0)
    80203010:	00000097          	auipc	ra,0x0
    80203014:	dd2080e7          	jalr	-558(ra) # 80202de2 <fetchstr>
    80203018:	00054663          	bltz	a0,80203024 <sys_exec+0xba>
    if(i >= NELEM(argv)){
    8020301c:	0905                	addi	s2,s2,1
    8020301e:	09a1                	addi	s3,s3,8
    80203020:	fb691ee3          	bne	s2,s6,80202fdc <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203024:	100a0a13          	addi	s4,s4,256
    80203028:	6088                	ld	a0,0(s1)
    8020302a:	c551                	beqz	a0,802030b6 <sys_exec+0x14c>
    kfree(argv[i]);
    8020302c:	ffffd097          	auipc	ra,0xffffd
    80203030:	43c080e7          	jalr	1084(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203034:	04a1                	addi	s1,s1,8
    80203036:	ff4499e3          	bne	s1,s4,80203028 <sys_exec+0xbe>
  return -1;
    8020303a:	597d                	li	s2,-1
    8020303c:	24813483          	ld	s1,584(sp)
    80203040:	23813983          	ld	s3,568(sp)
    80203044:	23013a03          	ld	s4,560(sp)
    80203048:	22813a83          	ld	s5,552(sp)
    8020304c:	22013b03          	ld	s6,544(sp)
    80203050:	a8b5                	j	802030cc <sys_exec+0x162>
      argv[i] = 0;
    80203052:	0009079b          	sext.w	a5,s2
    80203056:	078e                	slli	a5,a5,0x3
    80203058:	fc078793          	addi	a5,a5,-64
    8020305c:	97a2                	add	a5,a5,s0
    8020305e:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    80203062:	db840593          	addi	a1,s0,-584
    80203066:	eb840513          	addi	a0,s0,-328
    8020306a:	00001097          	auipc	ra,0x1
    8020306e:	fa2080e7          	jalr	-94(ra) # 8020400c <exec>
    80203072:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203074:	100a0a13          	addi	s4,s4,256
    80203078:	6088                	ld	a0,0(s1)
    8020307a:	c11d                	beqz	a0,802030a0 <sys_exec+0x136>
    kfree(argv[i]);
    8020307c:	ffffd097          	auipc	ra,0xffffd
    80203080:	3ec080e7          	jalr	1004(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203084:	04a1                	addi	s1,s1,8
    80203086:	ff4499e3          	bne	s1,s4,80203078 <sys_exec+0x10e>
    8020308a:	24813483          	ld	s1,584(sp)
    8020308e:	23813983          	ld	s3,568(sp)
    80203092:	23013a03          	ld	s4,560(sp)
    80203096:	22813a83          	ld	s5,552(sp)
    8020309a:	22013b03          	ld	s6,544(sp)
    8020309e:	a03d                	j	802030cc <sys_exec+0x162>
  return ret;
    802030a0:	24813483          	ld	s1,584(sp)
    802030a4:	23813983          	ld	s3,568(sp)
    802030a8:	23013a03          	ld	s4,560(sp)
    802030ac:	22813a83          	ld	s5,552(sp)
    802030b0:	22013b03          	ld	s6,544(sp)
    802030b4:	a821                	j	802030cc <sys_exec+0x162>
  return -1;
    802030b6:	597d                	li	s2,-1
    802030b8:	24813483          	ld	s1,584(sp)
    802030bc:	23813983          	ld	s3,568(sp)
    802030c0:	23013a03          	ld	s4,560(sp)
    802030c4:	22813a83          	ld	s5,552(sp)
    802030c8:	22013b03          	ld	s6,544(sp)
}
    802030cc:	854a                	mv	a0,s2
    802030ce:	25813083          	ld	ra,600(sp)
    802030d2:	25013403          	ld	s0,592(sp)
    802030d6:	24013903          	ld	s2,576(sp)
    802030da:	26010113          	addi	sp,sp,608
    802030de:	8082                	ret

00000000802030e0 <sys_exit>:

uint64
sys_exit(void)
{
    802030e0:	1101                	addi	sp,sp,-32
    802030e2:	ec06                	sd	ra,24(sp)
    802030e4:	e822                	sd	s0,16(sp)
    802030e6:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    802030e8:	fec40593          	addi	a1,s0,-20
    802030ec:	4501                	li	a0,0
    802030ee:	00000097          	auipc	ra,0x0
    802030f2:	d24080e7          	jalr	-732(ra) # 80202e12 <argint>
    return -1;
    802030f6:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802030f8:	00054963          	bltz	a0,8020310a <sys_exit+0x2a>
  exit(n);
    802030fc:	fec42503          	lw	a0,-20(s0)
    80203100:	fffff097          	auipc	ra,0xfffff
    80203104:	0cc080e7          	jalr	204(ra) # 802021cc <exit>
  return 0;  // not reached
    80203108:	4781                	li	a5,0
}
    8020310a:	853e                	mv	a0,a5
    8020310c:	60e2                	ld	ra,24(sp)
    8020310e:	6442                	ld	s0,16(sp)
    80203110:	6105                	addi	sp,sp,32
    80203112:	8082                	ret

0000000080203114 <sys_getpid>:

uint64
sys_getpid(void)
{
    80203114:	1141                	addi	sp,sp,-16
    80203116:	e406                	sd	ra,8(sp)
    80203118:	e022                	sd	s0,0(sp)
    8020311a:	0800                	addi	s0,sp,16
  return myproc()->pid;
    8020311c:	fffff097          	auipc	ra,0xfffff
    80203120:	972080e7          	jalr	-1678(ra) # 80201a8e <myproc>
}
    80203124:	5d08                	lw	a0,56(a0)
    80203126:	60a2                	ld	ra,8(sp)
    80203128:	6402                	ld	s0,0(sp)
    8020312a:	0141                	addi	sp,sp,16
    8020312c:	8082                	ret

000000008020312e <sys_fork>:

uint64
sys_fork(void)
{
    8020312e:	1141                	addi	sp,sp,-16
    80203130:	e406                	sd	ra,8(sp)
    80203132:	e022                	sd	s0,0(sp)
    80203134:	0800                	addi	s0,sp,16
  return fork();
    80203136:	fffff097          	auipc	ra,0xfffff
    8020313a:	d56080e7          	jalr	-682(ra) # 80201e8c <fork>
}
    8020313e:	60a2                	ld	ra,8(sp)
    80203140:	6402                	ld	s0,0(sp)
    80203142:	0141                	addi	sp,sp,16
    80203144:	8082                	ret

0000000080203146 <sys_wait>:

uint64
sys_wait(void)
{
    80203146:	1101                	addi	sp,sp,-32
    80203148:	ec06                	sd	ra,24(sp)
    8020314a:	e822                	sd	s0,16(sp)
    8020314c:	1000                	addi	s0,sp,32
  uint64 p;
  if(argaddr(0, &p) < 0)
    8020314e:	fe840593          	addi	a1,s0,-24
    80203152:	4501                	li	a0,0
    80203154:	00000097          	auipc	ra,0x0
    80203158:	d20080e7          	jalr	-736(ra) # 80202e74 <argaddr>
    8020315c:	87aa                	mv	a5,a0
    return -1;
    8020315e:	557d                	li	a0,-1
  if(argaddr(0, &p) < 0)
    80203160:	0007c863          	bltz	a5,80203170 <sys_wait+0x2a>
  return wait(p);
    80203164:	fe843503          	ld	a0,-24(s0)
    80203168:	fffff097          	auipc	ra,0xfffff
    8020316c:	21e080e7          	jalr	542(ra) # 80202386 <wait>
}
    80203170:	60e2                	ld	ra,24(sp)
    80203172:	6442                	ld	s0,16(sp)
    80203174:	6105                	addi	sp,sp,32
    80203176:	8082                	ret

0000000080203178 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203178:	7179                	addi	sp,sp,-48
    8020317a:	f406                	sd	ra,40(sp)
    8020317c:	f022                	sd	s0,32(sp)
    8020317e:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    80203180:	fdc40593          	addi	a1,s0,-36
    80203184:	4501                	li	a0,0
    80203186:	00000097          	auipc	ra,0x0
    8020318a:	c8c080e7          	jalr	-884(ra) # 80202e12 <argint>
    8020318e:	87aa                	mv	a5,a0
    return -1;
    80203190:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    80203192:	0207c263          	bltz	a5,802031b6 <sys_sbrk+0x3e>
    80203196:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    80203198:	fffff097          	auipc	ra,0xfffff
    8020319c:	8f6080e7          	jalr	-1802(ra) # 80201a8e <myproc>
    802031a0:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    802031a2:	fdc42503          	lw	a0,-36(s0)
    802031a6:	fffff097          	auipc	ra,0xfffff
    802031aa:	c6a080e7          	jalr	-918(ra) # 80201e10 <growproc>
    802031ae:	00054863          	bltz	a0,802031be <sys_sbrk+0x46>
    return -1;
  return addr;
    802031b2:	8526                	mv	a0,s1
    802031b4:	64e2                	ld	s1,24(sp)
}
    802031b6:	70a2                	ld	ra,40(sp)
    802031b8:	7402                	ld	s0,32(sp)
    802031ba:	6145                	addi	sp,sp,48
    802031bc:	8082                	ret
    return -1;
    802031be:	557d                	li	a0,-1
    802031c0:	64e2                	ld	s1,24(sp)
    802031c2:	bfd5                	j	802031b6 <sys_sbrk+0x3e>

00000000802031c4 <sys_sleep>:

uint64
sys_sleep(void)
{
    802031c4:	7139                	addi	sp,sp,-64
    802031c6:	fc06                	sd	ra,56(sp)
    802031c8:	f822                	sd	s0,48(sp)
    802031ca:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    802031cc:	fcc40593          	addi	a1,s0,-52
    802031d0:	4501                	li	a0,0
    802031d2:	00000097          	auipc	ra,0x0
    802031d6:	c40080e7          	jalr	-960(ra) # 80202e12 <argint>
    return -1;
    802031da:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802031dc:	06054d63          	bltz	a0,80203256 <sys_sleep+0x92>
    802031e0:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    802031e2:	0000b517          	auipc	a0,0xb
    802031e6:	99e53503          	ld	a0,-1634(a0) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    802031ea:	ffffd097          	auipc	ra,0xffffd
    802031ee:	504080e7          	jalr	1284(ra) # 802006ee <acquire>
  ticks0 = ticks;
    802031f2:	0000b797          	auipc	a5,0xb
    802031f6:	99e7b783          	ld	a5,-1634(a5) # 8020db90 <_GLOBAL_OFFSET_TABLE_+0x40>
    802031fa:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    802031fe:	fcc42783          	lw	a5,-52(s0)
    80203202:	c3a1                	beqz	a5,80203242 <sys_sleep+0x7e>
    80203204:	f426                	sd	s1,40(sp)
    80203206:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203208:	0000b997          	auipc	s3,0xb
    8020320c:	9789b983          	ld	s3,-1672(s3) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203210:	0000b497          	auipc	s1,0xb
    80203214:	9804b483          	ld	s1,-1664(s1) # 8020db90 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    80203218:	fffff097          	auipc	ra,0xfffff
    8020321c:	876080e7          	jalr	-1930(ra) # 80201a8e <myproc>
    80203220:	591c                	lw	a5,48(a0)
    80203222:	ef9d                	bnez	a5,80203260 <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    80203224:	85ce                	mv	a1,s3
    80203226:	8526                	mv	a0,s1
    80203228:	fffff097          	auipc	ra,0xfffff
    8020322c:	0e0080e7          	jalr	224(ra) # 80202308 <sleep>
  while(ticks - ticks0 < n){
    80203230:	409c                	lw	a5,0(s1)
    80203232:	412787bb          	subw	a5,a5,s2
    80203236:	fcc42703          	lw	a4,-52(s0)
    8020323a:	fce7efe3          	bltu	a5,a4,80203218 <sys_sleep+0x54>
    8020323e:	74a2                	ld	s1,40(sp)
    80203240:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    80203242:	0000b517          	auipc	a0,0xb
    80203246:	93e53503          	ld	a0,-1730(a0) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020324a:	ffffd097          	auipc	ra,0xffffd
    8020324e:	4f8080e7          	jalr	1272(ra) # 80200742 <release>
  return 0;
    80203252:	4781                	li	a5,0
    80203254:	7902                	ld	s2,32(sp)
}
    80203256:	853e                	mv	a0,a5
    80203258:	70e2                	ld	ra,56(sp)
    8020325a:	7442                	ld	s0,48(sp)
    8020325c:	6121                	addi	sp,sp,64
    8020325e:	8082                	ret
      release(&tickslock);
    80203260:	0000b517          	auipc	a0,0xb
    80203264:	92053503          	ld	a0,-1760(a0) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203268:	ffffd097          	auipc	ra,0xffffd
    8020326c:	4da080e7          	jalr	1242(ra) # 80200742 <release>
      return -1;
    80203270:	57fd                	li	a5,-1
    80203272:	74a2                	ld	s1,40(sp)
    80203274:	7902                	ld	s2,32(sp)
    80203276:	69e2                	ld	s3,24(sp)
    80203278:	bff9                	j	80203256 <sys_sleep+0x92>

000000008020327a <sys_kill>:

uint64
sys_kill(void)
{
    8020327a:	1101                	addi	sp,sp,-32
    8020327c:	ec06                	sd	ra,24(sp)
    8020327e:	e822                	sd	s0,16(sp)
    80203280:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    80203282:	fec40593          	addi	a1,s0,-20
    80203286:	4501                	li	a0,0
    80203288:	00000097          	auipc	ra,0x0
    8020328c:	b8a080e7          	jalr	-1142(ra) # 80202e12 <argint>
    80203290:	87aa                	mv	a5,a0
    return -1;
    80203292:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    80203294:	0007c863          	bltz	a5,802032a4 <sys_kill+0x2a>
  return kill(pid);
    80203298:	fec42503          	lw	a0,-20(s0)
    8020329c:	fffff097          	auipc	ra,0xfffff
    802032a0:	252080e7          	jalr	594(ra) # 802024ee <kill>
}
    802032a4:	60e2                	ld	ra,24(sp)
    802032a6:	6442                	ld	s0,16(sp)
    802032a8:	6105                	addi	sp,sp,32
    802032aa:	8082                	ret

00000000802032ac <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    802032ac:	1101                	addi	sp,sp,-32
    802032ae:	ec06                	sd	ra,24(sp)
    802032b0:	e822                	sd	s0,16(sp)
    802032b2:	e426                	sd	s1,8(sp)
    802032b4:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    802032b6:	0000b517          	auipc	a0,0xb
    802032ba:	8ca53503          	ld	a0,-1846(a0) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    802032be:	ffffd097          	auipc	ra,0xffffd
    802032c2:	430080e7          	jalr	1072(ra) # 802006ee <acquire>
  xticks = ticks;
    802032c6:	0000b797          	auipc	a5,0xb
    802032ca:	8ca7b783          	ld	a5,-1846(a5) # 8020db90 <_GLOBAL_OFFSET_TABLE_+0x40>
    802032ce:	4384                	lw	s1,0(a5)
  release(&tickslock);
    802032d0:	0000b517          	auipc	a0,0xb
    802032d4:	8b053503          	ld	a0,-1872(a0) # 8020db80 <_GLOBAL_OFFSET_TABLE_+0x30>
    802032d8:	ffffd097          	auipc	ra,0xffffd
    802032dc:	46a080e7          	jalr	1130(ra) # 80200742 <release>
  return xticks;
}
    802032e0:	02049513          	slli	a0,s1,0x20
    802032e4:	9101                	srli	a0,a0,0x20
    802032e6:	60e2                	ld	ra,24(sp)
    802032e8:	6442                	ld	s0,16(sp)
    802032ea:	64a2                	ld	s1,8(sp)
    802032ec:	6105                	addi	sp,sp,32
    802032ee:	8082                	ret

00000000802032f0 <sys_trace>:

uint64
sys_trace(void)
{
    802032f0:	1101                	addi	sp,sp,-32
    802032f2:	ec06                	sd	ra,24(sp)
    802032f4:	e822                	sd	s0,16(sp)
    802032f6:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    802032f8:	fec40593          	addi	a1,s0,-20
    802032fc:	4501                	li	a0,0
    802032fe:	00000097          	auipc	ra,0x0
    80203302:	b14080e7          	jalr	-1260(ra) # 80202e12 <argint>
    return -1;
    80203306:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    80203308:	00054b63          	bltz	a0,8020331e <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    8020330c:	ffffe097          	auipc	ra,0xffffe
    80203310:	782080e7          	jalr	1922(ra) # 80201a8e <myproc>
    80203314:	fec42783          	lw	a5,-20(s0)
    80203318:	16f52823          	sw	a5,368(a0)
  return 0;
    8020331c:	4781                	li	a5,0
}
    8020331e:	853e                	mv	a0,a5
    80203320:	60e2                	ld	ra,24(sp)
    80203322:	6442                	ld	s0,16(sp)
    80203324:	6105                	addi	sp,sp,32
    80203326:	8082                	ret

0000000080203328 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    80203328:	7139                	addi	sp,sp,-64
    8020332a:	fc06                	sd	ra,56(sp)
    8020332c:	f822                	sd	s0,48(sp)
    8020332e:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203330:	fe840593          	addi	a1,s0,-24
    80203334:	4501                	li	a0,0
    80203336:	00000097          	auipc	ra,0x0
    8020333a:	b3e080e7          	jalr	-1218(ra) # 80202e74 <argaddr>
    return -1;
    8020333e:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    80203340:	04054263          	bltz	a0,80203384 <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    80203344:	0000b797          	auipc	a5,0xb
    80203348:	84c7b783          	ld	a5,-1972(a5) # 8020db90 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020334c:	0007e783          	lwu	a5,0(a5)
    80203350:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    80203354:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203358:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    8020335c:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    80203360:	02000613          	li	a2,32
    80203364:	fc840593          	addi	a1,s0,-56
    80203368:	fe843503          	ld	a0,-24(s0)
    8020336c:	ffffe097          	auipc	ra,0xffffe
    80203370:	04c080e7          	jalr	76(ra) # 802013b8 <copyout2>
    80203374:	00054d63          	bltz	a0,8020338e <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203378:	0000b797          	auipc	a5,0xb
    8020337c:	8187b783          	ld	a5,-2024(a5) # 8020db90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203380:	0007e783          	lwu	a5,0(a5)
}
    80203384:	853e                	mv	a0,a5
    80203386:	70e2                	ld	ra,56(sp)
    80203388:	7442                	ld	s0,48(sp)
    8020338a:	6121                	addi	sp,sp,64
    8020338c:	8082                	ret
    return -1;
    8020338e:	57fd                	li	a5,-1
    80203390:	bfd5                	j	80203384 <sys_times+0x5c>

0000000080203392 <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    80203392:	7125                	addi	sp,sp,-416
    80203394:	ef06                	sd	ra,408(sp)
    80203396:	eb22                	sd	s0,400(sp)
    80203398:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    8020339a:	fe840593          	addi	a1,s0,-24
    8020339e:	4501                	li	a0,0
    802033a0:	00000097          	auipc	ra,0x0
    802033a4:	ad4080e7          	jalr	-1324(ra) # 80202e74 <argaddr>
    802033a8:	87aa                	mv	a5,a0
    return -1;
    802033aa:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    802033ac:	0407cb63          	bltz	a5,80203402 <sys_uname+0x70>

  struct utsname un = {
    802033b0:	00007797          	auipc	a5,0x7
    802033b4:	a0078793          	addi	a5,a5,-1536 # 80209db0 <digits+0x30>
    802033b8:	e6040713          	addi	a4,s0,-416
    802033bc:	00007817          	auipc	a6,0x7
    802033c0:	b7480813          	addi	a6,a6,-1164 # 80209f30 <digits+0x1b0>
    802033c4:	6388                	ld	a0,0(a5)
    802033c6:	678c                	ld	a1,8(a5)
    802033c8:	6b90                	ld	a2,16(a5)
    802033ca:	6f94                	ld	a3,24(a5)
    802033cc:	e308                	sd	a0,0(a4)
    802033ce:	e70c                	sd	a1,8(a4)
    802033d0:	eb10                	sd	a2,16(a4)
    802033d2:	ef14                	sd	a3,24(a4)
    802033d4:	02078793          	addi	a5,a5,32
    802033d8:	02070713          	addi	a4,a4,32
    802033dc:	ff0794e3          	bne	a5,a6,802033c4 <sys_uname+0x32>
    802033e0:	4394                	lw	a3,0(a5)
    802033e2:	c314                	sw	a3,0(a4)
    802033e4:	0047d783          	lhu	a5,4(a5)
    802033e8:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    802033ec:	18600613          	li	a2,390
    802033f0:	e6040593          	addi	a1,s0,-416
    802033f4:	fe843503          	ld	a0,-24(s0)
    802033f8:	ffffe097          	auipc	ra,0xffffe
    802033fc:	fc0080e7          	jalr	-64(ra) # 802013b8 <copyout2>
    80203400:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
    80203402:	60fa                	ld	ra,408(sp)
    80203404:	645a                	ld	s0,400(sp)
    80203406:	611d                	addi	sp,sp,416
    80203408:	8082                	ret

000000008020340a <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    8020340a:	7139                	addi	sp,sp,-64
    8020340c:	fc06                	sd	ra,56(sp)
    8020340e:	f822                	sd	s0,48(sp)
    80203410:	f426                	sd	s1,40(sp)
    80203412:	f04a                	sd	s2,32(sp)
    80203414:	ec4e                	sd	s3,24(sp)
    80203416:	e852                	sd	s4,16(sp)
    80203418:	e456                	sd	s5,8(sp)
    8020341a:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    8020341c:	00006597          	auipc	a1,0x6
    80203420:	68458593          	addi	a1,a1,1668 # 80209aa0 <etext+0xaa0>
    80203424:	00017517          	auipc	a0,0x17
    80203428:	6cc50513          	addi	a0,a0,1740 # 8021aaf0 <bcache>
    8020342c:	ffffd097          	auipc	ra,0xffffd
    80203430:	27e080e7          	jalr	638(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203434:	0001b797          	auipc	a5,0x1b
    80203438:	6bc78793          	addi	a5,a5,1724 # 8021eaf0 <bcache+0x4000>
    8020343c:	0001c717          	auipc	a4,0x1c
    80203440:	d1c70713          	addi	a4,a4,-740 # 8021f158 <bcache+0x4668>
    80203444:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203448:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    8020344c:	00017497          	auipc	s1,0x17
    80203450:	6bc48493          	addi	s1,s1,1724 # 8021ab08 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203454:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203456:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203458:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    8020345a:	00006a97          	auipc	s5,0x6
    8020345e:	64ea8a93          	addi	s5,s5,1614 # 80209aa8 <etext+0xaa8>
    b->refcnt = 0;
    80203462:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203466:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    8020346a:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    8020346e:	6b893783          	ld	a5,1720(s2)
    80203472:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203474:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203478:	85d6                	mv	a1,s5
    8020347a:	01048513          	addi	a0,s1,16
    8020347e:	00000097          	auipc	ra,0x0
    80203482:	26c080e7          	jalr	620(ra) # 802036ea <initsleeplock>
    bcache.head.next->prev = b;
    80203486:	6b893783          	ld	a5,1720(s2)
    8020348a:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    8020348c:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203490:	25848493          	addi	s1,s1,600
    80203494:	fd3497e3          	bne	s1,s3,80203462 <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203498:	70e2                	ld	ra,56(sp)
    8020349a:	7442                	ld	s0,48(sp)
    8020349c:	74a2                	ld	s1,40(sp)
    8020349e:	7902                	ld	s2,32(sp)
    802034a0:	69e2                	ld	s3,24(sp)
    802034a2:	6a42                	ld	s4,16(sp)
    802034a4:	6aa2                	ld	s5,8(sp)
    802034a6:	6121                	addi	sp,sp,64
    802034a8:	8082                	ret

00000000802034aa <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    802034aa:	7179                	addi	sp,sp,-48
    802034ac:	f406                	sd	ra,40(sp)
    802034ae:	f022                	sd	s0,32(sp)
    802034b0:	ec26                	sd	s1,24(sp)
    802034b2:	e84a                	sd	s2,16(sp)
    802034b4:	e44e                	sd	s3,8(sp)
    802034b6:	1800                	addi	s0,sp,48
    802034b8:	892a                	mv	s2,a0
    802034ba:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    802034bc:	00017517          	auipc	a0,0x17
    802034c0:	63450513          	addi	a0,a0,1588 # 8021aaf0 <bcache>
    802034c4:	ffffd097          	auipc	ra,0xffffd
    802034c8:	22a080e7          	jalr	554(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    802034cc:	0001c497          	auipc	s1,0x1c
    802034d0:	cdc4b483          	ld	s1,-804(s1) # 8021f1a8 <bcache+0x46b8>
    802034d4:	0001c797          	auipc	a5,0x1c
    802034d8:	c8478793          	addi	a5,a5,-892 # 8021f158 <bcache+0x4668>
    802034dc:	02f48f63          	beq	s1,a5,8020351a <bread+0x70>
    802034e0:	873e                	mv	a4,a5
    802034e2:	a021                	j	802034ea <bread+0x40>
    802034e4:	68a4                	ld	s1,80(s1)
    802034e6:	02e48a63          	beq	s1,a4,8020351a <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    802034ea:	449c                	lw	a5,8(s1)
    802034ec:	ff279ce3          	bne	a5,s2,802034e4 <bread+0x3a>
    802034f0:	44dc                	lw	a5,12(s1)
    802034f2:	ff3799e3          	bne	a5,s3,802034e4 <bread+0x3a>
      b->refcnt++;
    802034f6:	40bc                	lw	a5,64(s1)
    802034f8:	2785                	addiw	a5,a5,1
    802034fa:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    802034fc:	00017517          	auipc	a0,0x17
    80203500:	5f450513          	addi	a0,a0,1524 # 8021aaf0 <bcache>
    80203504:	ffffd097          	auipc	ra,0xffffd
    80203508:	23e080e7          	jalr	574(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    8020350c:	01048513          	addi	a0,s1,16
    80203510:	00000097          	auipc	ra,0x0
    80203514:	214080e7          	jalr	532(ra) # 80203724 <acquiresleep>
      return b;
    80203518:	a8b9                	j	80203576 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    8020351a:	0001c497          	auipc	s1,0x1c
    8020351e:	c864b483          	ld	s1,-890(s1) # 8021f1a0 <bcache+0x46b0>
    80203522:	0001c797          	auipc	a5,0x1c
    80203526:	c3678793          	addi	a5,a5,-970 # 8021f158 <bcache+0x4668>
    8020352a:	00f48863          	beq	s1,a5,8020353a <bread+0x90>
    8020352e:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203530:	40bc                	lw	a5,64(s1)
    80203532:	cf81                	beqz	a5,8020354a <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203534:	64a4                	ld	s1,72(s1)
    80203536:	fee49de3          	bne	s1,a4,80203530 <bread+0x86>
  panic("bget: no buffers");
    8020353a:	00006517          	auipc	a0,0x6
    8020353e:	57650513          	addi	a0,a0,1398 # 80209ab0 <etext+0xab0>
    80203542:	ffffd097          	auipc	ra,0xffffd
    80203546:	c02080e7          	jalr	-1022(ra) # 80200144 <panic>
      b->dev = dev;
    8020354a:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    8020354e:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80203552:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203556:	4785                	li	a5,1
    80203558:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    8020355a:	00017517          	auipc	a0,0x17
    8020355e:	59650513          	addi	a0,a0,1430 # 8021aaf0 <bcache>
    80203562:	ffffd097          	auipc	ra,0xffffd
    80203566:	1e0080e7          	jalr	480(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    8020356a:	01048513          	addi	a0,s1,16
    8020356e:	00000097          	auipc	ra,0x0
    80203572:	1b6080e7          	jalr	438(ra) # 80203724 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203576:	409c                	lw	a5,0(s1)
    80203578:	cb89                	beqz	a5,8020358a <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    8020357a:	8526                	mv	a0,s1
    8020357c:	70a2                	ld	ra,40(sp)
    8020357e:	7402                	ld	s0,32(sp)
    80203580:	64e2                	ld	s1,24(sp)
    80203582:	6942                	ld	s2,16(sp)
    80203584:	69a2                	ld	s3,8(sp)
    80203586:	6145                	addi	sp,sp,48
    80203588:	8082                	ret
    disk_read(b);
    8020358a:	8526                	mv	a0,s1
    8020358c:	00002097          	auipc	ra,0x2
    80203590:	c86080e7          	jalr	-890(ra) # 80205212 <disk_read>
    b->valid = 1;
    80203594:	4785                	li	a5,1
    80203596:	c09c                	sw	a5,0(s1)
  return b;
    80203598:	b7cd                	j	8020357a <bread+0xd0>

000000008020359a <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    8020359a:	1101                	addi	sp,sp,-32
    8020359c:	ec06                	sd	ra,24(sp)
    8020359e:	e822                	sd	s0,16(sp)
    802035a0:	e426                	sd	s1,8(sp)
    802035a2:	1000                	addi	s0,sp,32
    802035a4:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802035a6:	0541                	addi	a0,a0,16
    802035a8:	00000097          	auipc	ra,0x0
    802035ac:	216080e7          	jalr	534(ra) # 802037be <holdingsleep>
    802035b0:	c919                	beqz	a0,802035c6 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    802035b2:	8526                	mv	a0,s1
    802035b4:	00002097          	auipc	ra,0x2
    802035b8:	c78080e7          	jalr	-904(ra) # 8020522c <disk_write>
}
    802035bc:	60e2                	ld	ra,24(sp)
    802035be:	6442                	ld	s0,16(sp)
    802035c0:	64a2                	ld	s1,8(sp)
    802035c2:	6105                	addi	sp,sp,32
    802035c4:	8082                	ret
    panic("bwrite");
    802035c6:	00006517          	auipc	a0,0x6
    802035ca:	50250513          	addi	a0,a0,1282 # 80209ac8 <etext+0xac8>
    802035ce:	ffffd097          	auipc	ra,0xffffd
    802035d2:	b76080e7          	jalr	-1162(ra) # 80200144 <panic>

00000000802035d6 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    802035d6:	1101                	addi	sp,sp,-32
    802035d8:	ec06                	sd	ra,24(sp)
    802035da:	e822                	sd	s0,16(sp)
    802035dc:	e426                	sd	s1,8(sp)
    802035de:	e04a                	sd	s2,0(sp)
    802035e0:	1000                	addi	s0,sp,32
    802035e2:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802035e4:	01050913          	addi	s2,a0,16
    802035e8:	854a                	mv	a0,s2
    802035ea:	00000097          	auipc	ra,0x0
    802035ee:	1d4080e7          	jalr	468(ra) # 802037be <holdingsleep>
    802035f2:	c925                	beqz	a0,80203662 <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802035f4:	854a                	mv	a0,s2
    802035f6:	00000097          	auipc	ra,0x0
    802035fa:	184080e7          	jalr	388(ra) # 8020377a <releasesleep>

  acquire(&bcache.lock);
    802035fe:	00017517          	auipc	a0,0x17
    80203602:	4f250513          	addi	a0,a0,1266 # 8021aaf0 <bcache>
    80203606:	ffffd097          	auipc	ra,0xffffd
    8020360a:	0e8080e7          	jalr	232(ra) # 802006ee <acquire>
  b->refcnt--;
    8020360e:	40bc                	lw	a5,64(s1)
    80203610:	37fd                	addiw	a5,a5,-1
    80203612:	0007871b          	sext.w	a4,a5
    80203616:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80203618:	e71d                	bnez	a4,80203646 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    8020361a:	68b8                	ld	a4,80(s1)
    8020361c:	64bc                	ld	a5,72(s1)
    8020361e:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80203620:	68b8                	ld	a4,80(s1)
    80203622:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80203624:	0001b797          	auipc	a5,0x1b
    80203628:	4cc78793          	addi	a5,a5,1228 # 8021eaf0 <bcache+0x4000>
    8020362c:	6b87b703          	ld	a4,1720(a5)
    80203630:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80203632:	0001c717          	auipc	a4,0x1c
    80203636:	b2670713          	addi	a4,a4,-1242 # 8021f158 <bcache+0x4668>
    8020363a:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8020363c:	6b87b703          	ld	a4,1720(a5)
    80203640:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80203642:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203646:	00017517          	auipc	a0,0x17
    8020364a:	4aa50513          	addi	a0,a0,1194 # 8021aaf0 <bcache>
    8020364e:	ffffd097          	auipc	ra,0xffffd
    80203652:	0f4080e7          	jalr	244(ra) # 80200742 <release>
}
    80203656:	60e2                	ld	ra,24(sp)
    80203658:	6442                	ld	s0,16(sp)
    8020365a:	64a2                	ld	s1,8(sp)
    8020365c:	6902                	ld	s2,0(sp)
    8020365e:	6105                	addi	sp,sp,32
    80203660:	8082                	ret
    panic("brelse");
    80203662:	00006517          	auipc	a0,0x6
    80203666:	46e50513          	addi	a0,a0,1134 # 80209ad0 <etext+0xad0>
    8020366a:	ffffd097          	auipc	ra,0xffffd
    8020366e:	ada080e7          	jalr	-1318(ra) # 80200144 <panic>

0000000080203672 <bpin>:

void
bpin(struct buf *b) {
    80203672:	1101                	addi	sp,sp,-32
    80203674:	ec06                	sd	ra,24(sp)
    80203676:	e822                	sd	s0,16(sp)
    80203678:	e426                	sd	s1,8(sp)
    8020367a:	1000                	addi	s0,sp,32
    8020367c:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020367e:	00017517          	auipc	a0,0x17
    80203682:	47250513          	addi	a0,a0,1138 # 8021aaf0 <bcache>
    80203686:	ffffd097          	auipc	ra,0xffffd
    8020368a:	068080e7          	jalr	104(ra) # 802006ee <acquire>
  b->refcnt++;
    8020368e:	40bc                	lw	a5,64(s1)
    80203690:	2785                	addiw	a5,a5,1
    80203692:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80203694:	00017517          	auipc	a0,0x17
    80203698:	45c50513          	addi	a0,a0,1116 # 8021aaf0 <bcache>
    8020369c:	ffffd097          	auipc	ra,0xffffd
    802036a0:	0a6080e7          	jalr	166(ra) # 80200742 <release>
}
    802036a4:	60e2                	ld	ra,24(sp)
    802036a6:	6442                	ld	s0,16(sp)
    802036a8:	64a2                	ld	s1,8(sp)
    802036aa:	6105                	addi	sp,sp,32
    802036ac:	8082                	ret

00000000802036ae <bunpin>:

void
bunpin(struct buf *b) {
    802036ae:	1101                	addi	sp,sp,-32
    802036b0:	ec06                	sd	ra,24(sp)
    802036b2:	e822                	sd	s0,16(sp)
    802036b4:	e426                	sd	s1,8(sp)
    802036b6:	1000                	addi	s0,sp,32
    802036b8:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802036ba:	00017517          	auipc	a0,0x17
    802036be:	43650513          	addi	a0,a0,1078 # 8021aaf0 <bcache>
    802036c2:	ffffd097          	auipc	ra,0xffffd
    802036c6:	02c080e7          	jalr	44(ra) # 802006ee <acquire>
  b->refcnt--;
    802036ca:	40bc                	lw	a5,64(s1)
    802036cc:	37fd                	addiw	a5,a5,-1
    802036ce:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802036d0:	00017517          	auipc	a0,0x17
    802036d4:	42050513          	addi	a0,a0,1056 # 8021aaf0 <bcache>
    802036d8:	ffffd097          	auipc	ra,0xffffd
    802036dc:	06a080e7          	jalr	106(ra) # 80200742 <release>
}
    802036e0:	60e2                	ld	ra,24(sp)
    802036e2:	6442                	ld	s0,16(sp)
    802036e4:	64a2                	ld	s1,8(sp)
    802036e6:	6105                	addi	sp,sp,32
    802036e8:	8082                	ret

00000000802036ea <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802036ea:	1101                	addi	sp,sp,-32
    802036ec:	ec06                	sd	ra,24(sp)
    802036ee:	e822                	sd	s0,16(sp)
    802036f0:	e426                	sd	s1,8(sp)
    802036f2:	e04a                	sd	s2,0(sp)
    802036f4:	1000                	addi	s0,sp,32
    802036f6:	84aa                	mv	s1,a0
    802036f8:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    802036fa:	00006597          	auipc	a1,0x6
    802036fe:	3de58593          	addi	a1,a1,990 # 80209ad8 <etext+0xad8>
    80203702:	0521                	addi	a0,a0,8
    80203704:	ffffd097          	auipc	ra,0xffffd
    80203708:	fa6080e7          	jalr	-90(ra) # 802006aa <initlock>
  lk->name = name;
    8020370c:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80203710:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80203714:	0204a423          	sw	zero,40(s1)
}
    80203718:	60e2                	ld	ra,24(sp)
    8020371a:	6442                	ld	s0,16(sp)
    8020371c:	64a2                	ld	s1,8(sp)
    8020371e:	6902                	ld	s2,0(sp)
    80203720:	6105                	addi	sp,sp,32
    80203722:	8082                	ret

0000000080203724 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80203724:	1101                	addi	sp,sp,-32
    80203726:	ec06                	sd	ra,24(sp)
    80203728:	e822                	sd	s0,16(sp)
    8020372a:	e426                	sd	s1,8(sp)
    8020372c:	e04a                	sd	s2,0(sp)
    8020372e:	1000                	addi	s0,sp,32
    80203730:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203732:	00850913          	addi	s2,a0,8
    80203736:	854a                	mv	a0,s2
    80203738:	ffffd097          	auipc	ra,0xffffd
    8020373c:	fb6080e7          	jalr	-74(ra) # 802006ee <acquire>
  while (lk->locked) {
    80203740:	409c                	lw	a5,0(s1)
    80203742:	cb89                	beqz	a5,80203754 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80203744:	85ca                	mv	a1,s2
    80203746:	8526                	mv	a0,s1
    80203748:	fffff097          	auipc	ra,0xfffff
    8020374c:	bc0080e7          	jalr	-1088(ra) # 80202308 <sleep>
  while (lk->locked) {
    80203750:	409c                	lw	a5,0(s1)
    80203752:	fbed                	bnez	a5,80203744 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80203754:	4785                	li	a5,1
    80203756:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80203758:	ffffe097          	auipc	ra,0xffffe
    8020375c:	336080e7          	jalr	822(ra) # 80201a8e <myproc>
    80203760:	5d1c                	lw	a5,56(a0)
    80203762:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80203764:	854a                	mv	a0,s2
    80203766:	ffffd097          	auipc	ra,0xffffd
    8020376a:	fdc080e7          	jalr	-36(ra) # 80200742 <release>
}
    8020376e:	60e2                	ld	ra,24(sp)
    80203770:	6442                	ld	s0,16(sp)
    80203772:	64a2                	ld	s1,8(sp)
    80203774:	6902                	ld	s2,0(sp)
    80203776:	6105                	addi	sp,sp,32
    80203778:	8082                	ret

000000008020377a <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    8020377a:	1101                	addi	sp,sp,-32
    8020377c:	ec06                	sd	ra,24(sp)
    8020377e:	e822                	sd	s0,16(sp)
    80203780:	e426                	sd	s1,8(sp)
    80203782:	e04a                	sd	s2,0(sp)
    80203784:	1000                	addi	s0,sp,32
    80203786:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203788:	00850913          	addi	s2,a0,8
    8020378c:	854a                	mv	a0,s2
    8020378e:	ffffd097          	auipc	ra,0xffffd
    80203792:	f60080e7          	jalr	-160(ra) # 802006ee <acquire>
  lk->locked = 0;
    80203796:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    8020379a:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    8020379e:	8526                	mv	a0,s1
    802037a0:	fffff097          	auipc	ra,0xfffff
    802037a4:	ce4080e7          	jalr	-796(ra) # 80202484 <wakeup>
  release(&lk->lk);
    802037a8:	854a                	mv	a0,s2
    802037aa:	ffffd097          	auipc	ra,0xffffd
    802037ae:	f98080e7          	jalr	-104(ra) # 80200742 <release>
}
    802037b2:	60e2                	ld	ra,24(sp)
    802037b4:	6442                	ld	s0,16(sp)
    802037b6:	64a2                	ld	s1,8(sp)
    802037b8:	6902                	ld	s2,0(sp)
    802037ba:	6105                	addi	sp,sp,32
    802037bc:	8082                	ret

00000000802037be <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    802037be:	7179                	addi	sp,sp,-48
    802037c0:	f406                	sd	ra,40(sp)
    802037c2:	f022                	sd	s0,32(sp)
    802037c4:	ec26                	sd	s1,24(sp)
    802037c6:	e84a                	sd	s2,16(sp)
    802037c8:	1800                	addi	s0,sp,48
    802037ca:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    802037cc:	00850913          	addi	s2,a0,8
    802037d0:	854a                	mv	a0,s2
    802037d2:	ffffd097          	auipc	ra,0xffffd
    802037d6:	f1c080e7          	jalr	-228(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    802037da:	409c                	lw	a5,0(s1)
    802037dc:	ef91                	bnez	a5,802037f8 <holdingsleep+0x3a>
    802037de:	4481                	li	s1,0
  release(&lk->lk);
    802037e0:	854a                	mv	a0,s2
    802037e2:	ffffd097          	auipc	ra,0xffffd
    802037e6:	f60080e7          	jalr	-160(ra) # 80200742 <release>
  return r;
}
    802037ea:	8526                	mv	a0,s1
    802037ec:	70a2                	ld	ra,40(sp)
    802037ee:	7402                	ld	s0,32(sp)
    802037f0:	64e2                	ld	s1,24(sp)
    802037f2:	6942                	ld	s2,16(sp)
    802037f4:	6145                	addi	sp,sp,48
    802037f6:	8082                	ret
    802037f8:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    802037fa:	0284a983          	lw	s3,40(s1)
    802037fe:	ffffe097          	auipc	ra,0xffffe
    80203802:	290080e7          	jalr	656(ra) # 80201a8e <myproc>
    80203806:	5d04                	lw	s1,56(a0)
    80203808:	413484b3          	sub	s1,s1,s3
    8020380c:	0014b493          	seqz	s1,s1
    80203810:	69a2                	ld	s3,8(sp)
    80203812:	b7f9                	j	802037e0 <holdingsleep+0x22>

0000000080203814 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80203814:	1101                	addi	sp,sp,-32
    80203816:	ec06                	sd	ra,24(sp)
    80203818:	e822                	sd	s0,16(sp)
    8020381a:	e426                	sd	s1,8(sp)
    8020381c:	e04a                	sd	s2,0(sp)
    8020381e:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    80203820:	00006597          	auipc	a1,0x6
    80203824:	2c858593          	addi	a1,a1,712 # 80209ae8 <etext+0xae8>
    80203828:	0001c517          	auipc	a0,0x1c
    8020382c:	c2850513          	addi	a0,a0,-984 # 8021f450 <ftable>
    80203830:	ffffd097          	auipc	ra,0xffffd
    80203834:	e7a080e7          	jalr	-390(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203838:	0001c497          	auipc	s1,0x1c
    8020383c:	c3048493          	addi	s1,s1,-976 # 8021f468 <ftable+0x18>
    80203840:	0001d917          	auipc	s2,0x1d
    80203844:	bc890913          	addi	s2,s2,-1080 # 80220408 <tickslock>
    memset(f, 0, sizeof(struct file));
    80203848:	02800613          	li	a2,40
    8020384c:	4581                	li	a1,0
    8020384e:	8526                	mv	a0,s1
    80203850:	ffffd097          	auipc	ra,0xffffd
    80203854:	f3a080e7          	jalr	-198(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203858:	02848493          	addi	s1,s1,40
    8020385c:	ff2496e3          	bne	s1,s2,80203848 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    80203860:	60e2                	ld	ra,24(sp)
    80203862:	6442                	ld	s0,16(sp)
    80203864:	64a2                	ld	s1,8(sp)
    80203866:	6902                	ld	s2,0(sp)
    80203868:	6105                	addi	sp,sp,32
    8020386a:	8082                	ret

000000008020386c <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    8020386c:	1101                	addi	sp,sp,-32
    8020386e:	ec06                	sd	ra,24(sp)
    80203870:	e822                	sd	s0,16(sp)
    80203872:	e426                	sd	s1,8(sp)
    80203874:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80203876:	0001c517          	auipc	a0,0x1c
    8020387a:	bda50513          	addi	a0,a0,-1062 # 8021f450 <ftable>
    8020387e:	ffffd097          	auipc	ra,0xffffd
    80203882:	e70080e7          	jalr	-400(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203886:	0001c497          	auipc	s1,0x1c
    8020388a:	be248493          	addi	s1,s1,-1054 # 8021f468 <ftable+0x18>
    8020388e:	0001d717          	auipc	a4,0x1d
    80203892:	b7a70713          	addi	a4,a4,-1158 # 80220408 <tickslock>
    if(f->ref == 0){
    80203896:	40dc                	lw	a5,4(s1)
    80203898:	cf99                	beqz	a5,802038b6 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    8020389a:	02848493          	addi	s1,s1,40
    8020389e:	fee49ce3          	bne	s1,a4,80203896 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802038a2:	0001c517          	auipc	a0,0x1c
    802038a6:	bae50513          	addi	a0,a0,-1106 # 8021f450 <ftable>
    802038aa:	ffffd097          	auipc	ra,0xffffd
    802038ae:	e98080e7          	jalr	-360(ra) # 80200742 <release>
  return NULL;
    802038b2:	4481                	li	s1,0
    802038b4:	a819                	j	802038ca <filealloc+0x5e>
      f->ref = 1;
    802038b6:	4785                	li	a5,1
    802038b8:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    802038ba:	0001c517          	auipc	a0,0x1c
    802038be:	b9650513          	addi	a0,a0,-1130 # 8021f450 <ftable>
    802038c2:	ffffd097          	auipc	ra,0xffffd
    802038c6:	e80080e7          	jalr	-384(ra) # 80200742 <release>
}
    802038ca:	8526                	mv	a0,s1
    802038cc:	60e2                	ld	ra,24(sp)
    802038ce:	6442                	ld	s0,16(sp)
    802038d0:	64a2                	ld	s1,8(sp)
    802038d2:	6105                	addi	sp,sp,32
    802038d4:	8082                	ret

00000000802038d6 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    802038d6:	1101                	addi	sp,sp,-32
    802038d8:	ec06                	sd	ra,24(sp)
    802038da:	e822                	sd	s0,16(sp)
    802038dc:	e426                	sd	s1,8(sp)
    802038de:	1000                	addi	s0,sp,32
    802038e0:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    802038e2:	0001c517          	auipc	a0,0x1c
    802038e6:	b6e50513          	addi	a0,a0,-1170 # 8021f450 <ftable>
    802038ea:	ffffd097          	auipc	ra,0xffffd
    802038ee:	e04080e7          	jalr	-508(ra) # 802006ee <acquire>
  if(f->ref < 1)
    802038f2:	40dc                	lw	a5,4(s1)
    802038f4:	02f05263          	blez	a5,80203918 <filedup+0x42>
    panic("filedup");
  f->ref++;
    802038f8:	2785                	addiw	a5,a5,1
    802038fa:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    802038fc:	0001c517          	auipc	a0,0x1c
    80203900:	b5450513          	addi	a0,a0,-1196 # 8021f450 <ftable>
    80203904:	ffffd097          	auipc	ra,0xffffd
    80203908:	e3e080e7          	jalr	-450(ra) # 80200742 <release>
  return f;
}
    8020390c:	8526                	mv	a0,s1
    8020390e:	60e2                	ld	ra,24(sp)
    80203910:	6442                	ld	s0,16(sp)
    80203912:	64a2                	ld	s1,8(sp)
    80203914:	6105                	addi	sp,sp,32
    80203916:	8082                	ret
    panic("filedup");
    80203918:	00006517          	auipc	a0,0x6
    8020391c:	1d850513          	addi	a0,a0,472 # 80209af0 <etext+0xaf0>
    80203920:	ffffd097          	auipc	ra,0xffffd
    80203924:	824080e7          	jalr	-2012(ra) # 80200144 <panic>

0000000080203928 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80203928:	7139                	addi	sp,sp,-64
    8020392a:	fc06                	sd	ra,56(sp)
    8020392c:	f822                	sd	s0,48(sp)
    8020392e:	f426                	sd	s1,40(sp)
    80203930:	0080                	addi	s0,sp,64
    80203932:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80203934:	0001c517          	auipc	a0,0x1c
    80203938:	b1c50513          	addi	a0,a0,-1252 # 8021f450 <ftable>
    8020393c:	ffffd097          	auipc	ra,0xffffd
    80203940:	db2080e7          	jalr	-590(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80203944:	40dc                	lw	a5,4(s1)
    80203946:	04f05b63          	blez	a5,8020399c <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    8020394a:	37fd                	addiw	a5,a5,-1
    8020394c:	0007871b          	sext.w	a4,a5
    80203950:	c0dc                	sw	a5,4(s1)
    80203952:	06e04163          	bgtz	a4,802039b4 <fileclose+0x8c>
    80203956:	f04a                	sd	s2,32(sp)
    80203958:	ec4e                	sd	s3,24(sp)
    8020395a:	e852                	sd	s4,16(sp)
    8020395c:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    8020395e:	0004a903          	lw	s2,0(s1)
    80203962:	0094ca03          	lbu	s4,9(s1)
    80203966:	0104b983          	ld	s3,16(s1)
    8020396a:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    8020396e:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80203972:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80203976:	0001c517          	auipc	a0,0x1c
    8020397a:	ada50513          	addi	a0,a0,-1318 # 8021f450 <ftable>
    8020397e:	ffffd097          	auipc	ra,0xffffd
    80203982:	dc4080e7          	jalr	-572(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80203986:	4785                	li	a5,1
    80203988:	04f90363          	beq	s2,a5,802039ce <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    8020398c:	4789                	li	a5,2
    8020398e:	04f90b63          	beq	s2,a5,802039e4 <fileclose+0xbc>
    80203992:	7902                	ld	s2,32(sp)
    80203994:	69e2                	ld	s3,24(sp)
    80203996:	6a42                	ld	s4,16(sp)
    80203998:	6aa2                	ld	s5,8(sp)
    8020399a:	a02d                	j	802039c4 <fileclose+0x9c>
    8020399c:	f04a                	sd	s2,32(sp)
    8020399e:	ec4e                	sd	s3,24(sp)
    802039a0:	e852                	sd	s4,16(sp)
    802039a2:	e456                	sd	s5,8(sp)
    panic("fileclose");
    802039a4:	00006517          	auipc	a0,0x6
    802039a8:	15450513          	addi	a0,a0,340 # 80209af8 <etext+0xaf8>
    802039ac:	ffffc097          	auipc	ra,0xffffc
    802039b0:	798080e7          	jalr	1944(ra) # 80200144 <panic>
    release(&ftable.lock);
    802039b4:	0001c517          	auipc	a0,0x1c
    802039b8:	a9c50513          	addi	a0,a0,-1380 # 8021f450 <ftable>
    802039bc:	ffffd097          	auipc	ra,0xffffd
    802039c0:	d86080e7          	jalr	-634(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    802039c4:	70e2                	ld	ra,56(sp)
    802039c6:	7442                	ld	s0,48(sp)
    802039c8:	74a2                	ld	s1,40(sp)
    802039ca:	6121                	addi	sp,sp,64
    802039cc:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    802039ce:	85d2                	mv	a1,s4
    802039d0:	854e                	mv	a0,s3
    802039d2:	00000097          	auipc	ra,0x0
    802039d6:	3e6080e7          	jalr	998(ra) # 80203db8 <pipeclose>
    802039da:	7902                	ld	s2,32(sp)
    802039dc:	69e2                	ld	s3,24(sp)
    802039de:	6a42                	ld	s4,16(sp)
    802039e0:	6aa2                	ld	s5,8(sp)
    802039e2:	b7cd                	j	802039c4 <fileclose+0x9c>
    eput(ff.ep);
    802039e4:	8556                	mv	a0,s5
    802039e6:	00003097          	auipc	ra,0x3
    802039ea:	abe080e7          	jalr	-1346(ra) # 802064a4 <eput>
    802039ee:	7902                	ld	s2,32(sp)
    802039f0:	69e2                	ld	s3,24(sp)
    802039f2:	6a42                	ld	s4,16(sp)
    802039f4:	6aa2                	ld	s5,8(sp)
    802039f6:	b7f9                	j	802039c4 <fileclose+0x9c>

00000000802039f8 <filestat>:
filestat(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();
  struct stat st;
  
  if(f->type == FD_ENTRY){
    802039f8:	4118                	lw	a4,0(a0)
    802039fa:	4789                	li	a5,2
    802039fc:	04f71e63          	bne	a4,a5,80203a58 <filestat+0x60>
{
    80203a00:	7159                	addi	sp,sp,-112
    80203a02:	f486                	sd	ra,104(sp)
    80203a04:	f0a2                	sd	s0,96(sp)
    80203a06:	eca6                	sd	s1,88(sp)
    80203a08:	e8ca                	sd	s2,80(sp)
    80203a0a:	e4ce                	sd	s3,72(sp)
    80203a0c:	1880                	addi	s0,sp,112
    80203a0e:	84aa                	mv	s1,a0
    80203a10:	892e                	mv	s2,a1
    elock(f->ep);
    80203a12:	6d08                	ld	a0,24(a0)
    80203a14:	00003097          	auipc	ra,0x3
    80203a18:	a0c080e7          	jalr	-1524(ra) # 80206420 <elock>
    estat(f->ep, &st);
    80203a1c:	f9840993          	addi	s3,s0,-104
    80203a20:	85ce                	mv	a1,s3
    80203a22:	6c88                	ld	a0,24(s1)
    80203a24:	00003097          	auipc	ra,0x3
    80203a28:	bbc080e7          	jalr	-1092(ra) # 802065e0 <estat>
    eunlock(f->ep);
    80203a2c:	6c88                	ld	a0,24(s1)
    80203a2e:	00003097          	auipc	ra,0x3
    80203a32:	a28080e7          	jalr	-1496(ra) # 80206456 <eunlock>
    // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203a36:	03800613          	li	a2,56
    80203a3a:	85ce                	mv	a1,s3
    80203a3c:	854a                	mv	a0,s2
    80203a3e:	ffffe097          	auipc	ra,0xffffe
    80203a42:	97a080e7          	jalr	-1670(ra) # 802013b8 <copyout2>
    80203a46:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80203a4a:	70a6                	ld	ra,104(sp)
    80203a4c:	7406                	ld	s0,96(sp)
    80203a4e:	64e6                	ld	s1,88(sp)
    80203a50:	6946                	ld	s2,80(sp)
    80203a52:	69a6                	ld	s3,72(sp)
    80203a54:	6165                	addi	sp,sp,112
    80203a56:	8082                	ret
  return -1;
    80203a58:	557d                	li	a0,-1
}
    80203a5a:	8082                	ret

0000000080203a5c <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80203a5c:	7179                	addi	sp,sp,-48
    80203a5e:	f406                	sd	ra,40(sp)
    80203a60:	f022                	sd	s0,32(sp)
    80203a62:	e84a                	sd	s2,16(sp)
    80203a64:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80203a66:	00854783          	lbu	a5,8(a0)
    80203a6a:	cbc5                	beqz	a5,80203b1a <fileread+0xbe>
    80203a6c:	ec26                	sd	s1,24(sp)
    80203a6e:	e44e                	sd	s3,8(sp)
    80203a70:	84aa                	mv	s1,a0
    80203a72:	892e                	mv	s2,a1
    80203a74:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80203a76:	411c                	lw	a5,0(a0)
    80203a78:	4709                	li	a4,2
    80203a7a:	04e78c63          	beq	a5,a4,80203ad2 <fileread+0x76>
    80203a7e:	470d                	li	a4,3
    80203a80:	02e78363          	beq	a5,a4,80203aa6 <fileread+0x4a>
    80203a84:	4705                	li	a4,1
    80203a86:	08e79263          	bne	a5,a4,80203b0a <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80203a8a:	6908                	ld	a0,16(a0)
    80203a8c:	00000097          	auipc	ra,0x0
    80203a90:	492080e7          	jalr	1170(ra) # 80203f1e <piperead>
    80203a94:	892a                	mv	s2,a0
        break;
    80203a96:	64e2                	ld	s1,24(sp)
    80203a98:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80203a9a:	854a                	mv	a0,s2
    80203a9c:	70a2                	ld	ra,40(sp)
    80203a9e:	7402                	ld	s0,32(sp)
    80203aa0:	6942                	ld	s2,16(sp)
    80203aa2:	6145                	addi	sp,sp,48
    80203aa4:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80203aa6:	02451783          	lh	a5,36(a0)
    80203aaa:	03079693          	slli	a3,a5,0x30
    80203aae:	92c1                	srli	a3,a3,0x30
    80203ab0:	4725                	li	a4,9
    80203ab2:	06d76663          	bltu	a4,a3,80203b1e <fileread+0xc2>
    80203ab6:	0792                	slli	a5,a5,0x4
    80203ab8:	0001c717          	auipc	a4,0x1c
    80203abc:	8f870713          	addi	a4,a4,-1800 # 8021f3b0 <devsw>
    80203ac0:	97ba                	add	a5,a5,a4
    80203ac2:	639c                	ld	a5,0(a5)
    80203ac4:	c3ad                	beqz	a5,80203b26 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80203ac6:	4505                	li	a0,1
    80203ac8:	9782                	jalr	a5
    80203aca:	892a                	mv	s2,a0
        break;
    80203acc:	64e2                	ld	s1,24(sp)
    80203ace:	69a2                	ld	s3,8(sp)
    80203ad0:	b7e9                	j	80203a9a <fileread+0x3e>
        elock(f->ep);
    80203ad2:	6d08                	ld	a0,24(a0)
    80203ad4:	00003097          	auipc	ra,0x3
    80203ad8:	94c080e7          	jalr	-1716(ra) # 80206420 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80203adc:	874e                	mv	a4,s3
    80203ade:	5094                	lw	a3,32(s1)
    80203ae0:	864a                	mv	a2,s2
    80203ae2:	4585                	li	a1,1
    80203ae4:	6c88                	ld	a0,24(s1)
    80203ae6:	00002097          	auipc	ra,0x2
    80203aea:	000080e7          	jalr	ra # 80205ae6 <eread>
    80203aee:	892a                	mv	s2,a0
    80203af0:	00a05563          	blez	a0,80203afa <fileread+0x9e>
            f->off += r;
    80203af4:	509c                	lw	a5,32(s1)
    80203af6:	9fa9                	addw	a5,a5,a0
    80203af8:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80203afa:	6c88                	ld	a0,24(s1)
    80203afc:	00003097          	auipc	ra,0x3
    80203b00:	95a080e7          	jalr	-1702(ra) # 80206456 <eunlock>
        break;
    80203b04:	64e2                	ld	s1,24(sp)
    80203b06:	69a2                	ld	s3,8(sp)
    80203b08:	bf49                	j	80203a9a <fileread+0x3e>
      panic("fileread");
    80203b0a:	00006517          	auipc	a0,0x6
    80203b0e:	ffe50513          	addi	a0,a0,-2 # 80209b08 <etext+0xb08>
    80203b12:	ffffc097          	auipc	ra,0xffffc
    80203b16:	632080e7          	jalr	1586(ra) # 80200144 <panic>
    return -1;
    80203b1a:	597d                	li	s2,-1
    80203b1c:	bfbd                	j	80203a9a <fileread+0x3e>
          return -1;
    80203b1e:	597d                	li	s2,-1
    80203b20:	64e2                	ld	s1,24(sp)
    80203b22:	69a2                	ld	s3,8(sp)
    80203b24:	bf9d                	j	80203a9a <fileread+0x3e>
    80203b26:	597d                	li	s2,-1
    80203b28:	64e2                	ld	s1,24(sp)
    80203b2a:	69a2                	ld	s3,8(sp)
    80203b2c:	b7bd                	j	80203a9a <fileread+0x3e>

0000000080203b2e <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80203b2e:	7179                	addi	sp,sp,-48
    80203b30:	f406                	sd	ra,40(sp)
    80203b32:	f022                	sd	s0,32(sp)
    80203b34:	e84a                	sd	s2,16(sp)
    80203b36:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80203b38:	00954783          	lbu	a5,9(a0)
    80203b3c:	cfdd                	beqz	a5,80203bfa <filewrite+0xcc>
    80203b3e:	ec26                	sd	s1,24(sp)
    80203b40:	e44e                	sd	s3,8(sp)
    80203b42:	84aa                	mv	s1,a0
    80203b44:	892e                	mv	s2,a1
    80203b46:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80203b48:	411c                	lw	a5,0(a0)
    80203b4a:	4705                	li	a4,1
    80203b4c:	04e78a63          	beq	a5,a4,80203ba0 <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80203b50:	470d                	li	a4,3
    80203b52:	06e78063          	beq	a5,a4,80203bb2 <filewrite+0x84>
    80203b56:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80203b58:	4709                	li	a4,2
    80203b5a:	08e79863          	bne	a5,a4,80203bea <filewrite+0xbc>
    elock(f->ep);
    80203b5e:	6d08                	ld	a0,24(a0)
    80203b60:	00003097          	auipc	ra,0x3
    80203b64:	8c0080e7          	jalr	-1856(ra) # 80206420 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203b68:	00098a1b          	sext.w	s4,s3
    80203b6c:	8752                	mv	a4,s4
    80203b6e:	5094                	lw	a3,32(s1)
    80203b70:	864a                	mv	a2,s2
    80203b72:	4585                	li	a1,1
    80203b74:	6c88                	ld	a0,24(s1)
    80203b76:	00002097          	auipc	ra,0x2
    80203b7a:	07e080e7          	jalr	126(ra) # 80205bf4 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80203b7e:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203b80:	05350f63          	beq	a0,s3,80203bde <filewrite+0xb0>
    }
    eunlock(f->ep);
    80203b84:	6c88                	ld	a0,24(s1)
    80203b86:	00003097          	auipc	ra,0x3
    80203b8a:	8d0080e7          	jalr	-1840(ra) # 80206456 <eunlock>
    80203b8e:	64e2                	ld	s1,24(sp)
    80203b90:	69a2                	ld	s3,8(sp)
    80203b92:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80203b94:	854a                	mv	a0,s2
    80203b96:	70a2                	ld	ra,40(sp)
    80203b98:	7402                	ld	s0,32(sp)
    80203b9a:	6942                	ld	s2,16(sp)
    80203b9c:	6145                	addi	sp,sp,48
    80203b9e:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80203ba0:	6908                	ld	a0,16(a0)
    80203ba2:	00000097          	auipc	ra,0x0
    80203ba6:	286080e7          	jalr	646(ra) # 80203e28 <pipewrite>
    80203baa:	892a                	mv	s2,a0
    80203bac:	64e2                	ld	s1,24(sp)
    80203bae:	69a2                	ld	s3,8(sp)
    80203bb0:	b7d5                	j	80203b94 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80203bb2:	02451783          	lh	a5,36(a0)
    80203bb6:	03079693          	slli	a3,a5,0x30
    80203bba:	92c1                	srli	a3,a3,0x30
    80203bbc:	4725                	li	a4,9
    80203bbe:	04d76063          	bltu	a4,a3,80203bfe <filewrite+0xd0>
    80203bc2:	0792                	slli	a5,a5,0x4
    80203bc4:	0001b717          	auipc	a4,0x1b
    80203bc8:	7ec70713          	addi	a4,a4,2028 # 8021f3b0 <devsw>
    80203bcc:	97ba                	add	a5,a5,a4
    80203bce:	679c                	ld	a5,8(a5)
    80203bd0:	cb9d                	beqz	a5,80203c06 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80203bd2:	4505                	li	a0,1
    80203bd4:	9782                	jalr	a5
    80203bd6:	892a                	mv	s2,a0
    80203bd8:	64e2                	ld	s1,24(sp)
    80203bda:	69a2                	ld	s3,8(sp)
    80203bdc:	bf65                	j	80203b94 <filewrite+0x66>
      f->off += n;
    80203bde:	509c                	lw	a5,32(s1)
    80203be0:	014787bb          	addw	a5,a5,s4
    80203be4:	d09c                	sw	a5,32(s1)
      ret = n;
    80203be6:	894e                	mv	s2,s3
    80203be8:	bf71                	j	80203b84 <filewrite+0x56>
    panic("filewrite");
    80203bea:	00006517          	auipc	a0,0x6
    80203bee:	f2e50513          	addi	a0,a0,-210 # 80209b18 <etext+0xb18>
    80203bf2:	ffffc097          	auipc	ra,0xffffc
    80203bf6:	552080e7          	jalr	1362(ra) # 80200144 <panic>
    return -1;
    80203bfa:	597d                	li	s2,-1
    80203bfc:	bf61                	j	80203b94 <filewrite+0x66>
      return -1;
    80203bfe:	597d                	li	s2,-1
    80203c00:	64e2                	ld	s1,24(sp)
    80203c02:	69a2                	ld	s3,8(sp)
    80203c04:	bf41                	j	80203b94 <filewrite+0x66>
    80203c06:	597d                	li	s2,-1
    80203c08:	64e2                	ld	s1,24(sp)
    80203c0a:	69a2                	ld	s3,8(sp)
    80203c0c:	b761                	j	80203b94 <filewrite+0x66>

0000000080203c0e <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c0e:	00854783          	lbu	a5,8(a0)
    80203c12:	cfcd                	beqz	a5,80203ccc <dirnext+0xbe>
{
    80203c14:	7141                	addi	sp,sp,-496
    80203c16:	f786                	sd	ra,488(sp)
    80203c18:	f3a2                	sd	s0,480(sp)
    80203c1a:	efa6                	sd	s1,472(sp)
    80203c1c:	ff56                	sd	s5,440(sp)
    80203c1e:	1b80                	addi	s0,sp,496
    80203c20:	84aa                	mv	s1,a0
    80203c22:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c24:	6d18                	ld	a4,24(a0)
    80203c26:	10074783          	lbu	a5,256(a4)
    80203c2a:	8bc1                	andi	a5,a5,16
    return -1;
    80203c2c:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c2e:	e799                	bnez	a5,80203c3c <dirnext+0x2e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80203c30:	70be                	ld	ra,488(sp)
    80203c32:	741e                	ld	s0,480(sp)
    80203c34:	64fe                	ld	s1,472(sp)
    80203c36:	7afa                	ld	s5,440(sp)
    80203c38:	617d                	addi	sp,sp,496
    80203c3a:	8082                	ret
    80203c3c:	ebca                	sd	s2,464(sp)
    80203c3e:	e7ce                	sd	s3,456(sp)
    80203c40:	e3d2                	sd	s4,448(sp)
  int count = 0;
    80203c42:	e0042e23          	sw	zero,-484(s0)
  elock(f->ep);
    80203c46:	853a                	mv	a0,a4
    80203c48:	00002097          	auipc	ra,0x2
    80203c4c:	7d8080e7          	jalr	2008(ra) # 80206420 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203c50:	e1c40a13          	addi	s4,s0,-484
    80203c54:	e5840993          	addi	s3,s0,-424
    80203c58:	a801                	j	80203c68 <dirnext+0x5a>
    f->off += count * 32;
    80203c5a:	e1c42783          	lw	a5,-484(s0)
    80203c5e:	0057979b          	slliw	a5,a5,0x5
    80203c62:	5098                	lw	a4,32(s1)
    80203c64:	9fb9                	addw	a5,a5,a4
    80203c66:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203c68:	86d2                	mv	a3,s4
    80203c6a:	5090                	lw	a2,32(s1)
    80203c6c:	85ce                	mv	a1,s3
    80203c6e:	6c88                	ld	a0,24(s1)
    80203c70:	00003097          	auipc	ra,0x3
    80203c74:	9b8080e7          	jalr	-1608(ra) # 80206628 <enext>
    80203c78:	892a                	mv	s2,a0
    80203c7a:	d165                	beqz	a0,80203c5a <dirnext+0x4c>
  eunlock(f->ep);
    80203c7c:	6c88                	ld	a0,24(s1)
    80203c7e:	00002097          	auipc	ra,0x2
    80203c82:	7d8080e7          	jalr	2008(ra) # 80206456 <eunlock>
  if (ret == -1)
    80203c86:	57fd                	li	a5,-1
    return 0;
    80203c88:	4501                	li	a0,0
  if (ret == -1)
    80203c8a:	04f90363          	beq	s2,a5,80203cd0 <dirnext+0xc2>
  f->off += count * 32;
    80203c8e:	e1c42783          	lw	a5,-484(s0)
    80203c92:	0057979b          	slliw	a5,a5,0x5
    80203c96:	5098                	lw	a4,32(s1)
    80203c98:	9fb9                	addw	a5,a5,a4
    80203c9a:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80203c9c:	e2040493          	addi	s1,s0,-480
    80203ca0:	85a6                	mv	a1,s1
    80203ca2:	e5840513          	addi	a0,s0,-424
    80203ca6:	00003097          	auipc	ra,0x3
    80203caa:	93a080e7          	jalr	-1734(ra) # 802065e0 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203cae:	03800613          	li	a2,56
    80203cb2:	85a6                	mv	a1,s1
    80203cb4:	8556                	mv	a0,s5
    80203cb6:	ffffd097          	auipc	ra,0xffffd
    80203cba:	702080e7          	jalr	1794(ra) # 802013b8 <copyout2>
  return 1;
    80203cbe:	957d                	srai	a0,a0,0x3f
    80203cc0:	00156513          	ori	a0,a0,1
    80203cc4:	695e                	ld	s2,464(sp)
    80203cc6:	69be                	ld	s3,456(sp)
    80203cc8:	6a1e                	ld	s4,448(sp)
    80203cca:	b79d                	j	80203c30 <dirnext+0x22>
    return -1;
    80203ccc:	557d                	li	a0,-1
    80203cce:	8082                	ret
    80203cd0:	695e                	ld	s2,464(sp)
    80203cd2:	69be                	ld	s3,456(sp)
    80203cd4:	6a1e                	ld	s4,448(sp)
    80203cd6:	bfa9                	j	80203c30 <dirnext+0x22>

0000000080203cd8 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80203cd8:	7179                	addi	sp,sp,-48
    80203cda:	f406                	sd	ra,40(sp)
    80203cdc:	f022                	sd	s0,32(sp)
    80203cde:	ec26                	sd	s1,24(sp)
    80203ce0:	e052                	sd	s4,0(sp)
    80203ce2:	1800                	addi	s0,sp,48
    80203ce4:	84aa                	mv	s1,a0
    80203ce6:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80203ce8:	0005b023          	sd	zero,0(a1)
    80203cec:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80203cf0:	00000097          	auipc	ra,0x0
    80203cf4:	b7c080e7          	jalr	-1156(ra) # 8020386c <filealloc>
    80203cf8:	e088                	sd	a0,0(s1)
    80203cfa:	cd49                	beqz	a0,80203d94 <pipealloc+0xbc>
    80203cfc:	00000097          	auipc	ra,0x0
    80203d00:	b70080e7          	jalr	-1168(ra) # 8020386c <filealloc>
    80203d04:	00aa3023          	sd	a0,0(s4)
    80203d08:	c141                	beqz	a0,80203d88 <pipealloc+0xb0>
    80203d0a:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80203d0c:	ffffd097          	auipc	ra,0xffffd
    80203d10:	876080e7          	jalr	-1930(ra) # 80200582 <kalloc>
    80203d14:	892a                	mv	s2,a0
    80203d16:	c13d                	beqz	a0,80203d7c <pipealloc+0xa4>
    80203d18:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80203d1a:	4985                	li	s3,1
    80203d1c:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80203d20:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80203d24:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80203d28:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80203d2c:	00006597          	auipc	a1,0x6
    80203d30:	c9c58593          	addi	a1,a1,-868 # 802099c8 <etext+0x9c8>
    80203d34:	ffffd097          	auipc	ra,0xffffd
    80203d38:	976080e7          	jalr	-1674(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80203d3c:	609c                	ld	a5,0(s1)
    80203d3e:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80203d42:	609c                	ld	a5,0(s1)
    80203d44:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80203d48:	609c                	ld	a5,0(s1)
    80203d4a:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80203d4e:	609c                	ld	a5,0(s1)
    80203d50:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80203d54:	000a3783          	ld	a5,0(s4)
    80203d58:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80203d5c:	000a3783          	ld	a5,0(s4)
    80203d60:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80203d64:	000a3783          	ld	a5,0(s4)
    80203d68:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80203d6c:	000a3783          	ld	a5,0(s4)
    80203d70:	0127b823          	sd	s2,16(a5)
  return 0;
    80203d74:	4501                	li	a0,0
    80203d76:	6942                	ld	s2,16(sp)
    80203d78:	69a2                	ld	s3,8(sp)
    80203d7a:	a03d                	j	80203da8 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80203d7c:	6088                	ld	a0,0(s1)
    80203d7e:	c119                	beqz	a0,80203d84 <pipealloc+0xac>
    80203d80:	6942                	ld	s2,16(sp)
    80203d82:	a029                	j	80203d8c <pipealloc+0xb4>
    80203d84:	6942                	ld	s2,16(sp)
    80203d86:	a039                	j	80203d94 <pipealloc+0xbc>
    80203d88:	6088                	ld	a0,0(s1)
    80203d8a:	c50d                	beqz	a0,80203db4 <pipealloc+0xdc>
    fileclose(*f0);
    80203d8c:	00000097          	auipc	ra,0x0
    80203d90:	b9c080e7          	jalr	-1124(ra) # 80203928 <fileclose>
  if(*f1)
    80203d94:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80203d98:	557d                	li	a0,-1
  if(*f1)
    80203d9a:	c799                	beqz	a5,80203da8 <pipealloc+0xd0>
    fileclose(*f1);
    80203d9c:	853e                	mv	a0,a5
    80203d9e:	00000097          	auipc	ra,0x0
    80203da2:	b8a080e7          	jalr	-1142(ra) # 80203928 <fileclose>
  return -1;
    80203da6:	557d                	li	a0,-1
}
    80203da8:	70a2                	ld	ra,40(sp)
    80203daa:	7402                	ld	s0,32(sp)
    80203dac:	64e2                	ld	s1,24(sp)
    80203dae:	6a02                	ld	s4,0(sp)
    80203db0:	6145                	addi	sp,sp,48
    80203db2:	8082                	ret
  return -1;
    80203db4:	557d                	li	a0,-1
    80203db6:	bfcd                	j	80203da8 <pipealloc+0xd0>

0000000080203db8 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80203db8:	1101                	addi	sp,sp,-32
    80203dba:	ec06                	sd	ra,24(sp)
    80203dbc:	e822                	sd	s0,16(sp)
    80203dbe:	e426                	sd	s1,8(sp)
    80203dc0:	e04a                	sd	s2,0(sp)
    80203dc2:	1000                	addi	s0,sp,32
    80203dc4:	84aa                	mv	s1,a0
    80203dc6:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80203dc8:	ffffd097          	auipc	ra,0xffffd
    80203dcc:	926080e7          	jalr	-1754(ra) # 802006ee <acquire>
  if(writable){
    80203dd0:	02090d63          	beqz	s2,80203e0a <pipeclose+0x52>
    pi->writeopen = 0;
    80203dd4:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80203dd8:	21848513          	addi	a0,s1,536
    80203ddc:	ffffe097          	auipc	ra,0xffffe
    80203de0:	6a8080e7          	jalr	1704(ra) # 80202484 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    80203de4:	2204b783          	ld	a5,544(s1)
    80203de8:	eb95                	bnez	a5,80203e1c <pipeclose+0x64>
    release(&pi->lock);
    80203dea:	8526                	mv	a0,s1
    80203dec:	ffffd097          	auipc	ra,0xffffd
    80203df0:	956080e7          	jalr	-1706(ra) # 80200742 <release>
    kfree((char*)pi);
    80203df4:	8526                	mv	a0,s1
    80203df6:	ffffc097          	auipc	ra,0xffffc
    80203dfa:	672080e7          	jalr	1650(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    80203dfe:	60e2                	ld	ra,24(sp)
    80203e00:	6442                	ld	s0,16(sp)
    80203e02:	64a2                	ld	s1,8(sp)
    80203e04:	6902                	ld	s2,0(sp)
    80203e06:	6105                	addi	sp,sp,32
    80203e08:	8082                	ret
    pi->readopen = 0;
    80203e0a:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80203e0e:	21c48513          	addi	a0,s1,540
    80203e12:	ffffe097          	auipc	ra,0xffffe
    80203e16:	672080e7          	jalr	1650(ra) # 80202484 <wakeup>
    80203e1a:	b7e9                	j	80203de4 <pipeclose+0x2c>
    release(&pi->lock);
    80203e1c:	8526                	mv	a0,s1
    80203e1e:	ffffd097          	auipc	ra,0xffffd
    80203e22:	924080e7          	jalr	-1756(ra) # 80200742 <release>
}
    80203e26:	bfe1                	j	80203dfe <pipeclose+0x46>

0000000080203e28 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80203e28:	711d                	addi	sp,sp,-96
    80203e2a:	ec86                	sd	ra,88(sp)
    80203e2c:	e8a2                	sd	s0,80(sp)
    80203e2e:	e4a6                	sd	s1,72(sp)
    80203e30:	e0ca                	sd	s2,64(sp)
    80203e32:	fc4e                	sd	s3,56(sp)
    80203e34:	f852                	sd	s4,48(sp)
    80203e36:	f456                	sd	s5,40(sp)
    80203e38:	f05a                	sd	s6,32(sp)
    80203e3a:	ec5e                	sd	s7,24(sp)
    80203e3c:	1080                	addi	s0,sp,96
    80203e3e:	84aa                	mv	s1,a0
    80203e40:	8b2e                	mv	s6,a1
    80203e42:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80203e44:	ffffe097          	auipc	ra,0xffffe
    80203e48:	c4a080e7          	jalr	-950(ra) # 80201a8e <myproc>
    80203e4c:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80203e4e:	8526                	mv	a0,s1
    80203e50:	ffffd097          	auipc	ra,0xffffd
    80203e54:	89e080e7          	jalr	-1890(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80203e58:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80203e5a:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80203e5e:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80203e62:	09505063          	blez	s5,80203ee2 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80203e66:	2184a783          	lw	a5,536(s1)
    80203e6a:	21c4a703          	lw	a4,540(s1)
    80203e6e:	2007879b          	addiw	a5,a5,512
    80203e72:	02f71b63          	bne	a4,a5,80203ea8 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80203e76:	2204a783          	lw	a5,544(s1)
    80203e7a:	c3c1                	beqz	a5,80203efa <pipewrite+0xd2>
    80203e7c:	03092783          	lw	a5,48(s2)
    80203e80:	efad                	bnez	a5,80203efa <pipewrite+0xd2>
      wakeup(&pi->nread);
    80203e82:	8552                	mv	a0,s4
    80203e84:	ffffe097          	auipc	ra,0xffffe
    80203e88:	600080e7          	jalr	1536(ra) # 80202484 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80203e8c:	85a6                	mv	a1,s1
    80203e8e:	854e                	mv	a0,s3
    80203e90:	ffffe097          	auipc	ra,0xffffe
    80203e94:	478080e7          	jalr	1144(ra) # 80202308 <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80203e98:	2184a783          	lw	a5,536(s1)
    80203e9c:	21c4a703          	lw	a4,540(s1)
    80203ea0:	2007879b          	addiw	a5,a5,512
    80203ea4:	fcf709e3          	beq	a4,a5,80203e76 <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80203ea8:	4605                	li	a2,1
    80203eaa:	85da                	mv	a1,s6
    80203eac:	faf40513          	addi	a0,s0,-81
    80203eb0:	ffffd097          	auipc	ra,0xffffd
    80203eb4:	5e8080e7          	jalr	1512(ra) # 80201498 <copyin2>
    80203eb8:	57fd                	li	a5,-1
    80203eba:	02f50463          	beq	a0,a5,80203ee2 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80203ebe:	21c4a783          	lw	a5,540(s1)
    80203ec2:	0017871b          	addiw	a4,a5,1
    80203ec6:	20e4ae23          	sw	a4,540(s1)
    80203eca:	1ff7f793          	andi	a5,a5,511
    80203ece:	97a6                	add	a5,a5,s1
    80203ed0:	faf44703          	lbu	a4,-81(s0)
    80203ed4:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80203ed8:	2b85                	addiw	s7,s7,1
    80203eda:	0b05                	addi	s6,s6,1
    80203edc:	f97a95e3          	bne	s5,s7,80203e66 <pipewrite+0x3e>
    80203ee0:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80203ee2:	21848513          	addi	a0,s1,536
    80203ee6:	ffffe097          	auipc	ra,0xffffe
    80203eea:	59e080e7          	jalr	1438(ra) # 80202484 <wakeup>
  release(&pi->lock);
    80203eee:	8526                	mv	a0,s1
    80203ef0:	ffffd097          	auipc	ra,0xffffd
    80203ef4:	852080e7          	jalr	-1966(ra) # 80200742 <release>
  return i;
    80203ef8:	a039                	j	80203f06 <pipewrite+0xde>
        release(&pi->lock);
    80203efa:	8526                	mv	a0,s1
    80203efc:	ffffd097          	auipc	ra,0xffffd
    80203f00:	846080e7          	jalr	-1978(ra) # 80200742 <release>
        return -1;
    80203f04:	5bfd                	li	s7,-1
}
    80203f06:	855e                	mv	a0,s7
    80203f08:	60e6                	ld	ra,88(sp)
    80203f0a:	6446                	ld	s0,80(sp)
    80203f0c:	64a6                	ld	s1,72(sp)
    80203f0e:	6906                	ld	s2,64(sp)
    80203f10:	79e2                	ld	s3,56(sp)
    80203f12:	7a42                	ld	s4,48(sp)
    80203f14:	7aa2                	ld	s5,40(sp)
    80203f16:	7b02                	ld	s6,32(sp)
    80203f18:	6be2                	ld	s7,24(sp)
    80203f1a:	6125                	addi	sp,sp,96
    80203f1c:	8082                	ret

0000000080203f1e <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80203f1e:	715d                	addi	sp,sp,-80
    80203f20:	e486                	sd	ra,72(sp)
    80203f22:	e0a2                	sd	s0,64(sp)
    80203f24:	fc26                	sd	s1,56(sp)
    80203f26:	f84a                	sd	s2,48(sp)
    80203f28:	f44e                	sd	s3,40(sp)
    80203f2a:	f052                	sd	s4,32(sp)
    80203f2c:	ec56                	sd	s5,24(sp)
    80203f2e:	0880                	addi	s0,sp,80
    80203f30:	84aa                	mv	s1,a0
    80203f32:	892e                	mv	s2,a1
    80203f34:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80203f36:	ffffe097          	auipc	ra,0xffffe
    80203f3a:	b58080e7          	jalr	-1192(ra) # 80201a8e <myproc>
    80203f3e:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80203f40:	8526                	mv	a0,s1
    80203f42:	ffffc097          	auipc	ra,0xffffc
    80203f46:	7ac080e7          	jalr	1964(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f4a:	2184a703          	lw	a4,536(s1)
    80203f4e:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80203f52:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f56:	02f71663          	bne	a4,a5,80203f82 <piperead+0x64>
    80203f5a:	2244a783          	lw	a5,548(s1)
    80203f5e:	cb9d                	beqz	a5,80203f94 <piperead+0x76>
    if(pr->killed){
    80203f60:	0309a783          	lw	a5,48(s3)
    80203f64:	e38d                	bnez	a5,80203f86 <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80203f66:	85a6                	mv	a1,s1
    80203f68:	8556                	mv	a0,s5
    80203f6a:	ffffe097          	auipc	ra,0xffffe
    80203f6e:	39e080e7          	jalr	926(ra) # 80202308 <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f72:	2184a703          	lw	a4,536(s1)
    80203f76:	21c4a783          	lw	a5,540(s1)
    80203f7a:	fef700e3          	beq	a4,a5,80203f5a <piperead+0x3c>
    80203f7e:	e85a                	sd	s6,16(sp)
    80203f80:	a819                	j	80203f96 <piperead+0x78>
    80203f82:	e85a                	sd	s6,16(sp)
    80203f84:	a809                	j	80203f96 <piperead+0x78>
      release(&pi->lock);
    80203f86:	8526                	mv	a0,s1
    80203f88:	ffffc097          	auipc	ra,0xffffc
    80203f8c:	7ba080e7          	jalr	1978(ra) # 80200742 <release>
      return -1;
    80203f90:	59fd                	li	s3,-1
    80203f92:	a09d                	j	80203ff8 <piperead+0xda>
    80203f94:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203f96:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80203f98:	fbf40b13          	addi	s6,s0,-65
    80203f9c:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203f9e:	05405163          	blez	s4,80203fe0 <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80203fa2:	2184a783          	lw	a5,536(s1)
    80203fa6:	21c4a703          	lw	a4,540(s1)
    80203faa:	02f70b63          	beq	a4,a5,80203fe0 <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80203fae:	0017871b          	addiw	a4,a5,1
    80203fb2:	20e4ac23          	sw	a4,536(s1)
    80203fb6:	1ff7f793          	andi	a5,a5,511
    80203fba:	97a6                	add	a5,a5,s1
    80203fbc:	0187c783          	lbu	a5,24(a5)
    80203fc0:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80203fc4:	4605                	li	a2,1
    80203fc6:	85da                	mv	a1,s6
    80203fc8:	854a                	mv	a0,s2
    80203fca:	ffffd097          	auipc	ra,0xffffd
    80203fce:	3ee080e7          	jalr	1006(ra) # 802013b8 <copyout2>
    80203fd2:	01550763          	beq	a0,s5,80203fe0 <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203fd6:	2985                	addiw	s3,s3,1
    80203fd8:	0905                	addi	s2,s2,1
    80203fda:	fd3a14e3          	bne	s4,s3,80203fa2 <piperead+0x84>
    80203fde:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80203fe0:	21c48513          	addi	a0,s1,540
    80203fe4:	ffffe097          	auipc	ra,0xffffe
    80203fe8:	4a0080e7          	jalr	1184(ra) # 80202484 <wakeup>
  release(&pi->lock);
    80203fec:	8526                	mv	a0,s1
    80203fee:	ffffc097          	auipc	ra,0xffffc
    80203ff2:	754080e7          	jalr	1876(ra) # 80200742 <release>
    80203ff6:	6b42                	ld	s6,16(sp)
  return i;
}
    80203ff8:	854e                	mv	a0,s3
    80203ffa:	60a6                	ld	ra,72(sp)
    80203ffc:	6406                	ld	s0,64(sp)
    80203ffe:	74e2                	ld	s1,56(sp)
    80204000:	7942                	ld	s2,48(sp)
    80204002:	79a2                	ld	s3,40(sp)
    80204004:	7a02                	ld	s4,32(sp)
    80204006:	6ae2                	ld	s5,24(sp)
    80204008:	6161                	addi	sp,sp,80
    8020400a:	8082                	ret

000000008020400c <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    8020400c:	de010113          	addi	sp,sp,-544
    80204010:	20113c23          	sd	ra,536(sp)
    80204014:	20813823          	sd	s0,528(sp)
    80204018:	20913423          	sd	s1,520(sp)
    8020401c:	21213023          	sd	s2,512(sp)
    80204020:	1400                	addi	s0,sp,544
    80204022:	892a                	mv	s2,a0
    80204024:	dea43423          	sd	a0,-536(s0)
    80204028:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    8020402c:	ffffe097          	auipc	ra,0xffffe
    80204030:	a62080e7          	jalr	-1438(ra) # 80201a8e <myproc>
    80204034:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204036:	ffffc097          	auipc	ra,0xffffc
    8020403a:	54c080e7          	jalr	1356(ra) # 80200582 <kalloc>
    8020403e:	3c050e63          	beqz	a0,8020441a <exec+0x40e>
    80204042:	ffce                	sd	s3,504(sp)
    80204044:	f3da                	sd	s6,480(sp)
    80204046:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204048:	6605                	lui	a2,0x1
    8020404a:	6cac                	ld	a1,88(s1)
    8020404c:	ffffc097          	auipc	ra,0xffffc
    80204050:	79a080e7          	jalr	1946(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204054:	000b3023          	sd	zero,0(s6)
    80204058:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    8020405c:	854a                	mv	a0,s2
    8020405e:	00003097          	auipc	ra,0x3
    80204062:	c02080e7          	jalr	-1022(ra) # 80206c60 <ename>
    80204066:	89aa                	mv	s3,a0
    80204068:	3c050063          	beqz	a0,80204428 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    8020406c:	00002097          	auipc	ra,0x2
    80204070:	3b4080e7          	jalr	948(ra) # 80206420 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204074:	04000713          	li	a4,64
    80204078:	4681                	li	a3,0
    8020407a:	e4840613          	addi	a2,s0,-440
    8020407e:	4581                	li	a1,0
    80204080:	854e                	mv	a0,s3
    80204082:	00002097          	auipc	ra,0x2
    80204086:	a64080e7          	jalr	-1436(ra) # 80205ae6 <eread>
    8020408a:	04000793          	li	a5,64
    8020408e:	00f51a63          	bne	a0,a5,802040a2 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204092:	e4842703          	lw	a4,-440(s0)
    80204096:	464c47b7          	lui	a5,0x464c4
    8020409a:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    8020409e:	00f70963          	beq	a4,a5,802040b0 <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    802040a2:	4581                	li	a1,0
    802040a4:	855a                	mv	a0,s6
    802040a6:	ffffd097          	auipc	ra,0xffffd
    802040aa:	61e080e7          	jalr	1566(ra) # 802016c4 <kvmfree>
  if(ep){
    802040ae:	a60d                	j	802043d0 <exec+0x3c4>
    802040b0:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    802040b2:	8526                	mv	a0,s1
    802040b4:	ffffe097          	auipc	ra,0xffffe
    802040b8:	abe080e7          	jalr	-1346(ra) # 80201b72 <proc_pagetable>
    802040bc:	8baa                	mv	s7,a0
    802040be:	36050363          	beqz	a0,80204424 <exec+0x418>
    802040c2:	fbd2                	sd	s4,496(sp)
    802040c4:	f7d6                	sd	s5,488(sp)
    802040c6:	ebe2                	sd	s8,464(sp)
    802040c8:	e7e6                	sd	s9,456(sp)
    802040ca:	e3ea                	sd	s10,448(sp)
    802040cc:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802040ce:	e6842783          	lw	a5,-408(s0)
    802040d2:	e8045703          	lhu	a4,-384(s0)
    802040d6:	10070663          	beqz	a4,802041e2 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802040da:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802040dc:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802040de:	e1040713          	addi	a4,s0,-496
    802040e2:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    802040e6:	6d05                	lui	s10,0x1
    802040e8:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    802040ec:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    802040f0:	6a85                	lui	s5,0x1
    802040f2:	a885                	j	80204162 <exec+0x156>
      panic("loadseg: address should exist");
    802040f4:	00006517          	auipc	a0,0x6
    802040f8:	a3450513          	addi	a0,a0,-1484 # 80209b28 <etext+0xb28>
    802040fc:	ffffc097          	auipc	ra,0xffffc
    80204100:	048080e7          	jalr	72(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204104:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204106:	8726                	mv	a4,s1
    80204108:	012c86bb          	addw	a3,s9,s2
    8020410c:	4581                	li	a1,0
    8020410e:	854e                	mv	a0,s3
    80204110:	00002097          	auipc	ra,0x2
    80204114:	9d6080e7          	jalr	-1578(ra) # 80205ae6 <eread>
    80204118:	2501                	sext.w	a0,a0
    8020411a:	28a49463          	bne	s1,a0,802043a2 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    8020411e:	012a893b          	addw	s2,s5,s2
    80204122:	03497563          	bgeu	s2,s4,8020414c <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204126:	02091593          	slli	a1,s2,0x20
    8020412a:	9181                	srli	a1,a1,0x20
    8020412c:	95e2                	add	a1,a1,s8
    8020412e:	855e                	mv	a0,s7
    80204130:	ffffd097          	auipc	ra,0xffffd
    80204134:	a9e080e7          	jalr	-1378(ra) # 80200bce <walkaddr>
    80204138:	862a                	mv	a2,a0
    if(pa == NULL)
    8020413a:	dd4d                	beqz	a0,802040f4 <exec+0xe8>
    if(sz - i < PGSIZE)
    8020413c:	412a04bb          	subw	s1,s4,s2
    80204140:	0004879b          	sext.w	a5,s1
    80204144:	fcfd70e3          	bgeu	s10,a5,80204104 <exec+0xf8>
    80204148:	84d6                	mv	s1,s5
    8020414a:	bf6d                	j	80204104 <exec+0xf8>
    sz = sz1;
    8020414c:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204150:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204152:	e0843783          	ld	a5,-504(s0)
    80204156:	0387879b          	addiw	a5,a5,56
    8020415a:	e8045703          	lhu	a4,-384(s0)
    8020415e:	08edd363          	bge	s11,a4,802041e4 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204162:	2781                	sext.w	a5,a5
    80204164:	e0f43423          	sd	a5,-504(s0)
    80204168:	03800713          	li	a4,56
    8020416c:	86be                	mv	a3,a5
    8020416e:	df043603          	ld	a2,-528(s0)
    80204172:	4581                	li	a1,0
    80204174:	854e                	mv	a0,s3
    80204176:	00002097          	auipc	ra,0x2
    8020417a:	970080e7          	jalr	-1680(ra) # 80205ae6 <eread>
    8020417e:	03800793          	li	a5,56
    80204182:	20f51e63          	bne	a0,a5,8020439e <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204186:	e1042783          	lw	a5,-496(s0)
    8020418a:	4705                	li	a4,1
    8020418c:	fce792e3          	bne	a5,a4,80204150 <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204190:	e3843683          	ld	a3,-456(s0)
    80204194:	e3043783          	ld	a5,-464(s0)
    80204198:	26f6e463          	bltu	a3,a5,80204400 <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    8020419c:	e2043783          	ld	a5,-480(s0)
    802041a0:	96be                	add	a3,a3,a5
    802041a2:	26f6e263          	bltu	a3,a5,80204406 <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    802041a6:	8626                	mv	a2,s1
    802041a8:	85da                	mv	a1,s6
    802041aa:	855e                	mv	a0,s7
    802041ac:	ffffd097          	auipc	ra,0xffffd
    802041b0:	e92080e7          	jalr	-366(ra) # 8020103e <uvmalloc>
    802041b4:	e0a43023          	sd	a0,-512(s0)
    802041b8:	24050a63          	beqz	a0,8020440c <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    802041bc:	e2043c03          	ld	s8,-480(s0)
    802041c0:	de043783          	ld	a5,-544(s0)
    802041c4:	00fc77b3          	and	a5,s8,a5
    802041c8:	1c079d63          	bnez	a5,802043a2 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    802041cc:	e1842c83          	lw	s9,-488(s0)
    802041d0:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    802041d4:	000a0463          	beqz	s4,802041dc <exec+0x1d0>
    802041d8:	4901                	li	s2,0
    802041da:	b7b1                	j	80204126 <exec+0x11a>
    sz = sz1;
    802041dc:	e0043483          	ld	s1,-512(s0)
    802041e0:	bf85                	j	80204150 <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802041e2:	4481                	li	s1,0
  eunlock(ep);
    802041e4:	854e                	mv	a0,s3
    802041e6:	00002097          	auipc	ra,0x2
    802041ea:	270080e7          	jalr	624(ra) # 80206456 <eunlock>
  eput(ep);
    802041ee:	854e                	mv	a0,s3
    802041f0:	00002097          	auipc	ra,0x2
    802041f4:	2b4080e7          	jalr	692(ra) # 802064a4 <eput>
  p = myproc();
    802041f8:	ffffe097          	auipc	ra,0xffffe
    802041fc:	896080e7          	jalr	-1898(ra) # 80201a8e <myproc>
    80204200:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204202:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204206:	6985                	lui	s3,0x1
    80204208:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    8020420a:	99a6                	add	s3,s3,s1
    8020420c:	77fd                	lui	a5,0xfffff
    8020420e:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204212:	6689                	lui	a3,0x2
    80204214:	96ce                	add	a3,a3,s3
    80204216:	864e                	mv	a2,s3
    80204218:	85da                	mv	a1,s6
    8020421a:	855e                	mv	a0,s7
    8020421c:	ffffd097          	auipc	ra,0xffffd
    80204220:	e22080e7          	jalr	-478(ra) # 8020103e <uvmalloc>
    80204224:	892a                	mv	s2,a0
    80204226:	e0a43023          	sd	a0,-512(s0)
    8020422a:	e509                	bnez	a0,80204234 <exec+0x228>
  if(pagetable)
    8020422c:	e1343023          	sd	s3,-512(s0)
    80204230:	4981                	li	s3,0
    80204232:	aa85                	j	802043a2 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204234:	75f9                	lui	a1,0xffffe
    80204236:	95aa                	add	a1,a1,a0
    80204238:	855e                	mv	a0,s7
    8020423a:	ffffd097          	auipc	ra,0xffffd
    8020423e:	0c0080e7          	jalr	192(ra) # 802012fa <uvmclear>
  stackbase = sp - PGSIZE;
    80204242:	7c7d                	lui	s8,0xfffff
    80204244:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204246:	df843783          	ld	a5,-520(s0)
    8020424a:	6388                	ld	a0,0(a5)
    8020424c:	c52d                	beqz	a0,802042b6 <exec+0x2aa>
    8020424e:	e8840993          	addi	s3,s0,-376
    80204252:	f8840c93          	addi	s9,s0,-120
    80204256:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204258:	ffffc097          	auipc	ra,0xffffc
    8020425c:	6ae080e7          	jalr	1710(ra) # 80200906 <strlen>
    80204260:	0015079b          	addiw	a5,a0,1
    80204264:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204268:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    8020426c:	1b896363          	bltu	s2,s8,80204412 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204270:	df843d83          	ld	s11,-520(s0)
    80204274:	000dba03          	ld	s4,0(s11)
    80204278:	8552                	mv	a0,s4
    8020427a:	ffffc097          	auipc	ra,0xffffc
    8020427e:	68c080e7          	jalr	1676(ra) # 80200906 <strlen>
    80204282:	0015069b          	addiw	a3,a0,1
    80204286:	8652                	mv	a2,s4
    80204288:	85ca                	mv	a1,s2
    8020428a:	855e                	mv	a0,s7
    8020428c:	ffffd097          	auipc	ra,0xffffd
    80204290:	0a0080e7          	jalr	160(ra) # 8020132c <copyout>
    80204294:	18054163          	bltz	a0,80204416 <exec+0x40a>
    ustack[argc] = sp;
    80204298:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    8020429c:	0485                	addi	s1,s1,1
    8020429e:	008d8793          	addi	a5,s11,8
    802042a2:	def43c23          	sd	a5,-520(s0)
    802042a6:	008db503          	ld	a0,8(s11)
    802042aa:	c909                	beqz	a0,802042bc <exec+0x2b0>
    if(argc >= MAXARG)
    802042ac:	09a1                	addi	s3,s3,8
    802042ae:	fb9995e3          	bne	s3,s9,80204258 <exec+0x24c>
  ep = 0;
    802042b2:	4981                	li	s3,0
    802042b4:	a0fd                	j	802043a2 <exec+0x396>
  sp = sz;
    802042b6:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    802042ba:	4481                	li	s1,0
  ustack[argc] = 0;
    802042bc:	00349793          	slli	a5,s1,0x3
    802042c0:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdd6f90>
    802042c4:	97a2                	add	a5,a5,s0
    802042c6:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    802042ca:	00148693          	addi	a3,s1,1
    802042ce:	068e                	slli	a3,a3,0x3
    802042d0:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    802042d4:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    802042d8:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    802042dc:	f58968e3          	bltu	s2,s8,8020422c <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    802042e0:	e8840613          	addi	a2,s0,-376
    802042e4:	85ca                	mv	a1,s2
    802042e6:	855e                	mv	a0,s7
    802042e8:	ffffd097          	auipc	ra,0xffffd
    802042ec:	044080e7          	jalr	68(ra) # 8020132c <copyout>
    802042f0:	12054763          	bltz	a0,8020441e <exec+0x412>
  p->trapframe->a1 = sp;
    802042f4:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    802042f8:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    802042fc:	de843783          	ld	a5,-536(s0)
    80204300:	0007c703          	lbu	a4,0(a5)
    80204304:	cf11                	beqz	a4,80204320 <exec+0x314>
    80204306:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204308:	02f00693          	li	a3,47
    8020430c:	a039                	j	8020431a <exec+0x30e>
      last = s+1;
    8020430e:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    80204312:	0785                	addi	a5,a5,1
    80204314:	fff7c703          	lbu	a4,-1(a5)
    80204318:	c701                	beqz	a4,80204320 <exec+0x314>
    if(*s == '/')
    8020431a:	fed71ce3          	bne	a4,a3,80204312 <exec+0x306>
    8020431e:	bfc5                	j	8020430e <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80204320:	4641                	li	a2,16
    80204322:	de843583          	ld	a1,-536(s0)
    80204326:	160a8513          	addi	a0,s5,352
    8020432a:	ffffc097          	auipc	ra,0xffffc
    8020432e:	5aa080e7          	jalr	1450(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204332:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204336:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    8020433a:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    8020433e:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204342:	e0043783          	ld	a5,-512(s0)
    80204346:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    8020434a:	060ab783          	ld	a5,96(s5)
    8020434e:	e6043703          	ld	a4,-416(s0)
    80204352:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204354:	060ab783          	ld	a5,96(s5)
    80204358:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    8020435c:	85ea                	mv	a1,s10
    8020435e:	ffffe097          	auipc	ra,0xffffe
    80204362:	8b0080e7          	jalr	-1872(ra) # 80201c0e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204366:	058ab783          	ld	a5,88(s5)
    8020436a:	83b1                	srli	a5,a5,0xc
    8020436c:	577d                	li	a4,-1
    8020436e:	177e                	slli	a4,a4,0x3f
    80204370:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204372:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204376:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    8020437a:	4581                	li	a1,0
    8020437c:	854e                	mv	a0,s3
    8020437e:	ffffd097          	auipc	ra,0xffffd
    80204382:	346080e7          	jalr	838(ra) # 802016c4 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204386:	0004851b          	sext.w	a0,s1
    8020438a:	79fe                	ld	s3,504(sp)
    8020438c:	7a5e                	ld	s4,496(sp)
    8020438e:	7abe                	ld	s5,488(sp)
    80204390:	7b1e                	ld	s6,480(sp)
    80204392:	6bfe                	ld	s7,472(sp)
    80204394:	6c5e                	ld	s8,464(sp)
    80204396:	6cbe                	ld	s9,456(sp)
    80204398:	6d1e                	ld	s10,448(sp)
    8020439a:	7dfa                	ld	s11,440(sp)
    8020439c:	a0b9                	j	802043ea <exec+0x3de>
    8020439e:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    802043a2:	e0043583          	ld	a1,-512(s0)
    802043a6:	855e                	mv	a0,s7
    802043a8:	ffffe097          	auipc	ra,0xffffe
    802043ac:	866080e7          	jalr	-1946(ra) # 80201c0e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    802043b0:	4581                	li	a1,0
    802043b2:	855a                	mv	a0,s6
    802043b4:	ffffd097          	auipc	ra,0xffffd
    802043b8:	310080e7          	jalr	784(ra) # 802016c4 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    802043bc:	557d                	li	a0,-1
  if(ep){
    802043be:	06098f63          	beqz	s3,8020443c <exec+0x430>
    802043c2:	7a5e                	ld	s4,496(sp)
    802043c4:	7abe                	ld	s5,488(sp)
    802043c6:	6bfe                	ld	s7,472(sp)
    802043c8:	6c5e                	ld	s8,464(sp)
    802043ca:	6cbe                	ld	s9,456(sp)
    802043cc:	6d1e                	ld	s10,448(sp)
    802043ce:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    802043d0:	854e                	mv	a0,s3
    802043d2:	00002097          	auipc	ra,0x2
    802043d6:	084080e7          	jalr	132(ra) # 80206456 <eunlock>
    eput(ep);
    802043da:	854e                	mv	a0,s3
    802043dc:	00002097          	auipc	ra,0x2
    802043e0:	0c8080e7          	jalr	200(ra) # 802064a4 <eput>
  return -1;
    802043e4:	557d                	li	a0,-1
    802043e6:	79fe                	ld	s3,504(sp)
    802043e8:	7b1e                	ld	s6,480(sp)
}
    802043ea:	21813083          	ld	ra,536(sp)
    802043ee:	21013403          	ld	s0,528(sp)
    802043f2:	20813483          	ld	s1,520(sp)
    802043f6:	20013903          	ld	s2,512(sp)
    802043fa:	22010113          	addi	sp,sp,544
    802043fe:	8082                	ret
    80204400:	e0943023          	sd	s1,-512(s0)
    80204404:	bf79                	j	802043a2 <exec+0x396>
    80204406:	e0943023          	sd	s1,-512(s0)
    8020440a:	bf61                	j	802043a2 <exec+0x396>
    8020440c:	e0943023          	sd	s1,-512(s0)
    80204410:	bf49                	j	802043a2 <exec+0x396>
  ep = 0;
    80204412:	4981                	li	s3,0
    80204414:	b779                	j	802043a2 <exec+0x396>
    80204416:	4981                	li	s3,0
  if(pagetable)
    80204418:	b769                	j	802043a2 <exec+0x396>
    return -1;
    8020441a:	557d                	li	a0,-1
    8020441c:	b7f9                	j	802043ea <exec+0x3de>
  sz = sz1;
    8020441e:	e0043983          	ld	s3,-512(s0)
    80204422:	b529                	j	8020422c <exec+0x220>
    80204424:	6bfe                	ld	s7,472(sp)
    80204426:	b9b5                	j	802040a2 <exec+0x96>
    kvmfree(kpagetable, 0);
    80204428:	4581                	li	a1,0
    8020442a:	855a                	mv	a0,s6
    8020442c:	ffffd097          	auipc	ra,0xffffd
    80204430:	298080e7          	jalr	664(ra) # 802016c4 <kvmfree>
  return -1;
    80204434:	557d                	li	a0,-1
    80204436:	79fe                	ld	s3,504(sp)
    80204438:	7b1e                	ld	s6,480(sp)
    8020443a:	bf45                	j	802043ea <exec+0x3de>
    8020443c:	79fe                	ld	s3,504(sp)
    8020443e:	7a5e                	ld	s4,496(sp)
    80204440:	7abe                	ld	s5,488(sp)
    80204442:	7b1e                	ld	s6,480(sp)
    80204444:	6bfe                	ld	s7,472(sp)
    80204446:	6c5e                	ld	s8,464(sp)
    80204448:	6cbe                	ld	s9,456(sp)
    8020444a:	6d1e                	ld	s10,448(sp)
    8020444c:	7dfa                	ld	s11,440(sp)
    8020444e:	bf71                	j	802043ea <exec+0x3de>

0000000080204450 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204450:	7179                	addi	sp,sp,-48
    80204452:	f406                	sd	ra,40(sp)
    80204454:	f022                	sd	s0,32(sp)
    80204456:	ec26                	sd	s1,24(sp)
    80204458:	e84a                	sd	s2,16(sp)
    8020445a:	1800                	addi	s0,sp,48
    8020445c:	892e                	mv	s2,a1
    8020445e:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204460:	fdc40593          	addi	a1,s0,-36
    80204464:	fffff097          	auipc	ra,0xfffff
    80204468:	9ae080e7          	jalr	-1618(ra) # 80202e12 <argint>
    8020446c:	04054063          	bltz	a0,802044ac <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204470:	fdc42703          	lw	a4,-36(s0)
    80204474:	47bd                	li	a5,15
    80204476:	02e7ed63          	bltu	a5,a4,802044b0 <argfd+0x60>
    8020447a:	ffffd097          	auipc	ra,0xffffd
    8020447e:	614080e7          	jalr	1556(ra) # 80201a8e <myproc>
    80204482:	fdc42703          	lw	a4,-36(s0)
    80204486:	01a70793          	addi	a5,a4,26
    8020448a:	078e                	slli	a5,a5,0x3
    8020448c:	953e                	add	a0,a0,a5
    8020448e:	651c                	ld	a5,8(a0)
    80204490:	c395                	beqz	a5,802044b4 <argfd+0x64>
    return -1;
  if(pfd)
    80204492:	00090463          	beqz	s2,8020449a <argfd+0x4a>
    *pfd = fd;
    80204496:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    8020449a:	4501                	li	a0,0
  if(pf)
    8020449c:	c091                	beqz	s1,802044a0 <argfd+0x50>
    *pf = f;
    8020449e:	e09c                	sd	a5,0(s1)
}
    802044a0:	70a2                	ld	ra,40(sp)
    802044a2:	7402                	ld	s0,32(sp)
    802044a4:	64e2                	ld	s1,24(sp)
    802044a6:	6942                	ld	s2,16(sp)
    802044a8:	6145                	addi	sp,sp,48
    802044aa:	8082                	ret
    return -1;
    802044ac:	557d                	li	a0,-1
    802044ae:	bfcd                	j	802044a0 <argfd+0x50>
    return -1;
    802044b0:	557d                	li	a0,-1
    802044b2:	b7fd                	j	802044a0 <argfd+0x50>
    802044b4:	557d                	li	a0,-1
    802044b6:	b7ed                	j	802044a0 <argfd+0x50>

00000000802044b8 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    802044b8:	1101                	addi	sp,sp,-32
    802044ba:	ec06                	sd	ra,24(sp)
    802044bc:	e822                	sd	s0,16(sp)
    802044be:	e426                	sd	s1,8(sp)
    802044c0:	1000                	addi	s0,sp,32
    802044c2:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    802044c4:	ffffd097          	auipc	ra,0xffffd
    802044c8:	5ca080e7          	jalr	1482(ra) # 80201a8e <myproc>
    802044cc:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    802044ce:	0d850793          	addi	a5,a0,216
    802044d2:	4501                	li	a0,0
    802044d4:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    802044d6:	6398                	ld	a4,0(a5)
    802044d8:	cb19                	beqz	a4,802044ee <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    802044da:	2505                	addiw	a0,a0,1
    802044dc:	07a1                	addi	a5,a5,8
    802044de:	fed51ce3          	bne	a0,a3,802044d6 <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    802044e2:	557d                	li	a0,-1
}
    802044e4:	60e2                	ld	ra,24(sp)
    802044e6:	6442                	ld	s0,16(sp)
    802044e8:	64a2                	ld	s1,8(sp)
    802044ea:	6105                	addi	sp,sp,32
    802044ec:	8082                	ret
      p->ofile[fd] = f;
    802044ee:	01a50793          	addi	a5,a0,26
    802044f2:	078e                	slli	a5,a5,0x3
    802044f4:	963e                	add	a2,a2,a5
    802044f6:	e604                	sd	s1,8(a2)
      return fd;
    802044f8:	b7f5                	j	802044e4 <fdalloc+0x2c>

00000000802044fa <create>:
  return filestat(f, st);
}

static struct dirent*
create(char *path, short type, int mode)
{
    802044fa:	7169                	addi	sp,sp,-304
    802044fc:	f606                	sd	ra,296(sp)
    802044fe:	f222                	sd	s0,288(sp)
    80204500:	ee26                	sd	s1,280(sp)
    80204502:	ea4a                	sd	s2,272(sp)
    80204504:	e64e                	sd	s3,264(sp)
    80204506:	1a00                	addi	s0,sp,304
    80204508:	89ae                	mv	s3,a1
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    8020450a:	ed040593          	addi	a1,s0,-304
    8020450e:	00002097          	auipc	ra,0x2
    80204512:	770080e7          	jalr	1904(ra) # 80206c7e <enameparent>
    80204516:	84aa                	mv	s1,a0
    80204518:	c545                	beqz	a0,802045c0 <create+0xc6>
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
    8020451a:	00002097          	auipc	ra,0x2
    8020451e:	f06080e7          	jalr	-250(ra) # 80206420 <elock>
  if (type == T_DIR) {
    80204522:	fff98613          	addi	a2,s3,-1
    80204526:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    8020452a:	0612                	slli	a2,a2,0x4
    8020452c:	ed040593          	addi	a1,s0,-304
    80204530:	8526                	mv	a0,s1
    80204532:	00002097          	auipc	ra,0x2
    80204536:	43a080e7          	jalr	1082(ra) # 8020696c <ealloc>
    8020453a:	892a                	mv	s2,a0
    8020453c:	c131                	beqz	a0,80204580 <create+0x86>
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    8020453e:	4785                	li	a5,1
    80204540:	04f98b63          	beq	s3,a5,80204596 <create+0x9c>
    80204544:	4789                	li	a5,2
    80204546:	00f99663          	bne	s3,a5,80204552 <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    8020454a:	10054783          	lbu	a5,256(a0)
    8020454e:	8bc1                	andi	a5,a5,16
    80204550:	e7b9                	bnez	a5,8020459e <create+0xa4>
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
    80204552:	8526                	mv	a0,s1
    80204554:	00002097          	auipc	ra,0x2
    80204558:	f02080e7          	jalr	-254(ra) # 80206456 <eunlock>
  eput(dp);
    8020455c:	8526                	mv	a0,s1
    8020455e:	00002097          	auipc	ra,0x2
    80204562:	f46080e7          	jalr	-186(ra) # 802064a4 <eput>

  elock(ep);
    80204566:	854a                	mv	a0,s2
    80204568:	00002097          	auipc	ra,0x2
    8020456c:	eb8080e7          	jalr	-328(ra) # 80206420 <elock>
  return ep;
}
    80204570:	854a                	mv	a0,s2
    80204572:	70b2                	ld	ra,296(sp)
    80204574:	7412                	ld	s0,288(sp)
    80204576:	64f2                	ld	s1,280(sp)
    80204578:	6952                	ld	s2,272(sp)
    8020457a:	69b2                	ld	s3,264(sp)
    8020457c:	6155                	addi	sp,sp,304
    8020457e:	8082                	ret
    eunlock(dp);
    80204580:	8526                	mv	a0,s1
    80204582:	00002097          	auipc	ra,0x2
    80204586:	ed4080e7          	jalr	-300(ra) # 80206456 <eunlock>
    eput(dp);
    8020458a:	8526                	mv	a0,s1
    8020458c:	00002097          	auipc	ra,0x2
    80204590:	f18080e7          	jalr	-232(ra) # 802064a4 <eput>
    return NULL;
    80204594:	bff1                	j	80204570 <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80204596:	10054783          	lbu	a5,256(a0)
    8020459a:	8bc1                	andi	a5,a5,16
    8020459c:	fbdd                	bnez	a5,80204552 <create+0x58>
    eunlock(dp);
    8020459e:	8526                	mv	a0,s1
    802045a0:	00002097          	auipc	ra,0x2
    802045a4:	eb6080e7          	jalr	-330(ra) # 80206456 <eunlock>
    eput(ep);
    802045a8:	854a                	mv	a0,s2
    802045aa:	00002097          	auipc	ra,0x2
    802045ae:	efa080e7          	jalr	-262(ra) # 802064a4 <eput>
    eput(dp);
    802045b2:	8526                	mv	a0,s1
    802045b4:	00002097          	auipc	ra,0x2
    802045b8:	ef0080e7          	jalr	-272(ra) # 802064a4 <eput>
    return NULL;
    802045bc:	4901                	li	s2,0
    802045be:	bf4d                	j	80204570 <create+0x76>
    return NULL;
    802045c0:	892a                	mv	s2,a0
    802045c2:	b77d                	j	80204570 <create+0x76>

00000000802045c4 <sys_dup>:
{
    802045c4:	7179                	addi	sp,sp,-48
    802045c6:	f406                	sd	ra,40(sp)
    802045c8:	f022                	sd	s0,32(sp)
    802045ca:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    802045cc:	fd840613          	addi	a2,s0,-40
    802045d0:	4581                	li	a1,0
    802045d2:	4501                	li	a0,0
    802045d4:	00000097          	auipc	ra,0x0
    802045d8:	e7c080e7          	jalr	-388(ra) # 80204450 <argfd>
    return -1;
    802045dc:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802045de:	02054763          	bltz	a0,8020460c <sys_dup+0x48>
    802045e2:	ec26                	sd	s1,24(sp)
    802045e4:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802045e6:	fd843903          	ld	s2,-40(s0)
    802045ea:	854a                	mv	a0,s2
    802045ec:	00000097          	auipc	ra,0x0
    802045f0:	ecc080e7          	jalr	-308(ra) # 802044b8 <fdalloc>
    802045f4:	84aa                	mv	s1,a0
    return -1;
    802045f6:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    802045f8:	00054f63          	bltz	a0,80204616 <sys_dup+0x52>
  filedup(f);
    802045fc:	854a                	mv	a0,s2
    802045fe:	fffff097          	auipc	ra,0xfffff
    80204602:	2d8080e7          	jalr	728(ra) # 802038d6 <filedup>
  return fd;
    80204606:	87a6                	mv	a5,s1
    80204608:	64e2                	ld	s1,24(sp)
    8020460a:	6942                	ld	s2,16(sp)
}
    8020460c:	853e                	mv	a0,a5
    8020460e:	70a2                	ld	ra,40(sp)
    80204610:	7402                	ld	s0,32(sp)
    80204612:	6145                	addi	sp,sp,48
    80204614:	8082                	ret
    80204616:	64e2                	ld	s1,24(sp)
    80204618:	6942                	ld	s2,16(sp)
    8020461a:	bfcd                	j	8020460c <sys_dup+0x48>

000000008020461c <sys_read>:
{
    8020461c:	7179                	addi	sp,sp,-48
    8020461e:	f406                	sd	ra,40(sp)
    80204620:	f022                	sd	s0,32(sp)
    80204622:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204624:	fe840613          	addi	a2,s0,-24
    80204628:	4581                	li	a1,0
    8020462a:	4501                	li	a0,0
    8020462c:	00000097          	auipc	ra,0x0
    80204630:	e24080e7          	jalr	-476(ra) # 80204450 <argfd>
    return -1;
    80204634:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204636:	04054163          	bltz	a0,80204678 <sys_read+0x5c>
    8020463a:	fe440593          	addi	a1,s0,-28
    8020463e:	4509                	li	a0,2
    80204640:	ffffe097          	auipc	ra,0xffffe
    80204644:	7d2080e7          	jalr	2002(ra) # 80202e12 <argint>
    return -1;
    80204648:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020464a:	02054763          	bltz	a0,80204678 <sys_read+0x5c>
    8020464e:	fd840593          	addi	a1,s0,-40
    80204652:	4505                	li	a0,1
    80204654:	fffff097          	auipc	ra,0xfffff
    80204658:	820080e7          	jalr	-2016(ra) # 80202e74 <argaddr>
    return -1;
    8020465c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020465e:	00054d63          	bltz	a0,80204678 <sys_read+0x5c>
  return fileread(f, p, n);
    80204662:	fe442603          	lw	a2,-28(s0)
    80204666:	fd843583          	ld	a1,-40(s0)
    8020466a:	fe843503          	ld	a0,-24(s0)
    8020466e:	fffff097          	auipc	ra,0xfffff
    80204672:	3ee080e7          	jalr	1006(ra) # 80203a5c <fileread>
    80204676:	87aa                	mv	a5,a0
}
    80204678:	853e                	mv	a0,a5
    8020467a:	70a2                	ld	ra,40(sp)
    8020467c:	7402                	ld	s0,32(sp)
    8020467e:	6145                	addi	sp,sp,48
    80204680:	8082                	ret

0000000080204682 <sys_write>:
{
    80204682:	7179                	addi	sp,sp,-48
    80204684:	f406                	sd	ra,40(sp)
    80204686:	f022                	sd	s0,32(sp)
    80204688:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020468a:	fe840613          	addi	a2,s0,-24
    8020468e:	4581                	li	a1,0
    80204690:	4501                	li	a0,0
    80204692:	00000097          	auipc	ra,0x0
    80204696:	dbe080e7          	jalr	-578(ra) # 80204450 <argfd>
    return -1;
    8020469a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020469c:	04054163          	bltz	a0,802046de <sys_write+0x5c>
    802046a0:	fe440593          	addi	a1,s0,-28
    802046a4:	4509                	li	a0,2
    802046a6:	ffffe097          	auipc	ra,0xffffe
    802046aa:	76c080e7          	jalr	1900(ra) # 80202e12 <argint>
    return -1;
    802046ae:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802046b0:	02054763          	bltz	a0,802046de <sys_write+0x5c>
    802046b4:	fd840593          	addi	a1,s0,-40
    802046b8:	4505                	li	a0,1
    802046ba:	ffffe097          	auipc	ra,0xffffe
    802046be:	7ba080e7          	jalr	1978(ra) # 80202e74 <argaddr>
    return -1;
    802046c2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802046c4:	00054d63          	bltz	a0,802046de <sys_write+0x5c>
  return filewrite(f, p, n);
    802046c8:	fe442603          	lw	a2,-28(s0)
    802046cc:	fd843583          	ld	a1,-40(s0)
    802046d0:	fe843503          	ld	a0,-24(s0)
    802046d4:	fffff097          	auipc	ra,0xfffff
    802046d8:	45a080e7          	jalr	1114(ra) # 80203b2e <filewrite>
    802046dc:	87aa                	mv	a5,a0
}
    802046de:	853e                	mv	a0,a5
    802046e0:	70a2                	ld	ra,40(sp)
    802046e2:	7402                	ld	s0,32(sp)
    802046e4:	6145                	addi	sp,sp,48
    802046e6:	8082                	ret

00000000802046e8 <sys_close>:
{
    802046e8:	1101                	addi	sp,sp,-32
    802046ea:	ec06                	sd	ra,24(sp)
    802046ec:	e822                	sd	s0,16(sp)
    802046ee:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    802046f0:	fe040613          	addi	a2,s0,-32
    802046f4:	fec40593          	addi	a1,s0,-20
    802046f8:	4501                	li	a0,0
    802046fa:	00000097          	auipc	ra,0x0
    802046fe:	d56080e7          	jalr	-682(ra) # 80204450 <argfd>
    return -1;
    80204702:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80204704:	02054463          	bltz	a0,8020472c <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80204708:	ffffd097          	auipc	ra,0xffffd
    8020470c:	386080e7          	jalr	902(ra) # 80201a8e <myproc>
    80204710:	fec42783          	lw	a5,-20(s0)
    80204714:	07e9                	addi	a5,a5,26
    80204716:	078e                	slli	a5,a5,0x3
    80204718:	953e                	add	a0,a0,a5
    8020471a:	00053423          	sd	zero,8(a0)
  fileclose(f);
    8020471e:	fe043503          	ld	a0,-32(s0)
    80204722:	fffff097          	auipc	ra,0xfffff
    80204726:	206080e7          	jalr	518(ra) # 80203928 <fileclose>
  return 0;
    8020472a:	4781                	li	a5,0
}
    8020472c:	853e                	mv	a0,a5
    8020472e:	60e2                	ld	ra,24(sp)
    80204730:	6442                	ld	s0,16(sp)
    80204732:	6105                	addi	sp,sp,32
    80204734:	8082                	ret

0000000080204736 <sys_fstat>:
{
    80204736:	1101                	addi	sp,sp,-32
    80204738:	ec06                	sd	ra,24(sp)
    8020473a:	e822                	sd	s0,16(sp)
    8020473c:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020473e:	fe840613          	addi	a2,s0,-24
    80204742:	4581                	li	a1,0
    80204744:	4501                	li	a0,0
    80204746:	00000097          	auipc	ra,0x0
    8020474a:	d0a080e7          	jalr	-758(ra) # 80204450 <argfd>
    return -1;
    8020474e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204750:	02054563          	bltz	a0,8020477a <sys_fstat+0x44>
    80204754:	fe040593          	addi	a1,s0,-32
    80204758:	4505                	li	a0,1
    8020475a:	ffffe097          	auipc	ra,0xffffe
    8020475e:	71a080e7          	jalr	1818(ra) # 80202e74 <argaddr>
    return -1;
    80204762:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204764:	00054b63          	bltz	a0,8020477a <sys_fstat+0x44>
  return filestat(f, st);
    80204768:	fe043583          	ld	a1,-32(s0)
    8020476c:	fe843503          	ld	a0,-24(s0)
    80204770:	fffff097          	auipc	ra,0xfffff
    80204774:	288080e7          	jalr	648(ra) # 802039f8 <filestat>
    80204778:	87aa                	mv	a5,a0
}
    8020477a:	853e                	mv	a0,a5
    8020477c:	60e2                	ld	ra,24(sp)
    8020477e:	6442                	ld	s0,16(sp)
    80204780:	6105                	addi	sp,sp,32
    80204782:	8082                	ret

0000000080204784 <sys_open>:

uint64
sys_open(void)
{
    80204784:	7129                	addi	sp,sp,-320
    80204786:	fe06                	sd	ra,312(sp)
    80204788:	fa22                	sd	s0,304(sp)
    8020478a:	0280                	addi	s0,sp,320
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    8020478c:	10400613          	li	a2,260
    80204790:	ec840593          	addi	a1,s0,-312
    80204794:	4501                	li	a0,0
    80204796:	ffffe097          	auipc	ra,0xffffe
    8020479a:	700080e7          	jalr	1792(ra) # 80202e96 <argstr>
    8020479e:	87aa                	mv	a5,a0
    return -1;
    802047a0:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802047a2:	0a07c463          	bltz	a5,8020484a <sys_open+0xc6>
    802047a6:	ec440593          	addi	a1,s0,-316
    802047aa:	4505                	li	a0,1
    802047ac:	ffffe097          	auipc	ra,0xffffe
    802047b0:	666080e7          	jalr	1638(ra) # 80202e12 <argint>
    802047b4:	10054963          	bltz	a0,802048c6 <sys_open+0x142>
    802047b8:	f24a                	sd	s2,288(sp)

  if(omode & O_CREATE){
    802047ba:	ec442603          	lw	a2,-316(s0)
    802047be:	20067793          	andi	a5,a2,512
    802047c2:	cbc1                	beqz	a5,80204852 <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802047c4:	4589                	li	a1,2
    802047c6:	ec840513          	addi	a0,s0,-312
    802047ca:	00000097          	auipc	ra,0x0
    802047ce:	d30080e7          	jalr	-720(ra) # 802044fa <create>
    802047d2:	892a                	mv	s2,a0
    if(ep == NULL){
    802047d4:	c97d                	beqz	a0,802048ca <sys_open+0x146>
    802047d6:	ee4e                	sd	s3,280(sp)
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    802047d8:	fffff097          	auipc	ra,0xfffff
    802047dc:	094080e7          	jalr	148(ra) # 8020386c <filealloc>
    802047e0:	89aa                	mv	s3,a0
    802047e2:	cd55                	beqz	a0,8020489e <sys_open+0x11a>
    802047e4:	f626                	sd	s1,296(sp)
    802047e6:	00000097          	auipc	ra,0x0
    802047ea:	cd2080e7          	jalr	-814(ra) # 802044b8 <fdalloc>
    802047ee:	84aa                	mv	s1,a0
    802047f0:	0a054163          	bltz	a0,80204892 <sys_open+0x10e>
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    802047f4:	10094783          	lbu	a5,256(s2)
    802047f8:	8bc1                	andi	a5,a5,16
    802047fa:	e791                	bnez	a5,80204806 <sys_open+0x82>
    802047fc:	ec442783          	lw	a5,-316(s0)
    80204800:	4007f793          	andi	a5,a5,1024
    80204804:	ebdd                	bnez	a5,802048ba <sys_open+0x136>
    etrunc(ep);
  }

  f->type = FD_ENTRY;
    80204806:	4789                	li	a5,2
    80204808:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    8020480c:	ec442783          	lw	a5,-316(s0)
    80204810:	0047f693          	andi	a3,a5,4
    80204814:	4701                	li	a4,0
    80204816:	c299                	beqz	a3,8020481c <sys_open+0x98>
    80204818:	10892703          	lw	a4,264(s2)
    8020481c:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    80204820:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    80204824:	0017c713          	xori	a4,a5,1
    80204828:	8b05                	andi	a4,a4,1
    8020482a:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8020482e:	8b8d                	andi	a5,a5,3
    80204830:	00f037b3          	snez	a5,a5
    80204834:	00f984a3          	sb	a5,9(s3)

  eunlock(ep);
    80204838:	854a                	mv	a0,s2
    8020483a:	00002097          	auipc	ra,0x2
    8020483e:	c1c080e7          	jalr	-996(ra) # 80206456 <eunlock>

  return fd;
    80204842:	8526                	mv	a0,s1
    80204844:	74b2                	ld	s1,296(sp)
    80204846:	7912                	ld	s2,288(sp)
    80204848:	69f2                	ld	s3,280(sp)
}
    8020484a:	70f2                	ld	ra,312(sp)
    8020484c:	7452                	ld	s0,304(sp)
    8020484e:	6131                	addi	sp,sp,320
    80204850:	8082                	ret
    if((ep = ename(path)) == NULL){
    80204852:	ec840513          	addi	a0,s0,-312
    80204856:	00002097          	auipc	ra,0x2
    8020485a:	40a080e7          	jalr	1034(ra) # 80206c60 <ename>
    8020485e:	892a                	mv	s2,a0
    80204860:	c925                	beqz	a0,802048d0 <sys_open+0x14c>
    elock(ep);
    80204862:	00002097          	auipc	ra,0x2
    80204866:	bbe080e7          	jalr	-1090(ra) # 80206420 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    8020486a:	10094783          	lbu	a5,256(s2)
    8020486e:	8bc1                	andi	a5,a5,16
    80204870:	d3bd                	beqz	a5,802047d6 <sys_open+0x52>
    80204872:	ec442783          	lw	a5,-316(s0)
    80204876:	d3a5                	beqz	a5,802047d6 <sys_open+0x52>
      eunlock(ep);
    80204878:	854a                	mv	a0,s2
    8020487a:	00002097          	auipc	ra,0x2
    8020487e:	bdc080e7          	jalr	-1060(ra) # 80206456 <eunlock>
      eput(ep);
    80204882:	854a                	mv	a0,s2
    80204884:	00002097          	auipc	ra,0x2
    80204888:	c20080e7          	jalr	-992(ra) # 802064a4 <eput>
      return -1;
    8020488c:	557d                	li	a0,-1
    8020488e:	7912                	ld	s2,288(sp)
    80204890:	bf6d                	j	8020484a <sys_open+0xc6>
      fileclose(f);
    80204892:	854e                	mv	a0,s3
    80204894:	fffff097          	auipc	ra,0xfffff
    80204898:	094080e7          	jalr	148(ra) # 80203928 <fileclose>
    8020489c:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    8020489e:	854a                	mv	a0,s2
    802048a0:	00002097          	auipc	ra,0x2
    802048a4:	bb6080e7          	jalr	-1098(ra) # 80206456 <eunlock>
    eput(ep);
    802048a8:	854a                	mv	a0,s2
    802048aa:	00002097          	auipc	ra,0x2
    802048ae:	bfa080e7          	jalr	-1030(ra) # 802064a4 <eput>
    return -1;
    802048b2:	557d                	li	a0,-1
    802048b4:	7912                	ld	s2,288(sp)
    802048b6:	69f2                	ld	s3,280(sp)
    802048b8:	bf49                	j	8020484a <sys_open+0xc6>
    etrunc(ep);
    802048ba:	854a                	mv	a0,s2
    802048bc:	00002097          	auipc	ra,0x2
    802048c0:	afa080e7          	jalr	-1286(ra) # 802063b6 <etrunc>
    802048c4:	b789                	j	80204806 <sys_open+0x82>
    return -1;
    802048c6:	557d                	li	a0,-1
    802048c8:	b749                	j	8020484a <sys_open+0xc6>
      return -1;
    802048ca:	557d                	li	a0,-1
    802048cc:	7912                	ld	s2,288(sp)
    802048ce:	bfb5                	j	8020484a <sys_open+0xc6>
      return -1;
    802048d0:	557d                	li	a0,-1
    802048d2:	7912                	ld	s2,288(sp)
    802048d4:	bf9d                	j	8020484a <sys_open+0xc6>

00000000802048d6 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    802048d6:	7169                	addi	sp,sp,-304
    802048d8:	f606                	sd	ra,296(sp)
    802048da:	f222                	sd	s0,288(sp)
    802048dc:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802048de:	10400613          	li	a2,260
    802048e2:	ed840593          	addi	a1,s0,-296
    802048e6:	4501                	li	a0,0
    802048e8:	ffffe097          	auipc	ra,0xffffe
    802048ec:	5ae080e7          	jalr	1454(ra) # 80202e96 <argstr>
    return -1;
    802048f0:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802048f2:	02054863          	bltz	a0,80204922 <sys_mkdir+0x4c>
    802048f6:	ee26                	sd	s1,280(sp)
    802048f8:	4601                	li	a2,0
    802048fa:	4585                	li	a1,1
    802048fc:	ed840513          	addi	a0,s0,-296
    80204900:	00000097          	auipc	ra,0x0
    80204904:	bfa080e7          	jalr	-1030(ra) # 802044fa <create>
    80204908:	84aa                	mv	s1,a0
    8020490a:	c10d                	beqz	a0,8020492c <sys_mkdir+0x56>
  }
  eunlock(ep);
    8020490c:	00002097          	auipc	ra,0x2
    80204910:	b4a080e7          	jalr	-1206(ra) # 80206456 <eunlock>
  eput(ep);
    80204914:	8526                	mv	a0,s1
    80204916:	00002097          	auipc	ra,0x2
    8020491a:	b8e080e7          	jalr	-1138(ra) # 802064a4 <eput>
  return 0;
    8020491e:	4781                	li	a5,0
    80204920:	64f2                	ld	s1,280(sp)
}
    80204922:	853e                	mv	a0,a5
    80204924:	70b2                	ld	ra,296(sp)
    80204926:	7412                	ld	s0,288(sp)
    80204928:	6155                	addi	sp,sp,304
    8020492a:	8082                	ret
    return -1;
    8020492c:	57fd                	li	a5,-1
    8020492e:	64f2                	ld	s1,280(sp)
    80204930:	bfcd                	j	80204922 <sys_mkdir+0x4c>

0000000080204932 <sys_chdir>:

uint64
sys_chdir(void)
{
    80204932:	7169                	addi	sp,sp,-304
    80204934:	f606                	sd	ra,296(sp)
    80204936:	f222                	sd	s0,288(sp)
    80204938:	ea4a                	sd	s2,272(sp)
    8020493a:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
    8020493c:	ffffd097          	auipc	ra,0xffffd
    80204940:	152080e7          	jalr	338(ra) # 80201a8e <myproc>
    80204944:	892a                	mv	s2,a0
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204946:	10400613          	li	a2,260
    8020494a:	ed840593          	addi	a1,s0,-296
    8020494e:	4501                	li	a0,0
    80204950:	ffffe097          	auipc	ra,0xffffe
    80204954:	546080e7          	jalr	1350(ra) # 80202e96 <argstr>
    return -1;
    80204958:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    8020495a:	04054263          	bltz	a0,8020499e <sys_chdir+0x6c>
    8020495e:	ee26                	sd	s1,280(sp)
    80204960:	ed840513          	addi	a0,s0,-296
    80204964:	00002097          	auipc	ra,0x2
    80204968:	2fc080e7          	jalr	764(ra) # 80206c60 <ename>
    8020496c:	84aa                	mv	s1,a0
    8020496e:	c939                	beqz	a0,802049c4 <sys_chdir+0x92>
  }
  elock(ep);
    80204970:	00002097          	auipc	ra,0x2
    80204974:	ab0080e7          	jalr	-1360(ra) # 80206420 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80204978:	1004c783          	lbu	a5,256(s1)
    8020497c:	8bc1                	andi	a5,a5,16
    8020497e:	c795                	beqz	a5,802049aa <sys_chdir+0x78>
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
    80204980:	8526                	mv	a0,s1
    80204982:	00002097          	auipc	ra,0x2
    80204986:	ad4080e7          	jalr	-1324(ra) # 80206456 <eunlock>
  eput(p->cwd);
    8020498a:	15893503          	ld	a0,344(s2)
    8020498e:	00002097          	auipc	ra,0x2
    80204992:	b16080e7          	jalr	-1258(ra) # 802064a4 <eput>
  p->cwd = ep;
    80204996:	14993c23          	sd	s1,344(s2)
  return 0;
    8020499a:	4781                	li	a5,0
    8020499c:	64f2                	ld	s1,280(sp)
}
    8020499e:	853e                	mv	a0,a5
    802049a0:	70b2                	ld	ra,296(sp)
    802049a2:	7412                	ld	s0,288(sp)
    802049a4:	6952                	ld	s2,272(sp)
    802049a6:	6155                	addi	sp,sp,304
    802049a8:	8082                	ret
    eunlock(ep);
    802049aa:	8526                	mv	a0,s1
    802049ac:	00002097          	auipc	ra,0x2
    802049b0:	aaa080e7          	jalr	-1366(ra) # 80206456 <eunlock>
    eput(ep);
    802049b4:	8526                	mv	a0,s1
    802049b6:	00002097          	auipc	ra,0x2
    802049ba:	aee080e7          	jalr	-1298(ra) # 802064a4 <eput>
    return -1;
    802049be:	57fd                	li	a5,-1
    802049c0:	64f2                	ld	s1,280(sp)
    802049c2:	bff1                	j	8020499e <sys_chdir+0x6c>
    return -1;
    802049c4:	57fd                	li	a5,-1
    802049c6:	64f2                	ld	s1,280(sp)
    802049c8:	bfd9                	j	8020499e <sys_chdir+0x6c>

00000000802049ca <sys_pipe>:

uint64
sys_pipe(void)
{
    802049ca:	7139                	addi	sp,sp,-64
    802049cc:	fc06                	sd	ra,56(sp)
    802049ce:	f822                	sd	s0,48(sp)
    802049d0:	f426                	sd	s1,40(sp)
    802049d2:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    802049d4:	ffffd097          	auipc	ra,0xffffd
    802049d8:	0ba080e7          	jalr	186(ra) # 80201a8e <myproc>
    802049dc:	84aa                	mv	s1,a0

  if(argaddr(0, &fdarray) < 0)
    802049de:	fd840593          	addi	a1,s0,-40
    802049e2:	4501                	li	a0,0
    802049e4:	ffffe097          	auipc	ra,0xffffe
    802049e8:	490080e7          	jalr	1168(ra) # 80202e74 <argaddr>
    return -1;
    802049ec:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    802049ee:	0c054e63          	bltz	a0,80204aca <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    802049f2:	fc840593          	addi	a1,s0,-56
    802049f6:	fd040513          	addi	a0,s0,-48
    802049fa:	fffff097          	auipc	ra,0xfffff
    802049fe:	2de080e7          	jalr	734(ra) # 80203cd8 <pipealloc>
    return -1;
    80204a02:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80204a04:	0c054363          	bltz	a0,80204aca <sys_pipe+0x100>
  fd0 = -1;
    80204a08:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80204a0c:	fd043503          	ld	a0,-48(s0)
    80204a10:	00000097          	auipc	ra,0x0
    80204a14:	aa8080e7          	jalr	-1368(ra) # 802044b8 <fdalloc>
    80204a18:	fca42223          	sw	a0,-60(s0)
    80204a1c:	08054a63          	bltz	a0,80204ab0 <sys_pipe+0xe6>
    80204a20:	fc843503          	ld	a0,-56(s0)
    80204a24:	00000097          	auipc	ra,0x0
    80204a28:	a94080e7          	jalr	-1388(ra) # 802044b8 <fdalloc>
    80204a2c:	fca42023          	sw	a0,-64(s0)
    80204a30:	06054763          	bltz	a0,80204a9e <sys_pipe+0xd4>
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204a34:	4611                	li	a2,4
    80204a36:	fc440593          	addi	a1,s0,-60
    80204a3a:	fd843503          	ld	a0,-40(s0)
    80204a3e:	ffffd097          	auipc	ra,0xffffd
    80204a42:	97a080e7          	jalr	-1670(ra) # 802013b8 <copyout2>
    80204a46:	00054f63          	bltz	a0,80204a64 <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80204a4a:	4611                	li	a2,4
    80204a4c:	fc040593          	addi	a1,s0,-64
    80204a50:	fd843503          	ld	a0,-40(s0)
    80204a54:	0511                	addi	a0,a0,4
    80204a56:	ffffd097          	auipc	ra,0xffffd
    80204a5a:	962080e7          	jalr	-1694(ra) # 802013b8 <copyout2>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80204a5e:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204a60:	06055563          	bgez	a0,80204aca <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80204a64:	fc442783          	lw	a5,-60(s0)
    80204a68:	07e9                	addi	a5,a5,26
    80204a6a:	078e                	slli	a5,a5,0x3
    80204a6c:	97a6                	add	a5,a5,s1
    80204a6e:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80204a72:	fc042783          	lw	a5,-64(s0)
    80204a76:	07e9                	addi	a5,a5,26
    80204a78:	078e                	slli	a5,a5,0x3
    80204a7a:	00f48533          	add	a0,s1,a5
    80204a7e:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80204a82:	fd043503          	ld	a0,-48(s0)
    80204a86:	fffff097          	auipc	ra,0xfffff
    80204a8a:	ea2080e7          	jalr	-350(ra) # 80203928 <fileclose>
    fileclose(wf);
    80204a8e:	fc843503          	ld	a0,-56(s0)
    80204a92:	fffff097          	auipc	ra,0xfffff
    80204a96:	e96080e7          	jalr	-362(ra) # 80203928 <fileclose>
    return -1;
    80204a9a:	57fd                	li	a5,-1
    80204a9c:	a03d                	j	80204aca <sys_pipe+0x100>
    if(fd0 >= 0)
    80204a9e:	fc442783          	lw	a5,-60(s0)
    80204aa2:	0007c763          	bltz	a5,80204ab0 <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80204aa6:	07e9                	addi	a5,a5,26
    80204aa8:	078e                	slli	a5,a5,0x3
    80204aaa:	97a6                	add	a5,a5,s1
    80204aac:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80204ab0:	fd043503          	ld	a0,-48(s0)
    80204ab4:	fffff097          	auipc	ra,0xfffff
    80204ab8:	e74080e7          	jalr	-396(ra) # 80203928 <fileclose>
    fileclose(wf);
    80204abc:	fc843503          	ld	a0,-56(s0)
    80204ac0:	fffff097          	auipc	ra,0xfffff
    80204ac4:	e68080e7          	jalr	-408(ra) # 80203928 <fileclose>
    return -1;
    80204ac8:	57fd                	li	a5,-1
}
    80204aca:	853e                	mv	a0,a5
    80204acc:	70e2                	ld	ra,56(sp)
    80204ace:	7442                	ld	s0,48(sp)
    80204ad0:	74a2                	ld	s1,40(sp)
    80204ad2:	6121                	addi	sp,sp,64
    80204ad4:	8082                	ret

0000000080204ad6 <sys_dev>:

// To open console device.
uint64
sys_dev(void)
{
    80204ad6:	7179                	addi	sp,sp,-48
    80204ad8:	f406                	sd	ra,40(sp)
    80204ada:	f022                	sd	s0,32(sp)
    80204adc:	1800                	addi	s0,sp,48
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80204ade:	fdc40593          	addi	a1,s0,-36
    80204ae2:	4501                	li	a0,0
    80204ae4:	ffffe097          	auipc	ra,0xffffe
    80204ae8:	32e080e7          	jalr	814(ra) # 80202e12 <argint>
    80204aec:	0a054563          	bltz	a0,80204b96 <sys_dev+0xc0>
    80204af0:	fd840593          	addi	a1,s0,-40
    80204af4:	4505                	li	a0,1
    80204af6:	ffffe097          	auipc	ra,0xffffe
    80204afa:	31c080e7          	jalr	796(ra) # 80202e12 <argint>
    80204afe:	0a054163          	bltz	a0,80204ba0 <sys_dev+0xca>
    80204b02:	fd440593          	addi	a1,s0,-44
    80204b06:	4509                	li	a0,2
    80204b08:	ffffe097          	auipc	ra,0xffffe
    80204b0c:	30a080e7          	jalr	778(ra) # 80202e12 <argint>
    80204b10:	08054a63          	bltz	a0,80204ba4 <sys_dev+0xce>
    return -1;
  }

  if(omode & O_CREATE){
    80204b14:	fdc42783          	lw	a5,-36(s0)
    80204b18:	2007f793          	andi	a5,a5,512
    80204b1c:	efa1                	bnez	a5,80204b74 <sys_dev+0x9e>
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    80204b1e:	fd842703          	lw	a4,-40(s0)
    80204b22:	47a5                	li	a5,9
    return -1;
    80204b24:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80204b26:	06e7e963          	bltu	a5,a4,80204b98 <sys_dev+0xc2>
    80204b2a:	ec26                	sd	s1,24(sp)

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204b2c:	fffff097          	auipc	ra,0xfffff
    80204b30:	d40080e7          	jalr	-704(ra) # 8020386c <filealloc>
    80204b34:	84aa                	mv	s1,a0
    80204b36:	c92d                	beqz	a0,80204ba8 <sys_dev+0xd2>
    80204b38:	00000097          	auipc	ra,0x0
    80204b3c:	980080e7          	jalr	-1664(ra) # 802044b8 <fdalloc>
    80204b40:	04054363          	bltz	a0,80204b86 <sys_dev+0xb0>
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
    80204b44:	478d                	li	a5,3
    80204b46:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80204b48:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80204b4c:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80204b50:	fd842783          	lw	a5,-40(s0)
    80204b54:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80204b58:	fdc42783          	lw	a5,-36(s0)
    80204b5c:	0017c713          	xori	a4,a5,1
    80204b60:	8b05                	andi	a4,a4,1
    80204b62:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204b66:	8b8d                	andi	a5,a5,3
    80204b68:	00f037b3          	snez	a5,a5
    80204b6c:	00f484a3          	sb	a5,9(s1)

  return fd;
    80204b70:	64e2                	ld	s1,24(sp)
    80204b72:	a01d                	j	80204b98 <sys_dev+0xc2>
    80204b74:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80204b76:	00005517          	auipc	a0,0x5
    80204b7a:	fd250513          	addi	a0,a0,-46 # 80209b48 <etext+0xb48>
    80204b7e:	ffffb097          	auipc	ra,0xffffb
    80204b82:	5c6080e7          	jalr	1478(ra) # 80200144 <panic>
      fileclose(f);
    80204b86:	8526                	mv	a0,s1
    80204b88:	fffff097          	auipc	ra,0xfffff
    80204b8c:	da0080e7          	jalr	-608(ra) # 80203928 <fileclose>
    return -1;
    80204b90:	557d                	li	a0,-1
    80204b92:	64e2                	ld	s1,24(sp)
    80204b94:	a011                	j	80204b98 <sys_dev+0xc2>
    return -1;
    80204b96:	557d                	li	a0,-1
}
    80204b98:	70a2                	ld	ra,40(sp)
    80204b9a:	7402                	ld	s0,32(sp)
    80204b9c:	6145                	addi	sp,sp,48
    80204b9e:	8082                	ret
    return -1;
    80204ba0:	557d                	li	a0,-1
    80204ba2:	bfdd                	j	80204b98 <sys_dev+0xc2>
    80204ba4:	557d                	li	a0,-1
    80204ba6:	bfcd                	j	80204b98 <sys_dev+0xc2>
    return -1;
    80204ba8:	557d                	li	a0,-1
    80204baa:	64e2                	ld	s1,24(sp)
    80204bac:	b7f5                	j	80204b98 <sys_dev+0xc2>

0000000080204bae <sys_readdir>:

// To support ls command
uint64
sys_readdir(void)
{
    80204bae:	1101                	addi	sp,sp,-32
    80204bb0:	ec06                	sd	ra,24(sp)
    80204bb2:	e822                	sd	s0,16(sp)
    80204bb4:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204bb6:	fe840613          	addi	a2,s0,-24
    80204bba:	4581                	li	a1,0
    80204bbc:	4501                	li	a0,0
    80204bbe:	00000097          	auipc	ra,0x0
    80204bc2:	892080e7          	jalr	-1902(ra) # 80204450 <argfd>
    return -1;
    80204bc6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204bc8:	02054563          	bltz	a0,80204bf2 <sys_readdir+0x44>
    80204bcc:	fe040593          	addi	a1,s0,-32
    80204bd0:	4505                	li	a0,1
    80204bd2:	ffffe097          	auipc	ra,0xffffe
    80204bd6:	2a2080e7          	jalr	674(ra) # 80202e74 <argaddr>
    return -1;
    80204bda:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204bdc:	00054b63          	bltz	a0,80204bf2 <sys_readdir+0x44>
  return dirnext(f, p);
    80204be0:	fe043583          	ld	a1,-32(s0)
    80204be4:	fe843503          	ld	a0,-24(s0)
    80204be8:	fffff097          	auipc	ra,0xfffff
    80204bec:	026080e7          	jalr	38(ra) # 80203c0e <dirnext>
    80204bf0:	87aa                	mv	a5,a0
}
    80204bf2:	853e                	mv	a0,a5
    80204bf4:	60e2                	ld	ra,24(sp)
    80204bf6:	6442                	ld	s0,16(sp)
    80204bf8:	6105                	addi	sp,sp,32
    80204bfa:	8082                	ret

0000000080204bfc <sys_getcwd>:

// get absolute cwd string
uint64
sys_getcwd(void)
{
    80204bfc:	da010113          	addi	sp,sp,-608
    80204c00:	24113c23          	sd	ra,600(sp)
    80204c04:	24813823          	sd	s0,592(sp)
    80204c08:	1480                	addi	s0,sp,608
  uint64 addr;
  int size;
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c0a:	fb840593          	addi	a1,s0,-72
    80204c0e:	4501                	li	a0,0
    80204c10:	ffffe097          	auipc	ra,0xffffe
    80204c14:	264080e7          	jalr	612(ra) # 80202e74 <argaddr>
    return 0; // getcwd 失败时返回 NULL (0)
    80204c18:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c1a:	0c054063          	bltz	a0,80204cda <sys_getcwd+0xde>
    80204c1e:	fb440593          	addi	a1,s0,-76
    80204c22:	4505                	li	a0,1
    80204c24:	ffffe097          	auipc	ra,0xffffe
    80204c28:	1ee080e7          	jalr	494(ra) # 80202e12 <argint>
    return 0; // getcwd 失败时返回 NULL (0)
    80204c2c:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c2e:	0a054663          	bltz	a0,80204cda <sys_getcwd+0xde>
    80204c32:	24913423          	sd	s1,584(sp)
    80204c36:	25213023          	sd	s2,576(sp)

  char buf[MAXPATH];

  struct dirent *de = myproc()->cwd;
    80204c3a:	ffffd097          	auipc	ra,0xffffd
    80204c3e:	e54080e7          	jalr	-428(ra) # 80201a8e <myproc>
    80204c42:	15853483          	ld	s1,344(a0)
  char path[FAT32_MAX_PATH];
  char *s;
  int len;

  if (de->parent == NULL) {
    80204c46:	1204b783          	ld	a5,288(s1)
    80204c4a:	cfb1                	beqz	a5,80204ca6 <sys_getcwd+0xaa>
    80204c4c:	23313c23          	sd	s3,568(sp)
    80204c50:	23413823          	sd	s4,560(sp)
    80204c54:	23513423          	sd	s5,552(sp)
    s = "/";
  } else {
    s = path + FAT32_MAX_PATH - 1;
    *s = '\0';
    80204c58:	ea0405a3          	sb	zero,-341(s0)
    s = path + FAT32_MAX_PATH - 1;
    80204c5c:	eab40993          	addi	s3,s0,-341
    while (de->parent) {
      len = strlen(de->filename);
      s -= len;
      if (s <= path)          // can't reach root "/"
    80204c60:	da840a13          	addi	s4,s0,-600
        return -1;
      strncpy(s, de->filename, len);
      *--s = '/';
    80204c64:	02f00a93          	li	s5,47
      len = strlen(de->filename);
    80204c68:	8526                	mv	a0,s1
    80204c6a:	ffffc097          	auipc	ra,0xffffc
    80204c6e:	c9c080e7          	jalr	-868(ra) # 80200906 <strlen>
    80204c72:	862a                	mv	a2,a0
      s -= len;
    80204c74:	40a98933          	sub	s2,s3,a0
      if (s <= path)          // can't reach root "/"
    80204c78:	072a7963          	bgeu	s4,s2,80204cea <sys_getcwd+0xee>
      strncpy(s, de->filename, len);
    80204c7c:	85a6                	mv	a1,s1
    80204c7e:	854a                	mv	a0,s2
    80204c80:	ffffc097          	auipc	ra,0xffffc
    80204c84:	c18080e7          	jalr	-1000(ra) # 80200898 <strncpy>
      *--s = '/';
    80204c88:	fff90993          	addi	s3,s2,-1
    80204c8c:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80204c90:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80204c94:	1204b783          	ld	a5,288(s1)
    80204c98:	fbe1                	bnez	a5,80204c68 <sys_getcwd+0x6c>
    80204c9a:	23813983          	ld	s3,568(sp)
    80204c9e:	23013a03          	ld	s4,560(sp)
    80204ca2:	22813a83          	ld	s5,552(sp)
    }
  }

  if (copyout2(addr, buf, strlen(buf) + 1) < 0) {
    80204ca6:	fb843903          	ld	s2,-72(s0)
    80204caa:	eb040493          	addi	s1,s0,-336
    80204cae:	8526                	mv	a0,s1
    80204cb0:	ffffc097          	auipc	ra,0xffffc
    80204cb4:	c56080e7          	jalr	-938(ra) # 80200906 <strlen>
    80204cb8:	0015061b          	addiw	a2,a0,1
    80204cbc:	85a6                	mv	a1,s1
    80204cbe:	854a                	mv	a0,s2
    80204cc0:	ffffc097          	auipc	ra,0xffffc
    80204cc4:	6f8080e7          	jalr	1784(ra) # 802013b8 <copyout2>
    return 0;
    80204cc8:	4781                	li	a5,0
  if (copyout2(addr, buf, strlen(buf) + 1) < 0) {
    80204cca:	02054c63          	bltz	a0,80204d02 <sys_getcwd+0x106>
  }
  return addr; // 重点：返回入参的地址，而不是长度
    80204cce:	fb843783          	ld	a5,-72(s0)
    80204cd2:	24813483          	ld	s1,584(sp)
    80204cd6:	24013903          	ld	s2,576(sp)
}
    80204cda:	853e                	mv	a0,a5
    80204cdc:	25813083          	ld	ra,600(sp)
    80204ce0:	25013403          	ld	s0,592(sp)
    80204ce4:	26010113          	addi	sp,sp,608
    80204ce8:	8082                	ret
        return -1;
    80204cea:	57fd                	li	a5,-1
    80204cec:	24813483          	ld	s1,584(sp)
    80204cf0:	24013903          	ld	s2,576(sp)
    80204cf4:	23813983          	ld	s3,568(sp)
    80204cf8:	23013a03          	ld	s4,560(sp)
    80204cfc:	22813a83          	ld	s5,552(sp)
    80204d00:	bfe9                	j	80204cda <sys_getcwd+0xde>
    80204d02:	24813483          	ld	s1,584(sp)
    80204d06:	24013903          	ld	s2,576(sp)
    80204d0a:	bfc1                	j	80204cda <sys_getcwd+0xde>

0000000080204d0c <sys_remove>:
  return ret == -1;
}

uint64
sys_remove(void)
{
    80204d0c:	d6010113          	addi	sp,sp,-672
    80204d10:	28113c23          	sd	ra,664(sp)
    80204d14:	28813823          	sd	s0,656(sp)
    80204d18:	1500                	addi	s0,sp,672
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80204d1a:	10400613          	li	a2,260
    80204d1e:	ed840593          	addi	a1,s0,-296
    80204d22:	4501                	li	a0,0
    80204d24:	ffffe097          	auipc	ra,0xffffe
    80204d28:	172080e7          	jalr	370(ra) # 80202e96 <argstr>
    80204d2c:	10a05863          	blez	a0,80204e3c <sys_remove+0x130>
    return -1;

  char *s = path + len - 1;
    80204d30:	157d                	addi	a0,a0,-1
    80204d32:	ed840713          	addi	a4,s0,-296
    80204d36:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80204d3a:	02f00693          	li	a3,47
    80204d3e:	863a                	mv	a2,a4
    80204d40:	0ae7e063          	bltu	a5,a4,80204de0 <sys_remove+0xd4>
    80204d44:	0007c703          	lbu	a4,0(a5)
    80204d48:	08d71f63          	bne	a4,a3,80204de6 <sys_remove+0xda>
    s--;
    80204d4c:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80204d4e:	fec7fbe3          	bgeu	a5,a2,80204d44 <sys_remove+0x38>
    80204d52:	28913423          	sd	s1,648(sp)
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    80204d56:	ed840513          	addi	a0,s0,-296
    80204d5a:	00002097          	auipc	ra,0x2
    80204d5e:	f06080e7          	jalr	-250(ra) # 80206c60 <ename>
    80204d62:	84aa                	mv	s1,a0
    80204d64:	c175                	beqz	a0,80204e48 <sys_remove+0x13c>
    return -1;
  }
  elock(ep);
    80204d66:	00001097          	auipc	ra,0x1
    80204d6a:	6ba080e7          	jalr	1722(ra) # 80206420 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204d6e:	1004c783          	lbu	a5,256(s1)
    80204d72:	8bc1                	andi	a5,a5,16
    80204d74:	c38d                	beqz	a5,80204d96 <sys_remove+0x8a>
  ep.valid = 0;
    80204d76:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204d7a:	d6c40693          	addi	a3,s0,-660
    80204d7e:	04000613          	li	a2,64
    80204d82:	d7040593          	addi	a1,s0,-656
    80204d86:	8526                	mv	a0,s1
    80204d88:	00002097          	auipc	ra,0x2
    80204d8c:	8a0080e7          	jalr	-1888(ra) # 80206628 <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204d90:	57fd                	li	a5,-1
    80204d92:	08f51763          	bne	a0,a5,80204e20 <sys_remove+0x114>
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
    80204d96:	1204b503          	ld	a0,288(s1)
    80204d9a:	00001097          	auipc	ra,0x1
    80204d9e:	686080e7          	jalr	1670(ra) # 80206420 <elock>
  eremove(ep);
    80204da2:	8526                	mv	a0,s1
    80204da4:	00001097          	auipc	ra,0x1
    80204da8:	548080e7          	jalr	1352(ra) # 802062ec <eremove>
  eunlock(ep->parent);
    80204dac:	1204b503          	ld	a0,288(s1)
    80204db0:	00001097          	auipc	ra,0x1
    80204db4:	6a6080e7          	jalr	1702(ra) # 80206456 <eunlock>
  eunlock(ep);
    80204db8:	8526                	mv	a0,s1
    80204dba:	00001097          	auipc	ra,0x1
    80204dbe:	69c080e7          	jalr	1692(ra) # 80206456 <eunlock>
  eput(ep);
    80204dc2:	8526                	mv	a0,s1
    80204dc4:	00001097          	auipc	ra,0x1
    80204dc8:	6e0080e7          	jalr	1760(ra) # 802064a4 <eput>

  return 0;
    80204dcc:	4501                	li	a0,0
    80204dce:	28813483          	ld	s1,648(sp)
}
    80204dd2:	29813083          	ld	ra,664(sp)
    80204dd6:	29013403          	ld	s0,656(sp)
    80204dda:	2a010113          	addi	sp,sp,672
    80204dde:	8082                	ret
    80204de0:	28913423          	sd	s1,648(sp)
    80204de4:	bf8d                	j	80204d56 <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80204de6:	ed840713          	addi	a4,s0,-296
    80204dea:	02e7e863          	bltu	a5,a4,80204e1a <sys_remove+0x10e>
    80204dee:	0007c683          	lbu	a3,0(a5)
    80204df2:	02e00713          	li	a4,46
    80204df6:	00e68563          	beq	a3,a4,80204e00 <sys_remove+0xf4>
    80204dfa:	28913423          	sd	s1,648(sp)
    80204dfe:	bfa1                	j	80204d56 <sys_remove+0x4a>
    80204e00:	ed840713          	addi	a4,s0,-296
    80204e04:	02e78e63          	beq	a5,a4,80204e40 <sys_remove+0x134>
    80204e08:	fff7c703          	lbu	a4,-1(a5)
    80204e0c:	02f00793          	li	a5,47
    80204e10:	02f70a63          	beq	a4,a5,80204e44 <sys_remove+0x138>
    80204e14:	28913423          	sd	s1,648(sp)
    80204e18:	bf3d                	j	80204d56 <sys_remove+0x4a>
    80204e1a:	28913423          	sd	s1,648(sp)
    80204e1e:	bf25                	j	80204d56 <sys_remove+0x4a>
      eunlock(ep);
    80204e20:	8526                	mv	a0,s1
    80204e22:	00001097          	auipc	ra,0x1
    80204e26:	634080e7          	jalr	1588(ra) # 80206456 <eunlock>
      eput(ep);
    80204e2a:	8526                	mv	a0,s1
    80204e2c:	00001097          	auipc	ra,0x1
    80204e30:	678080e7          	jalr	1656(ra) # 802064a4 <eput>
      return -1;
    80204e34:	557d                	li	a0,-1
    80204e36:	28813483          	ld	s1,648(sp)
    80204e3a:	bf61                	j	80204dd2 <sys_remove+0xc6>
    return -1;
    80204e3c:	557d                	li	a0,-1
    80204e3e:	bf51                	j	80204dd2 <sys_remove+0xc6>
    return -1;
    80204e40:	557d                	li	a0,-1
    80204e42:	bf41                	j	80204dd2 <sys_remove+0xc6>
    80204e44:	557d                	li	a0,-1
    80204e46:	b771                	j	80204dd2 <sys_remove+0xc6>
    return -1;
    80204e48:	557d                	li	a0,-1
    80204e4a:	28813483          	ld	s1,648(sp)
    80204e4e:	b751                	j	80204dd2 <sys_remove+0xc6>

0000000080204e50 <sys_rename>:

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
    80204e50:	c4010113          	addi	sp,sp,-960
    80204e54:	3a113c23          	sd	ra,952(sp)
    80204e58:	3a813823          	sd	s0,944(sp)
    80204e5c:	0780                	addi	s0,sp,960
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204e5e:	10400613          	li	a2,260
    80204e62:	ec840593          	addi	a1,s0,-312
    80204e66:	4501                	li	a0,0
    80204e68:	ffffe097          	auipc	ra,0xffffe
    80204e6c:	02e080e7          	jalr	46(ra) # 80202e96 <argstr>
      return -1;
    80204e70:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204e72:	10054163          	bltz	a0,80204f74 <sys_rename+0x124>
    80204e76:	10400613          	li	a2,260
    80204e7a:	dc040593          	addi	a1,s0,-576
    80204e7e:	4505                	li	a0,1
    80204e80:	ffffe097          	auipc	ra,0xffffe
    80204e84:	016080e7          	jalr	22(ra) # 80202e96 <argstr>
      return -1;
    80204e88:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204e8a:	0e054563          	bltz	a0,80204f74 <sys_rename+0x124>
    80204e8e:	3a913423          	sd	s1,936(sp)
    80204e92:	3b213023          	sd	s2,928(sp)
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80204e96:	ec840513          	addi	a0,s0,-312
    80204e9a:	00002097          	auipc	ra,0x2
    80204e9e:	dc6080e7          	jalr	-570(ra) # 80206c60 <ename>
    80204ea2:	84aa                	mv	s1,a0
    80204ea4:	1e050f63          	beqz	a0,802050a2 <sys_rename+0x252>
    80204ea8:	ec840593          	addi	a1,s0,-312
    80204eac:	dc040513          	addi	a0,s0,-576
    80204eb0:	00002097          	auipc	ra,0x2
    80204eb4:	dce080e7          	jalr	-562(ra) # 80206c7e <enameparent>
    80204eb8:	892a                	mv	s2,a0
    80204eba:	c949                	beqz	a0,80204f4c <sys_rename+0xfc>
    80204ebc:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    80204ec0:	ec840513          	addi	a0,s0,-312
    80204ec4:	00001097          	auipc	ra,0x1
    80204ec8:	e64080e7          	jalr	-412(ra) # 80205d28 <formatname>
    80204ecc:	89aa                	mv	s3,a0
    80204ece:	1c050463          	beqz	a0,80205096 <sys_rename+0x246>
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
    80204ed2:	1d248563          	beq	s1,s2,8020509c <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80204ed6:	87ca                	mv	a5,s2
    80204ed8:	1207b783          	ld	a5,288(a5)
    80204edc:	c791                	beqz	a5,80204ee8 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80204ede:	fef49de3          	bne	s1,a5,80204ed8 <sys_rename+0x88>
    80204ee2:	39813983          	ld	s3,920(sp)
    80204ee6:	a09d                	j	80204f4c <sys_rename+0xfc>
    80204ee8:	39413823          	sd	s4,912(sp)
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80204eec:	8526                	mv	a0,s1
    80204eee:	00001097          	auipc	ra,0x1
    80204ef2:	532080e7          	jalr	1330(ra) # 80206420 <elock>
  srclock = 1;
  elock(pdst);
    80204ef6:	854a                	mv	a0,s2
    80204ef8:	00001097          	auipc	ra,0x1
    80204efc:	528080e7          	jalr	1320(ra) # 80206420 <elock>
  dst = dirlookup(pdst, name, &off);
    80204f00:	dbc40613          	addi	a2,s0,-580
    80204f04:	85ce                	mv	a1,s3
    80204f06:	854a                	mv	a0,s2
    80204f08:	00002097          	auipc	ra,0x2
    80204f0c:	8fa080e7          	jalr	-1798(ra) # 80206802 <dirlookup>
    80204f10:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80204f12:	cd4d                	beqz	a0,80204fcc <sys_rename+0x17c>
    eunlock(pdst);
    80204f14:	854a                	mv	a0,s2
    80204f16:	00001097          	auipc	ra,0x1
    80204f1a:	540080e7          	jalr	1344(ra) # 80206456 <eunlock>
    if (src == dst) {
    80204f1e:	01448963          	beq	s1,s4,80204f30 <sys_rename+0xe0>
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80204f22:	1004c783          	lbu	a5,256(s1)
    80204f26:	100a4703          	lbu	a4,256(s4)
    80204f2a:	8ff9                	and	a5,a5,a4
    80204f2c:	8bc1                	andi	a5,a5,16
    80204f2e:	ebb9                	bnez	a5,80204f84 <sys_rename+0x134>

  return 0;

fail:
  if (srclock)
    eunlock(src);
    80204f30:	8526                	mv	a0,s1
    80204f32:	00001097          	auipc	ra,0x1
    80204f36:	524080e7          	jalr	1316(ra) # 80206456 <eunlock>
  if (dst)
    eput(dst);
    80204f3a:	8552                	mv	a0,s4
    80204f3c:	00001097          	auipc	ra,0x1
    80204f40:	568080e7          	jalr	1384(ra) # 802064a4 <eput>
    80204f44:	39813983          	ld	s3,920(sp)
    80204f48:	39013a03          	ld	s4,912(sp)
  if (pdst)
    80204f4c:	00090763          	beqz	s2,80204f5a <sys_rename+0x10a>
    eput(pdst);
    80204f50:	854a                	mv	a0,s2
    80204f52:	00001097          	auipc	ra,0x1
    80204f56:	552080e7          	jalr	1362(ra) # 802064a4 <eput>
  if (src)
    eput(src);
  return -1;
    80204f5a:	57fd                	li	a5,-1
  if (src)
    80204f5c:	14048563          	beqz	s1,802050a6 <sys_rename+0x256>
    eput(src);
    80204f60:	8526                	mv	a0,s1
    80204f62:	00001097          	auipc	ra,0x1
    80204f66:	542080e7          	jalr	1346(ra) # 802064a4 <eput>
  return -1;
    80204f6a:	57fd                	li	a5,-1
    80204f6c:	3a813483          	ld	s1,936(sp)
    80204f70:	3a013903          	ld	s2,928(sp)
}
    80204f74:	853e                	mv	a0,a5
    80204f76:	3b813083          	ld	ra,952(sp)
    80204f7a:	3b013403          	ld	s0,944(sp)
    80204f7e:	3c010113          	addi	sp,sp,960
    80204f82:	8082                	ret
      elock(dst);
    80204f84:	8552                	mv	a0,s4
    80204f86:	00001097          	auipc	ra,0x1
    80204f8a:	49a080e7          	jalr	1178(ra) # 80206420 <elock>
  ep.valid = 0;
    80204f8e:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204f92:	c4c40693          	addi	a3,s0,-948
    80204f96:	04000613          	li	a2,64
    80204f9a:	c5040593          	addi	a1,s0,-944
    80204f9e:	8552                	mv	a0,s4
    80204fa0:	00001097          	auipc	ra,0x1
    80204fa4:	688080e7          	jalr	1672(ra) # 80206628 <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80204fa8:	57fd                	li	a5,-1
    80204faa:	0ef51063          	bne	a0,a5,8020508a <sys_rename+0x23a>
      elock(pdst);
    80204fae:	854a                	mv	a0,s2
    80204fb0:	00001097          	auipc	ra,0x1
    80204fb4:	470080e7          	jalr	1136(ra) # 80206420 <elock>
    eremove(dst);
    80204fb8:	8552                	mv	a0,s4
    80204fba:	00001097          	auipc	ra,0x1
    80204fbe:	332080e7          	jalr	818(ra) # 802062ec <eremove>
    eunlock(dst);
    80204fc2:	8552                	mv	a0,s4
    80204fc4:	00001097          	auipc	ra,0x1
    80204fc8:	492080e7          	jalr	1170(ra) # 80206456 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80204fcc:	0ff00613          	li	a2,255
    80204fd0:	85ce                	mv	a1,s3
    80204fd2:	8526                	mv	a0,s1
    80204fd4:	ffffc097          	auipc	ra,0xffffc
    80204fd8:	812080e7          	jalr	-2030(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    80204fdc:	dbc42603          	lw	a2,-580(s0)
    80204fe0:	85a6                	mv	a1,s1
    80204fe2:	854a                	mv	a0,s2
    80204fe4:	00001097          	auipc	ra,0x1
    80204fe8:	e04080e7          	jalr	-508(ra) # 80205de8 <emake>
  if (src->parent != pdst) {
    80204fec:	1204b783          	ld	a5,288(s1)
    80204ff0:	01278d63          	beq	a5,s2,8020500a <sys_rename+0x1ba>
    eunlock(pdst);
    80204ff4:	854a                	mv	a0,s2
    80204ff6:	00001097          	auipc	ra,0x1
    80204ffa:	460080e7          	jalr	1120(ra) # 80206456 <eunlock>
    elock(src->parent);
    80204ffe:	1204b503          	ld	a0,288(s1)
    80205002:	00001097          	auipc	ra,0x1
    80205006:	41e080e7          	jalr	1054(ra) # 80206420 <elock>
  eremove(src);
    8020500a:	8526                	mv	a0,s1
    8020500c:	00001097          	auipc	ra,0x1
    80205010:	2e0080e7          	jalr	736(ra) # 802062ec <eremove>
  eunlock(src->parent);
    80205014:	1204b503          	ld	a0,288(s1)
    80205018:	00001097          	auipc	ra,0x1
    8020501c:	43e080e7          	jalr	1086(ra) # 80206456 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205020:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205024:	854a                	mv	a0,s2
    80205026:	00001097          	auipc	ra,0x1
    8020502a:	19c080e7          	jalr	412(ra) # 802061c2 <edup>
    8020502e:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205032:	dbc42783          	lw	a5,-580(s0)
    80205036:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    8020503a:	4785                	li	a5,1
    8020503c:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205040:	8526                	mv	a0,s1
    80205042:	00001097          	auipc	ra,0x1
    80205046:	414080e7          	jalr	1044(ra) # 80206456 <eunlock>
  eput(psrc);
    8020504a:	854e                	mv	a0,s3
    8020504c:	00001097          	auipc	ra,0x1
    80205050:	458080e7          	jalr	1112(ra) # 802064a4 <eput>
  if (dst) {
    80205054:	000a0763          	beqz	s4,80205062 <sys_rename+0x212>
    eput(dst);
    80205058:	8552                	mv	a0,s4
    8020505a:	00001097          	auipc	ra,0x1
    8020505e:	44a080e7          	jalr	1098(ra) # 802064a4 <eput>
  eput(pdst);
    80205062:	854a                	mv	a0,s2
    80205064:	00001097          	auipc	ra,0x1
    80205068:	440080e7          	jalr	1088(ra) # 802064a4 <eput>
  eput(src);
    8020506c:	8526                	mv	a0,s1
    8020506e:	00001097          	auipc	ra,0x1
    80205072:	436080e7          	jalr	1078(ra) # 802064a4 <eput>
  return 0;
    80205076:	4781                	li	a5,0
    80205078:	3a813483          	ld	s1,936(sp)
    8020507c:	3a013903          	ld	s2,928(sp)
    80205080:	39813983          	ld	s3,920(sp)
    80205084:	39013a03          	ld	s4,912(sp)
    80205088:	b5f5                	j	80204f74 <sys_rename+0x124>
        eunlock(dst);
    8020508a:	8552                	mv	a0,s4
    8020508c:	00001097          	auipc	ra,0x1
    80205090:	3ca080e7          	jalr	970(ra) # 80206456 <eunlock>
        goto fail;
    80205094:	bd71                	j	80204f30 <sys_rename+0xe0>
    80205096:	39813983          	ld	s3,920(sp)
    8020509a:	bd4d                	j	80204f4c <sys_rename+0xfc>
    8020509c:	39813983          	ld	s3,920(sp)
    802050a0:	b575                	j	80204f4c <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    802050a2:	892a                	mv	s2,a0
  if (dst)
    802050a4:	b565                	j	80204f4c <sys_rename+0xfc>
    802050a6:	3a813483          	ld	s1,936(sp)
    802050aa:	3a013903          	ld	s2,928(sp)
    802050ae:	b5d9                	j	80204f74 <sys_rename+0x124>

00000000802050b0 <sys_shutdown>:

uint64 sys_shutdown() {
    802050b0:	1141                	addi	sp,sp,-16
    802050b2:	e422                	sd	s0,8(sp)
    802050b4:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    802050b6:	4501                	li	a0,0
    802050b8:	4581                	li	a1,0
    802050ba:	4601                	li	a2,0
    802050bc:	4681                	li	a3,0
    802050be:	48a1                	li	a7,8
    802050c0:	00000073          	ecall
    sbi_shutdown();
    return 0;
    802050c4:	4501                	li	a0,0
    802050c6:	6422                	ld	s0,8(sp)
    802050c8:	0141                	addi	sp,sp,16
    802050ca:	8082                	ret
    802050cc:	0000                	unimp
	...

00000000802050d0 <kernelvec>:
    802050d0:	7111                	addi	sp,sp,-256
    802050d2:	e006                	sd	ra,0(sp)
    802050d4:	e40a                	sd	sp,8(sp)
    802050d6:	e80e                	sd	gp,16(sp)
    802050d8:	ec12                	sd	tp,24(sp)
    802050da:	f016                	sd	t0,32(sp)
    802050dc:	f41a                	sd	t1,40(sp)
    802050de:	f81e                	sd	t2,48(sp)
    802050e0:	fc22                	sd	s0,56(sp)
    802050e2:	e0a6                	sd	s1,64(sp)
    802050e4:	e4aa                	sd	a0,72(sp)
    802050e6:	e8ae                	sd	a1,80(sp)
    802050e8:	ecb2                	sd	a2,88(sp)
    802050ea:	f0b6                	sd	a3,96(sp)
    802050ec:	f4ba                	sd	a4,104(sp)
    802050ee:	f8be                	sd	a5,112(sp)
    802050f0:	fcc2                	sd	a6,120(sp)
    802050f2:	e146                	sd	a7,128(sp)
    802050f4:	e54a                	sd	s2,136(sp)
    802050f6:	e94e                	sd	s3,144(sp)
    802050f8:	ed52                	sd	s4,152(sp)
    802050fa:	f156                	sd	s5,160(sp)
    802050fc:	f55a                	sd	s6,168(sp)
    802050fe:	f95e                	sd	s7,176(sp)
    80205100:	fd62                	sd	s8,184(sp)
    80205102:	e1e6                	sd	s9,192(sp)
    80205104:	e5ea                	sd	s10,200(sp)
    80205106:	e9ee                	sd	s11,208(sp)
    80205108:	edf2                	sd	t3,216(sp)
    8020510a:	f1f6                	sd	t4,224(sp)
    8020510c:	f5fa                	sd	t5,232(sp)
    8020510e:	f9fe                	sd	t6,240(sp)
    80205110:	885fd0ef          	jal	80202994 <kerneltrap>
    80205114:	6082                	ld	ra,0(sp)
    80205116:	6122                	ld	sp,8(sp)
    80205118:	61c2                	ld	gp,16(sp)
    8020511a:	7282                	ld	t0,32(sp)
    8020511c:	7322                	ld	t1,40(sp)
    8020511e:	73c2                	ld	t2,48(sp)
    80205120:	7462                	ld	s0,56(sp)
    80205122:	6486                	ld	s1,64(sp)
    80205124:	6526                	ld	a0,72(sp)
    80205126:	65c6                	ld	a1,80(sp)
    80205128:	6666                	ld	a2,88(sp)
    8020512a:	7686                	ld	a3,96(sp)
    8020512c:	7726                	ld	a4,104(sp)
    8020512e:	77c6                	ld	a5,112(sp)
    80205130:	7866                	ld	a6,120(sp)
    80205132:	688a                	ld	a7,128(sp)
    80205134:	692a                	ld	s2,136(sp)
    80205136:	69ca                	ld	s3,144(sp)
    80205138:	6a6a                	ld	s4,152(sp)
    8020513a:	7a8a                	ld	s5,160(sp)
    8020513c:	7b2a                	ld	s6,168(sp)
    8020513e:	7bca                	ld	s7,176(sp)
    80205140:	7c6a                	ld	s8,184(sp)
    80205142:	6c8e                	ld	s9,192(sp)
    80205144:	6d2e                	ld	s10,200(sp)
    80205146:	6dce                	ld	s11,208(sp)
    80205148:	6e6e                	ld	t3,216(sp)
    8020514a:	7e8e                	ld	t4,224(sp)
    8020514c:	7f2e                	ld	t5,232(sp)
    8020514e:	7fce                	ld	t6,240(sp)
    80205150:	6111                	addi	sp,sp,256
    80205152:	10200073          	sret
	...

000000008020515e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020515e:	1141                	addi	sp,sp,-16
    80205160:	e406                	sd	ra,8(sp)
    80205162:	e022                	sd	s0,0(sp)
    80205164:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80205166:	00005597          	auipc	a1,0x5
    8020516a:	9f258593          	addi	a1,a1,-1550 # 80209b58 <etext+0xb58>
    8020516e:	0001b517          	auipc	a0,0x1b
    80205172:	29a50513          	addi	a0,a0,666 # 80220408 <tickslock>
    80205176:	ffffb097          	auipc	ra,0xffffb
    8020517a:	534080e7          	jalr	1332(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    8020517e:	60a2                	ld	ra,8(sp)
    80205180:	6402                	ld	s0,0(sp)
    80205182:	0141                	addi	sp,sp,16
    80205184:	8082                	ret

0000000080205186 <set_next_timeout>:

void
set_next_timeout() {
    80205186:	1141                	addi	sp,sp,-16
    80205188:	e422                	sd	s0,8(sp)
    8020518a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020518c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80205190:	001dc7b7          	lui	a5,0x1dc
    80205194:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80205198:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020519a:	4581                	li	a1,0
    8020519c:	4601                	li	a2,0
    8020519e:	4681                	li	a3,0
    802051a0:	4881                	li	a7,0
    802051a2:	00000073          	ecall
}
    802051a6:	6422                	ld	s0,8(sp)
    802051a8:	0141                	addi	sp,sp,16
    802051aa:	8082                	ret

00000000802051ac <timer_tick>:

void timer_tick() {
    802051ac:	1101                	addi	sp,sp,-32
    802051ae:	ec06                	sd	ra,24(sp)
    802051b0:	e822                	sd	s0,16(sp)
    802051b2:	e426                	sd	s1,8(sp)
    802051b4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    802051b6:	0001b497          	auipc	s1,0x1b
    802051ba:	25248493          	addi	s1,s1,594 # 80220408 <tickslock>
    802051be:	8526                	mv	a0,s1
    802051c0:	ffffb097          	auipc	ra,0xffffb
    802051c4:	52e080e7          	jalr	1326(ra) # 802006ee <acquire>
    ticks++;
    802051c8:	4c9c                	lw	a5,24(s1)
    802051ca:	2785                	addiw	a5,a5,1
    802051cc:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802051ce:	0001b517          	auipc	a0,0x1b
    802051d2:	25250513          	addi	a0,a0,594 # 80220420 <ticks>
    802051d6:	ffffd097          	auipc	ra,0xffffd
    802051da:	2ae080e7          	jalr	686(ra) # 80202484 <wakeup>
    release(&tickslock);
    802051de:	8526                	mv	a0,s1
    802051e0:	ffffb097          	auipc	ra,0xffffb
    802051e4:	562080e7          	jalr	1378(ra) # 80200742 <release>
    set_next_timeout();
    802051e8:	00000097          	auipc	ra,0x0
    802051ec:	f9e080e7          	jalr	-98(ra) # 80205186 <set_next_timeout>
}
    802051f0:	60e2                	ld	ra,24(sp)
    802051f2:	6442                	ld	s0,16(sp)
    802051f4:	64a2                	ld	s1,8(sp)
    802051f6:	6105                	addi	sp,sp,32
    802051f8:	8082                	ret

00000000802051fa <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    802051fa:	1141                	addi	sp,sp,-16
    802051fc:	e406                	sd	ra,8(sp)
    802051fe:	e022                	sd	s0,0(sp)
    80205200:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80205202:	00002097          	auipc	ra,0x2
    80205206:	fb4080e7          	jalr	-76(ra) # 802071b6 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020520a:	60a2                	ld	ra,8(sp)
    8020520c:	6402                	ld	s0,0(sp)
    8020520e:	0141                	addi	sp,sp,16
    80205210:	8082                	ret

0000000080205212 <disk_read>:

void disk_read(struct buf *b)
{
    80205212:	1141                	addi	sp,sp,-16
    80205214:	e406                	sd	ra,8(sp)
    80205216:	e022                	sd	s0,0(sp)
    80205218:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020521a:	4581                	li	a1,0
    8020521c:	00002097          	auipc	ra,0x2
    80205220:	128080e7          	jalr	296(ra) # 80207344 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205224:	60a2                	ld	ra,8(sp)
    80205226:	6402                	ld	s0,0(sp)
    80205228:	0141                	addi	sp,sp,16
    8020522a:	8082                	ret

000000008020522c <disk_write>:

void disk_write(struct buf *b)
{
    8020522c:	1141                	addi	sp,sp,-16
    8020522e:	e406                	sd	ra,8(sp)
    80205230:	e022                	sd	s0,0(sp)
    80205232:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80205234:	4585                	li	a1,1
    80205236:	00002097          	auipc	ra,0x2
    8020523a:	10e080e7          	jalr	270(ra) # 80207344 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020523e:	60a2                	ld	ra,8(sp)
    80205240:	6402                	ld	s0,0(sp)
    80205242:	0141                	addi	sp,sp,16
    80205244:	8082                	ret

0000000080205246 <disk_intr>:

void disk_intr(void)
{
    80205246:	1141                	addi	sp,sp,-16
    80205248:	e406                	sd	ra,8(sp)
    8020524a:	e022                	sd	s0,0(sp)
    8020524c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020524e:	00002097          	auipc	ra,0x2
    80205252:	380080e7          	jalr	896(ra) # 802075ce <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80205256:	60a2                	ld	ra,8(sp)
    80205258:	6402                	ld	s0,0(sp)
    8020525a:	0141                	addi	sp,sp,16
    8020525c:	8082                	ret

000000008020525e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020525e:	1101                	addi	sp,sp,-32
    80205260:	ec06                	sd	ra,24(sp)
    80205262:	e822                	sd	s0,16(sp)
    80205264:	e426                	sd	s1,8(sp)
    80205266:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80205268:	100007b7          	lui	a5,0x10000
    8020526c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    8020526e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    80205270:	00a7ea63          	bltu	a5,a0,80205284 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205274:	0001b797          	auipc	a5,0x1b
    80205278:	1bc7a783          	lw	a5,444(a5) # 80220430 <fat+0x8>
    8020527c:	2785                	addiw	a5,a5,1
        return 0;
    8020527e:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80205280:	00a7f863          	bgeu	a5,a0,80205290 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80205284:	8526                	mv	a0,s1
    80205286:	60e2                	ld	ra,24(sp)
    80205288:	6442                	ld	s0,16(sp)
    8020528a:	64a2                	ld	s1,8(sp)
    8020528c:	6105                	addi	sp,sp,32
    8020528e:	8082                	ret
    80205290:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205292:	0025149b          	slliw	s1,a0,0x2
    80205296:	0001b917          	auipc	s2,0x1b
    8020529a:	19290913          	addi	s2,s2,402 # 80220428 <fat>
    8020529e:	01095783          	lhu	a5,16(s2)
    802052a2:	02f4d7bb          	divuw	a5,s1,a5
    802052a6:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    802052aa:	9dbd                	addw	a1,a1,a5
    802052ac:	4501                	li	a0,0
    802052ae:	ffffe097          	auipc	ra,0xffffe
    802052b2:	1fc080e7          	jalr	508(ra) # 802034aa <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802052b6:	01095783          	lhu	a5,16(s2)
    802052ba:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    802052be:	1482                	slli	s1,s1,0x20
    802052c0:	9081                	srli	s1,s1,0x20
    802052c2:	009507b3          	add	a5,a0,s1
    802052c6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802052c8:	ffffe097          	auipc	ra,0xffffe
    802052cc:	30e080e7          	jalr	782(ra) # 802035d6 <brelse>
    return next_clus;
    802052d0:	6902                	ld	s2,0(sp)
    802052d2:	bf4d                	j	80205284 <read_fat+0x26>

00000000802052d4 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    802052d4:	711d                	addi	sp,sp,-96
    802052d6:	ec86                	sd	ra,88(sp)
    802052d8:	e8a2                	sd	s0,80(sp)
    802052da:	e4a6                	sd	s1,72(sp)
    802052dc:	e0ca                	sd	s2,64(sp)
    802052de:	fc4e                	sd	s3,56(sp)
    802052e0:	f852                	sd	s4,48(sp)
    802052e2:	f456                	sd	s5,40(sp)
    802052e4:	f05a                	sd	s6,32(sp)
    802052e6:	ec5e                	sd	s7,24(sp)
    802052e8:	e862                	sd	s8,16(sp)
    802052ea:	e466                	sd	s9,8(sp)
    802052ec:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    802052ee:	0001b797          	auipc	a5,0x1b
    802052f2:	13a78793          	addi	a5,a5,314 # 80220428 <fat>
    802052f6:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    802052fa:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802052fe:	539c                	lw	a5,32(a5)
    80205300:	10078263          	beqz	a5,80205404 <alloc_clus+0x130>
    80205304:	0029591b          	srliw	s2,s2,0x2
    80205308:	0009099b          	sext.w	s3,s2
    8020530c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020530e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80205312:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205314:	0001bc97          	auipc	s9,0x1b
    80205318:	114c8c93          	addi	s9,s9,276 # 80220428 <fat>
    8020531c:	a0c9                	j	802053de <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020531e:	10000737          	lui	a4,0x10000
    80205322:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80205324:	c398                	sw	a4,0(a5)
                bwrite(b);
    80205326:	8552                	mv	a0,s4
    80205328:	ffffe097          	auipc	ra,0xffffe
    8020532c:	272080e7          	jalr	626(ra) # 8020359a <bwrite>
                brelse(b);
    80205330:	8552                	mv	a0,s4
    80205332:	ffffe097          	auipc	ra,0xffffe
    80205336:	2a4080e7          	jalr	676(ra) # 802035d6 <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020533a:	0369093b          	mulw	s2,s2,s6
    8020533e:	0099093b          	addw	s2,s2,s1
    80205342:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80205346:	0001b717          	auipc	a4,0x1b
    8020534a:	0e270713          	addi	a4,a4,226 # 80220428 <fat>
    8020534e:	01274783          	lbu	a5,18(a4)
    80205352:	ffe9099b          	addiw	s3,s2,-2
    80205356:	02f989bb          	mulw	s3,s3,a5
    8020535a:	4318                	lw	a4,0(a4)
    8020535c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205360:	c7b1                	beqz	a5,802053ac <alloc_clus+0xd8>
    80205362:	4901                	li	s2,0
    80205364:	0001ba17          	auipc	s4,0x1b
    80205368:	0c4a0a13          	addi	s4,s4,196 # 80220428 <fat>
        b = bread(0, sec++);
    8020536c:	013905bb          	addw	a1,s2,s3
    80205370:	4501                	li	a0,0
    80205372:	ffffe097          	auipc	ra,0xffffe
    80205376:	138080e7          	jalr	312(ra) # 802034aa <bread>
    8020537a:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    8020537c:	20000613          	li	a2,512
    80205380:	4581                	li	a1,0
    80205382:	05850513          	addi	a0,a0,88
    80205386:	ffffb097          	auipc	ra,0xffffb
    8020538a:	404080e7          	jalr	1028(ra) # 8020078a <memset>
        bwrite(b);
    8020538e:	8526                	mv	a0,s1
    80205390:	ffffe097          	auipc	ra,0xffffe
    80205394:	20a080e7          	jalr	522(ra) # 8020359a <bwrite>
        brelse(b);
    80205398:	8526                	mv	a0,s1
    8020539a:	ffffe097          	auipc	ra,0xffffe
    8020539e:	23c080e7          	jalr	572(ra) # 802035d6 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802053a2:	2905                	addiw	s2,s2,1
    802053a4:	012a4783          	lbu	a5,18(s4)
    802053a8:	fcf942e3          	blt	s2,a5,8020536c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    802053ac:	8556                	mv	a0,s5
    802053ae:	60e6                	ld	ra,88(sp)
    802053b0:	6446                	ld	s0,80(sp)
    802053b2:	64a6                	ld	s1,72(sp)
    802053b4:	6906                	ld	s2,64(sp)
    802053b6:	79e2                	ld	s3,56(sp)
    802053b8:	7a42                	ld	s4,48(sp)
    802053ba:	7aa2                	ld	s5,40(sp)
    802053bc:	7b02                	ld	s6,32(sp)
    802053be:	6be2                	ld	s7,24(sp)
    802053c0:	6c42                	ld	s8,16(sp)
    802053c2:	6ca2                	ld	s9,8(sp)
    802053c4:	6125                	addi	sp,sp,96
    802053c6:	8082                	ret
        brelse(b);
    802053c8:	8552                	mv	a0,s4
    802053ca:	ffffe097          	auipc	ra,0xffffe
    802053ce:	20c080e7          	jalr	524(ra) # 802035d6 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    802053d2:	2b05                	addiw	s6,s6,1
    802053d4:	2b85                	addiw	s7,s7,1
    802053d6:	020ca783          	lw	a5,32(s9)
    802053da:	02fb7563          	bgeu	s6,a5,80205404 <alloc_clus+0x130>
        b = bread(dev, sec);
    802053de:	85de                	mv	a1,s7
    802053e0:	8556                	mv	a0,s5
    802053e2:	ffffe097          	auipc	ra,0xffffe
    802053e6:	0c8080e7          	jalr	200(ra) # 802034aa <bread>
    802053ea:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802053ec:	fc098ee3          	beqz	s3,802053c8 <alloc_clus+0xf4>
    802053f0:	05850793          	addi	a5,a0,88
    802053f4:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    802053f6:	4398                	lw	a4,0(a5)
    802053f8:	d31d                	beqz	a4,8020531e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    802053fa:	2485                	addiw	s1,s1,1
    802053fc:	0791                	addi	a5,a5,4
    802053fe:	fe999ce3          	bne	s3,s1,802053f6 <alloc_clus+0x122>
    80205402:	b7d9                	j	802053c8 <alloc_clus+0xf4>
    panic("no clusters");
    80205404:	00004517          	auipc	a0,0x4
    80205408:	75c50513          	addi	a0,a0,1884 # 80209b60 <etext+0xb60>
    8020540c:	ffffb097          	auipc	ra,0xffffb
    80205410:	d38080e7          	jalr	-712(ra) # 80200144 <panic>

0000000080205414 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80205414:	0001b797          	auipc	a5,0x1b
    80205418:	01c7a783          	lw	a5,28(a5) # 80220430 <fat+0x8>
    8020541c:	2785                	addiw	a5,a5,1
    8020541e:	06a7e963          	bltu	a5,a0,80205490 <write_fat+0x7c>
{
    80205422:	7179                	addi	sp,sp,-48
    80205424:	f406                	sd	ra,40(sp)
    80205426:	f022                	sd	s0,32(sp)
    80205428:	ec26                	sd	s1,24(sp)
    8020542a:	e84a                	sd	s2,16(sp)
    8020542c:	e44e                	sd	s3,8(sp)
    8020542e:	e052                	sd	s4,0(sp)
    80205430:	1800                	addi	s0,sp,48
    80205432:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205434:	0025149b          	slliw	s1,a0,0x2
    80205438:	0001ba17          	auipc	s4,0x1b
    8020543c:	ff0a0a13          	addi	s4,s4,-16 # 80220428 <fat>
    80205440:	010a5783          	lhu	a5,16(s4)
    80205444:	02f4d7bb          	divuw	a5,s1,a5
    80205448:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020544c:	9dbd                	addw	a1,a1,a5
    8020544e:	4501                	li	a0,0
    80205450:	ffffe097          	auipc	ra,0xffffe
    80205454:	05a080e7          	jalr	90(ra) # 802034aa <bread>
    80205458:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020545a:	010a5783          	lhu	a5,16(s4)
    8020545e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80205462:	1482                	slli	s1,s1,0x20
    80205464:	9081                	srli	s1,s1,0x20
    80205466:	94aa                	add	s1,s1,a0
    80205468:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020546c:	ffffe097          	auipc	ra,0xffffe
    80205470:	12e080e7          	jalr	302(ra) # 8020359a <bwrite>
    brelse(b);
    80205474:	854a                	mv	a0,s2
    80205476:	ffffe097          	auipc	ra,0xffffe
    8020547a:	160080e7          	jalr	352(ra) # 802035d6 <brelse>
    return 0;
    8020547e:	4501                	li	a0,0
}
    80205480:	70a2                	ld	ra,40(sp)
    80205482:	7402                	ld	s0,32(sp)
    80205484:	64e2                	ld	s1,24(sp)
    80205486:	6942                	ld	s2,16(sp)
    80205488:	69a2                	ld	s3,8(sp)
    8020548a:	6a02                	ld	s4,0(sp)
    8020548c:	6145                	addi	sp,sp,48
    8020548e:	8082                	ret
        return -1;
    80205490:	557d                	li	a0,-1
}
    80205492:	8082                	ret

0000000080205494 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80205494:	715d                	addi	sp,sp,-80
    80205496:	e486                	sd	ra,72(sp)
    80205498:	e0a2                	sd	s0,64(sp)
    8020549a:	fc26                	sd	s1,56(sp)
    8020549c:	f84a                	sd	s2,48(sp)
    8020549e:	f44e                	sd	s3,40(sp)
    802054a0:	f052                	sd	s4,32(sp)
    802054a2:	e45e                	sd	s7,8(sp)
    802054a4:	0880                	addi	s0,sp,80
    802054a6:	84aa                	mv	s1,a0
    802054a8:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    802054aa:	0001bb97          	auipc	s7,0x1b
    802054ae:	f8abab83          	lw	s7,-118(s7) # 80220434 <fat+0xc>
    802054b2:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802054b6:	11052703          	lw	a4,272(a0)
    802054ba:	07377b63          	bgeu	a4,s3,80205530 <reloc_clus+0x9c>
    802054be:	ec56                	sd	s5,24(sp)
    802054c0:	e85a                	sd	s6,16(sp)
    802054c2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802054c4:	10000ab7          	lui	s5,0x10000
    802054c8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802054ca:	a81d                	j	80205500 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802054cc:	1144c503          	lbu	a0,276(s1)
    802054d0:	00000097          	auipc	ra,0x0
    802054d4:	e04080e7          	jalr	-508(ra) # 802052d4 <alloc_clus>
    802054d8:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    802054dc:	85ca                	mv	a1,s2
    802054de:	10c4a503          	lw	a0,268(s1)
    802054e2:	00000097          	auipc	ra,0x0
    802054e6:	f32080e7          	jalr	-206(ra) # 80205414 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    802054ea:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    802054ee:	1104a783          	lw	a5,272(s1)
    802054f2:	2785                	addiw	a5,a5,1
    802054f4:	0007871b          	sext.w	a4,a5
    802054f8:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    802054fc:	03377863          	bgeu	a4,s3,8020552c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80205500:	10c4a503          	lw	a0,268(s1)
    80205504:	00000097          	auipc	ra,0x0
    80205508:	d5a080e7          	jalr	-678(ra) # 8020525e <read_fat>
    8020550c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80205510:	fd2adde3          	bge	s5,s2,802054ea <reloc_clus+0x56>
            if (alloc) {
    80205514:	fa0b1ce3          	bnez	s6,802054cc <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80205518:	1044a783          	lw	a5,260(s1)
    8020551c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80205520:	1004a823          	sw	zero,272(s1)
                return -1;
    80205524:	557d                	li	a0,-1
    80205526:	6ae2                	ld	s5,24(sp)
    80205528:	6b42                	ld	s6,16(sp)
    8020552a:	a891                	j	8020557e <reloc_clus+0xea>
    8020552c:	6ae2                	ld	s5,24(sp)
    8020552e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80205530:	04e9f163          	bgeu	s3,a4,80205572 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80205534:	1044a783          	lw	a5,260(s1)
    80205538:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    8020553c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80205540:	037a6963          	bltu	s4,s7,80205572 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80205544:	10000937          	lui	s2,0x10000
    80205548:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    8020554a:	10c4a503          	lw	a0,268(s1)
    8020554e:	00000097          	auipc	ra,0x0
    80205552:	d10080e7          	jalr	-752(ra) # 8020525e <read_fat>
    80205556:	2501                	sext.w	a0,a0
    80205558:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    8020555c:	02a96a63          	bltu	s2,a0,80205590 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80205560:	1104a783          	lw	a5,272(s1)
    80205564:	2785                	addiw	a5,a5,1
    80205566:	0007871b          	sext.w	a4,a5
    8020556a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020556e:	fd376ee3          	bltu	a4,s3,8020554a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    80205572:	0001b797          	auipc	a5,0x1b
    80205576:	ec27a783          	lw	a5,-318(a5) # 80220434 <fat+0xc>
    8020557a:	02fa753b          	remuw	a0,s4,a5
}
    8020557e:	60a6                	ld	ra,72(sp)
    80205580:	6406                	ld	s0,64(sp)
    80205582:	74e2                	ld	s1,56(sp)
    80205584:	7942                	ld	s2,48(sp)
    80205586:	79a2                	ld	s3,40(sp)
    80205588:	7a02                	ld	s4,32(sp)
    8020558a:	6ba2                	ld	s7,8(sp)
    8020558c:	6161                	addi	sp,sp,80
    8020558e:	8082                	ret
    80205590:	ec56                	sd	s5,24(sp)
    80205592:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80205594:	00004517          	auipc	a0,0x4
    80205598:	5dc50513          	addi	a0,a0,1500 # 80209b70 <etext+0xb70>
    8020559c:	ffffb097          	auipc	ra,0xffffb
    802055a0:	ba8080e7          	jalr	-1112(ra) # 80200144 <panic>

00000000802055a4 <rw_clus>:
{
    802055a4:	7119                	addi	sp,sp,-128
    802055a6:	fc86                	sd	ra,120(sp)
    802055a8:	f8a2                	sd	s0,112(sp)
    802055aa:	e0da                	sd	s6,64(sp)
    802055ac:	f862                	sd	s8,48(sp)
    802055ae:	0100                	addi	s0,sp,128
    802055b0:	f8c43423          	sd	a2,-120(s0)
    802055b4:	8b36                	mv	s6,a3
    802055b6:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    802055b8:	00f706bb          	addw	a3,a4,a5
    802055bc:	0001b797          	auipc	a5,0x1b
    802055c0:	e787a783          	lw	a5,-392(a5) # 80220434 <fat+0xc>
    802055c4:	04d7ea63          	bltu	a5,a3,80205618 <rw_clus+0x74>
    802055c8:	ecce                	sd	s3,88(sp)
    802055ca:	e8d2                	sd	s4,80(sp)
    802055cc:	e4d6                	sd	s5,72(sp)
    802055ce:	f466                	sd	s9,40(sp)
    802055d0:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802055d2:	0001b797          	auipc	a5,0x1b
    802055d6:	e5678793          	addi	a5,a5,-426 # 80220428 <fat>
    802055da:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802055de:	ffe5099b          	addiw	s3,a0,-2
    802055e2:	0127c603          	lbu	a2,18(a5)
    802055e6:	02c989bb          	mulw	s3,s3,a2
    802055ea:	439c                	lw	a5,0(a5)
    802055ec:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    802055f0:	02d757bb          	divuw	a5,a4,a3
    802055f4:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    802055f8:	02d7773b          	remuw	a4,a4,a3
    802055fc:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205600:	100c0763          	beqz	s8,8020570e <rw_clus+0x16a>
    80205604:	f4a6                	sd	s1,104(sp)
    80205606:	f0ca                	sd	s2,96(sp)
    80205608:	fc5e                	sd	s7,56(sp)
    8020560a:	f06a                	sd	s10,32(sp)
    8020560c:	ec6e                	sd	s11,24(sp)
    8020560e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80205610:	20000d93          	li	s11,512
        if (bad == -1) {
    80205614:	5d7d                	li	s10,-1
    80205616:	a89d                	j	8020568c <rw_clus+0xe8>
    80205618:	f4a6                	sd	s1,104(sp)
    8020561a:	f0ca                	sd	s2,96(sp)
    8020561c:	ecce                	sd	s3,88(sp)
    8020561e:	e8d2                	sd	s4,80(sp)
    80205620:	e4d6                	sd	s5,72(sp)
    80205622:	fc5e                	sd	s7,56(sp)
    80205624:	f466                	sd	s9,40(sp)
    80205626:	f06a                	sd	s10,32(sp)
    80205628:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020562a:	00004517          	auipc	a0,0x4
    8020562e:	55650513          	addi	a0,a0,1366 # 80209b80 <etext+0xb80>
    80205632:	ffffb097          	auipc	ra,0xffffb
    80205636:	b12080e7          	jalr	-1262(ra) # 80200144 <panic>
                bwrite(bp);
    8020563a:	854a                	mv	a0,s2
    8020563c:	ffffe097          	auipc	ra,0xffffe
    80205640:	f5e080e7          	jalr	-162(ra) # 8020359a <bwrite>
        brelse(bp);
    80205644:	854a                	mv	a0,s2
    80205646:	ffffe097          	auipc	ra,0xffffe
    8020564a:	f90080e7          	jalr	-112(ra) # 802035d6 <brelse>
        if (bad == -1) {
    8020564e:	a02d                	j	80205678 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80205650:	05890613          	addi	a2,s2,88
    80205654:	1682                	slli	a3,a3,0x20
    80205656:	9281                	srli	a3,a3,0x20
    80205658:	963a                	add	a2,a2,a4
    8020565a:	85da                	mv	a1,s6
    8020565c:	f8843503          	ld	a0,-120(s0)
    80205660:	ffffd097          	auipc	ra,0xffffd
    80205664:	efe080e7          	jalr	-258(ra) # 8020255e <either_copyout>
    80205668:	8baa                	mv	s7,a0
        brelse(bp);
    8020566a:	854a                	mv	a0,s2
    8020566c:	ffffe097          	auipc	ra,0xffffe
    80205670:	f6a080e7          	jalr	-150(ra) # 802035d6 <brelse>
        if (bad == -1) {
    80205674:	09ab8f63          	beq	s7,s10,80205712 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205678:	01448a3b          	addw	s4,s1,s4
    8020567c:	01548abb          	addw	s5,s1,s5
    80205680:	1482                	slli	s1,s1,0x20
    80205682:	9081                	srli	s1,s1,0x20
    80205684:	9b26                	add	s6,s6,s1
    80205686:	2985                	addiw	s3,s3,1
    80205688:	078a7d63          	bgeu	s4,s8,80205702 <rw_clus+0x15e>
        bp = bread(0, sec);
    8020568c:	85ce                	mv	a1,s3
    8020568e:	4501                	li	a0,0
    80205690:	ffffe097          	auipc	ra,0xffffe
    80205694:	e1a080e7          	jalr	-486(ra) # 802034aa <bread>
    80205698:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    8020569a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    8020569e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    802056a2:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    802056a6:	86be                	mv	a3,a5
    802056a8:	2781                	sext.w	a5,a5
    802056aa:	0006059b          	sext.w	a1,a2
    802056ae:	00f5f363          	bgeu	a1,a5,802056b4 <rw_clus+0x110>
    802056b2:	86b2                	mv	a3,a2
    802056b4:	0006849b          	sext.w	s1,a3
        if (write) {
    802056b8:	f80c8ce3          	beqz	s9,80205650 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    802056bc:	05890513          	addi	a0,s2,88
    802056c0:	1682                	slli	a3,a3,0x20
    802056c2:	9281                	srli	a3,a3,0x20
    802056c4:	865a                	mv	a2,s6
    802056c6:	f8843583          	ld	a1,-120(s0)
    802056ca:	953a                	add	a0,a0,a4
    802056cc:	ffffd097          	auipc	ra,0xffffd
    802056d0:	ec8080e7          	jalr	-312(ra) # 80202594 <either_copyin>
    802056d4:	f7a513e3          	bne	a0,s10,8020563a <rw_clus+0x96>
        brelse(bp);
    802056d8:	854a                	mv	a0,s2
    802056da:	ffffe097          	auipc	ra,0xffffe
    802056de:	efc080e7          	jalr	-260(ra) # 802035d6 <brelse>
    802056e2:	74a6                	ld	s1,104(sp)
    802056e4:	7906                	ld	s2,96(sp)
    802056e6:	7be2                	ld	s7,56(sp)
    802056e8:	7d02                	ld	s10,32(sp)
    802056ea:	6de2                	ld	s11,24(sp)
}
    802056ec:	8552                	mv	a0,s4
    802056ee:	69e6                	ld	s3,88(sp)
    802056f0:	6a46                	ld	s4,80(sp)
    802056f2:	6aa6                	ld	s5,72(sp)
    802056f4:	7ca2                	ld	s9,40(sp)
    802056f6:	70e6                	ld	ra,120(sp)
    802056f8:	7446                	ld	s0,112(sp)
    802056fa:	6b06                	ld	s6,64(sp)
    802056fc:	7c42                	ld	s8,48(sp)
    802056fe:	6109                	addi	sp,sp,128
    80205700:	8082                	ret
    80205702:	74a6                	ld	s1,104(sp)
    80205704:	7906                	ld	s2,96(sp)
    80205706:	7be2                	ld	s7,56(sp)
    80205708:	7d02                	ld	s10,32(sp)
    8020570a:	6de2                	ld	s11,24(sp)
    8020570c:	b7c5                	j	802056ec <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    8020570e:	8a62                	mv	s4,s8
    80205710:	bff1                	j	802056ec <rw_clus+0x148>
    80205712:	74a6                	ld	s1,104(sp)
    80205714:	7906                	ld	s2,96(sp)
    80205716:	7be2                	ld	s7,56(sp)
    80205718:	7d02                	ld	s10,32(sp)
    8020571a:	6de2                	ld	s11,24(sp)
    8020571c:	bfc1                	j	802056ec <rw_clus+0x148>

000000008020571e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    8020571e:	7139                	addi	sp,sp,-64
    80205720:	fc06                	sd	ra,56(sp)
    80205722:	f822                	sd	s0,48(sp)
    80205724:	f426                	sd	s1,40(sp)
    80205726:	e852                	sd	s4,16(sp)
    80205728:	e456                	sd	s5,8(sp)
    8020572a:	0080                	addi	s0,sp,64
    8020572c:	8a2a                	mv	s4,a0
    8020572e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80205730:	0001b517          	auipc	a0,0x1b
    80205734:	e8850513          	addi	a0,a0,-376 # 802205b8 <ecache>
    80205738:	ffffb097          	auipc	ra,0xffffb
    8020573c:	fb6080e7          	jalr	-74(ra) # 802006ee <acquire>
    if (name) {
    80205740:	080a8163          	beqz	s5,802057c2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205744:	0001b497          	auipc	s1,0x1b
    80205748:	e344b483          	ld	s1,-460(s1) # 80220578 <root+0x128>
    8020574c:	0001b797          	auipc	a5,0x1b
    80205750:	d0478793          	addi	a5,a5,-764 # 80220450 <root>
    80205754:	06f48763          	beq	s1,a5,802057c2 <eget+0xa4>
    80205758:	f04a                	sd	s2,32(sp)
    8020575a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    8020575c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    8020575e:	89be                	mv	s3,a5
    80205760:	a029                	j	8020576a <eget+0x4c>
    80205762:	1284b483          	ld	s1,296(s1)
    80205766:	05348c63          	beq	s1,s3,802057be <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    8020576a:	11649783          	lh	a5,278(s1)
    8020576e:	ff279ae3          	bne	a5,s2,80205762 <eget+0x44>
    80205772:	1204b783          	ld	a5,288(s1)
    80205776:	ff4796e3          	bne	a5,s4,80205762 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    8020577a:	0ff00613          	li	a2,255
    8020577e:	85d6                	mv	a1,s5
    80205780:	8526                	mv	a0,s1
    80205782:	ffffb097          	auipc	ra,0xffffb
    80205786:	0e0080e7          	jalr	224(ra) # 80200862 <strncmp>
    8020578a:	fd61                	bnez	a0,80205762 <eget+0x44>
                if (ep->ref++ == 0) {
    8020578c:	1184a783          	lw	a5,280(s1)
    80205790:	0017871b          	addiw	a4,a5,1
    80205794:	10e4ac23          	sw	a4,280(s1)
    80205798:	eb81                	bnez	a5,802057a8 <eget+0x8a>
                    ep->parent->ref++;
    8020579a:	1204b703          	ld	a4,288(s1)
    8020579e:	11872783          	lw	a5,280(a4)
    802057a2:	2785                	addiw	a5,a5,1
    802057a4:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    802057a8:	0001b517          	auipc	a0,0x1b
    802057ac:	e1050513          	addi	a0,a0,-496 # 802205b8 <ecache>
    802057b0:	ffffb097          	auipc	ra,0xffffb
    802057b4:	f92080e7          	jalr	-110(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    802057b8:	7902                	ld	s2,32(sp)
    802057ba:	69e2                	ld	s3,24(sp)
    802057bc:	a0a5                	j	80205824 <eget+0x106>
    802057be:	7902                	ld	s2,32(sp)
    802057c0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    802057c2:	0001b497          	auipc	s1,0x1b
    802057c6:	dbe4b483          	ld	s1,-578(s1) # 80220580 <root+0x130>
    802057ca:	0001b797          	auipc	a5,0x1b
    802057ce:	c8678793          	addi	a5,a5,-890 # 80220450 <root>
    802057d2:	00f48a63          	beq	s1,a5,802057e6 <eget+0xc8>
    802057d6:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    802057d8:	1184a783          	lw	a5,280(s1)
    802057dc:	cf99                	beqz	a5,802057fa <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    802057de:	1304b483          	ld	s1,304(s1)
    802057e2:	fee49be3          	bne	s1,a4,802057d8 <eget+0xba>
    802057e6:	f04a                	sd	s2,32(sp)
    802057e8:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    802057ea:	00004517          	auipc	a0,0x4
    802057ee:	3ae50513          	addi	a0,a0,942 # 80209b98 <etext+0xb98>
    802057f2:	ffffb097          	auipc	ra,0xffffb
    802057f6:	952080e7          	jalr	-1710(ra) # 80200144 <panic>
            ep->ref = 1;
    802057fa:	4785                	li	a5,1
    802057fc:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80205800:	114a4783          	lbu	a5,276(s4)
    80205804:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80205808:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    8020580c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80205810:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80205814:	0001b517          	auipc	a0,0x1b
    80205818:	da450513          	addi	a0,a0,-604 # 802205b8 <ecache>
    8020581c:	ffffb097          	auipc	ra,0xffffb
    80205820:	f26080e7          	jalr	-218(ra) # 80200742 <release>
    return 0;
}
    80205824:	8526                	mv	a0,s1
    80205826:	70e2                	ld	ra,56(sp)
    80205828:	7442                	ld	s0,48(sp)
    8020582a:	74a2                	ld	s1,40(sp)
    8020582c:	6a42                	ld	s4,16(sp)
    8020582e:	6aa2                	ld	s5,8(sp)
    80205830:	6121                	addi	sp,sp,64
    80205832:	8082                	ret

0000000080205834 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80205834:	7139                	addi	sp,sp,-64
    80205836:	fc06                	sd	ra,56(sp)
    80205838:	f822                	sd	s0,48(sp)
    8020583a:	f426                	sd	s1,40(sp)
    8020583c:	f04a                	sd	s2,32(sp)
    8020583e:	0080                	addi	s0,sp,64
    80205840:	84aa                	mv	s1,a0
    80205842:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80205844:	00b5c703          	lbu	a4,11(a1)
    80205848:	47bd                	li	a5,15
    8020584a:	08f70463          	beq	a4,a5,802058d2 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    8020584e:	4635                	li	a2,13
    80205850:	4581                	li	a1,0
    80205852:	ffffb097          	auipc	ra,0xffffb
    80205856:	f38080e7          	jalr	-200(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020585a:	00094703          	lbu	a4,0(s2)
    8020585e:	02000793          	li	a5,32
    80205862:	0af70d63          	beq	a4,a5,8020591c <read_entry_name+0xe8>
    80205866:	4785                	li	a5,1
    80205868:	02000613          	li	a2,32
    8020586c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    8020586e:	00f486b3          	add	a3,s1,a5
    80205872:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80205876:	0007869b          	sext.w	a3,a5
    8020587a:	00f90733          	add	a4,s2,a5
    8020587e:	00074703          	lbu	a4,0(a4)
    80205882:	00c70563          	beq	a4,a2,8020588c <read_entry_name+0x58>
    80205886:	0785                	addi	a5,a5,1
    80205888:	feb793e3          	bne	a5,a1,8020586e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    8020588c:	00894703          	lbu	a4,8(s2)
    80205890:	02000793          	li	a5,32
    80205894:	00f70963          	beq	a4,a5,802058a6 <read_entry_name+0x72>
            buffer[i++] = '.';
    80205898:	00d487b3          	add	a5,s1,a3
    8020589c:	02e00713          	li	a4,46
    802058a0:	00e78023          	sb	a4,0(a5)
    802058a4:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    802058a6:	00890793          	addi	a5,s2,8
    802058aa:	94b6                	add	s1,s1,a3
    802058ac:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    802058ae:	02000693          	li	a3,32
    802058b2:	0007c703          	lbu	a4,0(a5)
    802058b6:	00d70863          	beq	a4,a3,802058c6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    802058ba:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    802058be:	0785                	addi	a5,a5,1
    802058c0:	0485                	addi	s1,s1,1
    802058c2:	ff2798e3          	bne	a5,s2,802058b2 <read_entry_name+0x7e>
        }
    }
}
    802058c6:	70e2                	ld	ra,56(sp)
    802058c8:	7442                	ld	s0,48(sp)
    802058ca:	74a2                	ld	s1,40(sp)
    802058cc:	7902                	ld	s2,32(sp)
    802058ce:	6121                	addi	sp,sp,64
    802058d0:	8082                	ret
    802058d2:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    802058d4:	4629                	li	a2,10
    802058d6:	0585                	addi	a1,a1,1
    802058d8:	fc040993          	addi	s3,s0,-64
    802058dc:	854e                	mv	a0,s3
    802058de:	ffffb097          	auipc	ra,0xffffb
    802058e2:	f08080e7          	jalr	-248(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    802058e6:	4615                	li	a2,5
    802058e8:	85ce                	mv	a1,s3
    802058ea:	8526                	mv	a0,s1
    802058ec:	ffffb097          	auipc	ra,0xffffb
    802058f0:	076080e7          	jalr	118(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    802058f4:	4619                	li	a2,6
    802058f6:	00e90593          	addi	a1,s2,14
    802058fa:	00548513          	addi	a0,s1,5
    802058fe:	ffffb097          	auipc	ra,0xffffb
    80205902:	064080e7          	jalr	100(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80205906:	4609                	li	a2,2
    80205908:	01c90593          	addi	a1,s2,28
    8020590c:	00b48513          	addi	a0,s1,11
    80205910:	ffffb097          	auipc	ra,0xffffb
    80205914:	052080e7          	jalr	82(ra) # 80200962 <snstr>
    80205918:	69e2                	ld	s3,24(sp)
    8020591a:	b775                	j	802058c6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020591c:	4681                	li	a3,0
    8020591e:	b7bd                	j	8020588c <read_entry_name+0x58>

0000000080205920 <fat32_init>:
{
    80205920:	7139                	addi	sp,sp,-64
    80205922:	fc06                	sd	ra,56(sp)
    80205924:	f822                	sd	s0,48(sp)
    80205926:	f426                	sd	s1,40(sp)
    80205928:	f04a                	sd	s2,32(sp)
    8020592a:	ec4e                	sd	s3,24(sp)
    8020592c:	e852                	sd	s4,16(sp)
    8020592e:	e456                	sd	s5,8(sp)
    80205930:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80205932:	4581                	li	a1,0
    80205934:	4501                	li	a0,0
    80205936:	ffffe097          	auipc	ra,0xffffe
    8020593a:	b74080e7          	jalr	-1164(ra) # 802034aa <bread>
    8020593e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80205940:	4615                	li	a2,5
    80205942:	00004597          	auipc	a1,0x4
    80205946:	27658593          	addi	a1,a1,630 # 80209bb8 <etext+0xbb8>
    8020594a:	0aa50513          	addi	a0,a0,170
    8020594e:	ffffb097          	auipc	ra,0xffffb
    80205952:	f14080e7          	jalr	-236(ra) # 80200862 <strncmp>
    80205956:	16051863          	bnez	a0,80205ac6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    8020595a:	0001b497          	auipc	s1,0x1b
    8020595e:	ace48493          	addi	s1,s1,-1330 # 80220428 <fat>
    80205962:	4609                	li	a2,2
    80205964:	06390593          	addi	a1,s2,99
    80205968:	0001b517          	auipc	a0,0x1b
    8020596c:	ad050513          	addi	a0,a0,-1328 # 80220438 <fat+0x10>
    80205970:	ffffb097          	auipc	ra,0xffffb
    80205974:	e76080e7          	jalr	-394(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80205978:	06594683          	lbu	a3,101(s2)
    8020597c:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80205980:	06695603          	lhu	a2,102(s2)
    80205984:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80205988:	06894703          	lbu	a4,104(s2)
    8020598c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80205990:	07492783          	lw	a5,116(s2)
    80205994:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80205996:	07892783          	lw	a5,120(s2)
    8020599a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    8020599c:	07c92583          	lw	a1,124(s2)
    802059a0:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    802059a2:	08492503          	lw	a0,132(s2)
    802059a6:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    802059a8:	02b7073b          	mulw	a4,a4,a1
    802059ac:	9f31                	addw	a4,a4,a2
    802059ae:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    802059b0:	9f99                	subw	a5,a5,a4
    802059b2:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    802059b4:	02d7d7bb          	divuw	a5,a5,a3
    802059b8:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    802059ba:	0104d783          	lhu	a5,16(s1)
    802059be:	02d787bb          	mulw	a5,a5,a3
    802059c2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    802059c4:	854a                	mv	a0,s2
    802059c6:	ffffe097          	auipc	ra,0xffffe
    802059ca:	c10080e7          	jalr	-1008(ra) # 802035d6 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    802059ce:	0104d703          	lhu	a4,16(s1)
    802059d2:	20000793          	li	a5,512
    802059d6:	10f71063          	bne	a4,a5,80205ad6 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    802059da:	00004597          	auipc	a1,0x4
    802059de:	21658593          	addi	a1,a1,534 # 80209bf0 <etext+0xbf0>
    802059e2:	0001b517          	auipc	a0,0x1b
    802059e6:	bd650513          	addi	a0,a0,-1066 # 802205b8 <ecache>
    802059ea:	ffffb097          	auipc	ra,0xffffb
    802059ee:	cc0080e7          	jalr	-832(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    802059f2:	0001b497          	auipc	s1,0x1b
    802059f6:	a3648493          	addi	s1,s1,-1482 # 80220428 <fat>
    802059fa:	0001b917          	auipc	s2,0x1b
    802059fe:	a5690913          	addi	s2,s2,-1450 # 80220450 <root>
    80205a02:	16800613          	li	a2,360
    80205a06:	4581                	li	a1,0
    80205a08:	854a                	mv	a0,s2
    80205a0a:	ffffb097          	auipc	ra,0xffffb
    80205a0e:	d80080e7          	jalr	-640(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80205a12:	00004597          	auipc	a1,0x4
    80205a16:	1e658593          	addi	a1,a1,486 # 80209bf8 <etext+0xbf8>
    80205a1a:	0001b517          	auipc	a0,0x1b
    80205a1e:	b6e50513          	addi	a0,a0,-1170 # 80220588 <root+0x138>
    80205a22:	ffffe097          	auipc	ra,0xffffe
    80205a26:	cc8080e7          	jalr	-824(ra) # 802036ea <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80205a2a:	47d1                	li	a5,20
    80205a2c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80205a30:	50dc                	lw	a5,36(s1)
    80205a32:	12f4aa23          	sw	a5,308(s1)
    80205a36:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80205a3a:	4785                	li	a5,1
    80205a3c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80205a40:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80205a44:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205a48:	0001b497          	auipc	s1,0x1b
    80205a4c:	b8848493          	addi	s1,s1,-1144 # 802205d0 <ecache+0x18>
        de->next = root.next;
    80205a50:	0001b917          	auipc	s2,0x1b
    80205a54:	9d890913          	addi	s2,s2,-1576 # 80220428 <fat>
        de->prev = &root;
    80205a58:	0001ba97          	auipc	s5,0x1b
    80205a5c:	9f8a8a93          	addi	s5,s5,-1544 # 80220450 <root>
        initsleeplock(&de->lock, "entry");
    80205a60:	00004a17          	auipc	s4,0x4
    80205a64:	198a0a13          	addi	s4,s4,408 # 80209bf8 <etext+0xbf8>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205a68:	0001f997          	auipc	s3,0x1f
    80205a6c:	1b898993          	addi	s3,s3,440 # 80224c20 <cons>
        de->dev = 0;
    80205a70:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80205a74:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80205a78:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80205a7c:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80205a80:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80205a84:	15093783          	ld	a5,336(s2)
    80205a88:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80205a8c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80205a90:	85d2                	mv	a1,s4
    80205a92:	13848513          	addi	a0,s1,312
    80205a96:	ffffe097          	auipc	ra,0xffffe
    80205a9a:	c54080e7          	jalr	-940(ra) # 802036ea <initsleeplock>
        root.next->prev = de;
    80205a9e:	15093783          	ld	a5,336(s2)
    80205aa2:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80205aa6:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205aaa:	16848493          	addi	s1,s1,360
    80205aae:	fd3491e3          	bne	s1,s3,80205a70 <fat32_init+0x150>
}
    80205ab2:	4501                	li	a0,0
    80205ab4:	70e2                	ld	ra,56(sp)
    80205ab6:	7442                	ld	s0,48(sp)
    80205ab8:	74a2                	ld	s1,40(sp)
    80205aba:	7902                	ld	s2,32(sp)
    80205abc:	69e2                	ld	s3,24(sp)
    80205abe:	6a42                	ld	s4,16(sp)
    80205ac0:	6aa2                	ld	s5,8(sp)
    80205ac2:	6121                	addi	sp,sp,64
    80205ac4:	8082                	ret
        panic("not FAT32 volume");
    80205ac6:	00004517          	auipc	a0,0x4
    80205aca:	0fa50513          	addi	a0,a0,250 # 80209bc0 <etext+0xbc0>
    80205ace:	ffffa097          	auipc	ra,0xffffa
    80205ad2:	676080e7          	jalr	1654(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80205ad6:	00004517          	auipc	a0,0x4
    80205ada:	10250513          	addi	a0,a0,258 # 80209bd8 <etext+0xbd8>
    80205ade:	ffffa097          	auipc	ra,0xffffa
    80205ae2:	666080e7          	jalr	1638(ra) # 80200144 <panic>

0000000080205ae6 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205ae6:	10852783          	lw	a5,264(a0)
    80205aea:	10d7e363          	bltu	a5,a3,80205bf0 <eread+0x10a>
{
    80205aee:	711d                	addi	sp,sp,-96
    80205af0:	ec86                	sd	ra,88(sp)
    80205af2:	e8a2                	sd	s0,80(sp)
    80205af4:	e0ca                	sd	s2,64(sp)
    80205af6:	f852                	sd	s4,48(sp)
    80205af8:	f456                	sd	s5,40(sp)
    80205afa:	f05a                	sd	s6,32(sp)
    80205afc:	ec5e                	sd	s7,24(sp)
    80205afe:	1080                	addi	s0,sp,96
    80205b00:	8a2a                	mv	s4,a0
    80205b02:	8bae                	mv	s7,a1
    80205b04:	8ab2                	mv	s5,a2
    80205b06:	8936                	mv	s2,a3
    80205b08:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205b0a:	9eb9                	addw	a3,a3,a4
        return 0;
    80205b0c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205b0e:	0d26e363          	bltu	a3,s2,80205bd4 <eread+0xee>
    80205b12:	100a4703          	lbu	a4,256(s4)
    80205b16:	8b41                	andi	a4,a4,16
    80205b18:	ef55                	bnez	a4,80205bd4 <eread+0xee>
    80205b1a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80205b1c:	00d7f463          	bgeu	a5,a3,80205b24 <eread+0x3e>
        n = entry->file_size - off;
    80205b20:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b24:	10ca2703          	lw	a4,268(s4)
    80205b28:	100007b7          	lui	a5,0x10000
    80205b2c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80205b2e:	08e7e863          	bltu	a5,a4,80205bbe <eread+0xd8>
    80205b32:	080b0863          	beqz	s6,80205bc2 <eread+0xdc>
    80205b36:	e4a6                	sd	s1,72(sp)
    80205b38:	e862                	sd	s8,16(sp)
    80205b3a:	e466                	sd	s9,8(sp)
    80205b3c:	e06a                	sd	s10,0(sp)
    80205b3e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205b40:	0001bc97          	auipc	s9,0x1b
    80205b44:	8e8c8c93          	addi	s9,s9,-1816 # 80220428 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b48:	8c3e                	mv	s8,a5
    80205b4a:	a82d                	j	80205b84 <eread+0x9e>
        if (n - tot < m) {
    80205b4c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80205b50:	87ea                	mv	a5,s10
    80205b52:	86d6                	mv	a3,s5
    80205b54:	865e                	mv	a2,s7
    80205b56:	4581                	li	a1,0
    80205b58:	10ca2503          	lw	a0,268(s4)
    80205b5c:	00000097          	auipc	ra,0x0
    80205b60:	a48080e7          	jalr	-1464(ra) # 802055a4 <rw_clus>
    80205b64:	2501                	sext.w	a0,a0
    80205b66:	06ad1063          	bne	s10,a0,80205bc6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b6a:	013489bb          	addw	s3,s1,s3
    80205b6e:	0124893b          	addw	s2,s1,s2
    80205b72:	1482                	slli	s1,s1,0x20
    80205b74:	9081                	srli	s1,s1,0x20
    80205b76:	9aa6                	add	s5,s5,s1
    80205b78:	10ca2783          	lw	a5,268(s4)
    80205b7c:	06fc6563          	bltu	s8,a5,80205be6 <eread+0x100>
    80205b80:	0369fa63          	bgeu	s3,s6,80205bb4 <eread+0xce>
        reloc_clus(entry, off, 0);
    80205b84:	4601                	li	a2,0
    80205b86:	85ca                	mv	a1,s2
    80205b88:	8552                	mv	a0,s4
    80205b8a:	00000097          	auipc	ra,0x0
    80205b8e:	90a080e7          	jalr	-1782(ra) # 80205494 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205b92:	00cca683          	lw	a3,12(s9)
    80205b96:	02d9763b          	remuw	a2,s2,a3
    80205b9a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205b9e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205ba2:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205ba4:	84be                	mv	s1,a5
    80205ba6:	2781                	sext.w	a5,a5
    80205ba8:	0006861b          	sext.w	a2,a3
    80205bac:	faf670e3          	bgeu	a2,a5,80205b4c <eread+0x66>
    80205bb0:	84b6                	mv	s1,a3
    80205bb2:	bf69                	j	80205b4c <eread+0x66>
    80205bb4:	64a6                	ld	s1,72(sp)
    80205bb6:	6c42                	ld	s8,16(sp)
    80205bb8:	6ca2                	ld	s9,8(sp)
    80205bba:	6d02                	ld	s10,0(sp)
    80205bbc:	a809                	j	80205bce <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205bbe:	4981                	li	s3,0
    80205bc0:	a039                	j	80205bce <eread+0xe8>
    80205bc2:	89da                	mv	s3,s6
    80205bc4:	a029                	j	80205bce <eread+0xe8>
    80205bc6:	64a6                	ld	s1,72(sp)
    80205bc8:	6c42                	ld	s8,16(sp)
    80205bca:	6ca2                	ld	s9,8(sp)
    80205bcc:	6d02                	ld	s10,0(sp)
    return tot;
    80205bce:	0009851b          	sext.w	a0,s3
    80205bd2:	79e2                	ld	s3,56(sp)
}
    80205bd4:	60e6                	ld	ra,88(sp)
    80205bd6:	6446                	ld	s0,80(sp)
    80205bd8:	6906                	ld	s2,64(sp)
    80205bda:	7a42                	ld	s4,48(sp)
    80205bdc:	7aa2                	ld	s5,40(sp)
    80205bde:	7b02                	ld	s6,32(sp)
    80205be0:	6be2                	ld	s7,24(sp)
    80205be2:	6125                	addi	sp,sp,96
    80205be4:	8082                	ret
    80205be6:	64a6                	ld	s1,72(sp)
    80205be8:	6c42                	ld	s8,16(sp)
    80205bea:	6ca2                	ld	s9,8(sp)
    80205bec:	6d02                	ld	s10,0(sp)
    80205bee:	b7c5                	j	80205bce <eread+0xe8>
        return 0;
    80205bf0:	4501                	li	a0,0
}
    80205bf2:	8082                	ret

0000000080205bf4 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205bf4:	10852783          	lw	a5,264(a0)
    80205bf8:	12d7e063          	bltu	a5,a3,80205d18 <ewrite+0x124>
{
    80205bfc:	711d                	addi	sp,sp,-96
    80205bfe:	ec86                	sd	ra,88(sp)
    80205c00:	e8a2                	sd	s0,80(sp)
    80205c02:	e0ca                	sd	s2,64(sp)
    80205c04:	f852                	sd	s4,48(sp)
    80205c06:	f456                	sd	s5,40(sp)
    80205c08:	f05a                	sd	s6,32(sp)
    80205c0a:	ec5e                	sd	s7,24(sp)
    80205c0c:	1080                	addi	s0,sp,96
    80205c0e:	8aaa                	mv	s5,a0
    80205c10:	8bae                	mv	s7,a1
    80205c12:	8a32                	mv	s4,a2
    80205c14:	8936                	mv	s2,a3
    80205c16:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205c18:	00e687bb          	addw	a5,a3,a4
    80205c1c:	10d7e063          	bltu	a5,a3,80205d1c <ewrite+0x128>
    80205c20:	02069793          	slli	a5,a3,0x20
    80205c24:	9381                	srli	a5,a5,0x20
    80205c26:	1702                	slli	a4,a4,0x20
    80205c28:	9301                	srli	a4,a4,0x20
    80205c2a:	97ba                	add	a5,a5,a4
    80205c2c:	577d                	li	a4,-1
    80205c2e:	9301                	srli	a4,a4,0x20
    80205c30:	0ef76863          	bltu	a4,a5,80205d20 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80205c34:	10054783          	lbu	a5,256(a0)
    80205c38:	8b85                	andi	a5,a5,1
    80205c3a:	e7ed                	bnez	a5,80205d24 <ewrite+0x130>
    80205c3c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80205c3e:	10452783          	lw	a5,260(a0)
    80205c42:	cf81                	beqz	a5,80205c5a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205c44:	0a0b0963          	beqz	s6,80205cf6 <ewrite+0x102>
    80205c48:	e4a6                	sd	s1,72(sp)
    80205c4a:	e862                	sd	s8,16(sp)
    80205c4c:	e466                	sd	s9,8(sp)
    80205c4e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205c50:	0001ac17          	auipc	s8,0x1a
    80205c54:	7d8c0c13          	addi	s8,s8,2008 # 80220428 <fat>
    80205c58:	a891                	j	80205cac <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80205c5a:	11454503          	lbu	a0,276(a0)
    80205c5e:	fffff097          	auipc	ra,0xfffff
    80205c62:	676080e7          	jalr	1654(ra) # 802052d4 <alloc_clus>
    80205c66:	2501                	sext.w	a0,a0
    80205c68:	10aaa223          	sw	a0,260(s5)
    80205c6c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80205c70:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80205c74:	4785                	li	a5,1
    80205c76:	10fa8aa3          	sb	a5,277(s5)
    80205c7a:	b7e9                	j	80205c44 <ewrite+0x50>
        if (n - tot < m) {
    80205c7c:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80205c80:	87e6                	mv	a5,s9
    80205c82:	86d2                	mv	a3,s4
    80205c84:	865e                	mv	a2,s7
    80205c86:	4585                	li	a1,1
    80205c88:	10caa503          	lw	a0,268(s5)
    80205c8c:	00000097          	auipc	ra,0x0
    80205c90:	918080e7          	jalr	-1768(ra) # 802055a4 <rw_clus>
    80205c94:	2501                	sext.w	a0,a0
    80205c96:	04ac9363          	bne	s9,a0,80205cdc <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205c9a:	013489bb          	addw	s3,s1,s3
    80205c9e:	0124893b          	addw	s2,s1,s2
    80205ca2:	1482                	slli	s1,s1,0x20
    80205ca4:	9081                	srli	s1,s1,0x20
    80205ca6:	9a26                	add	s4,s4,s1
    80205ca8:	0369fa63          	bgeu	s3,s6,80205cdc <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    80205cac:	4605                	li	a2,1
    80205cae:	85ca                	mv	a1,s2
    80205cb0:	8556                	mv	a0,s5
    80205cb2:	fffff097          	auipc	ra,0xfffff
    80205cb6:	7e2080e7          	jalr	2018(ra) # 80205494 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205cba:	00cc2683          	lw	a3,12(s8)
    80205cbe:	02d9763b          	remuw	a2,s2,a3
    80205cc2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205cc6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205cca:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205ccc:	84be                	mv	s1,a5
    80205cce:	2781                	sext.w	a5,a5
    80205cd0:	0006861b          	sext.w	a2,a3
    80205cd4:	faf674e3          	bgeu	a2,a5,80205c7c <ewrite+0x88>
    80205cd8:	84b6                	mv	s1,a3
    80205cda:	b74d                	j	80205c7c <ewrite+0x88>
        if(off > entry->file_size) {
    80205cdc:	108aa783          	lw	a5,264(s5)
    80205ce0:	0127fd63          	bgeu	a5,s2,80205cfa <ewrite+0x106>
            entry->file_size = off;
    80205ce4:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80205ce8:	4785                	li	a5,1
    80205cea:	10fa8aa3          	sb	a5,277(s5)
    80205cee:	64a6                	ld	s1,72(sp)
    80205cf0:	6c42                	ld	s8,16(sp)
    80205cf2:	6ca2                	ld	s9,8(sp)
    80205cf4:	a031                	j	80205d00 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205cf6:	89da                	mv	s3,s6
    80205cf8:	a021                	j	80205d00 <ewrite+0x10c>
    80205cfa:	64a6                	ld	s1,72(sp)
    80205cfc:	6c42                	ld	s8,16(sp)
    80205cfe:	6ca2                	ld	s9,8(sp)
    return tot;
    80205d00:	0009851b          	sext.w	a0,s3
    80205d04:	79e2                	ld	s3,56(sp)
}
    80205d06:	60e6                	ld	ra,88(sp)
    80205d08:	6446                	ld	s0,80(sp)
    80205d0a:	6906                	ld	s2,64(sp)
    80205d0c:	7a42                	ld	s4,48(sp)
    80205d0e:	7aa2                	ld	s5,40(sp)
    80205d10:	7b02                	ld	s6,32(sp)
    80205d12:	6be2                	ld	s7,24(sp)
    80205d14:	6125                	addi	sp,sp,96
    80205d16:	8082                	ret
        return -1;
    80205d18:	557d                	li	a0,-1
}
    80205d1a:	8082                	ret
        return -1;
    80205d1c:	557d                	li	a0,-1
    80205d1e:	b7e5                	j	80205d06 <ewrite+0x112>
    80205d20:	557d                	li	a0,-1
    80205d22:	b7d5                	j	80205d06 <ewrite+0x112>
    80205d24:	557d                	li	a0,-1
    80205d26:	b7c5                	j	80205d06 <ewrite+0x112>

0000000080205d28 <formatname>:
{
    80205d28:	7179                	addi	sp,sp,-48
    80205d2a:	f406                	sd	ra,40(sp)
    80205d2c:	f022                	sd	s0,32(sp)
    80205d2e:	ec26                	sd	s1,24(sp)
    80205d30:	e84a                	sd	s2,16(sp)
    80205d32:	1800                	addi	s0,sp,48
    80205d34:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80205d36:	02000793          	li	a5,32
    80205d3a:	02e00713          	li	a4,46
    80205d3e:	a011                	j	80205d42 <formatname+0x1a>
    80205d40:	0485                	addi	s1,s1,1
    80205d42:	0004c583          	lbu	a1,0(s1)
    80205d46:	fef58de3          	beq	a1,a5,80205d40 <formatname+0x18>
    80205d4a:	fee58be3          	beq	a1,a4,80205d40 <formatname+0x18>
    for (p = name; *p; p++) {
    80205d4e:	c5a9                	beqz	a1,80205d98 <formatname+0x70>
    80205d50:	e44e                	sd	s3,8(sp)
    80205d52:	e052                	sd	s4,0(sp)
    80205d54:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80205d56:	49fd                	li	s3,31
    80205d58:	00008a17          	auipc	s4,0x8
    80205d5c:	de0a0a13          	addi	s4,s4,-544 # 8020db38 <illegal.1>
    80205d60:	04b9f063          	bgeu	s3,a1,80205da0 <formatname+0x78>
    80205d64:	8552                	mv	a0,s4
    80205d66:	ffffb097          	auipc	ra,0xffffb
    80205d6a:	c7a080e7          	jalr	-902(ra) # 802009e0 <strchr>
    80205d6e:	e131                	bnez	a0,80205db2 <formatname+0x8a>
    for (p = name; *p; p++) {
    80205d70:	0905                	addi	s2,s2,1
    80205d72:	00094583          	lbu	a1,0(s2)
    80205d76:	f5ed                	bnez	a1,80205d60 <formatname+0x38>
    80205d78:	69a2                	ld	s3,8(sp)
    80205d7a:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    80205d7c:	02000713          	li	a4,32
    80205d80:	86ca                	mv	a3,s2
    while (p-- > name) {
    80205d82:	0124fd63          	bgeu	s1,s2,80205d9c <formatname+0x74>
        if (*p != ' ') {
    80205d86:	197d                	addi	s2,s2,-1
    80205d88:	00094783          	lbu	a5,0(s2)
    80205d8c:	fee78ae3          	beq	a5,a4,80205d80 <formatname+0x58>
            p[1] = '\0';
    80205d90:	00068023          	sb	zero,0(a3)
    return name;
    80205d94:	8526                	mv	a0,s1
            break;
    80205d96:	a801                	j	80205da6 <formatname+0x7e>
    for (p = name; *p; p++) {
    80205d98:	8926                	mv	s2,s1
    80205d9a:	b7cd                	j	80205d7c <formatname+0x54>
    return name;
    80205d9c:	8526                	mv	a0,s1
    80205d9e:	a021                	j	80205da6 <formatname+0x7e>
            return 0;
    80205da0:	4501                	li	a0,0
    80205da2:	69a2                	ld	s3,8(sp)
    80205da4:	6a02                	ld	s4,0(sp)
}
    80205da6:	70a2                	ld	ra,40(sp)
    80205da8:	7402                	ld	s0,32(sp)
    80205daa:	64e2                	ld	s1,24(sp)
    80205dac:	6942                	ld	s2,16(sp)
    80205dae:	6145                	addi	sp,sp,48
    80205db0:	8082                	ret
            return 0;
    80205db2:	4501                	li	a0,0
    80205db4:	69a2                	ld	s3,8(sp)
    80205db6:	6a02                	ld	s4,0(sp)
    80205db8:	b7fd                	j	80205da6 <formatname+0x7e>

0000000080205dba <cal_checksum>:
{
    80205dba:	1141                	addi	sp,sp,-16
    80205dbc:	e422                	sd	s0,8(sp)
    80205dbe:	0800                	addi	s0,sp,16
    80205dc0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80205dc2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80205dc6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80205dc8:	0015579b          	srliw	a5,a0,0x1
    80205dcc:	0075151b          	slliw	a0,a0,0x7
    80205dd0:	8fc9                	or	a5,a5,a0
    80205dd2:	0705                	addi	a4,a4,1
    80205dd4:	fff74683          	lbu	a3,-1(a4)
    80205dd8:	97b6                	add	a5,a5,a3
    80205dda:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80205dde:	fee615e3          	bne	a2,a4,80205dc8 <cal_checksum+0xe>
}
    80205de2:	6422                	ld	s0,8(sp)
    80205de4:	0141                	addi	sp,sp,16
    80205de6:	8082                	ret

0000000080205de8 <emake>:
{
    80205de8:	7131                	addi	sp,sp,-192
    80205dea:	fd06                	sd	ra,184(sp)
    80205dec:	f922                	sd	s0,176(sp)
    80205dee:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80205df0:	10054783          	lbu	a5,256(a0)
    80205df4:	8bc1                	andi	a5,a5,16
    80205df6:	cfc9                	beqz	a5,80205e90 <emake+0xa8>
    80205df8:	e952                	sd	s4,144(sp)
    80205dfa:	f8e2                	sd	s8,112(sp)
    80205dfc:	f4e6                	sd	s9,104(sp)
    80205dfe:	8a2a                	mv	s4,a0
    80205e00:	8cae                	mv	s9,a1
    80205e02:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80205e04:	01f67793          	andi	a5,a2,31
    80205e08:	e7dd                	bnez	a5,80205eb6 <emake+0xce>
    memset(&de, 0, sizeof(de));
    80205e0a:	02000613          	li	a2,32
    80205e0e:	4581                	li	a1,0
    80205e10:	f7040513          	addi	a0,s0,-144
    80205e14:	ffffb097          	auipc	ra,0xffffb
    80205e18:	976080e7          	jalr	-1674(ra) # 8020078a <memset>
    if (off <= 32) {
    80205e1c:	02000793          	li	a5,32
    80205e20:	0d87e763          	bltu	a5,s8,80205eee <emake+0x106>
        if (off == 0) {
    80205e24:	0a0c1963          	bnez	s8,80205ed6 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80205e28:	462d                	li	a2,11
    80205e2a:	00004597          	auipc	a1,0x4
    80205e2e:	dfe58593          	addi	a1,a1,-514 # 80209c28 <etext+0xc28>
    80205e32:	f7040513          	addi	a0,s0,-144
    80205e36:	ffffb097          	auipc	ra,0xffffb
    80205e3a:	a62080e7          	jalr	-1438(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    80205e3e:	47c1                	li	a5,16
    80205e40:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80205e44:	104ca783          	lw	a5,260(s9)
    80205e48:	0107d71b          	srliw	a4,a5,0x10
    80205e4c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80205e50:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80205e54:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80205e58:	4605                	li	a2,1
    80205e5a:	85e2                	mv	a1,s8
    80205e5c:	8552                	mv	a0,s4
    80205e5e:	fffff097          	auipc	ra,0xfffff
    80205e62:	636080e7          	jalr	1590(ra) # 80205494 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80205e66:	02000793          	li	a5,32
    80205e6a:	0005071b          	sext.w	a4,a0
    80205e6e:	f7040693          	addi	a3,s0,-144
    80205e72:	4601                	li	a2,0
    80205e74:	4585                	li	a1,1
    80205e76:	10ca2503          	lw	a0,268(s4)
    80205e7a:	fffff097          	auipc	ra,0xfffff
    80205e7e:	72a080e7          	jalr	1834(ra) # 802055a4 <rw_clus>
    80205e82:	6a4a                	ld	s4,144(sp)
    80205e84:	7c46                	ld	s8,112(sp)
    80205e86:	7ca6                	ld	s9,104(sp)
}
    80205e88:	70ea                	ld	ra,184(sp)
    80205e8a:	744a                	ld	s0,176(sp)
    80205e8c:	6129                	addi	sp,sp,192
    80205e8e:	8082                	ret
    80205e90:	f526                	sd	s1,168(sp)
    80205e92:	f14a                	sd	s2,160(sp)
    80205e94:	ed4e                	sd	s3,152(sp)
    80205e96:	e952                	sd	s4,144(sp)
    80205e98:	e556                	sd	s5,136(sp)
    80205e9a:	e15a                	sd	s6,128(sp)
    80205e9c:	fcde                	sd	s7,120(sp)
    80205e9e:	f8e2                	sd	s8,112(sp)
    80205ea0:	f4e6                	sd	s9,104(sp)
    80205ea2:	f0ea                	sd	s10,96(sp)
    80205ea4:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80205ea6:	00004517          	auipc	a0,0x4
    80205eaa:	d5a50513          	addi	a0,a0,-678 # 80209c00 <etext+0xc00>
    80205eae:	ffffa097          	auipc	ra,0xffffa
    80205eb2:	296080e7          	jalr	662(ra) # 80200144 <panic>
    80205eb6:	f526                	sd	s1,168(sp)
    80205eb8:	f14a                	sd	s2,160(sp)
    80205eba:	ed4e                	sd	s3,152(sp)
    80205ebc:	e556                	sd	s5,136(sp)
    80205ebe:	e15a                	sd	s6,128(sp)
    80205ec0:	fcde                	sd	s7,120(sp)
    80205ec2:	f0ea                	sd	s10,96(sp)
    80205ec4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80205ec6:	00004517          	auipc	a0,0x4
    80205eca:	d4a50513          	addi	a0,a0,-694 # 80209c10 <etext+0xc10>
    80205ece:	ffffa097          	auipc	ra,0xffffa
    80205ed2:	276080e7          	jalr	630(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80205ed6:	462d                	li	a2,11
    80205ed8:	00004597          	auipc	a1,0x4
    80205edc:	d6058593          	addi	a1,a1,-672 # 80209c38 <etext+0xc38>
    80205ee0:	f7040513          	addi	a0,s0,-144
    80205ee4:	ffffb097          	auipc	ra,0xffffb
    80205ee8:	9b4080e7          	jalr	-1612(ra) # 80200898 <strncpy>
    80205eec:	bf89                	j	80205e3e <emake+0x56>
    80205eee:	f526                	sd	s1,168(sp)
    80205ef0:	f14a                	sd	s2,160(sp)
    80205ef2:	ed4e                	sd	s3,152(sp)
    80205ef4:	e556                	sd	s5,136(sp)
    80205ef6:	e15a                	sd	s6,128(sp)
    80205ef8:	fcde                	sd	s7,120(sp)
    80205efa:	f0ea                	sd	s10,96(sp)
    80205efc:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    80205efe:	84e6                	mv	s1,s9
    80205f00:	8566                	mv	a0,s9
    80205f02:	ffffb097          	auipc	ra,0xffffb
    80205f06:	a04080e7          	jalr	-1532(ra) # 80200906 <strlen>
    80205f0a:	f4a43c23          	sd	a0,-168(s0)
    80205f0e:	00c5071b          	addiw	a4,a0,12
    80205f12:	47b5                	li	a5,13
    80205f14:	02f747bb          	divw	a5,a4,a5
    80205f18:	f4f42823          	sw	a5,-176(s0)
    80205f1c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80205f20:	4631                	li	a2,12
    80205f22:	4581                	li	a1,0
    80205f24:	f6040513          	addi	a0,s0,-160
    80205f28:	ffffb097          	auipc	ra,0xffffb
    80205f2c:	862080e7          	jalr	-1950(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80205f30:	8566                	mv	a0,s9
    80205f32:	ffffb097          	auipc	ra,0xffffb
    80205f36:	9d4080e7          	jalr	-1580(ra) # 80200906 <strlen>
    80205f3a:	fff5079b          	addiw	a5,a0,-1
    80205f3e:	0207cd63          	bltz	a5,80205f78 <emake+0x190>
    80205f42:	97e6                	add	a5,a5,s9
    80205f44:	ffec8693          	addi	a3,s9,-2
    80205f48:	96aa                	add	a3,a3,a0
    80205f4a:	fff5071b          	addiw	a4,a0,-1
    80205f4e:	1702                	slli	a4,a4,0x20
    80205f50:	9301                	srli	a4,a4,0x20
    80205f52:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80205f54:	02e00613          	li	a2,46
    80205f58:	89be                	mv	s3,a5
    80205f5a:	0007c703          	lbu	a4,0(a5)
    80205f5e:	00c70663          	beq	a4,a2,80205f6a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80205f62:	17fd                	addi	a5,a5,-1
    80205f64:	fed79ae3          	bne	a5,a3,80205f58 <emake+0x170>
    char c, *p = name;
    80205f68:	89e6                	mv	s3,s9
                c = '_';
    80205f6a:	4901                	li	s2,0
        if (i == 8 && p) {
    80205f6c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    80205f6e:	02000b93          	li	s7,32
        if (c == '.') {
    80205f72:	02e00d93          	li	s11,46
    80205f76:	a8e5                	j	8020606e <emake+0x286>
    char c, *p = name;
    80205f78:	89e6                	mv	s3,s9
    80205f7a:	bfc5                	j	80205f6a <emake+0x182>
        if (i == 8 && p) {
    80205f7c:	10098063          	beqz	s3,8020607c <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80205f80:	0985                	addi	s3,s3,1
    80205f82:	0959f763          	bgeu	s3,s5,80206010 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80205f86:	f6040793          	addi	a5,s0,-160
    80205f8a:	97ca                	add	a5,a5,s2
    80205f8c:	f6140713          	addi	a4,s0,-159
    80205f90:	974a                	add	a4,a4,s2
    80205f92:	46a9                	li	a3,10
    80205f94:	412686bb          	subw	a3,a3,s2
    80205f98:	1682                	slli	a3,a3,0x20
    80205f9a:	9281                	srli	a3,a3,0x20
    80205f9c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    80205f9e:	02000693          	li	a3,32
    80205fa2:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80205fa6:	0785                	addi	a5,a5,1
    80205fa8:	fee79de3          	bne	a5,a4,80205fa2 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    80205fac:	f6040513          	addi	a0,s0,-160
    80205fb0:	00000097          	auipc	ra,0x0
    80205fb4:	e0a080e7          	jalr	-502(ra) # 80205dba <cal_checksum>
    80205fb8:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    80205fbc:	47bd                	li	a5,15
    80205fbe:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80205fc2:	f5843783          	ld	a5,-168(s0)
    80205fc6:	14f05763          	blez	a5,80206114 <emake+0x32c>
    80205fca:	f5042783          	lw	a5,-176(s0)
    80205fce:	37fd                	addiw	a5,a5,-1
    80205fd0:	f4f42223          	sw	a5,-188(s0)
    80205fd4:	00179a9b          	slliw	s5,a5,0x1
    80205fd8:	00fa8abb          	addw	s5,s5,a5
    80205fdc:	002a9a9b          	slliw	s5,s5,0x2
    80205fe0:	00fa8abb          	addw	s5,s5,a5
    80205fe4:	9ae6                	add	s5,s5,s9
    80205fe6:	89ea                	mv	s3,s10
    80205fe8:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80205fea:	4b05                	li	s6,1
            int end = 0;
    80205fec:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    80205fee:	f7140793          	addi	a5,s0,-143
    80205ff2:	f4f43423          	sd	a5,-184(s0)
    80205ff6:	0ff00493          	li	s1,255
                switch (j) {
    80205ffa:	f7e40793          	addi	a5,s0,-130
    80205ffe:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206002:	f8c40793          	addi	a5,s0,-116
    80206006:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020600a:	f7040d93          	addi	s11,s0,-144
    8020600e:	a8d9                	j	802060e4 <emake+0x2fc>
                name = p + 1, p = 0;
    80206010:	8ace                	mv	s5,s3
    80206012:	4981                	li	s3,0
    80206014:	a019                	j	8020601a <emake+0x232>
            if (name > p) {                    // last '.'
    80206016:	0159e463          	bltu	s3,s5,8020601e <emake+0x236>
                c = '_';
    8020601a:	87ca                	mv	a5,s2
    8020601c:	a0b9                	j	8020606a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020601e:	4621                	li	a2,8
    80206020:	4126063b          	subw	a2,a2,s2
    80206024:	02000593          	li	a1,32
    80206028:	f6040513          	addi	a0,s0,-160
    8020602c:	954a                	add	a0,a0,s2
    8020602e:	ffffa097          	auipc	ra,0xffffa
    80206032:	75c080e7          	jalr	1884(ra) # 8020078a <memset>
                i = 8, p = 0;
    80206036:	4981                	li	s3,0
    80206038:	4921                	li	s2,8
    8020603a:	b7c5                	j	8020601a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    8020603c:	85a6                	mv	a1,s1
    8020603e:	00008517          	auipc	a0,0x8
    80206042:	b0a50513          	addi	a0,a0,-1270 # 8020db48 <illegal.0>
    80206046:	ffffb097          	auipc	ra,0xffffb
    8020604a:	99a080e7          	jalr	-1638(ra) # 802009e0 <strchr>
    8020604e:	c119                	beqz	a0,80206054 <emake+0x26c>
                c = '_';
    80206050:	05f00493          	li	s1,95
        shortname[i++] = c;
    80206054:	0019079b          	addiw	a5,s2,1
    80206058:	f9090713          	addi	a4,s2,-112
    8020605c:	00870933          	add	s2,a4,s0
    80206060:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206064:	4729                	li	a4,10
    80206066:	f4f743e3          	blt	a4,a5,80205fac <emake+0x1c4>
                c = '_';
    8020606a:	84d6                	mv	s1,s5
    8020606c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    8020606e:	00148a93          	addi	s5,s1,1
    80206072:	0004c483          	lbu	s1,0(s1)
    80206076:	d881                	beqz	s1,80205f86 <emake+0x19e>
        if (i == 8 && p) {
    80206078:	f16902e3          	beq	s2,s6,80205f7c <emake+0x194>
        if (c == ' ') { continue; }
    8020607c:	f9748fe3          	beq	s1,s7,8020601a <emake+0x232>
        if (c == '.') {
    80206080:	f9b48be3          	beq	s1,s11,80206016 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80206084:	f9f4879b          	addiw	a5,s1,-97
    80206088:	0ff7f793          	zext.b	a5,a5
    8020608c:	4765                	li	a4,25
    8020608e:	faf767e3          	bltu	a4,a5,8020603c <emake+0x254>
            c += 'A' - 'a';
    80206092:	3481                	addiw	s1,s1,-32
    80206094:	0ff4f493          	zext.b	s1,s1
    80206098:	bf75                	j	80206054 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020609a:	0407e793          	ori	a5,a5,64
    8020609e:	a0b9                	j	802060ec <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    802060a0:	00054683          	lbu	a3,0(a0)
    802060a4:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    802060a8:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    802060ac:	0505                	addi	a0,a0,1
                    *w++ = 0;
    802060ae:	864a                	mv	a2,s2
    802060b0:	a8cd                	j	802061a2 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    802060b2:	865a                	mv	a2,s6
    802060b4:	85de                	mv	a1,s7
    802060b6:	8552                	mv	a0,s4
    802060b8:	fffff097          	auipc	ra,0xfffff
    802060bc:	3dc080e7          	jalr	988(ra) # 80205494 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802060c0:	02000793          	li	a5,32
    802060c4:	0005071b          	sext.w	a4,a0
    802060c8:	86ee                	mv	a3,s11
    802060ca:	864a                	mv	a2,s2
    802060cc:	85da                	mv	a1,s6
    802060ce:	10ca2503          	lw	a0,268(s4)
    802060d2:	fffff097          	auipc	ra,0xfffff
    802060d6:	4d2080e7          	jalr	1234(ra) # 802055a4 <rw_clus>
            off += sizeof(de);
    802060da:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    802060de:	1acd                	addi	s5,s5,-13
    802060e0:	02098263          	beqz	s3,80206104 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    802060e4:	0ff9f793          	zext.b	a5,s3
    802060e8:	fba789e3          	beq	a5,s10,8020609a <emake+0x2b2>
    802060ec:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    802060f0:	39fd                	addiw	s3,s3,-1
    802060f2:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802060f4:	87da                	mv	a5,s6
            int end = 0;
    802060f6:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    802060f8:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    802060fc:	4895                	li	a7,5
    802060fe:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206100:	4e39                	li	t3,14
    80206102:	a859                	j	80206198 <emake+0x3b0>
    80206104:	020c0c1b          	addiw	s8,s8,32
    80206108:	f4442783          	lw	a5,-188(s0)
    8020610c:	0057979b          	slliw	a5,a5,0x5
    80206110:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80206114:	02000613          	li	a2,32
    80206118:	4581                	li	a1,0
    8020611a:	f7040493          	addi	s1,s0,-144
    8020611e:	8526                	mv	a0,s1
    80206120:	ffffa097          	auipc	ra,0xffffa
    80206124:	66a080e7          	jalr	1642(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206128:	462d                	li	a2,11
    8020612a:	f6040593          	addi	a1,s0,-160
    8020612e:	8526                	mv	a0,s1
    80206130:	ffffa097          	auipc	ra,0xffffa
    80206134:	768080e7          	jalr	1896(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80206138:	100cc783          	lbu	a5,256(s9)
    8020613c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80206140:	104ca783          	lw	a5,260(s9)
    80206144:	0107d71b          	srliw	a4,a5,0x10
    80206148:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    8020614c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80206150:	108ca783          	lw	a5,264(s9)
    80206154:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206158:	4605                	li	a2,1
    8020615a:	85e2                	mv	a1,s8
    8020615c:	8552                	mv	a0,s4
    8020615e:	fffff097          	auipc	ra,0xfffff
    80206162:	336080e7          	jalr	822(ra) # 80205494 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206166:	02000793          	li	a5,32
    8020616a:	0005071b          	sext.w	a4,a0
    8020616e:	86a6                	mv	a3,s1
    80206170:	4601                	li	a2,0
    80206172:	4585                	li	a1,1
    80206174:	10ca2503          	lw	a0,268(s4)
    80206178:	fffff097          	auipc	ra,0xfffff
    8020617c:	42c080e7          	jalr	1068(ra) # 802055a4 <rw_clus>
}
    80206180:	74aa                	ld	s1,168(sp)
    80206182:	790a                	ld	s2,160(sp)
    80206184:	69ea                	ld	s3,152(sp)
    80206186:	6aaa                	ld	s5,136(sp)
    80206188:	6b0a                	ld	s6,128(sp)
    8020618a:	7be6                	ld	s7,120(sp)
    8020618c:	7d06                	ld	s10,96(sp)
    8020618e:	6de6                	ld	s11,88(sp)
    80206190:	b9cd                	j	80205e82 <emake+0x9a>
                switch (j) {
    80206192:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206196:	2785                	addiw	a5,a5,1
                if (end) {
    80206198:	d581                	beqz	a1,802060a0 <emake+0x2b8>
                    *w++ = 0xff;
    8020619a:	00270813          	addi	a6,a4,2
    8020619e:	86a6                	mv	a3,s1
    802061a0:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802061a2:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    802061a6:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    802061aa:	ff1784e3          	beq	a5,a7,80206192 <emake+0x3aa>
    802061ae:	00678763          	beq	a5,t1,802061bc <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802061b2:	2785                	addiw	a5,a5,1
    802061b4:	efc78fe3          	beq	a5,t3,802060b2 <emake+0x2ca>
    802061b8:	8742                	mv	a4,a6
    802061ba:	bff9                	j	80206198 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    802061bc:	f5043703          	ld	a4,-176(s0)
    802061c0:	bfd9                	j	80206196 <emake+0x3ae>

00000000802061c2 <edup>:
{
    802061c2:	1101                	addi	sp,sp,-32
    802061c4:	ec06                	sd	ra,24(sp)
    802061c6:	e822                	sd	s0,16(sp)
    802061c8:	e426                	sd	s1,8(sp)
    802061ca:	1000                	addi	s0,sp,32
    802061cc:	84aa                	mv	s1,a0
    if (entry != 0) {
    802061ce:	c515                	beqz	a0,802061fa <edup+0x38>
        acquire(&ecache.lock);
    802061d0:	0001a517          	auipc	a0,0x1a
    802061d4:	3e850513          	addi	a0,a0,1000 # 802205b8 <ecache>
    802061d8:	ffffa097          	auipc	ra,0xffffa
    802061dc:	516080e7          	jalr	1302(ra) # 802006ee <acquire>
        entry->ref++;
    802061e0:	1184a783          	lw	a5,280(s1)
    802061e4:	2785                	addiw	a5,a5,1
    802061e6:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802061ea:	0001a517          	auipc	a0,0x1a
    802061ee:	3ce50513          	addi	a0,a0,974 # 802205b8 <ecache>
    802061f2:	ffffa097          	auipc	ra,0xffffa
    802061f6:	550080e7          	jalr	1360(ra) # 80200742 <release>
}
    802061fa:	8526                	mv	a0,s1
    802061fc:	60e2                	ld	ra,24(sp)
    802061fe:	6442                	ld	s0,16(sp)
    80206200:	64a2                	ld	s1,8(sp)
    80206202:	6105                	addi	sp,sp,32
    80206204:	8082                	ret

0000000080206206 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80206206:	11554783          	lbu	a5,277(a0)
    8020620a:	c3e5                	beqz	a5,802062ea <eupdate+0xe4>
{
    8020620c:	711d                	addi	sp,sp,-96
    8020620e:	ec86                	sd	ra,88(sp)
    80206210:	e8a2                	sd	s0,80(sp)
    80206212:	e4a6                	sd	s1,72(sp)
    80206214:	1080                	addi	s0,sp,96
    80206216:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80206218:	11651703          	lh	a4,278(a0)
    8020621c:	4785                	li	a5,1
    8020621e:	00f70763          	beq	a4,a5,8020622c <eupdate+0x26>
}
    80206222:	60e6                	ld	ra,88(sp)
    80206224:	6446                	ld	s0,80(sp)
    80206226:	64a6                	ld	s1,72(sp)
    80206228:	6125                	addi	sp,sp,96
    8020622a:	8082                	ret
    8020622c:	e0ca                	sd	s2,64(sp)
    8020622e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80206230:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80206234:	4601                	li	a2,0
    80206236:	11c52583          	lw	a1,284(a0)
    8020623a:	12053503          	ld	a0,288(a0)
    8020623e:	fffff097          	auipc	ra,0xfffff
    80206242:	256080e7          	jalr	598(ra) # 80205494 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80206246:	1204b803          	ld	a6,288(s1)
    8020624a:	4785                	li	a5,1
    8020624c:	0005071b          	sext.w	a4,a0
    80206250:	fcc40693          	addi	a3,s0,-52
    80206254:	4601                	li	a2,0
    80206256:	4581                	li	a1,0
    80206258:	10c82503          	lw	a0,268(a6)
    8020625c:	fffff097          	auipc	ra,0xfffff
    80206260:	348080e7          	jalr	840(ra) # 802055a4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206264:	fcc42583          	lw	a1,-52(s0)
    80206268:	fbf5f593          	andi	a1,a1,-65
    8020626c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    80206270:	0055959b          	slliw	a1,a1,0x5
    80206274:	11c4a783          	lw	a5,284(s1)
    80206278:	4601                	li	a2,0
    8020627a:	9dbd                	addw	a1,a1,a5
    8020627c:	1204b503          	ld	a0,288(s1)
    80206280:	fffff097          	auipc	ra,0xfffff
    80206284:	214080e7          	jalr	532(ra) # 80205494 <reloc_clus>
    80206288:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020628c:	1204b503          	ld	a0,288(s1)
    80206290:	02000793          	li	a5,32
    80206294:	874e                	mv	a4,s3
    80206296:	fa840913          	addi	s2,s0,-88
    8020629a:	86ca                	mv	a3,s2
    8020629c:	4601                	li	a2,0
    8020629e:	4581                	li	a1,0
    802062a0:	10c52503          	lw	a0,268(a0)
    802062a4:	fffff097          	auipc	ra,0xfffff
    802062a8:	300080e7          	jalr	768(ra) # 802055a4 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802062ac:	1044a783          	lw	a5,260(s1)
    802062b0:	0107d71b          	srliw	a4,a5,0x10
    802062b4:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    802062b8:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    802062bc:	1084a783          	lw	a5,264(s1)
    802062c0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802062c4:	1204b503          	ld	a0,288(s1)
    802062c8:	02000793          	li	a5,32
    802062cc:	874e                	mv	a4,s3
    802062ce:	86ca                	mv	a3,s2
    802062d0:	4601                	li	a2,0
    802062d2:	4585                	li	a1,1
    802062d4:	10c52503          	lw	a0,268(a0)
    802062d8:	fffff097          	auipc	ra,0xfffff
    802062dc:	2cc080e7          	jalr	716(ra) # 802055a4 <rw_clus>
    entry->dirty = 0;
    802062e0:	10048aa3          	sb	zero,277(s1)
    802062e4:	6906                	ld	s2,64(sp)
    802062e6:	79e2                	ld	s3,56(sp)
    802062e8:	bf2d                	j	80206222 <eupdate+0x1c>
    802062ea:	8082                	ret

00000000802062ec <eremove>:
    if (entry->valid != 1) { return; }
    802062ec:	11651703          	lh	a4,278(a0)
    802062f0:	4785                	li	a5,1
    802062f2:	00f70363          	beq	a4,a5,802062f8 <eremove+0xc>
    802062f6:	8082                	ret
{
    802062f8:	715d                	addi	sp,sp,-80
    802062fa:	e486                	sd	ra,72(sp)
    802062fc:	e0a2                	sd	s0,64(sp)
    802062fe:	fc26                	sd	s1,56(sp)
    80206300:	f84a                	sd	s2,48(sp)
    80206302:	f44e                	sd	s3,40(sp)
    80206304:	f052                	sd	s4,32(sp)
    80206306:	ec56                	sd	s5,24(sp)
    80206308:	0880                	addi	s0,sp,80
    8020630a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020630c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80206310:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80206314:	4601                	li	a2,0
    80206316:	85d2                	mv	a1,s4
    80206318:	12053503          	ld	a0,288(a0)
    8020631c:	fffff097          	auipc	ra,0xfffff
    80206320:	178080e7          	jalr	376(ra) # 80205494 <reloc_clus>
    80206324:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80206328:	1209b503          	ld	a0,288(s3)
    8020632c:	4785                	li	a5,1
    8020632e:	8726                	mv	a4,s1
    80206330:	fbc40693          	addi	a3,s0,-68
    80206334:	4601                	li	a2,0
    80206336:	4581                	li	a1,0
    80206338:	10c52503          	lw	a0,268(a0)
    8020633c:	fffff097          	auipc	ra,0xfffff
    80206340:	268080e7          	jalr	616(ra) # 802055a4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206344:	fbc42783          	lw	a5,-68(s0)
    80206348:	fbf7f793          	andi	a5,a5,-65
    8020634c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80206350:	5795                	li	a5,-27
    80206352:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80206356:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80206358:	fbb40a93          	addi	s5,s0,-69
    8020635c:	1209b503          	ld	a0,288(s3)
    80206360:	4785                	li	a5,1
    80206362:	8726                	mv	a4,s1
    80206364:	86d6                	mv	a3,s5
    80206366:	4601                	li	a2,0
    80206368:	4585                	li	a1,1
    8020636a:	10c52503          	lw	a0,268(a0)
    8020636e:	fffff097          	auipc	ra,0xfffff
    80206372:	236080e7          	jalr	566(ra) # 802055a4 <rw_clus>
        off += 32;
    80206376:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    8020637a:	4601                	li	a2,0
    8020637c:	85d2                	mv	a1,s4
    8020637e:	1209b503          	ld	a0,288(s3)
    80206382:	fffff097          	auipc	ra,0xfffff
    80206386:	112080e7          	jalr	274(ra) # 80205494 <reloc_clus>
    8020638a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020638e:	0019079b          	addiw	a5,s2,1
    80206392:	0007891b          	sext.w	s2,a5
    80206396:	fbc42703          	lw	a4,-68(s0)
    8020639a:	fd2771e3          	bgeu	a4,s2,8020635c <eremove+0x70>
    entry->valid = -1;
    8020639e:	57fd                	li	a5,-1
    802063a0:	10f99b23          	sh	a5,278(s3)
}
    802063a4:	60a6                	ld	ra,72(sp)
    802063a6:	6406                	ld	s0,64(sp)
    802063a8:	74e2                	ld	s1,56(sp)
    802063aa:	7942                	ld	s2,48(sp)
    802063ac:	79a2                	ld	s3,40(sp)
    802063ae:	7a02                	ld	s4,32(sp)
    802063b0:	6ae2                	ld	s5,24(sp)
    802063b2:	6161                	addi	sp,sp,80
    802063b4:	8082                	ret

00000000802063b6 <etrunc>:
{
    802063b6:	7179                	addi	sp,sp,-48
    802063b8:	f406                	sd	ra,40(sp)
    802063ba:	f022                	sd	s0,32(sp)
    802063bc:	ec26                	sd	s1,24(sp)
    802063be:	e052                	sd	s4,0(sp)
    802063c0:	1800                	addi	s0,sp,48
    802063c2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802063c4:	10452483          	lw	s1,260(a0)
    802063c8:	ffe4871b          	addiw	a4,s1,-2
    802063cc:	100007b7          	lui	a5,0x10000
    802063d0:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    802063d2:	02e7ea63          	bltu	a5,a4,80206406 <etrunc+0x50>
    802063d6:	e84a                	sd	s2,16(sp)
    802063d8:	e44e                	sd	s3,8(sp)
    802063da:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    802063dc:	0004891b          	sext.w	s2,s1
    802063e0:	8526                	mv	a0,s1
    802063e2:	fffff097          	auipc	ra,0xfffff
    802063e6:	e7c080e7          	jalr	-388(ra) # 8020525e <read_fat>
    802063ea:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    802063ee:	4581                	li	a1,0
    802063f0:	854a                	mv	a0,s2
    802063f2:	fffff097          	auipc	ra,0xfffff
    802063f6:	022080e7          	jalr	34(ra) # 80205414 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802063fa:	ffe4879b          	addiw	a5,s1,-2
    802063fe:	fcf9ffe3          	bgeu	s3,a5,802063dc <etrunc+0x26>
    80206402:	6942                	ld	s2,16(sp)
    80206404:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80206406:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020640a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020640e:	4785                	li	a5,1
    80206410:	10fa0aa3          	sb	a5,277(s4)
}
    80206414:	70a2                	ld	ra,40(sp)
    80206416:	7402                	ld	s0,32(sp)
    80206418:	64e2                	ld	s1,24(sp)
    8020641a:	6a02                	ld	s4,0(sp)
    8020641c:	6145                	addi	sp,sp,48
    8020641e:	8082                	ret

0000000080206420 <elock>:
{
    80206420:	1141                	addi	sp,sp,-16
    80206422:	e406                	sd	ra,8(sp)
    80206424:	e022                	sd	s0,0(sp)
    80206426:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80206428:	cd19                	beqz	a0,80206446 <elock+0x26>
    8020642a:	11852783          	lw	a5,280(a0)
    8020642e:	00f05c63          	blez	a5,80206446 <elock+0x26>
    acquiresleep(&entry->lock);
    80206432:	13850513          	addi	a0,a0,312
    80206436:	ffffd097          	auipc	ra,0xffffd
    8020643a:	2ee080e7          	jalr	750(ra) # 80203724 <acquiresleep>
}
    8020643e:	60a2                	ld	ra,8(sp)
    80206440:	6402                	ld	s0,0(sp)
    80206442:	0141                	addi	sp,sp,16
    80206444:	8082                	ret
        panic("elock");
    80206446:	00004517          	auipc	a0,0x4
    8020644a:	80250513          	addi	a0,a0,-2046 # 80209c48 <etext+0xc48>
    8020644e:	ffffa097          	auipc	ra,0xffffa
    80206452:	cf6080e7          	jalr	-778(ra) # 80200144 <panic>

0000000080206456 <eunlock>:
{
    80206456:	1101                	addi	sp,sp,-32
    80206458:	ec06                	sd	ra,24(sp)
    8020645a:	e822                	sd	s0,16(sp)
    8020645c:	e426                	sd	s1,8(sp)
    8020645e:	e04a                	sd	s2,0(sp)
    80206460:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80206462:	c90d                	beqz	a0,80206494 <eunlock+0x3e>
    80206464:	84aa                	mv	s1,a0
    80206466:	13850913          	addi	s2,a0,312
    8020646a:	854a                	mv	a0,s2
    8020646c:	ffffd097          	auipc	ra,0xffffd
    80206470:	352080e7          	jalr	850(ra) # 802037be <holdingsleep>
    80206474:	c105                	beqz	a0,80206494 <eunlock+0x3e>
    80206476:	1184a783          	lw	a5,280(s1)
    8020647a:	00f05d63          	blez	a5,80206494 <eunlock+0x3e>
    releasesleep(&entry->lock);
    8020647e:	854a                	mv	a0,s2
    80206480:	ffffd097          	auipc	ra,0xffffd
    80206484:	2fa080e7          	jalr	762(ra) # 8020377a <releasesleep>
}
    80206488:	60e2                	ld	ra,24(sp)
    8020648a:	6442                	ld	s0,16(sp)
    8020648c:	64a2                	ld	s1,8(sp)
    8020648e:	6902                	ld	s2,0(sp)
    80206490:	6105                	addi	sp,sp,32
    80206492:	8082                	ret
        panic("eunlock");
    80206494:	00003517          	auipc	a0,0x3
    80206498:	7bc50513          	addi	a0,a0,1980 # 80209c50 <etext+0xc50>
    8020649c:	ffffa097          	auipc	ra,0xffffa
    802064a0:	ca8080e7          	jalr	-856(ra) # 80200144 <panic>

00000000802064a4 <eput>:
{
    802064a4:	1101                	addi	sp,sp,-32
    802064a6:	ec06                	sd	ra,24(sp)
    802064a8:	e822                	sd	s0,16(sp)
    802064aa:	e426                	sd	s1,8(sp)
    802064ac:	1000                	addi	s0,sp,32
    802064ae:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802064b0:	0001a517          	auipc	a0,0x1a
    802064b4:	10850513          	addi	a0,a0,264 # 802205b8 <ecache>
    802064b8:	ffffa097          	auipc	ra,0xffffa
    802064bc:	236080e7          	jalr	566(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802064c0:	0001a797          	auipc	a5,0x1a
    802064c4:	f9078793          	addi	a5,a5,-112 # 80220450 <root>
    802064c8:	00f48a63          	beq	s1,a5,802064dc <eput+0x38>
    802064cc:	11649783          	lh	a5,278(s1)
    802064d0:	c791                	beqz	a5,802064dc <eput+0x38>
    802064d2:	1184a703          	lw	a4,280(s1)
    802064d6:	4785                	li	a5,1
    802064d8:	02f70463          	beq	a4,a5,80206500 <eput+0x5c>
    entry->ref--;
    802064dc:	1184a783          	lw	a5,280(s1)
    802064e0:	37fd                	addiw	a5,a5,-1
    802064e2:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    802064e6:	0001a517          	auipc	a0,0x1a
    802064ea:	0d250513          	addi	a0,a0,210 # 802205b8 <ecache>
    802064ee:	ffffa097          	auipc	ra,0xffffa
    802064f2:	254080e7          	jalr	596(ra) # 80200742 <release>
}
    802064f6:	60e2                	ld	ra,24(sp)
    802064f8:	6442                	ld	s0,16(sp)
    802064fa:	64a2                	ld	s1,8(sp)
    802064fc:	6105                	addi	sp,sp,32
    802064fe:	8082                	ret
    80206500:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80206502:	13848913          	addi	s2,s1,312
    80206506:	854a                	mv	a0,s2
    80206508:	ffffd097          	auipc	ra,0xffffd
    8020650c:	21c080e7          	jalr	540(ra) # 80203724 <acquiresleep>
        entry->next->prev = entry->prev;
    80206510:	1284b703          	ld	a4,296(s1)
    80206514:	1304b783          	ld	a5,304(s1)
    80206518:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020651c:	1284b703          	ld	a4,296(s1)
    80206520:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80206524:	0001a797          	auipc	a5,0x1a
    80206528:	f0478793          	addi	a5,a5,-252 # 80220428 <fat>
    8020652c:	1507b703          	ld	a4,336(a5)
    80206530:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80206534:	0001a697          	auipc	a3,0x1a
    80206538:	f1c68693          	addi	a3,a3,-228 # 80220450 <root>
    8020653c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80206540:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80206544:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80206548:	0001a517          	auipc	a0,0x1a
    8020654c:	07050513          	addi	a0,a0,112 # 802205b8 <ecache>
    80206550:	ffffa097          	auipc	ra,0xffffa
    80206554:	1f2080e7          	jalr	498(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80206558:	11649703          	lh	a4,278(s1)
    8020655c:	57fd                	li	a5,-1
    8020655e:	06f70463          	beq	a4,a5,802065c6 <eput+0x122>
            elock(entry->parent);
    80206562:	1204b503          	ld	a0,288(s1)
    80206566:	00000097          	auipc	ra,0x0
    8020656a:	eba080e7          	jalr	-326(ra) # 80206420 <elock>
            eupdate(entry);
    8020656e:	8526                	mv	a0,s1
    80206570:	00000097          	auipc	ra,0x0
    80206574:	c96080e7          	jalr	-874(ra) # 80206206 <eupdate>
            eunlock(entry->parent);
    80206578:	1204b503          	ld	a0,288(s1)
    8020657c:	00000097          	auipc	ra,0x0
    80206580:	eda080e7          	jalr	-294(ra) # 80206456 <eunlock>
        releasesleep(&entry->lock);
    80206584:	854a                	mv	a0,s2
    80206586:	ffffd097          	auipc	ra,0xffffd
    8020658a:	1f4080e7          	jalr	500(ra) # 8020377a <releasesleep>
        struct dirent *eparent = entry->parent;
    8020658e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80206592:	0001a517          	auipc	a0,0x1a
    80206596:	02650513          	addi	a0,a0,38 # 802205b8 <ecache>
    8020659a:	ffffa097          	auipc	ra,0xffffa
    8020659e:	154080e7          	jalr	340(ra) # 802006ee <acquire>
        entry->ref--;
    802065a2:	1184a783          	lw	a5,280(s1)
    802065a6:	37fd                	addiw	a5,a5,-1
    802065a8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802065ac:	0001a517          	auipc	a0,0x1a
    802065b0:	00c50513          	addi	a0,a0,12 # 802205b8 <ecache>
    802065b4:	ffffa097          	auipc	ra,0xffffa
    802065b8:	18e080e7          	jalr	398(ra) # 80200742 <release>
        if (entry->ref == 0) {
    802065bc:	1184a783          	lw	a5,280(s1)
    802065c0:	cb89                	beqz	a5,802065d2 <eput+0x12e>
    802065c2:	6902                	ld	s2,0(sp)
    802065c4:	bf0d                	j	802064f6 <eput+0x52>
            etrunc(entry);
    802065c6:	8526                	mv	a0,s1
    802065c8:	00000097          	auipc	ra,0x0
    802065cc:	dee080e7          	jalr	-530(ra) # 802063b6 <etrunc>
    802065d0:	bf55                	j	80206584 <eput+0xe0>
            eput(eparent);
    802065d2:	854a                	mv	a0,s2
    802065d4:	00000097          	auipc	ra,0x0
    802065d8:	ed0080e7          	jalr	-304(ra) # 802064a4 <eput>
    802065dc:	6902                	ld	s2,0(sp)
    802065de:	bf21                	j	802064f6 <eput+0x52>

00000000802065e0 <estat>:
{
    802065e0:	1101                	addi	sp,sp,-32
    802065e2:	ec06                	sd	ra,24(sp)
    802065e4:	e822                	sd	s0,16(sp)
    802065e6:	e426                	sd	s1,8(sp)
    802065e8:	e04a                	sd	s2,0(sp)
    802065ea:	1000                	addi	s0,sp,32
    802065ec:	892a                	mv	s2,a0
    802065ee:	84ae                	mv	s1,a1
    strncpy(st->name, de->filename, STAT_MAX_NAME);
    802065f0:	02000613          	li	a2,32
    802065f4:	85aa                	mv	a1,a0
    802065f6:	8526                	mv	a0,s1
    802065f8:	ffffa097          	auipc	ra,0xffffa
    802065fc:	2a0080e7          	jalr	672(ra) # 80200898 <strncpy>
    st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80206600:	10094783          	lbu	a5,256(s2)
    80206604:	8bc1                	andi	a5,a5,16
    80206606:	0017b793          	seqz	a5,a5
    8020660a:	0785                	addi	a5,a5,1
    8020660c:	02f49423          	sh	a5,40(s1)
    st->dev = de->dev;
    80206610:	11494783          	lbu	a5,276(s2)
    80206614:	d0dc                	sw	a5,36(s1)
    st->size = de->file_size;
    80206616:	10896783          	lwu	a5,264(s2)
    8020661a:	f89c                	sd	a5,48(s1)
}
    8020661c:	60e2                	ld	ra,24(sp)
    8020661e:	6442                	ld	s0,16(sp)
    80206620:	64a2                	ld	s1,8(sp)
    80206622:	6902                	ld	s2,0(sp)
    80206624:	6105                	addi	sp,sp,32
    80206626:	8082                	ret

0000000080206628 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80206628:	7119                	addi	sp,sp,-128
    8020662a:	fc86                	sd	ra,120(sp)
    8020662c:	f8a2                	sd	s0,112(sp)
    8020662e:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206630:	10054783          	lbu	a5,256(a0)
    80206634:	8bc1                	andi	a5,a5,16
    80206636:	cf8d                	beqz	a5,80206670 <enext+0x48>
    80206638:	f4a6                	sd	s1,104(sp)
    8020663a:	f0ca                	sd	s2,96(sp)
    8020663c:	ecce                	sd	s3,88(sp)
    8020663e:	e4d6                	sd	s5,72(sp)
    80206640:	892a                	mv	s2,a0
    80206642:	89ae                	mv	s3,a1
    80206644:	84b2                	mv	s1,a2
    80206646:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80206648:	11659783          	lh	a5,278(a1)
    8020664c:	e3b9                	bnez	a5,80206692 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    8020664e:	01f67793          	andi	a5,a2,31
    80206652:	efa9                	bnez	a5,802066ac <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80206654:	11651703          	lh	a4,278(a0)
    80206658:	4785                	li	a5,1
    8020665a:	557d                	li	a0,-1
    8020665c:	06f70563          	beq	a4,a5,802066c6 <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80206660:	74a6                	ld	s1,104(sp)
    80206662:	7906                	ld	s2,96(sp)
    80206664:	69e6                	ld	s3,88(sp)
    80206666:	6aa6                	ld	s5,72(sp)
    80206668:	70e6                	ld	ra,120(sp)
    8020666a:	7446                	ld	s0,112(sp)
    8020666c:	6109                	addi	sp,sp,128
    8020666e:	8082                	ret
    80206670:	f4a6                	sd	s1,104(sp)
    80206672:	f0ca                	sd	s2,96(sp)
    80206674:	ecce                	sd	s3,88(sp)
    80206676:	e8d2                	sd	s4,80(sp)
    80206678:	e4d6                	sd	s5,72(sp)
    8020667a:	e0da                	sd	s6,64(sp)
    8020667c:	fc5e                	sd	s7,56(sp)
    8020667e:	f862                	sd	s8,48(sp)
    80206680:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    80206682:	00003517          	auipc	a0,0x3
    80206686:	5d650513          	addi	a0,a0,1494 # 80209c58 <etext+0xc58>
    8020668a:	ffffa097          	auipc	ra,0xffffa
    8020668e:	aba080e7          	jalr	-1350(ra) # 80200144 <panic>
    80206692:	e8d2                	sd	s4,80(sp)
    80206694:	e0da                	sd	s6,64(sp)
    80206696:	fc5e                	sd	s7,56(sp)
    80206698:	f862                	sd	s8,48(sp)
    8020669a:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    8020669c:	00003517          	auipc	a0,0x3
    802066a0:	5cc50513          	addi	a0,a0,1484 # 80209c68 <etext+0xc68>
    802066a4:	ffffa097          	auipc	ra,0xffffa
    802066a8:	aa0080e7          	jalr	-1376(ra) # 80200144 <panic>
    802066ac:	e8d2                	sd	s4,80(sp)
    802066ae:	e0da                	sd	s6,64(sp)
    802066b0:	fc5e                	sd	s7,56(sp)
    802066b2:	f862                	sd	s8,48(sp)
    802066b4:	f466                	sd	s9,40(sp)
        panic("enext not align");
    802066b6:	00003517          	auipc	a0,0x3
    802066ba:	5c250513          	addi	a0,a0,1474 # 80209c78 <etext+0xc78>
    802066be:	ffffa097          	auipc	ra,0xffffa
    802066c2:	a86080e7          	jalr	-1402(ra) # 80200144 <panic>
    802066c6:	e8d2                	sd	s4,80(sp)
    802066c8:	e0da                	sd	s6,64(sp)
    802066ca:	fc5e                	sd	s7,56(sp)
    802066cc:	f862                	sd	s8,48(sp)
    802066ce:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    802066d0:	10000613          	li	a2,256
    802066d4:	4581                	li	a1,0
    802066d6:	854e                	mv	a0,s3
    802066d8:	ffffa097          	auipc	ra,0xffffa
    802066dc:	0b2080e7          	jalr	178(ra) # 8020078a <memset>
    int cnt = 0;
    802066e0:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802066e2:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    802066e4:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    802066e8:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    802066ec:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    802066ee:	a825                	j	80206726 <enext+0xfe>
            cnt++;
    802066f0:	2b05                	addiw	s6,s6,1
            continue;
    802066f2:	a805                	j	80206722 <enext+0xfa>
            *count = cnt;
    802066f4:	016aa023          	sw	s6,0(s5)
            return 0;
    802066f8:	4501                	li	a0,0
    802066fa:	6a46                	ld	s4,80(sp)
    802066fc:	6b06                	ld	s6,64(sp)
    802066fe:	7be2                	ld	s7,56(sp)
    80206700:	7c42                	ld	s8,48(sp)
    80206702:	7ca2                	ld	s9,40(sp)
    80206704:	bfb1                	j	80206660 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80206706:	fff7079b          	addiw	a5,a4,-1
    8020670a:	0017951b          	slliw	a0,a5,0x1
    8020670e:	9d3d                	addw	a0,a0,a5
    80206710:	0025151b          	slliw	a0,a0,0x2
    80206714:	9d3d                	addw	a0,a0,a5
    80206716:	85d2                	mv	a1,s4
    80206718:	954e                	add	a0,a0,s3
    8020671a:	fffff097          	auipc	ra,0xfffff
    8020671e:	11a080e7          	jalr	282(ra) # 80205834 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206722:	0204849b          	addiw	s1,s1,32
    80206726:	4601                	li	a2,0
    80206728:	85a6                	mv	a1,s1
    8020672a:	854a                	mv	a0,s2
    8020672c:	fffff097          	auipc	ra,0xfffff
    80206730:	d68080e7          	jalr	-664(ra) # 80205494 <reloc_clus>
    80206734:	0b750363          	beq	a0,s7,802067da <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206738:	02000793          	li	a5,32
    8020673c:	0005071b          	sext.w	a4,a0
    80206740:	86d2                	mv	a3,s4
    80206742:	4601                	li	a2,0
    80206744:	4581                	li	a1,0
    80206746:	10c92503          	lw	a0,268(s2)
    8020674a:	fffff097          	auipc	ra,0xfffff
    8020674e:	e5a080e7          	jalr	-422(ra) # 802055a4 <rw_clus>
    80206752:	2501                	sext.w	a0,a0
    80206754:	02000793          	li	a5,32
    80206758:	08f51763          	bne	a0,a5,802067e6 <enext+0x1be>
    8020675c:	f8044783          	lbu	a5,-128(s0)
    80206760:	cbd1                	beqz	a5,802067f4 <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80206762:	f98787e3          	beq	a5,s8,802066f0 <enext+0xc8>
        } else if (cnt) {
    80206766:	f80b17e3          	bnez	s6,802066f4 <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    8020676a:	f8b44703          	lbu	a4,-117(s0)
    8020676e:	01971d63          	bne	a4,s9,80206788 <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80206772:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80206776:	0407f793          	andi	a5,a5,64
    8020677a:	d7d1                	beqz	a5,80206706 <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    8020677c:	0017079b          	addiw	a5,a4,1
    80206780:	00faa023          	sw	a5,0(s5)
                count = 0;
    80206784:	4a81                	li	s5,0
    80206786:	b741                	j	80206706 <enext+0xde>
            if (count) {
    80206788:	000a8c63          	beqz	s5,802067a0 <enext+0x178>
                *count = 1;
    8020678c:	4785                	li	a5,1
    8020678e:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80206792:	f8040593          	addi	a1,s0,-128
    80206796:	854e                	mv	a0,s3
    80206798:	fffff097          	auipc	ra,0xfffff
    8020679c:	09c080e7          	jalr	156(ra) # 80205834 <read_entry_name>
    entry->attribute = d->sne.attr;
    802067a0:	f8b44783          	lbu	a5,-117(s0)
    802067a4:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    802067a8:	f9445783          	lhu	a5,-108(s0)
    802067ac:	0107979b          	slliw	a5,a5,0x10
    802067b0:	f9a45703          	lhu	a4,-102(s0)
    802067b4:	8fd9                	or	a5,a5,a4
    802067b6:	2781                	sext.w	a5,a5
    802067b8:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    802067bc:	f9c42703          	lw	a4,-100(s0)
    802067c0:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    802067c4:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    802067c8:	1009a823          	sw	zero,272(s3)
            return 1;
    802067cc:	4505                	li	a0,1
}
    802067ce:	6a46                	ld	s4,80(sp)
    802067d0:	6b06                	ld	s6,64(sp)
    802067d2:	7be2                	ld	s7,56(sp)
    802067d4:	7c42                	ld	s8,48(sp)
    802067d6:	7ca2                	ld	s9,40(sp)
    802067d8:	b561                	j	80206660 <enext+0x38>
    802067da:	6a46                	ld	s4,80(sp)
    802067dc:	6b06                	ld	s6,64(sp)
    802067de:	7be2                	ld	s7,56(sp)
    802067e0:	7c42                	ld	s8,48(sp)
    802067e2:	7ca2                	ld	s9,40(sp)
    802067e4:	bdb5                	j	80206660 <enext+0x38>
            return -1;
    802067e6:	557d                	li	a0,-1
    802067e8:	6a46                	ld	s4,80(sp)
    802067ea:	6b06                	ld	s6,64(sp)
    802067ec:	7be2                	ld	s7,56(sp)
    802067ee:	7c42                	ld	s8,48(sp)
    802067f0:	7ca2                	ld	s9,40(sp)
    802067f2:	b5bd                	j	80206660 <enext+0x38>
    802067f4:	557d                	li	a0,-1
    802067f6:	6a46                	ld	s4,80(sp)
    802067f8:	6b06                	ld	s6,64(sp)
    802067fa:	7be2                	ld	s7,56(sp)
    802067fc:	7c42                	ld	s8,48(sp)
    802067fe:	7ca2                	ld	s9,40(sp)
    80206800:	b585                	j	80206660 <enext+0x38>

0000000080206802 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80206802:	711d                	addi	sp,sp,-96
    80206804:	ec86                	sd	ra,88(sp)
    80206806:	e8a2                	sd	s0,80(sp)
    80206808:	e4a6                	sd	s1,72(sp)
    8020680a:	e0ca                	sd	s2,64(sp)
    8020680c:	fc4e                	sd	s3,56(sp)
    8020680e:	f456                	sd	s5,40(sp)
    80206810:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206812:	10054783          	lbu	a5,256(a0)
    80206816:	8bc1                	andi	a5,a5,16
    80206818:	cbb1                	beqz	a5,8020686c <dirlookup+0x6a>
    8020681a:	84aa                	mv	s1,a0
    8020681c:	89ae                	mv	s3,a1
    8020681e:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80206820:	0ff00613          	li	a2,255
    80206824:	00003597          	auipc	a1,0x3
    80206828:	47c58593          	addi	a1,a1,1148 # 80209ca0 <etext+0xca0>
    8020682c:	854e                	mv	a0,s3
    8020682e:	ffffa097          	auipc	ra,0xffffa
    80206832:	034080e7          	jalr	52(ra) # 80200862 <strncmp>
    80206836:	c531                	beqz	a0,80206882 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80206838:	0ff00613          	li	a2,255
    8020683c:	00003597          	auipc	a1,0x3
    80206840:	46c58593          	addi	a1,a1,1132 # 80209ca8 <etext+0xca8>
    80206844:	854e                	mv	a0,s3
    80206846:	ffffa097          	auipc	ra,0xffffa
    8020684a:	01c080e7          	jalr	28(ra) # 80200862 <strncmp>
    8020684e:	e125                	bnez	a0,802068ae <dirlookup+0xac>
        if (dp == &root) {
    80206850:	0001a797          	auipc	a5,0x1a
    80206854:	c0078793          	addi	a5,a5,-1024 # 80220450 <root>
    80206858:	04f48463          	beq	s1,a5,802068a0 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    8020685c:	1204b503          	ld	a0,288(s1)
    80206860:	00000097          	auipc	ra,0x0
    80206864:	962080e7          	jalr	-1694(ra) # 802061c2 <edup>
    80206868:	892a                	mv	s2,a0
    8020686a:	a015                	j	8020688e <dirlookup+0x8c>
    8020686c:	f852                	sd	s4,48(sp)
    8020686e:	f05a                	sd	s6,32(sp)
    80206870:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80206872:	00003517          	auipc	a0,0x3
    80206876:	41650513          	addi	a0,a0,1046 # 80209c88 <etext+0xc88>
    8020687a:	ffffa097          	auipc	ra,0xffffa
    8020687e:	8ca080e7          	jalr	-1846(ra) # 80200144 <panic>
        return edup(dp);
    80206882:	8526                	mv	a0,s1
    80206884:	00000097          	auipc	ra,0x0
    80206888:	93e080e7          	jalr	-1730(ra) # 802061c2 <edup>
    8020688c:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    8020688e:	854a                	mv	a0,s2
    80206890:	60e6                	ld	ra,88(sp)
    80206892:	6446                	ld	s0,80(sp)
    80206894:	64a6                	ld	s1,72(sp)
    80206896:	6906                	ld	s2,64(sp)
    80206898:	79e2                	ld	s3,56(sp)
    8020689a:	7aa2                	ld	s5,40(sp)
    8020689c:	6125                	addi	sp,sp,96
    8020689e:	8082                	ret
            return edup(&root);
    802068a0:	853e                	mv	a0,a5
    802068a2:	00000097          	auipc	ra,0x0
    802068a6:	920080e7          	jalr	-1760(ra) # 802061c2 <edup>
    802068aa:	892a                	mv	s2,a0
    802068ac:	b7cd                	j	8020688e <dirlookup+0x8c>
    if (dp->valid != 1) {
    802068ae:	11649703          	lh	a4,278(s1)
    802068b2:	4785                	li	a5,1
        return NULL;
    802068b4:	4901                	li	s2,0
    if (dp->valid != 1) {
    802068b6:	fcf71ce3          	bne	a4,a5,8020688e <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    802068ba:	85ce                	mv	a1,s3
    802068bc:	8526                	mv	a0,s1
    802068be:	fffff097          	auipc	ra,0xfffff
    802068c2:	e60080e7          	jalr	-416(ra) # 8020571e <eget>
    802068c6:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    802068c8:	11651703          	lh	a4,278(a0)
    802068cc:	4785                	li	a5,1
    802068ce:	fcf700e3          	beq	a4,a5,8020688e <dirlookup+0x8c>
    802068d2:	f852                	sd	s4,48(sp)
    802068d4:	f05a                	sd	s6,32(sp)
    802068d6:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    802068d8:	854e                	mv	a0,s3
    802068da:	ffffa097          	auipc	ra,0xffffa
    802068de:	02c080e7          	jalr	44(ra) # 80200906 <strlen>
    int count = 0;
    802068e2:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    802068e6:	4601                	li	a2,0
    802068e8:	4581                	li	a1,0
    802068ea:	8526                	mv	a0,s1
    802068ec:	fffff097          	auipc	ra,0xfffff
    802068f0:	ba8080e7          	jalr	-1112(ra) # 80205494 <reloc_clus>
    uint off = 0;
    802068f4:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    802068f6:	fac40b93          	addi	s7,s0,-84
    802068fa:	5b7d                	li	s6,-1
    802068fc:	86de                	mv	a3,s7
    802068fe:	8652                	mv	a2,s4
    80206900:	85ca                	mv	a1,s2
    80206902:	8526                	mv	a0,s1
    80206904:	00000097          	auipc	ra,0x0
    80206908:	d24080e7          	jalr	-732(ra) # 80206628 <enext>
    8020690c:	05650263          	beq	a0,s6,80206950 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80206910:	0ff00613          	li	a2,255
    80206914:	85ca                	mv	a1,s2
    80206916:	854e                	mv	a0,s3
    80206918:	ffffa097          	auipc	ra,0xffffa
    8020691c:	f4a080e7          	jalr	-182(ra) # 80200862 <strncmp>
    80206920:	c901                	beqz	a0,80206930 <dirlookup+0x12e>
        off += count << 5;
    80206922:	fac42783          	lw	a5,-84(s0)
    80206926:	0057979b          	slliw	a5,a5,0x5
    8020692a:	01478a3b          	addw	s4,a5,s4
    8020692e:	b7f9                	j	802068fc <dirlookup+0xfa>
            ep->parent = edup(dp);
    80206930:	8526                	mv	a0,s1
    80206932:	00000097          	auipc	ra,0x0
    80206936:	890080e7          	jalr	-1904(ra) # 802061c2 <edup>
    8020693a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    8020693e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80206942:	4785                	li	a5,1
    80206944:	10f91b23          	sh	a5,278(s2)
            return ep;
    80206948:	7a42                	ld	s4,48(sp)
    8020694a:	7b02                	ld	s6,32(sp)
    8020694c:	6be2                	ld	s7,24(sp)
    8020694e:	b781                	j	8020688e <dirlookup+0x8c>
    if (poff) {
    80206950:	000a8463          	beqz	s5,80206958 <dirlookup+0x156>
        *poff = off;
    80206954:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80206958:	854a                	mv	a0,s2
    8020695a:	00000097          	auipc	ra,0x0
    8020695e:	b4a080e7          	jalr	-1206(ra) # 802064a4 <eput>
    return NULL;
    80206962:	4901                	li	s2,0
    80206964:	7a42                	ld	s4,48(sp)
    80206966:	7b02                	ld	s6,32(sp)
    80206968:	6be2                	ld	s7,24(sp)
    8020696a:	b715                	j	8020688e <dirlookup+0x8c>

000000008020696c <ealloc>:
{
    8020696c:	715d                	addi	sp,sp,-80
    8020696e:	e486                	sd	ra,72(sp)
    80206970:	e0a2                	sd	s0,64(sp)
    80206972:	f84a                	sd	s2,48(sp)
    80206974:	0880                	addi	s0,sp,80
    80206976:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80206978:	10054783          	lbu	a5,256(a0)
    8020697c:	8bc1                	andi	a5,a5,16
    8020697e:	cba1                	beqz	a5,802069ce <ealloc+0x62>
    80206980:	fc26                	sd	s1,56(sp)
    80206982:	f052                	sd	s4,32(sp)
    80206984:	852e                	mv	a0,a1
    80206986:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206988:	11691703          	lh	a4,278(s2)
    8020698c:	4785                	li	a5,1
        return NULL;
    8020698e:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80206990:	02f71763          	bne	a4,a5,802069be <ealloc+0x52>
    80206994:	f44e                	sd	s3,40(sp)
    80206996:	fffff097          	auipc	ra,0xfffff
    8020699a:	392080e7          	jalr	914(ra) # 80205d28 <formatname>
    8020699e:	89aa                	mv	s3,a0
    802069a0:	10050c63          	beqz	a0,80206ab8 <ealloc+0x14c>
    uint off = 0;
    802069a4:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    802069a8:	fbc40613          	addi	a2,s0,-68
    802069ac:	85aa                	mv	a1,a0
    802069ae:	854a                	mv	a0,s2
    802069b0:	00000097          	auipc	ra,0x0
    802069b4:	e52080e7          	jalr	-430(ra) # 80206802 <dirlookup>
    802069b8:	84aa                	mv	s1,a0
    802069ba:	c515                	beqz	a0,802069e6 <ealloc+0x7a>
    802069bc:	79a2                	ld	s3,40(sp)
}
    802069be:	8526                	mv	a0,s1
    802069c0:	74e2                	ld	s1,56(sp)
    802069c2:	7a02                	ld	s4,32(sp)
    802069c4:	60a6                	ld	ra,72(sp)
    802069c6:	6406                	ld	s0,64(sp)
    802069c8:	7942                	ld	s2,48(sp)
    802069ca:	6161                	addi	sp,sp,80
    802069cc:	8082                	ret
    802069ce:	fc26                	sd	s1,56(sp)
    802069d0:	f44e                	sd	s3,40(sp)
    802069d2:	f052                	sd	s4,32(sp)
    802069d4:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    802069d6:	00003517          	auipc	a0,0x3
    802069da:	2da50513          	addi	a0,a0,730 # 80209cb0 <etext+0xcb0>
    802069de:	ffff9097          	auipc	ra,0xffff9
    802069e2:	766080e7          	jalr	1894(ra) # 80200144 <panic>
    802069e6:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    802069e8:	85ce                	mv	a1,s3
    802069ea:	854a                	mv	a0,s2
    802069ec:	fffff097          	auipc	ra,0xfffff
    802069f0:	d32080e7          	jalr	-718(ra) # 8020571e <eget>
    802069f4:	84aa                	mv	s1,a0
    elock(ep);
    802069f6:	00000097          	auipc	ra,0x0
    802069fa:	a2a080e7          	jalr	-1494(ra) # 80206420 <elock>
    ep->attribute = attr;
    802069fe:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80206a02:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80206a06:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80206a0a:	854a                	mv	a0,s2
    80206a0c:	fffff097          	auipc	ra,0xfffff
    80206a10:	7b6080e7          	jalr	1974(ra) # 802061c2 <edup>
    80206a14:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80206a18:	fbc42a83          	lw	s5,-68(s0)
    80206a1c:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80206a20:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80206a24:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80206a28:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80206a2c:	0ff00613          	li	a2,255
    80206a30:	85ce                	mv	a1,s3
    80206a32:	8526                	mv	a0,s1
    80206a34:	ffffa097          	auipc	ra,0xffffa
    80206a38:	e64080e7          	jalr	-412(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80206a3c:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80206a40:	47c1                	li	a5,16
    80206a42:	02fa0a63          	beq	s4,a5,80206a76 <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80206a46:	1004c783          	lbu	a5,256(s1)
    80206a4a:	0207e793          	ori	a5,a5,32
    80206a4e:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80206a52:	8656                	mv	a2,s5
    80206a54:	85a6                	mv	a1,s1
    80206a56:	854a                	mv	a0,s2
    80206a58:	fffff097          	auipc	ra,0xfffff
    80206a5c:	390080e7          	jalr	912(ra) # 80205de8 <emake>
    ep->valid = 1;
    80206a60:	4785                	li	a5,1
    80206a62:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80206a66:	8526                	mv	a0,s1
    80206a68:	00000097          	auipc	ra,0x0
    80206a6c:	9ee080e7          	jalr	-1554(ra) # 80206456 <eunlock>
    return ep;
    80206a70:	79a2                	ld	s3,40(sp)
    80206a72:	6ae2                	ld	s5,24(sp)
    80206a74:	b7a9                	j	802069be <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80206a76:	1004c783          	lbu	a5,256(s1)
    80206a7a:	0107e793          	ori	a5,a5,16
    80206a7e:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80206a82:	11494503          	lbu	a0,276(s2)
    80206a86:	fffff097          	auipc	ra,0xfffff
    80206a8a:	84e080e7          	jalr	-1970(ra) # 802052d4 <alloc_clus>
    80206a8e:	2501                	sext.w	a0,a0
    80206a90:	10a4a223          	sw	a0,260(s1)
    80206a94:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80206a98:	4601                	li	a2,0
    80206a9a:	85a6                	mv	a1,s1
    80206a9c:	8526                	mv	a0,s1
    80206a9e:	fffff097          	auipc	ra,0xfffff
    80206aa2:	34a080e7          	jalr	842(ra) # 80205de8 <emake>
        emake(ep, dp, 32);
    80206aa6:	02000613          	li	a2,32
    80206aaa:	85ca                	mv	a1,s2
    80206aac:	8526                	mv	a0,s1
    80206aae:	fffff097          	auipc	ra,0xfffff
    80206ab2:	33a080e7          	jalr	826(ra) # 80205de8 <emake>
    80206ab6:	bf71                	j	80206a52 <ealloc+0xe6>
        return NULL;
    80206ab8:	84aa                	mv	s1,a0
    80206aba:	79a2                	ld	s3,40(sp)
    80206abc:	b709                	j	802069be <ealloc+0x52>

0000000080206abe <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80206abe:	715d                	addi	sp,sp,-80
    80206ac0:	e486                	sd	ra,72(sp)
    80206ac2:	e0a2                	sd	s0,64(sp)
    80206ac4:	fc26                	sd	s1,56(sp)
    80206ac6:	f44e                	sd	s3,40(sp)
    80206ac8:	ec56                	sd	s5,24(sp)
    80206aca:	e85a                	sd	s6,16(sp)
    80206acc:	0880                	addi	s0,sp,80
    80206ace:	84aa                	mv	s1,a0
    80206ad0:	8b2e                	mv	s6,a1
    80206ad2:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80206ad4:	00054783          	lbu	a5,0(a0)
    80206ad8:	02f00713          	li	a4,47
    80206adc:	02e78a63          	beq	a5,a4,80206b10 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80206ae0:	4981                	li	s3,0
    } else if (*path != '\0') {
    80206ae2:	c7a5                	beqz	a5,80206b4a <lookup_path+0x8c>
    80206ae4:	f84a                	sd	s2,48(sp)
    80206ae6:	f052                	sd	s4,32(sp)
    80206ae8:	e45e                	sd	s7,8(sp)
    80206aea:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80206aec:	ffffb097          	auipc	ra,0xffffb
    80206af0:	fa2080e7          	jalr	-94(ra) # 80201a8e <myproc>
    80206af4:	15853503          	ld	a0,344(a0)
    80206af8:	fffff097          	auipc	ra,0xfffff
    80206afc:	6ca080e7          	jalr	1738(ra) # 802061c2 <edup>
    80206b00:	89aa                	mv	s3,a0
    while (*path == '/') {
    80206b02:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80206b06:	0ff00b93          	li	s7,255
    80206b0a:	0ff00c13          	li	s8,255
    80206b0e:	a8f5                	j	80206c0a <lookup_path+0x14c>
    80206b10:	f84a                	sd	s2,48(sp)
    80206b12:	f052                	sd	s4,32(sp)
    80206b14:	e45e                	sd	s7,8(sp)
    80206b16:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80206b18:	0001a517          	auipc	a0,0x1a
    80206b1c:	93850513          	addi	a0,a0,-1736 # 80220450 <root>
    80206b20:	fffff097          	auipc	ra,0xfffff
    80206b24:	6a2080e7          	jalr	1698(ra) # 802061c2 <edup>
    80206b28:	89aa                	mv	s3,a0
    80206b2a:	bfe1                	j	80206b02 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80206b2c:	854e                	mv	a0,s3
    80206b2e:	00000097          	auipc	ra,0x0
    80206b32:	928080e7          	jalr	-1752(ra) # 80206456 <eunlock>
            eput(entry);
    80206b36:	854e                	mv	a0,s3
    80206b38:	00000097          	auipc	ra,0x0
    80206b3c:	96c080e7          	jalr	-1684(ra) # 802064a4 <eput>
            return NULL;
    80206b40:	4981                	li	s3,0
    80206b42:	7942                	ld	s2,48(sp)
    80206b44:	7a02                	ld	s4,32(sp)
    80206b46:	6ba2                	ld	s7,8(sp)
    80206b48:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80206b4a:	854e                	mv	a0,s3
    80206b4c:	60a6                	ld	ra,72(sp)
    80206b4e:	6406                	ld	s0,64(sp)
    80206b50:	74e2                	ld	s1,56(sp)
    80206b52:	79a2                	ld	s3,40(sp)
    80206b54:	6ae2                	ld	s5,24(sp)
    80206b56:	6b42                	ld	s6,16(sp)
    80206b58:	6161                	addi	sp,sp,80
    80206b5a:	8082                	ret
            eunlock(entry);
    80206b5c:	854e                	mv	a0,s3
    80206b5e:	00000097          	auipc	ra,0x0
    80206b62:	8f8080e7          	jalr	-1800(ra) # 80206456 <eunlock>
            return entry;
    80206b66:	7942                	ld	s2,48(sp)
    80206b68:	7a02                	ld	s4,32(sp)
    80206b6a:	6ba2                	ld	s7,8(sp)
    80206b6c:	6c02                	ld	s8,0(sp)
    80206b6e:	bff1                	j	80206b4a <lookup_path+0x8c>
            eunlock(entry);
    80206b70:	854e                	mv	a0,s3
    80206b72:	00000097          	auipc	ra,0x0
    80206b76:	8e4080e7          	jalr	-1820(ra) # 80206456 <eunlock>
            eput(entry);
    80206b7a:	854e                	mv	a0,s3
    80206b7c:	00000097          	auipc	ra,0x0
    80206b80:	928080e7          	jalr	-1752(ra) # 802064a4 <eput>
            return NULL;
    80206b84:	89d2                	mv	s3,s4
    80206b86:	7942                	ld	s2,48(sp)
    80206b88:	7a02                	ld	s4,32(sp)
    80206b8a:	6ba2                	ld	s7,8(sp)
    80206b8c:	6c02                	ld	s8,0(sp)
    80206b8e:	bf75                	j	80206b4a <lookup_path+0x8c>
    int len = path - s;
    80206b90:	40b487b3          	sub	a5,s1,a1
    80206b94:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80206b96:	2781                	sext.w	a5,a5
    80206b98:	00fbd363          	bge	s7,a5,80206b9e <lookup_path+0xe0>
    80206b9c:	8662                	mv	a2,s8
    80206b9e:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80206ba2:	97d6                	add	a5,a5,s5
    80206ba4:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80206ba8:	2601                	sext.w	a2,a2
    80206baa:	8556                	mv	a0,s5
    80206bac:	ffffa097          	auipc	ra,0xffffa
    80206bb0:	c3a080e7          	jalr	-966(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80206bb4:	0004c783          	lbu	a5,0(s1)
    80206bb8:	01279763          	bne	a5,s2,80206bc6 <lookup_path+0x108>
        path++;
    80206bbc:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206bbe:	0004c783          	lbu	a5,0(s1)
    80206bc2:	ff278de3          	beq	a5,s2,80206bbc <lookup_path+0xfe>
        elock(entry);
    80206bc6:	854e                	mv	a0,s3
    80206bc8:	00000097          	auipc	ra,0x0
    80206bcc:	858080e7          	jalr	-1960(ra) # 80206420 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80206bd0:	1009c783          	lbu	a5,256(s3)
    80206bd4:	8bc1                	andi	a5,a5,16
    80206bd6:	dbb9                	beqz	a5,80206b2c <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80206bd8:	000b0563          	beqz	s6,80206be2 <lookup_path+0x124>
    80206bdc:	0004c783          	lbu	a5,0(s1)
    80206be0:	dfb5                	beqz	a5,80206b5c <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80206be2:	4601                	li	a2,0
    80206be4:	85d6                	mv	a1,s5
    80206be6:	854e                	mv	a0,s3
    80206be8:	00000097          	auipc	ra,0x0
    80206bec:	c1a080e7          	jalr	-998(ra) # 80206802 <dirlookup>
    80206bf0:	8a2a                	mv	s4,a0
    80206bf2:	dd3d                	beqz	a0,80206b70 <lookup_path+0xb2>
        eunlock(entry);
    80206bf4:	854e                	mv	a0,s3
    80206bf6:	00000097          	auipc	ra,0x0
    80206bfa:	860080e7          	jalr	-1952(ra) # 80206456 <eunlock>
        eput(entry);
    80206bfe:	854e                	mv	a0,s3
    80206c00:	00000097          	auipc	ra,0x0
    80206c04:	8a4080e7          	jalr	-1884(ra) # 802064a4 <eput>
        entry = next;
    80206c08:	89d2                	mv	s3,s4
    while (*path == '/') {
    80206c0a:	0004c783          	lbu	a5,0(s1)
    80206c0e:	05279463          	bne	a5,s2,80206c56 <lookup_path+0x198>
        path++;
    80206c12:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206c14:	0004c783          	lbu	a5,0(s1)
    80206c18:	ff278de3          	beq	a5,s2,80206c12 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80206c1c:	cb99                	beqz	a5,80206c32 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206c1e:	85a6                	mv	a1,s1
    80206c20:	f72788e3          	beq	a5,s2,80206b90 <lookup_path+0xd2>
    80206c24:	d7b5                	beqz	a5,80206b90 <lookup_path+0xd2>
        path++;
    80206c26:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80206c28:	0004c783          	lbu	a5,0(s1)
    80206c2c:	ff279ce3          	bne	a5,s2,80206c24 <lookup_path+0x166>
    80206c30:	b785                	j	80206b90 <lookup_path+0xd2>
    if (parent) {
    80206c32:	000b1763          	bnez	s6,80206c40 <lookup_path+0x182>
    80206c36:	7942                	ld	s2,48(sp)
    80206c38:	7a02                	ld	s4,32(sp)
    80206c3a:	6ba2                	ld	s7,8(sp)
    80206c3c:	6c02                	ld	s8,0(sp)
    80206c3e:	b731                	j	80206b4a <lookup_path+0x8c>
        eput(entry);
    80206c40:	854e                	mv	a0,s3
    80206c42:	00000097          	auipc	ra,0x0
    80206c46:	862080e7          	jalr	-1950(ra) # 802064a4 <eput>
        return NULL;
    80206c4a:	4981                	li	s3,0
    80206c4c:	7942                	ld	s2,48(sp)
    80206c4e:	7a02                	ld	s4,32(sp)
    80206c50:	6ba2                	ld	s7,8(sp)
    80206c52:	6c02                	ld	s8,0(sp)
    80206c54:	bddd                	j	80206b4a <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80206c56:	dff1                	beqz	a5,80206c32 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206c58:	0004c783          	lbu	a5,0(s1)
    80206c5c:	85a6                	mv	a1,s1
    80206c5e:	b7d9                	j	80206c24 <lookup_path+0x166>

0000000080206c60 <ename>:

struct dirent *ename(char *path)
{
    80206c60:	716d                	addi	sp,sp,-272
    80206c62:	e606                	sd	ra,264(sp)
    80206c64:	e222                	sd	s0,256(sp)
    80206c66:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80206c68:	ef040613          	addi	a2,s0,-272
    80206c6c:	4581                	li	a1,0
    80206c6e:	00000097          	auipc	ra,0x0
    80206c72:	e50080e7          	jalr	-432(ra) # 80206abe <lookup_path>
}
    80206c76:	60b2                	ld	ra,264(sp)
    80206c78:	6412                	ld	s0,256(sp)
    80206c7a:	6151                	addi	sp,sp,272
    80206c7c:	8082                	ret

0000000080206c7e <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80206c7e:	1141                	addi	sp,sp,-16
    80206c80:	e406                	sd	ra,8(sp)
    80206c82:	e022                	sd	s0,0(sp)
    80206c84:	0800                	addi	s0,sp,16
    80206c86:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80206c88:	4585                	li	a1,1
    80206c8a:	00000097          	auipc	ra,0x0
    80206c8e:	e34080e7          	jalr	-460(ra) # 80206abe <lookup_path>
}
    80206c92:	60a2                	ld	ra,8(sp)
    80206c94:	6402                	ld	s0,0(sp)
    80206c96:	0141                	addi	sp,sp,16
    80206c98:	8082                	ret

0000000080206c9a <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80206c9a:	1141                	addi	sp,sp,-16
    80206c9c:	e422                	sd	s0,8(sp)
    80206c9e:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80206ca0:	00fc37b7          	lui	a5,0xfc3
    80206ca4:	07ba                	slli	a5,a5,0xe
    80206ca6:	4705                	li	a4,1
    80206ca8:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80206caa:	00fc37b7          	lui	a5,0xfc3
    80206cae:	07ba                	slli	a5,a5,0xe
    80206cb0:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80206cb2:	6422                	ld	s0,8(sp)
    80206cb4:	0141                	addi	sp,sp,16
    80206cb6:	8082                	ret

0000000080206cb8 <plicinithart>:

void
plicinithart(void)
{
    80206cb8:	1141                	addi	sp,sp,-16
    80206cba:	e406                	sd	ra,8(sp)
    80206cbc:	e022                	sd	s0,0(sp)
    80206cbe:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206cc0:	ffffb097          	auipc	ra,0xffffb
    80206cc4:	da2080e7          	jalr	-606(ra) # 80201a62 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80206cc8:	0085171b          	slliw	a4,a0,0x8
    80206ccc:	01f867b7          	lui	a5,0x1f86
    80206cd0:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80206cd2:	07b6                	slli	a5,a5,0xd
    80206cd4:	97ba                	add	a5,a5,a4
    80206cd6:	40200713          	li	a4,1026
    80206cda:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80206cde:	00d5151b          	slliw	a0,a0,0xd
    80206ce2:	03f0c7b7          	lui	a5,0x3f0c
    80206ce6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206cea:	07b2                	slli	a5,a5,0xc
    80206cec:	97aa                	add	a5,a5,a0
    80206cee:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80206cf2:	60a2                	ld	ra,8(sp)
    80206cf4:	6402                	ld	s0,0(sp)
    80206cf6:	0141                	addi	sp,sp,16
    80206cf8:	8082                	ret

0000000080206cfa <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80206cfa:	1141                	addi	sp,sp,-16
    80206cfc:	e406                	sd	ra,8(sp)
    80206cfe:	e022                	sd	s0,0(sp)
    80206d00:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206d02:	ffffb097          	auipc	ra,0xffffb
    80206d06:	d60080e7          	jalr	-672(ra) # 80201a62 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80206d0a:	00d5151b          	slliw	a0,a0,0xd
    80206d0e:	03f0c7b7          	lui	a5,0x3f0c
    80206d12:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206d16:	07b2                	slli	a5,a5,0xc
    80206d18:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80206d1a:	43c8                	lw	a0,4(a5)
    80206d1c:	60a2                	ld	ra,8(sp)
    80206d1e:	6402                	ld	s0,0(sp)
    80206d20:	0141                	addi	sp,sp,16
    80206d22:	8082                	ret

0000000080206d24 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80206d24:	1101                	addi	sp,sp,-32
    80206d26:	ec06                	sd	ra,24(sp)
    80206d28:	e822                	sd	s0,16(sp)
    80206d2a:	e426                	sd	s1,8(sp)
    80206d2c:	1000                	addi	s0,sp,32
    80206d2e:	84aa                	mv	s1,a0
  int hart = cpuid();
    80206d30:	ffffb097          	auipc	ra,0xffffb
    80206d34:	d32080e7          	jalr	-718(ra) # 80201a62 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80206d38:	00d5151b          	slliw	a0,a0,0xd
    80206d3c:	03f0c7b7          	lui	a5,0x3f0c
    80206d40:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206d44:	07b2                	slli	a5,a5,0xc
    80206d46:	97aa                	add	a5,a5,a0
    80206d48:	c3c4                	sw	s1,4(a5)
  #endif
}
    80206d4a:	60e2                	ld	ra,24(sp)
    80206d4c:	6442                	ld	s0,16(sp)
    80206d4e:	64a2                	ld	s1,8(sp)
    80206d50:	6105                	addi	sp,sp,32
    80206d52:	8082                	ret

0000000080206d54 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80206d54:	715d                	addi	sp,sp,-80
    80206d56:	e486                	sd	ra,72(sp)
    80206d58:	e0a2                	sd	s0,64(sp)
    80206d5a:	fc26                	sd	s1,56(sp)
    80206d5c:	f84a                	sd	s2,48(sp)
    80206d5e:	f44e                	sd	s3,40(sp)
    80206d60:	f052                	sd	s4,32(sp)
    80206d62:	0880                	addi	s0,sp,80
    80206d64:	8a2a                	mv	s4,a0
    80206d66:	84ae                	mv	s1,a1
    80206d68:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80206d6a:	0001e517          	auipc	a0,0x1e
    80206d6e:	eb650513          	addi	a0,a0,-330 # 80224c20 <cons>
    80206d72:	ffffa097          	auipc	ra,0xffffa
    80206d76:	97c080e7          	jalr	-1668(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80206d7a:	05305263          	blez	s3,80206dbe <consolewrite+0x6a>
    80206d7e:	ec56                	sd	s5,24(sp)
    80206d80:	e85a                	sd	s6,16(sp)
    80206d82:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80206d84:	fbf40b13          	addi	s6,s0,-65
    80206d88:	5afd                	li	s5,-1
    80206d8a:	4685                	li	a3,1
    80206d8c:	8626                	mv	a2,s1
    80206d8e:	85d2                	mv	a1,s4
    80206d90:	855a                	mv	a0,s6
    80206d92:	ffffc097          	auipc	ra,0xffffc
    80206d96:	802080e7          	jalr	-2046(ra) # 80202594 <either_copyin>
    80206d9a:	03550463          	beq	a0,s5,80206dc2 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80206d9e:	fbf44503          	lbu	a0,-65(s0)
    80206da2:	4581                	li	a1,0
    80206da4:	4601                	li	a2,0
    80206da6:	4681                	li	a3,0
    80206da8:	4885                	li	a7,1
    80206daa:	00000073          	ecall
  for(i = 0; i < n; i++){
    80206dae:	2905                	addiw	s2,s2,1
    80206db0:	0485                	addi	s1,s1,1
    80206db2:	fd299ce3          	bne	s3,s2,80206d8a <consolewrite+0x36>
    80206db6:	894e                	mv	s2,s3
    80206db8:	6ae2                	ld	s5,24(sp)
    80206dba:	6b42                	ld	s6,16(sp)
    80206dbc:	a029                	j	80206dc6 <consolewrite+0x72>
    80206dbe:	4901                	li	s2,0
    80206dc0:	a019                	j	80206dc6 <consolewrite+0x72>
    80206dc2:	6ae2                	ld	s5,24(sp)
    80206dc4:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80206dc6:	0001e517          	auipc	a0,0x1e
    80206dca:	e5a50513          	addi	a0,a0,-422 # 80224c20 <cons>
    80206dce:	ffffa097          	auipc	ra,0xffffa
    80206dd2:	974080e7          	jalr	-1676(ra) # 80200742 <release>

  return i;
}
    80206dd6:	854a                	mv	a0,s2
    80206dd8:	60a6                	ld	ra,72(sp)
    80206dda:	6406                	ld	s0,64(sp)
    80206ddc:	74e2                	ld	s1,56(sp)
    80206dde:	7942                	ld	s2,48(sp)
    80206de0:	79a2                	ld	s3,40(sp)
    80206de2:	7a02                	ld	s4,32(sp)
    80206de4:	6161                	addi	sp,sp,80
    80206de6:	8082                	ret

0000000080206de8 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80206de8:	711d                	addi	sp,sp,-96
    80206dea:	ec86                	sd	ra,88(sp)
    80206dec:	e8a2                	sd	s0,80(sp)
    80206dee:	e4a6                	sd	s1,72(sp)
    80206df0:	e0ca                	sd	s2,64(sp)
    80206df2:	fc4e                	sd	s3,56(sp)
    80206df4:	f852                	sd	s4,48(sp)
    80206df6:	f456                	sd	s5,40(sp)
    80206df8:	f05a                	sd	s6,32(sp)
    80206dfa:	1080                	addi	s0,sp,96
    80206dfc:	8aaa                	mv	s5,a0
    80206dfe:	8a2e                	mv	s4,a1
    80206e00:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80206e02:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80206e06:	0001e517          	auipc	a0,0x1e
    80206e0a:	e1a50513          	addi	a0,a0,-486 # 80224c20 <cons>
    80206e0e:	ffffa097          	auipc	ra,0xffffa
    80206e12:	8e0080e7          	jalr	-1824(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80206e16:	0001e497          	auipc	s1,0x1e
    80206e1a:	e0a48493          	addi	s1,s1,-502 # 80224c20 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80206e1e:	0001e917          	auipc	s2,0x1e
    80206e22:	e9a90913          	addi	s2,s2,-358 # 80224cb8 <cons+0x98>
  while(n > 0){
    80206e26:	0d305463          	blez	s3,80206eee <consoleread+0x106>
    while(cons.r == cons.w){
    80206e2a:	0984a783          	lw	a5,152(s1)
    80206e2e:	09c4a703          	lw	a4,156(s1)
    80206e32:	0af71963          	bne	a4,a5,80206ee4 <consoleread+0xfc>
      if(myproc()->killed){
    80206e36:	ffffb097          	auipc	ra,0xffffb
    80206e3a:	c58080e7          	jalr	-936(ra) # 80201a8e <myproc>
    80206e3e:	591c                	lw	a5,48(a0)
    80206e40:	e7ad                	bnez	a5,80206eaa <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80206e42:	85a6                	mv	a1,s1
    80206e44:	854a                	mv	a0,s2
    80206e46:	ffffb097          	auipc	ra,0xffffb
    80206e4a:	4c2080e7          	jalr	1218(ra) # 80202308 <sleep>
    while(cons.r == cons.w){
    80206e4e:	0984a783          	lw	a5,152(s1)
    80206e52:	09c4a703          	lw	a4,156(s1)
    80206e56:	fef700e3          	beq	a4,a5,80206e36 <consoleread+0x4e>
    80206e5a:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    80206e5c:	0001e717          	auipc	a4,0x1e
    80206e60:	dc470713          	addi	a4,a4,-572 # 80224c20 <cons>
    80206e64:	0017869b          	addiw	a3,a5,1
    80206e68:	08d72c23          	sw	a3,152(a4)
    80206e6c:	07f7f693          	andi	a3,a5,127
    80206e70:	9736                	add	a4,a4,a3
    80206e72:	01874703          	lbu	a4,24(a4)
    80206e76:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    80206e7a:	4691                	li	a3,4
    80206e7c:	04db8a63          	beq	s7,a3,80206ed0 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80206e80:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80206e84:	4685                	li	a3,1
    80206e86:	faf40613          	addi	a2,s0,-81
    80206e8a:	85d2                	mv	a1,s4
    80206e8c:	8556                	mv	a0,s5
    80206e8e:	ffffb097          	auipc	ra,0xffffb
    80206e92:	6d0080e7          	jalr	1744(ra) # 8020255e <either_copyout>
    80206e96:	57fd                	li	a5,-1
    80206e98:	04f50a63          	beq	a0,a5,80206eec <consoleread+0x104>
      break;

    dst++;
    80206e9c:	0a05                	addi	s4,s4,1
    --n;
    80206e9e:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80206ea0:	47a9                	li	a5,10
    80206ea2:	06fb8163          	beq	s7,a5,80206f04 <consoleread+0x11c>
    80206ea6:	6be2                	ld	s7,24(sp)
    80206ea8:	bfbd                	j	80206e26 <consoleread+0x3e>
        release(&cons.lock);
    80206eaa:	0001e517          	auipc	a0,0x1e
    80206eae:	d7650513          	addi	a0,a0,-650 # 80224c20 <cons>
    80206eb2:	ffffa097          	auipc	ra,0xffffa
    80206eb6:	890080e7          	jalr	-1904(ra) # 80200742 <release>
        return -1;
    80206eba:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80206ebc:	60e6                	ld	ra,88(sp)
    80206ebe:	6446                	ld	s0,80(sp)
    80206ec0:	64a6                	ld	s1,72(sp)
    80206ec2:	6906                	ld	s2,64(sp)
    80206ec4:	79e2                	ld	s3,56(sp)
    80206ec6:	7a42                	ld	s4,48(sp)
    80206ec8:	7aa2                	ld	s5,40(sp)
    80206eca:	7b02                	ld	s6,32(sp)
    80206ecc:	6125                	addi	sp,sp,96
    80206ece:	8082                	ret
      if(n < target){
    80206ed0:	0009871b          	sext.w	a4,s3
    80206ed4:	01677a63          	bgeu	a4,s6,80206ee8 <consoleread+0x100>
        cons.r--;
    80206ed8:	0001e717          	auipc	a4,0x1e
    80206edc:	def72023          	sw	a5,-544(a4) # 80224cb8 <cons+0x98>
    80206ee0:	6be2                	ld	s7,24(sp)
    80206ee2:	a031                	j	80206eee <consoleread+0x106>
    80206ee4:	ec5e                	sd	s7,24(sp)
    80206ee6:	bf9d                	j	80206e5c <consoleread+0x74>
    80206ee8:	6be2                	ld	s7,24(sp)
    80206eea:	a011                	j	80206eee <consoleread+0x106>
    80206eec:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80206eee:	0001e517          	auipc	a0,0x1e
    80206ef2:	d3250513          	addi	a0,a0,-718 # 80224c20 <cons>
    80206ef6:	ffffa097          	auipc	ra,0xffffa
    80206efa:	84c080e7          	jalr	-1972(ra) # 80200742 <release>
  return target - n;
    80206efe:	413b053b          	subw	a0,s6,s3
    80206f02:	bf6d                	j	80206ebc <consoleread+0xd4>
    80206f04:	6be2                	ld	s7,24(sp)
    80206f06:	b7e5                	j	80206eee <consoleread+0x106>

0000000080206f08 <consputc>:
void consputc(int c) {
    80206f08:	1141                	addi	sp,sp,-16
    80206f0a:	e422                	sd	s0,8(sp)
    80206f0c:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80206f0e:	10000793          	li	a5,256
    80206f12:	00f50b63          	beq	a0,a5,80206f28 <consputc+0x20>
    80206f16:	4581                	li	a1,0
    80206f18:	4601                	li	a2,0
    80206f1a:	4681                	li	a3,0
    80206f1c:	4885                	li	a7,1
    80206f1e:	00000073          	ecall
}
    80206f22:	6422                	ld	s0,8(sp)
    80206f24:	0141                	addi	sp,sp,16
    80206f26:	8082                	ret
    80206f28:	4521                	li	a0,8
    80206f2a:	4581                	li	a1,0
    80206f2c:	4601                	li	a2,0
    80206f2e:	4681                	li	a3,0
    80206f30:	4885                	li	a7,1
    80206f32:	00000073          	ecall
    80206f36:	02000513          	li	a0,32
    80206f3a:	00000073          	ecall
    80206f3e:	4521                	li	a0,8
    80206f40:	00000073          	ecall
}
    80206f44:	bff9                	j	80206f22 <consputc+0x1a>

0000000080206f46 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80206f46:	1101                	addi	sp,sp,-32
    80206f48:	ec06                	sd	ra,24(sp)
    80206f4a:	e822                	sd	s0,16(sp)
    80206f4c:	e426                	sd	s1,8(sp)
    80206f4e:	1000                	addi	s0,sp,32
    80206f50:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80206f52:	0001e517          	auipc	a0,0x1e
    80206f56:	cce50513          	addi	a0,a0,-818 # 80224c20 <cons>
    80206f5a:	ffff9097          	auipc	ra,0xffff9
    80206f5e:	794080e7          	jalr	1940(ra) # 802006ee <acquire>

  switch(c){
    80206f62:	47d5                	li	a5,21
    80206f64:	0af48563          	beq	s1,a5,8020700e <consoleintr+0xc8>
    80206f68:	0297c963          	blt	a5,s1,80206f9a <consoleintr+0x54>
    80206f6c:	47a1                	li	a5,8
    80206f6e:	0ef48c63          	beq	s1,a5,80207066 <consoleintr+0x120>
    80206f72:	47c1                	li	a5,16
    80206f74:	10f49f63          	bne	s1,a5,80207092 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    80206f78:	ffffb097          	auipc	ra,0xffffb
    80206f7c:	650080e7          	jalr	1616(ra) # 802025c8 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80206f80:	0001e517          	auipc	a0,0x1e
    80206f84:	ca050513          	addi	a0,a0,-864 # 80224c20 <cons>
    80206f88:	ffff9097          	auipc	ra,0xffff9
    80206f8c:	7ba080e7          	jalr	1978(ra) # 80200742 <release>
}
    80206f90:	60e2                	ld	ra,24(sp)
    80206f92:	6442                	ld	s0,16(sp)
    80206f94:	64a2                	ld	s1,8(sp)
    80206f96:	6105                	addi	sp,sp,32
    80206f98:	8082                	ret
  switch(c){
    80206f9a:	07f00793          	li	a5,127
    80206f9e:	0cf48463          	beq	s1,a5,80207066 <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80206fa2:	0001e717          	auipc	a4,0x1e
    80206fa6:	c7e70713          	addi	a4,a4,-898 # 80224c20 <cons>
    80206faa:	0a072783          	lw	a5,160(a4)
    80206fae:	09872703          	lw	a4,152(a4)
    80206fb2:	9f99                	subw	a5,a5,a4
    80206fb4:	07f00713          	li	a4,127
    80206fb8:	fcf764e3          	bltu	a4,a5,80206f80 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    80206fbc:	47b5                	li	a5,13
    80206fbe:	0cf48d63          	beq	s1,a5,80207098 <consoleintr+0x152>
      consputc(c);
    80206fc2:	8526                	mv	a0,s1
    80206fc4:	00000097          	auipc	ra,0x0
    80206fc8:	f44080e7          	jalr	-188(ra) # 80206f08 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80206fcc:	0001e797          	auipc	a5,0x1e
    80206fd0:	c5478793          	addi	a5,a5,-940 # 80224c20 <cons>
    80206fd4:	0a07a703          	lw	a4,160(a5)
    80206fd8:	0017069b          	addiw	a3,a4,1
    80206fdc:	0006861b          	sext.w	a2,a3
    80206fe0:	0ad7a023          	sw	a3,160(a5)
    80206fe4:	07f77713          	andi	a4,a4,127
    80206fe8:	97ba                	add	a5,a5,a4
    80206fea:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    80206fee:	47a9                	li	a5,10
    80206ff0:	0cf48b63          	beq	s1,a5,802070c6 <consoleintr+0x180>
    80206ff4:	4791                	li	a5,4
    80206ff6:	0cf48863          	beq	s1,a5,802070c6 <consoleintr+0x180>
    80206ffa:	0001e797          	auipc	a5,0x1e
    80206ffe:	cbe7a783          	lw	a5,-834(a5) # 80224cb8 <cons+0x98>
    80207002:	0807879b          	addiw	a5,a5,128
    80207006:	f6f61de3          	bne	a2,a5,80206f80 <consoleintr+0x3a>
    8020700a:	863e                	mv	a2,a5
    8020700c:	a86d                	j	802070c6 <consoleintr+0x180>
    8020700e:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80207010:	0001e717          	auipc	a4,0x1e
    80207014:	c1070713          	addi	a4,a4,-1008 # 80224c20 <cons>
    80207018:	0a072783          	lw	a5,160(a4)
    8020701c:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207020:	0001e497          	auipc	s1,0x1e
    80207024:	c0048493          	addi	s1,s1,-1024 # 80224c20 <cons>
    while(cons.e != cons.w &&
    80207028:	4929                	li	s2,10
    8020702a:	02f70a63          	beq	a4,a5,8020705e <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020702e:	37fd                	addiw	a5,a5,-1
    80207030:	07f7f713          	andi	a4,a5,127
    80207034:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80207036:	01874703          	lbu	a4,24(a4)
    8020703a:	03270463          	beq	a4,s2,80207062 <consoleintr+0x11c>
      cons.e--;
    8020703e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80207042:	10000513          	li	a0,256
    80207046:	00000097          	auipc	ra,0x0
    8020704a:	ec2080e7          	jalr	-318(ra) # 80206f08 <consputc>
    while(cons.e != cons.w &&
    8020704e:	0a04a783          	lw	a5,160(s1)
    80207052:	09c4a703          	lw	a4,156(s1)
    80207056:	fcf71ce3          	bne	a4,a5,8020702e <consoleintr+0xe8>
    8020705a:	6902                	ld	s2,0(sp)
    8020705c:	b715                	j	80206f80 <consoleintr+0x3a>
    8020705e:	6902                	ld	s2,0(sp)
    80207060:	b705                	j	80206f80 <consoleintr+0x3a>
    80207062:	6902                	ld	s2,0(sp)
    80207064:	bf31                	j	80206f80 <consoleintr+0x3a>
    if(cons.e != cons.w){
    80207066:	0001e717          	auipc	a4,0x1e
    8020706a:	bba70713          	addi	a4,a4,-1094 # 80224c20 <cons>
    8020706e:	0a072783          	lw	a5,160(a4)
    80207072:	09c72703          	lw	a4,156(a4)
    80207076:	f0f705e3          	beq	a4,a5,80206f80 <consoleintr+0x3a>
      cons.e--;
    8020707a:	37fd                	addiw	a5,a5,-1
    8020707c:	0001e717          	auipc	a4,0x1e
    80207080:	c4f72223          	sw	a5,-956(a4) # 80224cc0 <cons+0xa0>
      consputc(BACKSPACE);
    80207084:	10000513          	li	a0,256
    80207088:	00000097          	auipc	ra,0x0
    8020708c:	e80080e7          	jalr	-384(ra) # 80206f08 <consputc>
    80207090:	bdc5                	j	80206f80 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80207092:	ee0487e3          	beqz	s1,80206f80 <consoleintr+0x3a>
    80207096:	b731                	j	80206fa2 <consoleintr+0x5c>
      consputc(c);
    80207098:	4529                	li	a0,10
    8020709a:	00000097          	auipc	ra,0x0
    8020709e:	e6e080e7          	jalr	-402(ra) # 80206f08 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802070a2:	0001e797          	auipc	a5,0x1e
    802070a6:	b7e78793          	addi	a5,a5,-1154 # 80224c20 <cons>
    802070aa:	0a07a703          	lw	a4,160(a5)
    802070ae:	0017069b          	addiw	a3,a4,1
    802070b2:	0006861b          	sext.w	a2,a3
    802070b6:	0ad7a023          	sw	a3,160(a5)
    802070ba:	07f77713          	andi	a4,a4,127
    802070be:	97ba                	add	a5,a5,a4
    802070c0:	4729                	li	a4,10
    802070c2:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802070c6:	0001e797          	auipc	a5,0x1e
    802070ca:	bec7ab23          	sw	a2,-1034(a5) # 80224cbc <cons+0x9c>
        wakeup(&cons.r);
    802070ce:	0001e517          	auipc	a0,0x1e
    802070d2:	bea50513          	addi	a0,a0,-1046 # 80224cb8 <cons+0x98>
    802070d6:	ffffb097          	auipc	ra,0xffffb
    802070da:	3ae080e7          	jalr	942(ra) # 80202484 <wakeup>
    802070de:	b54d                	j	80206f80 <consoleintr+0x3a>

00000000802070e0 <consoleinit>:

void
consoleinit(void)
{
    802070e0:	1101                	addi	sp,sp,-32
    802070e2:	ec06                	sd	ra,24(sp)
    802070e4:	e822                	sd	s0,16(sp)
    802070e6:	e426                	sd	s1,8(sp)
    802070e8:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    802070ea:	0001e497          	auipc	s1,0x1e
    802070ee:	b3648493          	addi	s1,s1,-1226 # 80224c20 <cons>
    802070f2:	00003597          	auipc	a1,0x3
    802070f6:	bce58593          	addi	a1,a1,-1074 # 80209cc0 <etext+0xcc0>
    802070fa:	8526                	mv	a0,s1
    802070fc:	ffff9097          	auipc	ra,0xffff9
    80207100:	5ae080e7          	jalr	1454(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    80207104:	0804ac23          	sw	zero,152(s1)
    80207108:	0804ae23          	sw	zero,156(s1)
    8020710c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80207110:	00007797          	auipc	a5,0x7
    80207114:	a987b783          	ld	a5,-1384(a5) # 8020dba8 <_GLOBAL_OFFSET_TABLE_+0x58>
    80207118:	00000717          	auipc	a4,0x0
    8020711c:	cd070713          	addi	a4,a4,-816 # 80206de8 <consoleread>
    80207120:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207122:	00000717          	auipc	a4,0x0
    80207126:	c3270713          	addi	a4,a4,-974 # 80206d54 <consolewrite>
    8020712a:	ef98                	sd	a4,24(a5)
}
    8020712c:	60e2                	ld	ra,24(sp)
    8020712e:	6442                	ld	s0,16(sp)
    80207130:	64a2                	ld	s1,8(sp)
    80207132:	6105                	addi	sp,sp,32
    80207134:	8082                	ret

0000000080207136 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80207136:	1141                	addi	sp,sp,-16
    80207138:	e406                	sd	ra,8(sp)
    8020713a:	e022                	sd	s0,0(sp)
    8020713c:	0800                	addi	s0,sp,16
  if(i >= NUM)
    8020713e:	479d                	li	a5,7
    80207140:	04a7cb63          	blt	a5,a0,80207196 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80207144:	0001e717          	auipc	a4,0x1e
    80207148:	ebc70713          	addi	a4,a4,-324 # 80225000 <disk>
    8020714c:	972a                	add	a4,a4,a0
    8020714e:	6789                	lui	a5,0x2
    80207150:	97ba                	add	a5,a5,a4
    80207152:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80207156:	eba1                	bnez	a5,802071a6 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80207158:	00451713          	slli	a4,a0,0x4
    8020715c:	00020797          	auipc	a5,0x20
    80207160:	ea47b783          	ld	a5,-348(a5) # 80227000 <disk+0x2000>
    80207164:	97ba                	add	a5,a5,a4
    80207166:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    8020716a:	0001e717          	auipc	a4,0x1e
    8020716e:	e9670713          	addi	a4,a4,-362 # 80225000 <disk>
    80207172:	972a                	add	a4,a4,a0
    80207174:	6789                	lui	a5,0x2
    80207176:	97ba                	add	a5,a5,a4
    80207178:	4705                	li	a4,1
    8020717a:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    8020717e:	00020517          	auipc	a0,0x20
    80207182:	e9a50513          	addi	a0,a0,-358 # 80227018 <disk+0x2018>
    80207186:	ffffb097          	auipc	ra,0xffffb
    8020718a:	2fe080e7          	jalr	766(ra) # 80202484 <wakeup>
}
    8020718e:	60a2                	ld	ra,8(sp)
    80207190:	6402                	ld	s0,0(sp)
    80207192:	0141                	addi	sp,sp,16
    80207194:	8082                	ret
    panic("virtio_disk_intr 1");
    80207196:	00003517          	auipc	a0,0x3
    8020719a:	b3250513          	addi	a0,a0,-1230 # 80209cc8 <etext+0xcc8>
    8020719e:	ffff9097          	auipc	ra,0xffff9
    802071a2:	fa6080e7          	jalr	-90(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    802071a6:	00003517          	auipc	a0,0x3
    802071aa:	b3a50513          	addi	a0,a0,-1222 # 80209ce0 <etext+0xce0>
    802071ae:	ffff9097          	auipc	ra,0xffff9
    802071b2:	f96080e7          	jalr	-106(ra) # 80200144 <panic>

00000000802071b6 <virtio_disk_init>:
{
    802071b6:	1141                	addi	sp,sp,-16
    802071b8:	e406                	sd	ra,8(sp)
    802071ba:	e022                	sd	s0,0(sp)
    802071bc:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802071be:	00003597          	auipc	a1,0x3
    802071c2:	b3a58593          	addi	a1,a1,-1222 # 80209cf8 <etext+0xcf8>
    802071c6:	00020517          	auipc	a0,0x20
    802071ca:	ee250513          	addi	a0,a0,-286 # 802270a8 <disk+0x20a8>
    802071ce:	ffff9097          	auipc	ra,0xffff9
    802071d2:	4dc080e7          	jalr	1244(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802071d6:	03f107b7          	lui	a5,0x3f10
    802071da:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802071dc:	07b2                	slli	a5,a5,0xc
    802071de:	4398                	lw	a4,0(a5)
    802071e0:	2701                	sext.w	a4,a4
    802071e2:	747277b7          	lui	a5,0x74727
    802071e6:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    802071ea:	12f71563          	bne	a4,a5,80207314 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    802071ee:	03f107b7          	lui	a5,0x3f10
    802071f2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802071f4:	07b2                	slli	a5,a5,0xc
    802071f6:	0791                	addi	a5,a5,4
    802071f8:	439c                	lw	a5,0(a5)
    802071fa:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    802071fc:	4705                	li	a4,1
    802071fe:	10e79b63          	bne	a5,a4,80207314 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207202:	03f107b7          	lui	a5,0x3f10
    80207206:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207208:	07b2                	slli	a5,a5,0xc
    8020720a:	07a1                	addi	a5,a5,8
    8020720c:	439c                	lw	a5,0(a5)
    8020720e:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207210:	4709                	li	a4,2
    80207212:	10e79163          	bne	a5,a4,80207314 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80207216:	03f107b7          	lui	a5,0x3f10
    8020721a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020721c:	07b2                	slli	a5,a5,0xc
    8020721e:	47d8                	lw	a4,12(a5)
    80207220:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207222:	554d47b7          	lui	a5,0x554d4
    80207226:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020722a:	0ef71563          	bne	a4,a5,80207314 <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020722e:	03f107b7          	lui	a5,0x3f10
    80207232:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207234:	07b2                	slli	a5,a5,0xc
    80207236:	4705                	li	a4,1
    80207238:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020723a:	470d                	li	a4,3
    8020723c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8020723e:	03f10737          	lui	a4,0x3f10
    80207242:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207244:	0732                	slli	a4,a4,0xc
    80207246:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80207248:	c7ffe737          	lui	a4,0xc7ffe
    8020724c:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dd675f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80207250:	8ef9                	and	a3,a3,a4
    80207252:	03f10737          	lui	a4,0x3f10
    80207256:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207258:	0732                	slli	a4,a4,0xc
    8020725a:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020725c:	472d                	li	a4,11
    8020725e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207260:	473d                	li	a4,15
    80207262:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80207264:	03f107b7          	lui	a5,0x3f10
    80207268:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020726a:	07b2                	slli	a5,a5,0xc
    8020726c:	6705                	lui	a4,0x1
    8020726e:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80207270:	03f107b7          	lui	a5,0x3f10
    80207274:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207276:	07b2                	slli	a5,a5,0xc
    80207278:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    8020727c:	03f107b7          	lui	a5,0x3f10
    80207280:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207282:	07b2                	slli	a5,a5,0xc
    80207284:	03478793          	addi	a5,a5,52
    80207288:	439c                	lw	a5,0(a5)
    8020728a:	2781                	sext.w	a5,a5
  if(max == 0)
    8020728c:	cfc1                	beqz	a5,80207324 <virtio_disk_init+0x16e>
  if(max < NUM)
    8020728e:	471d                	li	a4,7
    80207290:	0af77263          	bgeu	a4,a5,80207334 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80207294:	03f107b7          	lui	a5,0x3f10
    80207298:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020729a:	07b2                	slli	a5,a5,0xc
    8020729c:	4721                	li	a4,8
    8020729e:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    802072a0:	6609                	lui	a2,0x2
    802072a2:	4581                	li	a1,0
    802072a4:	0001e517          	auipc	a0,0x1e
    802072a8:	d5c50513          	addi	a0,a0,-676 # 80225000 <disk>
    802072ac:	ffff9097          	auipc	ra,0xffff9
    802072b0:	4de080e7          	jalr	1246(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802072b4:	0001e697          	auipc	a3,0x1e
    802072b8:	d4c68693          	addi	a3,a3,-692 # 80225000 <disk>
    802072bc:	00c6d713          	srli	a4,a3,0xc
    802072c0:	2701                	sext.w	a4,a4
    802072c2:	03f107b7          	lui	a5,0x3f10
    802072c6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802072c8:	07b2                	slli	a5,a5,0xc
    802072ca:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    802072cc:	00020797          	auipc	a5,0x20
    802072d0:	d3478793          	addi	a5,a5,-716 # 80227000 <disk+0x2000>
    802072d4:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    802072d6:	0001e717          	auipc	a4,0x1e
    802072da:	daa70713          	addi	a4,a4,-598 # 80225080 <disk+0x80>
    802072de:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    802072e0:	0001f717          	auipc	a4,0x1f
    802072e4:	d2070713          	addi	a4,a4,-736 # 80226000 <disk+0x1000>
    802072e8:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    802072ea:	4705                	li	a4,1
    802072ec:	00e78c23          	sb	a4,24(a5)
    802072f0:	00e78ca3          	sb	a4,25(a5)
    802072f4:	00e78d23          	sb	a4,26(a5)
    802072f8:	00e78da3          	sb	a4,27(a5)
    802072fc:	00e78e23          	sb	a4,28(a5)
    80207300:	00e78ea3          	sb	a4,29(a5)
    80207304:	00e78f23          	sb	a4,30(a5)
    80207308:	00e78fa3          	sb	a4,31(a5)
}
    8020730c:	60a2                	ld	ra,8(sp)
    8020730e:	6402                	ld	s0,0(sp)
    80207310:	0141                	addi	sp,sp,16
    80207312:	8082                	ret
    panic("could not find virtio disk");
    80207314:	00003517          	auipc	a0,0x3
    80207318:	9f450513          	addi	a0,a0,-1548 # 80209d08 <etext+0xd08>
    8020731c:	ffff9097          	auipc	ra,0xffff9
    80207320:	e28080e7          	jalr	-472(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207324:	00003517          	auipc	a0,0x3
    80207328:	a0450513          	addi	a0,a0,-1532 # 80209d28 <etext+0xd28>
    8020732c:	ffff9097          	auipc	ra,0xffff9
    80207330:	e18080e7          	jalr	-488(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80207334:	00003517          	auipc	a0,0x3
    80207338:	a1450513          	addi	a0,a0,-1516 # 80209d48 <etext+0xd48>
    8020733c:	ffff9097          	auipc	ra,0xffff9
    80207340:	e08080e7          	jalr	-504(ra) # 80200144 <panic>

0000000080207344 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80207344:	7119                	addi	sp,sp,-128
    80207346:	fc86                	sd	ra,120(sp)
    80207348:	f8a2                	sd	s0,112(sp)
    8020734a:	f4a6                	sd	s1,104(sp)
    8020734c:	f0ca                	sd	s2,96(sp)
    8020734e:	ecce                	sd	s3,88(sp)
    80207350:	e8d2                	sd	s4,80(sp)
    80207352:	e4d6                	sd	s5,72(sp)
    80207354:	e0da                	sd	s6,64(sp)
    80207356:	fc5e                	sd	s7,56(sp)
    80207358:	f862                	sd	s8,48(sp)
    8020735a:	f466                	sd	s9,40(sp)
    8020735c:	0100                	addi	s0,sp,128
    8020735e:	8a2a                	mv	s4,a0
    80207360:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80207362:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    80207366:	00020517          	auipc	a0,0x20
    8020736a:	d4250513          	addi	a0,a0,-702 # 802270a8 <disk+0x20a8>
    8020736e:	ffff9097          	auipc	ra,0xffff9
    80207372:	380080e7          	jalr	896(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    80207376:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    80207378:	44a1                	li	s1,8
      disk.free[i] = 0;
    8020737a:	0001eb97          	auipc	s7,0x1e
    8020737e:	c86b8b93          	addi	s7,s7,-890 # 80225000 <disk>
    80207382:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    80207384:	4a8d                	li	s5,3
    80207386:	a88d                	j	802073f8 <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    80207388:	00fb8733          	add	a4,s7,a5
    8020738c:	975a                	add	a4,a4,s6
    8020738e:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80207392:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    80207394:	0207c563          	bltz	a5,802073be <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    80207398:	2905                	addiw	s2,s2,1
    8020739a:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    8020739c:	19590f63          	beq	s2,s5,8020753a <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    802073a0:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    802073a2:	00020717          	auipc	a4,0x20
    802073a6:	c7670713          	addi	a4,a4,-906 # 80227018 <disk+0x2018>
    802073aa:	87ce                	mv	a5,s3
    if(disk.free[i]){
    802073ac:	00074683          	lbu	a3,0(a4)
    802073b0:	fee1                	bnez	a3,80207388 <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    802073b2:	2785                	addiw	a5,a5,1
    802073b4:	0705                	addi	a4,a4,1
    802073b6:	fe979be3          	bne	a5,s1,802073ac <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    802073ba:	57fd                	li	a5,-1
    802073bc:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802073be:	03205163          	blez	s2,802073e0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802073c2:	f9042503          	lw	a0,-112(s0)
    802073c6:	00000097          	auipc	ra,0x0
    802073ca:	d70080e7          	jalr	-656(ra) # 80207136 <free_desc>
      for(int j = 0; j < i; j++)
    802073ce:	4785                	li	a5,1
    802073d0:	0127d863          	bge	a5,s2,802073e0 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802073d4:	f9442503          	lw	a0,-108(s0)
    802073d8:	00000097          	auipc	ra,0x0
    802073dc:	d5e080e7          	jalr	-674(ra) # 80207136 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    802073e0:	00020597          	auipc	a1,0x20
    802073e4:	cc858593          	addi	a1,a1,-824 # 802270a8 <disk+0x20a8>
    802073e8:	00020517          	auipc	a0,0x20
    802073ec:	c3050513          	addi	a0,a0,-976 # 80227018 <disk+0x2018>
    802073f0:	ffffb097          	auipc	ra,0xffffb
    802073f4:	f18080e7          	jalr	-232(ra) # 80202308 <sleep>
  for(int i = 0; i < 3; i++){
    802073f8:	f9040613          	addi	a2,s0,-112
    802073fc:	894e                	mv	s2,s3
    802073fe:	b74d                	j	802073a0 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80207400:	00020717          	auipc	a4,0x20
    80207404:	c0073703          	ld	a4,-1024(a4) # 80227000 <disk+0x2000>
    80207408:	973e                	add	a4,a4,a5
    8020740a:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    8020740e:	0001e517          	auipc	a0,0x1e
    80207412:	bf250513          	addi	a0,a0,-1038 # 80225000 <disk>
    80207416:	00020717          	auipc	a4,0x20
    8020741a:	bea70713          	addi	a4,a4,-1046 # 80227000 <disk+0x2000>
    8020741e:	6314                	ld	a3,0(a4)
    80207420:	96be                	add	a3,a3,a5
    80207422:	00c6d603          	lhu	a2,12(a3)
    80207426:	00166613          	ori	a2,a2,1
    8020742a:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020742e:	f9842683          	lw	a3,-104(s0)
    80207432:	6310                	ld	a2,0(a4)
    80207434:	97b2                	add	a5,a5,a2
    80207436:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    8020743a:	20048613          	addi	a2,s1,512
    8020743e:	0612                	slli	a2,a2,0x4
    80207440:	962a                	add	a2,a2,a0
    80207442:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80207446:	00469793          	slli	a5,a3,0x4
    8020744a:	630c                	ld	a1,0(a4)
    8020744c:	95be                	add	a1,a1,a5
    8020744e:	6689                	lui	a3,0x2
    80207450:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80207454:	96ce                	add	a3,a3,s3
    80207456:	96aa                	add	a3,a3,a0
    80207458:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    8020745a:	6314                	ld	a3,0(a4)
    8020745c:	96be                	add	a3,a3,a5
    8020745e:	4585                	li	a1,1
    80207460:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80207462:	6314                	ld	a3,0(a4)
    80207464:	96be                	add	a3,a3,a5
    80207466:	4509                	li	a0,2
    80207468:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    8020746c:	6314                	ld	a3,0(a4)
    8020746e:	97b6                	add	a5,a5,a3
    80207470:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80207474:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    80207478:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    8020747c:	6714                	ld	a3,8(a4)
    8020747e:	0026d783          	lhu	a5,2(a3)
    80207482:	8b9d                	andi	a5,a5,7
    80207484:	0789                	addi	a5,a5,2
    80207486:	0786                	slli	a5,a5,0x1
    80207488:	96be                	add	a3,a3,a5
    8020748a:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    8020748e:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    80207492:	6718                	ld	a4,8(a4)
    80207494:	00275783          	lhu	a5,2(a4)
    80207498:	2785                	addiw	a5,a5,1
    8020749a:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    8020749e:	03f107b7          	lui	a5,0x3f10
    802074a2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074a4:	07b2                	slli	a5,a5,0xc
    802074a6:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    802074aa:	004a2783          	lw	a5,4(s4)
    802074ae:	02b79163          	bne	a5,a1,802074d0 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    802074b2:	00020917          	auipc	s2,0x20
    802074b6:	bf690913          	addi	s2,s2,-1034 # 802270a8 <disk+0x20a8>
  while(b->disk == 1) {
    802074ba:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802074bc:	85ca                	mv	a1,s2
    802074be:	8552                	mv	a0,s4
    802074c0:	ffffb097          	auipc	ra,0xffffb
    802074c4:	e48080e7          	jalr	-440(ra) # 80202308 <sleep>
  while(b->disk == 1) {
    802074c8:	004a2783          	lw	a5,4(s4)
    802074cc:	fe9788e3          	beq	a5,s1,802074bc <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    802074d0:	f9042483          	lw	s1,-112(s0)
    802074d4:	20048713          	addi	a4,s1,512
    802074d8:	0712                	slli	a4,a4,0x4
    802074da:	0001e797          	auipc	a5,0x1e
    802074de:	b2678793          	addi	a5,a5,-1242 # 80225000 <disk>
    802074e2:	97ba                	add	a5,a5,a4
    802074e4:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    802074e8:	00020917          	auipc	s2,0x20
    802074ec:	b1890913          	addi	s2,s2,-1256 # 80227000 <disk+0x2000>
    802074f0:	a019                	j	802074f6 <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    802074f2:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    802074f6:	8526                	mv	a0,s1
    802074f8:	00000097          	auipc	ra,0x0
    802074fc:	c3e080e7          	jalr	-962(ra) # 80207136 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207500:	0492                	slli	s1,s1,0x4
    80207502:	00093783          	ld	a5,0(s2)
    80207506:	97a6                	add	a5,a5,s1
    80207508:	00c7d703          	lhu	a4,12(a5)
    8020750c:	8b05                	andi	a4,a4,1
    8020750e:	f375                	bnez	a4,802074f2 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80207510:	00020517          	auipc	a0,0x20
    80207514:	b9850513          	addi	a0,a0,-1128 # 802270a8 <disk+0x20a8>
    80207518:	ffff9097          	auipc	ra,0xffff9
    8020751c:	22a080e7          	jalr	554(ra) # 80200742 <release>
}
    80207520:	70e6                	ld	ra,120(sp)
    80207522:	7446                	ld	s0,112(sp)
    80207524:	74a6                	ld	s1,104(sp)
    80207526:	7906                	ld	s2,96(sp)
    80207528:	69e6                	ld	s3,88(sp)
    8020752a:	6a46                	ld	s4,80(sp)
    8020752c:	6aa6                	ld	s5,72(sp)
    8020752e:	6b06                	ld	s6,64(sp)
    80207530:	7be2                	ld	s7,56(sp)
    80207532:	7c42                	ld	s8,48(sp)
    80207534:	7ca2                	ld	s9,40(sp)
    80207536:	6109                	addi	sp,sp,128
    80207538:	8082                	ret
  if(write)
    8020753a:	018037b3          	snez	a5,s8
    8020753e:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80207542:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80207546:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    8020754a:	ffffa097          	auipc	ra,0xffffa
    8020754e:	544080e7          	jalr	1348(ra) # 80201a8e <myproc>
    80207552:	f9042483          	lw	s1,-112(s0)
    80207556:	00449993          	slli	s3,s1,0x4
    8020755a:	00020917          	auipc	s2,0x20
    8020755e:	aa690913          	addi	s2,s2,-1370 # 80227000 <disk+0x2000>
    80207562:	00093a83          	ld	s5,0(s2)
    80207566:	9ace                	add	s5,s5,s3
    80207568:	f8040593          	addi	a1,s0,-128
    8020756c:	6d28                	ld	a0,88(a0)
    8020756e:	ffff9097          	auipc	ra,0xffff9
    80207572:	6a2080e7          	jalr	1698(ra) # 80200c10 <kwalkaddr>
    80207576:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    8020757a:	00093783          	ld	a5,0(s2)
    8020757e:	97ce                	add	a5,a5,s3
    80207580:	4741                	li	a4,16
    80207582:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80207584:	00093783          	ld	a5,0(s2)
    80207588:	97ce                	add	a5,a5,s3
    8020758a:	4705                	li	a4,1
    8020758c:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    80207590:	f9442783          	lw	a5,-108(s0)
    80207594:	00093703          	ld	a4,0(s2)
    80207598:	974e                	add	a4,a4,s3
    8020759a:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    8020759e:	0792                	slli	a5,a5,0x4
    802075a0:	00093703          	ld	a4,0(s2)
    802075a4:	973e                	add	a4,a4,a5
    802075a6:	058a0693          	addi	a3,s4,88
    802075aa:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    802075ac:	00093703          	ld	a4,0(s2)
    802075b0:	973e                	add	a4,a4,a5
    802075b2:	20000693          	li	a3,512
    802075b6:	c714                	sw	a3,8(a4)
  if(write)
    802075b8:	e40c14e3          	bnez	s8,80207400 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    802075bc:	00020717          	auipc	a4,0x20
    802075c0:	a4473703          	ld	a4,-1468(a4) # 80227000 <disk+0x2000>
    802075c4:	973e                	add	a4,a4,a5
    802075c6:	4689                	li	a3,2
    802075c8:	00d71623          	sh	a3,12(a4)
    802075cc:	b589                	j	8020740e <virtio_disk_rw+0xca>

00000000802075ce <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802075ce:	1101                	addi	sp,sp,-32
    802075d0:	ec06                	sd	ra,24(sp)
    802075d2:	e822                	sd	s0,16(sp)
    802075d4:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    802075d6:	00020517          	auipc	a0,0x20
    802075da:	ad250513          	addi	a0,a0,-1326 # 802270a8 <disk+0x20a8>
    802075de:	ffff9097          	auipc	ra,0xffff9
    802075e2:	110080e7          	jalr	272(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802075e6:	00020717          	auipc	a4,0x20
    802075ea:	a1a70713          	addi	a4,a4,-1510 # 80227000 <disk+0x2000>
    802075ee:	02075783          	lhu	a5,32(a4)
    802075f2:	6b18                	ld	a4,16(a4)
    802075f4:	00275683          	lhu	a3,2(a4)
    802075f8:	8ebd                	xor	a3,a3,a5
    802075fa:	8a9d                	andi	a3,a3,7
    802075fc:	ceb9                	beqz	a3,8020765a <virtio_disk_intr+0x8c>
    802075fe:	e426                	sd	s1,8(sp)
    80207600:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80207602:	0001e917          	auipc	s2,0x1e
    80207606:	9fe90913          	addi	s2,s2,-1538 # 80225000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020760a:	00020497          	auipc	s1,0x20
    8020760e:	9f648493          	addi	s1,s1,-1546 # 80227000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80207612:	078e                	slli	a5,a5,0x3
    80207614:	973e                	add	a4,a4,a5
    80207616:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80207618:	20078713          	addi	a4,a5,512
    8020761c:	0712                	slli	a4,a4,0x4
    8020761e:	974a                	add	a4,a4,s2
    80207620:	03074703          	lbu	a4,48(a4)
    80207624:	e335                	bnez	a4,80207688 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80207626:	20078793          	addi	a5,a5,512
    8020762a:	0792                	slli	a5,a5,0x4
    8020762c:	97ca                	add	a5,a5,s2
    8020762e:	7798                	ld	a4,40(a5)
    80207630:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80207634:	7788                	ld	a0,40(a5)
    80207636:	ffffb097          	auipc	ra,0xffffb
    8020763a:	e4e080e7          	jalr	-434(ra) # 80202484 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020763e:	0204d783          	lhu	a5,32(s1)
    80207642:	2785                	addiw	a5,a5,1
    80207644:	8b9d                	andi	a5,a5,7
    80207646:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    8020764a:	6898                	ld	a4,16(s1)
    8020764c:	00275683          	lhu	a3,2(a4)
    80207650:	8a9d                	andi	a3,a3,7
    80207652:	fcf690e3          	bne	a3,a5,80207612 <virtio_disk_intr+0x44>
    80207656:	64a2                	ld	s1,8(sp)
    80207658:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    8020765a:	03f107b7          	lui	a5,0x3f10
    8020765e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207660:	07b2                	slli	a5,a5,0xc
    80207662:	53b8                	lw	a4,96(a5)
    80207664:	8b0d                	andi	a4,a4,3
    80207666:	03f107b7          	lui	a5,0x3f10
    8020766a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020766c:	07b2                	slli	a5,a5,0xc
    8020766e:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    80207670:	00020517          	auipc	a0,0x20
    80207674:	a3850513          	addi	a0,a0,-1480 # 802270a8 <disk+0x20a8>
    80207678:	ffff9097          	auipc	ra,0xffff9
    8020767c:	0ca080e7          	jalr	202(ra) # 80200742 <release>
}
    80207680:	60e2                	ld	ra,24(sp)
    80207682:	6442                	ld	s0,16(sp)
    80207684:	6105                	addi	sp,sp,32
    80207686:	8082                	ret
      panic("virtio_disk_intr status");
    80207688:	00002517          	auipc	a0,0x2
    8020768c:	6e050513          	addi	a0,a0,1760 # 80209d68 <etext+0xd68>
    80207690:	ffff9097          	auipc	ra,0xffff9
    80207694:	ab4080e7          	jalr	-1356(ra) # 80200144 <panic>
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
