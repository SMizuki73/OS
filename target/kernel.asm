
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	0000f117          	auipc	sp,0xf
    8020000a:	c7213103          	ld	sp,-910(sp) # 8020ec78 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    8020009a:	ea2080e7          	jalr	-350(ra) # 80206f38 <consputc>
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
    802000d0:	e6c080e7          	jalr	-404(ra) # 80206f38 <consputc>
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
    802001f0:	b94a8a93          	addi	s5,s5,-1132 # 80209d80 <digits>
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
    80200236:	d06080e7          	jalr	-762(ra) # 80206f38 <consputc>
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
    802002ca:	c72080e7          	jalr	-910(ra) # 80206f38 <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00007097          	auipc	ra,0x7
    802002d6:	c66080e7          	jalr	-922(ra) # 80206f38 <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00007097          	auipc	ra,0x7
    802002ea:	c52080e7          	jalr	-942(ra) # 80206f38 <consputc>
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
    80200310:	c2c080e7          	jalr	-980(ra) # 80206f38 <consputc>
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
    80200332:	c0a080e7          	jalr	-1014(ra) # 80206f38 <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00007097          	auipc	ra,0x7
    8020033e:	bfe080e7          	jalr	-1026(ra) # 80206f38 <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00007097          	auipc	ra,0x7
    80200348:	bf4080e7          	jalr	-1036(ra) # 80206f38 <consputc>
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
    8020047c:	0000e797          	auipc	a5,0xe
    80200480:	7d47b783          	ld	a5,2004(a5) # 8020ec50 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200568:	0000e517          	auipc	a0,0xe
    8020056c:	6e853503          	ld	a0,1768(a0) # 8020ec50 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200a32:	cf2080e7          	jalr	-782(ra) # 80202720 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00006097          	auipc	ra,0x6
    80200a3a:	2b2080e7          	jalr	690(ra) # 80206ce8 <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	00009517          	auipc	a0,0x9
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 802093e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	5c8080e7          	jalr	1480(ra) # 80202016 <scheduler>
    consoleinit();
    80200a56:	00006097          	auipc	ra,0x6
    80200a5a:	6ba080e7          	jalr	1722(ra) # 80207110 <consoleinit>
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
    80200a8a:	708080e7          	jalr	1800(ra) # 8020518e <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	c92080e7          	jalr	-878(ra) # 80202720 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	f56080e7          	jalr	-170(ra) # 802019ec <procinit>
    plicinit();
    80200a9e:	00006097          	auipc	ra,0x6
    80200aa2:	22c080e7          	jalr	556(ra) # 80206cca <plicinit>
    plicinithart();
    80200aa6:	00006097          	auipc	ra,0x6
    80200aaa:	242080e7          	jalr	578(ra) # 80206ce8 <plicinithart>
    disk_init();
    80200aae:	00004097          	auipc	ra,0x4
    80200ab2:	77c080e7          	jalr	1916(ra) # 8020522a <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	95e080e7          	jalr	-1698(ra) # 80203414 <binit>
    fileinit();      // file table
    80200abe:	00003097          	auipc	ra,0x3
    80200ac2:	d60080e7          	jalr	-672(ra) # 8020381e <fileinit>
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
    80200de8:	e644b483          	ld	s1,-412(s1) # 8020ec48 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e24:	e105b583          	ld	a1,-496(a1) # 8020ec30 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201aec:	c74080e7          	jalr	-908(ra) # 8020275c <usertrapret>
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
    80201b06:	e4e080e7          	jalr	-434(ra) # 80205950 <fat32_init>
    myproc()->cwd = ename("/");
    80201b0a:	00000097          	auipc	ra,0x0
    80201b0e:	f84080e7          	jalr	-124(ra) # 80201a8e <myproc>
    80201b12:	84aa                	mv	s1,a0
    80201b14:	00008517          	auipc	a0,0x8
    80201b18:	b1450513          	addi	a0,a0,-1260 # 80209628 <etext+0x628>
    80201b1c:	00005097          	auipc	ra,0x5
    80201b20:	174080e7          	jalr	372(ra) # 80206c90 <ename>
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
    80201b92:	0a26b683          	ld	a3,162(a3) # 8020ec30 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201dbe:	eb068693          	addi	a3,a3,-336 # eb0 <_entry-0x801ff150>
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

0000000080201e96 <fork>:
{
    80201e96:	7139                	addi	sp,sp,-64
    80201e98:	fc06                	sd	ra,56(sp)
    80201e9a:	f822                	sd	s0,48(sp)
    80201e9c:	f426                	sd	s1,40(sp)
    80201e9e:	e456                	sd	s5,8(sp)
    80201ea0:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80201ea2:	00000097          	auipc	ra,0x0
    80201ea6:	bec080e7          	jalr	-1044(ra) # 80201a8e <myproc>
    80201eaa:	8aaa                	mv	s5,a0
  if((np = allocproc()) == NULL){
    80201eac:	00000097          	auipc	ra,0x0
    80201eb0:	e1e080e7          	jalr	-482(ra) # 80201cca <allocproc>
    80201eb4:	cd65                	beqz	a0,80201fac <fork+0x116>
    80201eb6:	e852                	sd	s4,16(sp)
    80201eb8:	8a2a                	mv	s4,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80201eba:	048ab683          	ld	a3,72(s5)
    80201ebe:	6d30                	ld	a2,88(a0)
    80201ec0:	692c                	ld	a1,80(a0)
    80201ec2:	050ab503          	ld	a0,80(s5)
    80201ec6:	fffff097          	auipc	ra,0xfffff
    80201eca:	320080e7          	jalr	800(ra) # 802011e6 <uvmcopy>
    80201ece:	06054063          	bltz	a0,80201f2e <fork+0x98>
    80201ed2:	f04a                	sd	s2,32(sp)
    80201ed4:	ec4e                	sd	s3,24(sp)
  np->sz = p->sz;
    80201ed6:	048ab783          	ld	a5,72(s5)
    80201eda:	04fa3423          	sd	a5,72(s4)
  np->parent = p;
    80201ede:	035a3023          	sd	s5,32(s4)
  np->tmask = p->tmask;
    80201ee2:	170aa783          	lw	a5,368(s5)
    80201ee6:	16fa2823          	sw	a5,368(s4)
  *(np->trapframe) = *(p->trapframe);
    80201eea:	060ab683          	ld	a3,96(s5)
    80201eee:	87b6                	mv	a5,a3
    80201ef0:	060a3703          	ld	a4,96(s4)
    80201ef4:	12068693          	addi	a3,a3,288
    80201ef8:	0007b803          	ld	a6,0(a5)
    80201efc:	6788                	ld	a0,8(a5)
    80201efe:	6b8c                	ld	a1,16(a5)
    80201f00:	6f90                	ld	a2,24(a5)
    80201f02:	01073023          	sd	a6,0(a4) # 1000 <_entry-0x801ff000>
    80201f06:	e708                	sd	a0,8(a4)
    80201f08:	eb0c                	sd	a1,16(a4)
    80201f0a:	ef10                	sd	a2,24(a4)
    80201f0c:	02078793          	addi	a5,a5,32
    80201f10:	02070713          	addi	a4,a4,32
    80201f14:	fed792e3          	bne	a5,a3,80201ef8 <fork+0x62>
  np->trapframe->a0 = 0;
    80201f18:	060a3783          	ld	a5,96(s4)
    80201f1c:	0607b823          	sd	zero,112(a5)
  for(i = 0; i < NOFILE; i++)
    80201f20:	0d8a8493          	addi	s1,s5,216
    80201f24:	0d8a0913          	addi	s2,s4,216
    80201f28:	158a8993          	addi	s3,s5,344
    80201f2c:	a015                	j	80201f50 <fork+0xba>
    freeproc(np);
    80201f2e:	8552                	mv	a0,s4
    80201f30:	00000097          	auipc	ra,0x0
    80201f34:	d30080e7          	jalr	-720(ra) # 80201c60 <freeproc>
    release(&np->lock);
    80201f38:	8552                	mv	a0,s4
    80201f3a:	fffff097          	auipc	ra,0xfffff
    80201f3e:	808080e7          	jalr	-2040(ra) # 80200742 <release>
    return -1;
    80201f42:	54fd                	li	s1,-1
    80201f44:	6a42                	ld	s4,16(sp)
    80201f46:	a8a1                	j	80201f9e <fork+0x108>
  for(i = 0; i < NOFILE; i++)
    80201f48:	04a1                	addi	s1,s1,8
    80201f4a:	0921                	addi	s2,s2,8
    80201f4c:	01348b63          	beq	s1,s3,80201f62 <fork+0xcc>
    if(p->ofile[i])
    80201f50:	6088                	ld	a0,0(s1)
    80201f52:	d97d                	beqz	a0,80201f48 <fork+0xb2>
      np->ofile[i] = filedup(p->ofile[i]);
    80201f54:	00002097          	auipc	ra,0x2
    80201f58:	98c080e7          	jalr	-1652(ra) # 802038e0 <filedup>
    80201f5c:	00a93023          	sd	a0,0(s2)
    80201f60:	b7e5                	j	80201f48 <fork+0xb2>
  np->cwd = edup(p->cwd);
    80201f62:	158ab503          	ld	a0,344(s5)
    80201f66:	00004097          	auipc	ra,0x4
    80201f6a:	28c080e7          	jalr	652(ra) # 802061f2 <edup>
    80201f6e:	14aa3c23          	sd	a0,344(s4)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80201f72:	4641                	li	a2,16
    80201f74:	160a8593          	addi	a1,s5,352
    80201f78:	160a0513          	addi	a0,s4,352
    80201f7c:	fffff097          	auipc	ra,0xfffff
    80201f80:	958080e7          	jalr	-1704(ra) # 802008d4 <safestrcpy>
  pid = np->pid;
    80201f84:	038a2483          	lw	s1,56(s4)
  np->state = RUNNABLE;
    80201f88:	4789                	li	a5,2
    80201f8a:	00fa2c23          	sw	a5,24(s4)
  release(&np->lock);
    80201f8e:	8552                	mv	a0,s4
    80201f90:	ffffe097          	auipc	ra,0xffffe
    80201f94:	7b2080e7          	jalr	1970(ra) # 80200742 <release>
  return pid;
    80201f98:	7902                	ld	s2,32(sp)
    80201f9a:	69e2                	ld	s3,24(sp)
    80201f9c:	6a42                	ld	s4,16(sp)
}
    80201f9e:	8526                	mv	a0,s1
    80201fa0:	70e2                	ld	ra,56(sp)
    80201fa2:	7442                	ld	s0,48(sp)
    80201fa4:	74a2                	ld	s1,40(sp)
    80201fa6:	6aa2                	ld	s5,8(sp)
    80201fa8:	6121                	addi	sp,sp,64
    80201faa:	8082                	ret
    return -1;
    80201fac:	54fd                	li	s1,-1
    80201fae:	bfc5                	j	80201f9e <fork+0x108>

0000000080201fb0 <reparent>:
{
    80201fb0:	7179                	addi	sp,sp,-48
    80201fb2:	f406                	sd	ra,40(sp)
    80201fb4:	f022                	sd	s0,32(sp)
    80201fb6:	ec26                	sd	s1,24(sp)
    80201fb8:	e84a                	sd	s2,16(sp)
    80201fba:	e44e                	sd	s3,8(sp)
    80201fbc:	e052                	sd	s4,0(sp)
    80201fbe:	1800                	addi	s0,sp,48
    80201fc0:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fc2:	00015497          	auipc	s1,0x15
    80201fc6:	1be48493          	addi	s1,s1,446 # 80217180 <proc>
      pp->parent = initproc;
    80201fca:	00015a17          	auipc	s4,0x15
    80201fce:	096a0a13          	addi	s4,s4,150 # 80217060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    80201fd2:	0001a997          	auipc	s3,0x1a
    80201fd6:	b1e98993          	addi	s3,s3,-1250 # 8021baf0 <bcache>
    80201fda:	a029                	j	80201fe4 <reparent+0x34>
    80201fdc:	17848493          	addi	s1,s1,376
    80201fe0:	03348363          	beq	s1,s3,80202006 <reparent+0x56>
    if(pp->parent == p){
    80201fe4:	709c                	ld	a5,32(s1)
    80201fe6:	ff279be3          	bne	a5,s2,80201fdc <reparent+0x2c>
      acquire(&pp->lock);
    80201fea:	8526                	mv	a0,s1
    80201fec:	ffffe097          	auipc	ra,0xffffe
    80201ff0:	702080e7          	jalr	1794(ra) # 802006ee <acquire>
      pp->parent = initproc;
    80201ff4:	118a3783          	ld	a5,280(s4)
    80201ff8:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80201ffa:	8526                	mv	a0,s1
    80201ffc:	ffffe097          	auipc	ra,0xffffe
    80202000:	746080e7          	jalr	1862(ra) # 80200742 <release>
    80202004:	bfe1                	j	80201fdc <reparent+0x2c>
}
    80202006:	70a2                	ld	ra,40(sp)
    80202008:	7402                	ld	s0,32(sp)
    8020200a:	64e2                	ld	s1,24(sp)
    8020200c:	6942                	ld	s2,16(sp)
    8020200e:	69a2                	ld	s3,8(sp)
    80202010:	6a02                	ld	s4,0(sp)
    80202012:	6145                	addi	sp,sp,48
    80202014:	8082                	ret

0000000080202016 <scheduler>:
{
    80202016:	715d                	addi	sp,sp,-80
    80202018:	e486                	sd	ra,72(sp)
    8020201a:	e0a2                	sd	s0,64(sp)
    8020201c:	fc26                	sd	s1,56(sp)
    8020201e:	f84a                	sd	s2,48(sp)
    80202020:	f44e                	sd	s3,40(sp)
    80202022:	f052                	sd	s4,32(sp)
    80202024:	ec56                	sd	s5,24(sp)
    80202026:	e85a                	sd	s6,16(sp)
    80202028:	e45e                	sd	s7,8(sp)
    8020202a:	e062                	sd	s8,0(sp)
    8020202c:	0880                	addi	s0,sp,80
    8020202e:	8792                	mv	a5,tp
  int id = r_tp();
    80202030:	2781                	sext.w	a5,a5
  c->proc = 0;
    80202032:	00779b13          	slli	s6,a5,0x7
    80202036:	00015717          	auipc	a4,0x15
    8020203a:	02a70713          	addi	a4,a4,42 # 80217060 <pid_lock>
    8020203e:	975a                	add	a4,a4,s6
    80202040:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    80202044:	00015717          	auipc	a4,0x15
    80202048:	03c70713          	addi	a4,a4,60 # 80217080 <cpus+0x8>
    8020204c:	9b3a                	add	s6,s6,a4
        c->proc = p;
    8020204e:	079e                	slli	a5,a5,0x7
    80202050:	00015a97          	auipc	s5,0x15
    80202054:	010a8a93          	addi	s5,s5,16 # 80217060 <pid_lock>
    80202058:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    8020205a:	5a7d                	li	s4,-1
    8020205c:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    8020205e:	0000db97          	auipc	s7,0xd
    80202062:	c12bbb83          	ld	s7,-1006(s7) # 8020ec70 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202066:	a8a5                	j	802020de <scheduler+0xc8>
      release(&p->lock);
    80202068:	8526                	mv	a0,s1
    8020206a:	ffffe097          	auipc	ra,0xffffe
    8020206e:	6d8080e7          	jalr	1752(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++) {
    80202072:	17848493          	addi	s1,s1,376
    80202076:	05248a63          	beq	s1,s2,802020ca <scheduler+0xb4>
      acquire(&p->lock);
    8020207a:	8526                	mv	a0,s1
    8020207c:	ffffe097          	auipc	ra,0xffffe
    80202080:	672080e7          	jalr	1650(ra) # 802006ee <acquire>
      if(p->state == RUNNABLE) {
    80202084:	4c9c                	lw	a5,24(s1)
    80202086:	ff3791e3          	bne	a5,s3,80202068 <scheduler+0x52>
        p->state = RUNNING;
    8020208a:	478d                	li	a5,3
    8020208c:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    8020208e:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    80202092:	6cbc                	ld	a5,88(s1)
    80202094:	83b1                	srli	a5,a5,0xc
    80202096:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    8020209a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    8020209e:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    802020a2:	06848593          	addi	a1,s1,104
    802020a6:	855a                	mv	a0,s6
    802020a8:	00000097          	auipc	ra,0x0
    802020ac:	60e080e7          	jalr	1550(ra) # 802026b6 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802020b0:	000bb783          	ld	a5,0(s7)
    802020b4:	83b1                	srli	a5,a5,0xc
    802020b6:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802020ba:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802020be:	12000073          	sfence.vma
        c->proc = 0;
    802020c2:	000abc23          	sd	zero,24(s5)
        found = 1;
    802020c6:	4c05                	li	s8,1
    802020c8:	b745                	j	80202068 <scheduler+0x52>
    if(found == 0) {
    802020ca:	000c1a63          	bnez	s8,802020de <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020ce:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020d2:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802020d6:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    802020da:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802020de:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802020e2:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802020e6:	10079073          	csrw	sstatus,a5
    int found = 0;
    802020ea:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++) {
    802020ec:	00015497          	auipc	s1,0x15
    802020f0:	09448493          	addi	s1,s1,148 # 80217180 <proc>
      if(p->state == RUNNABLE) {
    802020f4:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++) {
    802020f6:	0001a917          	auipc	s2,0x1a
    802020fa:	9fa90913          	addi	s2,s2,-1542 # 8021baf0 <bcache>
    802020fe:	bfb5                	j	8020207a <scheduler+0x64>

0000000080202100 <sched>:
{
    80202100:	7179                	addi	sp,sp,-48
    80202102:	f406                	sd	ra,40(sp)
    80202104:	f022                	sd	s0,32(sp)
    80202106:	ec26                	sd	s1,24(sp)
    80202108:	e84a                	sd	s2,16(sp)
    8020210a:	e44e                	sd	s3,8(sp)
    8020210c:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020210e:	00000097          	auipc	ra,0x0
    80202112:	980080e7          	jalr	-1664(ra) # 80201a8e <myproc>
    80202116:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80202118:	ffffe097          	auipc	ra,0xffffe
    8020211c:	5a8080e7          	jalr	1448(ra) # 802006c0 <holding>
    80202120:	c93d                	beqz	a0,80202196 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202122:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    80202124:	2781                	sext.w	a5,a5
    80202126:	079e                	slli	a5,a5,0x7
    80202128:	00015717          	auipc	a4,0x15
    8020212c:	f3870713          	addi	a4,a4,-200 # 80217060 <pid_lock>
    80202130:	97ba                	add	a5,a5,a4
    80202132:	0907a703          	lw	a4,144(a5)
    80202136:	4785                	li	a5,1
    80202138:	06f71763          	bne	a4,a5,802021a6 <sched+0xa6>
  if(p->state == RUNNING)
    8020213c:	4c98                	lw	a4,24(s1)
    8020213e:	478d                	li	a5,3
    80202140:	06f70b63          	beq	a4,a5,802021b6 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202144:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202148:	8b89                	andi	a5,a5,2
  if(intr_get())
    8020214a:	efb5                	bnez	a5,802021c6 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020214c:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8020214e:	00015917          	auipc	s2,0x15
    80202152:	f1290913          	addi	s2,s2,-238 # 80217060 <pid_lock>
    80202156:	2781                	sext.w	a5,a5
    80202158:	079e                	slli	a5,a5,0x7
    8020215a:	97ca                	add	a5,a5,s2
    8020215c:	0947a983          	lw	s3,148(a5)
    80202160:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80202162:	2781                	sext.w	a5,a5
    80202164:	079e                	slli	a5,a5,0x7
    80202166:	00015597          	auipc	a1,0x15
    8020216a:	f1a58593          	addi	a1,a1,-230 # 80217080 <cpus+0x8>
    8020216e:	95be                	add	a1,a1,a5
    80202170:	06848513          	addi	a0,s1,104
    80202174:	00000097          	auipc	ra,0x0
    80202178:	542080e7          	jalr	1346(ra) # 802026b6 <swtch>
    8020217c:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8020217e:	2781                	sext.w	a5,a5
    80202180:	079e                	slli	a5,a5,0x7
    80202182:	993e                	add	s2,s2,a5
    80202184:	09392a23          	sw	s3,148(s2)
}
    80202188:	70a2                	ld	ra,40(sp)
    8020218a:	7402                	ld	s0,32(sp)
    8020218c:	64e2                	ld	s1,24(sp)
    8020218e:	6942                	ld	s2,16(sp)
    80202190:	69a2                	ld	s3,8(sp)
    80202192:	6145                	addi	sp,sp,48
    80202194:	8082                	ret
    panic("sched p->lock");
    80202196:	00007517          	auipc	a0,0x7
    8020219a:	4aa50513          	addi	a0,a0,1194 # 80209640 <etext+0x640>
    8020219e:	ffffe097          	auipc	ra,0xffffe
    802021a2:	fa6080e7          	jalr	-90(ra) # 80200144 <panic>
    panic("sched locks");
    802021a6:	00007517          	auipc	a0,0x7
    802021aa:	4aa50513          	addi	a0,a0,1194 # 80209650 <etext+0x650>
    802021ae:	ffffe097          	auipc	ra,0xffffe
    802021b2:	f96080e7          	jalr	-106(ra) # 80200144 <panic>
    panic("sched running");
    802021b6:	00007517          	auipc	a0,0x7
    802021ba:	4aa50513          	addi	a0,a0,1194 # 80209660 <etext+0x660>
    802021be:	ffffe097          	auipc	ra,0xffffe
    802021c2:	f86080e7          	jalr	-122(ra) # 80200144 <panic>
    panic("sched interruptible");
    802021c6:	00007517          	auipc	a0,0x7
    802021ca:	4aa50513          	addi	a0,a0,1194 # 80209670 <etext+0x670>
    802021ce:	ffffe097          	auipc	ra,0xffffe
    802021d2:	f76080e7          	jalr	-138(ra) # 80200144 <panic>

00000000802021d6 <exit>:
{
    802021d6:	7179                	addi	sp,sp,-48
    802021d8:	f406                	sd	ra,40(sp)
    802021da:	f022                	sd	s0,32(sp)
    802021dc:	ec26                	sd	s1,24(sp)
    802021de:	e84a                	sd	s2,16(sp)
    802021e0:	e44e                	sd	s3,8(sp)
    802021e2:	e052                	sd	s4,0(sp)
    802021e4:	1800                	addi	s0,sp,48
    802021e6:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802021e8:	00000097          	auipc	ra,0x0
    802021ec:	8a6080e7          	jalr	-1882(ra) # 80201a8e <myproc>
    802021f0:	89aa                	mv	s3,a0
  if(p == initproc)
    802021f2:	00015797          	auipc	a5,0x15
    802021f6:	f867b783          	ld	a5,-122(a5) # 80217178 <initproc>
    802021fa:	0d850493          	addi	s1,a0,216
    802021fe:	15850913          	addi	s2,a0,344
    80202202:	02a79363          	bne	a5,a0,80202228 <exit+0x52>
    panic("init exiting");
    80202206:	00007517          	auipc	a0,0x7
    8020220a:	48250513          	addi	a0,a0,1154 # 80209688 <etext+0x688>
    8020220e:	ffffe097          	auipc	ra,0xffffe
    80202212:	f36080e7          	jalr	-202(ra) # 80200144 <panic>
      fileclose(f);
    80202216:	00001097          	auipc	ra,0x1
    8020221a:	71c080e7          	jalr	1820(ra) # 80203932 <fileclose>
      p->ofile[fd] = 0;
    8020221e:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    80202222:	04a1                	addi	s1,s1,8
    80202224:	01248563          	beq	s1,s2,8020222e <exit+0x58>
    if(p->ofile[fd]){
    80202228:	6088                	ld	a0,0(s1)
    8020222a:	f575                	bnez	a0,80202216 <exit+0x40>
    8020222c:	bfdd                	j	80202222 <exit+0x4c>
  eput(p->cwd);
    8020222e:	1589b503          	ld	a0,344(s3)
    80202232:	00004097          	auipc	ra,0x4
    80202236:	2a2080e7          	jalr	674(ra) # 802064d4 <eput>
  p->cwd = 0;
    8020223a:	1409bc23          	sd	zero,344(s3)
  acquire(&initproc->lock);
    8020223e:	00015497          	auipc	s1,0x15
    80202242:	e2248493          	addi	s1,s1,-478 # 80217060 <pid_lock>
    80202246:	1184b503          	ld	a0,280(s1)
    8020224a:	ffffe097          	auipc	ra,0xffffe
    8020224e:	4a4080e7          	jalr	1188(ra) # 802006ee <acquire>
  wakeup1(initproc);
    80202252:	1184b503          	ld	a0,280(s1)
    80202256:	fffff097          	auipc	ra,0xfffff
    8020225a:	64c080e7          	jalr	1612(ra) # 802018a2 <wakeup1>
  release(&initproc->lock);
    8020225e:	1184b503          	ld	a0,280(s1)
    80202262:	ffffe097          	auipc	ra,0xffffe
    80202266:	4e0080e7          	jalr	1248(ra) # 80200742 <release>
  acquire(&p->lock);
    8020226a:	854e                	mv	a0,s3
    8020226c:	ffffe097          	auipc	ra,0xffffe
    80202270:	482080e7          	jalr	1154(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    80202274:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    80202278:	854e                	mv	a0,s3
    8020227a:	ffffe097          	auipc	ra,0xffffe
    8020227e:	4c8080e7          	jalr	1224(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    80202282:	8526                	mv	a0,s1
    80202284:	ffffe097          	auipc	ra,0xffffe
    80202288:	46a080e7          	jalr	1130(ra) # 802006ee <acquire>
  acquire(&p->lock);
    8020228c:	854e                	mv	a0,s3
    8020228e:	ffffe097          	auipc	ra,0xffffe
    80202292:	460080e7          	jalr	1120(ra) # 802006ee <acquire>
  reparent(p);
    80202296:	854e                	mv	a0,s3
    80202298:	00000097          	auipc	ra,0x0
    8020229c:	d18080e7          	jalr	-744(ra) # 80201fb0 <reparent>
  wakeup1(original_parent);
    802022a0:	8526                	mv	a0,s1
    802022a2:	fffff097          	auipc	ra,0xfffff
    802022a6:	600080e7          	jalr	1536(ra) # 802018a2 <wakeup1>
  p->xstate = status;
    802022aa:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    802022ae:	4791                	li	a5,4
    802022b0:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    802022b4:	8526                	mv	a0,s1
    802022b6:	ffffe097          	auipc	ra,0xffffe
    802022ba:	48c080e7          	jalr	1164(ra) # 80200742 <release>
  sched();
    802022be:	00000097          	auipc	ra,0x0
    802022c2:	e42080e7          	jalr	-446(ra) # 80202100 <sched>
  panic("zombie exit");
    802022c6:	00007517          	auipc	a0,0x7
    802022ca:	3d250513          	addi	a0,a0,978 # 80209698 <etext+0x698>
    802022ce:	ffffe097          	auipc	ra,0xffffe
    802022d2:	e76080e7          	jalr	-394(ra) # 80200144 <panic>

00000000802022d6 <yield>:
{
    802022d6:	1101                	addi	sp,sp,-32
    802022d8:	ec06                	sd	ra,24(sp)
    802022da:	e822                	sd	s0,16(sp)
    802022dc:	e426                	sd	s1,8(sp)
    802022de:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802022e0:	fffff097          	auipc	ra,0xfffff
    802022e4:	7ae080e7          	jalr	1966(ra) # 80201a8e <myproc>
    802022e8:	84aa                	mv	s1,a0
  acquire(&p->lock);
    802022ea:	ffffe097          	auipc	ra,0xffffe
    802022ee:	404080e7          	jalr	1028(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    802022f2:	4789                	li	a5,2
    802022f4:	cc9c                	sw	a5,24(s1)
  sched();
    802022f6:	00000097          	auipc	ra,0x0
    802022fa:	e0a080e7          	jalr	-502(ra) # 80202100 <sched>
  release(&p->lock);
    802022fe:	8526                	mv	a0,s1
    80202300:	ffffe097          	auipc	ra,0xffffe
    80202304:	442080e7          	jalr	1090(ra) # 80200742 <release>
}
    80202308:	60e2                	ld	ra,24(sp)
    8020230a:	6442                	ld	s0,16(sp)
    8020230c:	64a2                	ld	s1,8(sp)
    8020230e:	6105                	addi	sp,sp,32
    80202310:	8082                	ret

0000000080202312 <sleep>:
{
    80202312:	7179                	addi	sp,sp,-48
    80202314:	f406                	sd	ra,40(sp)
    80202316:	f022                	sd	s0,32(sp)
    80202318:	ec26                	sd	s1,24(sp)
    8020231a:	e84a                	sd	s2,16(sp)
    8020231c:	e44e                	sd	s3,8(sp)
    8020231e:	1800                	addi	s0,sp,48
    80202320:	89aa                	mv	s3,a0
    80202322:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202324:	fffff097          	auipc	ra,0xfffff
    80202328:	76a080e7          	jalr	1898(ra) # 80201a8e <myproc>
    8020232c:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    8020232e:	05250663          	beq	a0,s2,8020237a <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    80202332:	ffffe097          	auipc	ra,0xffffe
    80202336:	3bc080e7          	jalr	956(ra) # 802006ee <acquire>
    release(lk);
    8020233a:	854a                	mv	a0,s2
    8020233c:	ffffe097          	auipc	ra,0xffffe
    80202340:	406080e7          	jalr	1030(ra) # 80200742 <release>
  p->chan = chan;
    80202344:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    80202348:	4785                	li	a5,1
    8020234a:	cc9c                	sw	a5,24(s1)
  sched();
    8020234c:	00000097          	auipc	ra,0x0
    80202350:	db4080e7          	jalr	-588(ra) # 80202100 <sched>
  p->chan = 0;
    80202354:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    80202358:	8526                	mv	a0,s1
    8020235a:	ffffe097          	auipc	ra,0xffffe
    8020235e:	3e8080e7          	jalr	1000(ra) # 80200742 <release>
    acquire(lk);
    80202362:	854a                	mv	a0,s2
    80202364:	ffffe097          	auipc	ra,0xffffe
    80202368:	38a080e7          	jalr	906(ra) # 802006ee <acquire>
}
    8020236c:	70a2                	ld	ra,40(sp)
    8020236e:	7402                	ld	s0,32(sp)
    80202370:	64e2                	ld	s1,24(sp)
    80202372:	6942                	ld	s2,16(sp)
    80202374:	69a2                	ld	s3,8(sp)
    80202376:	6145                	addi	sp,sp,48
    80202378:	8082                	ret
  p->chan = chan;
    8020237a:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    8020237e:	4785                	li	a5,1
    80202380:	cd1c                	sw	a5,24(a0)
  sched();
    80202382:	00000097          	auipc	ra,0x0
    80202386:	d7e080e7          	jalr	-642(ra) # 80202100 <sched>
  p->chan = 0;
    8020238a:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    8020238e:	bff9                	j	8020236c <sleep+0x5a>

0000000080202390 <wait>:
{
    80202390:	715d                	addi	sp,sp,-80
    80202392:	e486                	sd	ra,72(sp)
    80202394:	e0a2                	sd	s0,64(sp)
    80202396:	fc26                	sd	s1,56(sp)
    80202398:	f84a                	sd	s2,48(sp)
    8020239a:	f44e                	sd	s3,40(sp)
    8020239c:	f052                	sd	s4,32(sp)
    8020239e:	ec56                	sd	s5,24(sp)
    802023a0:	e85a                	sd	s6,16(sp)
    802023a2:	e45e                	sd	s7,8(sp)
    802023a4:	0880                	addi	s0,sp,80
    802023a6:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    802023a8:	fffff097          	auipc	ra,0xfffff
    802023ac:	6e6080e7          	jalr	1766(ra) # 80201a8e <myproc>
    802023b0:	892a                	mv	s2,a0
  acquire(&p->lock);
    802023b2:	ffffe097          	auipc	ra,0xffffe
    802023b6:	33c080e7          	jalr	828(ra) # 802006ee <acquire>
    havekids = 0;
    802023ba:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    802023bc:	4a11                	li	s4,4
        havekids = 1;
    802023be:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    802023c0:	00019997          	auipc	s3,0x19
    802023c4:	73098993          	addi	s3,s3,1840 # 8021baf0 <bcache>
    802023c8:	a075                	j	80202474 <wait+0xe4>
          pid = np->pid;
    802023ca:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802023ce:	000b0c63          	beqz	s6,802023e6 <wait+0x56>
    802023d2:	4611                	li	a2,4
    802023d4:	03448593          	addi	a1,s1,52
    802023d8:	855a                	mv	a0,s6
    802023da:	fffff097          	auipc	ra,0xfffff
    802023de:	fde080e7          	jalr	-34(ra) # 802013b8 <copyout2>
    802023e2:	02054d63          	bltz	a0,8020241c <wait+0x8c>
          freeproc(np);
    802023e6:	8526                	mv	a0,s1
    802023e8:	00000097          	auipc	ra,0x0
    802023ec:	878080e7          	jalr	-1928(ra) # 80201c60 <freeproc>
          release(&np->lock);
    802023f0:	8526                	mv	a0,s1
    802023f2:	ffffe097          	auipc	ra,0xffffe
    802023f6:	350080e7          	jalr	848(ra) # 80200742 <release>
          release(&p->lock);
    802023fa:	854a                	mv	a0,s2
    802023fc:	ffffe097          	auipc	ra,0xffffe
    80202400:	346080e7          	jalr	838(ra) # 80200742 <release>
}
    80202404:	854e                	mv	a0,s3
    80202406:	60a6                	ld	ra,72(sp)
    80202408:	6406                	ld	s0,64(sp)
    8020240a:	74e2                	ld	s1,56(sp)
    8020240c:	7942                	ld	s2,48(sp)
    8020240e:	79a2                	ld	s3,40(sp)
    80202410:	7a02                	ld	s4,32(sp)
    80202412:	6ae2                	ld	s5,24(sp)
    80202414:	6b42                	ld	s6,16(sp)
    80202416:	6ba2                	ld	s7,8(sp)
    80202418:	6161                	addi	sp,sp,80
    8020241a:	8082                	ret
            release(&np->lock);
    8020241c:	8526                	mv	a0,s1
    8020241e:	ffffe097          	auipc	ra,0xffffe
    80202422:	324080e7          	jalr	804(ra) # 80200742 <release>
            release(&p->lock);
    80202426:	854a                	mv	a0,s2
    80202428:	ffffe097          	auipc	ra,0xffffe
    8020242c:	31a080e7          	jalr	794(ra) # 80200742 <release>
            return -1;
    80202430:	59fd                	li	s3,-1
    80202432:	bfc9                	j	80202404 <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    80202434:	17848493          	addi	s1,s1,376
    80202438:	03348463          	beq	s1,s3,80202460 <wait+0xd0>
      if(np->parent == p){
    8020243c:	709c                	ld	a5,32(s1)
    8020243e:	ff279be3          	bne	a5,s2,80202434 <wait+0xa4>
        acquire(&np->lock);
    80202442:	8526                	mv	a0,s1
    80202444:	ffffe097          	auipc	ra,0xffffe
    80202448:	2aa080e7          	jalr	682(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    8020244c:	4c9c                	lw	a5,24(s1)
    8020244e:	f7478ee3          	beq	a5,s4,802023ca <wait+0x3a>
        release(&np->lock);
    80202452:	8526                	mv	a0,s1
    80202454:	ffffe097          	auipc	ra,0xffffe
    80202458:	2ee080e7          	jalr	750(ra) # 80200742 <release>
        havekids = 1;
    8020245c:	8756                	mv	a4,s5
    8020245e:	bfd9                	j	80202434 <wait+0xa4>
    if(!havekids || p->killed){
    80202460:	c305                	beqz	a4,80202480 <wait+0xf0>
    80202462:	03092783          	lw	a5,48(s2)
    80202466:	ef89                	bnez	a5,80202480 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    80202468:	85ca                	mv	a1,s2
    8020246a:	854a                	mv	a0,s2
    8020246c:	00000097          	auipc	ra,0x0
    80202470:	ea6080e7          	jalr	-346(ra) # 80202312 <sleep>
    havekids = 0;
    80202474:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    80202476:	00015497          	auipc	s1,0x15
    8020247a:	d0a48493          	addi	s1,s1,-758 # 80217180 <proc>
    8020247e:	bf7d                	j	8020243c <wait+0xac>
      release(&p->lock);
    80202480:	854a                	mv	a0,s2
    80202482:	ffffe097          	auipc	ra,0xffffe
    80202486:	2c0080e7          	jalr	704(ra) # 80200742 <release>
      return -1;
    8020248a:	59fd                	li	s3,-1
    8020248c:	bfa5                	j	80202404 <wait+0x74>

000000008020248e <wakeup>:
{
    8020248e:	7139                	addi	sp,sp,-64
    80202490:	fc06                	sd	ra,56(sp)
    80202492:	f822                	sd	s0,48(sp)
    80202494:	f426                	sd	s1,40(sp)
    80202496:	f04a                	sd	s2,32(sp)
    80202498:	ec4e                	sd	s3,24(sp)
    8020249a:	e852                	sd	s4,16(sp)
    8020249c:	e456                	sd	s5,8(sp)
    8020249e:	0080                	addi	s0,sp,64
    802024a0:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    802024a2:	00015497          	auipc	s1,0x15
    802024a6:	cde48493          	addi	s1,s1,-802 # 80217180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    802024aa:	4985                	li	s3,1
      p->state = RUNNABLE;
    802024ac:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    802024ae:	00019917          	auipc	s2,0x19
    802024b2:	64290913          	addi	s2,s2,1602 # 8021baf0 <bcache>
    802024b6:	a811                	j	802024ca <wakeup+0x3c>
    release(&p->lock);
    802024b8:	8526                	mv	a0,s1
    802024ba:	ffffe097          	auipc	ra,0xffffe
    802024be:	288080e7          	jalr	648(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    802024c2:	17848493          	addi	s1,s1,376
    802024c6:	03248063          	beq	s1,s2,802024e6 <wakeup+0x58>
    acquire(&p->lock);
    802024ca:	8526                	mv	a0,s1
    802024cc:	ffffe097          	auipc	ra,0xffffe
    802024d0:	222080e7          	jalr	546(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    802024d4:	4c9c                	lw	a5,24(s1)
    802024d6:	ff3791e3          	bne	a5,s3,802024b8 <wakeup+0x2a>
    802024da:	749c                	ld	a5,40(s1)
    802024dc:	fd479ee3          	bne	a5,s4,802024b8 <wakeup+0x2a>
      p->state = RUNNABLE;
    802024e0:	0154ac23          	sw	s5,24(s1)
    802024e4:	bfd1                	j	802024b8 <wakeup+0x2a>
}
    802024e6:	70e2                	ld	ra,56(sp)
    802024e8:	7442                	ld	s0,48(sp)
    802024ea:	74a2                	ld	s1,40(sp)
    802024ec:	7902                	ld	s2,32(sp)
    802024ee:	69e2                	ld	s3,24(sp)
    802024f0:	6a42                	ld	s4,16(sp)
    802024f2:	6aa2                	ld	s5,8(sp)
    802024f4:	6121                	addi	sp,sp,64
    802024f6:	8082                	ret

00000000802024f8 <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    802024f8:	7179                	addi	sp,sp,-48
    802024fa:	f406                	sd	ra,40(sp)
    802024fc:	f022                	sd	s0,32(sp)
    802024fe:	ec26                	sd	s1,24(sp)
    80202500:	e84a                	sd	s2,16(sp)
    80202502:	e44e                	sd	s3,8(sp)
    80202504:	1800                	addi	s0,sp,48
    80202506:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    80202508:	00015497          	auipc	s1,0x15
    8020250c:	c7848493          	addi	s1,s1,-904 # 80217180 <proc>
    80202510:	00019997          	auipc	s3,0x19
    80202514:	5e098993          	addi	s3,s3,1504 # 8021baf0 <bcache>
    acquire(&p->lock);
    80202518:	8526                	mv	a0,s1
    8020251a:	ffffe097          	auipc	ra,0xffffe
    8020251e:	1d4080e7          	jalr	468(ra) # 802006ee <acquire>
    if(p->pid == pid){
    80202522:	5c9c                	lw	a5,56(s1)
    80202524:	01278d63          	beq	a5,s2,8020253e <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    80202528:	8526                	mv	a0,s1
    8020252a:	ffffe097          	auipc	ra,0xffffe
    8020252e:	218080e7          	jalr	536(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    80202532:	17848493          	addi	s1,s1,376
    80202536:	ff3491e3          	bne	s1,s3,80202518 <kill+0x20>
  }
  return -1;
    8020253a:	557d                	li	a0,-1
    8020253c:	a821                	j	80202554 <kill+0x5c>
      p->killed = 1;
    8020253e:	4785                	li	a5,1
    80202540:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    80202542:	4c98                	lw	a4,24(s1)
    80202544:	00f70f63          	beq	a4,a5,80202562 <kill+0x6a>
      release(&p->lock);
    80202548:	8526                	mv	a0,s1
    8020254a:	ffffe097          	auipc	ra,0xffffe
    8020254e:	1f8080e7          	jalr	504(ra) # 80200742 <release>
      return 0;
    80202552:	4501                	li	a0,0
}
    80202554:	70a2                	ld	ra,40(sp)
    80202556:	7402                	ld	s0,32(sp)
    80202558:	64e2                	ld	s1,24(sp)
    8020255a:	6942                	ld	s2,16(sp)
    8020255c:	69a2                	ld	s3,8(sp)
    8020255e:	6145                	addi	sp,sp,48
    80202560:	8082                	ret
        p->state = RUNNABLE;
    80202562:	4789                	li	a5,2
    80202564:	cc9c                	sw	a5,24(s1)
    80202566:	b7cd                	j	80202548 <kill+0x50>

0000000080202568 <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80202568:	1101                	addi	sp,sp,-32
    8020256a:	ec06                	sd	ra,24(sp)
    8020256c:	e822                	sd	s0,16(sp)
    8020256e:	e426                	sd	s1,8(sp)
    80202570:	1000                	addi	s0,sp,32
    80202572:	84aa                	mv	s1,a0
    80202574:	852e                	mv	a0,a1
    80202576:	85b2                	mv	a1,a2
    80202578:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    8020257a:	c891                	beqz	s1,8020258e <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    8020257c:	fffff097          	auipc	ra,0xfffff
    80202580:	e3c080e7          	jalr	-452(ra) # 802013b8 <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80202584:	60e2                	ld	ra,24(sp)
    80202586:	6442                	ld	s0,16(sp)
    80202588:	64a2                	ld	s1,8(sp)
    8020258a:	6105                	addi	sp,sp,32
    8020258c:	8082                	ret
    memmove((char *)dst, src, len);
    8020258e:	0006861b          	sext.w	a2,a3
    80202592:	ffffe097          	auipc	ra,0xffffe
    80202596:	254080e7          	jalr	596(ra) # 802007e6 <memmove>
    return 0;
    8020259a:	8526                	mv	a0,s1
    8020259c:	b7e5                	j	80202584 <either_copyout+0x1c>

000000008020259e <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    8020259e:	1101                	addi	sp,sp,-32
    802025a0:	ec06                	sd	ra,24(sp)
    802025a2:	e822                	sd	s0,16(sp)
    802025a4:	e426                	sd	s1,8(sp)
    802025a6:	1000                	addi	s0,sp,32
    802025a8:	84ae                	mv	s1,a1
    802025aa:	85b2                	mv	a1,a2
    802025ac:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    802025ae:	c891                	beqz	s1,802025c2 <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    802025b0:	fffff097          	auipc	ra,0xfffff
    802025b4:	ee8080e7          	jalr	-280(ra) # 80201498 <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    802025b8:	60e2                	ld	ra,24(sp)
    802025ba:	6442                	ld	s0,16(sp)
    802025bc:	64a2                	ld	s1,8(sp)
    802025be:	6105                	addi	sp,sp,32
    802025c0:	8082                	ret
    memmove(dst, (char*)src, len);
    802025c2:	0006861b          	sext.w	a2,a3
    802025c6:	ffffe097          	auipc	ra,0xffffe
    802025ca:	220080e7          	jalr	544(ra) # 802007e6 <memmove>
    return 0;
    802025ce:	8526                	mv	a0,s1
    802025d0:	b7e5                	j	802025b8 <either_copyin+0x1a>

00000000802025d2 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    802025d2:	715d                	addi	sp,sp,-80
    802025d4:	e486                	sd	ra,72(sp)
    802025d6:	e0a2                	sd	s0,64(sp)
    802025d8:	fc26                	sd	s1,56(sp)
    802025da:	f84a                	sd	s2,48(sp)
    802025dc:	f44e                	sd	s3,40(sp)
    802025de:	f052                	sd	s4,32(sp)
    802025e0:	ec56                	sd	s5,24(sp)
    802025e2:	e85a                	sd	s6,16(sp)
    802025e4:	e45e                	sd	s7,8(sp)
    802025e6:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    802025e8:	00007517          	auipc	a0,0x7
    802025ec:	0c850513          	addi	a0,a0,200 # 802096b0 <etext+0x6b0>
    802025f0:	ffffe097          	auipc	ra,0xffffe
    802025f4:	b9e080e7          	jalr	-1122(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    802025f8:	00015497          	auipc	s1,0x15
    802025fc:	ce848493          	addi	s1,s1,-792 # 802172e0 <proc+0x160>
    80202600:	00019917          	auipc	s2,0x19
    80202604:	65090913          	addi	s2,s2,1616 # 8021bc50 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202608:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    8020260a:	00007997          	auipc	s3,0x7
    8020260e:	09e98993          	addi	s3,s3,158 # 802096a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202612:	00007a97          	auipc	s5,0x7
    80202616:	0b6a8a93          	addi	s5,s5,182 # 802096c8 <etext+0x6c8>
    printf("\n");
    8020261a:	00007a17          	auipc	s4,0x7
    8020261e:	a06a0a13          	addi	s4,s4,-1530 # 80209020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202622:	0000cb97          	auipc	s7,0xc
    80202626:	896b8b93          	addi	s7,s7,-1898 # 8020deb8 <states.0>
    8020262a:	a01d                	j	80202650 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    8020262c:	ee86b703          	ld	a4,-280(a3)
    80202630:	ed86a583          	lw	a1,-296(a3)
    80202634:	8556                	mv	a0,s5
    80202636:	ffffe097          	auipc	ra,0xffffe
    8020263a:	b58080e7          	jalr	-1192(ra) # 8020018e <printf>
    printf("\n");
    8020263e:	8552                	mv	a0,s4
    80202640:	ffffe097          	auipc	ra,0xffffe
    80202644:	b4e080e7          	jalr	-1202(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202648:	17848493          	addi	s1,s1,376
    8020264c:	03248263          	beq	s1,s2,80202670 <procdump+0x9e>
    if(p->state == UNUSED)
    80202650:	86a6                	mv	a3,s1
    80202652:	eb84a783          	lw	a5,-328(s1)
    80202656:	dbed                	beqz	a5,80202648 <procdump+0x76>
      state = "???";
    80202658:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020265a:	fcfb69e3          	bltu	s6,a5,8020262c <procdump+0x5a>
    8020265e:	02079713          	slli	a4,a5,0x20
    80202662:	01d75793          	srli	a5,a4,0x1d
    80202666:	97de                	add	a5,a5,s7
    80202668:	6390                	ld	a2,0(a5)
    8020266a:	f269                	bnez	a2,8020262c <procdump+0x5a>
      state = "???";
    8020266c:	864e                	mv	a2,s3
    8020266e:	bf7d                	j	8020262c <procdump+0x5a>
  }
}
    80202670:	60a6                	ld	ra,72(sp)
    80202672:	6406                	ld	s0,64(sp)
    80202674:	74e2                	ld	s1,56(sp)
    80202676:	7942                	ld	s2,48(sp)
    80202678:	79a2                	ld	s3,40(sp)
    8020267a:	7a02                	ld	s4,32(sp)
    8020267c:	6ae2                	ld	s5,24(sp)
    8020267e:	6b42                	ld	s6,16(sp)
    80202680:	6ba2                	ld	s7,8(sp)
    80202682:	6161                	addi	sp,sp,80
    80202684:	8082                	ret

0000000080202686 <procnum>:

uint64
procnum(void)
{
    80202686:	1141                	addi	sp,sp,-16
    80202688:	e422                	sd	s0,8(sp)
    8020268a:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    8020268c:	00015797          	auipc	a5,0x15
    80202690:	af478793          	addi	a5,a5,-1292 # 80217180 <proc>
  int num = 0;
    80202694:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    80202696:	00019697          	auipc	a3,0x19
    8020269a:	45a68693          	addi	a3,a3,1114 # 8021baf0 <bcache>
    8020269e:	a029                	j	802026a8 <procnum+0x22>
    802026a0:	17878793          	addi	a5,a5,376
    802026a4:	00d78663          	beq	a5,a3,802026b0 <procnum+0x2a>
    if (p->state != UNUSED) {
    802026a8:	4f98                	lw	a4,24(a5)
    802026aa:	db7d                	beqz	a4,802026a0 <procnum+0x1a>
      num++;
    802026ac:	2505                	addiw	a0,a0,1
    802026ae:	bfcd                	j	802026a0 <procnum+0x1a>
    }
  }

  return num;
}
    802026b0:	6422                	ld	s0,8(sp)
    802026b2:	0141                	addi	sp,sp,16
    802026b4:	8082                	ret

00000000802026b6 <swtch>:
    802026b6:	00153023          	sd	ra,0(a0)
    802026ba:	00253423          	sd	sp,8(a0)
    802026be:	e900                	sd	s0,16(a0)
    802026c0:	ed04                	sd	s1,24(a0)
    802026c2:	03253023          	sd	s2,32(a0)
    802026c6:	03353423          	sd	s3,40(a0)
    802026ca:	03453823          	sd	s4,48(a0)
    802026ce:	03553c23          	sd	s5,56(a0)
    802026d2:	05653023          	sd	s6,64(a0)
    802026d6:	05753423          	sd	s7,72(a0)
    802026da:	05853823          	sd	s8,80(a0)
    802026de:	05953c23          	sd	s9,88(a0)
    802026e2:	07a53023          	sd	s10,96(a0)
    802026e6:	07b53423          	sd	s11,104(a0)
    802026ea:	0005b083          	ld	ra,0(a1)
    802026ee:	0085b103          	ld	sp,8(a1)
    802026f2:	6980                	ld	s0,16(a1)
    802026f4:	6d84                	ld	s1,24(a1)
    802026f6:	0205b903          	ld	s2,32(a1)
    802026fa:	0285b983          	ld	s3,40(a1)
    802026fe:	0305ba03          	ld	s4,48(a1)
    80202702:	0385ba83          	ld	s5,56(a1)
    80202706:	0405bb03          	ld	s6,64(a1)
    8020270a:	0485bb83          	ld	s7,72(a1)
    8020270e:	0505bc03          	ld	s8,80(a1)
    80202712:	0585bc83          	ld	s9,88(a1)
    80202716:	0605bd03          	ld	s10,96(a1)
    8020271a:	0685bd83          	ld	s11,104(a1)
    8020271e:	8082                	ret

0000000080202720 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202720:	1141                	addi	sp,sp,-16
    80202722:	e406                	sd	ra,8(sp)
    80202724:	e022                	sd	s0,0(sp)
    80202726:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202728:	0000c797          	auipc	a5,0xc
    8020272c:	5187b783          	ld	a5,1304(a5) # 8020ec40 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202730:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202734:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202738:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8020273c:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202740:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202744:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202748:	10479073          	csrw	sie,a5
  set_next_timeout();
    8020274c:	00003097          	auipc	ra,0x3
    80202750:	a6a080e7          	jalr	-1430(ra) # 802051b6 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202754:	60a2                	ld	ra,8(sp)
    80202756:	6402                	ld	s0,0(sp)
    80202758:	0141                	addi	sp,sp,16
    8020275a:	8082                	ret

000000008020275c <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    8020275c:	1141                	addi	sp,sp,-16
    8020275e:	e406                	sd	ra,8(sp)
    80202760:	e022                	sd	s0,0(sp)
    80202762:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202764:	fffff097          	auipc	ra,0xfffff
    80202768:	32a080e7          	jalr	810(ra) # 80201a8e <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8020276c:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202770:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202772:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202776:	0000c697          	auipc	a3,0xc
    8020277a:	4ba6b683          	ld	a3,1210(a3) # 8020ec30 <_GLOBAL_OFFSET_TABLE_+0x8>
    8020277e:	0000c717          	auipc	a4,0xc
    80202782:	4e273703          	ld	a4,1250(a4) # 8020ec60 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202786:	8f15                	sub	a4,a4,a3
    80202788:	040007b7          	lui	a5,0x4000
    8020278c:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    8020278e:	07b2                	slli	a5,a5,0xc
    80202790:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202792:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202796:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202798:	18002673          	csrr	a2,satp
    8020279c:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    8020279e:	7130                	ld	a2,96(a0)
    802027a0:	6138                	ld	a4,64(a0)
    802027a2:	6585                	lui	a1,0x1
    802027a4:	972e                	add	a4,a4,a1
    802027a6:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    802027a8:	7138                	ld	a4,96(a0)
    802027aa:	00000617          	auipc	a2,0x0
    802027ae:	0fc60613          	addi	a2,a2,252 # 802028a6 <usertrap>
    802027b2:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    802027b4:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    802027b6:	8612                	mv	a2,tp
    802027b8:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802027ba:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    802027be:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    802027c2:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802027c6:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    802027ca:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    802027cc:	6f18                	ld	a4,24(a4)
    802027ce:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    802027d2:	692c                	ld	a1,80(a0)
    802027d4:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    802027d6:	0000c717          	auipc	a4,0xc
    802027da:	46273703          	ld	a4,1122(a4) # 8020ec38 <_GLOBAL_OFFSET_TABLE_+0x10>
    802027de:	8f15                	sub	a4,a4,a3
    802027e0:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    802027e2:	577d                	li	a4,-1
    802027e4:	177e                	slli	a4,a4,0x3f
    802027e6:	8dd9                	or	a1,a1,a4
    802027e8:	02000537          	lui	a0,0x2000
    802027ec:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    802027ee:	0536                	slli	a0,a0,0xd
    802027f0:	9782                	jalr	a5
}
    802027f2:	60a2                	ld	ra,8(sp)
    802027f4:	6402                	ld	s0,0(sp)
    802027f6:	0141                	addi	sp,sp,16
    802027f8:	8082                	ret

00000000802027fa <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    802027fa:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    802027fe:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202800:	0a07d263          	bgez	a5,802028a4 <devintr+0xaa>
int devintr(void) {
    80202804:	1101                	addi	sp,sp,-32
    80202806:	ec06                	sd	ra,24(sp)
    80202808:	e822                	sd	s0,16(sp)
    8020280a:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    8020280c:	0ff7f713          	zext.b	a4,a5
    80202810:	46a5                	li	a3,9
    80202812:	00d70c63          	beq	a4,a3,8020282a <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    80202816:	577d                	li	a4,-1
    80202818:	177e                	slli	a4,a4,0x3f
    8020281a:	0715                	addi	a4,a4,5
	else { return 0;}
    8020281c:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    8020281e:	06e78d63          	beq	a5,a4,80202898 <devintr+0x9e>
}
    80202822:	60e2                	ld	ra,24(sp)
    80202824:	6442                	ld	s0,16(sp)
    80202826:	6105                	addi	sp,sp,32
    80202828:	8082                	ret
    8020282a:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    8020282c:	00004097          	auipc	ra,0x4
    80202830:	4fe080e7          	jalr	1278(ra) # 80206d2a <plic_claim>
    80202834:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202836:	47a9                	li	a5,10
    80202838:	00f50963          	beq	a0,a5,8020284a <devintr+0x50>
		else if (DISK_IRQ == irq) {
    8020283c:	4785                	li	a5,1
    8020283e:	02f50e63          	beq	a0,a5,8020287a <devintr+0x80>
		return 1;
    80202842:	4505                	li	a0,1
		else if (irq) {
    80202844:	e0a1                	bnez	s1,80202884 <devintr+0x8a>
    80202846:	64a2                	ld	s1,8(sp)
    80202848:	bfe9                	j	80202822 <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    8020284a:	4501                	li	a0,0
    8020284c:	4581                	li	a1,0
    8020284e:	4601                	li	a2,0
    80202850:	4681                	li	a3,0
    80202852:	4889                	li	a7,2
    80202854:	00000073          	ecall
    80202858:	2501                	sext.w	a0,a0
			if (-1 != c) {
    8020285a:	57fd                	li	a5,-1
    8020285c:	00f51a63          	bne	a0,a5,80202870 <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202860:	8526                	mv	a0,s1
    80202862:	00004097          	auipc	ra,0x4
    80202866:	4f2080e7          	jalr	1266(ra) # 80206d54 <plic_complete>
		return 1;
    8020286a:	4505                	li	a0,1
    8020286c:	64a2                	ld	s1,8(sp)
    8020286e:	bf55                	j	80202822 <devintr+0x28>
				consoleintr(c);
    80202870:	00004097          	auipc	ra,0x4
    80202874:	706080e7          	jalr	1798(ra) # 80206f76 <consoleintr>
    80202878:	b7e5                	j	80202860 <devintr+0x66>
			disk_intr();
    8020287a:	00003097          	auipc	ra,0x3
    8020287e:	9fc080e7          	jalr	-1540(ra) # 80205276 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202882:	bff9                	j	80202860 <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    80202884:	85a6                	mv	a1,s1
    80202886:	00007517          	auipc	a0,0x7
    8020288a:	e7a50513          	addi	a0,a0,-390 # 80209700 <etext+0x700>
    8020288e:	ffffe097          	auipc	ra,0xffffe
    80202892:	900080e7          	jalr	-1792(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    80202896:	b7e9                	j	80202860 <devintr+0x66>
		timer_tick();
    80202898:	00003097          	auipc	ra,0x3
    8020289c:	944080e7          	jalr	-1724(ra) # 802051dc <timer_tick>
		return 2;
    802028a0:	4509                	li	a0,2
    802028a2:	b741                	j	80202822 <devintr+0x28>
}
    802028a4:	8082                	ret

00000000802028a6 <usertrap>:
{
    802028a6:	1101                	addi	sp,sp,-32
    802028a8:	ec06                	sd	ra,24(sp)
    802028aa:	e822                	sd	s0,16(sp)
    802028ac:	e426                	sd	s1,8(sp)
    802028ae:	e04a                	sd	s2,0(sp)
    802028b0:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028b2:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    802028b6:	1007f793          	andi	a5,a5,256
    802028ba:	e3ad                	bnez	a5,8020291c <usertrap+0x76>
  asm volatile("csrw stvec, %0" : : "r" (x));
    802028bc:	0000c797          	auipc	a5,0xc
    802028c0:	3847b783          	ld	a5,900(a5) # 8020ec40 <_GLOBAL_OFFSET_TABLE_+0x18>
    802028c4:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    802028c8:	fffff097          	auipc	ra,0xfffff
    802028cc:	1c6080e7          	jalr	454(ra) # 80201a8e <myproc>
    802028d0:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    802028d2:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    802028d4:	14102773          	csrr	a4,sepc
    802028d8:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    802028da:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    802028de:	47a1                	li	a5,8
    802028e0:	04f71c63          	bne	a4,a5,80202938 <usertrap+0x92>
    if(p->killed)
    802028e4:	591c                	lw	a5,48(a0)
    802028e6:	e3b9                	bnez	a5,8020292c <usertrap+0x86>
    p->trapframe->epc += 4;
    802028e8:	70b8                	ld	a4,96(s1)
    802028ea:	6f1c                	ld	a5,24(a4)
    802028ec:	0791                	addi	a5,a5,4
    802028ee:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802028f0:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802028f4:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802028f8:	10079073          	csrw	sstatus,a5
    syscall();
    802028fc:	00000097          	auipc	ra,0x0
    80202900:	5d4080e7          	jalr	1492(ra) # 80202ed0 <syscall>
  if(p->killed)
    80202904:	589c                	lw	a5,48(s1)
    80202906:	ebd1                	bnez	a5,8020299a <usertrap+0xf4>
  usertrapret();
    80202908:	00000097          	auipc	ra,0x0
    8020290c:	e54080e7          	jalr	-428(ra) # 8020275c <usertrapret>
}
    80202910:	60e2                	ld	ra,24(sp)
    80202912:	6442                	ld	s0,16(sp)
    80202914:	64a2                	ld	s1,8(sp)
    80202916:	6902                	ld	s2,0(sp)
    80202918:	6105                	addi	sp,sp,32
    8020291a:	8082                	ret
    panic("usertrap: not from user mode");
    8020291c:	00007517          	auipc	a0,0x7
    80202920:	e0450513          	addi	a0,a0,-508 # 80209720 <etext+0x720>
    80202924:	ffffe097          	auipc	ra,0xffffe
    80202928:	820080e7          	jalr	-2016(ra) # 80200144 <panic>
      exit(-1);
    8020292c:	557d                	li	a0,-1
    8020292e:	00000097          	auipc	ra,0x0
    80202932:	8a8080e7          	jalr	-1880(ra) # 802021d6 <exit>
    80202936:	bf4d                	j	802028e8 <usertrap+0x42>
  else if((which_dev = devintr()) != 0){
    80202938:	00000097          	auipc	ra,0x0
    8020293c:	ec2080e7          	jalr	-318(ra) # 802027fa <devintr>
    80202940:	892a                	mv	s2,a0
    80202942:	c501                	beqz	a0,8020294a <usertrap+0xa4>
  if(p->killed)
    80202944:	589c                	lw	a5,48(s1)
    80202946:	c3b1                	beqz	a5,8020298a <usertrap+0xe4>
    80202948:	a825                	j	80202980 <usertrap+0xda>
  asm volatile("csrr %0, scause" : "=r" (x) );
    8020294a:	142025f3          	csrr	a1,scause
    printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    8020294e:	16048693          	addi	a3,s1,352
    80202952:	5c90                	lw	a2,56(s1)
    80202954:	00007517          	auipc	a0,0x7
    80202958:	dec50513          	addi	a0,a0,-532 # 80209740 <etext+0x740>
    8020295c:	ffffe097          	auipc	ra,0xffffe
    80202960:	832080e7          	jalr	-1998(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202964:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202968:	14302673          	csrr	a2,stval
    printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    8020296c:	00007517          	auipc	a0,0x7
    80202970:	e0450513          	addi	a0,a0,-508 # 80209770 <etext+0x770>
    80202974:	ffffe097          	auipc	ra,0xffffe
    80202978:	81a080e7          	jalr	-2022(ra) # 8020018e <printf>
    p->killed = 1;
    8020297c:	4785                	li	a5,1
    8020297e:	d89c                	sw	a5,48(s1)
    exit(-1);
    80202980:	557d                	li	a0,-1
    80202982:	00000097          	auipc	ra,0x0
    80202986:	854080e7          	jalr	-1964(ra) # 802021d6 <exit>
  if(which_dev == 2)
    8020298a:	4789                	li	a5,2
    8020298c:	f6f91ee3          	bne	s2,a5,80202908 <usertrap+0x62>
    yield();
    80202990:	00000097          	auipc	ra,0x0
    80202994:	946080e7          	jalr	-1722(ra) # 802022d6 <yield>
    80202998:	bf85                	j	80202908 <usertrap+0x62>
  int which_dev = 0;
    8020299a:	4901                	li	s2,0
    8020299c:	b7d5                	j	80202980 <usertrap+0xda>

000000008020299e <kerneltrap>:
kerneltrap() {
    8020299e:	7179                	addi	sp,sp,-48
    802029a0:	f406                	sd	ra,40(sp)
    802029a2:	f022                	sd	s0,32(sp)
    802029a4:	ec26                	sd	s1,24(sp)
    802029a6:	e84a                	sd	s2,16(sp)
    802029a8:	e44e                	sd	s3,8(sp)
    802029aa:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    802029ac:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802029b0:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    802029b4:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    802029b8:	1004f793          	andi	a5,s1,256
    802029bc:	cb85                	beqz	a5,802029ec <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802029be:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    802029c2:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    802029c4:	ef85                	bnez	a5,802029fc <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    802029c6:	00000097          	auipc	ra,0x0
    802029ca:	e34080e7          	jalr	-460(ra) # 802027fa <devintr>
    802029ce:	cd1d                	beqz	a0,80202a0c <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    802029d0:	4789                	li	a5,2
    802029d2:	08f50b63          	beq	a0,a5,80202a68 <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    802029d6:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802029da:	10049073          	csrw	sstatus,s1
}
    802029de:	70a2                	ld	ra,40(sp)
    802029e0:	7402                	ld	s0,32(sp)
    802029e2:	64e2                	ld	s1,24(sp)
    802029e4:	6942                	ld	s2,16(sp)
    802029e6:	69a2                	ld	s3,8(sp)
    802029e8:	6145                	addi	sp,sp,48
    802029ea:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    802029ec:	00007517          	auipc	a0,0x7
    802029f0:	da450513          	addi	a0,a0,-604 # 80209790 <etext+0x790>
    802029f4:	ffffd097          	auipc	ra,0xffffd
    802029f8:	750080e7          	jalr	1872(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    802029fc:	00007517          	auipc	a0,0x7
    80202a00:	dbc50513          	addi	a0,a0,-580 # 802097b8 <etext+0x7b8>
    80202a04:	ffffd097          	auipc	ra,0xffffd
    80202a08:	740080e7          	jalr	1856(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202a0c:	85ce                	mv	a1,s3
    80202a0e:	00007517          	auipc	a0,0x7
    80202a12:	dca50513          	addi	a0,a0,-566 # 802097d8 <etext+0x7d8>
    80202a16:	ffffd097          	auipc	ra,0xffffd
    80202a1a:	778080e7          	jalr	1912(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202a1e:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202a22:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202a26:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202a28:	00007517          	auipc	a0,0x7
    80202a2c:	dc050513          	addi	a0,a0,-576 # 802097e8 <etext+0x7e8>
    80202a30:	ffffd097          	auipc	ra,0xffffd
    80202a34:	75e080e7          	jalr	1886(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202a38:	fffff097          	auipc	ra,0xfffff
    80202a3c:	056080e7          	jalr	86(ra) # 80201a8e <myproc>
    if (p != 0) {
    80202a40:	cd01                	beqz	a0,80202a58 <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202a42:	16050613          	addi	a2,a0,352
    80202a46:	5d0c                	lw	a1,56(a0)
    80202a48:	00007517          	auipc	a0,0x7
    80202a4c:	dc050513          	addi	a0,a0,-576 # 80209808 <etext+0x808>
    80202a50:	ffffd097          	auipc	ra,0xffffd
    80202a54:	73e080e7          	jalr	1854(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202a58:	00007517          	auipc	a0,0x7
    80202a5c:	dc850513          	addi	a0,a0,-568 # 80209820 <etext+0x820>
    80202a60:	ffffd097          	auipc	ra,0xffffd
    80202a64:	6e4080e7          	jalr	1764(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202a68:	fffff097          	auipc	ra,0xfffff
    80202a6c:	026080e7          	jalr	38(ra) # 80201a8e <myproc>
    80202a70:	d13d                	beqz	a0,802029d6 <kerneltrap+0x38>
    80202a72:	fffff097          	auipc	ra,0xfffff
    80202a76:	01c080e7          	jalr	28(ra) # 80201a8e <myproc>
    80202a7a:	4d18                	lw	a4,24(a0)
    80202a7c:	478d                	li	a5,3
    80202a7e:	f4f71ce3          	bne	a4,a5,802029d6 <kerneltrap+0x38>
    yield();
    80202a82:	00000097          	auipc	ra,0x0
    80202a86:	854080e7          	jalr	-1964(ra) # 802022d6 <yield>
    80202a8a:	b7b1                	j	802029d6 <kerneltrap+0x38>

0000000080202a8c <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202a8c:	1101                	addi	sp,sp,-32
    80202a8e:	ec06                	sd	ra,24(sp)
    80202a90:	e822                	sd	s0,16(sp)
    80202a92:	e426                	sd	s1,8(sp)
    80202a94:	1000                	addi	s0,sp,32
    80202a96:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202a98:	792c                	ld	a1,112(a0)
    80202a9a:	00007517          	auipc	a0,0x7
    80202a9e:	d9650513          	addi	a0,a0,-618 # 80209830 <etext+0x830>
    80202aa2:	ffffd097          	auipc	ra,0xffffd
    80202aa6:	6ec080e7          	jalr	1772(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202aaa:	7cac                	ld	a1,120(s1)
    80202aac:	00007517          	auipc	a0,0x7
    80202ab0:	d8c50513          	addi	a0,a0,-628 # 80209838 <etext+0x838>
    80202ab4:	ffffd097          	auipc	ra,0xffffd
    80202ab8:	6da080e7          	jalr	1754(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202abc:	60cc                	ld	a1,128(s1)
    80202abe:	00007517          	auipc	a0,0x7
    80202ac2:	d8250513          	addi	a0,a0,-638 # 80209840 <etext+0x840>
    80202ac6:	ffffd097          	auipc	ra,0xffffd
    80202aca:	6c8080e7          	jalr	1736(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202ace:	64cc                	ld	a1,136(s1)
    80202ad0:	00007517          	auipc	a0,0x7
    80202ad4:	d7850513          	addi	a0,a0,-648 # 80209848 <etext+0x848>
    80202ad8:	ffffd097          	auipc	ra,0xffffd
    80202adc:	6b6080e7          	jalr	1718(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80202ae0:	68cc                	ld	a1,144(s1)
    80202ae2:	00007517          	auipc	a0,0x7
    80202ae6:	d6e50513          	addi	a0,a0,-658 # 80209850 <etext+0x850>
    80202aea:	ffffd097          	auipc	ra,0xffffd
    80202aee:	6a4080e7          	jalr	1700(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80202af2:	6ccc                	ld	a1,152(s1)
    80202af4:	00007517          	auipc	a0,0x7
    80202af8:	d6450513          	addi	a0,a0,-668 # 80209858 <etext+0x858>
    80202afc:	ffffd097          	auipc	ra,0xffffd
    80202b00:	692080e7          	jalr	1682(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80202b04:	70cc                	ld	a1,160(s1)
    80202b06:	00007517          	auipc	a0,0x7
    80202b0a:	d5a50513          	addi	a0,a0,-678 # 80209860 <etext+0x860>
    80202b0e:	ffffd097          	auipc	ra,0xffffd
    80202b12:	680080e7          	jalr	1664(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80202b16:	74cc                	ld	a1,168(s1)
    80202b18:	00007517          	auipc	a0,0x7
    80202b1c:	d5050513          	addi	a0,a0,-688 # 80209868 <etext+0x868>
    80202b20:	ffffd097          	auipc	ra,0xffffd
    80202b24:	66e080e7          	jalr	1646(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80202b28:	64ac                	ld	a1,72(s1)
    80202b2a:	00007517          	auipc	a0,0x7
    80202b2e:	d4650513          	addi	a0,a0,-698 # 80209870 <etext+0x870>
    80202b32:	ffffd097          	auipc	ra,0xffffd
    80202b36:	65c080e7          	jalr	1628(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    80202b3a:	68ac                	ld	a1,80(s1)
    80202b3c:	00007517          	auipc	a0,0x7
    80202b40:	d3c50513          	addi	a0,a0,-708 # 80209878 <etext+0x878>
    80202b44:	ffffd097          	auipc	ra,0xffffd
    80202b48:	64a080e7          	jalr	1610(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    80202b4c:	6cac                	ld	a1,88(s1)
    80202b4e:	00007517          	auipc	a0,0x7
    80202b52:	d3250513          	addi	a0,a0,-718 # 80209880 <etext+0x880>
    80202b56:	ffffd097          	auipc	ra,0xffffd
    80202b5a:	638080e7          	jalr	1592(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    80202b5e:	1004b583          	ld	a1,256(s1)
    80202b62:	00007517          	auipc	a0,0x7
    80202b66:	d2650513          	addi	a0,a0,-730 # 80209888 <etext+0x888>
    80202b6a:	ffffd097          	auipc	ra,0xffffd
    80202b6e:	624080e7          	jalr	1572(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80202b72:	1084b583          	ld	a1,264(s1)
    80202b76:	00007517          	auipc	a0,0x7
    80202b7a:	d1a50513          	addi	a0,a0,-742 # 80209890 <etext+0x890>
    80202b7e:	ffffd097          	auipc	ra,0xffffd
    80202b82:	610080e7          	jalr	1552(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    80202b86:	1104b583          	ld	a1,272(s1)
    80202b8a:	00007517          	auipc	a0,0x7
    80202b8e:	d0e50513          	addi	a0,a0,-754 # 80209898 <etext+0x898>
    80202b92:	ffffd097          	auipc	ra,0xffffd
    80202b96:	5fc080e7          	jalr	1532(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    80202b9a:	1184b583          	ld	a1,280(s1)
    80202b9e:	00007517          	auipc	a0,0x7
    80202ba2:	d0250513          	addi	a0,a0,-766 # 802098a0 <etext+0x8a0>
    80202ba6:	ffffd097          	auipc	ra,0xffffd
    80202baa:	5e8080e7          	jalr	1512(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    80202bae:	70ac                	ld	a1,96(s1)
    80202bb0:	00007517          	auipc	a0,0x7
    80202bb4:	cf850513          	addi	a0,a0,-776 # 802098a8 <etext+0x8a8>
    80202bb8:	ffffd097          	auipc	ra,0xffffd
    80202bbc:	5d6080e7          	jalr	1494(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    80202bc0:	74ac                	ld	a1,104(s1)
    80202bc2:	00007517          	auipc	a0,0x7
    80202bc6:	cee50513          	addi	a0,a0,-786 # 802098b0 <etext+0x8b0>
    80202bca:	ffffd097          	auipc	ra,0xffffd
    80202bce:	5c4080e7          	jalr	1476(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    80202bd2:	78cc                	ld	a1,176(s1)
    80202bd4:	00007517          	auipc	a0,0x7
    80202bd8:	ce450513          	addi	a0,a0,-796 # 802098b8 <etext+0x8b8>
    80202bdc:	ffffd097          	auipc	ra,0xffffd
    80202be0:	5b2080e7          	jalr	1458(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80202be4:	7ccc                	ld	a1,184(s1)
    80202be6:	00007517          	auipc	a0,0x7
    80202bea:	cda50513          	addi	a0,a0,-806 # 802098c0 <etext+0x8c0>
    80202bee:	ffffd097          	auipc	ra,0xffffd
    80202bf2:	5a0080e7          	jalr	1440(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80202bf6:	60ec                	ld	a1,192(s1)
    80202bf8:	00007517          	auipc	a0,0x7
    80202bfc:	cd050513          	addi	a0,a0,-816 # 802098c8 <etext+0x8c8>
    80202c00:	ffffd097          	auipc	ra,0xffffd
    80202c04:	58e080e7          	jalr	1422(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80202c08:	64ec                	ld	a1,200(s1)
    80202c0a:	00007517          	auipc	a0,0x7
    80202c0e:	cc650513          	addi	a0,a0,-826 # 802098d0 <etext+0x8d0>
    80202c12:	ffffd097          	auipc	ra,0xffffd
    80202c16:	57c080e7          	jalr	1404(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    80202c1a:	68ec                	ld	a1,208(s1)
    80202c1c:	00007517          	auipc	a0,0x7
    80202c20:	cbc50513          	addi	a0,a0,-836 # 802098d8 <etext+0x8d8>
    80202c24:	ffffd097          	auipc	ra,0xffffd
    80202c28:	56a080e7          	jalr	1386(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    80202c2c:	6cec                	ld	a1,216(s1)
    80202c2e:	00007517          	auipc	a0,0x7
    80202c32:	cb250513          	addi	a0,a0,-846 # 802098e0 <etext+0x8e0>
    80202c36:	ffffd097          	auipc	ra,0xffffd
    80202c3a:	558080e7          	jalr	1368(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    80202c3e:	70ec                	ld	a1,224(s1)
    80202c40:	00007517          	auipc	a0,0x7
    80202c44:	ca850513          	addi	a0,a0,-856 # 802098e8 <etext+0x8e8>
    80202c48:	ffffd097          	auipc	ra,0xffffd
    80202c4c:	546080e7          	jalr	1350(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80202c50:	74ec                	ld	a1,232(s1)
    80202c52:	00007517          	auipc	a0,0x7
    80202c56:	c9e50513          	addi	a0,a0,-866 # 802098f0 <etext+0x8f0>
    80202c5a:	ffffd097          	auipc	ra,0xffffd
    80202c5e:	534080e7          	jalr	1332(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80202c62:	78ec                	ld	a1,240(s1)
    80202c64:	00007517          	auipc	a0,0x7
    80202c68:	c9450513          	addi	a0,a0,-876 # 802098f8 <etext+0x8f8>
    80202c6c:	ffffd097          	auipc	ra,0xffffd
    80202c70:	522080e7          	jalr	1314(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80202c74:	7cec                	ld	a1,248(s1)
    80202c76:	00007517          	auipc	a0,0x7
    80202c7a:	c9250513          	addi	a0,a0,-878 # 80209908 <etext+0x908>
    80202c7e:	ffffd097          	auipc	ra,0xffffd
    80202c82:	510080e7          	jalr	1296(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    80202c86:	748c                	ld	a1,40(s1)
    80202c88:	00007517          	auipc	a0,0x7
    80202c8c:	98050513          	addi	a0,a0,-1664 # 80209608 <etext+0x608>
    80202c90:	ffffd097          	auipc	ra,0xffffd
    80202c94:	4fe080e7          	jalr	1278(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    80202c98:	788c                	ld	a1,48(s1)
    80202c9a:	00007517          	auipc	a0,0x7
    80202c9e:	c7e50513          	addi	a0,a0,-898 # 80209918 <etext+0x918>
    80202ca2:	ffffd097          	auipc	ra,0xffffd
    80202ca6:	4ec080e7          	jalr	1260(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    80202caa:	7c8c                	ld	a1,56(s1)
    80202cac:	00007517          	auipc	a0,0x7
    80202cb0:	c7450513          	addi	a0,a0,-908 # 80209920 <etext+0x920>
    80202cb4:	ffffd097          	auipc	ra,0xffffd
    80202cb8:	4da080e7          	jalr	1242(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    80202cbc:	60ac                	ld	a1,64(s1)
    80202cbe:	00007517          	auipc	a0,0x7
    80202cc2:	c6a50513          	addi	a0,a0,-918 # 80209928 <etext+0x928>
    80202cc6:	ffffd097          	auipc	ra,0xffffd
    80202cca:	4c8080e7          	jalr	1224(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    80202cce:	6c8c                	ld	a1,24(s1)
    80202cd0:	00007517          	auipc	a0,0x7
    80202cd4:	c6050513          	addi	a0,a0,-928 # 80209930 <etext+0x930>
    80202cd8:	ffffd097          	auipc	ra,0xffffd
    80202cdc:	4b6080e7          	jalr	1206(ra) # 8020018e <printf>
}
    80202ce0:	60e2                	ld	ra,24(sp)
    80202ce2:	6442                	ld	s0,16(sp)
    80202ce4:	64a2                	ld	s1,8(sp)
    80202ce6:	6105                	addi	sp,sp,32
    80202ce8:	8082                	ret

0000000080202cea <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80202cea:	1101                	addi	sp,sp,-32
    80202cec:	ec06                	sd	ra,24(sp)
    80202cee:	e822                	sd	s0,16(sp)
    80202cf0:	e426                	sd	s1,8(sp)
    80202cf2:	1000                	addi	s0,sp,32
    80202cf4:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80202cf6:	fffff097          	auipc	ra,0xfffff
    80202cfa:	d98080e7          	jalr	-616(ra) # 80201a8e <myproc>
  switch (n) {
    80202cfe:	4795                	li	a5,5
    80202d00:	0497e163          	bltu	a5,s1,80202d42 <argraw+0x58>
    80202d04:	048a                	slli	s1,s1,0x2
    80202d06:	00007717          	auipc	a4,0x7
    80202d0a:	08e70713          	addi	a4,a4,142 # 80209d94 <digits+0x14>
    80202d0e:	94ba                	add	s1,s1,a4
    80202d10:	409c                	lw	a5,0(s1)
    80202d12:	97ba                	add	a5,a5,a4
    80202d14:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80202d16:	713c                	ld	a5,96(a0)
    80202d18:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80202d1a:	60e2                	ld	ra,24(sp)
    80202d1c:	6442                	ld	s0,16(sp)
    80202d1e:	64a2                	ld	s1,8(sp)
    80202d20:	6105                	addi	sp,sp,32
    80202d22:	8082                	ret
    return p->trapframe->a1;
    80202d24:	713c                	ld	a5,96(a0)
    80202d26:	7fa8                	ld	a0,120(a5)
    80202d28:	bfcd                	j	80202d1a <argraw+0x30>
    return p->trapframe->a2;
    80202d2a:	713c                	ld	a5,96(a0)
    80202d2c:	63c8                	ld	a0,128(a5)
    80202d2e:	b7f5                	j	80202d1a <argraw+0x30>
    return p->trapframe->a3;
    80202d30:	713c                	ld	a5,96(a0)
    80202d32:	67c8                	ld	a0,136(a5)
    80202d34:	b7dd                	j	80202d1a <argraw+0x30>
    return p->trapframe->a4;
    80202d36:	713c                	ld	a5,96(a0)
    80202d38:	6bc8                	ld	a0,144(a5)
    80202d3a:	b7c5                	j	80202d1a <argraw+0x30>
    return p->trapframe->a5;
    80202d3c:	713c                	ld	a5,96(a0)
    80202d3e:	6fc8                	ld	a0,152(a5)
    80202d40:	bfe9                	j	80202d1a <argraw+0x30>
  panic("argraw");
    80202d42:	00007517          	auipc	a0,0x7
    80202d46:	bfe50513          	addi	a0,a0,-1026 # 80209940 <etext+0x940>
    80202d4a:	ffffd097          	auipc	ra,0xffffd
    80202d4e:	3fa080e7          	jalr	1018(ra) # 80200144 <panic>

0000000080202d52 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80202d52:	7179                	addi	sp,sp,-48
    80202d54:	f406                	sd	ra,40(sp)
    80202d56:	f022                	sd	s0,32(sp)
    80202d58:	ec26                	sd	s1,24(sp)
    80202d5a:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    80202d5c:	4501                	li	a0,0
    80202d5e:	00000097          	auipc	ra,0x0
    80202d62:	f8c080e7          	jalr	-116(ra) # 80202cea <argraw>
    80202d66:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80202d68:	ffffe097          	auipc	ra,0xffffe
    80202d6c:	880080e7          	jalr	-1920(ra) # 802005e8 <freemem_amount>
    80202d70:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80202d74:	00000097          	auipc	ra,0x0
    80202d78:	912080e7          	jalr	-1774(ra) # 80202686 <procnum>
    80202d7c:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    80202d80:	4641                	li	a2,16
    80202d82:	fd040593          	addi	a1,s0,-48
    80202d86:	8526                	mv	a0,s1
    80202d88:	ffffe097          	auipc	ra,0xffffe
    80202d8c:	630080e7          	jalr	1584(ra) # 802013b8 <copyout2>
    return -1;
  }

  return 0;
    80202d90:	957d                	srai	a0,a0,0x3f
    80202d92:	70a2                	ld	ra,40(sp)
    80202d94:	7402                	ld	s0,32(sp)
    80202d96:	64e2                	ld	s1,24(sp)
    80202d98:	6145                	addi	sp,sp,48
    80202d9a:	8082                	ret

0000000080202d9c <fetchaddr>:
{
    80202d9c:	1101                	addi	sp,sp,-32
    80202d9e:	ec06                	sd	ra,24(sp)
    80202da0:	e822                	sd	s0,16(sp)
    80202da2:	e426                	sd	s1,8(sp)
    80202da4:	e04a                	sd	s2,0(sp)
    80202da6:	1000                	addi	s0,sp,32
    80202da8:	84aa                	mv	s1,a0
    80202daa:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80202dac:	fffff097          	auipc	ra,0xfffff
    80202db0:	ce2080e7          	jalr	-798(ra) # 80201a8e <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    80202db4:	653c                	ld	a5,72(a0)
    80202db6:	02f4f763          	bgeu	s1,a5,80202de4 <fetchaddr+0x48>
    80202dba:	00848713          	addi	a4,s1,8
    80202dbe:	02e7e563          	bltu	a5,a4,80202de8 <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    80202dc2:	4621                	li	a2,8
    80202dc4:	85a6                	mv	a1,s1
    80202dc6:	854a                	mv	a0,s2
    80202dc8:	ffffe097          	auipc	ra,0xffffe
    80202dcc:	6d0080e7          	jalr	1744(ra) # 80201498 <copyin2>
    80202dd0:	00a03533          	snez	a0,a0
    80202dd4:	40a00533          	neg	a0,a0
}
    80202dd8:	60e2                	ld	ra,24(sp)
    80202dda:	6442                	ld	s0,16(sp)
    80202ddc:	64a2                	ld	s1,8(sp)
    80202dde:	6902                	ld	s2,0(sp)
    80202de0:	6105                	addi	sp,sp,32
    80202de2:	8082                	ret
    return -1;
    80202de4:	557d                	li	a0,-1
    80202de6:	bfcd                	j	80202dd8 <fetchaddr+0x3c>
    80202de8:	557d                	li	a0,-1
    80202dea:	b7fd                	j	80202dd8 <fetchaddr+0x3c>

0000000080202dec <fetchstr>:
{
    80202dec:	1101                	addi	sp,sp,-32
    80202dee:	ec06                	sd	ra,24(sp)
    80202df0:	e822                	sd	s0,16(sp)
    80202df2:	e426                	sd	s1,8(sp)
    80202df4:	1000                	addi	s0,sp,32
    80202df6:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80202df8:	85aa                	mv	a1,a0
    80202dfa:	8526                	mv	a0,s1
    80202dfc:	ffffe097          	auipc	ra,0xffffe
    80202e00:	7aa080e7          	jalr	1962(ra) # 802015a6 <copyinstr2>
  if(err < 0)
    80202e04:	00054763          	bltz	a0,80202e12 <fetchstr+0x26>
  return strlen(buf);
    80202e08:	8526                	mv	a0,s1
    80202e0a:	ffffe097          	auipc	ra,0xffffe
    80202e0e:	afc080e7          	jalr	-1284(ra) # 80200906 <strlen>
}
    80202e12:	60e2                	ld	ra,24(sp)
    80202e14:	6442                	ld	s0,16(sp)
    80202e16:	64a2                	ld	s1,8(sp)
    80202e18:	6105                	addi	sp,sp,32
    80202e1a:	8082                	ret

0000000080202e1c <argint>:
{
    80202e1c:	1101                	addi	sp,sp,-32
    80202e1e:	ec06                	sd	ra,24(sp)
    80202e20:	e822                	sd	s0,16(sp)
    80202e22:	e426                	sd	s1,8(sp)
    80202e24:	1000                	addi	s0,sp,32
    80202e26:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202e28:	00000097          	auipc	ra,0x0
    80202e2c:	ec2080e7          	jalr	-318(ra) # 80202cea <argraw>
    80202e30:	c088                	sw	a0,0(s1)
}
    80202e32:	4501                	li	a0,0
    80202e34:	60e2                	ld	ra,24(sp)
    80202e36:	6442                	ld	s0,16(sp)
    80202e38:	64a2                	ld	s1,8(sp)
    80202e3a:	6105                	addi	sp,sp,32
    80202e3c:	8082                	ret

0000000080202e3e <sys_test_proc>:
sys_test_proc(void) {
    80202e3e:	1101                	addi	sp,sp,-32
    80202e40:	ec06                	sd	ra,24(sp)
    80202e42:	e822                	sd	s0,16(sp)
    80202e44:	1000                	addi	s0,sp,32
    argint(0, &n);
    80202e46:	fec40593          	addi	a1,s0,-20
    80202e4a:	4501                	li	a0,0
    80202e4c:	00000097          	auipc	ra,0x0
    80202e50:	fd0080e7          	jalr	-48(ra) # 80202e1c <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80202e54:	fffff097          	auipc	ra,0xfffff
    80202e58:	c3a080e7          	jalr	-966(ra) # 80201a8e <myproc>
    80202e5c:	8612                	mv	a2,tp
    80202e5e:	fec42683          	lw	a3,-20(s0)
    80202e62:	5d0c                	lw	a1,56(a0)
    80202e64:	00007517          	auipc	a0,0x7
    80202e68:	ae450513          	addi	a0,a0,-1308 # 80209948 <etext+0x948>
    80202e6c:	ffffd097          	auipc	ra,0xffffd
    80202e70:	322080e7          	jalr	802(ra) # 8020018e <printf>
}
    80202e74:	4501                	li	a0,0
    80202e76:	60e2                	ld	ra,24(sp)
    80202e78:	6442                	ld	s0,16(sp)
    80202e7a:	6105                	addi	sp,sp,32
    80202e7c:	8082                	ret

0000000080202e7e <argaddr>:
{
    80202e7e:	1101                	addi	sp,sp,-32
    80202e80:	ec06                	sd	ra,24(sp)
    80202e82:	e822                	sd	s0,16(sp)
    80202e84:	e426                	sd	s1,8(sp)
    80202e86:	1000                	addi	s0,sp,32
    80202e88:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80202e8a:	00000097          	auipc	ra,0x0
    80202e8e:	e60080e7          	jalr	-416(ra) # 80202cea <argraw>
    80202e92:	e088                	sd	a0,0(s1)
}
    80202e94:	4501                	li	a0,0
    80202e96:	60e2                	ld	ra,24(sp)
    80202e98:	6442                	ld	s0,16(sp)
    80202e9a:	64a2                	ld	s1,8(sp)
    80202e9c:	6105                	addi	sp,sp,32
    80202e9e:	8082                	ret

0000000080202ea0 <argstr>:
{
    80202ea0:	1101                	addi	sp,sp,-32
    80202ea2:	ec06                	sd	ra,24(sp)
    80202ea4:	e822                	sd	s0,16(sp)
    80202ea6:	e426                	sd	s1,8(sp)
    80202ea8:	e04a                	sd	s2,0(sp)
    80202eaa:	1000                	addi	s0,sp,32
    80202eac:	84ae                	mv	s1,a1
    80202eae:	8932                	mv	s2,a2
  *ip = argraw(n);
    80202eb0:	00000097          	auipc	ra,0x0
    80202eb4:	e3a080e7          	jalr	-454(ra) # 80202cea <argraw>
  return fetchstr(addr, buf, max);
    80202eb8:	864a                	mv	a2,s2
    80202eba:	85a6                	mv	a1,s1
    80202ebc:	00000097          	auipc	ra,0x0
    80202ec0:	f30080e7          	jalr	-208(ra) # 80202dec <fetchstr>
}
    80202ec4:	60e2                	ld	ra,24(sp)
    80202ec6:	6442                	ld	s0,16(sp)
    80202ec8:	64a2                	ld	s1,8(sp)
    80202eca:	6902                	ld	s2,0(sp)
    80202ecc:	6105                	addi	sp,sp,32
    80202ece:	8082                	ret

0000000080202ed0 <syscall>:
{
    80202ed0:	7179                	addi	sp,sp,-48
    80202ed2:	f406                	sd	ra,40(sp)
    80202ed4:	f022                	sd	s0,32(sp)
    80202ed6:	ec26                	sd	s1,24(sp)
    80202ed8:	e84a                	sd	s2,16(sp)
    80202eda:	e44e                	sd	s3,8(sp)
    80202edc:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80202ede:	fffff097          	auipc	ra,0xfffff
    80202ee2:	bb0080e7          	jalr	-1104(ra) # 80201a8e <myproc>
    80202ee6:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    80202ee8:	06053903          	ld	s2,96(a0)
    80202eec:	0a893783          	ld	a5,168(s2)
    80202ef0:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80202ef4:	37fd                	addiw	a5,a5,-1
    80202ef6:	0d100713          	li	a4,209
    80202efa:	04f76763          	bltu	a4,a5,80202f48 <syscall+0x78>
    80202efe:	00399713          	slli	a4,s3,0x3
    80202f02:	0000b797          	auipc	a5,0xb
    80202f06:	fde78793          	addi	a5,a5,-34 # 8020dee0 <syscalls>
    80202f0a:	97ba                	add	a5,a5,a4
    80202f0c:	639c                	ld	a5,0(a5)
    80202f0e:	cf8d                	beqz	a5,80202f48 <syscall+0x78>
    p->trapframe->a0 = syscalls[num]();
    80202f10:	9782                	jalr	a5
    80202f12:	06a93823          	sd	a0,112(s2)
    if ((p->tmask & (1 << num)) != 0) {
    80202f16:	1704a783          	lw	a5,368(s1)
    80202f1a:	4137d7bb          	sraw	a5,a5,s3
    80202f1e:	8b85                	andi	a5,a5,1
    80202f20:	c3b9                	beqz	a5,80202f66 <syscall+0x96>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80202f22:	70b8                	ld	a4,96(s1)
    80202f24:	098e                	slli	s3,s3,0x3
    80202f26:	0000b797          	auipc	a5,0xb
    80202f2a:	65278793          	addi	a5,a5,1618 # 8020e578 <sysnames>
    80202f2e:	97ce                	add	a5,a5,s3
    80202f30:	7b34                	ld	a3,112(a4)
    80202f32:	6390                	ld	a2,0(a5)
    80202f34:	5c8c                	lw	a1,56(s1)
    80202f36:	00007517          	auipc	a0,0x7
    80202f3a:	a4250513          	addi	a0,a0,-1470 # 80209978 <etext+0x978>
    80202f3e:	ffffd097          	auipc	ra,0xffffd
    80202f42:	250080e7          	jalr	592(ra) # 8020018e <printf>
    80202f46:	a005                	j	80202f66 <syscall+0x96>
    printf("pid %d %s: unknown sys call %d\n",
    80202f48:	86ce                	mv	a3,s3
    80202f4a:	16048613          	addi	a2,s1,352
    80202f4e:	5c8c                	lw	a1,56(s1)
    80202f50:	00007517          	auipc	a0,0x7
    80202f54:	a4050513          	addi	a0,a0,-1472 # 80209990 <etext+0x990>
    80202f58:	ffffd097          	auipc	ra,0xffffd
    80202f5c:	236080e7          	jalr	566(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80202f60:	70bc                	ld	a5,96(s1)
    80202f62:	577d                	li	a4,-1
    80202f64:	fbb8                	sd	a4,112(a5)
}
    80202f66:	70a2                	ld	ra,40(sp)
    80202f68:	7402                	ld	s0,32(sp)
    80202f6a:	64e2                	ld	s1,24(sp)
    80202f6c:	6942                	ld	s2,16(sp)
    80202f6e:	69a2                	ld	s3,8(sp)
    80202f70:	6145                	addi	sp,sp,48
    80202f72:	8082                	ret

0000000080202f74 <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    80202f74:	da010113          	addi	sp,sp,-608
    80202f78:	24113c23          	sd	ra,600(sp)
    80202f7c:	24813823          	sd	s0,592(sp)
    80202f80:	25213023          	sd	s2,576(sp)
    80202f84:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80202f86:	10400613          	li	a2,260
    80202f8a:	eb840593          	addi	a1,s0,-328
    80202f8e:	4501                	li	a0,0
    80202f90:	00000097          	auipc	ra,0x0
    80202f94:	f10080e7          	jalr	-240(ra) # 80202ea0 <argstr>
    return -1;
    80202f98:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    80202f9a:	12054e63          	bltz	a0,802030d6 <sys_exec+0x162>
    80202f9e:	db040593          	addi	a1,s0,-592
    80202fa2:	4505                	li	a0,1
    80202fa4:	00000097          	auipc	ra,0x0
    80202fa8:	eda080e7          	jalr	-294(ra) # 80202e7e <argaddr>
    80202fac:	12054563          	bltz	a0,802030d6 <sys_exec+0x162>
    80202fb0:	24913423          	sd	s1,584(sp)
    80202fb4:	23313c23          	sd	s3,568(sp)
    80202fb8:	23413823          	sd	s4,560(sp)
    80202fbc:	23513423          	sd	s5,552(sp)
    80202fc0:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    80202fc4:	db840a13          	addi	s4,s0,-584
    80202fc8:	10000613          	li	a2,256
    80202fcc:	4581                	li	a1,0
    80202fce:	8552                	mv	a0,s4
    80202fd0:	ffffd097          	auipc	ra,0xffffd
    80202fd4:	7ba080e7          	jalr	1978(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    80202fd8:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80202fda:	89d2                	mv	s3,s4
    80202fdc:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80202fde:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80202fe2:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80202fe6:	00391513          	slli	a0,s2,0x3
    80202fea:	85d6                	mv	a1,s5
    80202fec:	db043783          	ld	a5,-592(s0)
    80202ff0:	953e                	add	a0,a0,a5
    80202ff2:	00000097          	auipc	ra,0x0
    80202ff6:	daa080e7          	jalr	-598(ra) # 80202d9c <fetchaddr>
    80202ffa:	02054a63          	bltz	a0,8020302e <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80202ffe:	da843783          	ld	a5,-600(s0)
    80203002:	cfa9                	beqz	a5,8020305c <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    80203004:	ffffd097          	auipc	ra,0xffffd
    80203008:	57e080e7          	jalr	1406(ra) # 80200582 <kalloc>
    8020300c:	85aa                	mv	a1,a0
    8020300e:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203012:	cd11                	beqz	a0,8020302e <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    80203014:	6605                	lui	a2,0x1
    80203016:	da843503          	ld	a0,-600(s0)
    8020301a:	00000097          	auipc	ra,0x0
    8020301e:	dd2080e7          	jalr	-558(ra) # 80202dec <fetchstr>
    80203022:	00054663          	bltz	a0,8020302e <sys_exec+0xba>
    if(i >= NELEM(argv)){
    80203026:	0905                	addi	s2,s2,1
    80203028:	09a1                	addi	s3,s3,8
    8020302a:	fb691ee3          	bne	s2,s6,80202fe6 <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020302e:	100a0a13          	addi	s4,s4,256
    80203032:	6088                	ld	a0,0(s1)
    80203034:	c551                	beqz	a0,802030c0 <sys_exec+0x14c>
    kfree(argv[i]);
    80203036:	ffffd097          	auipc	ra,0xffffd
    8020303a:	432080e7          	jalr	1074(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020303e:	04a1                	addi	s1,s1,8
    80203040:	ff4499e3          	bne	s1,s4,80203032 <sys_exec+0xbe>
  return -1;
    80203044:	597d                	li	s2,-1
    80203046:	24813483          	ld	s1,584(sp)
    8020304a:	23813983          	ld	s3,568(sp)
    8020304e:	23013a03          	ld	s4,560(sp)
    80203052:	22813a83          	ld	s5,552(sp)
    80203056:	22013b03          	ld	s6,544(sp)
    8020305a:	a8b5                	j	802030d6 <sys_exec+0x162>
      argv[i] = 0;
    8020305c:	0009079b          	sext.w	a5,s2
    80203060:	078e                	slli	a5,a5,0x3
    80203062:	fc078793          	addi	a5,a5,-64
    80203066:	97a2                	add	a5,a5,s0
    80203068:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    8020306c:	db840593          	addi	a1,s0,-584
    80203070:	eb840513          	addi	a0,s0,-328
    80203074:	00001097          	auipc	ra,0x1
    80203078:	fa2080e7          	jalr	-94(ra) # 80204016 <exec>
    8020307c:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020307e:	100a0a13          	addi	s4,s4,256
    80203082:	6088                	ld	a0,0(s1)
    80203084:	c11d                	beqz	a0,802030aa <sys_exec+0x136>
    kfree(argv[i]);
    80203086:	ffffd097          	auipc	ra,0xffffd
    8020308a:	3e2080e7          	jalr	994(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    8020308e:	04a1                	addi	s1,s1,8
    80203090:	ff4499e3          	bne	s1,s4,80203082 <sys_exec+0x10e>
    80203094:	24813483          	ld	s1,584(sp)
    80203098:	23813983          	ld	s3,568(sp)
    8020309c:	23013a03          	ld	s4,560(sp)
    802030a0:	22813a83          	ld	s5,552(sp)
    802030a4:	22013b03          	ld	s6,544(sp)
    802030a8:	a03d                	j	802030d6 <sys_exec+0x162>
  return ret;
    802030aa:	24813483          	ld	s1,584(sp)
    802030ae:	23813983          	ld	s3,568(sp)
    802030b2:	23013a03          	ld	s4,560(sp)
    802030b6:	22813a83          	ld	s5,552(sp)
    802030ba:	22013b03          	ld	s6,544(sp)
    802030be:	a821                	j	802030d6 <sys_exec+0x162>
  return -1;
    802030c0:	597d                	li	s2,-1
    802030c2:	24813483          	ld	s1,584(sp)
    802030c6:	23813983          	ld	s3,568(sp)
    802030ca:	23013a03          	ld	s4,560(sp)
    802030ce:	22813a83          	ld	s5,552(sp)
    802030d2:	22013b03          	ld	s6,544(sp)
}
    802030d6:	854a                	mv	a0,s2
    802030d8:	25813083          	ld	ra,600(sp)
    802030dc:	25013403          	ld	s0,592(sp)
    802030e0:	24013903          	ld	s2,576(sp)
    802030e4:	26010113          	addi	sp,sp,608
    802030e8:	8082                	ret

00000000802030ea <sys_exit>:

uint64
sys_exit(void)
{
    802030ea:	1101                	addi	sp,sp,-32
    802030ec:	ec06                	sd	ra,24(sp)
    802030ee:	e822                	sd	s0,16(sp)
    802030f0:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    802030f2:	fec40593          	addi	a1,s0,-20
    802030f6:	4501                	li	a0,0
    802030f8:	00000097          	auipc	ra,0x0
    802030fc:	d24080e7          	jalr	-732(ra) # 80202e1c <argint>
    return -1;
    80203100:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203102:	00054963          	bltz	a0,80203114 <sys_exit+0x2a>
  exit(n);
    80203106:	fec42503          	lw	a0,-20(s0)
    8020310a:	fffff097          	auipc	ra,0xfffff
    8020310e:	0cc080e7          	jalr	204(ra) # 802021d6 <exit>
  return 0;  // not reached
    80203112:	4781                	li	a5,0
}
    80203114:	853e                	mv	a0,a5
    80203116:	60e2                	ld	ra,24(sp)
    80203118:	6442                	ld	s0,16(sp)
    8020311a:	6105                	addi	sp,sp,32
    8020311c:	8082                	ret

000000008020311e <sys_getpid>:

uint64
sys_getpid(void)
{
    8020311e:	1141                	addi	sp,sp,-16
    80203120:	e406                	sd	ra,8(sp)
    80203122:	e022                	sd	s0,0(sp)
    80203124:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80203126:	fffff097          	auipc	ra,0xfffff
    8020312a:	968080e7          	jalr	-1688(ra) # 80201a8e <myproc>
}
    8020312e:	5d08                	lw	a0,56(a0)
    80203130:	60a2                	ld	ra,8(sp)
    80203132:	6402                	ld	s0,0(sp)
    80203134:	0141                	addi	sp,sp,16
    80203136:	8082                	ret

0000000080203138 <sys_fork>:

uint64
sys_fork(void)
{
    80203138:	1141                	addi	sp,sp,-16
    8020313a:	e406                	sd	ra,8(sp)
    8020313c:	e022                	sd	s0,0(sp)
    8020313e:	0800                	addi	s0,sp,16
  return fork();
    80203140:	fffff097          	auipc	ra,0xfffff
    80203144:	d56080e7          	jalr	-682(ra) # 80201e96 <fork>
}
    80203148:	60a2                	ld	ra,8(sp)
    8020314a:	6402                	ld	s0,0(sp)
    8020314c:	0141                	addi	sp,sp,16
    8020314e:	8082                	ret

0000000080203150 <sys_wait>:

uint64
sys_wait(void)
{
    80203150:	1101                	addi	sp,sp,-32
    80203152:	ec06                	sd	ra,24(sp)
    80203154:	e822                	sd	s0,16(sp)
    80203156:	1000                	addi	s0,sp,32
  uint64 p;
  if(argaddr(0, &p) < 0)
    80203158:	fe840593          	addi	a1,s0,-24
    8020315c:	4501                	li	a0,0
    8020315e:	00000097          	auipc	ra,0x0
    80203162:	d20080e7          	jalr	-736(ra) # 80202e7e <argaddr>
    80203166:	87aa                	mv	a5,a0
    return -1;
    80203168:	557d                	li	a0,-1
  if(argaddr(0, &p) < 0)
    8020316a:	0007c863          	bltz	a5,8020317a <sys_wait+0x2a>
  return wait(p);
    8020316e:	fe843503          	ld	a0,-24(s0)
    80203172:	fffff097          	auipc	ra,0xfffff
    80203176:	21e080e7          	jalr	542(ra) # 80202390 <wait>
}
    8020317a:	60e2                	ld	ra,24(sp)
    8020317c:	6442                	ld	s0,16(sp)
    8020317e:	6105                	addi	sp,sp,32
    80203180:	8082                	ret

0000000080203182 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203182:	7179                	addi	sp,sp,-48
    80203184:	f406                	sd	ra,40(sp)
    80203186:	f022                	sd	s0,32(sp)
    80203188:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    8020318a:	fdc40593          	addi	a1,s0,-36
    8020318e:	4501                	li	a0,0
    80203190:	00000097          	auipc	ra,0x0
    80203194:	c8c080e7          	jalr	-884(ra) # 80202e1c <argint>
    80203198:	87aa                	mv	a5,a0
    return -1;
    8020319a:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020319c:	0207c263          	bltz	a5,802031c0 <sys_sbrk+0x3e>
    802031a0:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    802031a2:	fffff097          	auipc	ra,0xfffff
    802031a6:	8ec080e7          	jalr	-1812(ra) # 80201a8e <myproc>
    802031aa:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    802031ac:	fdc42503          	lw	a0,-36(s0)
    802031b0:	fffff097          	auipc	ra,0xfffff
    802031b4:	c6a080e7          	jalr	-918(ra) # 80201e1a <growproc>
    802031b8:	00054863          	bltz	a0,802031c8 <sys_sbrk+0x46>
    return -1;
  return addr;
    802031bc:	8526                	mv	a0,s1
    802031be:	64e2                	ld	s1,24(sp)
}
    802031c0:	70a2                	ld	ra,40(sp)
    802031c2:	7402                	ld	s0,32(sp)
    802031c4:	6145                	addi	sp,sp,48
    802031c6:	8082                	ret
    return -1;
    802031c8:	557d                	li	a0,-1
    802031ca:	64e2                	ld	s1,24(sp)
    802031cc:	bfd5                	j	802031c0 <sys_sbrk+0x3e>

00000000802031ce <sys_sleep>:

uint64
sys_sleep(void)
{
    802031ce:	7139                	addi	sp,sp,-64
    802031d0:	fc06                	sd	ra,56(sp)
    802031d2:	f822                	sd	s0,48(sp)
    802031d4:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    802031d6:	fcc40593          	addi	a1,s0,-52
    802031da:	4501                	li	a0,0
    802031dc:	00000097          	auipc	ra,0x0
    802031e0:	c40080e7          	jalr	-960(ra) # 80202e1c <argint>
    return -1;
    802031e4:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    802031e6:	06054d63          	bltz	a0,80203260 <sys_sleep+0x92>
    802031ea:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    802031ec:	0000c517          	auipc	a0,0xc
    802031f0:	a6c53503          	ld	a0,-1428(a0) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    802031f4:	ffffd097          	auipc	ra,0xffffd
    802031f8:	4fa080e7          	jalr	1274(ra) # 802006ee <acquire>
  ticks0 = ticks;
    802031fc:	0000c797          	auipc	a5,0xc
    80203200:	a6c7b783          	ld	a5,-1428(a5) # 8020ec68 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203204:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203208:	fcc42783          	lw	a5,-52(s0)
    8020320c:	c3a1                	beqz	a5,8020324c <sys_sleep+0x7e>
    8020320e:	f426                	sd	s1,40(sp)
    80203210:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203212:	0000c997          	auipc	s3,0xc
    80203216:	a469b983          	ld	s3,-1466(s3) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    8020321a:	0000c497          	auipc	s1,0xc
    8020321e:	a4e4b483          	ld	s1,-1458(s1) # 8020ec68 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    80203222:	fffff097          	auipc	ra,0xfffff
    80203226:	86c080e7          	jalr	-1940(ra) # 80201a8e <myproc>
    8020322a:	591c                	lw	a5,48(a0)
    8020322c:	ef9d                	bnez	a5,8020326a <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    8020322e:	85ce                	mv	a1,s3
    80203230:	8526                	mv	a0,s1
    80203232:	fffff097          	auipc	ra,0xfffff
    80203236:	0e0080e7          	jalr	224(ra) # 80202312 <sleep>
  while(ticks - ticks0 < n){
    8020323a:	409c                	lw	a5,0(s1)
    8020323c:	412787bb          	subw	a5,a5,s2
    80203240:	fcc42703          	lw	a4,-52(s0)
    80203244:	fce7efe3          	bltu	a5,a4,80203222 <sys_sleep+0x54>
    80203248:	74a2                	ld	s1,40(sp)
    8020324a:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    8020324c:	0000c517          	auipc	a0,0xc
    80203250:	a0c53503          	ld	a0,-1524(a0) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203254:	ffffd097          	auipc	ra,0xffffd
    80203258:	4ee080e7          	jalr	1262(ra) # 80200742 <release>
  return 0;
    8020325c:	4781                	li	a5,0
    8020325e:	7902                	ld	s2,32(sp)
}
    80203260:	853e                	mv	a0,a5
    80203262:	70e2                	ld	ra,56(sp)
    80203264:	7442                	ld	s0,48(sp)
    80203266:	6121                	addi	sp,sp,64
    80203268:	8082                	ret
      release(&tickslock);
    8020326a:	0000c517          	auipc	a0,0xc
    8020326e:	9ee53503          	ld	a0,-1554(a0) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203272:	ffffd097          	auipc	ra,0xffffd
    80203276:	4d0080e7          	jalr	1232(ra) # 80200742 <release>
      return -1;
    8020327a:	57fd                	li	a5,-1
    8020327c:	74a2                	ld	s1,40(sp)
    8020327e:	7902                	ld	s2,32(sp)
    80203280:	69e2                	ld	s3,24(sp)
    80203282:	bff9                	j	80203260 <sys_sleep+0x92>

0000000080203284 <sys_kill>:

uint64
sys_kill(void)
{
    80203284:	1101                	addi	sp,sp,-32
    80203286:	ec06                	sd	ra,24(sp)
    80203288:	e822                	sd	s0,16(sp)
    8020328a:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    8020328c:	fec40593          	addi	a1,s0,-20
    80203290:	4501                	li	a0,0
    80203292:	00000097          	auipc	ra,0x0
    80203296:	b8a080e7          	jalr	-1142(ra) # 80202e1c <argint>
    8020329a:	87aa                	mv	a5,a0
    return -1;
    8020329c:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    8020329e:	0007c863          	bltz	a5,802032ae <sys_kill+0x2a>
  return kill(pid);
    802032a2:	fec42503          	lw	a0,-20(s0)
    802032a6:	fffff097          	auipc	ra,0xfffff
    802032aa:	252080e7          	jalr	594(ra) # 802024f8 <kill>
}
    802032ae:	60e2                	ld	ra,24(sp)
    802032b0:	6442                	ld	s0,16(sp)
    802032b2:	6105                	addi	sp,sp,32
    802032b4:	8082                	ret

00000000802032b6 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    802032b6:	1101                	addi	sp,sp,-32
    802032b8:	ec06                	sd	ra,24(sp)
    802032ba:	e822                	sd	s0,16(sp)
    802032bc:	e426                	sd	s1,8(sp)
    802032be:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    802032c0:	0000c517          	auipc	a0,0xc
    802032c4:	99853503          	ld	a0,-1640(a0) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    802032c8:	ffffd097          	auipc	ra,0xffffd
    802032cc:	426080e7          	jalr	1062(ra) # 802006ee <acquire>
  xticks = ticks;
    802032d0:	0000c797          	auipc	a5,0xc
    802032d4:	9987b783          	ld	a5,-1640(a5) # 8020ec68 <_GLOBAL_OFFSET_TABLE_+0x40>
    802032d8:	4384                	lw	s1,0(a5)
  release(&tickslock);
    802032da:	0000c517          	auipc	a0,0xc
    802032de:	97e53503          	ld	a0,-1666(a0) # 8020ec58 <_GLOBAL_OFFSET_TABLE_+0x30>
    802032e2:	ffffd097          	auipc	ra,0xffffd
    802032e6:	460080e7          	jalr	1120(ra) # 80200742 <release>
  return xticks;
}
    802032ea:	02049513          	slli	a0,s1,0x20
    802032ee:	9101                	srli	a0,a0,0x20
    802032f0:	60e2                	ld	ra,24(sp)
    802032f2:	6442                	ld	s0,16(sp)
    802032f4:	64a2                	ld	s1,8(sp)
    802032f6:	6105                	addi	sp,sp,32
    802032f8:	8082                	ret

00000000802032fa <sys_trace>:

uint64
sys_trace(void)
{
    802032fa:	1101                	addi	sp,sp,-32
    802032fc:	ec06                	sd	ra,24(sp)
    802032fe:	e822                	sd	s0,16(sp)
    80203300:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    80203302:	fec40593          	addi	a1,s0,-20
    80203306:	4501                	li	a0,0
    80203308:	00000097          	auipc	ra,0x0
    8020330c:	b14080e7          	jalr	-1260(ra) # 80202e1c <argint>
    return -1;
    80203310:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    80203312:	00054b63          	bltz	a0,80203328 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    80203316:	ffffe097          	auipc	ra,0xffffe
    8020331a:	778080e7          	jalr	1912(ra) # 80201a8e <myproc>
    8020331e:	fec42783          	lw	a5,-20(s0)
    80203322:	16f52823          	sw	a5,368(a0)
  return 0;
    80203326:	4781                	li	a5,0
}
    80203328:	853e                	mv	a0,a5
    8020332a:	60e2                	ld	ra,24(sp)
    8020332c:	6442                	ld	s0,16(sp)
    8020332e:	6105                	addi	sp,sp,32
    80203330:	8082                	ret

0000000080203332 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    80203332:	7139                	addi	sp,sp,-64
    80203334:	fc06                	sd	ra,56(sp)
    80203336:	f822                	sd	s0,48(sp)
    80203338:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    8020333a:	fe840593          	addi	a1,s0,-24
    8020333e:	4501                	li	a0,0
    80203340:	00000097          	auipc	ra,0x0
    80203344:	b3e080e7          	jalr	-1218(ra) # 80202e7e <argaddr>
    return -1;
    80203348:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    8020334a:	04054263          	bltz	a0,8020338e <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    8020334e:	0000c797          	auipc	a5,0xc
    80203352:	91a7b783          	ld	a5,-1766(a5) # 8020ec68 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203356:	0007e783          	lwu	a5,0(a5)
    8020335a:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    8020335e:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    80203362:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    80203366:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    8020336a:	02000613          	li	a2,32
    8020336e:	fc840593          	addi	a1,s0,-56
    80203372:	fe843503          	ld	a0,-24(s0)
    80203376:	ffffe097          	auipc	ra,0xffffe
    8020337a:	042080e7          	jalr	66(ra) # 802013b8 <copyout2>
    8020337e:	00054d63          	bltz	a0,80203398 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203382:	0000c797          	auipc	a5,0xc
    80203386:	8e67b783          	ld	a5,-1818(a5) # 8020ec68 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020338a:	0007e783          	lwu	a5,0(a5)
}
    8020338e:	853e                	mv	a0,a5
    80203390:	70e2                	ld	ra,56(sp)
    80203392:	7442                	ld	s0,48(sp)
    80203394:	6121                	addi	sp,sp,64
    80203396:	8082                	ret
    return -1;
    80203398:	57fd                	li	a5,-1
    8020339a:	bfd5                	j	8020338e <sys_times+0x5c>

000000008020339c <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    8020339c:	7125                	addi	sp,sp,-416
    8020339e:	ef06                	sd	ra,408(sp)
    802033a0:	eb22                	sd	s0,400(sp)
    802033a2:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802033a4:	fe840593          	addi	a1,s0,-24
    802033a8:	4501                	li	a0,0
    802033aa:	00000097          	auipc	ra,0x0
    802033ae:	ad4080e7          	jalr	-1324(ra) # 80202e7e <argaddr>
    802033b2:	87aa                	mv	a5,a0
    return -1;
    802033b4:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    802033b6:	0407cb63          	bltz	a5,8020340c <sys_uname+0x70>

  struct utsname un = {
    802033ba:	00007797          	auipc	a5,0x7
    802033be:	9f678793          	addi	a5,a5,-1546 # 80209db0 <digits+0x30>
    802033c2:	e6040713          	addi	a4,s0,-416
    802033c6:	00007817          	auipc	a6,0x7
    802033ca:	b6a80813          	addi	a6,a6,-1174 # 80209f30 <digits+0x1b0>
    802033ce:	6388                	ld	a0,0(a5)
    802033d0:	678c                	ld	a1,8(a5)
    802033d2:	6b90                	ld	a2,16(a5)
    802033d4:	6f94                	ld	a3,24(a5)
    802033d6:	e308                	sd	a0,0(a4)
    802033d8:	e70c                	sd	a1,8(a4)
    802033da:	eb10                	sd	a2,16(a4)
    802033dc:	ef14                	sd	a3,24(a4)
    802033de:	02078793          	addi	a5,a5,32
    802033e2:	02070713          	addi	a4,a4,32
    802033e6:	ff0794e3          	bne	a5,a6,802033ce <sys_uname+0x32>
    802033ea:	4394                	lw	a3,0(a5)
    802033ec:	c314                	sw	a3,0(a4)
    802033ee:	0047d783          	lhu	a5,4(a5)
    802033f2:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    802033f6:	18600613          	li	a2,390
    802033fa:	e6040593          	addi	a1,s0,-416
    802033fe:	fe843503          	ld	a0,-24(s0)
    80203402:	ffffe097          	auipc	ra,0xffffe
    80203406:	fb6080e7          	jalr	-74(ra) # 802013b8 <copyout2>
    8020340a:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
    8020340c:	60fa                	ld	ra,408(sp)
    8020340e:	645a                	ld	s0,400(sp)
    80203410:	611d                	addi	sp,sp,416
    80203412:	8082                	ret

0000000080203414 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203414:	7139                	addi	sp,sp,-64
    80203416:	fc06                	sd	ra,56(sp)
    80203418:	f822                	sd	s0,48(sp)
    8020341a:	f426                	sd	s1,40(sp)
    8020341c:	f04a                	sd	s2,32(sp)
    8020341e:	ec4e                	sd	s3,24(sp)
    80203420:	e852                	sd	s4,16(sp)
    80203422:	e456                	sd	s5,8(sp)
    80203424:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203426:	00006597          	auipc	a1,0x6
    8020342a:	67a58593          	addi	a1,a1,1658 # 80209aa0 <etext+0xaa0>
    8020342e:	00018517          	auipc	a0,0x18
    80203432:	6c250513          	addi	a0,a0,1730 # 8021baf0 <bcache>
    80203436:	ffffd097          	auipc	ra,0xffffd
    8020343a:	274080e7          	jalr	628(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    8020343e:	0001c797          	auipc	a5,0x1c
    80203442:	6b278793          	addi	a5,a5,1714 # 8021faf0 <bcache+0x4000>
    80203446:	0001d717          	auipc	a4,0x1d
    8020344a:	d1270713          	addi	a4,a4,-750 # 80220158 <bcache+0x4668>
    8020344e:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203452:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203456:	00018497          	auipc	s1,0x18
    8020345a:	6b248493          	addi	s1,s1,1714 # 8021bb08 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    8020345e:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203460:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203462:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203464:	00006a97          	auipc	s5,0x6
    80203468:	644a8a93          	addi	s5,s5,1604 # 80209aa8 <etext+0xaa8>
    b->refcnt = 0;
    8020346c:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203470:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203474:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203478:	6b893783          	ld	a5,1720(s2)
    8020347c:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    8020347e:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203482:	85d6                	mv	a1,s5
    80203484:	01048513          	addi	a0,s1,16
    80203488:	00000097          	auipc	ra,0x0
    8020348c:	26c080e7          	jalr	620(ra) # 802036f4 <initsleeplock>
    bcache.head.next->prev = b;
    80203490:	6b893783          	ld	a5,1720(s2)
    80203494:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203496:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    8020349a:	25848493          	addi	s1,s1,600
    8020349e:	fd3497e3          	bne	s1,s3,8020346c <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    802034a2:	70e2                	ld	ra,56(sp)
    802034a4:	7442                	ld	s0,48(sp)
    802034a6:	74a2                	ld	s1,40(sp)
    802034a8:	7902                	ld	s2,32(sp)
    802034aa:	69e2                	ld	s3,24(sp)
    802034ac:	6a42                	ld	s4,16(sp)
    802034ae:	6aa2                	ld	s5,8(sp)
    802034b0:	6121                	addi	sp,sp,64
    802034b2:	8082                	ret

00000000802034b4 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    802034b4:	7179                	addi	sp,sp,-48
    802034b6:	f406                	sd	ra,40(sp)
    802034b8:	f022                	sd	s0,32(sp)
    802034ba:	ec26                	sd	s1,24(sp)
    802034bc:	e84a                	sd	s2,16(sp)
    802034be:	e44e                	sd	s3,8(sp)
    802034c0:	1800                	addi	s0,sp,48
    802034c2:	892a                	mv	s2,a0
    802034c4:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    802034c6:	00018517          	auipc	a0,0x18
    802034ca:	62a50513          	addi	a0,a0,1578 # 8021baf0 <bcache>
    802034ce:	ffffd097          	auipc	ra,0xffffd
    802034d2:	220080e7          	jalr	544(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    802034d6:	0001d497          	auipc	s1,0x1d
    802034da:	cd24b483          	ld	s1,-814(s1) # 802201a8 <bcache+0x46b8>
    802034de:	0001d797          	auipc	a5,0x1d
    802034e2:	c7a78793          	addi	a5,a5,-902 # 80220158 <bcache+0x4668>
    802034e6:	02f48f63          	beq	s1,a5,80203524 <bread+0x70>
    802034ea:	873e                	mv	a4,a5
    802034ec:	a021                	j	802034f4 <bread+0x40>
    802034ee:	68a4                	ld	s1,80(s1)
    802034f0:	02e48a63          	beq	s1,a4,80203524 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    802034f4:	449c                	lw	a5,8(s1)
    802034f6:	ff279ce3          	bne	a5,s2,802034ee <bread+0x3a>
    802034fa:	44dc                	lw	a5,12(s1)
    802034fc:	ff3799e3          	bne	a5,s3,802034ee <bread+0x3a>
      b->refcnt++;
    80203500:	40bc                	lw	a5,64(s1)
    80203502:	2785                	addiw	a5,a5,1
    80203504:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203506:	00018517          	auipc	a0,0x18
    8020350a:	5ea50513          	addi	a0,a0,1514 # 8021baf0 <bcache>
    8020350e:	ffffd097          	auipc	ra,0xffffd
    80203512:	234080e7          	jalr	564(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203516:	01048513          	addi	a0,s1,16
    8020351a:	00000097          	auipc	ra,0x0
    8020351e:	214080e7          	jalr	532(ra) # 8020372e <acquiresleep>
      return b;
    80203522:	a8b9                	j	80203580 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203524:	0001d497          	auipc	s1,0x1d
    80203528:	c7c4b483          	ld	s1,-900(s1) # 802201a0 <bcache+0x46b0>
    8020352c:	0001d797          	auipc	a5,0x1d
    80203530:	c2c78793          	addi	a5,a5,-980 # 80220158 <bcache+0x4668>
    80203534:	00f48863          	beq	s1,a5,80203544 <bread+0x90>
    80203538:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    8020353a:	40bc                	lw	a5,64(s1)
    8020353c:	cf81                	beqz	a5,80203554 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    8020353e:	64a4                	ld	s1,72(s1)
    80203540:	fee49de3          	bne	s1,a4,8020353a <bread+0x86>
  panic("bget: no buffers");
    80203544:	00006517          	auipc	a0,0x6
    80203548:	56c50513          	addi	a0,a0,1388 # 80209ab0 <etext+0xab0>
    8020354c:	ffffd097          	auipc	ra,0xffffd
    80203550:	bf8080e7          	jalr	-1032(ra) # 80200144 <panic>
      b->dev = dev;
    80203554:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    80203558:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    8020355c:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80203560:	4785                	li	a5,1
    80203562:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203564:	00018517          	auipc	a0,0x18
    80203568:	58c50513          	addi	a0,a0,1420 # 8021baf0 <bcache>
    8020356c:	ffffd097          	auipc	ra,0xffffd
    80203570:	1d6080e7          	jalr	470(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203574:	01048513          	addi	a0,s1,16
    80203578:	00000097          	auipc	ra,0x0
    8020357c:	1b6080e7          	jalr	438(ra) # 8020372e <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80203580:	409c                	lw	a5,0(s1)
    80203582:	cb89                	beqz	a5,80203594 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80203584:	8526                	mv	a0,s1
    80203586:	70a2                	ld	ra,40(sp)
    80203588:	7402                	ld	s0,32(sp)
    8020358a:	64e2                	ld	s1,24(sp)
    8020358c:	6942                	ld	s2,16(sp)
    8020358e:	69a2                	ld	s3,8(sp)
    80203590:	6145                	addi	sp,sp,48
    80203592:	8082                	ret
    disk_read(b);
    80203594:	8526                	mv	a0,s1
    80203596:	00002097          	auipc	ra,0x2
    8020359a:	cac080e7          	jalr	-852(ra) # 80205242 <disk_read>
    b->valid = 1;
    8020359e:	4785                	li	a5,1
    802035a0:	c09c                	sw	a5,0(s1)
  return b;
    802035a2:	b7cd                	j	80203584 <bread+0xd0>

00000000802035a4 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    802035a4:	1101                	addi	sp,sp,-32
    802035a6:	ec06                	sd	ra,24(sp)
    802035a8:	e822                	sd	s0,16(sp)
    802035aa:	e426                	sd	s1,8(sp)
    802035ac:	1000                	addi	s0,sp,32
    802035ae:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802035b0:	0541                	addi	a0,a0,16
    802035b2:	00000097          	auipc	ra,0x0
    802035b6:	216080e7          	jalr	534(ra) # 802037c8 <holdingsleep>
    802035ba:	c919                	beqz	a0,802035d0 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    802035bc:	8526                	mv	a0,s1
    802035be:	00002097          	auipc	ra,0x2
    802035c2:	c9e080e7          	jalr	-866(ra) # 8020525c <disk_write>
}
    802035c6:	60e2                	ld	ra,24(sp)
    802035c8:	6442                	ld	s0,16(sp)
    802035ca:	64a2                	ld	s1,8(sp)
    802035cc:	6105                	addi	sp,sp,32
    802035ce:	8082                	ret
    panic("bwrite");
    802035d0:	00006517          	auipc	a0,0x6
    802035d4:	4f850513          	addi	a0,a0,1272 # 80209ac8 <etext+0xac8>
    802035d8:	ffffd097          	auipc	ra,0xffffd
    802035dc:	b6c080e7          	jalr	-1172(ra) # 80200144 <panic>

00000000802035e0 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    802035e0:	1101                	addi	sp,sp,-32
    802035e2:	ec06                	sd	ra,24(sp)
    802035e4:	e822                	sd	s0,16(sp)
    802035e6:	e426                	sd	s1,8(sp)
    802035e8:	e04a                	sd	s2,0(sp)
    802035ea:	1000                	addi	s0,sp,32
    802035ec:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802035ee:	01050913          	addi	s2,a0,16
    802035f2:	854a                	mv	a0,s2
    802035f4:	00000097          	auipc	ra,0x0
    802035f8:	1d4080e7          	jalr	468(ra) # 802037c8 <holdingsleep>
    802035fc:	c925                	beqz	a0,8020366c <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802035fe:	854a                	mv	a0,s2
    80203600:	00000097          	auipc	ra,0x0
    80203604:	184080e7          	jalr	388(ra) # 80203784 <releasesleep>

  acquire(&bcache.lock);
    80203608:	00018517          	auipc	a0,0x18
    8020360c:	4e850513          	addi	a0,a0,1256 # 8021baf0 <bcache>
    80203610:	ffffd097          	auipc	ra,0xffffd
    80203614:	0de080e7          	jalr	222(ra) # 802006ee <acquire>
  b->refcnt--;
    80203618:	40bc                	lw	a5,64(s1)
    8020361a:	37fd                	addiw	a5,a5,-1
    8020361c:	0007871b          	sext.w	a4,a5
    80203620:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80203622:	e71d                	bnez	a4,80203650 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80203624:	68b8                	ld	a4,80(s1)
    80203626:	64bc                	ld	a5,72(s1)
    80203628:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    8020362a:	68b8                	ld	a4,80(s1)
    8020362c:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    8020362e:	0001c797          	auipc	a5,0x1c
    80203632:	4c278793          	addi	a5,a5,1218 # 8021faf0 <bcache+0x4000>
    80203636:	6b87b703          	ld	a4,1720(a5)
    8020363a:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    8020363c:	0001d717          	auipc	a4,0x1d
    80203640:	b1c70713          	addi	a4,a4,-1252 # 80220158 <bcache+0x4668>
    80203644:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80203646:	6b87b703          	ld	a4,1720(a5)
    8020364a:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    8020364c:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80203650:	00018517          	auipc	a0,0x18
    80203654:	4a050513          	addi	a0,a0,1184 # 8021baf0 <bcache>
    80203658:	ffffd097          	auipc	ra,0xffffd
    8020365c:	0ea080e7          	jalr	234(ra) # 80200742 <release>
}
    80203660:	60e2                	ld	ra,24(sp)
    80203662:	6442                	ld	s0,16(sp)
    80203664:	64a2                	ld	s1,8(sp)
    80203666:	6902                	ld	s2,0(sp)
    80203668:	6105                	addi	sp,sp,32
    8020366a:	8082                	ret
    panic("brelse");
    8020366c:	00006517          	auipc	a0,0x6
    80203670:	46450513          	addi	a0,a0,1124 # 80209ad0 <etext+0xad0>
    80203674:	ffffd097          	auipc	ra,0xffffd
    80203678:	ad0080e7          	jalr	-1328(ra) # 80200144 <panic>

000000008020367c <bpin>:

void
bpin(struct buf *b) {
    8020367c:	1101                	addi	sp,sp,-32
    8020367e:	ec06                	sd	ra,24(sp)
    80203680:	e822                	sd	s0,16(sp)
    80203682:	e426                	sd	s1,8(sp)
    80203684:	1000                	addi	s0,sp,32
    80203686:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80203688:	00018517          	auipc	a0,0x18
    8020368c:	46850513          	addi	a0,a0,1128 # 8021baf0 <bcache>
    80203690:	ffffd097          	auipc	ra,0xffffd
    80203694:	05e080e7          	jalr	94(ra) # 802006ee <acquire>
  b->refcnt++;
    80203698:	40bc                	lw	a5,64(s1)
    8020369a:	2785                	addiw	a5,a5,1
    8020369c:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    8020369e:	00018517          	auipc	a0,0x18
    802036a2:	45250513          	addi	a0,a0,1106 # 8021baf0 <bcache>
    802036a6:	ffffd097          	auipc	ra,0xffffd
    802036aa:	09c080e7          	jalr	156(ra) # 80200742 <release>
}
    802036ae:	60e2                	ld	ra,24(sp)
    802036b0:	6442                	ld	s0,16(sp)
    802036b2:	64a2                	ld	s1,8(sp)
    802036b4:	6105                	addi	sp,sp,32
    802036b6:	8082                	ret

00000000802036b8 <bunpin>:

void
bunpin(struct buf *b) {
    802036b8:	1101                	addi	sp,sp,-32
    802036ba:	ec06                	sd	ra,24(sp)
    802036bc:	e822                	sd	s0,16(sp)
    802036be:	e426                	sd	s1,8(sp)
    802036c0:	1000                	addi	s0,sp,32
    802036c2:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    802036c4:	00018517          	auipc	a0,0x18
    802036c8:	42c50513          	addi	a0,a0,1068 # 8021baf0 <bcache>
    802036cc:	ffffd097          	auipc	ra,0xffffd
    802036d0:	022080e7          	jalr	34(ra) # 802006ee <acquire>
  b->refcnt--;
    802036d4:	40bc                	lw	a5,64(s1)
    802036d6:	37fd                	addiw	a5,a5,-1
    802036d8:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    802036da:	00018517          	auipc	a0,0x18
    802036de:	41650513          	addi	a0,a0,1046 # 8021baf0 <bcache>
    802036e2:	ffffd097          	auipc	ra,0xffffd
    802036e6:	060080e7          	jalr	96(ra) # 80200742 <release>
}
    802036ea:	60e2                	ld	ra,24(sp)
    802036ec:	6442                	ld	s0,16(sp)
    802036ee:	64a2                	ld	s1,8(sp)
    802036f0:	6105                	addi	sp,sp,32
    802036f2:	8082                	ret

00000000802036f4 <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802036f4:	1101                	addi	sp,sp,-32
    802036f6:	ec06                	sd	ra,24(sp)
    802036f8:	e822                	sd	s0,16(sp)
    802036fa:	e426                	sd	s1,8(sp)
    802036fc:	e04a                	sd	s2,0(sp)
    802036fe:	1000                	addi	s0,sp,32
    80203700:	84aa                	mv	s1,a0
    80203702:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80203704:	00006597          	auipc	a1,0x6
    80203708:	3d458593          	addi	a1,a1,980 # 80209ad8 <etext+0xad8>
    8020370c:	0521                	addi	a0,a0,8
    8020370e:	ffffd097          	auipc	ra,0xffffd
    80203712:	f9c080e7          	jalr	-100(ra) # 802006aa <initlock>
  lk->name = name;
    80203716:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    8020371a:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    8020371e:	0204a423          	sw	zero,40(s1)
}
    80203722:	60e2                	ld	ra,24(sp)
    80203724:	6442                	ld	s0,16(sp)
    80203726:	64a2                	ld	s1,8(sp)
    80203728:	6902                	ld	s2,0(sp)
    8020372a:	6105                	addi	sp,sp,32
    8020372c:	8082                	ret

000000008020372e <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    8020372e:	1101                	addi	sp,sp,-32
    80203730:	ec06                	sd	ra,24(sp)
    80203732:	e822                	sd	s0,16(sp)
    80203734:	e426                	sd	s1,8(sp)
    80203736:	e04a                	sd	s2,0(sp)
    80203738:	1000                	addi	s0,sp,32
    8020373a:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    8020373c:	00850913          	addi	s2,a0,8
    80203740:	854a                	mv	a0,s2
    80203742:	ffffd097          	auipc	ra,0xffffd
    80203746:	fac080e7          	jalr	-84(ra) # 802006ee <acquire>
  while (lk->locked) {
    8020374a:	409c                	lw	a5,0(s1)
    8020374c:	cb89                	beqz	a5,8020375e <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    8020374e:	85ca                	mv	a1,s2
    80203750:	8526                	mv	a0,s1
    80203752:	fffff097          	auipc	ra,0xfffff
    80203756:	bc0080e7          	jalr	-1088(ra) # 80202312 <sleep>
  while (lk->locked) {
    8020375a:	409c                	lw	a5,0(s1)
    8020375c:	fbed                	bnez	a5,8020374e <acquiresleep+0x20>
  }
  lk->locked = 1;
    8020375e:	4785                	li	a5,1
    80203760:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80203762:	ffffe097          	auipc	ra,0xffffe
    80203766:	32c080e7          	jalr	812(ra) # 80201a8e <myproc>
    8020376a:	5d1c                	lw	a5,56(a0)
    8020376c:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    8020376e:	854a                	mv	a0,s2
    80203770:	ffffd097          	auipc	ra,0xffffd
    80203774:	fd2080e7          	jalr	-46(ra) # 80200742 <release>
}
    80203778:	60e2                	ld	ra,24(sp)
    8020377a:	6442                	ld	s0,16(sp)
    8020377c:	64a2                	ld	s1,8(sp)
    8020377e:	6902                	ld	s2,0(sp)
    80203780:	6105                	addi	sp,sp,32
    80203782:	8082                	ret

0000000080203784 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80203784:	1101                	addi	sp,sp,-32
    80203786:	ec06                	sd	ra,24(sp)
    80203788:	e822                	sd	s0,16(sp)
    8020378a:	e426                	sd	s1,8(sp)
    8020378c:	e04a                	sd	s2,0(sp)
    8020378e:	1000                	addi	s0,sp,32
    80203790:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80203792:	00850913          	addi	s2,a0,8
    80203796:	854a                	mv	a0,s2
    80203798:	ffffd097          	auipc	ra,0xffffd
    8020379c:	f56080e7          	jalr	-170(ra) # 802006ee <acquire>
  lk->locked = 0;
    802037a0:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802037a4:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    802037a8:	8526                	mv	a0,s1
    802037aa:	fffff097          	auipc	ra,0xfffff
    802037ae:	ce4080e7          	jalr	-796(ra) # 8020248e <wakeup>
  release(&lk->lk);
    802037b2:	854a                	mv	a0,s2
    802037b4:	ffffd097          	auipc	ra,0xffffd
    802037b8:	f8e080e7          	jalr	-114(ra) # 80200742 <release>
}
    802037bc:	60e2                	ld	ra,24(sp)
    802037be:	6442                	ld	s0,16(sp)
    802037c0:	64a2                	ld	s1,8(sp)
    802037c2:	6902                	ld	s2,0(sp)
    802037c4:	6105                	addi	sp,sp,32
    802037c6:	8082                	ret

00000000802037c8 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    802037c8:	7179                	addi	sp,sp,-48
    802037ca:	f406                	sd	ra,40(sp)
    802037cc:	f022                	sd	s0,32(sp)
    802037ce:	ec26                	sd	s1,24(sp)
    802037d0:	e84a                	sd	s2,16(sp)
    802037d2:	1800                	addi	s0,sp,48
    802037d4:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    802037d6:	00850913          	addi	s2,a0,8
    802037da:	854a                	mv	a0,s2
    802037dc:	ffffd097          	auipc	ra,0xffffd
    802037e0:	f12080e7          	jalr	-238(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    802037e4:	409c                	lw	a5,0(s1)
    802037e6:	ef91                	bnez	a5,80203802 <holdingsleep+0x3a>
    802037e8:	4481                	li	s1,0
  release(&lk->lk);
    802037ea:	854a                	mv	a0,s2
    802037ec:	ffffd097          	auipc	ra,0xffffd
    802037f0:	f56080e7          	jalr	-170(ra) # 80200742 <release>
  return r;
}
    802037f4:	8526                	mv	a0,s1
    802037f6:	70a2                	ld	ra,40(sp)
    802037f8:	7402                	ld	s0,32(sp)
    802037fa:	64e2                	ld	s1,24(sp)
    802037fc:	6942                	ld	s2,16(sp)
    802037fe:	6145                	addi	sp,sp,48
    80203800:	8082                	ret
    80203802:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80203804:	0284a983          	lw	s3,40(s1)
    80203808:	ffffe097          	auipc	ra,0xffffe
    8020380c:	286080e7          	jalr	646(ra) # 80201a8e <myproc>
    80203810:	5d04                	lw	s1,56(a0)
    80203812:	413484b3          	sub	s1,s1,s3
    80203816:	0014b493          	seqz	s1,s1
    8020381a:	69a2                	ld	s3,8(sp)
    8020381c:	b7f9                	j	802037ea <holdingsleep+0x22>

000000008020381e <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    8020381e:	1101                	addi	sp,sp,-32
    80203820:	ec06                	sd	ra,24(sp)
    80203822:	e822                	sd	s0,16(sp)
    80203824:	e426                	sd	s1,8(sp)
    80203826:	e04a                	sd	s2,0(sp)
    80203828:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    8020382a:	00006597          	auipc	a1,0x6
    8020382e:	2be58593          	addi	a1,a1,702 # 80209ae8 <etext+0xae8>
    80203832:	0001d517          	auipc	a0,0x1d
    80203836:	c1e50513          	addi	a0,a0,-994 # 80220450 <ftable>
    8020383a:	ffffd097          	auipc	ra,0xffffd
    8020383e:	e70080e7          	jalr	-400(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203842:	0001d497          	auipc	s1,0x1d
    80203846:	c2648493          	addi	s1,s1,-986 # 80220468 <ftable+0x18>
    8020384a:	0001e917          	auipc	s2,0x1e
    8020384e:	bbe90913          	addi	s2,s2,-1090 # 80221408 <tickslock>
    memset(f, 0, sizeof(struct file));
    80203852:	02800613          	li	a2,40
    80203856:	4581                	li	a1,0
    80203858:	8526                	mv	a0,s1
    8020385a:	ffffd097          	auipc	ra,0xffffd
    8020385e:	f30080e7          	jalr	-208(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203862:	02848493          	addi	s1,s1,40
    80203866:	ff2496e3          	bne	s1,s2,80203852 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    8020386a:	60e2                	ld	ra,24(sp)
    8020386c:	6442                	ld	s0,16(sp)
    8020386e:	64a2                	ld	s1,8(sp)
    80203870:	6902                	ld	s2,0(sp)
    80203872:	6105                	addi	sp,sp,32
    80203874:	8082                	ret

0000000080203876 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80203876:	1101                	addi	sp,sp,-32
    80203878:	ec06                	sd	ra,24(sp)
    8020387a:	e822                	sd	s0,16(sp)
    8020387c:	e426                	sd	s1,8(sp)
    8020387e:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80203880:	0001d517          	auipc	a0,0x1d
    80203884:	bd050513          	addi	a0,a0,-1072 # 80220450 <ftable>
    80203888:	ffffd097          	auipc	ra,0xffffd
    8020388c:	e66080e7          	jalr	-410(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80203890:	0001d497          	auipc	s1,0x1d
    80203894:	bd848493          	addi	s1,s1,-1064 # 80220468 <ftable+0x18>
    80203898:	0001e717          	auipc	a4,0x1e
    8020389c:	b7070713          	addi	a4,a4,-1168 # 80221408 <tickslock>
    if(f->ref == 0){
    802038a0:	40dc                	lw	a5,4(s1)
    802038a2:	cf99                	beqz	a5,802038c0 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802038a4:	02848493          	addi	s1,s1,40
    802038a8:	fee49ce3          	bne	s1,a4,802038a0 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    802038ac:	0001d517          	auipc	a0,0x1d
    802038b0:	ba450513          	addi	a0,a0,-1116 # 80220450 <ftable>
    802038b4:	ffffd097          	auipc	ra,0xffffd
    802038b8:	e8e080e7          	jalr	-370(ra) # 80200742 <release>
  return NULL;
    802038bc:	4481                	li	s1,0
    802038be:	a819                	j	802038d4 <filealloc+0x5e>
      f->ref = 1;
    802038c0:	4785                	li	a5,1
    802038c2:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    802038c4:	0001d517          	auipc	a0,0x1d
    802038c8:	b8c50513          	addi	a0,a0,-1140 # 80220450 <ftable>
    802038cc:	ffffd097          	auipc	ra,0xffffd
    802038d0:	e76080e7          	jalr	-394(ra) # 80200742 <release>
}
    802038d4:	8526                	mv	a0,s1
    802038d6:	60e2                	ld	ra,24(sp)
    802038d8:	6442                	ld	s0,16(sp)
    802038da:	64a2                	ld	s1,8(sp)
    802038dc:	6105                	addi	sp,sp,32
    802038de:	8082                	ret

00000000802038e0 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    802038e0:	1101                	addi	sp,sp,-32
    802038e2:	ec06                	sd	ra,24(sp)
    802038e4:	e822                	sd	s0,16(sp)
    802038e6:	e426                	sd	s1,8(sp)
    802038e8:	1000                	addi	s0,sp,32
    802038ea:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    802038ec:	0001d517          	auipc	a0,0x1d
    802038f0:	b6450513          	addi	a0,a0,-1180 # 80220450 <ftable>
    802038f4:	ffffd097          	auipc	ra,0xffffd
    802038f8:	dfa080e7          	jalr	-518(ra) # 802006ee <acquire>
  if(f->ref < 1)
    802038fc:	40dc                	lw	a5,4(s1)
    802038fe:	02f05263          	blez	a5,80203922 <filedup+0x42>
    panic("filedup");
  f->ref++;
    80203902:	2785                	addiw	a5,a5,1
    80203904:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    80203906:	0001d517          	auipc	a0,0x1d
    8020390a:	b4a50513          	addi	a0,a0,-1206 # 80220450 <ftable>
    8020390e:	ffffd097          	auipc	ra,0xffffd
    80203912:	e34080e7          	jalr	-460(ra) # 80200742 <release>
  return f;
}
    80203916:	8526                	mv	a0,s1
    80203918:	60e2                	ld	ra,24(sp)
    8020391a:	6442                	ld	s0,16(sp)
    8020391c:	64a2                	ld	s1,8(sp)
    8020391e:	6105                	addi	sp,sp,32
    80203920:	8082                	ret
    panic("filedup");
    80203922:	00006517          	auipc	a0,0x6
    80203926:	1ce50513          	addi	a0,a0,462 # 80209af0 <etext+0xaf0>
    8020392a:	ffffd097          	auipc	ra,0xffffd
    8020392e:	81a080e7          	jalr	-2022(ra) # 80200144 <panic>

0000000080203932 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    80203932:	7139                	addi	sp,sp,-64
    80203934:	fc06                	sd	ra,56(sp)
    80203936:	f822                	sd	s0,48(sp)
    80203938:	f426                	sd	s1,40(sp)
    8020393a:	0080                	addi	s0,sp,64
    8020393c:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    8020393e:	0001d517          	auipc	a0,0x1d
    80203942:	b1250513          	addi	a0,a0,-1262 # 80220450 <ftable>
    80203946:	ffffd097          	auipc	ra,0xffffd
    8020394a:	da8080e7          	jalr	-600(ra) # 802006ee <acquire>
  if(f->ref < 1)
    8020394e:	40dc                	lw	a5,4(s1)
    80203950:	04f05b63          	blez	a5,802039a6 <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80203954:	37fd                	addiw	a5,a5,-1
    80203956:	0007871b          	sext.w	a4,a5
    8020395a:	c0dc                	sw	a5,4(s1)
    8020395c:	06e04163          	bgtz	a4,802039be <fileclose+0x8c>
    80203960:	f04a                	sd	s2,32(sp)
    80203962:	ec4e                	sd	s3,24(sp)
    80203964:	e852                	sd	s4,16(sp)
    80203966:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80203968:	0004a903          	lw	s2,0(s1)
    8020396c:	0094ca03          	lbu	s4,9(s1)
    80203970:	0104b983          	ld	s3,16(s1)
    80203974:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    80203978:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    8020397c:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80203980:	0001d517          	auipc	a0,0x1d
    80203984:	ad050513          	addi	a0,a0,-1328 # 80220450 <ftable>
    80203988:	ffffd097          	auipc	ra,0xffffd
    8020398c:	dba080e7          	jalr	-582(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80203990:	4785                	li	a5,1
    80203992:	04f90363          	beq	s2,a5,802039d8 <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80203996:	4789                	li	a5,2
    80203998:	04f90b63          	beq	s2,a5,802039ee <fileclose+0xbc>
    8020399c:	7902                	ld	s2,32(sp)
    8020399e:	69e2                	ld	s3,24(sp)
    802039a0:	6a42                	ld	s4,16(sp)
    802039a2:	6aa2                	ld	s5,8(sp)
    802039a4:	a02d                	j	802039ce <fileclose+0x9c>
    802039a6:	f04a                	sd	s2,32(sp)
    802039a8:	ec4e                	sd	s3,24(sp)
    802039aa:	e852                	sd	s4,16(sp)
    802039ac:	e456                	sd	s5,8(sp)
    panic("fileclose");
    802039ae:	00006517          	auipc	a0,0x6
    802039b2:	14a50513          	addi	a0,a0,330 # 80209af8 <etext+0xaf8>
    802039b6:	ffffc097          	auipc	ra,0xffffc
    802039ba:	78e080e7          	jalr	1934(ra) # 80200144 <panic>
    release(&ftable.lock);
    802039be:	0001d517          	auipc	a0,0x1d
    802039c2:	a9250513          	addi	a0,a0,-1390 # 80220450 <ftable>
    802039c6:	ffffd097          	auipc	ra,0xffffd
    802039ca:	d7c080e7          	jalr	-644(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    802039ce:	70e2                	ld	ra,56(sp)
    802039d0:	7442                	ld	s0,48(sp)
    802039d2:	74a2                	ld	s1,40(sp)
    802039d4:	6121                	addi	sp,sp,64
    802039d6:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    802039d8:	85d2                	mv	a1,s4
    802039da:	854e                	mv	a0,s3
    802039dc:	00000097          	auipc	ra,0x0
    802039e0:	3e6080e7          	jalr	998(ra) # 80203dc2 <pipeclose>
    802039e4:	7902                	ld	s2,32(sp)
    802039e6:	69e2                	ld	s3,24(sp)
    802039e8:	6a42                	ld	s4,16(sp)
    802039ea:	6aa2                	ld	s5,8(sp)
    802039ec:	b7cd                	j	802039ce <fileclose+0x9c>
    eput(ff.ep);
    802039ee:	8556                	mv	a0,s5
    802039f0:	00003097          	auipc	ra,0x3
    802039f4:	ae4080e7          	jalr	-1308(ra) # 802064d4 <eput>
    802039f8:	7902                	ld	s2,32(sp)
    802039fa:	69e2                	ld	s3,24(sp)
    802039fc:	6a42                	ld	s4,16(sp)
    802039fe:	6aa2                	ld	s5,8(sp)
    80203a00:	b7f9                	j	802039ce <fileclose+0x9c>

0000000080203a02 <filestat>:
filestat(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();
  struct stat st;
  
  if(f->type == FD_ENTRY){
    80203a02:	4118                	lw	a4,0(a0)
    80203a04:	4789                	li	a5,2
    80203a06:	04f71e63          	bne	a4,a5,80203a62 <filestat+0x60>
{
    80203a0a:	7159                	addi	sp,sp,-112
    80203a0c:	f486                	sd	ra,104(sp)
    80203a0e:	f0a2                	sd	s0,96(sp)
    80203a10:	eca6                	sd	s1,88(sp)
    80203a12:	e8ca                	sd	s2,80(sp)
    80203a14:	e4ce                	sd	s3,72(sp)
    80203a16:	1880                	addi	s0,sp,112
    80203a18:	84aa                	mv	s1,a0
    80203a1a:	892e                	mv	s2,a1
    elock(f->ep);
    80203a1c:	6d08                	ld	a0,24(a0)
    80203a1e:	00003097          	auipc	ra,0x3
    80203a22:	a32080e7          	jalr	-1486(ra) # 80206450 <elock>
    estat(f->ep, &st);
    80203a26:	f9840993          	addi	s3,s0,-104
    80203a2a:	85ce                	mv	a1,s3
    80203a2c:	6c88                	ld	a0,24(s1)
    80203a2e:	00003097          	auipc	ra,0x3
    80203a32:	be2080e7          	jalr	-1054(ra) # 80206610 <estat>
    eunlock(f->ep);
    80203a36:	6c88                	ld	a0,24(s1)
    80203a38:	00003097          	auipc	ra,0x3
    80203a3c:	a4e080e7          	jalr	-1458(ra) # 80206486 <eunlock>
    // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203a40:	03800613          	li	a2,56
    80203a44:	85ce                	mv	a1,s3
    80203a46:	854a                	mv	a0,s2
    80203a48:	ffffe097          	auipc	ra,0xffffe
    80203a4c:	970080e7          	jalr	-1680(ra) # 802013b8 <copyout2>
    80203a50:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80203a54:	70a6                	ld	ra,104(sp)
    80203a56:	7406                	ld	s0,96(sp)
    80203a58:	64e6                	ld	s1,88(sp)
    80203a5a:	6946                	ld	s2,80(sp)
    80203a5c:	69a6                	ld	s3,72(sp)
    80203a5e:	6165                	addi	sp,sp,112
    80203a60:	8082                	ret
  return -1;
    80203a62:	557d                	li	a0,-1
}
    80203a64:	8082                	ret

0000000080203a66 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80203a66:	7179                	addi	sp,sp,-48
    80203a68:	f406                	sd	ra,40(sp)
    80203a6a:	f022                	sd	s0,32(sp)
    80203a6c:	e84a                	sd	s2,16(sp)
    80203a6e:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80203a70:	00854783          	lbu	a5,8(a0)
    80203a74:	cbc5                	beqz	a5,80203b24 <fileread+0xbe>
    80203a76:	ec26                	sd	s1,24(sp)
    80203a78:	e44e                	sd	s3,8(sp)
    80203a7a:	84aa                	mv	s1,a0
    80203a7c:	892e                	mv	s2,a1
    80203a7e:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80203a80:	411c                	lw	a5,0(a0)
    80203a82:	4709                	li	a4,2
    80203a84:	04e78c63          	beq	a5,a4,80203adc <fileread+0x76>
    80203a88:	470d                	li	a4,3
    80203a8a:	02e78363          	beq	a5,a4,80203ab0 <fileread+0x4a>
    80203a8e:	4705                	li	a4,1
    80203a90:	08e79263          	bne	a5,a4,80203b14 <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80203a94:	6908                	ld	a0,16(a0)
    80203a96:	00000097          	auipc	ra,0x0
    80203a9a:	492080e7          	jalr	1170(ra) # 80203f28 <piperead>
    80203a9e:	892a                	mv	s2,a0
        break;
    80203aa0:	64e2                	ld	s1,24(sp)
    80203aa2:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80203aa4:	854a                	mv	a0,s2
    80203aa6:	70a2                	ld	ra,40(sp)
    80203aa8:	7402                	ld	s0,32(sp)
    80203aaa:	6942                	ld	s2,16(sp)
    80203aac:	6145                	addi	sp,sp,48
    80203aae:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80203ab0:	02451783          	lh	a5,36(a0)
    80203ab4:	03079693          	slli	a3,a5,0x30
    80203ab8:	92c1                	srli	a3,a3,0x30
    80203aba:	4725                	li	a4,9
    80203abc:	06d76663          	bltu	a4,a3,80203b28 <fileread+0xc2>
    80203ac0:	0792                	slli	a5,a5,0x4
    80203ac2:	0001d717          	auipc	a4,0x1d
    80203ac6:	8ee70713          	addi	a4,a4,-1810 # 802203b0 <devsw>
    80203aca:	97ba                	add	a5,a5,a4
    80203acc:	639c                	ld	a5,0(a5)
    80203ace:	c3ad                	beqz	a5,80203b30 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80203ad0:	4505                	li	a0,1
    80203ad2:	9782                	jalr	a5
    80203ad4:	892a                	mv	s2,a0
        break;
    80203ad6:	64e2                	ld	s1,24(sp)
    80203ad8:	69a2                	ld	s3,8(sp)
    80203ada:	b7e9                	j	80203aa4 <fileread+0x3e>
        elock(f->ep);
    80203adc:	6d08                	ld	a0,24(a0)
    80203ade:	00003097          	auipc	ra,0x3
    80203ae2:	972080e7          	jalr	-1678(ra) # 80206450 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80203ae6:	874e                	mv	a4,s3
    80203ae8:	5094                	lw	a3,32(s1)
    80203aea:	864a                	mv	a2,s2
    80203aec:	4585                	li	a1,1
    80203aee:	6c88                	ld	a0,24(s1)
    80203af0:	00002097          	auipc	ra,0x2
    80203af4:	026080e7          	jalr	38(ra) # 80205b16 <eread>
    80203af8:	892a                	mv	s2,a0
    80203afa:	00a05563          	blez	a0,80203b04 <fileread+0x9e>
            f->off += r;
    80203afe:	509c                	lw	a5,32(s1)
    80203b00:	9fa9                	addw	a5,a5,a0
    80203b02:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    80203b04:	6c88                	ld	a0,24(s1)
    80203b06:	00003097          	auipc	ra,0x3
    80203b0a:	980080e7          	jalr	-1664(ra) # 80206486 <eunlock>
        break;
    80203b0e:	64e2                	ld	s1,24(sp)
    80203b10:	69a2                	ld	s3,8(sp)
    80203b12:	bf49                	j	80203aa4 <fileread+0x3e>
      panic("fileread");
    80203b14:	00006517          	auipc	a0,0x6
    80203b18:	ff450513          	addi	a0,a0,-12 # 80209b08 <etext+0xb08>
    80203b1c:	ffffc097          	auipc	ra,0xffffc
    80203b20:	628080e7          	jalr	1576(ra) # 80200144 <panic>
    return -1;
    80203b24:	597d                	li	s2,-1
    80203b26:	bfbd                	j	80203aa4 <fileread+0x3e>
          return -1;
    80203b28:	597d                	li	s2,-1
    80203b2a:	64e2                	ld	s1,24(sp)
    80203b2c:	69a2                	ld	s3,8(sp)
    80203b2e:	bf9d                	j	80203aa4 <fileread+0x3e>
    80203b30:	597d                	li	s2,-1
    80203b32:	64e2                	ld	s1,24(sp)
    80203b34:	69a2                	ld	s3,8(sp)
    80203b36:	b7bd                	j	80203aa4 <fileread+0x3e>

0000000080203b38 <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    80203b38:	7179                	addi	sp,sp,-48
    80203b3a:	f406                	sd	ra,40(sp)
    80203b3c:	f022                	sd	s0,32(sp)
    80203b3e:	e84a                	sd	s2,16(sp)
    80203b40:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    80203b42:	00954783          	lbu	a5,9(a0)
    80203b46:	cfdd                	beqz	a5,80203c04 <filewrite+0xcc>
    80203b48:	ec26                	sd	s1,24(sp)
    80203b4a:	e44e                	sd	s3,8(sp)
    80203b4c:	84aa                	mv	s1,a0
    80203b4e:	892e                	mv	s2,a1
    80203b50:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80203b52:	411c                	lw	a5,0(a0)
    80203b54:	4705                	li	a4,1
    80203b56:	04e78a63          	beq	a5,a4,80203baa <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    80203b5a:	470d                	li	a4,3
    80203b5c:	06e78063          	beq	a5,a4,80203bbc <filewrite+0x84>
    80203b60:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80203b62:	4709                	li	a4,2
    80203b64:	08e79863          	bne	a5,a4,80203bf4 <filewrite+0xbc>
    elock(f->ep);
    80203b68:	6d08                	ld	a0,24(a0)
    80203b6a:	00003097          	auipc	ra,0x3
    80203b6e:	8e6080e7          	jalr	-1818(ra) # 80206450 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203b72:	00098a1b          	sext.w	s4,s3
    80203b76:	8752                	mv	a4,s4
    80203b78:	5094                	lw	a3,32(s1)
    80203b7a:	864a                	mv	a2,s2
    80203b7c:	4585                	li	a1,1
    80203b7e:	6c88                	ld	a0,24(s1)
    80203b80:	00002097          	auipc	ra,0x2
    80203b84:	0a4080e7          	jalr	164(ra) # 80205c24 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    80203b88:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80203b8a:	05350f63          	beq	a0,s3,80203be8 <filewrite+0xb0>
    }
    eunlock(f->ep);
    80203b8e:	6c88                	ld	a0,24(s1)
    80203b90:	00003097          	auipc	ra,0x3
    80203b94:	8f6080e7          	jalr	-1802(ra) # 80206486 <eunlock>
    80203b98:	64e2                	ld	s1,24(sp)
    80203b9a:	69a2                	ld	s3,8(sp)
    80203b9c:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80203b9e:	854a                	mv	a0,s2
    80203ba0:	70a2                	ld	ra,40(sp)
    80203ba2:	7402                	ld	s0,32(sp)
    80203ba4:	6942                	ld	s2,16(sp)
    80203ba6:	6145                	addi	sp,sp,48
    80203ba8:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    80203baa:	6908                	ld	a0,16(a0)
    80203bac:	00000097          	auipc	ra,0x0
    80203bb0:	286080e7          	jalr	646(ra) # 80203e32 <pipewrite>
    80203bb4:	892a                	mv	s2,a0
    80203bb6:	64e2                	ld	s1,24(sp)
    80203bb8:	69a2                	ld	s3,8(sp)
    80203bba:	b7d5                	j	80203b9e <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80203bbc:	02451783          	lh	a5,36(a0)
    80203bc0:	03079693          	slli	a3,a5,0x30
    80203bc4:	92c1                	srli	a3,a3,0x30
    80203bc6:	4725                	li	a4,9
    80203bc8:	04d76063          	bltu	a4,a3,80203c08 <filewrite+0xd0>
    80203bcc:	0792                	slli	a5,a5,0x4
    80203bce:	0001c717          	auipc	a4,0x1c
    80203bd2:	7e270713          	addi	a4,a4,2018 # 802203b0 <devsw>
    80203bd6:	97ba                	add	a5,a5,a4
    80203bd8:	679c                	ld	a5,8(a5)
    80203bda:	cb9d                	beqz	a5,80203c10 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    80203bdc:	4505                	li	a0,1
    80203bde:	9782                	jalr	a5
    80203be0:	892a                	mv	s2,a0
    80203be2:	64e2                	ld	s1,24(sp)
    80203be4:	69a2                	ld	s3,8(sp)
    80203be6:	bf65                	j	80203b9e <filewrite+0x66>
      f->off += n;
    80203be8:	509c                	lw	a5,32(s1)
    80203bea:	014787bb          	addw	a5,a5,s4
    80203bee:	d09c                	sw	a5,32(s1)
      ret = n;
    80203bf0:	894e                	mv	s2,s3
    80203bf2:	bf71                	j	80203b8e <filewrite+0x56>
    panic("filewrite");
    80203bf4:	00006517          	auipc	a0,0x6
    80203bf8:	f2450513          	addi	a0,a0,-220 # 80209b18 <etext+0xb18>
    80203bfc:	ffffc097          	auipc	ra,0xffffc
    80203c00:	548080e7          	jalr	1352(ra) # 80200144 <panic>
    return -1;
    80203c04:	597d                	li	s2,-1
    80203c06:	bf61                	j	80203b9e <filewrite+0x66>
      return -1;
    80203c08:	597d                	li	s2,-1
    80203c0a:	64e2                	ld	s1,24(sp)
    80203c0c:	69a2                	ld	s3,8(sp)
    80203c0e:	bf41                	j	80203b9e <filewrite+0x66>
    80203c10:	597d                	li	s2,-1
    80203c12:	64e2                	ld	s1,24(sp)
    80203c14:	69a2                	ld	s3,8(sp)
    80203c16:	b761                	j	80203b9e <filewrite+0x66>

0000000080203c18 <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c18:	00854783          	lbu	a5,8(a0)
    80203c1c:	cfcd                	beqz	a5,80203cd6 <dirnext+0xbe>
{
    80203c1e:	7141                	addi	sp,sp,-496
    80203c20:	f786                	sd	ra,488(sp)
    80203c22:	f3a2                	sd	s0,480(sp)
    80203c24:	efa6                	sd	s1,472(sp)
    80203c26:	ff56                	sd	s5,440(sp)
    80203c28:	1b80                	addi	s0,sp,496
    80203c2a:	84aa                	mv	s1,a0
    80203c2c:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c2e:	6d18                	ld	a4,24(a0)
    80203c30:	10074783          	lbu	a5,256(a4)
    80203c34:	8bc1                	andi	a5,a5,16
    return -1;
    80203c36:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80203c38:	e799                	bnez	a5,80203c46 <dirnext+0x2e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    80203c3a:	70be                	ld	ra,488(sp)
    80203c3c:	741e                	ld	s0,480(sp)
    80203c3e:	64fe                	ld	s1,472(sp)
    80203c40:	7afa                	ld	s5,440(sp)
    80203c42:	617d                	addi	sp,sp,496
    80203c44:	8082                	ret
    80203c46:	ebca                	sd	s2,464(sp)
    80203c48:	e7ce                	sd	s3,456(sp)
    80203c4a:	e3d2                	sd	s4,448(sp)
  int count = 0;
    80203c4c:	e0042e23          	sw	zero,-484(s0)
  elock(f->ep);
    80203c50:	853a                	mv	a0,a4
    80203c52:	00002097          	auipc	ra,0x2
    80203c56:	7fe080e7          	jalr	2046(ra) # 80206450 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203c5a:	e1c40a13          	addi	s4,s0,-484
    80203c5e:	e5840993          	addi	s3,s0,-424
    80203c62:	a801                	j	80203c72 <dirnext+0x5a>
    f->off += count * 32;
    80203c64:	e1c42783          	lw	a5,-484(s0)
    80203c68:	0057979b          	slliw	a5,a5,0x5
    80203c6c:	5098                	lw	a4,32(s1)
    80203c6e:	9fb9                	addw	a5,a5,a4
    80203c70:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80203c72:	86d2                	mv	a3,s4
    80203c74:	5090                	lw	a2,32(s1)
    80203c76:	85ce                	mv	a1,s3
    80203c78:	6c88                	ld	a0,24(s1)
    80203c7a:	00003097          	auipc	ra,0x3
    80203c7e:	9de080e7          	jalr	-1570(ra) # 80206658 <enext>
    80203c82:	892a                	mv	s2,a0
    80203c84:	d165                	beqz	a0,80203c64 <dirnext+0x4c>
  eunlock(f->ep);
    80203c86:	6c88                	ld	a0,24(s1)
    80203c88:	00002097          	auipc	ra,0x2
    80203c8c:	7fe080e7          	jalr	2046(ra) # 80206486 <eunlock>
  if (ret == -1)
    80203c90:	57fd                	li	a5,-1
    return 0;
    80203c92:	4501                	li	a0,0
  if (ret == -1)
    80203c94:	04f90363          	beq	s2,a5,80203cda <dirnext+0xc2>
  f->off += count * 32;
    80203c98:	e1c42783          	lw	a5,-484(s0)
    80203c9c:	0057979b          	slliw	a5,a5,0x5
    80203ca0:	5098                	lw	a4,32(s1)
    80203ca2:	9fb9                	addw	a5,a5,a4
    80203ca4:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    80203ca6:	e2040493          	addi	s1,s0,-480
    80203caa:	85a6                	mv	a1,s1
    80203cac:	e5840513          	addi	a0,s0,-424
    80203cb0:	00003097          	auipc	ra,0x3
    80203cb4:	960080e7          	jalr	-1696(ra) # 80206610 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80203cb8:	03800613          	li	a2,56
    80203cbc:	85a6                	mv	a1,s1
    80203cbe:	8556                	mv	a0,s5
    80203cc0:	ffffd097          	auipc	ra,0xffffd
    80203cc4:	6f8080e7          	jalr	1784(ra) # 802013b8 <copyout2>
  return 1;
    80203cc8:	957d                	srai	a0,a0,0x3f
    80203cca:	00156513          	ori	a0,a0,1
    80203cce:	695e                	ld	s2,464(sp)
    80203cd0:	69be                	ld	s3,456(sp)
    80203cd2:	6a1e                	ld	s4,448(sp)
    80203cd4:	b79d                	j	80203c3a <dirnext+0x22>
    return -1;
    80203cd6:	557d                	li	a0,-1
    80203cd8:	8082                	ret
    80203cda:	695e                	ld	s2,464(sp)
    80203cdc:	69be                	ld	s3,456(sp)
    80203cde:	6a1e                	ld	s4,448(sp)
    80203ce0:	bfa9                	j	80203c3a <dirnext+0x22>

0000000080203ce2 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    80203ce2:	7179                	addi	sp,sp,-48
    80203ce4:	f406                	sd	ra,40(sp)
    80203ce6:	f022                	sd	s0,32(sp)
    80203ce8:	ec26                	sd	s1,24(sp)
    80203cea:	e052                	sd	s4,0(sp)
    80203cec:	1800                	addi	s0,sp,48
    80203cee:	84aa                	mv	s1,a0
    80203cf0:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80203cf2:	0005b023          	sd	zero,0(a1)
    80203cf6:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    80203cfa:	00000097          	auipc	ra,0x0
    80203cfe:	b7c080e7          	jalr	-1156(ra) # 80203876 <filealloc>
    80203d02:	e088                	sd	a0,0(s1)
    80203d04:	cd49                	beqz	a0,80203d9e <pipealloc+0xbc>
    80203d06:	00000097          	auipc	ra,0x0
    80203d0a:	b70080e7          	jalr	-1168(ra) # 80203876 <filealloc>
    80203d0e:	00aa3023          	sd	a0,0(s4)
    80203d12:	c141                	beqz	a0,80203d92 <pipealloc+0xb0>
    80203d14:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    80203d16:	ffffd097          	auipc	ra,0xffffd
    80203d1a:	86c080e7          	jalr	-1940(ra) # 80200582 <kalloc>
    80203d1e:	892a                	mv	s2,a0
    80203d20:	c13d                	beqz	a0,80203d86 <pipealloc+0xa4>
    80203d22:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80203d24:	4985                	li	s3,1
    80203d26:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80203d2a:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80203d2e:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80203d32:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80203d36:	00006597          	auipc	a1,0x6
    80203d3a:	c8a58593          	addi	a1,a1,-886 # 802099c0 <etext+0x9c0>
    80203d3e:	ffffd097          	auipc	ra,0xffffd
    80203d42:	96c080e7          	jalr	-1684(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    80203d46:	609c                	ld	a5,0(s1)
    80203d48:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80203d4c:	609c                	ld	a5,0(s1)
    80203d4e:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80203d52:	609c                	ld	a5,0(s1)
    80203d54:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80203d58:	609c                	ld	a5,0(s1)
    80203d5a:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80203d5e:	000a3783          	ld	a5,0(s4)
    80203d62:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80203d66:	000a3783          	ld	a5,0(s4)
    80203d6a:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80203d6e:	000a3783          	ld	a5,0(s4)
    80203d72:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80203d76:	000a3783          	ld	a5,0(s4)
    80203d7a:	0127b823          	sd	s2,16(a5)
  return 0;
    80203d7e:	4501                	li	a0,0
    80203d80:	6942                	ld	s2,16(sp)
    80203d82:	69a2                	ld	s3,8(sp)
    80203d84:	a03d                	j	80203db2 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80203d86:	6088                	ld	a0,0(s1)
    80203d88:	c119                	beqz	a0,80203d8e <pipealloc+0xac>
    80203d8a:	6942                	ld	s2,16(sp)
    80203d8c:	a029                	j	80203d96 <pipealloc+0xb4>
    80203d8e:	6942                	ld	s2,16(sp)
    80203d90:	a039                	j	80203d9e <pipealloc+0xbc>
    80203d92:	6088                	ld	a0,0(s1)
    80203d94:	c50d                	beqz	a0,80203dbe <pipealloc+0xdc>
    fileclose(*f0);
    80203d96:	00000097          	auipc	ra,0x0
    80203d9a:	b9c080e7          	jalr	-1124(ra) # 80203932 <fileclose>
  if(*f1)
    80203d9e:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80203da2:	557d                	li	a0,-1
  if(*f1)
    80203da4:	c799                	beqz	a5,80203db2 <pipealloc+0xd0>
    fileclose(*f1);
    80203da6:	853e                	mv	a0,a5
    80203da8:	00000097          	auipc	ra,0x0
    80203dac:	b8a080e7          	jalr	-1142(ra) # 80203932 <fileclose>
  return -1;
    80203db0:	557d                	li	a0,-1
}
    80203db2:	70a2                	ld	ra,40(sp)
    80203db4:	7402                	ld	s0,32(sp)
    80203db6:	64e2                	ld	s1,24(sp)
    80203db8:	6a02                	ld	s4,0(sp)
    80203dba:	6145                	addi	sp,sp,48
    80203dbc:	8082                	ret
  return -1;
    80203dbe:	557d                	li	a0,-1
    80203dc0:	bfcd                	j	80203db2 <pipealloc+0xd0>

0000000080203dc2 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80203dc2:	1101                	addi	sp,sp,-32
    80203dc4:	ec06                	sd	ra,24(sp)
    80203dc6:	e822                	sd	s0,16(sp)
    80203dc8:	e426                	sd	s1,8(sp)
    80203dca:	e04a                	sd	s2,0(sp)
    80203dcc:	1000                	addi	s0,sp,32
    80203dce:	84aa                	mv	s1,a0
    80203dd0:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80203dd2:	ffffd097          	auipc	ra,0xffffd
    80203dd6:	91c080e7          	jalr	-1764(ra) # 802006ee <acquire>
  if(writable){
    80203dda:	02090d63          	beqz	s2,80203e14 <pipeclose+0x52>
    pi->writeopen = 0;
    80203dde:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80203de2:	21848513          	addi	a0,s1,536
    80203de6:	ffffe097          	auipc	ra,0xffffe
    80203dea:	6a8080e7          	jalr	1704(ra) # 8020248e <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    80203dee:	2204b783          	ld	a5,544(s1)
    80203df2:	eb95                	bnez	a5,80203e26 <pipeclose+0x64>
    release(&pi->lock);
    80203df4:	8526                	mv	a0,s1
    80203df6:	ffffd097          	auipc	ra,0xffffd
    80203dfa:	94c080e7          	jalr	-1716(ra) # 80200742 <release>
    kfree((char*)pi);
    80203dfe:	8526                	mv	a0,s1
    80203e00:	ffffc097          	auipc	ra,0xffffc
    80203e04:	668080e7          	jalr	1640(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    80203e08:	60e2                	ld	ra,24(sp)
    80203e0a:	6442                	ld	s0,16(sp)
    80203e0c:	64a2                	ld	s1,8(sp)
    80203e0e:	6902                	ld	s2,0(sp)
    80203e10:	6105                	addi	sp,sp,32
    80203e12:	8082                	ret
    pi->readopen = 0;
    80203e14:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80203e18:	21c48513          	addi	a0,s1,540
    80203e1c:	ffffe097          	auipc	ra,0xffffe
    80203e20:	672080e7          	jalr	1650(ra) # 8020248e <wakeup>
    80203e24:	b7e9                	j	80203dee <pipeclose+0x2c>
    release(&pi->lock);
    80203e26:	8526                	mv	a0,s1
    80203e28:	ffffd097          	auipc	ra,0xffffd
    80203e2c:	91a080e7          	jalr	-1766(ra) # 80200742 <release>
}
    80203e30:	bfe1                	j	80203e08 <pipeclose+0x46>

0000000080203e32 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80203e32:	711d                	addi	sp,sp,-96
    80203e34:	ec86                	sd	ra,88(sp)
    80203e36:	e8a2                	sd	s0,80(sp)
    80203e38:	e4a6                	sd	s1,72(sp)
    80203e3a:	e0ca                	sd	s2,64(sp)
    80203e3c:	fc4e                	sd	s3,56(sp)
    80203e3e:	f852                	sd	s4,48(sp)
    80203e40:	f456                	sd	s5,40(sp)
    80203e42:	f05a                	sd	s6,32(sp)
    80203e44:	ec5e                	sd	s7,24(sp)
    80203e46:	1080                	addi	s0,sp,96
    80203e48:	84aa                	mv	s1,a0
    80203e4a:	8b2e                	mv	s6,a1
    80203e4c:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80203e4e:	ffffe097          	auipc	ra,0xffffe
    80203e52:	c40080e7          	jalr	-960(ra) # 80201a8e <myproc>
    80203e56:	892a                	mv	s2,a0

  acquire(&pi->lock);
    80203e58:	8526                	mv	a0,s1
    80203e5a:	ffffd097          	auipc	ra,0xffffd
    80203e5e:	894080e7          	jalr	-1900(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80203e62:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80203e64:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80203e68:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80203e6c:	09505063          	blez	s5,80203eec <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80203e70:	2184a783          	lw	a5,536(s1)
    80203e74:	21c4a703          	lw	a4,540(s1)
    80203e78:	2007879b          	addiw	a5,a5,512
    80203e7c:	02f71b63          	bne	a4,a5,80203eb2 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80203e80:	2204a783          	lw	a5,544(s1)
    80203e84:	c3c1                	beqz	a5,80203f04 <pipewrite+0xd2>
    80203e86:	03092783          	lw	a5,48(s2)
    80203e8a:	efad                	bnez	a5,80203f04 <pipewrite+0xd2>
      wakeup(&pi->nread);
    80203e8c:	8552                	mv	a0,s4
    80203e8e:	ffffe097          	auipc	ra,0xffffe
    80203e92:	600080e7          	jalr	1536(ra) # 8020248e <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80203e96:	85a6                	mv	a1,s1
    80203e98:	854e                	mv	a0,s3
    80203e9a:	ffffe097          	auipc	ra,0xffffe
    80203e9e:	478080e7          	jalr	1144(ra) # 80202312 <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80203ea2:	2184a783          	lw	a5,536(s1)
    80203ea6:	21c4a703          	lw	a4,540(s1)
    80203eaa:	2007879b          	addiw	a5,a5,512
    80203eae:	fcf709e3          	beq	a4,a5,80203e80 <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80203eb2:	4605                	li	a2,1
    80203eb4:	85da                	mv	a1,s6
    80203eb6:	faf40513          	addi	a0,s0,-81
    80203eba:	ffffd097          	auipc	ra,0xffffd
    80203ebe:	5de080e7          	jalr	1502(ra) # 80201498 <copyin2>
    80203ec2:	57fd                	li	a5,-1
    80203ec4:	02f50463          	beq	a0,a5,80203eec <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80203ec8:	21c4a783          	lw	a5,540(s1)
    80203ecc:	0017871b          	addiw	a4,a5,1
    80203ed0:	20e4ae23          	sw	a4,540(s1)
    80203ed4:	1ff7f793          	andi	a5,a5,511
    80203ed8:	97a6                	add	a5,a5,s1
    80203eda:	faf44703          	lbu	a4,-81(s0)
    80203ede:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    80203ee2:	2b85                	addiw	s7,s7,1
    80203ee4:	0b05                	addi	s6,s6,1
    80203ee6:	f97a95e3          	bne	s5,s7,80203e70 <pipewrite+0x3e>
    80203eea:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    80203eec:	21848513          	addi	a0,s1,536
    80203ef0:	ffffe097          	auipc	ra,0xffffe
    80203ef4:	59e080e7          	jalr	1438(ra) # 8020248e <wakeup>
  release(&pi->lock);
    80203ef8:	8526                	mv	a0,s1
    80203efa:	ffffd097          	auipc	ra,0xffffd
    80203efe:	848080e7          	jalr	-1976(ra) # 80200742 <release>
  return i;
    80203f02:	a039                	j	80203f10 <pipewrite+0xde>
        release(&pi->lock);
    80203f04:	8526                	mv	a0,s1
    80203f06:	ffffd097          	auipc	ra,0xffffd
    80203f0a:	83c080e7          	jalr	-1988(ra) # 80200742 <release>
        return -1;
    80203f0e:	5bfd                	li	s7,-1
}
    80203f10:	855e                	mv	a0,s7
    80203f12:	60e6                	ld	ra,88(sp)
    80203f14:	6446                	ld	s0,80(sp)
    80203f16:	64a6                	ld	s1,72(sp)
    80203f18:	6906                	ld	s2,64(sp)
    80203f1a:	79e2                	ld	s3,56(sp)
    80203f1c:	7a42                	ld	s4,48(sp)
    80203f1e:	7aa2                	ld	s5,40(sp)
    80203f20:	7b02                	ld	s6,32(sp)
    80203f22:	6be2                	ld	s7,24(sp)
    80203f24:	6125                	addi	sp,sp,96
    80203f26:	8082                	ret

0000000080203f28 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80203f28:	715d                	addi	sp,sp,-80
    80203f2a:	e486                	sd	ra,72(sp)
    80203f2c:	e0a2                	sd	s0,64(sp)
    80203f2e:	fc26                	sd	s1,56(sp)
    80203f30:	f84a                	sd	s2,48(sp)
    80203f32:	f44e                	sd	s3,40(sp)
    80203f34:	f052                	sd	s4,32(sp)
    80203f36:	ec56                	sd	s5,24(sp)
    80203f38:	0880                	addi	s0,sp,80
    80203f3a:	84aa                	mv	s1,a0
    80203f3c:	892e                	mv	s2,a1
    80203f3e:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80203f40:	ffffe097          	auipc	ra,0xffffe
    80203f44:	b4e080e7          	jalr	-1202(ra) # 80201a8e <myproc>
    80203f48:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80203f4a:	8526                	mv	a0,s1
    80203f4c:	ffffc097          	auipc	ra,0xffffc
    80203f50:	7a2080e7          	jalr	1954(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f54:	2184a703          	lw	a4,536(s1)
    80203f58:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80203f5c:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f60:	02f71663          	bne	a4,a5,80203f8c <piperead+0x64>
    80203f64:	2244a783          	lw	a5,548(s1)
    80203f68:	cb9d                	beqz	a5,80203f9e <piperead+0x76>
    if(pr->killed){
    80203f6a:	0309a783          	lw	a5,48(s3)
    80203f6e:	e38d                	bnez	a5,80203f90 <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80203f70:	85a6                	mv	a1,s1
    80203f72:	8556                	mv	a0,s5
    80203f74:	ffffe097          	auipc	ra,0xffffe
    80203f78:	39e080e7          	jalr	926(ra) # 80202312 <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80203f7c:	2184a703          	lw	a4,536(s1)
    80203f80:	21c4a783          	lw	a5,540(s1)
    80203f84:	fef700e3          	beq	a4,a5,80203f64 <piperead+0x3c>
    80203f88:	e85a                	sd	s6,16(sp)
    80203f8a:	a819                	j	80203fa0 <piperead+0x78>
    80203f8c:	e85a                	sd	s6,16(sp)
    80203f8e:	a809                	j	80203fa0 <piperead+0x78>
      release(&pi->lock);
    80203f90:	8526                	mv	a0,s1
    80203f92:	ffffc097          	auipc	ra,0xffffc
    80203f96:	7b0080e7          	jalr	1968(ra) # 80200742 <release>
      return -1;
    80203f9a:	59fd                	li	s3,-1
    80203f9c:	a09d                	j	80204002 <piperead+0xda>
    80203f9e:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203fa0:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80203fa2:	fbf40b13          	addi	s6,s0,-65
    80203fa6:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203fa8:	05405163          	blez	s4,80203fea <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80203fac:	2184a783          	lw	a5,536(s1)
    80203fb0:	21c4a703          	lw	a4,540(s1)
    80203fb4:	02f70b63          	beq	a4,a5,80203fea <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80203fb8:	0017871b          	addiw	a4,a5,1
    80203fbc:	20e4ac23          	sw	a4,536(s1)
    80203fc0:	1ff7f793          	andi	a5,a5,511
    80203fc4:	97a6                	add	a5,a5,s1
    80203fc6:	0187c783          	lbu	a5,24(a5)
    80203fca:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80203fce:	4605                	li	a2,1
    80203fd0:	85da                	mv	a1,s6
    80203fd2:	854a                	mv	a0,s2
    80203fd4:	ffffd097          	auipc	ra,0xffffd
    80203fd8:	3e4080e7          	jalr	996(ra) # 802013b8 <copyout2>
    80203fdc:	01550763          	beq	a0,s5,80203fea <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80203fe0:	2985                	addiw	s3,s3,1
    80203fe2:	0905                	addi	s2,s2,1
    80203fe4:	fd3a14e3          	bne	s4,s3,80203fac <piperead+0x84>
    80203fe8:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80203fea:	21c48513          	addi	a0,s1,540
    80203fee:	ffffe097          	auipc	ra,0xffffe
    80203ff2:	4a0080e7          	jalr	1184(ra) # 8020248e <wakeup>
  release(&pi->lock);
    80203ff6:	8526                	mv	a0,s1
    80203ff8:	ffffc097          	auipc	ra,0xffffc
    80203ffc:	74a080e7          	jalr	1866(ra) # 80200742 <release>
    80204000:	6b42                	ld	s6,16(sp)
  return i;
}
    80204002:	854e                	mv	a0,s3
    80204004:	60a6                	ld	ra,72(sp)
    80204006:	6406                	ld	s0,64(sp)
    80204008:	74e2                	ld	s1,56(sp)
    8020400a:	7942                	ld	s2,48(sp)
    8020400c:	79a2                	ld	s3,40(sp)
    8020400e:	7a02                	ld	s4,32(sp)
    80204010:	6ae2                	ld	s5,24(sp)
    80204012:	6161                	addi	sp,sp,80
    80204014:	8082                	ret

0000000080204016 <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204016:	de010113          	addi	sp,sp,-544
    8020401a:	20113c23          	sd	ra,536(sp)
    8020401e:	20813823          	sd	s0,528(sp)
    80204022:	20913423          	sd	s1,520(sp)
    80204026:	21213023          	sd	s2,512(sp)
    8020402a:	1400                	addi	s0,sp,544
    8020402c:	892a                	mv	s2,a0
    8020402e:	dea43423          	sd	a0,-536(s0)
    80204032:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204036:	ffffe097          	auipc	ra,0xffffe
    8020403a:	a58080e7          	jalr	-1448(ra) # 80201a8e <myproc>
    8020403e:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204040:	ffffc097          	auipc	ra,0xffffc
    80204044:	542080e7          	jalr	1346(ra) # 80200582 <kalloc>
    80204048:	3c050e63          	beqz	a0,80204424 <exec+0x40e>
    8020404c:	ffce                	sd	s3,504(sp)
    8020404e:	f3da                	sd	s6,480(sp)
    80204050:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204052:	6605                	lui	a2,0x1
    80204054:	6cac                	ld	a1,88(s1)
    80204056:	ffffc097          	auipc	ra,0xffffc
    8020405a:	790080e7          	jalr	1936(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    8020405e:	000b3023          	sd	zero,0(s6)
    80204062:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204066:	854a                	mv	a0,s2
    80204068:	00003097          	auipc	ra,0x3
    8020406c:	c28080e7          	jalr	-984(ra) # 80206c90 <ename>
    80204070:	89aa                	mv	s3,a0
    80204072:	3c050063          	beqz	a0,80204432 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204076:	00002097          	auipc	ra,0x2
    8020407a:	3da080e7          	jalr	986(ra) # 80206450 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    8020407e:	04000713          	li	a4,64
    80204082:	4681                	li	a3,0
    80204084:	e4840613          	addi	a2,s0,-440
    80204088:	4581                	li	a1,0
    8020408a:	854e                	mv	a0,s3
    8020408c:	00002097          	auipc	ra,0x2
    80204090:	a8a080e7          	jalr	-1398(ra) # 80205b16 <eread>
    80204094:	04000793          	li	a5,64
    80204098:	00f51a63          	bne	a0,a5,802040ac <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    8020409c:	e4842703          	lw	a4,-440(s0)
    802040a0:	464c47b7          	lui	a5,0x464c4
    802040a4:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    802040a8:	00f70963          	beq	a4,a5,802040ba <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    802040ac:	4581                	li	a1,0
    802040ae:	855a                	mv	a0,s6
    802040b0:	ffffd097          	auipc	ra,0xffffd
    802040b4:	614080e7          	jalr	1556(ra) # 802016c4 <kvmfree>
  if(ep){
    802040b8:	a60d                	j	802043da <exec+0x3c4>
    802040ba:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    802040bc:	8526                	mv	a0,s1
    802040be:	ffffe097          	auipc	ra,0xffffe
    802040c2:	ab4080e7          	jalr	-1356(ra) # 80201b72 <proc_pagetable>
    802040c6:	8baa                	mv	s7,a0
    802040c8:	36050363          	beqz	a0,8020442e <exec+0x418>
    802040cc:	fbd2                	sd	s4,496(sp)
    802040ce:	f7d6                	sd	s5,488(sp)
    802040d0:	ebe2                	sd	s8,464(sp)
    802040d2:	e7e6                	sd	s9,456(sp)
    802040d4:	e3ea                	sd	s10,448(sp)
    802040d6:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802040d8:	e6842783          	lw	a5,-408(s0)
    802040dc:	e8045703          	lhu	a4,-384(s0)
    802040e0:	10070663          	beqz	a4,802041ec <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802040e4:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    802040e6:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    802040e8:	e1040713          	addi	a4,s0,-496
    802040ec:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    802040f0:	6d05                	lui	s10,0x1
    802040f2:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    802040f6:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    802040fa:	6a85                	lui	s5,0x1
    802040fc:	a885                	j	8020416c <exec+0x156>
      panic("loadseg: address should exist");
    802040fe:	00006517          	auipc	a0,0x6
    80204102:	a2a50513          	addi	a0,a0,-1494 # 80209b28 <etext+0xb28>
    80204106:	ffffc097          	auipc	ra,0xffffc
    8020410a:	03e080e7          	jalr	62(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    8020410e:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204110:	8726                	mv	a4,s1
    80204112:	012c86bb          	addw	a3,s9,s2
    80204116:	4581                	li	a1,0
    80204118:	854e                	mv	a0,s3
    8020411a:	00002097          	auipc	ra,0x2
    8020411e:	9fc080e7          	jalr	-1540(ra) # 80205b16 <eread>
    80204122:	2501                	sext.w	a0,a0
    80204124:	28a49463          	bne	s1,a0,802043ac <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    80204128:	012a893b          	addw	s2,s5,s2
    8020412c:	03497563          	bgeu	s2,s4,80204156 <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204130:	02091593          	slli	a1,s2,0x20
    80204134:	9181                	srli	a1,a1,0x20
    80204136:	95e2                	add	a1,a1,s8
    80204138:	855e                	mv	a0,s7
    8020413a:	ffffd097          	auipc	ra,0xffffd
    8020413e:	a94080e7          	jalr	-1388(ra) # 80200bce <walkaddr>
    80204142:	862a                	mv	a2,a0
    if(pa == NULL)
    80204144:	dd4d                	beqz	a0,802040fe <exec+0xe8>
    if(sz - i < PGSIZE)
    80204146:	412a04bb          	subw	s1,s4,s2
    8020414a:	0004879b          	sext.w	a5,s1
    8020414e:	fcfd70e3          	bgeu	s10,a5,8020410e <exec+0xf8>
    80204152:	84d6                	mv	s1,s5
    80204154:	bf6d                	j	8020410e <exec+0xf8>
    sz = sz1;
    80204156:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    8020415a:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    8020415c:	e0843783          	ld	a5,-504(s0)
    80204160:	0387879b          	addiw	a5,a5,56
    80204164:	e8045703          	lhu	a4,-384(s0)
    80204168:	08edd363          	bge	s11,a4,802041ee <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    8020416c:	2781                	sext.w	a5,a5
    8020416e:	e0f43423          	sd	a5,-504(s0)
    80204172:	03800713          	li	a4,56
    80204176:	86be                	mv	a3,a5
    80204178:	df043603          	ld	a2,-528(s0)
    8020417c:	4581                	li	a1,0
    8020417e:	854e                	mv	a0,s3
    80204180:	00002097          	auipc	ra,0x2
    80204184:	996080e7          	jalr	-1642(ra) # 80205b16 <eread>
    80204188:	03800793          	li	a5,56
    8020418c:	20f51e63          	bne	a0,a5,802043a8 <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204190:	e1042783          	lw	a5,-496(s0)
    80204194:	4705                	li	a4,1
    80204196:	fce792e3          	bne	a5,a4,8020415a <exec+0x144>
    if(ph.memsz < ph.filesz)
    8020419a:	e3843683          	ld	a3,-456(s0)
    8020419e:	e3043783          	ld	a5,-464(s0)
    802041a2:	26f6e463          	bltu	a3,a5,8020440a <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    802041a6:	e2043783          	ld	a5,-480(s0)
    802041aa:	96be                	add	a3,a3,a5
    802041ac:	26f6e263          	bltu	a3,a5,80204410 <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    802041b0:	8626                	mv	a2,s1
    802041b2:	85da                	mv	a1,s6
    802041b4:	855e                	mv	a0,s7
    802041b6:	ffffd097          	auipc	ra,0xffffd
    802041ba:	e88080e7          	jalr	-376(ra) # 8020103e <uvmalloc>
    802041be:	e0a43023          	sd	a0,-512(s0)
    802041c2:	24050a63          	beqz	a0,80204416 <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    802041c6:	e2043c03          	ld	s8,-480(s0)
    802041ca:	de043783          	ld	a5,-544(s0)
    802041ce:	00fc77b3          	and	a5,s8,a5
    802041d2:	1c079d63          	bnez	a5,802043ac <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    802041d6:	e1842c83          	lw	s9,-488(s0)
    802041da:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    802041de:	000a0463          	beqz	s4,802041e6 <exec+0x1d0>
    802041e2:	4901                	li	s2,0
    802041e4:	b7b1                	j	80204130 <exec+0x11a>
    sz = sz1;
    802041e6:	e0043483          	ld	s1,-512(s0)
    802041ea:	bf85                	j	8020415a <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    802041ec:	4481                	li	s1,0
  eunlock(ep);
    802041ee:	854e                	mv	a0,s3
    802041f0:	00002097          	auipc	ra,0x2
    802041f4:	296080e7          	jalr	662(ra) # 80206486 <eunlock>
  eput(ep);
    802041f8:	854e                	mv	a0,s3
    802041fa:	00002097          	auipc	ra,0x2
    802041fe:	2da080e7          	jalr	730(ra) # 802064d4 <eput>
  p = myproc();
    80204202:	ffffe097          	auipc	ra,0xffffe
    80204206:	88c080e7          	jalr	-1908(ra) # 80201a8e <myproc>
    8020420a:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    8020420c:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204210:	6985                	lui	s3,0x1
    80204212:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    80204214:	99a6                	add	s3,s3,s1
    80204216:	77fd                	lui	a5,0xfffff
    80204218:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    8020421c:	6689                	lui	a3,0x2
    8020421e:	96ce                	add	a3,a3,s3
    80204220:	864e                	mv	a2,s3
    80204222:	85da                	mv	a1,s6
    80204224:	855e                	mv	a0,s7
    80204226:	ffffd097          	auipc	ra,0xffffd
    8020422a:	e18080e7          	jalr	-488(ra) # 8020103e <uvmalloc>
    8020422e:	892a                	mv	s2,a0
    80204230:	e0a43023          	sd	a0,-512(s0)
    80204234:	e509                	bnez	a0,8020423e <exec+0x228>
  if(pagetable)
    80204236:	e1343023          	sd	s3,-512(s0)
    8020423a:	4981                	li	s3,0
    8020423c:	aa85                	j	802043ac <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    8020423e:	75f9                	lui	a1,0xffffe
    80204240:	95aa                	add	a1,a1,a0
    80204242:	855e                	mv	a0,s7
    80204244:	ffffd097          	auipc	ra,0xffffd
    80204248:	0b6080e7          	jalr	182(ra) # 802012fa <uvmclear>
  stackbase = sp - PGSIZE;
    8020424c:	7c7d                	lui	s8,0xfffff
    8020424e:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204250:	df843783          	ld	a5,-520(s0)
    80204254:	6388                	ld	a0,0(a5)
    80204256:	c52d                	beqz	a0,802042c0 <exec+0x2aa>
    80204258:	e8840993          	addi	s3,s0,-376
    8020425c:	f8840c93          	addi	s9,s0,-120
    80204260:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204262:	ffffc097          	auipc	ra,0xffffc
    80204266:	6a4080e7          	jalr	1700(ra) # 80200906 <strlen>
    8020426a:	0015079b          	addiw	a5,a0,1
    8020426e:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204272:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204276:	1b896363          	bltu	s2,s8,8020441c <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    8020427a:	df843d83          	ld	s11,-520(s0)
    8020427e:	000dba03          	ld	s4,0(s11)
    80204282:	8552                	mv	a0,s4
    80204284:	ffffc097          	auipc	ra,0xffffc
    80204288:	682080e7          	jalr	1666(ra) # 80200906 <strlen>
    8020428c:	0015069b          	addiw	a3,a0,1
    80204290:	8652                	mv	a2,s4
    80204292:	85ca                	mv	a1,s2
    80204294:	855e                	mv	a0,s7
    80204296:	ffffd097          	auipc	ra,0xffffd
    8020429a:	096080e7          	jalr	150(ra) # 8020132c <copyout>
    8020429e:	18054163          	bltz	a0,80204420 <exec+0x40a>
    ustack[argc] = sp;
    802042a2:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    802042a6:	0485                	addi	s1,s1,1
    802042a8:	008d8793          	addi	a5,s11,8
    802042ac:	def43c23          	sd	a5,-520(s0)
    802042b0:	008db503          	ld	a0,8(s11)
    802042b4:	c909                	beqz	a0,802042c6 <exec+0x2b0>
    if(argc >= MAXARG)
    802042b6:	09a1                	addi	s3,s3,8
    802042b8:	fb9995e3          	bne	s3,s9,80204262 <exec+0x24c>
  ep = 0;
    802042bc:	4981                	li	s3,0
    802042be:	a0fd                	j	802043ac <exec+0x396>
  sp = sz;
    802042c0:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    802042c4:	4481                	li	s1,0
  ustack[argc] = 0;
    802042c6:	00349793          	slli	a5,s1,0x3
    802042ca:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdd5f90>
    802042ce:	97a2                	add	a5,a5,s0
    802042d0:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    802042d4:	00148693          	addi	a3,s1,1
    802042d8:	068e                	slli	a3,a3,0x3
    802042da:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    802042de:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    802042e2:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    802042e6:	f58968e3          	bltu	s2,s8,80204236 <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    802042ea:	e8840613          	addi	a2,s0,-376
    802042ee:	85ca                	mv	a1,s2
    802042f0:	855e                	mv	a0,s7
    802042f2:	ffffd097          	auipc	ra,0xffffd
    802042f6:	03a080e7          	jalr	58(ra) # 8020132c <copyout>
    802042fa:	12054763          	bltz	a0,80204428 <exec+0x412>
  p->trapframe->a1 = sp;
    802042fe:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80204302:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204306:	de843783          	ld	a5,-536(s0)
    8020430a:	0007c703          	lbu	a4,0(a5)
    8020430e:	cf11                	beqz	a4,8020432a <exec+0x314>
    80204310:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204312:	02f00693          	li	a3,47
    80204316:	a039                	j	80204324 <exec+0x30e>
      last = s+1;
    80204318:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    8020431c:	0785                	addi	a5,a5,1
    8020431e:	fff7c703          	lbu	a4,-1(a5)
    80204322:	c701                	beqz	a4,8020432a <exec+0x314>
    if(*s == '/')
    80204324:	fed71ce3          	bne	a4,a3,8020431c <exec+0x306>
    80204328:	bfc5                	j	80204318 <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    8020432a:	4641                	li	a2,16
    8020432c:	de843583          	ld	a1,-536(s0)
    80204330:	160a8513          	addi	a0,s5,352
    80204334:	ffffc097          	auipc	ra,0xffffc
    80204338:	5a0080e7          	jalr	1440(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    8020433c:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204340:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204344:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80204348:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    8020434c:	e0043783          	ld	a5,-512(s0)
    80204350:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204354:	060ab783          	ld	a5,96(s5)
    80204358:	e6043703          	ld	a4,-416(s0)
    8020435c:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    8020435e:	060ab783          	ld	a5,96(s5)
    80204362:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204366:	85ea                	mv	a1,s10
    80204368:	ffffe097          	auipc	ra,0xffffe
    8020436c:	8a6080e7          	jalr	-1882(ra) # 80201c0e <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204370:	058ab783          	ld	a5,88(s5)
    80204374:	83b1                	srli	a5,a5,0xc
    80204376:	577d                	li	a4,-1
    80204378:	177e                	slli	a4,a4,0x3f
    8020437a:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    8020437c:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204380:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204384:	4581                	li	a1,0
    80204386:	854e                	mv	a0,s3
    80204388:	ffffd097          	auipc	ra,0xffffd
    8020438c:	33c080e7          	jalr	828(ra) # 802016c4 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204390:	0004851b          	sext.w	a0,s1
    80204394:	79fe                	ld	s3,504(sp)
    80204396:	7a5e                	ld	s4,496(sp)
    80204398:	7abe                	ld	s5,488(sp)
    8020439a:	7b1e                	ld	s6,480(sp)
    8020439c:	6bfe                	ld	s7,472(sp)
    8020439e:	6c5e                	ld	s8,464(sp)
    802043a0:	6cbe                	ld	s9,456(sp)
    802043a2:	6d1e                	ld	s10,448(sp)
    802043a4:	7dfa                	ld	s11,440(sp)
    802043a6:	a0b9                	j	802043f4 <exec+0x3de>
    802043a8:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    802043ac:	e0043583          	ld	a1,-512(s0)
    802043b0:	855e                	mv	a0,s7
    802043b2:	ffffe097          	auipc	ra,0xffffe
    802043b6:	85c080e7          	jalr	-1956(ra) # 80201c0e <proc_freepagetable>
    kvmfree(kpagetable, 0);
    802043ba:	4581                	li	a1,0
    802043bc:	855a                	mv	a0,s6
    802043be:	ffffd097          	auipc	ra,0xffffd
    802043c2:	306080e7          	jalr	774(ra) # 802016c4 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    802043c6:	557d                	li	a0,-1
  if(ep){
    802043c8:	06098f63          	beqz	s3,80204446 <exec+0x430>
    802043cc:	7a5e                	ld	s4,496(sp)
    802043ce:	7abe                	ld	s5,488(sp)
    802043d0:	6bfe                	ld	s7,472(sp)
    802043d2:	6c5e                	ld	s8,464(sp)
    802043d4:	6cbe                	ld	s9,456(sp)
    802043d6:	6d1e                	ld	s10,448(sp)
    802043d8:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    802043da:	854e                	mv	a0,s3
    802043dc:	00002097          	auipc	ra,0x2
    802043e0:	0aa080e7          	jalr	170(ra) # 80206486 <eunlock>
    eput(ep);
    802043e4:	854e                	mv	a0,s3
    802043e6:	00002097          	auipc	ra,0x2
    802043ea:	0ee080e7          	jalr	238(ra) # 802064d4 <eput>
  return -1;
    802043ee:	557d                	li	a0,-1
    802043f0:	79fe                	ld	s3,504(sp)
    802043f2:	7b1e                	ld	s6,480(sp)
}
    802043f4:	21813083          	ld	ra,536(sp)
    802043f8:	21013403          	ld	s0,528(sp)
    802043fc:	20813483          	ld	s1,520(sp)
    80204400:	20013903          	ld	s2,512(sp)
    80204404:	22010113          	addi	sp,sp,544
    80204408:	8082                	ret
    8020440a:	e0943023          	sd	s1,-512(s0)
    8020440e:	bf79                	j	802043ac <exec+0x396>
    80204410:	e0943023          	sd	s1,-512(s0)
    80204414:	bf61                	j	802043ac <exec+0x396>
    80204416:	e0943023          	sd	s1,-512(s0)
    8020441a:	bf49                	j	802043ac <exec+0x396>
  ep = 0;
    8020441c:	4981                	li	s3,0
    8020441e:	b779                	j	802043ac <exec+0x396>
    80204420:	4981                	li	s3,0
  if(pagetable)
    80204422:	b769                	j	802043ac <exec+0x396>
    return -1;
    80204424:	557d                	li	a0,-1
    80204426:	b7f9                	j	802043f4 <exec+0x3de>
  sz = sz1;
    80204428:	e0043983          	ld	s3,-512(s0)
    8020442c:	b529                	j	80204236 <exec+0x220>
    8020442e:	6bfe                	ld	s7,472(sp)
    80204430:	b9b5                	j	802040ac <exec+0x96>
    kvmfree(kpagetable, 0);
    80204432:	4581                	li	a1,0
    80204434:	855a                	mv	a0,s6
    80204436:	ffffd097          	auipc	ra,0xffffd
    8020443a:	28e080e7          	jalr	654(ra) # 802016c4 <kvmfree>
  return -1;
    8020443e:	557d                	li	a0,-1
    80204440:	79fe                	ld	s3,504(sp)
    80204442:	7b1e                	ld	s6,480(sp)
    80204444:	bf45                	j	802043f4 <exec+0x3de>
    80204446:	79fe                	ld	s3,504(sp)
    80204448:	7a5e                	ld	s4,496(sp)
    8020444a:	7abe                	ld	s5,488(sp)
    8020444c:	7b1e                	ld	s6,480(sp)
    8020444e:	6bfe                	ld	s7,472(sp)
    80204450:	6c5e                	ld	s8,464(sp)
    80204452:	6cbe                	ld	s9,456(sp)
    80204454:	6d1e                	ld	s10,448(sp)
    80204456:	7dfa                	ld	s11,440(sp)
    80204458:	bf71                	j	802043f4 <exec+0x3de>

000000008020445a <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    8020445a:	7179                	addi	sp,sp,-48
    8020445c:	f406                	sd	ra,40(sp)
    8020445e:	f022                	sd	s0,32(sp)
    80204460:	ec26                	sd	s1,24(sp)
    80204462:	e84a                	sd	s2,16(sp)
    80204464:	1800                	addi	s0,sp,48
    80204466:	892e                	mv	s2,a1
    80204468:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    8020446a:	fdc40593          	addi	a1,s0,-36
    8020446e:	fffff097          	auipc	ra,0xfffff
    80204472:	9ae080e7          	jalr	-1618(ra) # 80202e1c <argint>
    80204476:	04054063          	bltz	a0,802044b6 <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    8020447a:	fdc42703          	lw	a4,-36(s0)
    8020447e:	47bd                	li	a5,15
    80204480:	02e7ed63          	bltu	a5,a4,802044ba <argfd+0x60>
    80204484:	ffffd097          	auipc	ra,0xffffd
    80204488:	60a080e7          	jalr	1546(ra) # 80201a8e <myproc>
    8020448c:	fdc42703          	lw	a4,-36(s0)
    80204490:	01a70793          	addi	a5,a4,26
    80204494:	078e                	slli	a5,a5,0x3
    80204496:	953e                	add	a0,a0,a5
    80204498:	651c                	ld	a5,8(a0)
    8020449a:	c395                	beqz	a5,802044be <argfd+0x64>
    return -1;
  if(pfd)
    8020449c:	00090463          	beqz	s2,802044a4 <argfd+0x4a>
    *pfd = fd;
    802044a0:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    802044a4:	4501                	li	a0,0
  if(pf)
    802044a6:	c091                	beqz	s1,802044aa <argfd+0x50>
    *pf = f;
    802044a8:	e09c                	sd	a5,0(s1)
}
    802044aa:	70a2                	ld	ra,40(sp)
    802044ac:	7402                	ld	s0,32(sp)
    802044ae:	64e2                	ld	s1,24(sp)
    802044b0:	6942                	ld	s2,16(sp)
    802044b2:	6145                	addi	sp,sp,48
    802044b4:	8082                	ret
    return -1;
    802044b6:	557d                	li	a0,-1
    802044b8:	bfcd                	j	802044aa <argfd+0x50>
    return -1;
    802044ba:	557d                	li	a0,-1
    802044bc:	b7fd                	j	802044aa <argfd+0x50>
    802044be:	557d                	li	a0,-1
    802044c0:	b7ed                	j	802044aa <argfd+0x50>

00000000802044c2 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    802044c2:	1101                	addi	sp,sp,-32
    802044c4:	ec06                	sd	ra,24(sp)
    802044c6:	e822                	sd	s0,16(sp)
    802044c8:	e426                	sd	s1,8(sp)
    802044ca:	1000                	addi	s0,sp,32
    802044cc:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    802044ce:	ffffd097          	auipc	ra,0xffffd
    802044d2:	5c0080e7          	jalr	1472(ra) # 80201a8e <myproc>
    802044d6:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    802044d8:	0d850793          	addi	a5,a0,216
    802044dc:	4501                	li	a0,0
    802044de:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    802044e0:	6398                	ld	a4,0(a5)
    802044e2:	cb19                	beqz	a4,802044f8 <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    802044e4:	2505                	addiw	a0,a0,1
    802044e6:	07a1                	addi	a5,a5,8
    802044e8:	fed51ce3          	bne	a0,a3,802044e0 <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    802044ec:	557d                	li	a0,-1
}
    802044ee:	60e2                	ld	ra,24(sp)
    802044f0:	6442                	ld	s0,16(sp)
    802044f2:	64a2                	ld	s1,8(sp)
    802044f4:	6105                	addi	sp,sp,32
    802044f6:	8082                	ret
      p->ofile[fd] = f;
    802044f8:	01a50793          	addi	a5,a0,26
    802044fc:	078e                	slli	a5,a5,0x3
    802044fe:	963e                	add	a2,a2,a5
    80204500:	e604                	sd	s1,8(a2)
      return fd;
    80204502:	b7f5                	j	802044ee <fdalloc+0x2c>

0000000080204504 <create>:
  return filestat(f, st);
}

static struct dirent*
create(char *path, short type, int mode)
{
    80204504:	7169                	addi	sp,sp,-304
    80204506:	f606                	sd	ra,296(sp)
    80204508:	f222                	sd	s0,288(sp)
    8020450a:	ee26                	sd	s1,280(sp)
    8020450c:	ea4a                	sd	s2,272(sp)
    8020450e:	e64e                	sd	s3,264(sp)
    80204510:	1a00                	addi	s0,sp,304
    80204512:	89ae                	mv	s3,a1
  struct dirent *ep, *dp;
  char name[FAT32_MAX_FILENAME + 1];

  if((dp = enameparent(path, name)) == NULL)
    80204514:	ed040593          	addi	a1,s0,-304
    80204518:	00002097          	auipc	ra,0x2
    8020451c:	796080e7          	jalr	1942(ra) # 80206cae <enameparent>
    80204520:	84aa                	mv	s1,a0
    80204522:	c545                	beqz	a0,802045ca <create+0xc6>
    mode = ATTR_READ_ONLY;
  } else {
    mode = 0;  
  }

  elock(dp);
    80204524:	00002097          	auipc	ra,0x2
    80204528:	f2c080e7          	jalr	-212(ra) # 80206450 <elock>
  if (type == T_DIR) {
    8020452c:	fff98613          	addi	a2,s3,-1
    80204530:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    80204534:	0612                	slli	a2,a2,0x4
    80204536:	ed040593          	addi	a1,s0,-304
    8020453a:	8526                	mv	a0,s1
    8020453c:	00002097          	auipc	ra,0x2
    80204540:	460080e7          	jalr	1120(ra) # 8020699c <ealloc>
    80204544:	892a                	mv	s2,a0
    80204546:	c131                	beqz	a0,8020458a <create+0x86>
    eunlock(dp);
    eput(dp);
    return NULL;
  }
  
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80204548:	4785                	li	a5,1
    8020454a:	04f98b63          	beq	s3,a5,802045a0 <create+0x9c>
    8020454e:	4789                	li	a5,2
    80204550:	00f99663          	bne	s3,a5,8020455c <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80204554:	10054783          	lbu	a5,256(a0)
    80204558:	8bc1                	andi	a5,a5,16
    8020455a:	e7b9                	bnez	a5,802045a8 <create+0xa4>
    eput(ep);
    eput(dp);
    return NULL;
  }

  eunlock(dp);
    8020455c:	8526                	mv	a0,s1
    8020455e:	00002097          	auipc	ra,0x2
    80204562:	f28080e7          	jalr	-216(ra) # 80206486 <eunlock>
  eput(dp);
    80204566:	8526                	mv	a0,s1
    80204568:	00002097          	auipc	ra,0x2
    8020456c:	f6c080e7          	jalr	-148(ra) # 802064d4 <eput>

  elock(ep);
    80204570:	854a                	mv	a0,s2
    80204572:	00002097          	auipc	ra,0x2
    80204576:	ede080e7          	jalr	-290(ra) # 80206450 <elock>
  return ep;
}
    8020457a:	854a                	mv	a0,s2
    8020457c:	70b2                	ld	ra,296(sp)
    8020457e:	7412                	ld	s0,288(sp)
    80204580:	64f2                	ld	s1,280(sp)
    80204582:	6952                	ld	s2,272(sp)
    80204584:	69b2                	ld	s3,264(sp)
    80204586:	6155                	addi	sp,sp,304
    80204588:	8082                	ret
    eunlock(dp);
    8020458a:	8526                	mv	a0,s1
    8020458c:	00002097          	auipc	ra,0x2
    80204590:	efa080e7          	jalr	-262(ra) # 80206486 <eunlock>
    eput(dp);
    80204594:	8526                	mv	a0,s1
    80204596:	00002097          	auipc	ra,0x2
    8020459a:	f3e080e7          	jalr	-194(ra) # 802064d4 <eput>
    return NULL;
    8020459e:	bff1                	j	8020457a <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802045a0:	10054783          	lbu	a5,256(a0)
    802045a4:	8bc1                	andi	a5,a5,16
    802045a6:	fbdd                	bnez	a5,8020455c <create+0x58>
    eunlock(dp);
    802045a8:	8526                	mv	a0,s1
    802045aa:	00002097          	auipc	ra,0x2
    802045ae:	edc080e7          	jalr	-292(ra) # 80206486 <eunlock>
    eput(ep);
    802045b2:	854a                	mv	a0,s2
    802045b4:	00002097          	auipc	ra,0x2
    802045b8:	f20080e7          	jalr	-224(ra) # 802064d4 <eput>
    eput(dp);
    802045bc:	8526                	mv	a0,s1
    802045be:	00002097          	auipc	ra,0x2
    802045c2:	f16080e7          	jalr	-234(ra) # 802064d4 <eput>
    return NULL;
    802045c6:	4901                	li	s2,0
    802045c8:	bf4d                	j	8020457a <create+0x76>
    return NULL;
    802045ca:	892a                	mv	s2,a0
    802045cc:	b77d                	j	8020457a <create+0x76>

00000000802045ce <sys_dup>:
{
    802045ce:	7179                	addi	sp,sp,-48
    802045d0:	f406                	sd	ra,40(sp)
    802045d2:	f022                	sd	s0,32(sp)
    802045d4:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    802045d6:	fd840613          	addi	a2,s0,-40
    802045da:	4581                	li	a1,0
    802045dc:	4501                	li	a0,0
    802045de:	00000097          	auipc	ra,0x0
    802045e2:	e7c080e7          	jalr	-388(ra) # 8020445a <argfd>
    return -1;
    802045e6:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802045e8:	02054763          	bltz	a0,80204616 <sys_dup+0x48>
    802045ec:	ec26                	sd	s1,24(sp)
    802045ee:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802045f0:	fd843903          	ld	s2,-40(s0)
    802045f4:	854a                	mv	a0,s2
    802045f6:	00000097          	auipc	ra,0x0
    802045fa:	ecc080e7          	jalr	-308(ra) # 802044c2 <fdalloc>
    802045fe:	84aa                	mv	s1,a0
    return -1;
    80204600:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80204602:	00054f63          	bltz	a0,80204620 <sys_dup+0x52>
  filedup(f);
    80204606:	854a                	mv	a0,s2
    80204608:	fffff097          	auipc	ra,0xfffff
    8020460c:	2d8080e7          	jalr	728(ra) # 802038e0 <filedup>
  return fd;
    80204610:	87a6                	mv	a5,s1
    80204612:	64e2                	ld	s1,24(sp)
    80204614:	6942                	ld	s2,16(sp)
}
    80204616:	853e                	mv	a0,a5
    80204618:	70a2                	ld	ra,40(sp)
    8020461a:	7402                	ld	s0,32(sp)
    8020461c:	6145                	addi	sp,sp,48
    8020461e:	8082                	ret
    80204620:	64e2                	ld	s1,24(sp)
    80204622:	6942                	ld	s2,16(sp)
    80204624:	bfcd                	j	80204616 <sys_dup+0x48>

0000000080204626 <sys_read>:
{
    80204626:	7179                	addi	sp,sp,-48
    80204628:	f406                	sd	ra,40(sp)
    8020462a:	f022                	sd	s0,32(sp)
    8020462c:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020462e:	fe840613          	addi	a2,s0,-24
    80204632:	4581                	li	a1,0
    80204634:	4501                	li	a0,0
    80204636:	00000097          	auipc	ra,0x0
    8020463a:	e24080e7          	jalr	-476(ra) # 8020445a <argfd>
    return -1;
    8020463e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204640:	04054163          	bltz	a0,80204682 <sys_read+0x5c>
    80204644:	fe440593          	addi	a1,s0,-28
    80204648:	4509                	li	a0,2
    8020464a:	ffffe097          	auipc	ra,0xffffe
    8020464e:	7d2080e7          	jalr	2002(ra) # 80202e1c <argint>
    return -1;
    80204652:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204654:	02054763          	bltz	a0,80204682 <sys_read+0x5c>
    80204658:	fd840593          	addi	a1,s0,-40
    8020465c:	4505                	li	a0,1
    8020465e:	fffff097          	auipc	ra,0xfffff
    80204662:	820080e7          	jalr	-2016(ra) # 80202e7e <argaddr>
    return -1;
    80204666:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204668:	00054d63          	bltz	a0,80204682 <sys_read+0x5c>
  return fileread(f, p, n);
    8020466c:	fe442603          	lw	a2,-28(s0)
    80204670:	fd843583          	ld	a1,-40(s0)
    80204674:	fe843503          	ld	a0,-24(s0)
    80204678:	fffff097          	auipc	ra,0xfffff
    8020467c:	3ee080e7          	jalr	1006(ra) # 80203a66 <fileread>
    80204680:	87aa                	mv	a5,a0
}
    80204682:	853e                	mv	a0,a5
    80204684:	70a2                	ld	ra,40(sp)
    80204686:	7402                	ld	s0,32(sp)
    80204688:	6145                	addi	sp,sp,48
    8020468a:	8082                	ret

000000008020468c <sys_write>:
{
    8020468c:	7179                	addi	sp,sp,-48
    8020468e:	f406                	sd	ra,40(sp)
    80204690:	f022                	sd	s0,32(sp)
    80204692:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80204694:	fe840613          	addi	a2,s0,-24
    80204698:	4581                	li	a1,0
    8020469a:	4501                	li	a0,0
    8020469c:	00000097          	auipc	ra,0x0
    802046a0:	dbe080e7          	jalr	-578(ra) # 8020445a <argfd>
    return -1;
    802046a4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802046a6:	04054163          	bltz	a0,802046e8 <sys_write+0x5c>
    802046aa:	fe440593          	addi	a1,s0,-28
    802046ae:	4509                	li	a0,2
    802046b0:	ffffe097          	auipc	ra,0xffffe
    802046b4:	76c080e7          	jalr	1900(ra) # 80202e1c <argint>
    return -1;
    802046b8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802046ba:	02054763          	bltz	a0,802046e8 <sys_write+0x5c>
    802046be:	fd840593          	addi	a1,s0,-40
    802046c2:	4505                	li	a0,1
    802046c4:	ffffe097          	auipc	ra,0xffffe
    802046c8:	7ba080e7          	jalr	1978(ra) # 80202e7e <argaddr>
    return -1;
    802046cc:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802046ce:	00054d63          	bltz	a0,802046e8 <sys_write+0x5c>
  return filewrite(f, p, n);
    802046d2:	fe442603          	lw	a2,-28(s0)
    802046d6:	fd843583          	ld	a1,-40(s0)
    802046da:	fe843503          	ld	a0,-24(s0)
    802046de:	fffff097          	auipc	ra,0xfffff
    802046e2:	45a080e7          	jalr	1114(ra) # 80203b38 <filewrite>
    802046e6:	87aa                	mv	a5,a0
}
    802046e8:	853e                	mv	a0,a5
    802046ea:	70a2                	ld	ra,40(sp)
    802046ec:	7402                	ld	s0,32(sp)
    802046ee:	6145                	addi	sp,sp,48
    802046f0:	8082                	ret

00000000802046f2 <sys_close>:
{
    802046f2:	1101                	addi	sp,sp,-32
    802046f4:	ec06                	sd	ra,24(sp)
    802046f6:	e822                	sd	s0,16(sp)
    802046f8:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    802046fa:	fe040613          	addi	a2,s0,-32
    802046fe:	fec40593          	addi	a1,s0,-20
    80204702:	4501                	li	a0,0
    80204704:	00000097          	auipc	ra,0x0
    80204708:	d56080e7          	jalr	-682(ra) # 8020445a <argfd>
    return -1;
    8020470c:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    8020470e:	02054463          	bltz	a0,80204736 <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80204712:	ffffd097          	auipc	ra,0xffffd
    80204716:	37c080e7          	jalr	892(ra) # 80201a8e <myproc>
    8020471a:	fec42783          	lw	a5,-20(s0)
    8020471e:	07e9                	addi	a5,a5,26
    80204720:	078e                	slli	a5,a5,0x3
    80204722:	953e                	add	a0,a0,a5
    80204724:	00053423          	sd	zero,8(a0)
  fileclose(f);
    80204728:	fe043503          	ld	a0,-32(s0)
    8020472c:	fffff097          	auipc	ra,0xfffff
    80204730:	206080e7          	jalr	518(ra) # 80203932 <fileclose>
  return 0;
    80204734:	4781                	li	a5,0
}
    80204736:	853e                	mv	a0,a5
    80204738:	60e2                	ld	ra,24(sp)
    8020473a:	6442                	ld	s0,16(sp)
    8020473c:	6105                	addi	sp,sp,32
    8020473e:	8082                	ret

0000000080204740 <sys_fstat>:
{
    80204740:	1101                	addi	sp,sp,-32
    80204742:	ec06                	sd	ra,24(sp)
    80204744:	e822                	sd	s0,16(sp)
    80204746:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    80204748:	fe840613          	addi	a2,s0,-24
    8020474c:	4581                	li	a1,0
    8020474e:	4501                	li	a0,0
    80204750:	00000097          	auipc	ra,0x0
    80204754:	d0a080e7          	jalr	-758(ra) # 8020445a <argfd>
    return -1;
    80204758:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020475a:	02054563          	bltz	a0,80204784 <sys_fstat+0x44>
    8020475e:	fe040593          	addi	a1,s0,-32
    80204762:	4505                	li	a0,1
    80204764:	ffffe097          	auipc	ra,0xffffe
    80204768:	71a080e7          	jalr	1818(ra) # 80202e7e <argaddr>
    return -1;
    8020476c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    8020476e:	00054b63          	bltz	a0,80204784 <sys_fstat+0x44>
  return filestat(f, st);
    80204772:	fe043583          	ld	a1,-32(s0)
    80204776:	fe843503          	ld	a0,-24(s0)
    8020477a:	fffff097          	auipc	ra,0xfffff
    8020477e:	288080e7          	jalr	648(ra) # 80203a02 <filestat>
    80204782:	87aa                	mv	a5,a0
}
    80204784:	853e                	mv	a0,a5
    80204786:	60e2                	ld	ra,24(sp)
    80204788:	6442                	ld	s0,16(sp)
    8020478a:	6105                	addi	sp,sp,32
    8020478c:	8082                	ret

000000008020478e <sys_open>:

uint64
sys_open(void)
{
    8020478e:	7129                	addi	sp,sp,-320
    80204790:	fe06                	sd	ra,312(sp)
    80204792:	fa22                	sd	s0,304(sp)
    80204794:	0280                	addi	s0,sp,320
  char path[FAT32_MAX_PATH];
  int fd, omode;
  struct file *f;
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    80204796:	10400613          	li	a2,260
    8020479a:	ec840593          	addi	a1,s0,-312
    8020479e:	4501                	li	a0,0
    802047a0:	ffffe097          	auipc	ra,0xffffe
    802047a4:	700080e7          	jalr	1792(ra) # 80202ea0 <argstr>
    802047a8:	87aa                	mv	a5,a0
    return -1;
    802047aa:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802047ac:	0a07c463          	bltz	a5,80204854 <sys_open+0xc6>
    802047b0:	ec440593          	addi	a1,s0,-316
    802047b4:	4505                	li	a0,1
    802047b6:	ffffe097          	auipc	ra,0xffffe
    802047ba:	666080e7          	jalr	1638(ra) # 80202e1c <argint>
    802047be:	10054963          	bltz	a0,802048d0 <sys_open+0x142>
    802047c2:	f24a                	sd	s2,288(sp)

  if(omode & O_CREATE){
    802047c4:	ec442603          	lw	a2,-316(s0)
    802047c8:	20067793          	andi	a5,a2,512
    802047cc:	cbc1                	beqz	a5,8020485c <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    802047ce:	4589                	li	a1,2
    802047d0:	ec840513          	addi	a0,s0,-312
    802047d4:	00000097          	auipc	ra,0x0
    802047d8:	d30080e7          	jalr	-720(ra) # 80204504 <create>
    802047dc:	892a                	mv	s2,a0
    if(ep == NULL){
    802047de:	c97d                	beqz	a0,802048d4 <sys_open+0x146>
    802047e0:	ee4e                	sd	s3,280(sp)
      eput(ep);
      return -1;
    }
  }

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    802047e2:	fffff097          	auipc	ra,0xfffff
    802047e6:	094080e7          	jalr	148(ra) # 80203876 <filealloc>
    802047ea:	89aa                	mv	s3,a0
    802047ec:	cd55                	beqz	a0,802048a8 <sys_open+0x11a>
    802047ee:	f626                	sd	s1,296(sp)
    802047f0:	00000097          	auipc	ra,0x0
    802047f4:	cd2080e7          	jalr	-814(ra) # 802044c2 <fdalloc>
    802047f8:	84aa                	mv	s1,a0
    802047fa:	0a054163          	bltz	a0,8020489c <sys_open+0x10e>
    eunlock(ep);
    eput(ep);
    return -1;
  }

  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    802047fe:	10094783          	lbu	a5,256(s2)
    80204802:	8bc1                	andi	a5,a5,16
    80204804:	e791                	bnez	a5,80204810 <sys_open+0x82>
    80204806:	ec442783          	lw	a5,-316(s0)
    8020480a:	4007f793          	andi	a5,a5,1024
    8020480e:	ebdd                	bnez	a5,802048c4 <sys_open+0x136>
    etrunc(ep);
  }

  f->type = FD_ENTRY;
    80204810:	4789                	li	a5,2
    80204812:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80204816:	ec442783          	lw	a5,-316(s0)
    8020481a:	0047f693          	andi	a3,a5,4
    8020481e:	4701                	li	a4,0
    80204820:	c299                	beqz	a3,80204826 <sys_open+0x98>
    80204822:	10892703          	lw	a4,264(s2)
    80204826:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    8020482a:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    8020482e:	0017c713          	xori	a4,a5,1
    80204832:	8b05                	andi	a4,a4,1
    80204834:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204838:	8b8d                	andi	a5,a5,3
    8020483a:	00f037b3          	snez	a5,a5
    8020483e:	00f984a3          	sb	a5,9(s3)

  eunlock(ep);
    80204842:	854a                	mv	a0,s2
    80204844:	00002097          	auipc	ra,0x2
    80204848:	c42080e7          	jalr	-958(ra) # 80206486 <eunlock>

  return fd;
    8020484c:	8526                	mv	a0,s1
    8020484e:	74b2                	ld	s1,296(sp)
    80204850:	7912                	ld	s2,288(sp)
    80204852:	69f2                	ld	s3,280(sp)
}
    80204854:	70f2                	ld	ra,312(sp)
    80204856:	7452                	ld	s0,304(sp)
    80204858:	6131                	addi	sp,sp,320
    8020485a:	8082                	ret
    if((ep = ename(path)) == NULL){
    8020485c:	ec840513          	addi	a0,s0,-312
    80204860:	00002097          	auipc	ra,0x2
    80204864:	430080e7          	jalr	1072(ra) # 80206c90 <ename>
    80204868:	892a                	mv	s2,a0
    8020486a:	c925                	beqz	a0,802048da <sys_open+0x14c>
    elock(ep);
    8020486c:	00002097          	auipc	ra,0x2
    80204870:	be4080e7          	jalr	-1052(ra) # 80206450 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    80204874:	10094783          	lbu	a5,256(s2)
    80204878:	8bc1                	andi	a5,a5,16
    8020487a:	d3bd                	beqz	a5,802047e0 <sys_open+0x52>
    8020487c:	ec442783          	lw	a5,-316(s0)
    80204880:	d3a5                	beqz	a5,802047e0 <sys_open+0x52>
      eunlock(ep);
    80204882:	854a                	mv	a0,s2
    80204884:	00002097          	auipc	ra,0x2
    80204888:	c02080e7          	jalr	-1022(ra) # 80206486 <eunlock>
      eput(ep);
    8020488c:	854a                	mv	a0,s2
    8020488e:	00002097          	auipc	ra,0x2
    80204892:	c46080e7          	jalr	-954(ra) # 802064d4 <eput>
      return -1;
    80204896:	557d                	li	a0,-1
    80204898:	7912                	ld	s2,288(sp)
    8020489a:	bf6d                	j	80204854 <sys_open+0xc6>
      fileclose(f);
    8020489c:	854e                	mv	a0,s3
    8020489e:	fffff097          	auipc	ra,0xfffff
    802048a2:	094080e7          	jalr	148(ra) # 80203932 <fileclose>
    802048a6:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    802048a8:	854a                	mv	a0,s2
    802048aa:	00002097          	auipc	ra,0x2
    802048ae:	bdc080e7          	jalr	-1060(ra) # 80206486 <eunlock>
    eput(ep);
    802048b2:	854a                	mv	a0,s2
    802048b4:	00002097          	auipc	ra,0x2
    802048b8:	c20080e7          	jalr	-992(ra) # 802064d4 <eput>
    return -1;
    802048bc:	557d                	li	a0,-1
    802048be:	7912                	ld	s2,288(sp)
    802048c0:	69f2                	ld	s3,280(sp)
    802048c2:	bf49                	j	80204854 <sys_open+0xc6>
    etrunc(ep);
    802048c4:	854a                	mv	a0,s2
    802048c6:	00002097          	auipc	ra,0x2
    802048ca:	b20080e7          	jalr	-1248(ra) # 802063e6 <etrunc>
    802048ce:	b789                	j	80204810 <sys_open+0x82>
    return -1;
    802048d0:	557d                	li	a0,-1
    802048d2:	b749                	j	80204854 <sys_open+0xc6>
      return -1;
    802048d4:	557d                	li	a0,-1
    802048d6:	7912                	ld	s2,288(sp)
    802048d8:	bfb5                	j	80204854 <sys_open+0xc6>
      return -1;
    802048da:	557d                	li	a0,-1
    802048dc:	7912                	ld	s2,288(sp)
    802048de:	bf9d                	j	80204854 <sys_open+0xc6>

00000000802048e0 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    802048e0:	7169                	addi	sp,sp,-304
    802048e2:	f606                	sd	ra,296(sp)
    802048e4:	f222                	sd	s0,288(sp)
    802048e6:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802048e8:	10400613          	li	a2,260
    802048ec:	ed840593          	addi	a1,s0,-296
    802048f0:	4501                	li	a0,0
    802048f2:	ffffe097          	auipc	ra,0xffffe
    802048f6:	5ae080e7          	jalr	1454(ra) # 80202ea0 <argstr>
    return -1;
    802048fa:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    802048fc:	02054863          	bltz	a0,8020492c <sys_mkdir+0x4c>
    80204900:	ee26                	sd	s1,280(sp)
    80204902:	4601                	li	a2,0
    80204904:	4585                	li	a1,1
    80204906:	ed840513          	addi	a0,s0,-296
    8020490a:	00000097          	auipc	ra,0x0
    8020490e:	bfa080e7          	jalr	-1030(ra) # 80204504 <create>
    80204912:	84aa                	mv	s1,a0
    80204914:	c10d                	beqz	a0,80204936 <sys_mkdir+0x56>
  }
  eunlock(ep);
    80204916:	00002097          	auipc	ra,0x2
    8020491a:	b70080e7          	jalr	-1168(ra) # 80206486 <eunlock>
  eput(ep);
    8020491e:	8526                	mv	a0,s1
    80204920:	00002097          	auipc	ra,0x2
    80204924:	bb4080e7          	jalr	-1100(ra) # 802064d4 <eput>
  return 0;
    80204928:	4781                	li	a5,0
    8020492a:	64f2                	ld	s1,280(sp)
}
    8020492c:	853e                	mv	a0,a5
    8020492e:	70b2                	ld	ra,296(sp)
    80204930:	7412                	ld	s0,288(sp)
    80204932:	6155                	addi	sp,sp,304
    80204934:	8082                	ret
    return -1;
    80204936:	57fd                	li	a5,-1
    80204938:	64f2                	ld	s1,280(sp)
    8020493a:	bfcd                	j	8020492c <sys_mkdir+0x4c>

000000008020493c <sys_chdir>:

uint64
sys_chdir(void)
{
    8020493c:	7169                	addi	sp,sp,-304
    8020493e:	f606                	sd	ra,296(sp)
    80204940:	f222                	sd	s0,288(sp)
    80204942:	ea4a                	sd	s2,272(sp)
    80204944:	1a00                	addi	s0,sp,304
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  struct proc *p = myproc();
    80204946:	ffffd097          	auipc	ra,0xffffd
    8020494a:	148080e7          	jalr	328(ra) # 80201a8e <myproc>
    8020494e:	892a                	mv	s2,a0
  
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204950:	10400613          	li	a2,260
    80204954:	ed840593          	addi	a1,s0,-296
    80204958:	4501                	li	a0,0
    8020495a:	ffffe097          	auipc	ra,0xffffe
    8020495e:	546080e7          	jalr	1350(ra) # 80202ea0 <argstr>
    return -1;
    80204962:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80204964:	04054263          	bltz	a0,802049a8 <sys_chdir+0x6c>
    80204968:	ee26                	sd	s1,280(sp)
    8020496a:	ed840513          	addi	a0,s0,-296
    8020496e:	00002097          	auipc	ra,0x2
    80204972:	322080e7          	jalr	802(ra) # 80206c90 <ename>
    80204976:	84aa                	mv	s1,a0
    80204978:	c939                	beqz	a0,802049ce <sys_chdir+0x92>
  }
  elock(ep);
    8020497a:	00002097          	auipc	ra,0x2
    8020497e:	ad6080e7          	jalr	-1322(ra) # 80206450 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    80204982:	1004c783          	lbu	a5,256(s1)
    80204986:	8bc1                	andi	a5,a5,16
    80204988:	c795                	beqz	a5,802049b4 <sys_chdir+0x78>
    eunlock(ep);
    eput(ep);
    return -1;
  }
  eunlock(ep);
    8020498a:	8526                	mv	a0,s1
    8020498c:	00002097          	auipc	ra,0x2
    80204990:	afa080e7          	jalr	-1286(ra) # 80206486 <eunlock>
  eput(p->cwd);
    80204994:	15893503          	ld	a0,344(s2)
    80204998:	00002097          	auipc	ra,0x2
    8020499c:	b3c080e7          	jalr	-1220(ra) # 802064d4 <eput>
  p->cwd = ep;
    802049a0:	14993c23          	sd	s1,344(s2)
  return 0;
    802049a4:	4781                	li	a5,0
    802049a6:	64f2                	ld	s1,280(sp)
}
    802049a8:	853e                	mv	a0,a5
    802049aa:	70b2                	ld	ra,296(sp)
    802049ac:	7412                	ld	s0,288(sp)
    802049ae:	6952                	ld	s2,272(sp)
    802049b0:	6155                	addi	sp,sp,304
    802049b2:	8082                	ret
    eunlock(ep);
    802049b4:	8526                	mv	a0,s1
    802049b6:	00002097          	auipc	ra,0x2
    802049ba:	ad0080e7          	jalr	-1328(ra) # 80206486 <eunlock>
    eput(ep);
    802049be:	8526                	mv	a0,s1
    802049c0:	00002097          	auipc	ra,0x2
    802049c4:	b14080e7          	jalr	-1260(ra) # 802064d4 <eput>
    return -1;
    802049c8:	57fd                	li	a5,-1
    802049ca:	64f2                	ld	s1,280(sp)
    802049cc:	bff1                	j	802049a8 <sys_chdir+0x6c>
    return -1;
    802049ce:	57fd                	li	a5,-1
    802049d0:	64f2                	ld	s1,280(sp)
    802049d2:	bfd9                	j	802049a8 <sys_chdir+0x6c>

00000000802049d4 <sys_pipe>:

uint64
sys_pipe(void)
{
    802049d4:	7139                	addi	sp,sp,-64
    802049d6:	fc06                	sd	ra,56(sp)
    802049d8:	f822                	sd	s0,48(sp)
    802049da:	f426                	sd	s1,40(sp)
    802049dc:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    802049de:	ffffd097          	auipc	ra,0xffffd
    802049e2:	0b0080e7          	jalr	176(ra) # 80201a8e <myproc>
    802049e6:	84aa                	mv	s1,a0

  if(argaddr(0, &fdarray) < 0)
    802049e8:	fd840593          	addi	a1,s0,-40
    802049ec:	4501                	li	a0,0
    802049ee:	ffffe097          	auipc	ra,0xffffe
    802049f2:	490080e7          	jalr	1168(ra) # 80202e7e <argaddr>
    return -1;
    802049f6:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    802049f8:	0c054e63          	bltz	a0,80204ad4 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    802049fc:	fc840593          	addi	a1,s0,-56
    80204a00:	fd040513          	addi	a0,s0,-48
    80204a04:	fffff097          	auipc	ra,0xfffff
    80204a08:	2de080e7          	jalr	734(ra) # 80203ce2 <pipealloc>
    return -1;
    80204a0c:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80204a0e:	0c054363          	bltz	a0,80204ad4 <sys_pipe+0x100>
  fd0 = -1;
    80204a12:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80204a16:	fd043503          	ld	a0,-48(s0)
    80204a1a:	00000097          	auipc	ra,0x0
    80204a1e:	aa8080e7          	jalr	-1368(ra) # 802044c2 <fdalloc>
    80204a22:	fca42223          	sw	a0,-60(s0)
    80204a26:	08054a63          	bltz	a0,80204aba <sys_pipe+0xe6>
    80204a2a:	fc843503          	ld	a0,-56(s0)
    80204a2e:	00000097          	auipc	ra,0x0
    80204a32:	a94080e7          	jalr	-1388(ra) # 802044c2 <fdalloc>
    80204a36:	fca42023          	sw	a0,-64(s0)
    80204a3a:	06054763          	bltz	a0,80204aa8 <sys_pipe+0xd4>
    fileclose(wf);
    return -1;
  }
  // if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
  //    copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204a3e:	4611                	li	a2,4
    80204a40:	fc440593          	addi	a1,s0,-60
    80204a44:	fd843503          	ld	a0,-40(s0)
    80204a48:	ffffd097          	auipc	ra,0xffffd
    80204a4c:	970080e7          	jalr	-1680(ra) # 802013b8 <copyout2>
    80204a50:	00054f63          	bltz	a0,80204a6e <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80204a54:	4611                	li	a2,4
    80204a56:	fc040593          	addi	a1,s0,-64
    80204a5a:	fd843503          	ld	a0,-40(s0)
    80204a5e:	0511                	addi	a0,a0,4
    80204a60:	ffffd097          	auipc	ra,0xffffd
    80204a64:	958080e7          	jalr	-1704(ra) # 802013b8 <copyout2>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80204a68:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80204a6a:	06055563          	bgez	a0,80204ad4 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    80204a6e:	fc442783          	lw	a5,-60(s0)
    80204a72:	07e9                	addi	a5,a5,26
    80204a74:	078e                	slli	a5,a5,0x3
    80204a76:	97a6                	add	a5,a5,s1
    80204a78:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    80204a7c:	fc042783          	lw	a5,-64(s0)
    80204a80:	07e9                	addi	a5,a5,26
    80204a82:	078e                	slli	a5,a5,0x3
    80204a84:	00f48533          	add	a0,s1,a5
    80204a88:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    80204a8c:	fd043503          	ld	a0,-48(s0)
    80204a90:	fffff097          	auipc	ra,0xfffff
    80204a94:	ea2080e7          	jalr	-350(ra) # 80203932 <fileclose>
    fileclose(wf);
    80204a98:	fc843503          	ld	a0,-56(s0)
    80204a9c:	fffff097          	auipc	ra,0xfffff
    80204aa0:	e96080e7          	jalr	-362(ra) # 80203932 <fileclose>
    return -1;
    80204aa4:	57fd                	li	a5,-1
    80204aa6:	a03d                	j	80204ad4 <sys_pipe+0x100>
    if(fd0 >= 0)
    80204aa8:	fc442783          	lw	a5,-60(s0)
    80204aac:	0007c763          	bltz	a5,80204aba <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    80204ab0:	07e9                	addi	a5,a5,26
    80204ab2:	078e                	slli	a5,a5,0x3
    80204ab4:	97a6                	add	a5,a5,s1
    80204ab6:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    80204aba:	fd043503          	ld	a0,-48(s0)
    80204abe:	fffff097          	auipc	ra,0xfffff
    80204ac2:	e74080e7          	jalr	-396(ra) # 80203932 <fileclose>
    fileclose(wf);
    80204ac6:	fc843503          	ld	a0,-56(s0)
    80204aca:	fffff097          	auipc	ra,0xfffff
    80204ace:	e68080e7          	jalr	-408(ra) # 80203932 <fileclose>
    return -1;
    80204ad2:	57fd                	li	a5,-1
}
    80204ad4:	853e                	mv	a0,a5
    80204ad6:	70e2                	ld	ra,56(sp)
    80204ad8:	7442                	ld	s0,48(sp)
    80204ada:	74a2                	ld	s1,40(sp)
    80204adc:	6121                	addi	sp,sp,64
    80204ade:	8082                	ret

0000000080204ae0 <sys_dev>:

// To open console device.
uint64
sys_dev(void)
{
    80204ae0:	7179                	addi	sp,sp,-48
    80204ae2:	f406                	sd	ra,40(sp)
    80204ae4:	f022                	sd	s0,32(sp)
    80204ae6:	1800                	addi	s0,sp,48
  int fd, omode;
  int major, minor;
  struct file *f;

  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80204ae8:	fdc40593          	addi	a1,s0,-36
    80204aec:	4501                	li	a0,0
    80204aee:	ffffe097          	auipc	ra,0xffffe
    80204af2:	32e080e7          	jalr	814(ra) # 80202e1c <argint>
    80204af6:	0a054563          	bltz	a0,80204ba0 <sys_dev+0xc0>
    80204afa:	fd840593          	addi	a1,s0,-40
    80204afe:	4505                	li	a0,1
    80204b00:	ffffe097          	auipc	ra,0xffffe
    80204b04:	31c080e7          	jalr	796(ra) # 80202e1c <argint>
    80204b08:	0a054163          	bltz	a0,80204baa <sys_dev+0xca>
    80204b0c:	fd440593          	addi	a1,s0,-44
    80204b10:	4509                	li	a0,2
    80204b12:	ffffe097          	auipc	ra,0xffffe
    80204b16:	30a080e7          	jalr	778(ra) # 80202e1c <argint>
    80204b1a:	08054a63          	bltz	a0,80204bae <sys_dev+0xce>
    return -1;
  }

  if(omode & O_CREATE){
    80204b1e:	fdc42783          	lw	a5,-36(s0)
    80204b22:	2007f793          	andi	a5,a5,512
    80204b26:	efa1                	bnez	a5,80204b7e <sys_dev+0x9e>
    panic("dev file on FAT");
  }

  if(major < 0 || major >= NDEV)
    80204b28:	fd842703          	lw	a4,-40(s0)
    80204b2c:	47a5                	li	a5,9
    return -1;
    80204b2e:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80204b30:	06e7e963          	bltu	a5,a4,80204ba2 <sys_dev+0xc2>
    80204b34:	ec26                	sd	s1,24(sp)

  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80204b36:	fffff097          	auipc	ra,0xfffff
    80204b3a:	d40080e7          	jalr	-704(ra) # 80203876 <filealloc>
    80204b3e:	84aa                	mv	s1,a0
    80204b40:	c92d                	beqz	a0,80204bb2 <sys_dev+0xd2>
    80204b42:	00000097          	auipc	ra,0x0
    80204b46:	980080e7          	jalr	-1664(ra) # 802044c2 <fdalloc>
    80204b4a:	04054363          	bltz	a0,80204b90 <sys_dev+0xb0>
    if(f)
      fileclose(f);
    return -1;
  }

  f->type = FD_DEVICE;
    80204b4e:	478d                	li	a5,3
    80204b50:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80204b52:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80204b56:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    80204b5a:	fd842783          	lw	a5,-40(s0)
    80204b5e:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    80204b62:	fdc42783          	lw	a5,-36(s0)
    80204b66:	0017c713          	xori	a4,a5,1
    80204b6a:	8b05                	andi	a4,a4,1
    80204b6c:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80204b70:	8b8d                	andi	a5,a5,3
    80204b72:	00f037b3          	snez	a5,a5
    80204b76:	00f484a3          	sb	a5,9(s1)

  return fd;
    80204b7a:	64e2                	ld	s1,24(sp)
    80204b7c:	a01d                	j	80204ba2 <sys_dev+0xc2>
    80204b7e:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    80204b80:	00005517          	auipc	a0,0x5
    80204b84:	fc850513          	addi	a0,a0,-56 # 80209b48 <etext+0xb48>
    80204b88:	ffffb097          	auipc	ra,0xffffb
    80204b8c:	5bc080e7          	jalr	1468(ra) # 80200144 <panic>
      fileclose(f);
    80204b90:	8526                	mv	a0,s1
    80204b92:	fffff097          	auipc	ra,0xfffff
    80204b96:	da0080e7          	jalr	-608(ra) # 80203932 <fileclose>
    return -1;
    80204b9a:	557d                	li	a0,-1
    80204b9c:	64e2                	ld	s1,24(sp)
    80204b9e:	a011                	j	80204ba2 <sys_dev+0xc2>
    return -1;
    80204ba0:	557d                	li	a0,-1
}
    80204ba2:	70a2                	ld	ra,40(sp)
    80204ba4:	7402                	ld	s0,32(sp)
    80204ba6:	6145                	addi	sp,sp,48
    80204ba8:	8082                	ret
    return -1;
    80204baa:	557d                	li	a0,-1
    80204bac:	bfdd                	j	80204ba2 <sys_dev+0xc2>
    80204bae:	557d                	li	a0,-1
    80204bb0:	bfcd                	j	80204ba2 <sys_dev+0xc2>
    return -1;
    80204bb2:	557d                	li	a0,-1
    80204bb4:	64e2                	ld	s1,24(sp)
    80204bb6:	b7f5                	j	80204ba2 <sys_dev+0xc2>

0000000080204bb8 <sys_readdir>:

// To support ls command
uint64
sys_readdir(void)
{
    80204bb8:	1101                	addi	sp,sp,-32
    80204bba:	ec06                	sd	ra,24(sp)
    80204bbc:	e822                	sd	s0,16(sp)
    80204bbe:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 p;

  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204bc0:	fe840613          	addi	a2,s0,-24
    80204bc4:	4581                	li	a1,0
    80204bc6:	4501                	li	a0,0
    80204bc8:	00000097          	auipc	ra,0x0
    80204bcc:	892080e7          	jalr	-1902(ra) # 8020445a <argfd>
    return -1;
    80204bd0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204bd2:	02054563          	bltz	a0,80204bfc <sys_readdir+0x44>
    80204bd6:	fe040593          	addi	a1,s0,-32
    80204bda:	4505                	li	a0,1
    80204bdc:	ffffe097          	auipc	ra,0xffffe
    80204be0:	2a2080e7          	jalr	674(ra) # 80202e7e <argaddr>
    return -1;
    80204be4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80204be6:	00054b63          	bltz	a0,80204bfc <sys_readdir+0x44>
  return dirnext(f, p);
    80204bea:	fe043583          	ld	a1,-32(s0)
    80204bee:	fe843503          	ld	a0,-24(s0)
    80204bf2:	fffff097          	auipc	ra,0xfffff
    80204bf6:	026080e7          	jalr	38(ra) # 80203c18 <dirnext>
    80204bfa:	87aa                	mv	a5,a0
}
    80204bfc:	853e                	mv	a0,a5
    80204bfe:	60e2                	ld	ra,24(sp)
    80204c00:	6442                	ld	s0,16(sp)
    80204c02:	6105                	addi	sp,sp,32
    80204c04:	8082                	ret

0000000080204c06 <sys_getcwd>:

// get absolute cwd string
uint64
sys_getcwd(void) {
    80204c06:	714d                	addi	sp,sp,-336
    80204c08:	e686                	sd	ra,328(sp)
    80204c0a:	e2a2                	sd	s0,320(sp)
    80204c0c:	0a80                	addi	s0,sp,336
  uint64 addr;
  int size;
  
  // 1. 参数获取，失败返回 0 (即 NULL)
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c0e:	fb840593          	addi	a1,s0,-72
    80204c12:	4501                	li	a0,0
    80204c14:	ffffe097          	auipc	ra,0xffffe
    80204c18:	26a080e7          	jalr	618(ra) # 80202e7e <argaddr>
    return 0;
    80204c1c:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c1e:	0c054063          	bltz	a0,80204cde <sys_getcwd+0xd8>
    80204c22:	fb440593          	addi	a1,s0,-76
    80204c26:	4505                	li	a0,1
    80204c28:	ffffe097          	auipc	ra,0xffffe
    80204c2c:	1f4080e7          	jalr	500(ra) # 80202e1c <argint>
    return 0;
    80204c30:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80204c32:	0a054663          	bltz	a0,80204cde <sys_getcwd+0xd8>
    80204c36:	fe26                	sd	s1,312(sp)
    80204c38:	f64e                	sd	s3,296(sp)
    80204c3a:	f252                	sd	s4,288(sp)
    80204c3c:	ee56                	sd	s5,280(sp)

  struct dirent* de = myproc()->cwd;
    80204c3e:	ffffd097          	auipc	ra,0xffffd
    80204c42:	e50080e7          	jalr	-432(ra) # 80201a8e <myproc>
    80204c46:	15853483          	ld	s1,344(a0)
  char path[FAT32_MAX_PATH];

  // 2. 从缓冲区末尾开始构造
  char* s = path + sizeof(path) - 1;
  *s = '\0';
    80204c4a:	fa0409a3          	sb	zero,-77(s0)

  if (de->parent == NULL) {
    80204c4e:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80204c52:	fb340993          	addi	s3,s0,-77
  }
  else {
    while (de->parent) {
      int len = strlen(de->filename);
      s -= len;
      if (s < path)
    80204c56:	eb040a13          	addi	s4,s0,-336
      memmove(s, de->filename, len); // 拷贝当前目录名

      s--;
      if (s < path)
        return 0;
      *s = '/'; // 加上分隔符
    80204c5a:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80204c5e:	c3a1                	beqz	a5,80204c9e <sys_getcwd+0x98>
    80204c60:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80204c62:	8526                	mv	a0,s1
    80204c64:	ffffc097          	auipc	ra,0xffffc
    80204c68:	ca2080e7          	jalr	-862(ra) # 80200906 <strlen>
      s -= len;
    80204c6c:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80204c70:	09496f63          	bltu	s2,s4,80204d0e <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80204c74:	0005061b          	sext.w	a2,a0
    80204c78:	85a6                	mv	a1,s1
    80204c7a:	854a                	mv	a0,s2
    80204c7c:	ffffc097          	auipc	ra,0xffffc
    80204c80:	b6a080e7          	jalr	-1174(ra) # 802007e6 <memmove>
      s--;
    80204c84:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80204c88:	0949ea63          	bltu	s3,s4,80204d1c <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80204c8c:	ff590fa3          	sb	s5,-1(s2)

      de = de->parent;
    80204c90:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80204c94:	1204b783          	ld	a5,288(s1)
    80204c98:	f7e9                	bnez	a5,80204c62 <sys_getcwd+0x5c>
    80204c9a:	7952                	ld	s2,304(sp)
    80204c9c:	a039                	j	80204caa <sys_getcwd+0xa4>
    *s = '/';
    80204c9e:	02f00793          	li	a5,47
    80204ca2:	faf40923          	sb	a5,-78(s0)
    s--;
    80204ca6:	fb240993          	addi	s3,s0,-78
    }
  }

  // 3. 核心改动：将路径平移到 path 数组的起始位置
  // 原本 s 指向 path 后半部分的某个位置，现在统一挪到 path[0]
  int actual_len = strlen(s) + 1;
    80204caa:	854e                	mv	a0,s3
    80204cac:	ffffc097          	auipc	ra,0xffffc
    80204cb0:	c5a080e7          	jalr	-934(ra) # 80200906 <strlen>
    80204cb4:	0015061b          	addiw	a2,a0,1
    80204cb8:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80204cbc:	8626                	mv	a2,s1
    80204cbe:	85ce                	mv	a1,s3
    80204cc0:	eb040513          	addi	a0,s0,-336
    80204cc4:	ffffc097          	auipc	ra,0xffffc
    80204cc8:	b22080e7          	jalr	-1246(ra) # 802007e6 <memmove>

  // 4. 检查用户缓冲区是否够大
  if (actual_len > size) {
    80204ccc:	fb442703          	lw	a4,-76(s0)
    return 0;
    80204cd0:	4781                	li	a5,0
  if (actual_len > size) {
    80204cd2:	00975b63          	bge	a4,s1,80204ce8 <sys_getcwd+0xe2>
    80204cd6:	74f2                	ld	s1,312(sp)
    80204cd8:	79b2                	ld	s3,296(sp)
    80204cda:	7a12                	ld	s4,288(sp)
    80204cdc:	6af2                	ld	s5,280(sp)
  // 5. 统一从 path 地址开始拷贝，不再纠结指针偏移
  if (copyout2(addr, path, actual_len) < 0)
    return 0;

  return addr;
}
    80204cde:	853e                	mv	a0,a5
    80204ce0:	60b6                	ld	ra,328(sp)
    80204ce2:	6416                	ld	s0,320(sp)
    80204ce4:	6171                	addi	sp,sp,336
    80204ce6:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80204ce8:	8626                	mv	a2,s1
    80204cea:	eb040593          	addi	a1,s0,-336
    80204cee:	fb843503          	ld	a0,-72(s0)
    80204cf2:	ffffc097          	auipc	ra,0xffffc
    80204cf6:	6c6080e7          	jalr	1734(ra) # 802013b8 <copyout2>
    return 0;
    80204cfa:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80204cfc:	02054763          	bltz	a0,80204d2a <sys_getcwd+0x124>
  return addr;
    80204d00:	fb843783          	ld	a5,-72(s0)
    80204d04:	74f2                	ld	s1,312(sp)
    80204d06:	79b2                	ld	s3,296(sp)
    80204d08:	7a12                	ld	s4,288(sp)
    80204d0a:	6af2                	ld	s5,280(sp)
    80204d0c:	bfc9                	j	80204cde <sys_getcwd+0xd8>
        return 0;
    80204d0e:	4781                	li	a5,0
    80204d10:	74f2                	ld	s1,312(sp)
    80204d12:	7952                	ld	s2,304(sp)
    80204d14:	79b2                	ld	s3,296(sp)
    80204d16:	7a12                	ld	s4,288(sp)
    80204d18:	6af2                	ld	s5,280(sp)
    80204d1a:	b7d1                	j	80204cde <sys_getcwd+0xd8>
        return 0;
    80204d1c:	4781                	li	a5,0
    80204d1e:	74f2                	ld	s1,312(sp)
    80204d20:	7952                	ld	s2,304(sp)
    80204d22:	79b2                	ld	s3,296(sp)
    80204d24:	7a12                	ld	s4,288(sp)
    80204d26:	6af2                	ld	s5,280(sp)
    80204d28:	bf5d                	j	80204cde <sys_getcwd+0xd8>
    80204d2a:	74f2                	ld	s1,312(sp)
    80204d2c:	79b2                	ld	s3,296(sp)
    80204d2e:	7a12                	ld	s4,288(sp)
    80204d30:	6af2                	ld	s5,280(sp)
    80204d32:	b775                	j	80204cde <sys_getcwd+0xd8>

0000000080204d34 <sys_remove>:
  return ret == -1;
}

uint64
sys_remove(void)
{
    80204d34:	d6010113          	addi	sp,sp,-672
    80204d38:	28113c23          	sd	ra,664(sp)
    80204d3c:	28813823          	sd	s0,656(sp)
    80204d40:	1500                	addi	s0,sp,672
  char path[FAT32_MAX_PATH];
  struct dirent *ep;
  int len;
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80204d42:	10400613          	li	a2,260
    80204d46:	ed840593          	addi	a1,s0,-296
    80204d4a:	4501                	li	a0,0
    80204d4c:	ffffe097          	auipc	ra,0xffffe
    80204d50:	154080e7          	jalr	340(ra) # 80202ea0 <argstr>
    80204d54:	10a05863          	blez	a0,80204e64 <sys_remove+0x130>
    return -1;

  char *s = path + len - 1;
    80204d58:	157d                	addi	a0,a0,-1
    80204d5a:	ed840713          	addi	a4,s0,-296
    80204d5e:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80204d62:	02f00693          	li	a3,47
    80204d66:	863a                	mv	a2,a4
    80204d68:	0ae7e063          	bltu	a5,a4,80204e08 <sys_remove+0xd4>
    80204d6c:	0007c703          	lbu	a4,0(a5)
    80204d70:	08d71f63          	bne	a4,a3,80204e0e <sys_remove+0xda>
    s--;
    80204d74:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80204d76:	fec7fbe3          	bgeu	a5,a2,80204d6c <sys_remove+0x38>
    80204d7a:	28913423          	sd	s1,648(sp)
  }
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    return -1;
  }
  
  if((ep = ename(path)) == NULL){
    80204d7e:	ed840513          	addi	a0,s0,-296
    80204d82:	00002097          	auipc	ra,0x2
    80204d86:	f0e080e7          	jalr	-242(ra) # 80206c90 <ename>
    80204d8a:	84aa                	mv	s1,a0
    80204d8c:	c175                	beqz	a0,80204e70 <sys_remove+0x13c>
    return -1;
  }
  elock(ep);
    80204d8e:	00001097          	auipc	ra,0x1
    80204d92:	6c2080e7          	jalr	1730(ra) # 80206450 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204d96:	1004c783          	lbu	a5,256(s1)
    80204d9a:	8bc1                	andi	a5,a5,16
    80204d9c:	c38d                	beqz	a5,80204dbe <sys_remove+0x8a>
  ep.valid = 0;
    80204d9e:	e8041323          	sh	zero,-378(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204da2:	d6c40693          	addi	a3,s0,-660
    80204da6:	04000613          	li	a2,64
    80204daa:	d7040593          	addi	a1,s0,-656
    80204dae:	8526                	mv	a0,s1
    80204db0:	00002097          	auipc	ra,0x2
    80204db4:	8a8080e7          	jalr	-1880(ra) # 80206658 <enext>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80204db8:	57fd                	li	a5,-1
    80204dba:	08f51763          	bne	a0,a5,80204e48 <sys_remove+0x114>
      eunlock(ep);
      eput(ep);
      return -1;
  }
  elock(ep->parent);      // Will this lead to deadlock?
    80204dbe:	1204b503          	ld	a0,288(s1)
    80204dc2:	00001097          	auipc	ra,0x1
    80204dc6:	68e080e7          	jalr	1678(ra) # 80206450 <elock>
  eremove(ep);
    80204dca:	8526                	mv	a0,s1
    80204dcc:	00001097          	auipc	ra,0x1
    80204dd0:	550080e7          	jalr	1360(ra) # 8020631c <eremove>
  eunlock(ep->parent);
    80204dd4:	1204b503          	ld	a0,288(s1)
    80204dd8:	00001097          	auipc	ra,0x1
    80204ddc:	6ae080e7          	jalr	1710(ra) # 80206486 <eunlock>
  eunlock(ep);
    80204de0:	8526                	mv	a0,s1
    80204de2:	00001097          	auipc	ra,0x1
    80204de6:	6a4080e7          	jalr	1700(ra) # 80206486 <eunlock>
  eput(ep);
    80204dea:	8526                	mv	a0,s1
    80204dec:	00001097          	auipc	ra,0x1
    80204df0:	6e8080e7          	jalr	1768(ra) # 802064d4 <eput>

  return 0;
    80204df4:	4501                	li	a0,0
    80204df6:	28813483          	ld	s1,648(sp)
}
    80204dfa:	29813083          	ld	ra,664(sp)
    80204dfe:	29013403          	ld	s0,656(sp)
    80204e02:	2a010113          	addi	sp,sp,672
    80204e06:	8082                	ret
    80204e08:	28913423          	sd	s1,648(sp)
    80204e0c:	bf8d                	j	80204d7e <sys_remove+0x4a>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80204e0e:	ed840713          	addi	a4,s0,-296
    80204e12:	02e7e863          	bltu	a5,a4,80204e42 <sys_remove+0x10e>
    80204e16:	0007c683          	lbu	a3,0(a5)
    80204e1a:	02e00713          	li	a4,46
    80204e1e:	00e68563          	beq	a3,a4,80204e28 <sys_remove+0xf4>
    80204e22:	28913423          	sd	s1,648(sp)
    80204e26:	bfa1                	j	80204d7e <sys_remove+0x4a>
    80204e28:	ed840713          	addi	a4,s0,-296
    80204e2c:	02e78e63          	beq	a5,a4,80204e68 <sys_remove+0x134>
    80204e30:	fff7c703          	lbu	a4,-1(a5)
    80204e34:	02f00793          	li	a5,47
    80204e38:	02f70a63          	beq	a4,a5,80204e6c <sys_remove+0x138>
    80204e3c:	28913423          	sd	s1,648(sp)
    80204e40:	bf3d                	j	80204d7e <sys_remove+0x4a>
    80204e42:	28913423          	sd	s1,648(sp)
    80204e46:	bf25                	j	80204d7e <sys_remove+0x4a>
      eunlock(ep);
    80204e48:	8526                	mv	a0,s1
    80204e4a:	00001097          	auipc	ra,0x1
    80204e4e:	63c080e7          	jalr	1596(ra) # 80206486 <eunlock>
      eput(ep);
    80204e52:	8526                	mv	a0,s1
    80204e54:	00001097          	auipc	ra,0x1
    80204e58:	680080e7          	jalr	1664(ra) # 802064d4 <eput>
      return -1;
    80204e5c:	557d                	li	a0,-1
    80204e5e:	28813483          	ld	s1,648(sp)
    80204e62:	bf61                	j	80204dfa <sys_remove+0xc6>
    return -1;
    80204e64:	557d                	li	a0,-1
    80204e66:	bf51                	j	80204dfa <sys_remove+0xc6>
    return -1;
    80204e68:	557d                	li	a0,-1
    80204e6a:	bf41                	j	80204dfa <sys_remove+0xc6>
    80204e6c:	557d                	li	a0,-1
    80204e6e:	b771                	j	80204dfa <sys_remove+0xc6>
    return -1;
    80204e70:	557d                	li	a0,-1
    80204e72:	28813483          	ld	s1,648(sp)
    80204e76:	b751                	j	80204dfa <sys_remove+0xc6>

0000000080204e78 <sys_rename>:

// Must hold too many locks at a time! It's possible to raise a deadlock.
// Because this op takes some steps, we can't promise
uint64
sys_rename(void)
{
    80204e78:	c4010113          	addi	sp,sp,-960
    80204e7c:	3a113c23          	sd	ra,952(sp)
    80204e80:	3a813823          	sd	s0,944(sp)
    80204e84:	0780                	addi	s0,sp,960
  char old[FAT32_MAX_PATH], new[FAT32_MAX_PATH];
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204e86:	10400613          	li	a2,260
    80204e8a:	ec840593          	addi	a1,s0,-312
    80204e8e:	4501                	li	a0,0
    80204e90:	ffffe097          	auipc	ra,0xffffe
    80204e94:	010080e7          	jalr	16(ra) # 80202ea0 <argstr>
      return -1;
    80204e98:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204e9a:	10054163          	bltz	a0,80204f9c <sys_rename+0x124>
    80204e9e:	10400613          	li	a2,260
    80204ea2:	dc040593          	addi	a1,s0,-576
    80204ea6:	4505                	li	a0,1
    80204ea8:	ffffe097          	auipc	ra,0xffffe
    80204eac:	ff8080e7          	jalr	-8(ra) # 80202ea0 <argstr>
      return -1;
    80204eb0:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80204eb2:	0e054563          	bltz	a0,80204f9c <sys_rename+0x124>
    80204eb6:	3a913423          	sd	s1,936(sp)
    80204eba:	3b213023          	sd	s2,928(sp)
  }

  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
  int srclock = 0;
  char *name;
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80204ebe:	ec840513          	addi	a0,s0,-312
    80204ec2:	00002097          	auipc	ra,0x2
    80204ec6:	dce080e7          	jalr	-562(ra) # 80206c90 <ename>
    80204eca:	84aa                	mv	s1,a0
    80204ecc:	1e050f63          	beqz	a0,802050ca <sys_rename+0x252>
    80204ed0:	ec840593          	addi	a1,s0,-312
    80204ed4:	dc040513          	addi	a0,s0,-576
    80204ed8:	00002097          	auipc	ra,0x2
    80204edc:	dd6080e7          	jalr	-554(ra) # 80206cae <enameparent>
    80204ee0:	892a                	mv	s2,a0
    80204ee2:	c949                	beqz	a0,80204f74 <sys_rename+0xfc>
    80204ee4:	39313c23          	sd	s3,920(sp)
      || (name = formatname(old)) == NULL) {
    80204ee8:	ec840513          	addi	a0,s0,-312
    80204eec:	00001097          	auipc	ra,0x1
    80204ef0:	e6c080e7          	jalr	-404(ra) # 80205d58 <formatname>
    80204ef4:	89aa                	mv	s3,a0
    80204ef6:	1c050463          	beqz	a0,802050be <sys_rename+0x246>
    goto fail;          // src doesn't exist || dst parent doesn't exist || illegal new name
  }
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    if (ep == src) {    // In what universe can we move a directory into its child?
    80204efa:	1d248563          	beq	s1,s2,802050c4 <sys_rename+0x24c>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80204efe:	87ca                	mv	a5,s2
    80204f00:	1207b783          	ld	a5,288(a5)
    80204f04:	c791                	beqz	a5,80204f10 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80204f06:	fef49de3          	bne	s1,a5,80204f00 <sys_rename+0x88>
    80204f0a:	39813983          	ld	s3,920(sp)
    80204f0e:	a09d                	j	80204f74 <sys_rename+0xfc>
    80204f10:	39413823          	sd	s4,912(sp)
      goto fail;
    }
  }

  uint off;
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80204f14:	8526                	mv	a0,s1
    80204f16:	00001097          	auipc	ra,0x1
    80204f1a:	53a080e7          	jalr	1338(ra) # 80206450 <elock>
  srclock = 1;
  elock(pdst);
    80204f1e:	854a                	mv	a0,s2
    80204f20:	00001097          	auipc	ra,0x1
    80204f24:	530080e7          	jalr	1328(ra) # 80206450 <elock>
  dst = dirlookup(pdst, name, &off);
    80204f28:	dbc40613          	addi	a2,s0,-580
    80204f2c:	85ce                	mv	a1,s3
    80204f2e:	854a                	mv	a0,s2
    80204f30:	00002097          	auipc	ra,0x2
    80204f34:	902080e7          	jalr	-1790(ra) # 80206832 <dirlookup>
    80204f38:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80204f3a:	cd4d                	beqz	a0,80204ff4 <sys_rename+0x17c>
    eunlock(pdst);
    80204f3c:	854a                	mv	a0,s2
    80204f3e:	00001097          	auipc	ra,0x1
    80204f42:	548080e7          	jalr	1352(ra) # 80206486 <eunlock>
    if (src == dst) {
    80204f46:	01448963          	beq	s1,s4,80204f58 <sys_rename+0xe0>
      goto fail;
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80204f4a:	1004c783          	lbu	a5,256(s1)
    80204f4e:	100a4703          	lbu	a4,256(s4)
    80204f52:	8ff9                	and	a5,a5,a4
    80204f54:	8bc1                	andi	a5,a5,16
    80204f56:	ebb9                	bnez	a5,80204fac <sys_rename+0x134>

  return 0;

fail:
  if (srclock)
    eunlock(src);
    80204f58:	8526                	mv	a0,s1
    80204f5a:	00001097          	auipc	ra,0x1
    80204f5e:	52c080e7          	jalr	1324(ra) # 80206486 <eunlock>
  if (dst)
    eput(dst);
    80204f62:	8552                	mv	a0,s4
    80204f64:	00001097          	auipc	ra,0x1
    80204f68:	570080e7          	jalr	1392(ra) # 802064d4 <eput>
    80204f6c:	39813983          	ld	s3,920(sp)
    80204f70:	39013a03          	ld	s4,912(sp)
  if (pdst)
    80204f74:	00090763          	beqz	s2,80204f82 <sys_rename+0x10a>
    eput(pdst);
    80204f78:	854a                	mv	a0,s2
    80204f7a:	00001097          	auipc	ra,0x1
    80204f7e:	55a080e7          	jalr	1370(ra) # 802064d4 <eput>
  if (src)
    eput(src);
  return -1;
    80204f82:	57fd                	li	a5,-1
  if (src)
    80204f84:	14048563          	beqz	s1,802050ce <sys_rename+0x256>
    eput(src);
    80204f88:	8526                	mv	a0,s1
    80204f8a:	00001097          	auipc	ra,0x1
    80204f8e:	54a080e7          	jalr	1354(ra) # 802064d4 <eput>
  return -1;
    80204f92:	57fd                	li	a5,-1
    80204f94:	3a813483          	ld	s1,936(sp)
    80204f98:	3a013903          	ld	s2,928(sp)
}
    80204f9c:	853e                	mv	a0,a5
    80204f9e:	3b813083          	ld	ra,952(sp)
    80204fa2:	3b013403          	ld	s0,944(sp)
    80204fa6:	3c010113          	addi	sp,sp,960
    80204faa:	8082                	ret
      elock(dst);
    80204fac:	8552                	mv	a0,s4
    80204fae:	00001097          	auipc	ra,0x1
    80204fb2:	4a2080e7          	jalr	1186(ra) # 80206450 <elock>
  ep.valid = 0;
    80204fb6:	d6041323          	sh	zero,-666(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204fba:	c4c40693          	addi	a3,s0,-948
    80204fbe:	04000613          	li	a2,64
    80204fc2:	c5040593          	addi	a1,s0,-944
    80204fc6:	8552                	mv	a0,s4
    80204fc8:	00001097          	auipc	ra,0x1
    80204fcc:	690080e7          	jalr	1680(ra) # 80206658 <enext>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80204fd0:	57fd                	li	a5,-1
    80204fd2:	0ef51063          	bne	a0,a5,802050b2 <sys_rename+0x23a>
      elock(pdst);
    80204fd6:	854a                	mv	a0,s2
    80204fd8:	00001097          	auipc	ra,0x1
    80204fdc:	478080e7          	jalr	1144(ra) # 80206450 <elock>
    eremove(dst);
    80204fe0:	8552                	mv	a0,s4
    80204fe2:	00001097          	auipc	ra,0x1
    80204fe6:	33a080e7          	jalr	826(ra) # 8020631c <eremove>
    eunlock(dst);
    80204fea:	8552                	mv	a0,s4
    80204fec:	00001097          	auipc	ra,0x1
    80204ff0:	49a080e7          	jalr	1178(ra) # 80206486 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80204ff4:	0ff00613          	li	a2,255
    80204ff8:	85ce                	mv	a1,s3
    80204ffa:	8526                	mv	a0,s1
    80204ffc:	ffffb097          	auipc	ra,0xffffb
    80205000:	7ea080e7          	jalr	2026(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    80205004:	dbc42603          	lw	a2,-580(s0)
    80205008:	85a6                	mv	a1,s1
    8020500a:	854a                	mv	a0,s2
    8020500c:	00001097          	auipc	ra,0x1
    80205010:	e0c080e7          	jalr	-500(ra) # 80205e18 <emake>
  if (src->parent != pdst) {
    80205014:	1204b783          	ld	a5,288(s1)
    80205018:	01278d63          	beq	a5,s2,80205032 <sys_rename+0x1ba>
    eunlock(pdst);
    8020501c:	854a                	mv	a0,s2
    8020501e:	00001097          	auipc	ra,0x1
    80205022:	468080e7          	jalr	1128(ra) # 80206486 <eunlock>
    elock(src->parent);
    80205026:	1204b503          	ld	a0,288(s1)
    8020502a:	00001097          	auipc	ra,0x1
    8020502e:	426080e7          	jalr	1062(ra) # 80206450 <elock>
  eremove(src);
    80205032:	8526                	mv	a0,s1
    80205034:	00001097          	auipc	ra,0x1
    80205038:	2e8080e7          	jalr	744(ra) # 8020631c <eremove>
  eunlock(src->parent);
    8020503c:	1204b503          	ld	a0,288(s1)
    80205040:	00001097          	auipc	ra,0x1
    80205044:	446080e7          	jalr	1094(ra) # 80206486 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205048:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    8020504c:	854a                	mv	a0,s2
    8020504e:	00001097          	auipc	ra,0x1
    80205052:	1a4080e7          	jalr	420(ra) # 802061f2 <edup>
    80205056:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    8020505a:	dbc42783          	lw	a5,-580(s0)
    8020505e:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205062:	4785                	li	a5,1
    80205064:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205068:	8526                	mv	a0,s1
    8020506a:	00001097          	auipc	ra,0x1
    8020506e:	41c080e7          	jalr	1052(ra) # 80206486 <eunlock>
  eput(psrc);
    80205072:	854e                	mv	a0,s3
    80205074:	00001097          	auipc	ra,0x1
    80205078:	460080e7          	jalr	1120(ra) # 802064d4 <eput>
  if (dst) {
    8020507c:	000a0763          	beqz	s4,8020508a <sys_rename+0x212>
    eput(dst);
    80205080:	8552                	mv	a0,s4
    80205082:	00001097          	auipc	ra,0x1
    80205086:	452080e7          	jalr	1106(ra) # 802064d4 <eput>
  eput(pdst);
    8020508a:	854a                	mv	a0,s2
    8020508c:	00001097          	auipc	ra,0x1
    80205090:	448080e7          	jalr	1096(ra) # 802064d4 <eput>
  eput(src);
    80205094:	8526                	mv	a0,s1
    80205096:	00001097          	auipc	ra,0x1
    8020509a:	43e080e7          	jalr	1086(ra) # 802064d4 <eput>
  return 0;
    8020509e:	4781                	li	a5,0
    802050a0:	3a813483          	ld	s1,936(sp)
    802050a4:	3a013903          	ld	s2,928(sp)
    802050a8:	39813983          	ld	s3,920(sp)
    802050ac:	39013a03          	ld	s4,912(sp)
    802050b0:	b5f5                	j	80204f9c <sys_rename+0x124>
        eunlock(dst);
    802050b2:	8552                	mv	a0,s4
    802050b4:	00001097          	auipc	ra,0x1
    802050b8:	3d2080e7          	jalr	978(ra) # 80206486 <eunlock>
        goto fail;
    802050bc:	bd71                	j	80204f58 <sys_rename+0xe0>
    802050be:	39813983          	ld	s3,920(sp)
    802050c2:	bd4d                	j	80204f74 <sys_rename+0xfc>
    802050c4:	39813983          	ld	s3,920(sp)
    802050c8:	b575                	j	80204f74 <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    802050ca:	892a                	mv	s2,a0
  if (dst)
    802050cc:	b565                	j	80204f74 <sys_rename+0xfc>
    802050ce:	3a813483          	ld	s1,936(sp)
    802050d2:	3a013903          	ld	s2,928(sp)
    802050d6:	b5d9                	j	80204f9c <sys_rename+0x124>

00000000802050d8 <sys_shutdown>:

uint64 sys_shutdown() {
    802050d8:	1141                	addi	sp,sp,-16
    802050da:	e422                	sd	s0,8(sp)
    802050dc:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    802050de:	4501                	li	a0,0
    802050e0:	4581                	li	a1,0
    802050e2:	4601                	li	a2,0
    802050e4:	4681                	li	a3,0
    802050e6:	48a1                	li	a7,8
    802050e8:	00000073          	ecall
    sbi_shutdown();
    return 0;
    802050ec:	4501                	li	a0,0
    802050ee:	6422                	ld	s0,8(sp)
    802050f0:	0141                	addi	sp,sp,16
    802050f2:	8082                	ret
	...

0000000080205100 <kernelvec>:
    80205100:	7111                	addi	sp,sp,-256
    80205102:	e006                	sd	ra,0(sp)
    80205104:	e40a                	sd	sp,8(sp)
    80205106:	e80e                	sd	gp,16(sp)
    80205108:	ec12                	sd	tp,24(sp)
    8020510a:	f016                	sd	t0,32(sp)
    8020510c:	f41a                	sd	t1,40(sp)
    8020510e:	f81e                	sd	t2,48(sp)
    80205110:	fc22                	sd	s0,56(sp)
    80205112:	e0a6                	sd	s1,64(sp)
    80205114:	e4aa                	sd	a0,72(sp)
    80205116:	e8ae                	sd	a1,80(sp)
    80205118:	ecb2                	sd	a2,88(sp)
    8020511a:	f0b6                	sd	a3,96(sp)
    8020511c:	f4ba                	sd	a4,104(sp)
    8020511e:	f8be                	sd	a5,112(sp)
    80205120:	fcc2                	sd	a6,120(sp)
    80205122:	e146                	sd	a7,128(sp)
    80205124:	e54a                	sd	s2,136(sp)
    80205126:	e94e                	sd	s3,144(sp)
    80205128:	ed52                	sd	s4,152(sp)
    8020512a:	f156                	sd	s5,160(sp)
    8020512c:	f55a                	sd	s6,168(sp)
    8020512e:	f95e                	sd	s7,176(sp)
    80205130:	fd62                	sd	s8,184(sp)
    80205132:	e1e6                	sd	s9,192(sp)
    80205134:	e5ea                	sd	s10,200(sp)
    80205136:	e9ee                	sd	s11,208(sp)
    80205138:	edf2                	sd	t3,216(sp)
    8020513a:	f1f6                	sd	t4,224(sp)
    8020513c:	f5fa                	sd	t5,232(sp)
    8020513e:	f9fe                	sd	t6,240(sp)
    80205140:	85ffd0ef          	jal	8020299e <kerneltrap>
    80205144:	6082                	ld	ra,0(sp)
    80205146:	6122                	ld	sp,8(sp)
    80205148:	61c2                	ld	gp,16(sp)
    8020514a:	7282                	ld	t0,32(sp)
    8020514c:	7322                	ld	t1,40(sp)
    8020514e:	73c2                	ld	t2,48(sp)
    80205150:	7462                	ld	s0,56(sp)
    80205152:	6486                	ld	s1,64(sp)
    80205154:	6526                	ld	a0,72(sp)
    80205156:	65c6                	ld	a1,80(sp)
    80205158:	6666                	ld	a2,88(sp)
    8020515a:	7686                	ld	a3,96(sp)
    8020515c:	7726                	ld	a4,104(sp)
    8020515e:	77c6                	ld	a5,112(sp)
    80205160:	7866                	ld	a6,120(sp)
    80205162:	688a                	ld	a7,128(sp)
    80205164:	692a                	ld	s2,136(sp)
    80205166:	69ca                	ld	s3,144(sp)
    80205168:	6a6a                	ld	s4,152(sp)
    8020516a:	7a8a                	ld	s5,160(sp)
    8020516c:	7b2a                	ld	s6,168(sp)
    8020516e:	7bca                	ld	s7,176(sp)
    80205170:	7c6a                	ld	s8,184(sp)
    80205172:	6c8e                	ld	s9,192(sp)
    80205174:	6d2e                	ld	s10,200(sp)
    80205176:	6dce                	ld	s11,208(sp)
    80205178:	6e6e                	ld	t3,216(sp)
    8020517a:	7e8e                	ld	t4,224(sp)
    8020517c:	7f2e                	ld	t5,232(sp)
    8020517e:	7fce                	ld	t6,240(sp)
    80205180:	6111                	addi	sp,sp,256
    80205182:	10200073          	sret
	...

000000008020518e <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    8020518e:	1141                	addi	sp,sp,-16
    80205190:	e406                	sd	ra,8(sp)
    80205192:	e022                	sd	s0,0(sp)
    80205194:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    80205196:	00005597          	auipc	a1,0x5
    8020519a:	9c258593          	addi	a1,a1,-1598 # 80209b58 <etext+0xb58>
    8020519e:	0001c517          	auipc	a0,0x1c
    802051a2:	26a50513          	addi	a0,a0,618 # 80221408 <tickslock>
    802051a6:	ffffb097          	auipc	ra,0xffffb
    802051aa:	504080e7          	jalr	1284(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    802051ae:	60a2                	ld	ra,8(sp)
    802051b0:	6402                	ld	s0,0(sp)
    802051b2:	0141                	addi	sp,sp,16
    802051b4:	8082                	ret

00000000802051b6 <set_next_timeout>:

void
set_next_timeout() {
    802051b6:	1141                	addi	sp,sp,-16
    802051b8:	e422                	sd	s0,8(sp)
    802051ba:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    802051bc:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    802051c0:	001dc7b7          	lui	a5,0x1dc
    802051c4:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    802051c8:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    802051ca:	4581                	li	a1,0
    802051cc:	4601                	li	a2,0
    802051ce:	4681                	li	a3,0
    802051d0:	4881                	li	a7,0
    802051d2:	00000073          	ecall
}
    802051d6:	6422                	ld	s0,8(sp)
    802051d8:	0141                	addi	sp,sp,16
    802051da:	8082                	ret

00000000802051dc <timer_tick>:

void timer_tick() {
    802051dc:	1101                	addi	sp,sp,-32
    802051de:	ec06                	sd	ra,24(sp)
    802051e0:	e822                	sd	s0,16(sp)
    802051e2:	e426                	sd	s1,8(sp)
    802051e4:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    802051e6:	0001c497          	auipc	s1,0x1c
    802051ea:	22248493          	addi	s1,s1,546 # 80221408 <tickslock>
    802051ee:	8526                	mv	a0,s1
    802051f0:	ffffb097          	auipc	ra,0xffffb
    802051f4:	4fe080e7          	jalr	1278(ra) # 802006ee <acquire>
    ticks++;
    802051f8:	4c9c                	lw	a5,24(s1)
    802051fa:	2785                	addiw	a5,a5,1
    802051fc:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    802051fe:	0001c517          	auipc	a0,0x1c
    80205202:	22250513          	addi	a0,a0,546 # 80221420 <ticks>
    80205206:	ffffd097          	auipc	ra,0xffffd
    8020520a:	288080e7          	jalr	648(ra) # 8020248e <wakeup>
    release(&tickslock);
    8020520e:	8526                	mv	a0,s1
    80205210:	ffffb097          	auipc	ra,0xffffb
    80205214:	532080e7          	jalr	1330(ra) # 80200742 <release>
    set_next_timeout();
    80205218:	00000097          	auipc	ra,0x0
    8020521c:	f9e080e7          	jalr	-98(ra) # 802051b6 <set_next_timeout>
}
    80205220:	60e2                	ld	ra,24(sp)
    80205222:	6442                	ld	s0,16(sp)
    80205224:	64a2                	ld	s1,8(sp)
    80205226:	6105                	addi	sp,sp,32
    80205228:	8082                	ret

000000008020522a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020522a:	1141                	addi	sp,sp,-16
    8020522c:	e406                	sd	ra,8(sp)
    8020522e:	e022                	sd	s0,0(sp)
    80205230:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80205232:	00002097          	auipc	ra,0x2
    80205236:	fb4080e7          	jalr	-76(ra) # 802071e6 <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020523a:	60a2                	ld	ra,8(sp)
    8020523c:	6402                	ld	s0,0(sp)
    8020523e:	0141                	addi	sp,sp,16
    80205240:	8082                	ret

0000000080205242 <disk_read>:

void disk_read(struct buf *b)
{
    80205242:	1141                	addi	sp,sp,-16
    80205244:	e406                	sd	ra,8(sp)
    80205246:	e022                	sd	s0,0(sp)
    80205248:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020524a:	4581                	li	a1,0
    8020524c:	00002097          	auipc	ra,0x2
    80205250:	128080e7          	jalr	296(ra) # 80207374 <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    80205254:	60a2                	ld	ra,8(sp)
    80205256:	6402                	ld	s0,0(sp)
    80205258:	0141                	addi	sp,sp,16
    8020525a:	8082                	ret

000000008020525c <disk_write>:

void disk_write(struct buf *b)
{
    8020525c:	1141                	addi	sp,sp,-16
    8020525e:	e406                	sd	ra,8(sp)
    80205260:	e022                	sd	s0,0(sp)
    80205262:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    80205264:	4585                	li	a1,1
    80205266:	00002097          	auipc	ra,0x2
    8020526a:	10e080e7          	jalr	270(ra) # 80207374 <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    8020526e:	60a2                	ld	ra,8(sp)
    80205270:	6402                	ld	s0,0(sp)
    80205272:	0141                	addi	sp,sp,16
    80205274:	8082                	ret

0000000080205276 <disk_intr>:

void disk_intr(void)
{
    80205276:	1141                	addi	sp,sp,-16
    80205278:	e406                	sd	ra,8(sp)
    8020527a:	e022                	sd	s0,0(sp)
    8020527c:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    8020527e:	00002097          	auipc	ra,0x2
    80205282:	380080e7          	jalr	896(ra) # 802075fe <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    80205286:	60a2                	ld	ra,8(sp)
    80205288:	6402                	ld	s0,0(sp)
    8020528a:	0141                	addi	sp,sp,16
    8020528c:	8082                	ret

000000008020528e <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    8020528e:	1101                	addi	sp,sp,-32
    80205290:	ec06                	sd	ra,24(sp)
    80205292:	e822                	sd	s0,16(sp)
    80205294:	e426                	sd	s1,8(sp)
    80205296:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    80205298:	100007b7          	lui	a5,0x10000
    8020529c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    8020529e:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    802052a0:	00a7ea63          	bltu	a5,a0,802052b4 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802052a4:	0001c797          	auipc	a5,0x1c
    802052a8:	18c7a783          	lw	a5,396(a5) # 80221430 <fat+0x8>
    802052ac:	2785                	addiw	a5,a5,1
        return 0;
    802052ae:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802052b0:	00a7f863          	bgeu	a5,a0,802052c0 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    802052b4:	8526                	mv	a0,s1
    802052b6:	60e2                	ld	ra,24(sp)
    802052b8:	6442                	ld	s0,16(sp)
    802052ba:	64a2                	ld	s1,8(sp)
    802052bc:	6105                	addi	sp,sp,32
    802052be:	8082                	ret
    802052c0:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802052c2:	0025149b          	slliw	s1,a0,0x2
    802052c6:	0001c917          	auipc	s2,0x1c
    802052ca:	16290913          	addi	s2,s2,354 # 80221428 <fat>
    802052ce:	01095783          	lhu	a5,16(s2)
    802052d2:	02f4d7bb          	divuw	a5,s1,a5
    802052d6:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    802052da:	9dbd                	addw	a1,a1,a5
    802052dc:	4501                	li	a0,0
    802052de:	ffffe097          	auipc	ra,0xffffe
    802052e2:	1d6080e7          	jalr	470(ra) # 802034b4 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802052e6:	01095783          	lhu	a5,16(s2)
    802052ea:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    802052ee:	1482                	slli	s1,s1,0x20
    802052f0:	9081                	srli	s1,s1,0x20
    802052f2:	009507b3          	add	a5,a0,s1
    802052f6:	4fa4                	lw	s1,88(a5)
    brelse(b);
    802052f8:	ffffe097          	auipc	ra,0xffffe
    802052fc:	2e8080e7          	jalr	744(ra) # 802035e0 <brelse>
    return next_clus;
    80205300:	6902                	ld	s2,0(sp)
    80205302:	bf4d                	j	802052b4 <read_fat+0x26>

0000000080205304 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80205304:	711d                	addi	sp,sp,-96
    80205306:	ec86                	sd	ra,88(sp)
    80205308:	e8a2                	sd	s0,80(sp)
    8020530a:	e4a6                	sd	s1,72(sp)
    8020530c:	e0ca                	sd	s2,64(sp)
    8020530e:	fc4e                	sd	s3,56(sp)
    80205310:	f852                	sd	s4,48(sp)
    80205312:	f456                	sd	s5,40(sp)
    80205314:	f05a                	sd	s6,32(sp)
    80205316:	ec5e                	sd	s7,24(sp)
    80205318:	e862                	sd	s8,16(sp)
    8020531a:	e466                	sd	s9,8(sp)
    8020531c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020531e:	0001c797          	auipc	a5,0x1c
    80205322:	10a78793          	addi	a5,a5,266 # 80221428 <fat>
    80205326:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020532a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020532e:	539c                	lw	a5,32(a5)
    80205330:	10078263          	beqz	a5,80205434 <alloc_clus+0x130>
    80205334:	0029591b          	srliw	s2,s2,0x2
    80205338:	0009099b          	sext.w	s3,s2
    8020533c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020533e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80205342:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205344:	0001cc97          	auipc	s9,0x1c
    80205348:	0e4c8c93          	addi	s9,s9,228 # 80221428 <fat>
    8020534c:	a0c9                	j	8020540e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020534e:	10000737          	lui	a4,0x10000
    80205352:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    80205354:	c398                	sw	a4,0(a5)
                bwrite(b);
    80205356:	8552                	mv	a0,s4
    80205358:	ffffe097          	auipc	ra,0xffffe
    8020535c:	24c080e7          	jalr	588(ra) # 802035a4 <bwrite>
                brelse(b);
    80205360:	8552                	mv	a0,s4
    80205362:	ffffe097          	auipc	ra,0xffffe
    80205366:	27e080e7          	jalr	638(ra) # 802035e0 <brelse>
                uint32 clus = i * ent_per_sec + j;
    8020536a:	0369093b          	mulw	s2,s2,s6
    8020536e:	0099093b          	addw	s2,s2,s1
    80205372:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    80205376:	0001c717          	auipc	a4,0x1c
    8020537a:	0b270713          	addi	a4,a4,178 # 80221428 <fat>
    8020537e:	01274783          	lbu	a5,18(a4)
    80205382:	ffe9099b          	addiw	s3,s2,-2
    80205386:	02f989bb          	mulw	s3,s3,a5
    8020538a:	4318                	lw	a4,0(a4)
    8020538c:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80205390:	c7b1                	beqz	a5,802053dc <alloc_clus+0xd8>
    80205392:	4901                	li	s2,0
    80205394:	0001ca17          	auipc	s4,0x1c
    80205398:	094a0a13          	addi	s4,s4,148 # 80221428 <fat>
        b = bread(0, sec++);
    8020539c:	013905bb          	addw	a1,s2,s3
    802053a0:	4501                	li	a0,0
    802053a2:	ffffe097          	auipc	ra,0xffffe
    802053a6:	112080e7          	jalr	274(ra) # 802034b4 <bread>
    802053aa:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    802053ac:	20000613          	li	a2,512
    802053b0:	4581                	li	a1,0
    802053b2:	05850513          	addi	a0,a0,88
    802053b6:	ffffb097          	auipc	ra,0xffffb
    802053ba:	3d4080e7          	jalr	980(ra) # 8020078a <memset>
        bwrite(b);
    802053be:	8526                	mv	a0,s1
    802053c0:	ffffe097          	auipc	ra,0xffffe
    802053c4:	1e4080e7          	jalr	484(ra) # 802035a4 <bwrite>
        brelse(b);
    802053c8:	8526                	mv	a0,s1
    802053ca:	ffffe097          	auipc	ra,0xffffe
    802053ce:	216080e7          	jalr	534(ra) # 802035e0 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802053d2:	2905                	addiw	s2,s2,1
    802053d4:	012a4783          	lbu	a5,18(s4)
    802053d8:	fcf942e3          	blt	s2,a5,8020539c <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    802053dc:	8556                	mv	a0,s5
    802053de:	60e6                	ld	ra,88(sp)
    802053e0:	6446                	ld	s0,80(sp)
    802053e2:	64a6                	ld	s1,72(sp)
    802053e4:	6906                	ld	s2,64(sp)
    802053e6:	79e2                	ld	s3,56(sp)
    802053e8:	7a42                	ld	s4,48(sp)
    802053ea:	7aa2                	ld	s5,40(sp)
    802053ec:	7b02                	ld	s6,32(sp)
    802053ee:	6be2                	ld	s7,24(sp)
    802053f0:	6c42                	ld	s8,16(sp)
    802053f2:	6ca2                	ld	s9,8(sp)
    802053f4:	6125                	addi	sp,sp,96
    802053f6:	8082                	ret
        brelse(b);
    802053f8:	8552                	mv	a0,s4
    802053fa:	ffffe097          	auipc	ra,0xffffe
    802053fe:	1e6080e7          	jalr	486(ra) # 802035e0 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80205402:	2b05                	addiw	s6,s6,1
    80205404:	2b85                	addiw	s7,s7,1
    80205406:	020ca783          	lw	a5,32(s9)
    8020540a:	02fb7563          	bgeu	s6,a5,80205434 <alloc_clus+0x130>
        b = bread(dev, sec);
    8020540e:	85de                	mv	a1,s7
    80205410:	8556                	mv	a0,s5
    80205412:	ffffe097          	auipc	ra,0xffffe
    80205416:	0a2080e7          	jalr	162(ra) # 802034b4 <bread>
    8020541a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020541c:	fc098ee3          	beqz	s3,802053f8 <alloc_clus+0xf4>
    80205420:	05850793          	addi	a5,a0,88
    80205424:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80205426:	4398                	lw	a4,0(a5)
    80205428:	d31d                	beqz	a4,8020534e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020542a:	2485                	addiw	s1,s1,1
    8020542c:	0791                	addi	a5,a5,4
    8020542e:	fe999ce3          	bne	s3,s1,80205426 <alloc_clus+0x122>
    80205432:	b7d9                	j	802053f8 <alloc_clus+0xf4>
    panic("no clusters");
    80205434:	00004517          	auipc	a0,0x4
    80205438:	72c50513          	addi	a0,a0,1836 # 80209b60 <etext+0xb60>
    8020543c:	ffffb097          	auipc	ra,0xffffb
    80205440:	d08080e7          	jalr	-760(ra) # 80200144 <panic>

0000000080205444 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80205444:	0001c797          	auipc	a5,0x1c
    80205448:	fec7a783          	lw	a5,-20(a5) # 80221430 <fat+0x8>
    8020544c:	2785                	addiw	a5,a5,1
    8020544e:	06a7e963          	bltu	a5,a0,802054c0 <write_fat+0x7c>
{
    80205452:	7179                	addi	sp,sp,-48
    80205454:	f406                	sd	ra,40(sp)
    80205456:	f022                	sd	s0,32(sp)
    80205458:	ec26                	sd	s1,24(sp)
    8020545a:	e84a                	sd	s2,16(sp)
    8020545c:	e44e                	sd	s3,8(sp)
    8020545e:	e052                	sd	s4,0(sp)
    80205460:	1800                	addi	s0,sp,48
    80205462:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80205464:	0025149b          	slliw	s1,a0,0x2
    80205468:	0001ca17          	auipc	s4,0x1c
    8020546c:	fc0a0a13          	addi	s4,s4,-64 # 80221428 <fat>
    80205470:	010a5783          	lhu	a5,16(s4)
    80205474:	02f4d7bb          	divuw	a5,s1,a5
    80205478:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    8020547c:	9dbd                	addw	a1,a1,a5
    8020547e:	4501                	li	a0,0
    80205480:	ffffe097          	auipc	ra,0xffffe
    80205484:	034080e7          	jalr	52(ra) # 802034b4 <bread>
    80205488:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    8020548a:	010a5783          	lhu	a5,16(s4)
    8020548e:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    80205492:	1482                	slli	s1,s1,0x20
    80205494:	9081                	srli	s1,s1,0x20
    80205496:	94aa                	add	s1,s1,a0
    80205498:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    8020549c:	ffffe097          	auipc	ra,0xffffe
    802054a0:	108080e7          	jalr	264(ra) # 802035a4 <bwrite>
    brelse(b);
    802054a4:	854a                	mv	a0,s2
    802054a6:	ffffe097          	auipc	ra,0xffffe
    802054aa:	13a080e7          	jalr	314(ra) # 802035e0 <brelse>
    return 0;
    802054ae:	4501                	li	a0,0
}
    802054b0:	70a2                	ld	ra,40(sp)
    802054b2:	7402                	ld	s0,32(sp)
    802054b4:	64e2                	ld	s1,24(sp)
    802054b6:	6942                	ld	s2,16(sp)
    802054b8:	69a2                	ld	s3,8(sp)
    802054ba:	6a02                	ld	s4,0(sp)
    802054bc:	6145                	addi	sp,sp,48
    802054be:	8082                	ret
        return -1;
    802054c0:	557d                	li	a0,-1
}
    802054c2:	8082                	ret

00000000802054c4 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    802054c4:	715d                	addi	sp,sp,-80
    802054c6:	e486                	sd	ra,72(sp)
    802054c8:	e0a2                	sd	s0,64(sp)
    802054ca:	fc26                	sd	s1,56(sp)
    802054cc:	f84a                	sd	s2,48(sp)
    802054ce:	f44e                	sd	s3,40(sp)
    802054d0:	f052                	sd	s4,32(sp)
    802054d2:	e45e                	sd	s7,8(sp)
    802054d4:	0880                	addi	s0,sp,80
    802054d6:	84aa                	mv	s1,a0
    802054d8:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    802054da:	0001cb97          	auipc	s7,0x1c
    802054de:	f5abab83          	lw	s7,-166(s7) # 80221434 <fat+0xc>
    802054e2:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    802054e6:	11052703          	lw	a4,272(a0)
    802054ea:	07377b63          	bgeu	a4,s3,80205560 <reloc_clus+0x9c>
    802054ee:	ec56                	sd	s5,24(sp)
    802054f0:	e85a                	sd	s6,16(sp)
    802054f2:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    802054f4:	10000ab7          	lui	s5,0x10000
    802054f8:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    802054fa:	a81d                	j	80205530 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    802054fc:	1144c503          	lbu	a0,276(s1)
    80205500:	00000097          	auipc	ra,0x0
    80205504:	e04080e7          	jalr	-508(ra) # 80205304 <alloc_clus>
    80205508:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    8020550c:	85ca                	mv	a1,s2
    8020550e:	10c4a503          	lw	a0,268(s1)
    80205512:	00000097          	auipc	ra,0x0
    80205516:	f32080e7          	jalr	-206(ra) # 80205444 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    8020551a:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    8020551e:	1104a783          	lw	a5,272(s1)
    80205522:	2785                	addiw	a5,a5,1
    80205524:	0007871b          	sext.w	a4,a5
    80205528:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    8020552c:	03377863          	bgeu	a4,s3,8020555c <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80205530:	10c4a503          	lw	a0,268(s1)
    80205534:	00000097          	auipc	ra,0x0
    80205538:	d5a080e7          	jalr	-678(ra) # 8020528e <read_fat>
    8020553c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80205540:	fd2adde3          	bge	s5,s2,8020551a <reloc_clus+0x56>
            if (alloc) {
    80205544:	fa0b1ce3          	bnez	s6,802054fc <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80205548:	1044a783          	lw	a5,260(s1)
    8020554c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    80205550:	1004a823          	sw	zero,272(s1)
                return -1;
    80205554:	557d                	li	a0,-1
    80205556:	6ae2                	ld	s5,24(sp)
    80205558:	6b42                	ld	s6,16(sp)
    8020555a:	a891                	j	802055ae <reloc_clus+0xea>
    8020555c:	6ae2                	ld	s5,24(sp)
    8020555e:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    80205560:	04e9f163          	bgeu	s3,a4,802055a2 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    80205564:	1044a783          	lw	a5,260(s1)
    80205568:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    8020556c:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    80205570:	037a6963          	bltu	s4,s7,802055a2 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    80205574:	10000937          	lui	s2,0x10000
    80205578:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    8020557a:	10c4a503          	lw	a0,268(s1)
    8020557e:	00000097          	auipc	ra,0x0
    80205582:	d10080e7          	jalr	-752(ra) # 8020528e <read_fat>
    80205586:	2501                	sext.w	a0,a0
    80205588:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    8020558c:	02a96a63          	bltu	s2,a0,802055c0 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    80205590:	1104a783          	lw	a5,272(s1)
    80205594:	2785                	addiw	a5,a5,1
    80205596:	0007871b          	sext.w	a4,a5
    8020559a:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    8020559e:	fd376ee3          	bltu	a4,s3,8020557a <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    802055a2:	0001c797          	auipc	a5,0x1c
    802055a6:	e927a783          	lw	a5,-366(a5) # 80221434 <fat+0xc>
    802055aa:	02fa753b          	remuw	a0,s4,a5
}
    802055ae:	60a6                	ld	ra,72(sp)
    802055b0:	6406                	ld	s0,64(sp)
    802055b2:	74e2                	ld	s1,56(sp)
    802055b4:	7942                	ld	s2,48(sp)
    802055b6:	79a2                	ld	s3,40(sp)
    802055b8:	7a02                	ld	s4,32(sp)
    802055ba:	6ba2                	ld	s7,8(sp)
    802055bc:	6161                	addi	sp,sp,80
    802055be:	8082                	ret
    802055c0:	ec56                	sd	s5,24(sp)
    802055c2:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    802055c4:	00004517          	auipc	a0,0x4
    802055c8:	5ac50513          	addi	a0,a0,1452 # 80209b70 <etext+0xb70>
    802055cc:	ffffb097          	auipc	ra,0xffffb
    802055d0:	b78080e7          	jalr	-1160(ra) # 80200144 <panic>

00000000802055d4 <rw_clus>:
{
    802055d4:	7119                	addi	sp,sp,-128
    802055d6:	fc86                	sd	ra,120(sp)
    802055d8:	f8a2                	sd	s0,112(sp)
    802055da:	e0da                	sd	s6,64(sp)
    802055dc:	f862                	sd	s8,48(sp)
    802055de:	0100                	addi	s0,sp,128
    802055e0:	f8c43423          	sd	a2,-120(s0)
    802055e4:	8b36                	mv	s6,a3
    802055e6:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    802055e8:	00f706bb          	addw	a3,a4,a5
    802055ec:	0001c797          	auipc	a5,0x1c
    802055f0:	e487a783          	lw	a5,-440(a5) # 80221434 <fat+0xc>
    802055f4:	04d7ea63          	bltu	a5,a3,80205648 <rw_clus+0x74>
    802055f8:	ecce                	sd	s3,88(sp)
    802055fa:	e8d2                	sd	s4,80(sp)
    802055fc:	e4d6                	sd	s5,72(sp)
    802055fe:	f466                	sd	s9,40(sp)
    80205600:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80205602:	0001c797          	auipc	a5,0x1c
    80205606:	e2678793          	addi	a5,a5,-474 # 80221428 <fat>
    8020560a:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    8020560e:	ffe5099b          	addiw	s3,a0,-2
    80205612:	0127c603          	lbu	a2,18(a5)
    80205616:	02c989bb          	mulw	s3,s3,a2
    8020561a:	439c                	lw	a5,0(a5)
    8020561c:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80205620:	02d757bb          	divuw	a5,a4,a3
    80205624:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80205628:	02d7773b          	remuw	a4,a4,a3
    8020562c:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80205630:	100c0763          	beqz	s8,8020573e <rw_clus+0x16a>
    80205634:	f4a6                	sd	s1,104(sp)
    80205636:	f0ca                	sd	s2,96(sp)
    80205638:	fc5e                	sd	s7,56(sp)
    8020563a:	f06a                	sd	s10,32(sp)
    8020563c:	ec6e                	sd	s11,24(sp)
    8020563e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80205640:	20000d93          	li	s11,512
        if (bad == -1) {
    80205644:	5d7d                	li	s10,-1
    80205646:	a89d                	j	802056bc <rw_clus+0xe8>
    80205648:	f4a6                	sd	s1,104(sp)
    8020564a:	f0ca                	sd	s2,96(sp)
    8020564c:	ecce                	sd	s3,88(sp)
    8020564e:	e8d2                	sd	s4,80(sp)
    80205650:	e4d6                	sd	s5,72(sp)
    80205652:	fc5e                	sd	s7,56(sp)
    80205654:	f466                	sd	s9,40(sp)
    80205656:	f06a                	sd	s10,32(sp)
    80205658:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    8020565a:	00004517          	auipc	a0,0x4
    8020565e:	52650513          	addi	a0,a0,1318 # 80209b80 <etext+0xb80>
    80205662:	ffffb097          	auipc	ra,0xffffb
    80205666:	ae2080e7          	jalr	-1310(ra) # 80200144 <panic>
                bwrite(bp);
    8020566a:	854a                	mv	a0,s2
    8020566c:	ffffe097          	auipc	ra,0xffffe
    80205670:	f38080e7          	jalr	-200(ra) # 802035a4 <bwrite>
        brelse(bp);
    80205674:	854a                	mv	a0,s2
    80205676:	ffffe097          	auipc	ra,0xffffe
    8020567a:	f6a080e7          	jalr	-150(ra) # 802035e0 <brelse>
        if (bad == -1) {
    8020567e:	a02d                	j	802056a8 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    80205680:	05890613          	addi	a2,s2,88
    80205684:	1682                	slli	a3,a3,0x20
    80205686:	9281                	srli	a3,a3,0x20
    80205688:	963a                	add	a2,a2,a4
    8020568a:	85da                	mv	a1,s6
    8020568c:	f8843503          	ld	a0,-120(s0)
    80205690:	ffffd097          	auipc	ra,0xffffd
    80205694:	ed8080e7          	jalr	-296(ra) # 80202568 <either_copyout>
    80205698:	8baa                	mv	s7,a0
        brelse(bp);
    8020569a:	854a                	mv	a0,s2
    8020569c:	ffffe097          	auipc	ra,0xffffe
    802056a0:	f44080e7          	jalr	-188(ra) # 802035e0 <brelse>
        if (bad == -1) {
    802056a4:	09ab8f63          	beq	s7,s10,80205742 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802056a8:	01448a3b          	addw	s4,s1,s4
    802056ac:	01548abb          	addw	s5,s1,s5
    802056b0:	1482                	slli	s1,s1,0x20
    802056b2:	9081                	srli	s1,s1,0x20
    802056b4:	9b26                	add	s6,s6,s1
    802056b6:	2985                	addiw	s3,s3,1
    802056b8:	078a7d63          	bgeu	s4,s8,80205732 <rw_clus+0x15e>
        bp = bread(0, sec);
    802056bc:	85ce                	mv	a1,s3
    802056be:	4501                	li	a0,0
    802056c0:	ffffe097          	auipc	ra,0xffffe
    802056c4:	df4080e7          	jalr	-524(ra) # 802034b4 <bread>
    802056c8:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    802056ca:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    802056ce:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    802056d2:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    802056d6:	86be                	mv	a3,a5
    802056d8:	2781                	sext.w	a5,a5
    802056da:	0006059b          	sext.w	a1,a2
    802056de:	00f5f363          	bgeu	a1,a5,802056e4 <rw_clus+0x110>
    802056e2:	86b2                	mv	a3,a2
    802056e4:	0006849b          	sext.w	s1,a3
        if (write) {
    802056e8:	f80c8ce3          	beqz	s9,80205680 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    802056ec:	05890513          	addi	a0,s2,88
    802056f0:	1682                	slli	a3,a3,0x20
    802056f2:	9281                	srli	a3,a3,0x20
    802056f4:	865a                	mv	a2,s6
    802056f6:	f8843583          	ld	a1,-120(s0)
    802056fa:	953a                	add	a0,a0,a4
    802056fc:	ffffd097          	auipc	ra,0xffffd
    80205700:	ea2080e7          	jalr	-350(ra) # 8020259e <either_copyin>
    80205704:	f7a513e3          	bne	a0,s10,8020566a <rw_clus+0x96>
        brelse(bp);
    80205708:	854a                	mv	a0,s2
    8020570a:	ffffe097          	auipc	ra,0xffffe
    8020570e:	ed6080e7          	jalr	-298(ra) # 802035e0 <brelse>
    80205712:	74a6                	ld	s1,104(sp)
    80205714:	7906                	ld	s2,96(sp)
    80205716:	7be2                	ld	s7,56(sp)
    80205718:	7d02                	ld	s10,32(sp)
    8020571a:	6de2                	ld	s11,24(sp)
}
    8020571c:	8552                	mv	a0,s4
    8020571e:	69e6                	ld	s3,88(sp)
    80205720:	6a46                	ld	s4,80(sp)
    80205722:	6aa6                	ld	s5,72(sp)
    80205724:	7ca2                	ld	s9,40(sp)
    80205726:	70e6                	ld	ra,120(sp)
    80205728:	7446                	ld	s0,112(sp)
    8020572a:	6b06                	ld	s6,64(sp)
    8020572c:	7c42                	ld	s8,48(sp)
    8020572e:	6109                	addi	sp,sp,128
    80205730:	8082                	ret
    80205732:	74a6                	ld	s1,104(sp)
    80205734:	7906                	ld	s2,96(sp)
    80205736:	7be2                	ld	s7,56(sp)
    80205738:	7d02                	ld	s10,32(sp)
    8020573a:	6de2                	ld	s11,24(sp)
    8020573c:	b7c5                	j	8020571c <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    8020573e:	8a62                	mv	s4,s8
    80205740:	bff1                	j	8020571c <rw_clus+0x148>
    80205742:	74a6                	ld	s1,104(sp)
    80205744:	7906                	ld	s2,96(sp)
    80205746:	7be2                	ld	s7,56(sp)
    80205748:	7d02                	ld	s10,32(sp)
    8020574a:	6de2                	ld	s11,24(sp)
    8020574c:	bfc1                	j	8020571c <rw_clus+0x148>

000000008020574e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    8020574e:	7139                	addi	sp,sp,-64
    80205750:	fc06                	sd	ra,56(sp)
    80205752:	f822                	sd	s0,48(sp)
    80205754:	f426                	sd	s1,40(sp)
    80205756:	e852                	sd	s4,16(sp)
    80205758:	e456                	sd	s5,8(sp)
    8020575a:	0080                	addi	s0,sp,64
    8020575c:	8a2a                	mv	s4,a0
    8020575e:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80205760:	0001c517          	auipc	a0,0x1c
    80205764:	e5850513          	addi	a0,a0,-424 # 802215b8 <ecache>
    80205768:	ffffb097          	auipc	ra,0xffffb
    8020576c:	f86080e7          	jalr	-122(ra) # 802006ee <acquire>
    if (name) {
    80205770:	080a8163          	beqz	s5,802057f2 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80205774:	0001c497          	auipc	s1,0x1c
    80205778:	e044b483          	ld	s1,-508(s1) # 80221578 <root+0x128>
    8020577c:	0001c797          	auipc	a5,0x1c
    80205780:	cd478793          	addi	a5,a5,-812 # 80221450 <root>
    80205784:	06f48763          	beq	s1,a5,802057f2 <eget+0xa4>
    80205788:	f04a                	sd	s2,32(sp)
    8020578a:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    8020578c:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    8020578e:	89be                	mv	s3,a5
    80205790:	a029                	j	8020579a <eget+0x4c>
    80205792:	1284b483          	ld	s1,296(s1)
    80205796:	05348c63          	beq	s1,s3,802057ee <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    8020579a:	11649783          	lh	a5,278(s1)
    8020579e:	ff279ae3          	bne	a5,s2,80205792 <eget+0x44>
    802057a2:	1204b783          	ld	a5,288(s1)
    802057a6:	ff4796e3          	bne	a5,s4,80205792 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    802057aa:	0ff00613          	li	a2,255
    802057ae:	85d6                	mv	a1,s5
    802057b0:	8526                	mv	a0,s1
    802057b2:	ffffb097          	auipc	ra,0xffffb
    802057b6:	0b0080e7          	jalr	176(ra) # 80200862 <strncmp>
    802057ba:	fd61                	bnez	a0,80205792 <eget+0x44>
                if (ep->ref++ == 0) {
    802057bc:	1184a783          	lw	a5,280(s1)
    802057c0:	0017871b          	addiw	a4,a5,1
    802057c4:	10e4ac23          	sw	a4,280(s1)
    802057c8:	eb81                	bnez	a5,802057d8 <eget+0x8a>
                    ep->parent->ref++;
    802057ca:	1204b703          	ld	a4,288(s1)
    802057ce:	11872783          	lw	a5,280(a4)
    802057d2:	2785                	addiw	a5,a5,1
    802057d4:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    802057d8:	0001c517          	auipc	a0,0x1c
    802057dc:	de050513          	addi	a0,a0,-544 # 802215b8 <ecache>
    802057e0:	ffffb097          	auipc	ra,0xffffb
    802057e4:	f62080e7          	jalr	-158(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    802057e8:	7902                	ld	s2,32(sp)
    802057ea:	69e2                	ld	s3,24(sp)
    802057ec:	a0a5                	j	80205854 <eget+0x106>
    802057ee:	7902                	ld	s2,32(sp)
    802057f0:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    802057f2:	0001c497          	auipc	s1,0x1c
    802057f6:	d8e4b483          	ld	s1,-626(s1) # 80221580 <root+0x130>
    802057fa:	0001c797          	auipc	a5,0x1c
    802057fe:	c5678793          	addi	a5,a5,-938 # 80221450 <root>
    80205802:	00f48a63          	beq	s1,a5,80205816 <eget+0xc8>
    80205806:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80205808:	1184a783          	lw	a5,280(s1)
    8020580c:	cf99                	beqz	a5,8020582a <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    8020580e:	1304b483          	ld	s1,304(s1)
    80205812:	fee49be3          	bne	s1,a4,80205808 <eget+0xba>
    80205816:	f04a                	sd	s2,32(sp)
    80205818:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    8020581a:	00004517          	auipc	a0,0x4
    8020581e:	37e50513          	addi	a0,a0,894 # 80209b98 <etext+0xb98>
    80205822:	ffffb097          	auipc	ra,0xffffb
    80205826:	922080e7          	jalr	-1758(ra) # 80200144 <panic>
            ep->ref = 1;
    8020582a:	4785                	li	a5,1
    8020582c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80205830:	114a4783          	lbu	a5,276(s4)
    80205834:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80205838:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    8020583c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80205840:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80205844:	0001c517          	auipc	a0,0x1c
    80205848:	d7450513          	addi	a0,a0,-652 # 802215b8 <ecache>
    8020584c:	ffffb097          	auipc	ra,0xffffb
    80205850:	ef6080e7          	jalr	-266(ra) # 80200742 <release>
    return 0;
}
    80205854:	8526                	mv	a0,s1
    80205856:	70e2                	ld	ra,56(sp)
    80205858:	7442                	ld	s0,48(sp)
    8020585a:	74a2                	ld	s1,40(sp)
    8020585c:	6a42                	ld	s4,16(sp)
    8020585e:	6aa2                	ld	s5,8(sp)
    80205860:	6121                	addi	sp,sp,64
    80205862:	8082                	ret

0000000080205864 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80205864:	7139                	addi	sp,sp,-64
    80205866:	fc06                	sd	ra,56(sp)
    80205868:	f822                	sd	s0,48(sp)
    8020586a:	f426                	sd	s1,40(sp)
    8020586c:	f04a                	sd	s2,32(sp)
    8020586e:	0080                	addi	s0,sp,64
    80205870:	84aa                	mv	s1,a0
    80205872:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80205874:	00b5c703          	lbu	a4,11(a1)
    80205878:	47bd                	li	a5,15
    8020587a:	08f70463          	beq	a4,a5,80205902 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    8020587e:	4635                	li	a2,13
    80205880:	4581                	li	a1,0
    80205882:	ffffb097          	auipc	ra,0xffffb
    80205886:	f08080e7          	jalr	-248(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020588a:	00094703          	lbu	a4,0(s2)
    8020588e:	02000793          	li	a5,32
    80205892:	0af70d63          	beq	a4,a5,8020594c <read_entry_name+0xe8>
    80205896:	4785                	li	a5,1
    80205898:	02000613          	li	a2,32
    8020589c:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    8020589e:	00f486b3          	add	a3,s1,a5
    802058a2:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    802058a6:	0007869b          	sext.w	a3,a5
    802058aa:	00f90733          	add	a4,s2,a5
    802058ae:	00074703          	lbu	a4,0(a4)
    802058b2:	00c70563          	beq	a4,a2,802058bc <read_entry_name+0x58>
    802058b6:	0785                	addi	a5,a5,1
    802058b8:	feb793e3          	bne	a5,a1,8020589e <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    802058bc:	00894703          	lbu	a4,8(s2)
    802058c0:	02000793          	li	a5,32
    802058c4:	00f70963          	beq	a4,a5,802058d6 <read_entry_name+0x72>
            buffer[i++] = '.';
    802058c8:	00d487b3          	add	a5,s1,a3
    802058cc:	02e00713          	li	a4,46
    802058d0:	00e78023          	sb	a4,0(a5)
    802058d4:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    802058d6:	00890793          	addi	a5,s2,8
    802058da:	94b6                	add	s1,s1,a3
    802058dc:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    802058de:	02000693          	li	a3,32
    802058e2:	0007c703          	lbu	a4,0(a5)
    802058e6:	00d70863          	beq	a4,a3,802058f6 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    802058ea:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    802058ee:	0785                	addi	a5,a5,1
    802058f0:	0485                	addi	s1,s1,1
    802058f2:	ff2798e3          	bne	a5,s2,802058e2 <read_entry_name+0x7e>
        }
    }
}
    802058f6:	70e2                	ld	ra,56(sp)
    802058f8:	7442                	ld	s0,48(sp)
    802058fa:	74a2                	ld	s1,40(sp)
    802058fc:	7902                	ld	s2,32(sp)
    802058fe:	6121                	addi	sp,sp,64
    80205900:	8082                	ret
    80205902:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80205904:	4629                	li	a2,10
    80205906:	0585                	addi	a1,a1,1
    80205908:	fc040993          	addi	s3,s0,-64
    8020590c:	854e                	mv	a0,s3
    8020590e:	ffffb097          	auipc	ra,0xffffb
    80205912:	ed8080e7          	jalr	-296(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80205916:	4615                	li	a2,5
    80205918:	85ce                	mv	a1,s3
    8020591a:	8526                	mv	a0,s1
    8020591c:	ffffb097          	auipc	ra,0xffffb
    80205920:	046080e7          	jalr	70(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80205924:	4619                	li	a2,6
    80205926:	00e90593          	addi	a1,s2,14
    8020592a:	00548513          	addi	a0,s1,5
    8020592e:	ffffb097          	auipc	ra,0xffffb
    80205932:	034080e7          	jalr	52(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80205936:	4609                	li	a2,2
    80205938:	01c90593          	addi	a1,s2,28
    8020593c:	00b48513          	addi	a0,s1,11
    80205940:	ffffb097          	auipc	ra,0xffffb
    80205944:	022080e7          	jalr	34(ra) # 80200962 <snstr>
    80205948:	69e2                	ld	s3,24(sp)
    8020594a:	b775                	j	802058f6 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    8020594c:	4681                	li	a3,0
    8020594e:	b7bd                	j	802058bc <read_entry_name+0x58>

0000000080205950 <fat32_init>:
{
    80205950:	7139                	addi	sp,sp,-64
    80205952:	fc06                	sd	ra,56(sp)
    80205954:	f822                	sd	s0,48(sp)
    80205956:	f426                	sd	s1,40(sp)
    80205958:	f04a                	sd	s2,32(sp)
    8020595a:	ec4e                	sd	s3,24(sp)
    8020595c:	e852                	sd	s4,16(sp)
    8020595e:	e456                	sd	s5,8(sp)
    80205960:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80205962:	4581                	li	a1,0
    80205964:	4501                	li	a0,0
    80205966:	ffffe097          	auipc	ra,0xffffe
    8020596a:	b4e080e7          	jalr	-1202(ra) # 802034b4 <bread>
    8020596e:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80205970:	4615                	li	a2,5
    80205972:	00004597          	auipc	a1,0x4
    80205976:	24658593          	addi	a1,a1,582 # 80209bb8 <etext+0xbb8>
    8020597a:	0aa50513          	addi	a0,a0,170
    8020597e:	ffffb097          	auipc	ra,0xffffb
    80205982:	ee4080e7          	jalr	-284(ra) # 80200862 <strncmp>
    80205986:	16051863          	bnez	a0,80205af6 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    8020598a:	0001c497          	auipc	s1,0x1c
    8020598e:	a9e48493          	addi	s1,s1,-1378 # 80221428 <fat>
    80205992:	4609                	li	a2,2
    80205994:	06390593          	addi	a1,s2,99
    80205998:	0001c517          	auipc	a0,0x1c
    8020599c:	aa050513          	addi	a0,a0,-1376 # 80221438 <fat+0x10>
    802059a0:	ffffb097          	auipc	ra,0xffffb
    802059a4:	e46080e7          	jalr	-442(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    802059a8:	06594683          	lbu	a3,101(s2)
    802059ac:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    802059b0:	06695603          	lhu	a2,102(s2)
    802059b4:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    802059b8:	06894703          	lbu	a4,104(s2)
    802059bc:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    802059c0:	07492783          	lw	a5,116(s2)
    802059c4:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    802059c6:	07892783          	lw	a5,120(s2)
    802059ca:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    802059cc:	07c92583          	lw	a1,124(s2)
    802059d0:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    802059d2:	08492503          	lw	a0,132(s2)
    802059d6:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    802059d8:	02b7073b          	mulw	a4,a4,a1
    802059dc:	9f31                	addw	a4,a4,a2
    802059de:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    802059e0:	9f99                	subw	a5,a5,a4
    802059e2:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    802059e4:	02d7d7bb          	divuw	a5,a5,a3
    802059e8:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    802059ea:	0104d783          	lhu	a5,16(s1)
    802059ee:	02d787bb          	mulw	a5,a5,a3
    802059f2:	c4dc                	sw	a5,12(s1)
    brelse(b);
    802059f4:	854a                	mv	a0,s2
    802059f6:	ffffe097          	auipc	ra,0xffffe
    802059fa:	bea080e7          	jalr	-1046(ra) # 802035e0 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    802059fe:	0104d703          	lhu	a4,16(s1)
    80205a02:	20000793          	li	a5,512
    80205a06:	10f71063          	bne	a4,a5,80205b06 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80205a0a:	00004597          	auipc	a1,0x4
    80205a0e:	1e658593          	addi	a1,a1,486 # 80209bf0 <etext+0xbf0>
    80205a12:	0001c517          	auipc	a0,0x1c
    80205a16:	ba650513          	addi	a0,a0,-1114 # 802215b8 <ecache>
    80205a1a:	ffffb097          	auipc	ra,0xffffb
    80205a1e:	c90080e7          	jalr	-880(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80205a22:	0001c497          	auipc	s1,0x1c
    80205a26:	a0648493          	addi	s1,s1,-1530 # 80221428 <fat>
    80205a2a:	0001c917          	auipc	s2,0x1c
    80205a2e:	a2690913          	addi	s2,s2,-1498 # 80221450 <root>
    80205a32:	16800613          	li	a2,360
    80205a36:	4581                	li	a1,0
    80205a38:	854a                	mv	a0,s2
    80205a3a:	ffffb097          	auipc	ra,0xffffb
    80205a3e:	d50080e7          	jalr	-688(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80205a42:	00004597          	auipc	a1,0x4
    80205a46:	1b658593          	addi	a1,a1,438 # 80209bf8 <etext+0xbf8>
    80205a4a:	0001c517          	auipc	a0,0x1c
    80205a4e:	b3e50513          	addi	a0,a0,-1218 # 80221588 <root+0x138>
    80205a52:	ffffe097          	auipc	ra,0xffffe
    80205a56:	ca2080e7          	jalr	-862(ra) # 802036f4 <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80205a5a:	47d1                	li	a5,20
    80205a5c:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80205a60:	50dc                	lw	a5,36(s1)
    80205a62:	12f4aa23          	sw	a5,308(s1)
    80205a66:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80205a6a:	4785                	li	a5,1
    80205a6c:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80205a70:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80205a74:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205a78:	0001c497          	auipc	s1,0x1c
    80205a7c:	b5848493          	addi	s1,s1,-1192 # 802215d0 <ecache+0x18>
        de->next = root.next;
    80205a80:	0001c917          	auipc	s2,0x1c
    80205a84:	9a890913          	addi	s2,s2,-1624 # 80221428 <fat>
        de->prev = &root;
    80205a88:	0001ca97          	auipc	s5,0x1c
    80205a8c:	9c8a8a93          	addi	s5,s5,-1592 # 80221450 <root>
        initsleeplock(&de->lock, "entry");
    80205a90:	00004a17          	auipc	s4,0x4
    80205a94:	168a0a13          	addi	s4,s4,360 # 80209bf8 <etext+0xbf8>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205a98:	00020997          	auipc	s3,0x20
    80205a9c:	18898993          	addi	s3,s3,392 # 80225c20 <cons>
        de->dev = 0;
    80205aa0:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80205aa4:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80205aa8:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80205aac:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80205ab0:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80205ab4:	15093783          	ld	a5,336(s2)
    80205ab8:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80205abc:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80205ac0:	85d2                	mv	a1,s4
    80205ac2:	13848513          	addi	a0,s1,312
    80205ac6:	ffffe097          	auipc	ra,0xffffe
    80205aca:	c2e080e7          	jalr	-978(ra) # 802036f4 <initsleeplock>
        root.next->prev = de;
    80205ace:	15093783          	ld	a5,336(s2)
    80205ad2:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80205ad6:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80205ada:	16848493          	addi	s1,s1,360
    80205ade:	fd3491e3          	bne	s1,s3,80205aa0 <fat32_init+0x150>
}
    80205ae2:	4501                	li	a0,0
    80205ae4:	70e2                	ld	ra,56(sp)
    80205ae6:	7442                	ld	s0,48(sp)
    80205ae8:	74a2                	ld	s1,40(sp)
    80205aea:	7902                	ld	s2,32(sp)
    80205aec:	69e2                	ld	s3,24(sp)
    80205aee:	6a42                	ld	s4,16(sp)
    80205af0:	6aa2                	ld	s5,8(sp)
    80205af2:	6121                	addi	sp,sp,64
    80205af4:	8082                	ret
        panic("not FAT32 volume");
    80205af6:	00004517          	auipc	a0,0x4
    80205afa:	0ca50513          	addi	a0,a0,202 # 80209bc0 <etext+0xbc0>
    80205afe:	ffffa097          	auipc	ra,0xffffa
    80205b02:	646080e7          	jalr	1606(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80205b06:	00004517          	auipc	a0,0x4
    80205b0a:	0d250513          	addi	a0,a0,210 # 80209bd8 <etext+0xbd8>
    80205b0e:	ffffa097          	auipc	ra,0xffffa
    80205b12:	636080e7          	jalr	1590(ra) # 80200144 <panic>

0000000080205b16 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205b16:	10852783          	lw	a5,264(a0)
    80205b1a:	10d7e363          	bltu	a5,a3,80205c20 <eread+0x10a>
{
    80205b1e:	711d                	addi	sp,sp,-96
    80205b20:	ec86                	sd	ra,88(sp)
    80205b22:	e8a2                	sd	s0,80(sp)
    80205b24:	e0ca                	sd	s2,64(sp)
    80205b26:	f852                	sd	s4,48(sp)
    80205b28:	f456                	sd	s5,40(sp)
    80205b2a:	f05a                	sd	s6,32(sp)
    80205b2c:	ec5e                	sd	s7,24(sp)
    80205b2e:	1080                	addi	s0,sp,96
    80205b30:	8a2a                	mv	s4,a0
    80205b32:	8bae                	mv	s7,a1
    80205b34:	8ab2                	mv	s5,a2
    80205b36:	8936                	mv	s2,a3
    80205b38:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205b3a:	9eb9                	addw	a3,a3,a4
        return 0;
    80205b3c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80205b3e:	0d26e363          	bltu	a3,s2,80205c04 <eread+0xee>
    80205b42:	100a4703          	lbu	a4,256(s4)
    80205b46:	8b41                	andi	a4,a4,16
    80205b48:	ef55                	bnez	a4,80205c04 <eread+0xee>
    80205b4a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80205b4c:	00d7f463          	bgeu	a5,a3,80205b54 <eread+0x3e>
        n = entry->file_size - off;
    80205b50:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b54:	10ca2703          	lw	a4,268(s4)
    80205b58:	100007b7          	lui	a5,0x10000
    80205b5c:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80205b5e:	08e7e863          	bltu	a5,a4,80205bee <eread+0xd8>
    80205b62:	080b0863          	beqz	s6,80205bf2 <eread+0xdc>
    80205b66:	e4a6                	sd	s1,72(sp)
    80205b68:	e862                	sd	s8,16(sp)
    80205b6a:	e466                	sd	s9,8(sp)
    80205b6c:	e06a                	sd	s10,0(sp)
    80205b6e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205b70:	0001cc97          	auipc	s9,0x1c
    80205b74:	8b8c8c93          	addi	s9,s9,-1864 # 80221428 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b78:	8c3e                	mv	s8,a5
    80205b7a:	a82d                	j	80205bb4 <eread+0x9e>
        if (n - tot < m) {
    80205b7c:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80205b80:	87ea                	mv	a5,s10
    80205b82:	86d6                	mv	a3,s5
    80205b84:	865e                	mv	a2,s7
    80205b86:	4581                	li	a1,0
    80205b88:	10ca2503          	lw	a0,268(s4)
    80205b8c:	00000097          	auipc	ra,0x0
    80205b90:	a48080e7          	jalr	-1464(ra) # 802055d4 <rw_clus>
    80205b94:	2501                	sext.w	a0,a0
    80205b96:	06ad1063          	bne	s10,a0,80205bf6 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205b9a:	013489bb          	addw	s3,s1,s3
    80205b9e:	0124893b          	addw	s2,s1,s2
    80205ba2:	1482                	slli	s1,s1,0x20
    80205ba4:	9081                	srli	s1,s1,0x20
    80205ba6:	9aa6                	add	s5,s5,s1
    80205ba8:	10ca2783          	lw	a5,268(s4)
    80205bac:	06fc6563          	bltu	s8,a5,80205c16 <eread+0x100>
    80205bb0:	0369fa63          	bgeu	s3,s6,80205be4 <eread+0xce>
        reloc_clus(entry, off, 0);
    80205bb4:	4601                	li	a2,0
    80205bb6:	85ca                	mv	a1,s2
    80205bb8:	8552                	mv	a0,s4
    80205bba:	00000097          	auipc	ra,0x0
    80205bbe:	90a080e7          	jalr	-1782(ra) # 802054c4 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205bc2:	00cca683          	lw	a3,12(s9)
    80205bc6:	02d9763b          	remuw	a2,s2,a3
    80205bca:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205bce:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205bd2:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205bd4:	84be                	mv	s1,a5
    80205bd6:	2781                	sext.w	a5,a5
    80205bd8:	0006861b          	sext.w	a2,a3
    80205bdc:	faf670e3          	bgeu	a2,a5,80205b7c <eread+0x66>
    80205be0:	84b6                	mv	s1,a3
    80205be2:	bf69                	j	80205b7c <eread+0x66>
    80205be4:	64a6                	ld	s1,72(sp)
    80205be6:	6c42                	ld	s8,16(sp)
    80205be8:	6ca2                	ld	s9,8(sp)
    80205bea:	6d02                	ld	s10,0(sp)
    80205bec:	a809                	j	80205bfe <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80205bee:	4981                	li	s3,0
    80205bf0:	a039                	j	80205bfe <eread+0xe8>
    80205bf2:	89da                	mv	s3,s6
    80205bf4:	a029                	j	80205bfe <eread+0xe8>
    80205bf6:	64a6                	ld	s1,72(sp)
    80205bf8:	6c42                	ld	s8,16(sp)
    80205bfa:	6ca2                	ld	s9,8(sp)
    80205bfc:	6d02                	ld	s10,0(sp)
    return tot;
    80205bfe:	0009851b          	sext.w	a0,s3
    80205c02:	79e2                	ld	s3,56(sp)
}
    80205c04:	60e6                	ld	ra,88(sp)
    80205c06:	6446                	ld	s0,80(sp)
    80205c08:	6906                	ld	s2,64(sp)
    80205c0a:	7a42                	ld	s4,48(sp)
    80205c0c:	7aa2                	ld	s5,40(sp)
    80205c0e:	7b02                	ld	s6,32(sp)
    80205c10:	6be2                	ld	s7,24(sp)
    80205c12:	6125                	addi	sp,sp,96
    80205c14:	8082                	ret
    80205c16:	64a6                	ld	s1,72(sp)
    80205c18:	6c42                	ld	s8,16(sp)
    80205c1a:	6ca2                	ld	s9,8(sp)
    80205c1c:	6d02                	ld	s10,0(sp)
    80205c1e:	b7c5                	j	80205bfe <eread+0xe8>
        return 0;
    80205c20:	4501                	li	a0,0
}
    80205c22:	8082                	ret

0000000080205c24 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205c24:	10852783          	lw	a5,264(a0)
    80205c28:	12d7e063          	bltu	a5,a3,80205d48 <ewrite+0x124>
{
    80205c2c:	711d                	addi	sp,sp,-96
    80205c2e:	ec86                	sd	ra,88(sp)
    80205c30:	e8a2                	sd	s0,80(sp)
    80205c32:	e0ca                	sd	s2,64(sp)
    80205c34:	f852                	sd	s4,48(sp)
    80205c36:	f456                	sd	s5,40(sp)
    80205c38:	f05a                	sd	s6,32(sp)
    80205c3a:	ec5e                	sd	s7,24(sp)
    80205c3c:	1080                	addi	s0,sp,96
    80205c3e:	8aaa                	mv	s5,a0
    80205c40:	8bae                	mv	s7,a1
    80205c42:	8a32                	mv	s4,a2
    80205c44:	8936                	mv	s2,a3
    80205c46:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80205c48:	00e687bb          	addw	a5,a3,a4
    80205c4c:	10d7e063          	bltu	a5,a3,80205d4c <ewrite+0x128>
    80205c50:	02069793          	slli	a5,a3,0x20
    80205c54:	9381                	srli	a5,a5,0x20
    80205c56:	1702                	slli	a4,a4,0x20
    80205c58:	9301                	srli	a4,a4,0x20
    80205c5a:	97ba                	add	a5,a5,a4
    80205c5c:	577d                	li	a4,-1
    80205c5e:	9301                	srli	a4,a4,0x20
    80205c60:	0ef76863          	bltu	a4,a5,80205d50 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80205c64:	10054783          	lbu	a5,256(a0)
    80205c68:	8b85                	andi	a5,a5,1
    80205c6a:	e7ed                	bnez	a5,80205d54 <ewrite+0x130>
    80205c6c:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80205c6e:	10452783          	lw	a5,260(a0)
    80205c72:	cf81                	beqz	a5,80205c8a <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205c74:	0a0b0963          	beqz	s6,80205d26 <ewrite+0x102>
    80205c78:	e4a6                	sd	s1,72(sp)
    80205c7a:	e862                	sd	s8,16(sp)
    80205c7c:	e466                	sd	s9,8(sp)
    80205c7e:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205c80:	0001bc17          	auipc	s8,0x1b
    80205c84:	7a8c0c13          	addi	s8,s8,1960 # 80221428 <fat>
    80205c88:	a891                	j	80205cdc <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80205c8a:	11454503          	lbu	a0,276(a0)
    80205c8e:	fffff097          	auipc	ra,0xfffff
    80205c92:	676080e7          	jalr	1654(ra) # 80205304 <alloc_clus>
    80205c96:	2501                	sext.w	a0,a0
    80205c98:	10aaa223          	sw	a0,260(s5)
    80205c9c:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80205ca0:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80205ca4:	4785                	li	a5,1
    80205ca6:	10fa8aa3          	sb	a5,277(s5)
    80205caa:	b7e9                	j	80205c74 <ewrite+0x50>
        if (n - tot < m) {
    80205cac:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80205cb0:	87e6                	mv	a5,s9
    80205cb2:	86d2                	mv	a3,s4
    80205cb4:	865e                	mv	a2,s7
    80205cb6:	4585                	li	a1,1
    80205cb8:	10caa503          	lw	a0,268(s5)
    80205cbc:	00000097          	auipc	ra,0x0
    80205cc0:	918080e7          	jalr	-1768(ra) # 802055d4 <rw_clus>
    80205cc4:	2501                	sext.w	a0,a0
    80205cc6:	04ac9363          	bne	s9,a0,80205d0c <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205cca:	013489bb          	addw	s3,s1,s3
    80205cce:	0124893b          	addw	s2,s1,s2
    80205cd2:	1482                	slli	s1,s1,0x20
    80205cd4:	9081                	srli	s1,s1,0x20
    80205cd6:	9a26                	add	s4,s4,s1
    80205cd8:	0369fa63          	bgeu	s3,s6,80205d0c <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    80205cdc:	4605                	li	a2,1
    80205cde:	85ca                	mv	a1,s2
    80205ce0:	8556                	mv	a0,s5
    80205ce2:	fffff097          	auipc	ra,0xfffff
    80205ce6:	7e2080e7          	jalr	2018(ra) # 802054c4 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205cea:	00cc2683          	lw	a3,12(s8)
    80205cee:	02d9763b          	remuw	a2,s2,a3
    80205cf2:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80205cf6:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80205cfa:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80205cfc:	84be                	mv	s1,a5
    80205cfe:	2781                	sext.w	a5,a5
    80205d00:	0006861b          	sext.w	a2,a3
    80205d04:	faf674e3          	bgeu	a2,a5,80205cac <ewrite+0x88>
    80205d08:	84b6                	mv	s1,a3
    80205d0a:	b74d                	j	80205cac <ewrite+0x88>
        if(off > entry->file_size) {
    80205d0c:	108aa783          	lw	a5,264(s5)
    80205d10:	0127fd63          	bgeu	a5,s2,80205d2a <ewrite+0x106>
            entry->file_size = off;
    80205d14:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80205d18:	4785                	li	a5,1
    80205d1a:	10fa8aa3          	sb	a5,277(s5)
    80205d1e:	64a6                	ld	s1,72(sp)
    80205d20:	6c42                	ld	s8,16(sp)
    80205d22:	6ca2                	ld	s9,8(sp)
    80205d24:	a031                	j	80205d30 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80205d26:	89da                	mv	s3,s6
    80205d28:	a021                	j	80205d30 <ewrite+0x10c>
    80205d2a:	64a6                	ld	s1,72(sp)
    80205d2c:	6c42                	ld	s8,16(sp)
    80205d2e:	6ca2                	ld	s9,8(sp)
    return tot;
    80205d30:	0009851b          	sext.w	a0,s3
    80205d34:	79e2                	ld	s3,56(sp)
}
    80205d36:	60e6                	ld	ra,88(sp)
    80205d38:	6446                	ld	s0,80(sp)
    80205d3a:	6906                	ld	s2,64(sp)
    80205d3c:	7a42                	ld	s4,48(sp)
    80205d3e:	7aa2                	ld	s5,40(sp)
    80205d40:	7b02                	ld	s6,32(sp)
    80205d42:	6be2                	ld	s7,24(sp)
    80205d44:	6125                	addi	sp,sp,96
    80205d46:	8082                	ret
        return -1;
    80205d48:	557d                	li	a0,-1
}
    80205d4a:	8082                	ret
        return -1;
    80205d4c:	557d                	li	a0,-1
    80205d4e:	b7e5                	j	80205d36 <ewrite+0x112>
    80205d50:	557d                	li	a0,-1
    80205d52:	b7d5                	j	80205d36 <ewrite+0x112>
    80205d54:	557d                	li	a0,-1
    80205d56:	b7c5                	j	80205d36 <ewrite+0x112>

0000000080205d58 <formatname>:
{
    80205d58:	7179                	addi	sp,sp,-48
    80205d5a:	f406                	sd	ra,40(sp)
    80205d5c:	f022                	sd	s0,32(sp)
    80205d5e:	ec26                	sd	s1,24(sp)
    80205d60:	e84a                	sd	s2,16(sp)
    80205d62:	1800                	addi	s0,sp,48
    80205d64:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    80205d66:	02000793          	li	a5,32
    80205d6a:	02e00713          	li	a4,46
    80205d6e:	a011                	j	80205d72 <formatname+0x1a>
    80205d70:	0485                	addi	s1,s1,1
    80205d72:	0004c583          	lbu	a1,0(s1)
    80205d76:	fef58de3          	beq	a1,a5,80205d70 <formatname+0x18>
    80205d7a:	fee58be3          	beq	a1,a4,80205d70 <formatname+0x18>
    for (p = name; *p; p++) {
    80205d7e:	c5a9                	beqz	a1,80205dc8 <formatname+0x70>
    80205d80:	e44e                	sd	s3,8(sp)
    80205d82:	e052                	sd	s4,0(sp)
    80205d84:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    80205d86:	49fd                	li	s3,31
    80205d88:	00009a17          	auipc	s4,0x9
    80205d8c:	e88a0a13          	addi	s4,s4,-376 # 8020ec10 <illegal.1>
    80205d90:	04b9f063          	bgeu	s3,a1,80205dd0 <formatname+0x78>
    80205d94:	8552                	mv	a0,s4
    80205d96:	ffffb097          	auipc	ra,0xffffb
    80205d9a:	c4a080e7          	jalr	-950(ra) # 802009e0 <strchr>
    80205d9e:	e131                	bnez	a0,80205de2 <formatname+0x8a>
    for (p = name; *p; p++) {
    80205da0:	0905                	addi	s2,s2,1
    80205da2:	00094583          	lbu	a1,0(s2)
    80205da6:	f5ed                	bnez	a1,80205d90 <formatname+0x38>
    80205da8:	69a2                	ld	s3,8(sp)
    80205daa:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    80205dac:	02000713          	li	a4,32
    80205db0:	86ca                	mv	a3,s2
    while (p-- > name) {
    80205db2:	0124fd63          	bgeu	s1,s2,80205dcc <formatname+0x74>
        if (*p != ' ') {
    80205db6:	197d                	addi	s2,s2,-1
    80205db8:	00094783          	lbu	a5,0(s2)
    80205dbc:	fee78ae3          	beq	a5,a4,80205db0 <formatname+0x58>
            p[1] = '\0';
    80205dc0:	00068023          	sb	zero,0(a3)
    return name;
    80205dc4:	8526                	mv	a0,s1
            break;
    80205dc6:	a801                	j	80205dd6 <formatname+0x7e>
    for (p = name; *p; p++) {
    80205dc8:	8926                	mv	s2,s1
    80205dca:	b7cd                	j	80205dac <formatname+0x54>
    return name;
    80205dcc:	8526                	mv	a0,s1
    80205dce:	a021                	j	80205dd6 <formatname+0x7e>
            return 0;
    80205dd0:	4501                	li	a0,0
    80205dd2:	69a2                	ld	s3,8(sp)
    80205dd4:	6a02                	ld	s4,0(sp)
}
    80205dd6:	70a2                	ld	ra,40(sp)
    80205dd8:	7402                	ld	s0,32(sp)
    80205dda:	64e2                	ld	s1,24(sp)
    80205ddc:	6942                	ld	s2,16(sp)
    80205dde:	6145                	addi	sp,sp,48
    80205de0:	8082                	ret
            return 0;
    80205de2:	4501                	li	a0,0
    80205de4:	69a2                	ld	s3,8(sp)
    80205de6:	6a02                	ld	s4,0(sp)
    80205de8:	b7fd                	j	80205dd6 <formatname+0x7e>

0000000080205dea <cal_checksum>:
{
    80205dea:	1141                	addi	sp,sp,-16
    80205dec:	e422                	sd	s0,8(sp)
    80205dee:	0800                	addi	s0,sp,16
    80205df0:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80205df2:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80205df6:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80205df8:	0015579b          	srliw	a5,a0,0x1
    80205dfc:	0075151b          	slliw	a0,a0,0x7
    80205e00:	8fc9                	or	a5,a5,a0
    80205e02:	0705                	addi	a4,a4,1
    80205e04:	fff74683          	lbu	a3,-1(a4)
    80205e08:	97b6                	add	a5,a5,a3
    80205e0a:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80205e0e:	fee615e3          	bne	a2,a4,80205df8 <cal_checksum+0xe>
}
    80205e12:	6422                	ld	s0,8(sp)
    80205e14:	0141                	addi	sp,sp,16
    80205e16:	8082                	ret

0000000080205e18 <emake>:
{
    80205e18:	7131                	addi	sp,sp,-192
    80205e1a:	fd06                	sd	ra,184(sp)
    80205e1c:	f922                	sd	s0,176(sp)
    80205e1e:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80205e20:	10054783          	lbu	a5,256(a0)
    80205e24:	8bc1                	andi	a5,a5,16
    80205e26:	cfc9                	beqz	a5,80205ec0 <emake+0xa8>
    80205e28:	e952                	sd	s4,144(sp)
    80205e2a:	f8e2                	sd	s8,112(sp)
    80205e2c:	f4e6                	sd	s9,104(sp)
    80205e2e:	8a2a                	mv	s4,a0
    80205e30:	8cae                	mv	s9,a1
    80205e32:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80205e34:	01f67793          	andi	a5,a2,31
    80205e38:	e7dd                	bnez	a5,80205ee6 <emake+0xce>
    memset(&de, 0, sizeof(de));
    80205e3a:	02000613          	li	a2,32
    80205e3e:	4581                	li	a1,0
    80205e40:	f7040513          	addi	a0,s0,-144
    80205e44:	ffffb097          	auipc	ra,0xffffb
    80205e48:	946080e7          	jalr	-1722(ra) # 8020078a <memset>
    if (off <= 32) {
    80205e4c:	02000793          	li	a5,32
    80205e50:	0d87e763          	bltu	a5,s8,80205f1e <emake+0x106>
        if (off == 0) {
    80205e54:	0a0c1963          	bnez	s8,80205f06 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    80205e58:	462d                	li	a2,11
    80205e5a:	00004597          	auipc	a1,0x4
    80205e5e:	dce58593          	addi	a1,a1,-562 # 80209c28 <etext+0xc28>
    80205e62:	f7040513          	addi	a0,s0,-144
    80205e66:	ffffb097          	auipc	ra,0xffffb
    80205e6a:	a32080e7          	jalr	-1486(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    80205e6e:	47c1                	li	a5,16
    80205e70:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    80205e74:	104ca783          	lw	a5,260(s9)
    80205e78:	0107d71b          	srliw	a4,a5,0x10
    80205e7c:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    80205e80:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    80205e84:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    80205e88:	4605                	li	a2,1
    80205e8a:	85e2                	mv	a1,s8
    80205e8c:	8552                	mv	a0,s4
    80205e8e:	fffff097          	auipc	ra,0xfffff
    80205e92:	636080e7          	jalr	1590(ra) # 802054c4 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80205e96:	02000793          	li	a5,32
    80205e9a:	0005071b          	sext.w	a4,a0
    80205e9e:	f7040693          	addi	a3,s0,-144
    80205ea2:	4601                	li	a2,0
    80205ea4:	4585                	li	a1,1
    80205ea6:	10ca2503          	lw	a0,268(s4)
    80205eaa:	fffff097          	auipc	ra,0xfffff
    80205eae:	72a080e7          	jalr	1834(ra) # 802055d4 <rw_clus>
    80205eb2:	6a4a                	ld	s4,144(sp)
    80205eb4:	7c46                	ld	s8,112(sp)
    80205eb6:	7ca6                	ld	s9,104(sp)
}
    80205eb8:	70ea                	ld	ra,184(sp)
    80205eba:	744a                	ld	s0,176(sp)
    80205ebc:	6129                	addi	sp,sp,192
    80205ebe:	8082                	ret
    80205ec0:	f526                	sd	s1,168(sp)
    80205ec2:	f14a                	sd	s2,160(sp)
    80205ec4:	ed4e                	sd	s3,152(sp)
    80205ec6:	e952                	sd	s4,144(sp)
    80205ec8:	e556                	sd	s5,136(sp)
    80205eca:	e15a                	sd	s6,128(sp)
    80205ecc:	fcde                	sd	s7,120(sp)
    80205ece:	f8e2                	sd	s8,112(sp)
    80205ed0:	f4e6                	sd	s9,104(sp)
    80205ed2:	f0ea                	sd	s10,96(sp)
    80205ed4:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80205ed6:	00004517          	auipc	a0,0x4
    80205eda:	d2a50513          	addi	a0,a0,-726 # 80209c00 <etext+0xc00>
    80205ede:	ffffa097          	auipc	ra,0xffffa
    80205ee2:	266080e7          	jalr	614(ra) # 80200144 <panic>
    80205ee6:	f526                	sd	s1,168(sp)
    80205ee8:	f14a                	sd	s2,160(sp)
    80205eea:	ed4e                	sd	s3,152(sp)
    80205eec:	e556                	sd	s5,136(sp)
    80205eee:	e15a                	sd	s6,128(sp)
    80205ef0:	fcde                	sd	s7,120(sp)
    80205ef2:	f0ea                	sd	s10,96(sp)
    80205ef4:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80205ef6:	00004517          	auipc	a0,0x4
    80205efa:	d1a50513          	addi	a0,a0,-742 # 80209c10 <etext+0xc10>
    80205efe:	ffffa097          	auipc	ra,0xffffa
    80205f02:	246080e7          	jalr	582(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80205f06:	462d                	li	a2,11
    80205f08:	00004597          	auipc	a1,0x4
    80205f0c:	d3058593          	addi	a1,a1,-720 # 80209c38 <etext+0xc38>
    80205f10:	f7040513          	addi	a0,s0,-144
    80205f14:	ffffb097          	auipc	ra,0xffffb
    80205f18:	984080e7          	jalr	-1660(ra) # 80200898 <strncpy>
    80205f1c:	bf89                	j	80205e6e <emake+0x56>
    80205f1e:	f526                	sd	s1,168(sp)
    80205f20:	f14a                	sd	s2,160(sp)
    80205f22:	ed4e                	sd	s3,152(sp)
    80205f24:	e556                	sd	s5,136(sp)
    80205f26:	e15a                	sd	s6,128(sp)
    80205f28:	fcde                	sd	s7,120(sp)
    80205f2a:	f0ea                	sd	s10,96(sp)
    80205f2c:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    80205f2e:	84e6                	mv	s1,s9
    80205f30:	8566                	mv	a0,s9
    80205f32:	ffffb097          	auipc	ra,0xffffb
    80205f36:	9d4080e7          	jalr	-1580(ra) # 80200906 <strlen>
    80205f3a:	f4a43c23          	sd	a0,-168(s0)
    80205f3e:	00c5071b          	addiw	a4,a0,12
    80205f42:	47b5                	li	a5,13
    80205f44:	02f747bb          	divw	a5,a4,a5
    80205f48:	f4f42823          	sw	a5,-176(s0)
    80205f4c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    80205f50:	4631                	li	a2,12
    80205f52:	4581                	li	a1,0
    80205f54:	f6040513          	addi	a0,s0,-160
    80205f58:	ffffb097          	auipc	ra,0xffffb
    80205f5c:	832080e7          	jalr	-1998(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80205f60:	8566                	mv	a0,s9
    80205f62:	ffffb097          	auipc	ra,0xffffb
    80205f66:	9a4080e7          	jalr	-1628(ra) # 80200906 <strlen>
    80205f6a:	fff5079b          	addiw	a5,a0,-1
    80205f6e:	0207cd63          	bltz	a5,80205fa8 <emake+0x190>
    80205f72:	97e6                	add	a5,a5,s9
    80205f74:	ffec8693          	addi	a3,s9,-2
    80205f78:	96aa                	add	a3,a3,a0
    80205f7a:	fff5071b          	addiw	a4,a0,-1
    80205f7e:	1702                	slli	a4,a4,0x20
    80205f80:	9301                	srli	a4,a4,0x20
    80205f82:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    80205f84:	02e00613          	li	a2,46
    80205f88:	89be                	mv	s3,a5
    80205f8a:	0007c703          	lbu	a4,0(a5)
    80205f8e:	00c70663          	beq	a4,a2,80205f9a <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    80205f92:	17fd                	addi	a5,a5,-1
    80205f94:	fed79ae3          	bne	a5,a3,80205f88 <emake+0x170>
    char c, *p = name;
    80205f98:	89e6                	mv	s3,s9
                c = '_';
    80205f9a:	4901                	li	s2,0
        if (i == 8 && p) {
    80205f9c:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    80205f9e:	02000b93          	li	s7,32
        if (c == '.') {
    80205fa2:	02e00d93          	li	s11,46
    80205fa6:	a8e5                	j	8020609e <emake+0x286>
    char c, *p = name;
    80205fa8:	89e6                	mv	s3,s9
    80205faa:	bfc5                	j	80205f9a <emake+0x182>
        if (i == 8 && p) {
    80205fac:	10098063          	beqz	s3,802060ac <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80205fb0:	0985                	addi	s3,s3,1
    80205fb2:	0959f763          	bgeu	s3,s5,80206040 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80205fb6:	f6040793          	addi	a5,s0,-160
    80205fba:	97ca                	add	a5,a5,s2
    80205fbc:	f6140713          	addi	a4,s0,-159
    80205fc0:	974a                	add	a4,a4,s2
    80205fc2:	46a9                	li	a3,10
    80205fc4:	412686bb          	subw	a3,a3,s2
    80205fc8:	1682                	slli	a3,a3,0x20
    80205fca:	9281                	srli	a3,a3,0x20
    80205fcc:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    80205fce:	02000693          	li	a3,32
    80205fd2:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80205fd6:	0785                	addi	a5,a5,1
    80205fd8:	fee79de3          	bne	a5,a4,80205fd2 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    80205fdc:	f6040513          	addi	a0,s0,-160
    80205fe0:	00000097          	auipc	ra,0x0
    80205fe4:	e0a080e7          	jalr	-502(ra) # 80205dea <cal_checksum>
    80205fe8:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    80205fec:	47bd                	li	a5,15
    80205fee:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80205ff2:	f5843783          	ld	a5,-168(s0)
    80205ff6:	14f05763          	blez	a5,80206144 <emake+0x32c>
    80205ffa:	f5042783          	lw	a5,-176(s0)
    80205ffe:	37fd                	addiw	a5,a5,-1
    80206000:	f4f42223          	sw	a5,-188(s0)
    80206004:	00179a9b          	slliw	s5,a5,0x1
    80206008:	00fa8abb          	addw	s5,s5,a5
    8020600c:	002a9a9b          	slliw	s5,s5,0x2
    80206010:	00fa8abb          	addw	s5,s5,a5
    80206014:	9ae6                	add	s5,s5,s9
    80206016:	89ea                	mv	s3,s10
    80206018:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020601a:	4b05                	li	s6,1
            int end = 0;
    8020601c:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020601e:	f7140793          	addi	a5,s0,-143
    80206022:	f4f43423          	sd	a5,-184(s0)
    80206026:	0ff00493          	li	s1,255
                switch (j) {
    8020602a:	f7e40793          	addi	a5,s0,-130
    8020602e:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80206032:	f8c40793          	addi	a5,s0,-116
    80206036:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020603a:	f7040d93          	addi	s11,s0,-144
    8020603e:	a8d9                	j	80206114 <emake+0x2fc>
                name = p + 1, p = 0;
    80206040:	8ace                	mv	s5,s3
    80206042:	4981                	li	s3,0
    80206044:	a019                	j	8020604a <emake+0x232>
            if (name > p) {                    // last '.'
    80206046:	0159e463          	bltu	s3,s5,8020604e <emake+0x236>
                c = '_';
    8020604a:	87ca                	mv	a5,s2
    8020604c:	a0b9                	j	8020609a <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020604e:	4621                	li	a2,8
    80206050:	4126063b          	subw	a2,a2,s2
    80206054:	02000593          	li	a1,32
    80206058:	f6040513          	addi	a0,s0,-160
    8020605c:	954a                	add	a0,a0,s2
    8020605e:	ffffa097          	auipc	ra,0xffffa
    80206062:	72c080e7          	jalr	1836(ra) # 8020078a <memset>
                i = 8, p = 0;
    80206066:	4981                	li	s3,0
    80206068:	4921                	li	s2,8
    8020606a:	b7c5                	j	8020604a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    8020606c:	85a6                	mv	a1,s1
    8020606e:	00009517          	auipc	a0,0x9
    80206072:	bb250513          	addi	a0,a0,-1102 # 8020ec20 <illegal.0>
    80206076:	ffffb097          	auipc	ra,0xffffb
    8020607a:	96a080e7          	jalr	-1686(ra) # 802009e0 <strchr>
    8020607e:	c119                	beqz	a0,80206084 <emake+0x26c>
                c = '_';
    80206080:	05f00493          	li	s1,95
        shortname[i++] = c;
    80206084:	0019079b          	addiw	a5,s2,1
    80206088:	f9090713          	addi	a4,s2,-112
    8020608c:	00870933          	add	s2,a4,s0
    80206090:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    80206094:	4729                	li	a4,10
    80206096:	f4f743e3          	blt	a4,a5,80205fdc <emake+0x1c4>
                c = '_';
    8020609a:	84d6                	mv	s1,s5
    8020609c:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    8020609e:	00148a93          	addi	s5,s1,1
    802060a2:	0004c483          	lbu	s1,0(s1)
    802060a6:	d881                	beqz	s1,80205fb6 <emake+0x19e>
        if (i == 8 && p) {
    802060a8:	f16902e3          	beq	s2,s6,80205fac <emake+0x194>
        if (c == ' ') { continue; }
    802060ac:	f9748fe3          	beq	s1,s7,8020604a <emake+0x232>
        if (c == '.') {
    802060b0:	f9b48be3          	beq	s1,s11,80206046 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    802060b4:	f9f4879b          	addiw	a5,s1,-97
    802060b8:	0ff7f793          	zext.b	a5,a5
    802060bc:	4765                	li	a4,25
    802060be:	faf767e3          	bltu	a4,a5,8020606c <emake+0x254>
            c += 'A' - 'a';
    802060c2:	3481                	addiw	s1,s1,-32
    802060c4:	0ff4f493          	zext.b	s1,s1
    802060c8:	bf75                	j	80206084 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    802060ca:	0407e793          	ori	a5,a5,64
    802060ce:	a0b9                	j	8020611c <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    802060d0:	00054683          	lbu	a3,0(a0)
    802060d4:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    802060d8:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    802060dc:	0505                	addi	a0,a0,1
                    *w++ = 0;
    802060de:	864a                	mv	a2,s2
    802060e0:	a8cd                	j	802061d2 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    802060e2:	865a                	mv	a2,s6
    802060e4:	85de                	mv	a1,s7
    802060e6:	8552                	mv	a0,s4
    802060e8:	fffff097          	auipc	ra,0xfffff
    802060ec:	3dc080e7          	jalr	988(ra) # 802054c4 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    802060f0:	02000793          	li	a5,32
    802060f4:	0005071b          	sext.w	a4,a0
    802060f8:	86ee                	mv	a3,s11
    802060fa:	864a                	mv	a2,s2
    802060fc:	85da                	mv	a1,s6
    802060fe:	10ca2503          	lw	a0,268(s4)
    80206102:	fffff097          	auipc	ra,0xfffff
    80206106:	4d2080e7          	jalr	1234(ra) # 802055d4 <rw_clus>
            off += sizeof(de);
    8020610a:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    8020610e:	1acd                	addi	s5,s5,-13
    80206110:	02098263          	beqz	s3,80206134 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80206114:	0ff9f793          	zext.b	a5,s3
    80206118:	fba789e3          	beq	a5,s10,802060ca <emake+0x2b2>
    8020611c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80206120:	39fd                	addiw	s3,s3,-1
    80206122:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206124:	87da                	mv	a5,s6
            int end = 0;
    80206126:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80206128:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    8020612c:	4895                	li	a7,5
    8020612e:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80206130:	4e39                	li	t3,14
    80206132:	a859                	j	802061c8 <emake+0x3b0>
    80206134:	020c0c1b          	addiw	s8,s8,32
    80206138:	f4442783          	lw	a5,-188(s0)
    8020613c:	0057979b          	slliw	a5,a5,0x5
    80206140:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80206144:	02000613          	li	a2,32
    80206148:	4581                	li	a1,0
    8020614a:	f7040493          	addi	s1,s0,-144
    8020614e:	8526                	mv	a0,s1
    80206150:	ffffa097          	auipc	ra,0xffffa
    80206154:	63a080e7          	jalr	1594(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    80206158:	462d                	li	a2,11
    8020615a:	f6040593          	addi	a1,s0,-160
    8020615e:	8526                	mv	a0,s1
    80206160:	ffffa097          	auipc	ra,0xffffa
    80206164:	738080e7          	jalr	1848(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    80206168:	100cc783          	lbu	a5,256(s9)
    8020616c:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    80206170:	104ca783          	lw	a5,260(s9)
    80206174:	0107d71b          	srliw	a4,a5,0x10
    80206178:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    8020617c:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    80206180:	108ca783          	lw	a5,264(s9)
    80206184:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    80206188:	4605                	li	a2,1
    8020618a:	85e2                	mv	a1,s8
    8020618c:	8552                	mv	a0,s4
    8020618e:	fffff097          	auipc	ra,0xfffff
    80206192:	336080e7          	jalr	822(ra) # 802054c4 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80206196:	02000793          	li	a5,32
    8020619a:	0005071b          	sext.w	a4,a0
    8020619e:	86a6                	mv	a3,s1
    802061a0:	4601                	li	a2,0
    802061a2:	4585                	li	a1,1
    802061a4:	10ca2503          	lw	a0,268(s4)
    802061a8:	fffff097          	auipc	ra,0xfffff
    802061ac:	42c080e7          	jalr	1068(ra) # 802055d4 <rw_clus>
}
    802061b0:	74aa                	ld	s1,168(sp)
    802061b2:	790a                	ld	s2,160(sp)
    802061b4:	69ea                	ld	s3,152(sp)
    802061b6:	6aaa                	ld	s5,136(sp)
    802061b8:	6b0a                	ld	s6,128(sp)
    802061ba:	7be6                	ld	s7,120(sp)
    802061bc:	7d06                	ld	s10,96(sp)
    802061be:	6de6                	ld	s11,88(sp)
    802061c0:	b9cd                	j	80205eb2 <emake+0x9a>
                switch (j) {
    802061c2:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802061c6:	2785                	addiw	a5,a5,1
                if (end) {
    802061c8:	d581                	beqz	a1,802060d0 <emake+0x2b8>
                    *w++ = 0xff;
    802061ca:	00270813          	addi	a6,a4,2
    802061ce:	86a6                	mv	a3,s1
    802061d0:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    802061d2:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    802061d6:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    802061da:	ff1784e3          	beq	a5,a7,802061c2 <emake+0x3aa>
    802061de:	00678763          	beq	a5,t1,802061ec <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    802061e2:	2785                	addiw	a5,a5,1
    802061e4:	efc78fe3          	beq	a5,t3,802060e2 <emake+0x2ca>
    802061e8:	8742                	mv	a4,a6
    802061ea:	bff9                	j	802061c8 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    802061ec:	f5043703          	ld	a4,-176(s0)
    802061f0:	bfd9                	j	802061c6 <emake+0x3ae>

00000000802061f2 <edup>:
{
    802061f2:	1101                	addi	sp,sp,-32
    802061f4:	ec06                	sd	ra,24(sp)
    802061f6:	e822                	sd	s0,16(sp)
    802061f8:	e426                	sd	s1,8(sp)
    802061fa:	1000                	addi	s0,sp,32
    802061fc:	84aa                	mv	s1,a0
    if (entry != 0) {
    802061fe:	c515                	beqz	a0,8020622a <edup+0x38>
        acquire(&ecache.lock);
    80206200:	0001b517          	auipc	a0,0x1b
    80206204:	3b850513          	addi	a0,a0,952 # 802215b8 <ecache>
    80206208:	ffffa097          	auipc	ra,0xffffa
    8020620c:	4e6080e7          	jalr	1254(ra) # 802006ee <acquire>
        entry->ref++;
    80206210:	1184a783          	lw	a5,280(s1)
    80206214:	2785                	addiw	a5,a5,1
    80206216:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020621a:	0001b517          	auipc	a0,0x1b
    8020621e:	39e50513          	addi	a0,a0,926 # 802215b8 <ecache>
    80206222:	ffffa097          	auipc	ra,0xffffa
    80206226:	520080e7          	jalr	1312(ra) # 80200742 <release>
}
    8020622a:	8526                	mv	a0,s1
    8020622c:	60e2                	ld	ra,24(sp)
    8020622e:	6442                	ld	s0,16(sp)
    80206230:	64a2                	ld	s1,8(sp)
    80206232:	6105                	addi	sp,sp,32
    80206234:	8082                	ret

0000000080206236 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80206236:	11554783          	lbu	a5,277(a0)
    8020623a:	c3e5                	beqz	a5,8020631a <eupdate+0xe4>
{
    8020623c:	711d                	addi	sp,sp,-96
    8020623e:	ec86                	sd	ra,88(sp)
    80206240:	e8a2                	sd	s0,80(sp)
    80206242:	e4a6                	sd	s1,72(sp)
    80206244:	1080                	addi	s0,sp,96
    80206246:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80206248:	11651703          	lh	a4,278(a0)
    8020624c:	4785                	li	a5,1
    8020624e:	00f70763          	beq	a4,a5,8020625c <eupdate+0x26>
}
    80206252:	60e6                	ld	ra,88(sp)
    80206254:	6446                	ld	s0,80(sp)
    80206256:	64a6                	ld	s1,72(sp)
    80206258:	6125                	addi	sp,sp,96
    8020625a:	8082                	ret
    8020625c:	e0ca                	sd	s2,64(sp)
    8020625e:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    80206260:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    80206264:	4601                	li	a2,0
    80206266:	11c52583          	lw	a1,284(a0)
    8020626a:	12053503          	ld	a0,288(a0)
    8020626e:	fffff097          	auipc	ra,0xfffff
    80206272:	256080e7          	jalr	598(ra) # 802054c4 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    80206276:	1204b803          	ld	a6,288(s1)
    8020627a:	4785                	li	a5,1
    8020627c:	0005071b          	sext.w	a4,a0
    80206280:	fcc40693          	addi	a3,s0,-52
    80206284:	4601                	li	a2,0
    80206286:	4581                	li	a1,0
    80206288:	10c82503          	lw	a0,268(a6)
    8020628c:	fffff097          	auipc	ra,0xfffff
    80206290:	348080e7          	jalr	840(ra) # 802055d4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206294:	fcc42583          	lw	a1,-52(s0)
    80206298:	fbf5f593          	andi	a1,a1,-65
    8020629c:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    802062a0:	0055959b          	slliw	a1,a1,0x5
    802062a4:	11c4a783          	lw	a5,284(s1)
    802062a8:	4601                	li	a2,0
    802062aa:	9dbd                	addw	a1,a1,a5
    802062ac:	1204b503          	ld	a0,288(s1)
    802062b0:	fffff097          	auipc	ra,0xfffff
    802062b4:	214080e7          	jalr	532(ra) # 802054c4 <reloc_clus>
    802062b8:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    802062bc:	1204b503          	ld	a0,288(s1)
    802062c0:	02000793          	li	a5,32
    802062c4:	874e                	mv	a4,s3
    802062c6:	fa840913          	addi	s2,s0,-88
    802062ca:	86ca                	mv	a3,s2
    802062cc:	4601                	li	a2,0
    802062ce:	4581                	li	a1,0
    802062d0:	10c52503          	lw	a0,268(a0)
    802062d4:	fffff097          	auipc	ra,0xfffff
    802062d8:	300080e7          	jalr	768(ra) # 802055d4 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    802062dc:	1044a783          	lw	a5,260(s1)
    802062e0:	0107d71b          	srliw	a4,a5,0x10
    802062e4:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    802062e8:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    802062ec:	1084a783          	lw	a5,264(s1)
    802062f0:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802062f4:	1204b503          	ld	a0,288(s1)
    802062f8:	02000793          	li	a5,32
    802062fc:	874e                	mv	a4,s3
    802062fe:	86ca                	mv	a3,s2
    80206300:	4601                	li	a2,0
    80206302:	4585                	li	a1,1
    80206304:	10c52503          	lw	a0,268(a0)
    80206308:	fffff097          	auipc	ra,0xfffff
    8020630c:	2cc080e7          	jalr	716(ra) # 802055d4 <rw_clus>
    entry->dirty = 0;
    80206310:	10048aa3          	sb	zero,277(s1)
    80206314:	6906                	ld	s2,64(sp)
    80206316:	79e2                	ld	s3,56(sp)
    80206318:	bf2d                	j	80206252 <eupdate+0x1c>
    8020631a:	8082                	ret

000000008020631c <eremove>:
    if (entry->valid != 1) { return; }
    8020631c:	11651703          	lh	a4,278(a0)
    80206320:	4785                	li	a5,1
    80206322:	00f70363          	beq	a4,a5,80206328 <eremove+0xc>
    80206326:	8082                	ret
{
    80206328:	715d                	addi	sp,sp,-80
    8020632a:	e486                	sd	ra,72(sp)
    8020632c:	e0a2                	sd	s0,64(sp)
    8020632e:	fc26                	sd	s1,56(sp)
    80206330:	f84a                	sd	s2,48(sp)
    80206332:	f44e                	sd	s3,40(sp)
    80206334:	f052                	sd	s4,32(sp)
    80206336:	ec56                	sd	s5,24(sp)
    80206338:	0880                	addi	s0,sp,80
    8020633a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020633c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80206340:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80206344:	4601                	li	a2,0
    80206346:	85d2                	mv	a1,s4
    80206348:	12053503          	ld	a0,288(a0)
    8020634c:	fffff097          	auipc	ra,0xfffff
    80206350:	178080e7          	jalr	376(ra) # 802054c4 <reloc_clus>
    80206354:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    80206358:	1209b503          	ld	a0,288(s3)
    8020635c:	4785                	li	a5,1
    8020635e:	8726                	mv	a4,s1
    80206360:	fbc40693          	addi	a3,s0,-68
    80206364:	4601                	li	a2,0
    80206366:	4581                	li	a1,0
    80206368:	10c52503          	lw	a0,268(a0)
    8020636c:	fffff097          	auipc	ra,0xfffff
    80206370:	268080e7          	jalr	616(ra) # 802055d4 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    80206374:	fbc42783          	lw	a5,-68(s0)
    80206378:	fbf7f793          	andi	a5,a5,-65
    8020637c:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    80206380:	5795                	li	a5,-27
    80206382:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    80206386:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    80206388:	fbb40a93          	addi	s5,s0,-69
    8020638c:	1209b503          	ld	a0,288(s3)
    80206390:	4785                	li	a5,1
    80206392:	8726                	mv	a4,s1
    80206394:	86d6                	mv	a3,s5
    80206396:	4601                	li	a2,0
    80206398:	4585                	li	a1,1
    8020639a:	10c52503          	lw	a0,268(a0)
    8020639e:	fffff097          	auipc	ra,0xfffff
    802063a2:	236080e7          	jalr	566(ra) # 802055d4 <rw_clus>
        off += 32;
    802063a6:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    802063aa:	4601                	li	a2,0
    802063ac:	85d2                	mv	a1,s4
    802063ae:	1209b503          	ld	a0,288(s3)
    802063b2:	fffff097          	auipc	ra,0xfffff
    802063b6:	112080e7          	jalr	274(ra) # 802054c4 <reloc_clus>
    802063ba:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    802063be:	0019079b          	addiw	a5,s2,1
    802063c2:	0007891b          	sext.w	s2,a5
    802063c6:	fbc42703          	lw	a4,-68(s0)
    802063ca:	fd2771e3          	bgeu	a4,s2,8020638c <eremove+0x70>
    entry->valid = -1;
    802063ce:	57fd                	li	a5,-1
    802063d0:	10f99b23          	sh	a5,278(s3)
}
    802063d4:	60a6                	ld	ra,72(sp)
    802063d6:	6406                	ld	s0,64(sp)
    802063d8:	74e2                	ld	s1,56(sp)
    802063da:	7942                	ld	s2,48(sp)
    802063dc:	79a2                	ld	s3,40(sp)
    802063de:	7a02                	ld	s4,32(sp)
    802063e0:	6ae2                	ld	s5,24(sp)
    802063e2:	6161                	addi	sp,sp,80
    802063e4:	8082                	ret

00000000802063e6 <etrunc>:
{
    802063e6:	7179                	addi	sp,sp,-48
    802063e8:	f406                	sd	ra,40(sp)
    802063ea:	f022                	sd	s0,32(sp)
    802063ec:	ec26                	sd	s1,24(sp)
    802063ee:	e052                	sd	s4,0(sp)
    802063f0:	1800                	addi	s0,sp,48
    802063f2:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    802063f4:	10452483          	lw	s1,260(a0)
    802063f8:	ffe4871b          	addiw	a4,s1,-2
    802063fc:	100007b7          	lui	a5,0x10000
    80206400:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80206402:	02e7ea63          	bltu	a5,a4,80206436 <etrunc+0x50>
    80206406:	e84a                	sd	s2,16(sp)
    80206408:	e44e                	sd	s3,8(sp)
    8020640a:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    8020640c:	0004891b          	sext.w	s2,s1
    80206410:	8526                	mv	a0,s1
    80206412:	fffff097          	auipc	ra,0xfffff
    80206416:	e7c080e7          	jalr	-388(ra) # 8020528e <read_fat>
    8020641a:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020641e:	4581                	li	a1,0
    80206420:	854a                	mv	a0,s2
    80206422:	fffff097          	auipc	ra,0xfffff
    80206426:	022080e7          	jalr	34(ra) # 80205444 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    8020642a:	ffe4879b          	addiw	a5,s1,-2
    8020642e:	fcf9ffe3          	bgeu	s3,a5,8020640c <etrunc+0x26>
    80206432:	6942                	ld	s2,16(sp)
    80206434:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80206436:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020643a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020643e:	4785                	li	a5,1
    80206440:	10fa0aa3          	sb	a5,277(s4)
}
    80206444:	70a2                	ld	ra,40(sp)
    80206446:	7402                	ld	s0,32(sp)
    80206448:	64e2                	ld	s1,24(sp)
    8020644a:	6a02                	ld	s4,0(sp)
    8020644c:	6145                	addi	sp,sp,48
    8020644e:	8082                	ret

0000000080206450 <elock>:
{
    80206450:	1141                	addi	sp,sp,-16
    80206452:	e406                	sd	ra,8(sp)
    80206454:	e022                	sd	s0,0(sp)
    80206456:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    80206458:	cd19                	beqz	a0,80206476 <elock+0x26>
    8020645a:	11852783          	lw	a5,280(a0)
    8020645e:	00f05c63          	blez	a5,80206476 <elock+0x26>
    acquiresleep(&entry->lock);
    80206462:	13850513          	addi	a0,a0,312
    80206466:	ffffd097          	auipc	ra,0xffffd
    8020646a:	2c8080e7          	jalr	712(ra) # 8020372e <acquiresleep>
}
    8020646e:	60a2                	ld	ra,8(sp)
    80206470:	6402                	ld	s0,0(sp)
    80206472:	0141                	addi	sp,sp,16
    80206474:	8082                	ret
        panic("elock");
    80206476:	00003517          	auipc	a0,0x3
    8020647a:	7d250513          	addi	a0,a0,2002 # 80209c48 <etext+0xc48>
    8020647e:	ffffa097          	auipc	ra,0xffffa
    80206482:	cc6080e7          	jalr	-826(ra) # 80200144 <panic>

0000000080206486 <eunlock>:
{
    80206486:	1101                	addi	sp,sp,-32
    80206488:	ec06                	sd	ra,24(sp)
    8020648a:	e822                	sd	s0,16(sp)
    8020648c:	e426                	sd	s1,8(sp)
    8020648e:	e04a                	sd	s2,0(sp)
    80206490:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    80206492:	c90d                	beqz	a0,802064c4 <eunlock+0x3e>
    80206494:	84aa                	mv	s1,a0
    80206496:	13850913          	addi	s2,a0,312
    8020649a:	854a                	mv	a0,s2
    8020649c:	ffffd097          	auipc	ra,0xffffd
    802064a0:	32c080e7          	jalr	812(ra) # 802037c8 <holdingsleep>
    802064a4:	c105                	beqz	a0,802064c4 <eunlock+0x3e>
    802064a6:	1184a783          	lw	a5,280(s1)
    802064aa:	00f05d63          	blez	a5,802064c4 <eunlock+0x3e>
    releasesleep(&entry->lock);
    802064ae:	854a                	mv	a0,s2
    802064b0:	ffffd097          	auipc	ra,0xffffd
    802064b4:	2d4080e7          	jalr	724(ra) # 80203784 <releasesleep>
}
    802064b8:	60e2                	ld	ra,24(sp)
    802064ba:	6442                	ld	s0,16(sp)
    802064bc:	64a2                	ld	s1,8(sp)
    802064be:	6902                	ld	s2,0(sp)
    802064c0:	6105                	addi	sp,sp,32
    802064c2:	8082                	ret
        panic("eunlock");
    802064c4:	00003517          	auipc	a0,0x3
    802064c8:	78c50513          	addi	a0,a0,1932 # 80209c50 <etext+0xc50>
    802064cc:	ffffa097          	auipc	ra,0xffffa
    802064d0:	c78080e7          	jalr	-904(ra) # 80200144 <panic>

00000000802064d4 <eput>:
{
    802064d4:	1101                	addi	sp,sp,-32
    802064d6:	ec06                	sd	ra,24(sp)
    802064d8:	e822                	sd	s0,16(sp)
    802064da:	e426                	sd	s1,8(sp)
    802064dc:	1000                	addi	s0,sp,32
    802064de:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    802064e0:	0001b517          	auipc	a0,0x1b
    802064e4:	0d850513          	addi	a0,a0,216 # 802215b8 <ecache>
    802064e8:	ffffa097          	auipc	ra,0xffffa
    802064ec:	206080e7          	jalr	518(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    802064f0:	0001b797          	auipc	a5,0x1b
    802064f4:	f6078793          	addi	a5,a5,-160 # 80221450 <root>
    802064f8:	00f48a63          	beq	s1,a5,8020650c <eput+0x38>
    802064fc:	11649783          	lh	a5,278(s1)
    80206500:	c791                	beqz	a5,8020650c <eput+0x38>
    80206502:	1184a703          	lw	a4,280(s1)
    80206506:	4785                	li	a5,1
    80206508:	02f70463          	beq	a4,a5,80206530 <eput+0x5c>
    entry->ref--;
    8020650c:	1184a783          	lw	a5,280(s1)
    80206510:	37fd                	addiw	a5,a5,-1
    80206512:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80206516:	0001b517          	auipc	a0,0x1b
    8020651a:	0a250513          	addi	a0,a0,162 # 802215b8 <ecache>
    8020651e:	ffffa097          	auipc	ra,0xffffa
    80206522:	224080e7          	jalr	548(ra) # 80200742 <release>
}
    80206526:	60e2                	ld	ra,24(sp)
    80206528:	6442                	ld	s0,16(sp)
    8020652a:	64a2                	ld	s1,8(sp)
    8020652c:	6105                	addi	sp,sp,32
    8020652e:	8082                	ret
    80206530:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80206532:	13848913          	addi	s2,s1,312
    80206536:	854a                	mv	a0,s2
    80206538:	ffffd097          	auipc	ra,0xffffd
    8020653c:	1f6080e7          	jalr	502(ra) # 8020372e <acquiresleep>
        entry->next->prev = entry->prev;
    80206540:	1284b703          	ld	a4,296(s1)
    80206544:	1304b783          	ld	a5,304(s1)
    80206548:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020654c:	1284b703          	ld	a4,296(s1)
    80206550:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    80206554:	0001b797          	auipc	a5,0x1b
    80206558:	ed478793          	addi	a5,a5,-300 # 80221428 <fat>
    8020655c:	1507b703          	ld	a4,336(a5)
    80206560:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    80206564:	0001b697          	auipc	a3,0x1b
    80206568:	eec68693          	addi	a3,a3,-276 # 80221450 <root>
    8020656c:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    80206570:	12973823          	sd	s1,304(a4)
        root.next = entry;
    80206574:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    80206578:	0001b517          	auipc	a0,0x1b
    8020657c:	04050513          	addi	a0,a0,64 # 802215b8 <ecache>
    80206580:	ffffa097          	auipc	ra,0xffffa
    80206584:	1c2080e7          	jalr	450(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    80206588:	11649703          	lh	a4,278(s1)
    8020658c:	57fd                	li	a5,-1
    8020658e:	06f70463          	beq	a4,a5,802065f6 <eput+0x122>
            elock(entry->parent);
    80206592:	1204b503          	ld	a0,288(s1)
    80206596:	00000097          	auipc	ra,0x0
    8020659a:	eba080e7          	jalr	-326(ra) # 80206450 <elock>
            eupdate(entry);
    8020659e:	8526                	mv	a0,s1
    802065a0:	00000097          	auipc	ra,0x0
    802065a4:	c96080e7          	jalr	-874(ra) # 80206236 <eupdate>
            eunlock(entry->parent);
    802065a8:	1204b503          	ld	a0,288(s1)
    802065ac:	00000097          	auipc	ra,0x0
    802065b0:	eda080e7          	jalr	-294(ra) # 80206486 <eunlock>
        releasesleep(&entry->lock);
    802065b4:	854a                	mv	a0,s2
    802065b6:	ffffd097          	auipc	ra,0xffffd
    802065ba:	1ce080e7          	jalr	462(ra) # 80203784 <releasesleep>
        struct dirent *eparent = entry->parent;
    802065be:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    802065c2:	0001b517          	auipc	a0,0x1b
    802065c6:	ff650513          	addi	a0,a0,-10 # 802215b8 <ecache>
    802065ca:	ffffa097          	auipc	ra,0xffffa
    802065ce:	124080e7          	jalr	292(ra) # 802006ee <acquire>
        entry->ref--;
    802065d2:	1184a783          	lw	a5,280(s1)
    802065d6:	37fd                	addiw	a5,a5,-1
    802065d8:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    802065dc:	0001b517          	auipc	a0,0x1b
    802065e0:	fdc50513          	addi	a0,a0,-36 # 802215b8 <ecache>
    802065e4:	ffffa097          	auipc	ra,0xffffa
    802065e8:	15e080e7          	jalr	350(ra) # 80200742 <release>
        if (entry->ref == 0) {
    802065ec:	1184a783          	lw	a5,280(s1)
    802065f0:	cb89                	beqz	a5,80206602 <eput+0x12e>
    802065f2:	6902                	ld	s2,0(sp)
    802065f4:	bf0d                	j	80206526 <eput+0x52>
            etrunc(entry);
    802065f6:	8526                	mv	a0,s1
    802065f8:	00000097          	auipc	ra,0x0
    802065fc:	dee080e7          	jalr	-530(ra) # 802063e6 <etrunc>
    80206600:	bf55                	j	802065b4 <eput+0xe0>
            eput(eparent);
    80206602:	854a                	mv	a0,s2
    80206604:	00000097          	auipc	ra,0x0
    80206608:	ed0080e7          	jalr	-304(ra) # 802064d4 <eput>
    8020660c:	6902                	ld	s2,0(sp)
    8020660e:	bf21                	j	80206526 <eput+0x52>

0000000080206610 <estat>:
{
    80206610:	1101                	addi	sp,sp,-32
    80206612:	ec06                	sd	ra,24(sp)
    80206614:	e822                	sd	s0,16(sp)
    80206616:	e426                	sd	s1,8(sp)
    80206618:	e04a                	sd	s2,0(sp)
    8020661a:	1000                	addi	s0,sp,32
    8020661c:	892a                	mv	s2,a0
    8020661e:	84ae                	mv	s1,a1
    strncpy(st->name, de->filename, STAT_MAX_NAME);
    80206620:	02000613          	li	a2,32
    80206624:	85aa                	mv	a1,a0
    80206626:	8526                	mv	a0,s1
    80206628:	ffffa097          	auipc	ra,0xffffa
    8020662c:	270080e7          	jalr	624(ra) # 80200898 <strncpy>
    st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80206630:	10094783          	lbu	a5,256(s2)
    80206634:	8bc1                	andi	a5,a5,16
    80206636:	0017b793          	seqz	a5,a5
    8020663a:	0785                	addi	a5,a5,1
    8020663c:	02f49423          	sh	a5,40(s1)
    st->dev = de->dev;
    80206640:	11494783          	lbu	a5,276(s2)
    80206644:	d0dc                	sw	a5,36(s1)
    st->size = de->file_size;
    80206646:	10896783          	lwu	a5,264(s2)
    8020664a:	f89c                	sd	a5,48(s1)
}
    8020664c:	60e2                	ld	ra,24(sp)
    8020664e:	6442                	ld	s0,16(sp)
    80206650:	64a2                	ld	s1,8(sp)
    80206652:	6902                	ld	s2,0(sp)
    80206654:	6105                	addi	sp,sp,32
    80206656:	8082                	ret

0000000080206658 <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    80206658:	7119                	addi	sp,sp,-128
    8020665a:	fc86                	sd	ra,120(sp)
    8020665c:	f8a2                	sd	s0,112(sp)
    8020665e:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206660:	10054783          	lbu	a5,256(a0)
    80206664:	8bc1                	andi	a5,a5,16
    80206666:	cf8d                	beqz	a5,802066a0 <enext+0x48>
    80206668:	f4a6                	sd	s1,104(sp)
    8020666a:	f0ca                	sd	s2,96(sp)
    8020666c:	ecce                	sd	s3,88(sp)
    8020666e:	e4d6                	sd	s5,72(sp)
    80206670:	892a                	mv	s2,a0
    80206672:	89ae                	mv	s3,a1
    80206674:	84b2                	mv	s1,a2
    80206676:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    80206678:	11659783          	lh	a5,278(a1)
    8020667c:	e3b9                	bnez	a5,802066c2 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    8020667e:	01f67793          	andi	a5,a2,31
    80206682:	efa9                	bnez	a5,802066dc <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    80206684:	11651703          	lh	a4,278(a0)
    80206688:	4785                	li	a5,1
    8020668a:	557d                	li	a0,-1
    8020668c:	06f70563          	beq	a4,a5,802066f6 <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    80206690:	74a6                	ld	s1,104(sp)
    80206692:	7906                	ld	s2,96(sp)
    80206694:	69e6                	ld	s3,88(sp)
    80206696:	6aa6                	ld	s5,72(sp)
    80206698:	70e6                	ld	ra,120(sp)
    8020669a:	7446                	ld	s0,112(sp)
    8020669c:	6109                	addi	sp,sp,128
    8020669e:	8082                	ret
    802066a0:	f4a6                	sd	s1,104(sp)
    802066a2:	f0ca                	sd	s2,96(sp)
    802066a4:	ecce                	sd	s3,88(sp)
    802066a6:	e8d2                	sd	s4,80(sp)
    802066a8:	e4d6                	sd	s5,72(sp)
    802066aa:	e0da                	sd	s6,64(sp)
    802066ac:	fc5e                	sd	s7,56(sp)
    802066ae:	f862                	sd	s8,48(sp)
    802066b0:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    802066b2:	00003517          	auipc	a0,0x3
    802066b6:	5a650513          	addi	a0,a0,1446 # 80209c58 <etext+0xc58>
    802066ba:	ffffa097          	auipc	ra,0xffffa
    802066be:	a8a080e7          	jalr	-1398(ra) # 80200144 <panic>
    802066c2:	e8d2                	sd	s4,80(sp)
    802066c4:	e0da                	sd	s6,64(sp)
    802066c6:	fc5e                	sd	s7,56(sp)
    802066c8:	f862                	sd	s8,48(sp)
    802066ca:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    802066cc:	00003517          	auipc	a0,0x3
    802066d0:	59c50513          	addi	a0,a0,1436 # 80209c68 <etext+0xc68>
    802066d4:	ffffa097          	auipc	ra,0xffffa
    802066d8:	a70080e7          	jalr	-1424(ra) # 80200144 <panic>
    802066dc:	e8d2                	sd	s4,80(sp)
    802066de:	e0da                	sd	s6,64(sp)
    802066e0:	fc5e                	sd	s7,56(sp)
    802066e2:	f862                	sd	s8,48(sp)
    802066e4:	f466                	sd	s9,40(sp)
        panic("enext not align");
    802066e6:	00003517          	auipc	a0,0x3
    802066ea:	59250513          	addi	a0,a0,1426 # 80209c78 <etext+0xc78>
    802066ee:	ffffa097          	auipc	ra,0xffffa
    802066f2:	a56080e7          	jalr	-1450(ra) # 80200144 <panic>
    802066f6:	e8d2                	sd	s4,80(sp)
    802066f8:	e0da                	sd	s6,64(sp)
    802066fa:	fc5e                	sd	s7,56(sp)
    802066fc:	f862                	sd	s8,48(sp)
    802066fe:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80206700:	10000613          	li	a2,256
    80206704:	4581                	li	a1,0
    80206706:	854e                	mv	a0,s3
    80206708:	ffffa097          	auipc	ra,0xffffa
    8020670c:	082080e7          	jalr	130(ra) # 8020078a <memset>
    int cnt = 0;
    80206710:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206712:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206714:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80206718:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    8020671c:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    8020671e:	a825                	j	80206756 <enext+0xfe>
            cnt++;
    80206720:	2b05                	addiw	s6,s6,1
            continue;
    80206722:	a805                	j	80206752 <enext+0xfa>
            *count = cnt;
    80206724:	016aa023          	sw	s6,0(s5)
            return 0;
    80206728:	4501                	li	a0,0
    8020672a:	6a46                	ld	s4,80(sp)
    8020672c:	6b06                	ld	s6,64(sp)
    8020672e:	7be2                	ld	s7,56(sp)
    80206730:	7c42                	ld	s8,48(sp)
    80206732:	7ca2                	ld	s9,40(sp)
    80206734:	bfb1                	j	80206690 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80206736:	fff7079b          	addiw	a5,a4,-1
    8020673a:	0017951b          	slliw	a0,a5,0x1
    8020673e:	9d3d                	addw	a0,a0,a5
    80206740:	0025151b          	slliw	a0,a0,0x2
    80206744:	9d3d                	addw	a0,a0,a5
    80206746:	85d2                	mv	a1,s4
    80206748:	954e                	add	a0,a0,s3
    8020674a:	fffff097          	auipc	ra,0xfffff
    8020674e:	11a080e7          	jalr	282(ra) # 80205864 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80206752:	0204849b          	addiw	s1,s1,32
    80206756:	4601                	li	a2,0
    80206758:	85a6                	mv	a1,s1
    8020675a:	854a                	mv	a0,s2
    8020675c:	fffff097          	auipc	ra,0xfffff
    80206760:	d68080e7          	jalr	-664(ra) # 802054c4 <reloc_clus>
    80206764:	0b750363          	beq	a0,s7,8020680a <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80206768:	02000793          	li	a5,32
    8020676c:	0005071b          	sext.w	a4,a0
    80206770:	86d2                	mv	a3,s4
    80206772:	4601                	li	a2,0
    80206774:	4581                	li	a1,0
    80206776:	10c92503          	lw	a0,268(s2)
    8020677a:	fffff097          	auipc	ra,0xfffff
    8020677e:	e5a080e7          	jalr	-422(ra) # 802055d4 <rw_clus>
    80206782:	2501                	sext.w	a0,a0
    80206784:	02000793          	li	a5,32
    80206788:	08f51763          	bne	a0,a5,80206816 <enext+0x1be>
    8020678c:	f8044783          	lbu	a5,-128(s0)
    80206790:	cbd1                	beqz	a5,80206824 <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80206792:	f98787e3          	beq	a5,s8,80206720 <enext+0xc8>
        } else if (cnt) {
    80206796:	f80b17e3          	bnez	s6,80206724 <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    8020679a:	f8b44703          	lbu	a4,-117(s0)
    8020679e:	01971d63          	bne	a4,s9,802067b8 <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    802067a2:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    802067a6:	0407f793          	andi	a5,a5,64
    802067aa:	d7d1                	beqz	a5,80206736 <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    802067ac:	0017079b          	addiw	a5,a4,1
    802067b0:	00faa023          	sw	a5,0(s5)
                count = 0;
    802067b4:	4a81                	li	s5,0
    802067b6:	b741                	j	80206736 <enext+0xde>
            if (count) {
    802067b8:	000a8c63          	beqz	s5,802067d0 <enext+0x178>
                *count = 1;
    802067bc:	4785                	li	a5,1
    802067be:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    802067c2:	f8040593          	addi	a1,s0,-128
    802067c6:	854e                	mv	a0,s3
    802067c8:	fffff097          	auipc	ra,0xfffff
    802067cc:	09c080e7          	jalr	156(ra) # 80205864 <read_entry_name>
    entry->attribute = d->sne.attr;
    802067d0:	f8b44783          	lbu	a5,-117(s0)
    802067d4:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    802067d8:	f9445783          	lhu	a5,-108(s0)
    802067dc:	0107979b          	slliw	a5,a5,0x10
    802067e0:	f9a45703          	lhu	a4,-102(s0)
    802067e4:	8fd9                	or	a5,a5,a4
    802067e6:	2781                	sext.w	a5,a5
    802067e8:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    802067ec:	f9c42703          	lw	a4,-100(s0)
    802067f0:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    802067f4:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    802067f8:	1009a823          	sw	zero,272(s3)
            return 1;
    802067fc:	4505                	li	a0,1
}
    802067fe:	6a46                	ld	s4,80(sp)
    80206800:	6b06                	ld	s6,64(sp)
    80206802:	7be2                	ld	s7,56(sp)
    80206804:	7c42                	ld	s8,48(sp)
    80206806:	7ca2                	ld	s9,40(sp)
    80206808:	b561                	j	80206690 <enext+0x38>
    8020680a:	6a46                	ld	s4,80(sp)
    8020680c:	6b06                	ld	s6,64(sp)
    8020680e:	7be2                	ld	s7,56(sp)
    80206810:	7c42                	ld	s8,48(sp)
    80206812:	7ca2                	ld	s9,40(sp)
    80206814:	bdb5                	j	80206690 <enext+0x38>
            return -1;
    80206816:	557d                	li	a0,-1
    80206818:	6a46                	ld	s4,80(sp)
    8020681a:	6b06                	ld	s6,64(sp)
    8020681c:	7be2                	ld	s7,56(sp)
    8020681e:	7c42                	ld	s8,48(sp)
    80206820:	7ca2                	ld	s9,40(sp)
    80206822:	b5bd                	j	80206690 <enext+0x38>
    80206824:	557d                	li	a0,-1
    80206826:	6a46                	ld	s4,80(sp)
    80206828:	6b06                	ld	s6,64(sp)
    8020682a:	7be2                	ld	s7,56(sp)
    8020682c:	7c42                	ld	s8,48(sp)
    8020682e:	7ca2                	ld	s9,40(sp)
    80206830:	b585                	j	80206690 <enext+0x38>

0000000080206832 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80206832:	711d                	addi	sp,sp,-96
    80206834:	ec86                	sd	ra,88(sp)
    80206836:	e8a2                	sd	s0,80(sp)
    80206838:	e4a6                	sd	s1,72(sp)
    8020683a:	e0ca                	sd	s2,64(sp)
    8020683c:	fc4e                	sd	s3,56(sp)
    8020683e:	f456                	sd	s5,40(sp)
    80206840:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80206842:	10054783          	lbu	a5,256(a0)
    80206846:	8bc1                	andi	a5,a5,16
    80206848:	cbb1                	beqz	a5,8020689c <dirlookup+0x6a>
    8020684a:	84aa                	mv	s1,a0
    8020684c:	89ae                	mv	s3,a1
    8020684e:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80206850:	0ff00613          	li	a2,255
    80206854:	00003597          	auipc	a1,0x3
    80206858:	44c58593          	addi	a1,a1,1100 # 80209ca0 <etext+0xca0>
    8020685c:	854e                	mv	a0,s3
    8020685e:	ffffa097          	auipc	ra,0xffffa
    80206862:	004080e7          	jalr	4(ra) # 80200862 <strncmp>
    80206866:	c531                	beqz	a0,802068b2 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80206868:	0ff00613          	li	a2,255
    8020686c:	00003597          	auipc	a1,0x3
    80206870:	43c58593          	addi	a1,a1,1084 # 80209ca8 <etext+0xca8>
    80206874:	854e                	mv	a0,s3
    80206876:	ffffa097          	auipc	ra,0xffffa
    8020687a:	fec080e7          	jalr	-20(ra) # 80200862 <strncmp>
    8020687e:	e125                	bnez	a0,802068de <dirlookup+0xac>
        if (dp == &root) {
    80206880:	0001b797          	auipc	a5,0x1b
    80206884:	bd078793          	addi	a5,a5,-1072 # 80221450 <root>
    80206888:	04f48463          	beq	s1,a5,802068d0 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    8020688c:	1204b503          	ld	a0,288(s1)
    80206890:	00000097          	auipc	ra,0x0
    80206894:	962080e7          	jalr	-1694(ra) # 802061f2 <edup>
    80206898:	892a                	mv	s2,a0
    8020689a:	a015                	j	802068be <dirlookup+0x8c>
    8020689c:	f852                	sd	s4,48(sp)
    8020689e:	f05a                	sd	s6,32(sp)
    802068a0:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    802068a2:	00003517          	auipc	a0,0x3
    802068a6:	3e650513          	addi	a0,a0,998 # 80209c88 <etext+0xc88>
    802068aa:	ffffa097          	auipc	ra,0xffffa
    802068ae:	89a080e7          	jalr	-1894(ra) # 80200144 <panic>
        return edup(dp);
    802068b2:	8526                	mv	a0,s1
    802068b4:	00000097          	auipc	ra,0x0
    802068b8:	93e080e7          	jalr	-1730(ra) # 802061f2 <edup>
    802068bc:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    802068be:	854a                	mv	a0,s2
    802068c0:	60e6                	ld	ra,88(sp)
    802068c2:	6446                	ld	s0,80(sp)
    802068c4:	64a6                	ld	s1,72(sp)
    802068c6:	6906                	ld	s2,64(sp)
    802068c8:	79e2                	ld	s3,56(sp)
    802068ca:	7aa2                	ld	s5,40(sp)
    802068cc:	6125                	addi	sp,sp,96
    802068ce:	8082                	ret
            return edup(&root);
    802068d0:	853e                	mv	a0,a5
    802068d2:	00000097          	auipc	ra,0x0
    802068d6:	920080e7          	jalr	-1760(ra) # 802061f2 <edup>
    802068da:	892a                	mv	s2,a0
    802068dc:	b7cd                	j	802068be <dirlookup+0x8c>
    if (dp->valid != 1) {
    802068de:	11649703          	lh	a4,278(s1)
    802068e2:	4785                	li	a5,1
        return NULL;
    802068e4:	4901                	li	s2,0
    if (dp->valid != 1) {
    802068e6:	fcf71ce3          	bne	a4,a5,802068be <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    802068ea:	85ce                	mv	a1,s3
    802068ec:	8526                	mv	a0,s1
    802068ee:	fffff097          	auipc	ra,0xfffff
    802068f2:	e60080e7          	jalr	-416(ra) # 8020574e <eget>
    802068f6:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    802068f8:	11651703          	lh	a4,278(a0)
    802068fc:	4785                	li	a5,1
    802068fe:	fcf700e3          	beq	a4,a5,802068be <dirlookup+0x8c>
    80206902:	f852                	sd	s4,48(sp)
    80206904:	f05a                	sd	s6,32(sp)
    80206906:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80206908:	854e                	mv	a0,s3
    8020690a:	ffffa097          	auipc	ra,0xffffa
    8020690e:	ffc080e7          	jalr	-4(ra) # 80200906 <strlen>
    int count = 0;
    80206912:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80206916:	4601                	li	a2,0
    80206918:	4581                	li	a1,0
    8020691a:	8526                	mv	a0,s1
    8020691c:	fffff097          	auipc	ra,0xfffff
    80206920:	ba8080e7          	jalr	-1112(ra) # 802054c4 <reloc_clus>
    uint off = 0;
    80206924:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80206926:	fac40b93          	addi	s7,s0,-84
    8020692a:	5b7d                	li	s6,-1
    8020692c:	86de                	mv	a3,s7
    8020692e:	8652                	mv	a2,s4
    80206930:	85ca                	mv	a1,s2
    80206932:	8526                	mv	a0,s1
    80206934:	00000097          	auipc	ra,0x0
    80206938:	d24080e7          	jalr	-732(ra) # 80206658 <enext>
    8020693c:	05650263          	beq	a0,s6,80206980 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80206940:	0ff00613          	li	a2,255
    80206944:	85ca                	mv	a1,s2
    80206946:	854e                	mv	a0,s3
    80206948:	ffffa097          	auipc	ra,0xffffa
    8020694c:	f1a080e7          	jalr	-230(ra) # 80200862 <strncmp>
    80206950:	c901                	beqz	a0,80206960 <dirlookup+0x12e>
        off += count << 5;
    80206952:	fac42783          	lw	a5,-84(s0)
    80206956:	0057979b          	slliw	a5,a5,0x5
    8020695a:	01478a3b          	addw	s4,a5,s4
    8020695e:	b7f9                	j	8020692c <dirlookup+0xfa>
            ep->parent = edup(dp);
    80206960:	8526                	mv	a0,s1
    80206962:	00000097          	auipc	ra,0x0
    80206966:	890080e7          	jalr	-1904(ra) # 802061f2 <edup>
    8020696a:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    8020696e:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80206972:	4785                	li	a5,1
    80206974:	10f91b23          	sh	a5,278(s2)
            return ep;
    80206978:	7a42                	ld	s4,48(sp)
    8020697a:	7b02                	ld	s6,32(sp)
    8020697c:	6be2                	ld	s7,24(sp)
    8020697e:	b781                	j	802068be <dirlookup+0x8c>
    if (poff) {
    80206980:	000a8463          	beqz	s5,80206988 <dirlookup+0x156>
        *poff = off;
    80206984:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80206988:	854a                	mv	a0,s2
    8020698a:	00000097          	auipc	ra,0x0
    8020698e:	b4a080e7          	jalr	-1206(ra) # 802064d4 <eput>
    return NULL;
    80206992:	4901                	li	s2,0
    80206994:	7a42                	ld	s4,48(sp)
    80206996:	7b02                	ld	s6,32(sp)
    80206998:	6be2                	ld	s7,24(sp)
    8020699a:	b715                	j	802068be <dirlookup+0x8c>

000000008020699c <ealloc>:
{
    8020699c:	715d                	addi	sp,sp,-80
    8020699e:	e486                	sd	ra,72(sp)
    802069a0:	e0a2                	sd	s0,64(sp)
    802069a2:	f84a                	sd	s2,48(sp)
    802069a4:	0880                	addi	s0,sp,80
    802069a6:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    802069a8:	10054783          	lbu	a5,256(a0)
    802069ac:	8bc1                	andi	a5,a5,16
    802069ae:	cba1                	beqz	a5,802069fe <ealloc+0x62>
    802069b0:	fc26                	sd	s1,56(sp)
    802069b2:	f052                	sd	s4,32(sp)
    802069b4:	852e                	mv	a0,a1
    802069b6:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    802069b8:	11691703          	lh	a4,278(s2)
    802069bc:	4785                	li	a5,1
        return NULL;
    802069be:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    802069c0:	02f71763          	bne	a4,a5,802069ee <ealloc+0x52>
    802069c4:	f44e                	sd	s3,40(sp)
    802069c6:	fffff097          	auipc	ra,0xfffff
    802069ca:	392080e7          	jalr	914(ra) # 80205d58 <formatname>
    802069ce:	89aa                	mv	s3,a0
    802069d0:	10050c63          	beqz	a0,80206ae8 <ealloc+0x14c>
    uint off = 0;
    802069d4:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    802069d8:	fbc40613          	addi	a2,s0,-68
    802069dc:	85aa                	mv	a1,a0
    802069de:	854a                	mv	a0,s2
    802069e0:	00000097          	auipc	ra,0x0
    802069e4:	e52080e7          	jalr	-430(ra) # 80206832 <dirlookup>
    802069e8:	84aa                	mv	s1,a0
    802069ea:	c515                	beqz	a0,80206a16 <ealloc+0x7a>
    802069ec:	79a2                	ld	s3,40(sp)
}
    802069ee:	8526                	mv	a0,s1
    802069f0:	74e2                	ld	s1,56(sp)
    802069f2:	7a02                	ld	s4,32(sp)
    802069f4:	60a6                	ld	ra,72(sp)
    802069f6:	6406                	ld	s0,64(sp)
    802069f8:	7942                	ld	s2,48(sp)
    802069fa:	6161                	addi	sp,sp,80
    802069fc:	8082                	ret
    802069fe:	fc26                	sd	s1,56(sp)
    80206a00:	f44e                	sd	s3,40(sp)
    80206a02:	f052                	sd	s4,32(sp)
    80206a04:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80206a06:	00003517          	auipc	a0,0x3
    80206a0a:	2aa50513          	addi	a0,a0,682 # 80209cb0 <etext+0xcb0>
    80206a0e:	ffff9097          	auipc	ra,0xffff9
    80206a12:	736080e7          	jalr	1846(ra) # 80200144 <panic>
    80206a16:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80206a18:	85ce                	mv	a1,s3
    80206a1a:	854a                	mv	a0,s2
    80206a1c:	fffff097          	auipc	ra,0xfffff
    80206a20:	d32080e7          	jalr	-718(ra) # 8020574e <eget>
    80206a24:	84aa                	mv	s1,a0
    elock(ep);
    80206a26:	00000097          	auipc	ra,0x0
    80206a2a:	a2a080e7          	jalr	-1494(ra) # 80206450 <elock>
    ep->attribute = attr;
    80206a2e:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80206a32:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80206a36:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80206a3a:	854a                	mv	a0,s2
    80206a3c:	fffff097          	auipc	ra,0xfffff
    80206a40:	7b6080e7          	jalr	1974(ra) # 802061f2 <edup>
    80206a44:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80206a48:	fbc42a83          	lw	s5,-68(s0)
    80206a4c:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80206a50:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80206a54:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80206a58:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80206a5c:	0ff00613          	li	a2,255
    80206a60:	85ce                	mv	a1,s3
    80206a62:	8526                	mv	a0,s1
    80206a64:	ffffa097          	auipc	ra,0xffffa
    80206a68:	e34080e7          	jalr	-460(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80206a6c:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80206a70:	47c1                	li	a5,16
    80206a72:	02fa0a63          	beq	s4,a5,80206aa6 <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80206a76:	1004c783          	lbu	a5,256(s1)
    80206a7a:	0207e793          	ori	a5,a5,32
    80206a7e:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80206a82:	8656                	mv	a2,s5
    80206a84:	85a6                	mv	a1,s1
    80206a86:	854a                	mv	a0,s2
    80206a88:	fffff097          	auipc	ra,0xfffff
    80206a8c:	390080e7          	jalr	912(ra) # 80205e18 <emake>
    ep->valid = 1;
    80206a90:	4785                	li	a5,1
    80206a92:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80206a96:	8526                	mv	a0,s1
    80206a98:	00000097          	auipc	ra,0x0
    80206a9c:	9ee080e7          	jalr	-1554(ra) # 80206486 <eunlock>
    return ep;
    80206aa0:	79a2                	ld	s3,40(sp)
    80206aa2:	6ae2                	ld	s5,24(sp)
    80206aa4:	b7a9                	j	802069ee <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80206aa6:	1004c783          	lbu	a5,256(s1)
    80206aaa:	0107e793          	ori	a5,a5,16
    80206aae:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80206ab2:	11494503          	lbu	a0,276(s2)
    80206ab6:	fffff097          	auipc	ra,0xfffff
    80206aba:	84e080e7          	jalr	-1970(ra) # 80205304 <alloc_clus>
    80206abe:	2501                	sext.w	a0,a0
    80206ac0:	10a4a223          	sw	a0,260(s1)
    80206ac4:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80206ac8:	4601                	li	a2,0
    80206aca:	85a6                	mv	a1,s1
    80206acc:	8526                	mv	a0,s1
    80206ace:	fffff097          	auipc	ra,0xfffff
    80206ad2:	34a080e7          	jalr	842(ra) # 80205e18 <emake>
        emake(ep, dp, 32);
    80206ad6:	02000613          	li	a2,32
    80206ada:	85ca                	mv	a1,s2
    80206adc:	8526                	mv	a0,s1
    80206ade:	fffff097          	auipc	ra,0xfffff
    80206ae2:	33a080e7          	jalr	826(ra) # 80205e18 <emake>
    80206ae6:	bf71                	j	80206a82 <ealloc+0xe6>
        return NULL;
    80206ae8:	84aa                	mv	s1,a0
    80206aea:	79a2                	ld	s3,40(sp)
    80206aec:	b709                	j	802069ee <ealloc+0x52>

0000000080206aee <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80206aee:	715d                	addi	sp,sp,-80
    80206af0:	e486                	sd	ra,72(sp)
    80206af2:	e0a2                	sd	s0,64(sp)
    80206af4:	fc26                	sd	s1,56(sp)
    80206af6:	f44e                	sd	s3,40(sp)
    80206af8:	ec56                	sd	s5,24(sp)
    80206afa:	e85a                	sd	s6,16(sp)
    80206afc:	0880                	addi	s0,sp,80
    80206afe:	84aa                	mv	s1,a0
    80206b00:	8b2e                	mv	s6,a1
    80206b02:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80206b04:	00054783          	lbu	a5,0(a0)
    80206b08:	02f00713          	li	a4,47
    80206b0c:	02e78a63          	beq	a5,a4,80206b40 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80206b10:	4981                	li	s3,0
    } else if (*path != '\0') {
    80206b12:	c7a5                	beqz	a5,80206b7a <lookup_path+0x8c>
    80206b14:	f84a                	sd	s2,48(sp)
    80206b16:	f052                	sd	s4,32(sp)
    80206b18:	e45e                	sd	s7,8(sp)
    80206b1a:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80206b1c:	ffffb097          	auipc	ra,0xffffb
    80206b20:	f72080e7          	jalr	-142(ra) # 80201a8e <myproc>
    80206b24:	15853503          	ld	a0,344(a0)
    80206b28:	fffff097          	auipc	ra,0xfffff
    80206b2c:	6ca080e7          	jalr	1738(ra) # 802061f2 <edup>
    80206b30:	89aa                	mv	s3,a0
    while (*path == '/') {
    80206b32:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80206b36:	0ff00b93          	li	s7,255
    80206b3a:	0ff00c13          	li	s8,255
    80206b3e:	a8f5                	j	80206c3a <lookup_path+0x14c>
    80206b40:	f84a                	sd	s2,48(sp)
    80206b42:	f052                	sd	s4,32(sp)
    80206b44:	e45e                	sd	s7,8(sp)
    80206b46:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80206b48:	0001b517          	auipc	a0,0x1b
    80206b4c:	90850513          	addi	a0,a0,-1784 # 80221450 <root>
    80206b50:	fffff097          	auipc	ra,0xfffff
    80206b54:	6a2080e7          	jalr	1698(ra) # 802061f2 <edup>
    80206b58:	89aa                	mv	s3,a0
    80206b5a:	bfe1                	j	80206b32 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80206b5c:	854e                	mv	a0,s3
    80206b5e:	00000097          	auipc	ra,0x0
    80206b62:	928080e7          	jalr	-1752(ra) # 80206486 <eunlock>
            eput(entry);
    80206b66:	854e                	mv	a0,s3
    80206b68:	00000097          	auipc	ra,0x0
    80206b6c:	96c080e7          	jalr	-1684(ra) # 802064d4 <eput>
            return NULL;
    80206b70:	4981                	li	s3,0
    80206b72:	7942                	ld	s2,48(sp)
    80206b74:	7a02                	ld	s4,32(sp)
    80206b76:	6ba2                	ld	s7,8(sp)
    80206b78:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80206b7a:	854e                	mv	a0,s3
    80206b7c:	60a6                	ld	ra,72(sp)
    80206b7e:	6406                	ld	s0,64(sp)
    80206b80:	74e2                	ld	s1,56(sp)
    80206b82:	79a2                	ld	s3,40(sp)
    80206b84:	6ae2                	ld	s5,24(sp)
    80206b86:	6b42                	ld	s6,16(sp)
    80206b88:	6161                	addi	sp,sp,80
    80206b8a:	8082                	ret
            eunlock(entry);
    80206b8c:	854e                	mv	a0,s3
    80206b8e:	00000097          	auipc	ra,0x0
    80206b92:	8f8080e7          	jalr	-1800(ra) # 80206486 <eunlock>
            return entry;
    80206b96:	7942                	ld	s2,48(sp)
    80206b98:	7a02                	ld	s4,32(sp)
    80206b9a:	6ba2                	ld	s7,8(sp)
    80206b9c:	6c02                	ld	s8,0(sp)
    80206b9e:	bff1                	j	80206b7a <lookup_path+0x8c>
            eunlock(entry);
    80206ba0:	854e                	mv	a0,s3
    80206ba2:	00000097          	auipc	ra,0x0
    80206ba6:	8e4080e7          	jalr	-1820(ra) # 80206486 <eunlock>
            eput(entry);
    80206baa:	854e                	mv	a0,s3
    80206bac:	00000097          	auipc	ra,0x0
    80206bb0:	928080e7          	jalr	-1752(ra) # 802064d4 <eput>
            return NULL;
    80206bb4:	89d2                	mv	s3,s4
    80206bb6:	7942                	ld	s2,48(sp)
    80206bb8:	7a02                	ld	s4,32(sp)
    80206bba:	6ba2                	ld	s7,8(sp)
    80206bbc:	6c02                	ld	s8,0(sp)
    80206bbe:	bf75                	j	80206b7a <lookup_path+0x8c>
    int len = path - s;
    80206bc0:	40b487b3          	sub	a5,s1,a1
    80206bc4:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80206bc6:	2781                	sext.w	a5,a5
    80206bc8:	00fbd363          	bge	s7,a5,80206bce <lookup_path+0xe0>
    80206bcc:	8662                	mv	a2,s8
    80206bce:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80206bd2:	97d6                	add	a5,a5,s5
    80206bd4:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80206bd8:	2601                	sext.w	a2,a2
    80206bda:	8556                	mv	a0,s5
    80206bdc:	ffffa097          	auipc	ra,0xffffa
    80206be0:	c0a080e7          	jalr	-1014(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80206be4:	0004c783          	lbu	a5,0(s1)
    80206be8:	01279763          	bne	a5,s2,80206bf6 <lookup_path+0x108>
        path++;
    80206bec:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206bee:	0004c783          	lbu	a5,0(s1)
    80206bf2:	ff278de3          	beq	a5,s2,80206bec <lookup_path+0xfe>
        elock(entry);
    80206bf6:	854e                	mv	a0,s3
    80206bf8:	00000097          	auipc	ra,0x0
    80206bfc:	858080e7          	jalr	-1960(ra) # 80206450 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80206c00:	1009c783          	lbu	a5,256(s3)
    80206c04:	8bc1                	andi	a5,a5,16
    80206c06:	dbb9                	beqz	a5,80206b5c <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80206c08:	000b0563          	beqz	s6,80206c12 <lookup_path+0x124>
    80206c0c:	0004c783          	lbu	a5,0(s1)
    80206c10:	dfb5                	beqz	a5,80206b8c <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80206c12:	4601                	li	a2,0
    80206c14:	85d6                	mv	a1,s5
    80206c16:	854e                	mv	a0,s3
    80206c18:	00000097          	auipc	ra,0x0
    80206c1c:	c1a080e7          	jalr	-998(ra) # 80206832 <dirlookup>
    80206c20:	8a2a                	mv	s4,a0
    80206c22:	dd3d                	beqz	a0,80206ba0 <lookup_path+0xb2>
        eunlock(entry);
    80206c24:	854e                	mv	a0,s3
    80206c26:	00000097          	auipc	ra,0x0
    80206c2a:	860080e7          	jalr	-1952(ra) # 80206486 <eunlock>
        eput(entry);
    80206c2e:	854e                	mv	a0,s3
    80206c30:	00000097          	auipc	ra,0x0
    80206c34:	8a4080e7          	jalr	-1884(ra) # 802064d4 <eput>
        entry = next;
    80206c38:	89d2                	mv	s3,s4
    while (*path == '/') {
    80206c3a:	0004c783          	lbu	a5,0(s1)
    80206c3e:	05279463          	bne	a5,s2,80206c86 <lookup_path+0x198>
        path++;
    80206c42:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80206c44:	0004c783          	lbu	a5,0(s1)
    80206c48:	ff278de3          	beq	a5,s2,80206c42 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80206c4c:	cb99                	beqz	a5,80206c62 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206c4e:	85a6                	mv	a1,s1
    80206c50:	f72788e3          	beq	a5,s2,80206bc0 <lookup_path+0xd2>
    80206c54:	d7b5                	beqz	a5,80206bc0 <lookup_path+0xd2>
        path++;
    80206c56:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80206c58:	0004c783          	lbu	a5,0(s1)
    80206c5c:	ff279ce3          	bne	a5,s2,80206c54 <lookup_path+0x166>
    80206c60:	b785                	j	80206bc0 <lookup_path+0xd2>
    if (parent) {
    80206c62:	000b1763          	bnez	s6,80206c70 <lookup_path+0x182>
    80206c66:	7942                	ld	s2,48(sp)
    80206c68:	7a02                	ld	s4,32(sp)
    80206c6a:	6ba2                	ld	s7,8(sp)
    80206c6c:	6c02                	ld	s8,0(sp)
    80206c6e:	b731                	j	80206b7a <lookup_path+0x8c>
        eput(entry);
    80206c70:	854e                	mv	a0,s3
    80206c72:	00000097          	auipc	ra,0x0
    80206c76:	862080e7          	jalr	-1950(ra) # 802064d4 <eput>
        return NULL;
    80206c7a:	4981                	li	s3,0
    80206c7c:	7942                	ld	s2,48(sp)
    80206c7e:	7a02                	ld	s4,32(sp)
    80206c80:	6ba2                	ld	s7,8(sp)
    80206c82:	6c02                	ld	s8,0(sp)
    80206c84:	bddd                	j	80206b7a <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80206c86:	dff1                	beqz	a5,80206c62 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80206c88:	0004c783          	lbu	a5,0(s1)
    80206c8c:	85a6                	mv	a1,s1
    80206c8e:	b7d9                	j	80206c54 <lookup_path+0x166>

0000000080206c90 <ename>:

struct dirent *ename(char *path)
{
    80206c90:	716d                	addi	sp,sp,-272
    80206c92:	e606                	sd	ra,264(sp)
    80206c94:	e222                	sd	s0,256(sp)
    80206c96:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80206c98:	ef040613          	addi	a2,s0,-272
    80206c9c:	4581                	li	a1,0
    80206c9e:	00000097          	auipc	ra,0x0
    80206ca2:	e50080e7          	jalr	-432(ra) # 80206aee <lookup_path>
}
    80206ca6:	60b2                	ld	ra,264(sp)
    80206ca8:	6412                	ld	s0,256(sp)
    80206caa:	6151                	addi	sp,sp,272
    80206cac:	8082                	ret

0000000080206cae <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80206cae:	1141                	addi	sp,sp,-16
    80206cb0:	e406                	sd	ra,8(sp)
    80206cb2:	e022                	sd	s0,0(sp)
    80206cb4:	0800                	addi	s0,sp,16
    80206cb6:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80206cb8:	4585                	li	a1,1
    80206cba:	00000097          	auipc	ra,0x0
    80206cbe:	e34080e7          	jalr	-460(ra) # 80206aee <lookup_path>
}
    80206cc2:	60a2                	ld	ra,8(sp)
    80206cc4:	6402                	ld	s0,0(sp)
    80206cc6:	0141                	addi	sp,sp,16
    80206cc8:	8082                	ret

0000000080206cca <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80206cca:	1141                	addi	sp,sp,-16
    80206ccc:	e422                	sd	s0,8(sp)
    80206cce:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80206cd0:	00fc37b7          	lui	a5,0xfc3
    80206cd4:	07ba                	slli	a5,a5,0xe
    80206cd6:	4705                	li	a4,1
    80206cd8:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80206cda:	00fc37b7          	lui	a5,0xfc3
    80206cde:	07ba                	slli	a5,a5,0xe
    80206ce0:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80206ce2:	6422                	ld	s0,8(sp)
    80206ce4:	0141                	addi	sp,sp,16
    80206ce6:	8082                	ret

0000000080206ce8 <plicinithart>:

void
plicinithart(void)
{
    80206ce8:	1141                	addi	sp,sp,-16
    80206cea:	e406                	sd	ra,8(sp)
    80206cec:	e022                	sd	s0,0(sp)
    80206cee:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206cf0:	ffffb097          	auipc	ra,0xffffb
    80206cf4:	d72080e7          	jalr	-654(ra) # 80201a62 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    80206cf8:	0085171b          	slliw	a4,a0,0x8
    80206cfc:	01f867b7          	lui	a5,0x1f86
    80206d00:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80206d02:	07b6                	slli	a5,a5,0xd
    80206d04:	97ba                	add	a5,a5,a4
    80206d06:	40200713          	li	a4,1026
    80206d0a:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80206d0e:	00d5151b          	slliw	a0,a0,0xd
    80206d12:	03f0c7b7          	lui	a5,0x3f0c
    80206d16:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206d1a:	07b2                	slli	a5,a5,0xc
    80206d1c:	97aa                	add	a5,a5,a0
    80206d1e:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80206d22:	60a2                	ld	ra,8(sp)
    80206d24:	6402                	ld	s0,0(sp)
    80206d26:	0141                	addi	sp,sp,16
    80206d28:	8082                	ret

0000000080206d2a <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80206d2a:	1141                	addi	sp,sp,-16
    80206d2c:	e406                	sd	ra,8(sp)
    80206d2e:	e022                	sd	s0,0(sp)
    80206d30:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80206d32:	ffffb097          	auipc	ra,0xffffb
    80206d36:	d30080e7          	jalr	-720(ra) # 80201a62 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80206d3a:	00d5151b          	slliw	a0,a0,0xd
    80206d3e:	03f0c7b7          	lui	a5,0x3f0c
    80206d42:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206d46:	07b2                	slli	a5,a5,0xc
    80206d48:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80206d4a:	43c8                	lw	a0,4(a5)
    80206d4c:	60a2                	ld	ra,8(sp)
    80206d4e:	6402                	ld	s0,0(sp)
    80206d50:	0141                	addi	sp,sp,16
    80206d52:	8082                	ret

0000000080206d54 <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80206d54:	1101                	addi	sp,sp,-32
    80206d56:	ec06                	sd	ra,24(sp)
    80206d58:	e822                	sd	s0,16(sp)
    80206d5a:	e426                	sd	s1,8(sp)
    80206d5c:	1000                	addi	s0,sp,32
    80206d5e:	84aa                	mv	s1,a0
  int hart = cpuid();
    80206d60:	ffffb097          	auipc	ra,0xffffb
    80206d64:	d02080e7          	jalr	-766(ra) # 80201a62 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    80206d68:	00d5151b          	slliw	a0,a0,0xd
    80206d6c:	03f0c7b7          	lui	a5,0x3f0c
    80206d70:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80206d74:	07b2                	slli	a5,a5,0xc
    80206d76:	97aa                	add	a5,a5,a0
    80206d78:	c3c4                	sw	s1,4(a5)
  #endif
}
    80206d7a:	60e2                	ld	ra,24(sp)
    80206d7c:	6442                	ld	s0,16(sp)
    80206d7e:	64a2                	ld	s1,8(sp)
    80206d80:	6105                	addi	sp,sp,32
    80206d82:	8082                	ret

0000000080206d84 <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    80206d84:	715d                	addi	sp,sp,-80
    80206d86:	e486                	sd	ra,72(sp)
    80206d88:	e0a2                	sd	s0,64(sp)
    80206d8a:	fc26                	sd	s1,56(sp)
    80206d8c:	f84a                	sd	s2,48(sp)
    80206d8e:	f44e                	sd	s3,40(sp)
    80206d90:	f052                	sd	s4,32(sp)
    80206d92:	0880                	addi	s0,sp,80
    80206d94:	8a2a                	mv	s4,a0
    80206d96:	84ae                	mv	s1,a1
    80206d98:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    80206d9a:	0001f517          	auipc	a0,0x1f
    80206d9e:	e8650513          	addi	a0,a0,-378 # 80225c20 <cons>
    80206da2:	ffffa097          	auipc	ra,0xffffa
    80206da6:	94c080e7          	jalr	-1716(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80206daa:	05305263          	blez	s3,80206dee <consolewrite+0x6a>
    80206dae:	ec56                	sd	s5,24(sp)
    80206db0:	e85a                	sd	s6,16(sp)
    80206db2:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    80206db4:	fbf40b13          	addi	s6,s0,-65
    80206db8:	5afd                	li	s5,-1
    80206dba:	4685                	li	a3,1
    80206dbc:	8626                	mv	a2,s1
    80206dbe:	85d2                	mv	a1,s4
    80206dc0:	855a                	mv	a0,s6
    80206dc2:	ffffb097          	auipc	ra,0xffffb
    80206dc6:	7dc080e7          	jalr	2012(ra) # 8020259e <either_copyin>
    80206dca:	03550463          	beq	a0,s5,80206df2 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80206dce:	fbf44503          	lbu	a0,-65(s0)
    80206dd2:	4581                	li	a1,0
    80206dd4:	4601                	li	a2,0
    80206dd6:	4681                	li	a3,0
    80206dd8:	4885                	li	a7,1
    80206dda:	00000073          	ecall
  for(i = 0; i < n; i++){
    80206dde:	2905                	addiw	s2,s2,1
    80206de0:	0485                	addi	s1,s1,1
    80206de2:	fd299ce3          	bne	s3,s2,80206dba <consolewrite+0x36>
    80206de6:	894e                	mv	s2,s3
    80206de8:	6ae2                	ld	s5,24(sp)
    80206dea:	6b42                	ld	s6,16(sp)
    80206dec:	a029                	j	80206df6 <consolewrite+0x72>
    80206dee:	4901                	li	s2,0
    80206df0:	a019                	j	80206df6 <consolewrite+0x72>
    80206df2:	6ae2                	ld	s5,24(sp)
    80206df4:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    80206df6:	0001f517          	auipc	a0,0x1f
    80206dfa:	e2a50513          	addi	a0,a0,-470 # 80225c20 <cons>
    80206dfe:	ffffa097          	auipc	ra,0xffffa
    80206e02:	944080e7          	jalr	-1724(ra) # 80200742 <release>

  return i;
}
    80206e06:	854a                	mv	a0,s2
    80206e08:	60a6                	ld	ra,72(sp)
    80206e0a:	6406                	ld	s0,64(sp)
    80206e0c:	74e2                	ld	s1,56(sp)
    80206e0e:	7942                	ld	s2,48(sp)
    80206e10:	79a2                	ld	s3,40(sp)
    80206e12:	7a02                	ld	s4,32(sp)
    80206e14:	6161                	addi	sp,sp,80
    80206e16:	8082                	ret

0000000080206e18 <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80206e18:	711d                	addi	sp,sp,-96
    80206e1a:	ec86                	sd	ra,88(sp)
    80206e1c:	e8a2                	sd	s0,80(sp)
    80206e1e:	e4a6                	sd	s1,72(sp)
    80206e20:	e0ca                	sd	s2,64(sp)
    80206e22:	fc4e                	sd	s3,56(sp)
    80206e24:	f852                	sd	s4,48(sp)
    80206e26:	f456                	sd	s5,40(sp)
    80206e28:	f05a                	sd	s6,32(sp)
    80206e2a:	1080                	addi	s0,sp,96
    80206e2c:	8aaa                	mv	s5,a0
    80206e2e:	8a2e                	mv	s4,a1
    80206e30:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80206e32:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    80206e36:	0001f517          	auipc	a0,0x1f
    80206e3a:	dea50513          	addi	a0,a0,-534 # 80225c20 <cons>
    80206e3e:	ffffa097          	auipc	ra,0xffffa
    80206e42:	8b0080e7          	jalr	-1872(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80206e46:	0001f497          	auipc	s1,0x1f
    80206e4a:	dda48493          	addi	s1,s1,-550 # 80225c20 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80206e4e:	0001f917          	auipc	s2,0x1f
    80206e52:	e6a90913          	addi	s2,s2,-406 # 80225cb8 <cons+0x98>
  while(n > 0){
    80206e56:	0d305463          	blez	s3,80206f1e <consoleread+0x106>
    while(cons.r == cons.w){
    80206e5a:	0984a783          	lw	a5,152(s1)
    80206e5e:	09c4a703          	lw	a4,156(s1)
    80206e62:	0af71963          	bne	a4,a5,80206f14 <consoleread+0xfc>
      if(myproc()->killed){
    80206e66:	ffffb097          	auipc	ra,0xffffb
    80206e6a:	c28080e7          	jalr	-984(ra) # 80201a8e <myproc>
    80206e6e:	591c                	lw	a5,48(a0)
    80206e70:	e7ad                	bnez	a5,80206eda <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    80206e72:	85a6                	mv	a1,s1
    80206e74:	854a                	mv	a0,s2
    80206e76:	ffffb097          	auipc	ra,0xffffb
    80206e7a:	49c080e7          	jalr	1180(ra) # 80202312 <sleep>
    while(cons.r == cons.w){
    80206e7e:	0984a783          	lw	a5,152(s1)
    80206e82:	09c4a703          	lw	a4,156(s1)
    80206e86:	fef700e3          	beq	a4,a5,80206e66 <consoleread+0x4e>
    80206e8a:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    80206e8c:	0001f717          	auipc	a4,0x1f
    80206e90:	d9470713          	addi	a4,a4,-620 # 80225c20 <cons>
    80206e94:	0017869b          	addiw	a3,a5,1
    80206e98:	08d72c23          	sw	a3,152(a4)
    80206e9c:	07f7f693          	andi	a3,a5,127
    80206ea0:	9736                	add	a4,a4,a3
    80206ea2:	01874703          	lbu	a4,24(a4)
    80206ea6:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    80206eaa:	4691                	li	a3,4
    80206eac:	04db8a63          	beq	s7,a3,80206f00 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80206eb0:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80206eb4:	4685                	li	a3,1
    80206eb6:	faf40613          	addi	a2,s0,-81
    80206eba:	85d2                	mv	a1,s4
    80206ebc:	8556                	mv	a0,s5
    80206ebe:	ffffb097          	auipc	ra,0xffffb
    80206ec2:	6aa080e7          	jalr	1706(ra) # 80202568 <either_copyout>
    80206ec6:	57fd                	li	a5,-1
    80206ec8:	04f50a63          	beq	a0,a5,80206f1c <consoleread+0x104>
      break;

    dst++;
    80206ecc:	0a05                	addi	s4,s4,1
    --n;
    80206ece:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80206ed0:	47a9                	li	a5,10
    80206ed2:	06fb8163          	beq	s7,a5,80206f34 <consoleread+0x11c>
    80206ed6:	6be2                	ld	s7,24(sp)
    80206ed8:	bfbd                	j	80206e56 <consoleread+0x3e>
        release(&cons.lock);
    80206eda:	0001f517          	auipc	a0,0x1f
    80206ede:	d4650513          	addi	a0,a0,-698 # 80225c20 <cons>
    80206ee2:	ffffa097          	auipc	ra,0xffffa
    80206ee6:	860080e7          	jalr	-1952(ra) # 80200742 <release>
        return -1;
    80206eea:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80206eec:	60e6                	ld	ra,88(sp)
    80206eee:	6446                	ld	s0,80(sp)
    80206ef0:	64a6                	ld	s1,72(sp)
    80206ef2:	6906                	ld	s2,64(sp)
    80206ef4:	79e2                	ld	s3,56(sp)
    80206ef6:	7a42                	ld	s4,48(sp)
    80206ef8:	7aa2                	ld	s5,40(sp)
    80206efa:	7b02                	ld	s6,32(sp)
    80206efc:	6125                	addi	sp,sp,96
    80206efe:	8082                	ret
      if(n < target){
    80206f00:	0009871b          	sext.w	a4,s3
    80206f04:	01677a63          	bgeu	a4,s6,80206f18 <consoleread+0x100>
        cons.r--;
    80206f08:	0001f717          	auipc	a4,0x1f
    80206f0c:	daf72823          	sw	a5,-592(a4) # 80225cb8 <cons+0x98>
    80206f10:	6be2                	ld	s7,24(sp)
    80206f12:	a031                	j	80206f1e <consoleread+0x106>
    80206f14:	ec5e                	sd	s7,24(sp)
    80206f16:	bf9d                	j	80206e8c <consoleread+0x74>
    80206f18:	6be2                	ld	s7,24(sp)
    80206f1a:	a011                	j	80206f1e <consoleread+0x106>
    80206f1c:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80206f1e:	0001f517          	auipc	a0,0x1f
    80206f22:	d0250513          	addi	a0,a0,-766 # 80225c20 <cons>
    80206f26:	ffffa097          	auipc	ra,0xffffa
    80206f2a:	81c080e7          	jalr	-2020(ra) # 80200742 <release>
  return target - n;
    80206f2e:	413b053b          	subw	a0,s6,s3
    80206f32:	bf6d                	j	80206eec <consoleread+0xd4>
    80206f34:	6be2                	ld	s7,24(sp)
    80206f36:	b7e5                	j	80206f1e <consoleread+0x106>

0000000080206f38 <consputc>:
void consputc(int c) {
    80206f38:	1141                	addi	sp,sp,-16
    80206f3a:	e422                	sd	s0,8(sp)
    80206f3c:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80206f3e:	10000793          	li	a5,256
    80206f42:	00f50b63          	beq	a0,a5,80206f58 <consputc+0x20>
    80206f46:	4581                	li	a1,0
    80206f48:	4601                	li	a2,0
    80206f4a:	4681                	li	a3,0
    80206f4c:	4885                	li	a7,1
    80206f4e:	00000073          	ecall
}
    80206f52:	6422                	ld	s0,8(sp)
    80206f54:	0141                	addi	sp,sp,16
    80206f56:	8082                	ret
    80206f58:	4521                	li	a0,8
    80206f5a:	4581                	li	a1,0
    80206f5c:	4601                	li	a2,0
    80206f5e:	4681                	li	a3,0
    80206f60:	4885                	li	a7,1
    80206f62:	00000073          	ecall
    80206f66:	02000513          	li	a0,32
    80206f6a:	00000073          	ecall
    80206f6e:	4521                	li	a0,8
    80206f70:	00000073          	ecall
}
    80206f74:	bff9                	j	80206f52 <consputc+0x1a>

0000000080206f76 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80206f76:	1101                	addi	sp,sp,-32
    80206f78:	ec06                	sd	ra,24(sp)
    80206f7a:	e822                	sd	s0,16(sp)
    80206f7c:	e426                	sd	s1,8(sp)
    80206f7e:	1000                	addi	s0,sp,32
    80206f80:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80206f82:	0001f517          	auipc	a0,0x1f
    80206f86:	c9e50513          	addi	a0,a0,-866 # 80225c20 <cons>
    80206f8a:	ffff9097          	auipc	ra,0xffff9
    80206f8e:	764080e7          	jalr	1892(ra) # 802006ee <acquire>

  switch(c){
    80206f92:	47d5                	li	a5,21
    80206f94:	0af48563          	beq	s1,a5,8020703e <consoleintr+0xc8>
    80206f98:	0297c963          	blt	a5,s1,80206fca <consoleintr+0x54>
    80206f9c:	47a1                	li	a5,8
    80206f9e:	0ef48c63          	beq	s1,a5,80207096 <consoleintr+0x120>
    80206fa2:	47c1                	li	a5,16
    80206fa4:	10f49f63          	bne	s1,a5,802070c2 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    80206fa8:	ffffb097          	auipc	ra,0xffffb
    80206fac:	62a080e7          	jalr	1578(ra) # 802025d2 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80206fb0:	0001f517          	auipc	a0,0x1f
    80206fb4:	c7050513          	addi	a0,a0,-912 # 80225c20 <cons>
    80206fb8:	ffff9097          	auipc	ra,0xffff9
    80206fbc:	78a080e7          	jalr	1930(ra) # 80200742 <release>
}
    80206fc0:	60e2                	ld	ra,24(sp)
    80206fc2:	6442                	ld	s0,16(sp)
    80206fc4:	64a2                	ld	s1,8(sp)
    80206fc6:	6105                	addi	sp,sp,32
    80206fc8:	8082                	ret
  switch(c){
    80206fca:	07f00793          	li	a5,127
    80206fce:	0cf48463          	beq	s1,a5,80207096 <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80206fd2:	0001f717          	auipc	a4,0x1f
    80206fd6:	c4e70713          	addi	a4,a4,-946 # 80225c20 <cons>
    80206fda:	0a072783          	lw	a5,160(a4)
    80206fde:	09872703          	lw	a4,152(a4)
    80206fe2:	9f99                	subw	a5,a5,a4
    80206fe4:	07f00713          	li	a4,127
    80206fe8:	fcf764e3          	bltu	a4,a5,80206fb0 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    80206fec:	47b5                	li	a5,13
    80206fee:	0cf48d63          	beq	s1,a5,802070c8 <consoleintr+0x152>
      consputc(c);
    80206ff2:	8526                	mv	a0,s1
    80206ff4:	00000097          	auipc	ra,0x0
    80206ff8:	f44080e7          	jalr	-188(ra) # 80206f38 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80206ffc:	0001f797          	auipc	a5,0x1f
    80207000:	c2478793          	addi	a5,a5,-988 # 80225c20 <cons>
    80207004:	0a07a703          	lw	a4,160(a5)
    80207008:	0017069b          	addiw	a3,a4,1
    8020700c:	0006861b          	sext.w	a2,a3
    80207010:	0ad7a023          	sw	a3,160(a5)
    80207014:	07f77713          	andi	a4,a4,127
    80207018:	97ba                	add	a5,a5,a4
    8020701a:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    8020701e:	47a9                	li	a5,10
    80207020:	0cf48b63          	beq	s1,a5,802070f6 <consoleintr+0x180>
    80207024:	4791                	li	a5,4
    80207026:	0cf48863          	beq	s1,a5,802070f6 <consoleintr+0x180>
    8020702a:	0001f797          	auipc	a5,0x1f
    8020702e:	c8e7a783          	lw	a5,-882(a5) # 80225cb8 <cons+0x98>
    80207032:	0807879b          	addiw	a5,a5,128
    80207036:	f6f61de3          	bne	a2,a5,80206fb0 <consoleintr+0x3a>
    8020703a:	863e                	mv	a2,a5
    8020703c:	a86d                	j	802070f6 <consoleintr+0x180>
    8020703e:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80207040:	0001f717          	auipc	a4,0x1f
    80207044:	be070713          	addi	a4,a4,-1056 # 80225c20 <cons>
    80207048:	0a072783          	lw	a5,160(a4)
    8020704c:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80207050:	0001f497          	auipc	s1,0x1f
    80207054:	bd048493          	addi	s1,s1,-1072 # 80225c20 <cons>
    while(cons.e != cons.w &&
    80207058:	4929                	li	s2,10
    8020705a:	02f70a63          	beq	a4,a5,8020708e <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    8020705e:	37fd                	addiw	a5,a5,-1
    80207060:	07f7f713          	andi	a4,a5,127
    80207064:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    80207066:	01874703          	lbu	a4,24(a4)
    8020706a:	03270463          	beq	a4,s2,80207092 <consoleintr+0x11c>
      cons.e--;
    8020706e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80207072:	10000513          	li	a0,256
    80207076:	00000097          	auipc	ra,0x0
    8020707a:	ec2080e7          	jalr	-318(ra) # 80206f38 <consputc>
    while(cons.e != cons.w &&
    8020707e:	0a04a783          	lw	a5,160(s1)
    80207082:	09c4a703          	lw	a4,156(s1)
    80207086:	fcf71ce3          	bne	a4,a5,8020705e <consoleintr+0xe8>
    8020708a:	6902                	ld	s2,0(sp)
    8020708c:	b715                	j	80206fb0 <consoleintr+0x3a>
    8020708e:	6902                	ld	s2,0(sp)
    80207090:	b705                	j	80206fb0 <consoleintr+0x3a>
    80207092:	6902                	ld	s2,0(sp)
    80207094:	bf31                	j	80206fb0 <consoleintr+0x3a>
    if(cons.e != cons.w){
    80207096:	0001f717          	auipc	a4,0x1f
    8020709a:	b8a70713          	addi	a4,a4,-1142 # 80225c20 <cons>
    8020709e:	0a072783          	lw	a5,160(a4)
    802070a2:	09c72703          	lw	a4,156(a4)
    802070a6:	f0f705e3          	beq	a4,a5,80206fb0 <consoleintr+0x3a>
      cons.e--;
    802070aa:	37fd                	addiw	a5,a5,-1
    802070ac:	0001f717          	auipc	a4,0x1f
    802070b0:	c0f72a23          	sw	a5,-1004(a4) # 80225cc0 <cons+0xa0>
      consputc(BACKSPACE);
    802070b4:	10000513          	li	a0,256
    802070b8:	00000097          	auipc	ra,0x0
    802070bc:	e80080e7          	jalr	-384(ra) # 80206f38 <consputc>
    802070c0:	bdc5                	j	80206fb0 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802070c2:	ee0487e3          	beqz	s1,80206fb0 <consoleintr+0x3a>
    802070c6:	b731                	j	80206fd2 <consoleintr+0x5c>
      consputc(c);
    802070c8:	4529                	li	a0,10
    802070ca:	00000097          	auipc	ra,0x0
    802070ce:	e6e080e7          	jalr	-402(ra) # 80206f38 <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    802070d2:	0001f797          	auipc	a5,0x1f
    802070d6:	b4e78793          	addi	a5,a5,-1202 # 80225c20 <cons>
    802070da:	0a07a703          	lw	a4,160(a5)
    802070de:	0017069b          	addiw	a3,a4,1
    802070e2:	0006861b          	sext.w	a2,a3
    802070e6:	0ad7a023          	sw	a3,160(a5)
    802070ea:	07f77713          	andi	a4,a4,127
    802070ee:	97ba                	add	a5,a5,a4
    802070f0:	4729                	li	a4,10
    802070f2:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    802070f6:	0001f797          	auipc	a5,0x1f
    802070fa:	bcc7a323          	sw	a2,-1082(a5) # 80225cbc <cons+0x9c>
        wakeup(&cons.r);
    802070fe:	0001f517          	auipc	a0,0x1f
    80207102:	bba50513          	addi	a0,a0,-1094 # 80225cb8 <cons+0x98>
    80207106:	ffffb097          	auipc	ra,0xffffb
    8020710a:	388080e7          	jalr	904(ra) # 8020248e <wakeup>
    8020710e:	b54d                	j	80206fb0 <consoleintr+0x3a>

0000000080207110 <consoleinit>:

void
consoleinit(void)
{
    80207110:	1101                	addi	sp,sp,-32
    80207112:	ec06                	sd	ra,24(sp)
    80207114:	e822                	sd	s0,16(sp)
    80207116:	e426                	sd	s1,8(sp)
    80207118:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    8020711a:	0001f497          	auipc	s1,0x1f
    8020711e:	b0648493          	addi	s1,s1,-1274 # 80225c20 <cons>
    80207122:	00003597          	auipc	a1,0x3
    80207126:	b9e58593          	addi	a1,a1,-1122 # 80209cc0 <etext+0xcc0>
    8020712a:	8526                	mv	a0,s1
    8020712c:	ffff9097          	auipc	ra,0xffff9
    80207130:	57e080e7          	jalr	1406(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    80207134:	0804ac23          	sw	zero,152(s1)
    80207138:	0804ae23          	sw	zero,156(s1)
    8020713c:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80207140:	00008797          	auipc	a5,0x8
    80207144:	b407b783          	ld	a5,-1216(a5) # 8020ec80 <_GLOBAL_OFFSET_TABLE_+0x58>
    80207148:	00000717          	auipc	a4,0x0
    8020714c:	cd070713          	addi	a4,a4,-816 # 80206e18 <consoleread>
    80207150:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80207152:	00000717          	auipc	a4,0x0
    80207156:	c3270713          	addi	a4,a4,-974 # 80206d84 <consolewrite>
    8020715a:	ef98                	sd	a4,24(a5)
}
    8020715c:	60e2                	ld	ra,24(sp)
    8020715e:	6442                	ld	s0,16(sp)
    80207160:	64a2                	ld	s1,8(sp)
    80207162:	6105                	addi	sp,sp,32
    80207164:	8082                	ret

0000000080207166 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80207166:	1141                	addi	sp,sp,-16
    80207168:	e406                	sd	ra,8(sp)
    8020716a:	e022                	sd	s0,0(sp)
    8020716c:	0800                	addi	s0,sp,16
  if(i >= NUM)
    8020716e:	479d                	li	a5,7
    80207170:	04a7cb63          	blt	a5,a0,802071c6 <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    80207174:	0001f717          	auipc	a4,0x1f
    80207178:	e8c70713          	addi	a4,a4,-372 # 80226000 <disk>
    8020717c:	972a                	add	a4,a4,a0
    8020717e:	6789                	lui	a5,0x2
    80207180:	97ba                	add	a5,a5,a4
    80207182:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    80207186:	eba1                	bnez	a5,802071d6 <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    80207188:	00451713          	slli	a4,a0,0x4
    8020718c:	00021797          	auipc	a5,0x21
    80207190:	e747b783          	ld	a5,-396(a5) # 80228000 <disk+0x2000>
    80207194:	97ba                	add	a5,a5,a4
    80207196:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    8020719a:	0001f717          	auipc	a4,0x1f
    8020719e:	e6670713          	addi	a4,a4,-410 # 80226000 <disk>
    802071a2:	972a                	add	a4,a4,a0
    802071a4:	6789                	lui	a5,0x2
    802071a6:	97ba                	add	a5,a5,a4
    802071a8:	4705                	li	a4,1
    802071aa:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802071ae:	00021517          	auipc	a0,0x21
    802071b2:	e6a50513          	addi	a0,a0,-406 # 80228018 <disk+0x2018>
    802071b6:	ffffb097          	auipc	ra,0xffffb
    802071ba:	2d8080e7          	jalr	728(ra) # 8020248e <wakeup>
}
    802071be:	60a2                	ld	ra,8(sp)
    802071c0:	6402                	ld	s0,0(sp)
    802071c2:	0141                	addi	sp,sp,16
    802071c4:	8082                	ret
    panic("virtio_disk_intr 1");
    802071c6:	00003517          	auipc	a0,0x3
    802071ca:	b0250513          	addi	a0,a0,-1278 # 80209cc8 <etext+0xcc8>
    802071ce:	ffff9097          	auipc	ra,0xffff9
    802071d2:	f76080e7          	jalr	-138(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    802071d6:	00003517          	auipc	a0,0x3
    802071da:	b0a50513          	addi	a0,a0,-1270 # 80209ce0 <etext+0xce0>
    802071de:	ffff9097          	auipc	ra,0xffff9
    802071e2:	f66080e7          	jalr	-154(ra) # 80200144 <panic>

00000000802071e6 <virtio_disk_init>:
{
    802071e6:	1141                	addi	sp,sp,-16
    802071e8:	e406                	sd	ra,8(sp)
    802071ea:	e022                	sd	s0,0(sp)
    802071ec:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    802071ee:	00003597          	auipc	a1,0x3
    802071f2:	b0a58593          	addi	a1,a1,-1270 # 80209cf8 <etext+0xcf8>
    802071f6:	00021517          	auipc	a0,0x21
    802071fa:	eb250513          	addi	a0,a0,-334 # 802280a8 <disk+0x20a8>
    802071fe:	ffff9097          	auipc	ra,0xffff9
    80207202:	4ac080e7          	jalr	1196(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80207206:	03f107b7          	lui	a5,0x3f10
    8020720a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020720c:	07b2                	slli	a5,a5,0xc
    8020720e:	4398                	lw	a4,0(a5)
    80207210:	2701                	sext.w	a4,a4
    80207212:	747277b7          	lui	a5,0x74727
    80207216:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    8020721a:	12f71563          	bne	a4,a5,80207344 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    8020721e:	03f107b7          	lui	a5,0x3f10
    80207222:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207224:	07b2                	slli	a5,a5,0xc
    80207226:	0791                	addi	a5,a5,4
    80207228:	439c                	lw	a5,0(a5)
    8020722a:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020722c:	4705                	li	a4,1
    8020722e:	10e79b63          	bne	a5,a4,80207344 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207232:	03f107b7          	lui	a5,0x3f10
    80207236:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207238:	07b2                	slli	a5,a5,0xc
    8020723a:	07a1                	addi	a5,a5,8
    8020723c:	439c                	lw	a5,0(a5)
    8020723e:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80207240:	4709                	li	a4,2
    80207242:	10e79163          	bne	a5,a4,80207344 <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    80207246:	03f107b7          	lui	a5,0x3f10
    8020724a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020724c:	07b2                	slli	a5,a5,0xc
    8020724e:	47d8                	lw	a4,12(a5)
    80207250:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80207252:	554d47b7          	lui	a5,0x554d4
    80207256:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    8020725a:	0ef71563          	bne	a4,a5,80207344 <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    8020725e:	03f107b7          	lui	a5,0x3f10
    80207262:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207264:	07b2                	slli	a5,a5,0xc
    80207266:	4705                	li	a4,1
    80207268:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020726a:	470d                	li	a4,3
    8020726c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    8020726e:	03f10737          	lui	a4,0x3f10
    80207272:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207274:	0732                	slli	a4,a4,0xc
    80207276:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80207278:	c7ffe737          	lui	a4,0xc7ffe
    8020727c:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dd575f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80207280:	8ef9                	and	a3,a3,a4
    80207282:	03f10737          	lui	a4,0x3f10
    80207286:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    80207288:	0732                	slli	a4,a4,0xc
    8020728a:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    8020728c:	472d                	li	a4,11
    8020728e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80207290:	473d                	li	a4,15
    80207292:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    80207294:	03f107b7          	lui	a5,0x3f10
    80207298:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020729a:	07b2                	slli	a5,a5,0xc
    8020729c:	6705                	lui	a4,0x1
    8020729e:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802072a0:	03f107b7          	lui	a5,0x3f10
    802072a4:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802072a6:	07b2                	slli	a5,a5,0xc
    802072a8:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802072ac:	03f107b7          	lui	a5,0x3f10
    802072b0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802072b2:	07b2                	slli	a5,a5,0xc
    802072b4:	03478793          	addi	a5,a5,52
    802072b8:	439c                	lw	a5,0(a5)
    802072ba:	2781                	sext.w	a5,a5
  if(max == 0)
    802072bc:	cfc1                	beqz	a5,80207354 <virtio_disk_init+0x16e>
  if(max < NUM)
    802072be:	471d                	li	a4,7
    802072c0:	0af77263          	bgeu	a4,a5,80207364 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    802072c4:	03f107b7          	lui	a5,0x3f10
    802072c8:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802072ca:	07b2                	slli	a5,a5,0xc
    802072cc:	4721                	li	a4,8
    802072ce:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    802072d0:	6609                	lui	a2,0x2
    802072d2:	4581                	li	a1,0
    802072d4:	0001f517          	auipc	a0,0x1f
    802072d8:	d2c50513          	addi	a0,a0,-724 # 80226000 <disk>
    802072dc:	ffff9097          	auipc	ra,0xffff9
    802072e0:	4ae080e7          	jalr	1198(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    802072e4:	0001f697          	auipc	a3,0x1f
    802072e8:	d1c68693          	addi	a3,a3,-740 # 80226000 <disk>
    802072ec:	00c6d713          	srli	a4,a3,0xc
    802072f0:	2701                	sext.w	a4,a4
    802072f2:	03f107b7          	lui	a5,0x3f10
    802072f6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802072f8:	07b2                	slli	a5,a5,0xc
    802072fa:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    802072fc:	00021797          	auipc	a5,0x21
    80207300:	d0478793          	addi	a5,a5,-764 # 80228000 <disk+0x2000>
    80207304:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    80207306:	0001f717          	auipc	a4,0x1f
    8020730a:	d7a70713          	addi	a4,a4,-646 # 80226080 <disk+0x80>
    8020730e:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80207310:	00020717          	auipc	a4,0x20
    80207314:	cf070713          	addi	a4,a4,-784 # 80227000 <disk+0x1000>
    80207318:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    8020731a:	4705                	li	a4,1
    8020731c:	00e78c23          	sb	a4,24(a5)
    80207320:	00e78ca3          	sb	a4,25(a5)
    80207324:	00e78d23          	sb	a4,26(a5)
    80207328:	00e78da3          	sb	a4,27(a5)
    8020732c:	00e78e23          	sb	a4,28(a5)
    80207330:	00e78ea3          	sb	a4,29(a5)
    80207334:	00e78f23          	sb	a4,30(a5)
    80207338:	00e78fa3          	sb	a4,31(a5)
}
    8020733c:	60a2                	ld	ra,8(sp)
    8020733e:	6402                	ld	s0,0(sp)
    80207340:	0141                	addi	sp,sp,16
    80207342:	8082                	ret
    panic("could not find virtio disk");
    80207344:	00003517          	auipc	a0,0x3
    80207348:	9c450513          	addi	a0,a0,-1596 # 80209d08 <etext+0xd08>
    8020734c:	ffff9097          	auipc	ra,0xffff9
    80207350:	df8080e7          	jalr	-520(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    80207354:	00003517          	auipc	a0,0x3
    80207358:	9d450513          	addi	a0,a0,-1580 # 80209d28 <etext+0xd28>
    8020735c:	ffff9097          	auipc	ra,0xffff9
    80207360:	de8080e7          	jalr	-536(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    80207364:	00003517          	auipc	a0,0x3
    80207368:	9e450513          	addi	a0,a0,-1564 # 80209d48 <etext+0xd48>
    8020736c:	ffff9097          	auipc	ra,0xffff9
    80207370:	dd8080e7          	jalr	-552(ra) # 80200144 <panic>

0000000080207374 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80207374:	7119                	addi	sp,sp,-128
    80207376:	fc86                	sd	ra,120(sp)
    80207378:	f8a2                	sd	s0,112(sp)
    8020737a:	f4a6                	sd	s1,104(sp)
    8020737c:	f0ca                	sd	s2,96(sp)
    8020737e:	ecce                	sd	s3,88(sp)
    80207380:	e8d2                	sd	s4,80(sp)
    80207382:	e4d6                	sd	s5,72(sp)
    80207384:	e0da                	sd	s6,64(sp)
    80207386:	fc5e                	sd	s7,56(sp)
    80207388:	f862                	sd	s8,48(sp)
    8020738a:	f466                	sd	s9,40(sp)
    8020738c:	0100                	addi	s0,sp,128
    8020738e:	8a2a                	mv	s4,a0
    80207390:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    80207392:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    80207396:	00021517          	auipc	a0,0x21
    8020739a:	d1250513          	addi	a0,a0,-750 # 802280a8 <disk+0x20a8>
    8020739e:	ffff9097          	auipc	ra,0xffff9
    802073a2:	350080e7          	jalr	848(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    802073a6:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    802073a8:	44a1                	li	s1,8
      disk.free[i] = 0;
    802073aa:	0001fb97          	auipc	s7,0x1f
    802073ae:	c56b8b93          	addi	s7,s7,-938 # 80226000 <disk>
    802073b2:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    802073b4:	4a8d                	li	s5,3
    802073b6:	a88d                	j	80207428 <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    802073b8:	00fb8733          	add	a4,s7,a5
    802073bc:	975a                	add	a4,a4,s6
    802073be:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    802073c2:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    802073c4:	0207c563          	bltz	a5,802073ee <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    802073c8:	2905                	addiw	s2,s2,1
    802073ca:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    802073cc:	19590f63          	beq	s2,s5,8020756a <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    802073d0:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    802073d2:	00021717          	auipc	a4,0x21
    802073d6:	c4670713          	addi	a4,a4,-954 # 80228018 <disk+0x2018>
    802073da:	87ce                	mv	a5,s3
    if(disk.free[i]){
    802073dc:	00074683          	lbu	a3,0(a4)
    802073e0:	fee1                	bnez	a3,802073b8 <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    802073e2:	2785                	addiw	a5,a5,1
    802073e4:	0705                	addi	a4,a4,1
    802073e6:	fe979be3          	bne	a5,s1,802073dc <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    802073ea:	57fd                	li	a5,-1
    802073ec:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    802073ee:	03205163          	blez	s2,80207410 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    802073f2:	f9042503          	lw	a0,-112(s0)
    802073f6:	00000097          	auipc	ra,0x0
    802073fa:	d70080e7          	jalr	-656(ra) # 80207166 <free_desc>
      for(int j = 0; j < i; j++)
    802073fe:	4785                	li	a5,1
    80207400:	0127d863          	bge	a5,s2,80207410 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80207404:	f9442503          	lw	a0,-108(s0)
    80207408:	00000097          	auipc	ra,0x0
    8020740c:	d5e080e7          	jalr	-674(ra) # 80207166 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80207410:	00021597          	auipc	a1,0x21
    80207414:	c9858593          	addi	a1,a1,-872 # 802280a8 <disk+0x20a8>
    80207418:	00021517          	auipc	a0,0x21
    8020741c:	c0050513          	addi	a0,a0,-1024 # 80228018 <disk+0x2018>
    80207420:	ffffb097          	auipc	ra,0xffffb
    80207424:	ef2080e7          	jalr	-270(ra) # 80202312 <sleep>
  for(int i = 0; i < 3; i++){
    80207428:	f9040613          	addi	a2,s0,-112
    8020742c:	894e                	mv	s2,s3
    8020742e:	b74d                	j	802073d0 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80207430:	00021717          	auipc	a4,0x21
    80207434:	bd073703          	ld	a4,-1072(a4) # 80228000 <disk+0x2000>
    80207438:	973e                	add	a4,a4,a5
    8020743a:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    8020743e:	0001f517          	auipc	a0,0x1f
    80207442:	bc250513          	addi	a0,a0,-1086 # 80226000 <disk>
    80207446:	00021717          	auipc	a4,0x21
    8020744a:	bba70713          	addi	a4,a4,-1094 # 80228000 <disk+0x2000>
    8020744e:	6314                	ld	a3,0(a4)
    80207450:	96be                	add	a3,a3,a5
    80207452:	00c6d603          	lhu	a2,12(a3)
    80207456:	00166613          	ori	a2,a2,1
    8020745a:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    8020745e:	f9842683          	lw	a3,-104(s0)
    80207462:	6310                	ld	a2,0(a4)
    80207464:	97b2                	add	a5,a5,a2
    80207466:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    8020746a:	20048613          	addi	a2,s1,512
    8020746e:	0612                	slli	a2,a2,0x4
    80207470:	962a                	add	a2,a2,a0
    80207472:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80207476:	00469793          	slli	a5,a3,0x4
    8020747a:	630c                	ld	a1,0(a4)
    8020747c:	95be                	add	a1,a1,a5
    8020747e:	6689                	lui	a3,0x2
    80207480:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    80207484:	96ce                	add	a3,a3,s3
    80207486:	96aa                	add	a3,a3,a0
    80207488:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    8020748a:	6314                	ld	a3,0(a4)
    8020748c:	96be                	add	a3,a3,a5
    8020748e:	4585                	li	a1,1
    80207490:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80207492:	6314                	ld	a3,0(a4)
    80207494:	96be                	add	a3,a3,a5
    80207496:	4509                	li	a0,2
    80207498:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    8020749c:	6314                	ld	a3,0(a4)
    8020749e:	97b6                	add	a5,a5,a3
    802074a0:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    802074a4:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    802074a8:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    802074ac:	6714                	ld	a3,8(a4)
    802074ae:	0026d783          	lhu	a5,2(a3)
    802074b2:	8b9d                	andi	a5,a5,7
    802074b4:	0789                	addi	a5,a5,2
    802074b6:	0786                	slli	a5,a5,0x1
    802074b8:	96be                	add	a3,a3,a5
    802074ba:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    802074be:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    802074c2:	6718                	ld	a4,8(a4)
    802074c4:	00275783          	lhu	a5,2(a4)
    802074c8:	2785                	addiw	a5,a5,1
    802074ca:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    802074ce:	03f107b7          	lui	a5,0x3f10
    802074d2:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802074d4:	07b2                	slli	a5,a5,0xc
    802074d6:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    802074da:	004a2783          	lw	a5,4(s4)
    802074de:	02b79163          	bne	a5,a1,80207500 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    802074e2:	00021917          	auipc	s2,0x21
    802074e6:	bc690913          	addi	s2,s2,-1082 # 802280a8 <disk+0x20a8>
  while(b->disk == 1) {
    802074ea:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    802074ec:	85ca                	mv	a1,s2
    802074ee:	8552                	mv	a0,s4
    802074f0:	ffffb097          	auipc	ra,0xffffb
    802074f4:	e22080e7          	jalr	-478(ra) # 80202312 <sleep>
  while(b->disk == 1) {
    802074f8:	004a2783          	lw	a5,4(s4)
    802074fc:	fe9788e3          	beq	a5,s1,802074ec <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    80207500:	f9042483          	lw	s1,-112(s0)
    80207504:	20048713          	addi	a4,s1,512
    80207508:	0712                	slli	a4,a4,0x4
    8020750a:	0001f797          	auipc	a5,0x1f
    8020750e:	af678793          	addi	a5,a5,-1290 # 80226000 <disk>
    80207512:	97ba                	add	a5,a5,a4
    80207514:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207518:	00021917          	auipc	s2,0x21
    8020751c:	ae890913          	addi	s2,s2,-1304 # 80228000 <disk+0x2000>
    80207520:	a019                	j	80207526 <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    80207522:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    80207526:	8526                	mv	a0,s1
    80207528:	00000097          	auipc	ra,0x0
    8020752c:	c3e080e7          	jalr	-962(ra) # 80207166 <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80207530:	0492                	slli	s1,s1,0x4
    80207532:	00093783          	ld	a5,0(s2)
    80207536:	97a6                	add	a5,a5,s1
    80207538:	00c7d703          	lhu	a4,12(a5)
    8020753c:	8b05                	andi	a4,a4,1
    8020753e:	f375                	bnez	a4,80207522 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80207540:	00021517          	auipc	a0,0x21
    80207544:	b6850513          	addi	a0,a0,-1176 # 802280a8 <disk+0x20a8>
    80207548:	ffff9097          	auipc	ra,0xffff9
    8020754c:	1fa080e7          	jalr	506(ra) # 80200742 <release>
}
    80207550:	70e6                	ld	ra,120(sp)
    80207552:	7446                	ld	s0,112(sp)
    80207554:	74a6                	ld	s1,104(sp)
    80207556:	7906                	ld	s2,96(sp)
    80207558:	69e6                	ld	s3,88(sp)
    8020755a:	6a46                	ld	s4,80(sp)
    8020755c:	6aa6                	ld	s5,72(sp)
    8020755e:	6b06                	ld	s6,64(sp)
    80207560:	7be2                	ld	s7,56(sp)
    80207562:	7c42                	ld	s8,48(sp)
    80207564:	7ca2                	ld	s9,40(sp)
    80207566:	6109                	addi	sp,sp,128
    80207568:	8082                	ret
  if(write)
    8020756a:	018037b3          	snez	a5,s8
    8020756e:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    80207572:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    80207576:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    8020757a:	ffffa097          	auipc	ra,0xffffa
    8020757e:	514080e7          	jalr	1300(ra) # 80201a8e <myproc>
    80207582:	f9042483          	lw	s1,-112(s0)
    80207586:	00449993          	slli	s3,s1,0x4
    8020758a:	00021917          	auipc	s2,0x21
    8020758e:	a7690913          	addi	s2,s2,-1418 # 80228000 <disk+0x2000>
    80207592:	00093a83          	ld	s5,0(s2)
    80207596:	9ace                	add	s5,s5,s3
    80207598:	f8040593          	addi	a1,s0,-128
    8020759c:	6d28                	ld	a0,88(a0)
    8020759e:	ffff9097          	auipc	ra,0xffff9
    802075a2:	672080e7          	jalr	1650(ra) # 80200c10 <kwalkaddr>
    802075a6:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    802075aa:	00093783          	ld	a5,0(s2)
    802075ae:	97ce                	add	a5,a5,s3
    802075b0:	4741                	li	a4,16
    802075b2:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    802075b4:	00093783          	ld	a5,0(s2)
    802075b8:	97ce                	add	a5,a5,s3
    802075ba:	4705                	li	a4,1
    802075bc:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    802075c0:	f9442783          	lw	a5,-108(s0)
    802075c4:	00093703          	ld	a4,0(s2)
    802075c8:	974e                	add	a4,a4,s3
    802075ca:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    802075ce:	0792                	slli	a5,a5,0x4
    802075d0:	00093703          	ld	a4,0(s2)
    802075d4:	973e                	add	a4,a4,a5
    802075d6:	058a0693          	addi	a3,s4,88
    802075da:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    802075dc:	00093703          	ld	a4,0(s2)
    802075e0:	973e                	add	a4,a4,a5
    802075e2:	20000693          	li	a3,512
    802075e6:	c714                	sw	a3,8(a4)
  if(write)
    802075e8:	e40c14e3          	bnez	s8,80207430 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    802075ec:	00021717          	auipc	a4,0x21
    802075f0:	a1473703          	ld	a4,-1516(a4) # 80228000 <disk+0x2000>
    802075f4:	973e                	add	a4,a4,a5
    802075f6:	4689                	li	a3,2
    802075f8:	00d71623          	sh	a3,12(a4)
    802075fc:	b589                	j	8020743e <virtio_disk_rw+0xca>

00000000802075fe <virtio_disk_intr>:

void
virtio_disk_intr()
{
    802075fe:	1101                	addi	sp,sp,-32
    80207600:	ec06                	sd	ra,24(sp)
    80207602:	e822                	sd	s0,16(sp)
    80207604:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80207606:	00021517          	auipc	a0,0x21
    8020760a:	aa250513          	addi	a0,a0,-1374 # 802280a8 <disk+0x20a8>
    8020760e:	ffff9097          	auipc	ra,0xffff9
    80207612:	0e0080e7          	jalr	224(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    80207616:	00021717          	auipc	a4,0x21
    8020761a:	9ea70713          	addi	a4,a4,-1558 # 80228000 <disk+0x2000>
    8020761e:	02075783          	lhu	a5,32(a4)
    80207622:	6b18                	ld	a4,16(a4)
    80207624:	00275683          	lhu	a3,2(a4)
    80207628:	8ebd                	xor	a3,a3,a5
    8020762a:	8a9d                	andi	a3,a3,7
    8020762c:	ceb9                	beqz	a3,8020768a <virtio_disk_intr+0x8c>
    8020762e:	e426                	sd	s1,8(sp)
    80207630:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80207632:	0001f917          	auipc	s2,0x1f
    80207636:	9ce90913          	addi	s2,s2,-1586 # 80226000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020763a:	00021497          	auipc	s1,0x21
    8020763e:	9c648493          	addi	s1,s1,-1594 # 80228000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80207642:	078e                	slli	a5,a5,0x3
    80207644:	973e                	add	a4,a4,a5
    80207646:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    80207648:	20078713          	addi	a4,a5,512
    8020764c:	0712                	slli	a4,a4,0x4
    8020764e:	974a                	add	a4,a4,s2
    80207650:	03074703          	lbu	a4,48(a4)
    80207654:	e335                	bnez	a4,802076b8 <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    80207656:	20078793          	addi	a5,a5,512
    8020765a:	0792                	slli	a5,a5,0x4
    8020765c:	97ca                	add	a5,a5,s2
    8020765e:	7798                	ld	a4,40(a5)
    80207660:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    80207664:	7788                	ld	a0,40(a5)
    80207666:	ffffb097          	auipc	ra,0xffffb
    8020766a:	e28080e7          	jalr	-472(ra) # 8020248e <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    8020766e:	0204d783          	lhu	a5,32(s1)
    80207672:	2785                	addiw	a5,a5,1
    80207674:	8b9d                	andi	a5,a5,7
    80207676:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    8020767a:	6898                	ld	a4,16(s1)
    8020767c:	00275683          	lhu	a3,2(a4)
    80207680:	8a9d                	andi	a3,a3,7
    80207682:	fcf690e3          	bne	a3,a5,80207642 <virtio_disk_intr+0x44>
    80207686:	64a2                	ld	s1,8(sp)
    80207688:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    8020768a:	03f107b7          	lui	a5,0x3f10
    8020768e:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80207690:	07b2                	slli	a5,a5,0xc
    80207692:	53b8                	lw	a4,96(a5)
    80207694:	8b0d                	andi	a4,a4,3
    80207696:	03f107b7          	lui	a5,0x3f10
    8020769a:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020769c:	07b2                	slli	a5,a5,0xc
    8020769e:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    802076a0:	00021517          	auipc	a0,0x21
    802076a4:	a0850513          	addi	a0,a0,-1528 # 802280a8 <disk+0x20a8>
    802076a8:	ffff9097          	auipc	ra,0xffff9
    802076ac:	09a080e7          	jalr	154(ra) # 80200742 <release>
}
    802076b0:	60e2                	ld	ra,24(sp)
    802076b2:	6442                	ld	s0,16(sp)
    802076b4:	6105                	addi	sp,sp,32
    802076b6:	8082                	ret
      panic("virtio_disk_intr status");
    802076b8:	00002517          	auipc	a0,0x2
    802076bc:	6b050513          	addi	a0,a0,1712 # 80209d68 <etext+0xd68>
    802076c0:	ffff9097          	auipc	ra,0xffff9
    802076c4:	a84080e7          	jalr	-1404(ra) # 80200144 <panic>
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
