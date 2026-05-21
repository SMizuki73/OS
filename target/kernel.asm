
target/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080200000 <_entry>:
    80200000:	00150293          	addi	t0,a0,1
    80200004:	02ba                	slli	t0,t0,0xe
    80200006:	00012117          	auipc	sp,0x12
    8020000a:	f9a13103          	ld	sp,-102(sp) # 80211fa0 <_GLOBAL_OFFSET_TABLE_+0x50>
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
    80200038:	e4c60613          	addi	a2,a2,-436 # 8020ae80 <digits>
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
    8020009a:	1d8080e7          	jalr	472(ra) # 8020826e <consputc>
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
    802000d0:	1a2080e7          	jalr	418(ra) # 8020826e <consputc>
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
    802001f0:	c94a8a93          	addi	s5,s5,-876 # 8020ae80 <digits>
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
    80200236:	03c080e7          	jalr	60(ra) # 8020826e <consputc>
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
    802002ca:	fa8080e7          	jalr	-88(ra) # 8020826e <consputc>
  consputc('x');
    802002ce:	07800513          	li	a0,120
    802002d2:	00008097          	auipc	ra,0x8
    802002d6:	f9c080e7          	jalr	-100(ra) # 8020826e <consputc>
    802002da:	84e6                	mv	s1,s9
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    802002dc:	03c95793          	srli	a5,s2,0x3c
    802002e0:	97d6                	add	a5,a5,s5
    802002e2:	0007c503          	lbu	a0,0(a5)
    802002e6:	00008097          	auipc	ra,0x8
    802002ea:	f88080e7          	jalr	-120(ra) # 8020826e <consputc>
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
    80200310:	f62080e7          	jalr	-158(ra) # 8020826e <consputc>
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
    80200332:	f40080e7          	jalr	-192(ra) # 8020826e <consputc>
      break;
    80200336:	b711                	j	8020023a <printf+0xac>
      consputc('%');
    80200338:	855a                	mv	a0,s6
    8020033a:	00008097          	auipc	ra,0x8
    8020033e:	f34080e7          	jalr	-204(ra) # 8020826e <consputc>
      consputc(c);
    80200342:	8526                	mv	a0,s1
    80200344:	00008097          	auipc	ra,0x8
    80200348:	f2a080e7          	jalr	-214(ra) # 8020826e <consputc>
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
    8020047c:	00012797          	auipc	a5,0x12
    80200480:	afc7b783          	ld	a5,-1284(a5) # 80211f78 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200568:	00012517          	auipc	a0,0x12
    8020056c:	a1053503          	ld	a0,-1520(a0) # 80211f78 <_GLOBAL_OFFSET_TABLE_+0x28>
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
    80200a32:	042080e7          	jalr	66(ra) # 80202a70 <trapinithart>
    plicinithart();  // ask PLIC for device interrupts
    80200a36:	00007097          	auipc	ra,0x7
    80200a3a:	5e8080e7          	jalr	1512(ra) # 8020801e <plicinithart>
    printf("hart 1 init done\n");
    80200a3e:	0000a517          	auipc	a0,0xa
    80200a42:	9aa50513          	addi	a0,a0,-1622 # 8020a3e8 <etext+0x3e8>
    80200a46:	fffff097          	auipc	ra,0xfffff
    80200a4a:	748080e7          	jalr	1864(ra) # 8020018e <printf>
  }
  scheduler();
    80200a4e:	00001097          	auipc	ra,0x1
    80200a52:	7d6080e7          	jalr	2006(ra) # 80202224 <scheduler>
    consoleinit();
    80200a56:	00008097          	auipc	ra,0x8
    80200a5a:	9f0080e7          	jalr	-1552(ra) # 80208446 <consoleinit>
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
    80200a8a:	a58080e7          	jalr	-1448(ra) # 802064de <timerinit>
    trapinithart();  // install kernel trap vector, including interrupt handler
    80200a8e:	00002097          	auipc	ra,0x2
    80200a92:	fe2080e7          	jalr	-30(ra) # 80202a70 <trapinithart>
    procinit();
    80200a96:	00001097          	auipc	ra,0x1
    80200a9a:	0e4080e7          	jalr	228(ra) # 80201b7a <procinit>
    plicinit();
    80200a9e:	00007097          	auipc	ra,0x7
    80200aa2:	562080e7          	jalr	1378(ra) # 80208000 <plicinit>
    plicinithart();
    80200aa6:	00007097          	auipc	ra,0x7
    80200aaa:	578080e7          	jalr	1400(ra) # 8020801e <plicinithart>
    disk_init();
    80200aae:	00006097          	auipc	ra,0x6
    80200ab2:	acc080e7          	jalr	-1332(ra) # 8020657a <disk_init>
    binit();         // buffer cache
    80200ab6:	00003097          	auipc	ra,0x3
    80200aba:	410080e7          	jalr	1040(ra) # 80203ec6 <binit>
    fileinit();      // file table
    80200abe:	00004097          	auipc	ra,0x4
    80200ac2:	812080e7          	jalr	-2030(ra) # 802042d0 <fileinit>
    userinit();      // first user process
    80200ac6:	00001097          	auipc	ra,0x1
    80200aca:	478080e7          	jalr	1144(ra) # 80201f3e <userinit>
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
    80200de4:	00011497          	auipc	s1,0x11
    80200de8:	18c4b483          	ld	s1,396(s1) # 80211f70 <_GLOBAL_OFFSET_TABLE_+0x20>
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
    80200e20:	00011597          	auipc	a1,0x11
    80200e24:	1385b583          	ld	a1,312(a1) # 80211f58 <_GLOBAL_OFFSET_TABLE_+0x8>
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
    80201912:	e92080e7          	jalr	-366(ra) # 802077a0 <elock>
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
    8020193c:	63c080e7          	jalr	1596(ra) # 80206f74 <ewrite>
    eunlock(v->vm_file->ep);
    80201940:	709c                	ld	a5,32(s1)
    80201942:	6f88                	ld	a0,24(a5)
    80201944:	00006097          	auipc	ra,0x6
    80201948:	e92080e7          	jalr	-366(ra) # 802077d6 <eunlock>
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
    802019c4:	a24080e7          	jalr	-1500(ra) # 802043e4 <fileclose>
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
    80201c7a:	e36080e7          	jalr	-458(ra) # 80202aac <usertrapret>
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
    80201c94:	010080e7          	jalr	16(ra) # 80206ca0 <fat32_init>
    myproc()->cwd = ename("/");
    80201c98:	00000097          	auipc	ra,0x0
    80201c9c:	f84080e7          	jalr	-124(ra) # 80201c1c <myproc>
    80201ca0:	84aa                	mv	s1,a0
    80201ca2:	00009517          	auipc	a0,0x9
    80201ca6:	98650513          	addi	a0,a0,-1658 # 8020a628 <etext+0x628>
    80201caa:	00006097          	auipc	ra,0x6
    80201cae:	31c080e7          	jalr	796(ra) # 80207fc6 <ename>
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
    80201d1c:	00010697          	auipc	a3,0x10
    80201d20:	23c6b683          	ld	a3,572(a3) # 80211f58 <_GLOBAL_OFFSET_TABLE_+0x8>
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
}
    80201e4e:	60e2                	ld	ra,24(sp)
    80201e50:	6442                	ld	s0,16(sp)
    80201e52:	64a2                	ld	s1,8(sp)
    80201e54:	6105                	addi	sp,sp,32
    80201e56:	8082                	ret

0000000080201e58 <allocproc>:
{
    80201e58:	1101                	addi	sp,sp,-32
    80201e5a:	ec06                	sd	ra,24(sp)
    80201e5c:	e822                	sd	s0,16(sp)
    80201e5e:	e426                	sd	s1,8(sp)
    80201e60:	e04a                	sd	s2,0(sp)
    80201e62:	1000                	addi	s0,sp,32
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e64:	00018497          	auipc	s1,0x18
    80201e68:	31c48493          	addi	s1,s1,796 # 8021a180 <proc>
    80201e6c:	00026917          	auipc	s2,0x26
    80201e70:	28490913          	addi	s2,s2,644 # 802280f0 <bcache>
    acquire(&p->lock);
    80201e74:	8526                	mv	a0,s1
    80201e76:	fffff097          	auipc	ra,0xfffff
    80201e7a:	878080e7          	jalr	-1928(ra) # 802006ee <acquire>
    if(p->state == UNUSED) {
    80201e7e:	4c9c                	lw	a5,24(s1)
    80201e80:	cf81                	beqz	a5,80201e98 <allocproc+0x40>
      release(&p->lock);
    80201e82:	8526                	mv	a0,s1
    80201e84:	fffff097          	auipc	ra,0xfffff
    80201e88:	8be080e7          	jalr	-1858(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    80201e8c:	47848493          	addi	s1,s1,1144
    80201e90:	ff2492e3          	bne	s1,s2,80201e74 <allocproc+0x1c>
  return NULL;
    80201e94:	4481                	li	s1,0
    80201e96:	a895                	j	80201f0a <allocproc+0xb2>
  p->pid = allocpid();
    80201e98:	00000097          	auipc	ra,0x0
    80201e9c:	e22080e7          	jalr	-478(ra) # 80201cba <allocpid>
    80201ea0:	dc88                	sw	a0,56(s1)
  if((p->trapframe = (struct trapframe *)kalloc()) == NULL){
    80201ea2:	ffffe097          	auipc	ra,0xffffe
    80201ea6:	6e0080e7          	jalr	1760(ra) # 80200582 <kalloc>
    80201eaa:	892a                	mv	s2,a0
    80201eac:	f0a8                	sd	a0,96(s1)
    80201eae:	c52d                	beqz	a0,80201f18 <allocproc+0xc0>
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201eb0:	8526                	mv	a0,s1
    80201eb2:	00000097          	auipc	ra,0x0
    80201eb6:	e4e080e7          	jalr	-434(ra) # 80201d00 <proc_pagetable>
    80201eba:	e8a8                	sd	a0,80(s1)
    80201ebc:	c52d                	beqz	a0,80201f26 <allocproc+0xce>
      (p->kpagetable = proc_kpagetable()) == NULL) {
    80201ebe:	00000097          	auipc	ra,0x0
    80201ec2:	862080e7          	jalr	-1950(ra) # 80201720 <proc_kpagetable>
    80201ec6:	eca8                	sd	a0,88(s1)
  if ((p->pagetable = proc_pagetable(p)) == NULL ||
    80201ec8:	cd39                	beqz	a0,80201f26 <allocproc+0xce>
  p->kstack = VKSTACK;
    80201eca:	0fb00793          	li	a5,251
    80201ece:	07fa                	slli	a5,a5,0x1e
    80201ed0:	e0bc                	sd	a5,64(s1)
  for (int i = 0; i < NVMA; i++) {
    80201ed2:	17848793          	addi	a5,s1,376
    80201ed6:	47848713          	addi	a4,s1,1144
    p->vmas[i].valid = 0;
    80201eda:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < NVMA; i++) {
    80201ede:	03078793          	addi	a5,a5,48
    80201ee2:	fee79ce3          	bne	a5,a4,80201eda <allocproc+0x82>
  memset(&p->context, 0, sizeof(p->context));
    80201ee6:	07000613          	li	a2,112
    80201eea:	4581                	li	a1,0
    80201eec:	06848513          	addi	a0,s1,104
    80201ef0:	fffff097          	auipc	ra,0xfffff
    80201ef4:	89a080e7          	jalr	-1894(ra) # 8020078a <memset>
  p->context.ra = (uint64)forkret;
    80201ef8:	00000797          	auipc	a5,0x0
    80201efc:	d5c78793          	addi	a5,a5,-676 # 80201c54 <forkret>
    80201f00:	f4bc                	sd	a5,104(s1)
  p->context.sp = p->kstack + PGSIZE;
    80201f02:	60bc                	ld	a5,64(s1)
    80201f04:	6705                	lui	a4,0x1
    80201f06:	97ba                	add	a5,a5,a4
    80201f08:	f8bc                	sd	a5,112(s1)
}
    80201f0a:	8526                	mv	a0,s1
    80201f0c:	60e2                	ld	ra,24(sp)
    80201f0e:	6442                	ld	s0,16(sp)
    80201f10:	64a2                	ld	s1,8(sp)
    80201f12:	6902                	ld	s2,0(sp)
    80201f14:	6105                	addi	sp,sp,32
    80201f16:	8082                	ret
    release(&p->lock);
    80201f18:	8526                	mv	a0,s1
    80201f1a:	fffff097          	auipc	ra,0xfffff
    80201f1e:	828080e7          	jalr	-2008(ra) # 80200742 <release>
    return NULL;
    80201f22:	84ca                	mv	s1,s2
    80201f24:	b7dd                	j	80201f0a <allocproc+0xb2>
    freeproc(p);
    80201f26:	8526                	mv	a0,s1
    80201f28:	00000097          	auipc	ra,0x0
    80201f2c:	ec6080e7          	jalr	-314(ra) # 80201dee <freeproc>
    release(&p->lock);
    80201f30:	8526                	mv	a0,s1
    80201f32:	fffff097          	auipc	ra,0xfffff
    80201f36:	810080e7          	jalr	-2032(ra) # 80200742 <release>
    return NULL;
    80201f3a:	4481                	li	s1,0
    80201f3c:	b7f9                	j	80201f0a <allocproc+0xb2>

0000000080201f3e <userinit>:
{
    80201f3e:	1101                	addi	sp,sp,-32
    80201f40:	ec06                	sd	ra,24(sp)
    80201f42:	e822                	sd	s0,16(sp)
    80201f44:	e426                	sd	s1,8(sp)
    80201f46:	e04a                	sd	s2,0(sp)
    80201f48:	1000                	addi	s0,sp,32
  p = allocproc();
    80201f4a:	00000097          	auipc	ra,0x0
    80201f4e:	f0e080e7          	jalr	-242(ra) # 80201e58 <allocproc>
    80201f52:	84aa                	mv	s1,a0
  initproc = p;
    80201f54:	00018797          	auipc	a5,0x18
    80201f58:	22a7b223          	sd	a0,548(a5) # 8021a178 <initproc>
  uvminit(p->pagetable , p->kpagetable, initcode, sizeof(initcode));
    80201f5c:	6905                	lui	s2,0x1
    80201f5e:	6685                	lui	a3,0x1
    80201f60:	ec868693          	addi	a3,a3,-312 # ec8 <_entry-0x801ff138>
    80201f64:	0000d617          	auipc	a2,0xd
    80201f68:	0a460613          	addi	a2,a2,164 # 8020f008 <initcode>
    80201f6c:	6d2c                	ld	a1,88(a0)
    80201f6e:	6928                	ld	a0,80(a0)
    80201f70:	fffff097          	auipc	ra,0xfffff
    80201f74:	fea080e7          	jalr	-22(ra) # 80200f5a <uvminit>
  p->sz = PGSIZE;
    80201f78:	0524b423          	sd	s2,72(s1)
  p->trapframe->epc = 0x0;      // user program counter
    80201f7c:	70bc                	ld	a5,96(s1)
    80201f7e:	0007bc23          	sd	zero,24(a5)
  p->trapframe->sp = PGSIZE;  // user stack pointer
    80201f82:	70bc                	ld	a5,96(s1)
    80201f84:	0327b823          	sd	s2,48(a5)
  safestrcpy(p->name, "initcode", sizeof(p->name));
    80201f88:	4641                	li	a2,16
    80201f8a:	00008597          	auipc	a1,0x8
    80201f8e:	6a658593          	addi	a1,a1,1702 # 8020a630 <etext+0x630>
    80201f92:	16048513          	addi	a0,s1,352
    80201f96:	fffff097          	auipc	ra,0xfffff
    80201f9a:	93e080e7          	jalr	-1730(ra) # 802008d4 <safestrcpy>
  p->state = RUNNABLE;
    80201f9e:	4789                	li	a5,2
    80201fa0:	cc9c                	sw	a5,24(s1)
  p->tmask = 0;
    80201fa2:	1604a823          	sw	zero,368(s1)
  release(&p->lock);
    80201fa6:	8526                	mv	a0,s1
    80201fa8:	ffffe097          	auipc	ra,0xffffe
    80201fac:	79a080e7          	jalr	1946(ra) # 80200742 <release>
}
    80201fb0:	60e2                	ld	ra,24(sp)
    80201fb2:	6442                	ld	s0,16(sp)
    80201fb4:	64a2                	ld	s1,8(sp)
    80201fb6:	6902                	ld	s2,0(sp)
    80201fb8:	6105                	addi	sp,sp,32
    80201fba:	8082                	ret

0000000080201fbc <growproc>:
{
    80201fbc:	1101                	addi	sp,sp,-32
    80201fbe:	ec06                	sd	ra,24(sp)
    80201fc0:	e822                	sd	s0,16(sp)
    80201fc2:	e426                	sd	s1,8(sp)
    80201fc4:	e04a                	sd	s2,0(sp)
    80201fc6:	1000                	addi	s0,sp,32
    80201fc8:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80201fca:	00000097          	auipc	ra,0x0
    80201fce:	c52080e7          	jalr	-942(ra) # 80201c1c <myproc>
    80201fd2:	892a                	mv	s2,a0
  sz = p->sz;
    80201fd4:	6530                	ld	a2,72(a0)
    80201fd6:	0006079b          	sext.w	a5,a2
  if(n > 0){
    80201fda:	00904f63          	bgtz	s1,80201ff8 <growproc+0x3c>
  } else if(n < 0){
    80201fde:	0204ce63          	bltz	s1,8020201a <growproc+0x5e>
  p->sz = sz;
    80201fe2:	1782                	slli	a5,a5,0x20
    80201fe4:	9381                	srli	a5,a5,0x20
    80201fe6:	04f93423          	sd	a5,72(s2) # 1048 <_entry-0x801fefb8>
  return 0;
    80201fea:	4501                	li	a0,0
}
    80201fec:	60e2                	ld	ra,24(sp)
    80201fee:	6442                	ld	s0,16(sp)
    80201ff0:	64a2                	ld	s1,8(sp)
    80201ff2:	6902                	ld	s2,0(sp)
    80201ff4:	6105                	addi	sp,sp,32
    80201ff6:	8082                	ret
    if((sz = uvmalloc(p->pagetable, p->kpagetable, sz, sz + n)) == 0) {
    80201ff8:	00f486bb          	addw	a3,s1,a5
    80201ffc:	1682                	slli	a3,a3,0x20
    80201ffe:	9281                	srli	a3,a3,0x20
    80202000:	1602                	slli	a2,a2,0x20
    80202002:	9201                	srli	a2,a2,0x20
    80202004:	6d2c                	ld	a1,88(a0)
    80202006:	6928                	ld	a0,80(a0)
    80202008:	fffff097          	auipc	ra,0xfffff
    8020200c:	04c080e7          	jalr	76(ra) # 80201054 <uvmalloc>
    80202010:	0005079b          	sext.w	a5,a0
    80202014:	f7f9                	bnez	a5,80201fe2 <growproc+0x26>
      return -1;
    80202016:	557d                	li	a0,-1
    80202018:	bfd1                	j	80201fec <growproc+0x30>
    sz = uvmdealloc(p->pagetable, p->kpagetable, sz, sz + n);
    8020201a:	00f486bb          	addw	a3,s1,a5
    8020201e:	1682                	slli	a3,a3,0x20
    80202020:	9281                	srli	a3,a3,0x20
    80202022:	1602                	slli	a2,a2,0x20
    80202024:	9201                	srli	a2,a2,0x20
    80202026:	6d2c                	ld	a1,88(a0)
    80202028:	6928                	ld	a0,80(a0)
    8020202a:	fffff097          	auipc	ra,0xfffff
    8020202e:	fba080e7          	jalr	-70(ra) # 80200fe4 <uvmdealloc>
    80202032:	0005079b          	sext.w	a5,a0
    80202036:	b775                	j	80201fe2 <growproc+0x26>

0000000080202038 <clone>:
{
    80202038:	7139                	addi	sp,sp,-64
    8020203a:	fc06                	sd	ra,56(sp)
    8020203c:	f822                	sd	s0,48(sp)
    8020203e:	f426                	sd	s1,40(sp)
    80202040:	e852                	sd	s4,16(sp)
    80202042:	0080                	addi	s0,sp,64
    80202044:	84ae                	mv	s1,a1
  struct proc *p = myproc();
    80202046:	00000097          	auipc	ra,0x0
    8020204a:	bd6080e7          	jalr	-1066(ra) # 80201c1c <myproc>
    8020204e:	8a2a                	mv	s4,a0
  if((np = allocproc()) == 0){
    80202050:	00000097          	auipc	ra,0x0
    80202054:	e08080e7          	jalr	-504(ra) # 80201e58 <allocproc>
    80202058:	16050163          	beqz	a0,802021ba <clone+0x182>
    8020205c:	ec4e                	sd	s3,24(sp)
    8020205e:	89aa                	mv	s3,a0
  if(uvmcopy(p->pagetable, np->pagetable, np->kpagetable, p->sz) < 0){
    80202060:	048a3683          	ld	a3,72(s4)
    80202064:	6d30                	ld	a2,88(a0)
    80202066:	692c                	ld	a1,80(a0)
    80202068:	050a3503          	ld	a0,80(s4)
    8020206c:	fffff097          	auipc	ra,0xfffff
    80202070:	190080e7          	jalr	400(ra) # 802011fc <uvmcopy>
    80202074:	06054063          	bltz	a0,802020d4 <clone+0x9c>
    80202078:	f04a                	sd	s2,32(sp)
    8020207a:	e456                	sd	s5,8(sp)
  np->sz = p->sz;
    8020207c:	048a3783          	ld	a5,72(s4)
    80202080:	04f9b423          	sd	a5,72(s3)
  *(np->trapframe) = *(p->trapframe);
    80202084:	060a3683          	ld	a3,96(s4)
    80202088:	87b6                	mv	a5,a3
    8020208a:	0609b703          	ld	a4,96(s3)
    8020208e:	12068693          	addi	a3,a3,288
    80202092:	0007b883          	ld	a7,0(a5)
    80202096:	0087b803          	ld	a6,8(a5)
    8020209a:	6b88                	ld	a0,16(a5)
    8020209c:	6f90                	ld	a2,24(a5)
    8020209e:	01173023          	sd	a7,0(a4) # 1000 <_entry-0x801ff000>
    802020a2:	01073423          	sd	a6,8(a4)
    802020a6:	eb08                	sd	a0,16(a4)
    802020a8:	ef10                	sd	a2,24(a4)
    802020aa:	02078793          	addi	a5,a5,32
    802020ae:	02070713          	addi	a4,a4,32
    802020b2:	fed790e3          	bne	a5,a3,80202092 <clone+0x5a>
  np->trapframe->a0 = 0;
    802020b6:	0609b783          	ld	a5,96(s3)
    802020ba:	0607b823          	sd	zero,112(a5)
  if(stack != 0){
    802020be:	c481                	beqz	s1,802020c6 <clone+0x8e>
    np->trapframe->sp = stack;
    802020c0:	0609b783          	ld	a5,96(s3)
    802020c4:	fb84                	sd	s1,48(a5)
  for(int i = 0; i < NOFILE; i++)
    802020c6:	0d8a0493          	addi	s1,s4,216
    802020ca:	0d898913          	addi	s2,s3,216
    802020ce:	158a0a93          	addi	s5,s4,344
    802020d2:	a015                	j	802020f6 <clone+0xbe>
    freeproc(np);
    802020d4:	854e                	mv	a0,s3
    802020d6:	00000097          	auipc	ra,0x0
    802020da:	d18080e7          	jalr	-744(ra) # 80201dee <freeproc>
    release(&np->lock);
    802020de:	854e                	mv	a0,s3
    802020e0:	ffffe097          	auipc	ra,0xffffe
    802020e4:	662080e7          	jalr	1634(ra) # 80200742 <release>
    return -1;
    802020e8:	54fd                	li	s1,-1
    802020ea:	69e2                	ld	s3,24(sp)
    802020ec:	a0c1                	j	802021ac <clone+0x174>
  for(int i = 0; i < NOFILE; i++)
    802020ee:	04a1                	addi	s1,s1,8
    802020f0:	0921                	addi	s2,s2,8
    802020f2:	01548b63          	beq	s1,s5,80202108 <clone+0xd0>
    if(p->ofile[i])
    802020f6:	6088                	ld	a0,0(s1)
    802020f8:	d97d                	beqz	a0,802020ee <clone+0xb6>
      np->ofile[i] = filedup(p->ofile[i]);
    802020fa:	00002097          	auipc	ra,0x2
    802020fe:	298080e7          	jalr	664(ra) # 80204392 <filedup>
    80202102:	00a93023          	sd	a0,0(s2)
    80202106:	b7e5                	j	802020ee <clone+0xb6>
  np->cwd = edup(p->cwd);
    80202108:	158a3503          	ld	a0,344(s4)
    8020210c:	00005097          	auipc	ra,0x5
    80202110:	436080e7          	jalr	1078(ra) # 80207542 <edup>
    80202114:	14a9bc23          	sd	a0,344(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80202118:	4641                	li	a2,16
    8020211a:	160a0593          	addi	a1,s4,352
    8020211e:	16098513          	addi	a0,s3,352
    80202122:	ffffe097          	auipc	ra,0xffffe
    80202126:	7b2080e7          	jalr	1970(ra) # 802008d4 <safestrcpy>
  for (int i = 0; i < NVMA; i++) {
    8020212a:	178a0913          	addi	s2,s4,376
    8020212e:	17898493          	addi	s1,s3,376
    80202132:	47898a93          	addi	s5,s3,1144
    80202136:	a039                	j	80202144 <clone+0x10c>
    80202138:	03090913          	addi	s2,s2,48
    8020213c:	03048493          	addi	s1,s1,48
    80202140:	03548d63          	beq	s1,s5,8020217a <clone+0x142>
    if (p->vmas[i].valid) {
    80202144:	00092783          	lw	a5,0(s2)
    80202148:	dbe5                	beqz	a5,80202138 <clone+0x100>
      np->vmas[i] = p->vmas[i];
    8020214a:	00093583          	ld	a1,0(s2)
    8020214e:	00893603          	ld	a2,8(s2)
    80202152:	01093683          	ld	a3,16(s2)
    80202156:	01893703          	ld	a4,24(s2)
    8020215a:	02093503          	ld	a0,32(s2)
    8020215e:	02893783          	ld	a5,40(s2)
    80202162:	e08c                	sd	a1,0(s1)
    80202164:	e490                	sd	a2,8(s1)
    80202166:	e894                	sd	a3,16(s1)
    80202168:	ec98                	sd	a4,24(s1)
    8020216a:	f088                	sd	a0,32(s1)
    8020216c:	f49c                	sd	a5,40(s1)
      if (np->vmas[i].vm_file) {
    8020216e:	d569                	beqz	a0,80202138 <clone+0x100>
        filedup(np->vmas[i].vm_file);
    80202170:	00002097          	auipc	ra,0x2
    80202174:	222080e7          	jalr	546(ra) # 80204392 <filedup>
    80202178:	b7c1                	j	80202138 <clone+0x100>
  pid = np->pid;
    8020217a:	0389a483          	lw	s1,56(s3)
  release(&np->lock);
    8020217e:	854e                	mv	a0,s3
    80202180:	ffffe097          	auipc	ra,0xffffe
    80202184:	5c2080e7          	jalr	1474(ra) # 80200742 <release>
  np->parent = p;
    80202188:	0349b023          	sd	s4,32(s3)
  acquire(&np->lock);
    8020218c:	854e                	mv	a0,s3
    8020218e:	ffffe097          	auipc	ra,0xffffe
    80202192:	560080e7          	jalr	1376(ra) # 802006ee <acquire>
  np->state = RUNNABLE;
    80202196:	4789                	li	a5,2
    80202198:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    8020219c:	854e                	mv	a0,s3
    8020219e:	ffffe097          	auipc	ra,0xffffe
    802021a2:	5a4080e7          	jalr	1444(ra) # 80200742 <release>
  return pid;
    802021a6:	7902                	ld	s2,32(sp)
    802021a8:	69e2                	ld	s3,24(sp)
    802021aa:	6aa2                	ld	s5,8(sp)
}
    802021ac:	8526                	mv	a0,s1
    802021ae:	70e2                	ld	ra,56(sp)
    802021b0:	7442                	ld	s0,48(sp)
    802021b2:	74a2                	ld	s1,40(sp)
    802021b4:	6a42                	ld	s4,16(sp)
    802021b6:	6121                	addi	sp,sp,64
    802021b8:	8082                	ret
    return -1;
    802021ba:	54fd                	li	s1,-1
    802021bc:	bfc5                	j	802021ac <clone+0x174>

00000000802021be <reparent>:
{
    802021be:	7179                	addi	sp,sp,-48
    802021c0:	f406                	sd	ra,40(sp)
    802021c2:	f022                	sd	s0,32(sp)
    802021c4:	ec26                	sd	s1,24(sp)
    802021c6:	e84a                	sd	s2,16(sp)
    802021c8:	e44e                	sd	s3,8(sp)
    802021ca:	e052                	sd	s4,0(sp)
    802021cc:	1800                	addi	s0,sp,48
    802021ce:	892a                	mv	s2,a0
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021d0:	00018497          	auipc	s1,0x18
    802021d4:	fb048493          	addi	s1,s1,-80 # 8021a180 <proc>
      pp->parent = initproc;
    802021d8:	00018a17          	auipc	s4,0x18
    802021dc:	e88a0a13          	addi	s4,s4,-376 # 8021a060 <pid_lock>
  for(pp = proc; pp < &proc[NPROC]; pp++){
    802021e0:	00026997          	auipc	s3,0x26
    802021e4:	f1098993          	addi	s3,s3,-240 # 802280f0 <bcache>
    802021e8:	a029                	j	802021f2 <reparent+0x34>
    802021ea:	47848493          	addi	s1,s1,1144
    802021ee:	03348363          	beq	s1,s3,80202214 <reparent+0x56>
    if(pp->parent == p){
    802021f2:	709c                	ld	a5,32(s1)
    802021f4:	ff279be3          	bne	a5,s2,802021ea <reparent+0x2c>
      acquire(&pp->lock);
    802021f8:	8526                	mv	a0,s1
    802021fa:	ffffe097          	auipc	ra,0xffffe
    802021fe:	4f4080e7          	jalr	1268(ra) # 802006ee <acquire>
      pp->parent = initproc;
    80202202:	118a3783          	ld	a5,280(s4)
    80202206:	f09c                	sd	a5,32(s1)
      release(&pp->lock);
    80202208:	8526                	mv	a0,s1
    8020220a:	ffffe097          	auipc	ra,0xffffe
    8020220e:	538080e7          	jalr	1336(ra) # 80200742 <release>
    80202212:	bfe1                	j	802021ea <reparent+0x2c>
}
    80202214:	70a2                	ld	ra,40(sp)
    80202216:	7402                	ld	s0,32(sp)
    80202218:	64e2                	ld	s1,24(sp)
    8020221a:	6942                	ld	s2,16(sp)
    8020221c:	69a2                	ld	s3,8(sp)
    8020221e:	6a02                	ld	s4,0(sp)
    80202220:	6145                	addi	sp,sp,48
    80202222:	8082                	ret

0000000080202224 <scheduler>:
{
    80202224:	715d                	addi	sp,sp,-80
    80202226:	e486                	sd	ra,72(sp)
    80202228:	e0a2                	sd	s0,64(sp)
    8020222a:	fc26                	sd	s1,56(sp)
    8020222c:	f84a                	sd	s2,48(sp)
    8020222e:	f44e                	sd	s3,40(sp)
    80202230:	f052                	sd	s4,32(sp)
    80202232:	ec56                	sd	s5,24(sp)
    80202234:	e85a                	sd	s6,16(sp)
    80202236:	e45e                	sd	s7,8(sp)
    80202238:	e062                	sd	s8,0(sp)
    8020223a:	0880                	addi	s0,sp,80
    8020223c:	8792                	mv	a5,tp
  int id = r_tp();
    8020223e:	2781                	sext.w	a5,a5
  c->proc = 0;
    80202240:	00779b13          	slli	s6,a5,0x7
    80202244:	00018717          	auipc	a4,0x18
    80202248:	e1c70713          	addi	a4,a4,-484 # 8021a060 <pid_lock>
    8020224c:	975a                	add	a4,a4,s6
    8020224e:	00073c23          	sd	zero,24(a4)
        swtch(&c->context, &p->context);
    80202252:	00018717          	auipc	a4,0x18
    80202256:	e2e70713          	addi	a4,a4,-466 # 8021a080 <cpus+0x8>
    8020225a:	9b3a                	add	s6,s6,a4
        c->proc = p;
    8020225c:	079e                	slli	a5,a5,0x7
    8020225e:	00018a97          	auipc	s5,0x18
    80202262:	e02a8a93          	addi	s5,s5,-510 # 8021a060 <pid_lock>
    80202266:	9abe                	add	s5,s5,a5
        w_satp(MAKE_SATP(p->kpagetable));
    80202268:	5a7d                	li	s4,-1
    8020226a:	1a7e                	slli	s4,s4,0x3f
        w_satp(MAKE_SATP(kernel_pagetable));
    8020226c:	00010b97          	auipc	s7,0x10
    80202270:	d2cbbb83          	ld	s7,-724(s7) # 80211f98 <_GLOBAL_OFFSET_TABLE_+0x48>
    80202274:	a8a5                	j	802022ec <scheduler+0xc8>
      release(&p->lock);
    80202276:	8526                	mv	a0,s1
    80202278:	ffffe097          	auipc	ra,0xffffe
    8020227c:	4ca080e7          	jalr	1226(ra) # 80200742 <release>
    for(p = proc; p < &proc[NPROC]; p++) {
    80202280:	47848493          	addi	s1,s1,1144
    80202284:	05248a63          	beq	s1,s2,802022d8 <scheduler+0xb4>
      acquire(&p->lock);
    80202288:	8526                	mv	a0,s1
    8020228a:	ffffe097          	auipc	ra,0xffffe
    8020228e:	464080e7          	jalr	1124(ra) # 802006ee <acquire>
      if(p->state == RUNNABLE) {
    80202292:	4c9c                	lw	a5,24(s1)
    80202294:	ff3791e3          	bne	a5,s3,80202276 <scheduler+0x52>
        p->state = RUNNING;
    80202298:	478d                	li	a5,3
    8020229a:	cc9c                	sw	a5,24(s1)
        c->proc = p;
    8020229c:	009abc23          	sd	s1,24(s5)
        w_satp(MAKE_SATP(p->kpagetable));
    802022a0:	6cbc                	ld	a5,88(s1)
    802022a2:	83b1                	srli	a5,a5,0xc
    802022a4:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802022a8:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802022ac:	12000073          	sfence.vma
        swtch(&c->context, &p->context);
    802022b0:	06848593          	addi	a1,s1,104
    802022b4:	855a                	mv	a0,s6
    802022b6:	00000097          	auipc	ra,0x0
    802022ba:	750080e7          	jalr	1872(ra) # 80202a06 <swtch>
        w_satp(MAKE_SATP(kernel_pagetable));
    802022be:	000bb783          	ld	a5,0(s7)
    802022c2:	83b1                	srli	a5,a5,0xc
    802022c4:	0147e7b3          	or	a5,a5,s4
  asm volatile("csrw satp, %0" : : "r" (x));
    802022c8:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    802022cc:	12000073          	sfence.vma
        c->proc = 0;
    802022d0:	000abc23          	sd	zero,24(s5)
        found = 1;
    802022d4:	4c05                	li	s8,1
    802022d6:	b745                	j	80202276 <scheduler+0x52>
    if(found == 0) {
    802022d8:	000c1a63          	bnez	s8,802022ec <scheduler+0xc8>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802022dc:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802022e0:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802022e4:	10079073          	csrw	sstatus,a5
      asm volatile("wfi");
    802022e8:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    802022ec:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    802022f0:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    802022f4:	10079073          	csrw	sstatus,a5
    int found = 0;
    802022f8:	4c01                	li	s8,0
    for(p = proc; p < &proc[NPROC]; p++) {
    802022fa:	00018497          	auipc	s1,0x18
    802022fe:	e8648493          	addi	s1,s1,-378 # 8021a180 <proc>
      if(p->state == RUNNABLE) {
    80202302:	4989                	li	s3,2
    for(p = proc; p < &proc[NPROC]; p++) {
    80202304:	00026917          	auipc	s2,0x26
    80202308:	dec90913          	addi	s2,s2,-532 # 802280f0 <bcache>
    8020230c:	bfb5                	j	80202288 <scheduler+0x64>

000000008020230e <sched>:
{
    8020230e:	7179                	addi	sp,sp,-48
    80202310:	f406                	sd	ra,40(sp)
    80202312:	f022                	sd	s0,32(sp)
    80202314:	ec26                	sd	s1,24(sp)
    80202316:	e84a                	sd	s2,16(sp)
    80202318:	e44e                	sd	s3,8(sp)
    8020231a:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020231c:	00000097          	auipc	ra,0x0
    80202320:	900080e7          	jalr	-1792(ra) # 80201c1c <myproc>
    80202324:	84aa                	mv	s1,a0
  if(!holding(&p->lock))
    80202326:	ffffe097          	auipc	ra,0xffffe
    8020232a:	39a080e7          	jalr	922(ra) # 802006c0 <holding>
    8020232e:	c93d                	beqz	a0,802023a4 <sched+0x96>
  asm volatile("mv %0, tp" : "=r" (x) );
    80202330:	8792                	mv	a5,tp
  if(mycpu()->noff != 1)
    80202332:	2781                	sext.w	a5,a5
    80202334:	079e                	slli	a5,a5,0x7
    80202336:	00018717          	auipc	a4,0x18
    8020233a:	d2a70713          	addi	a4,a4,-726 # 8021a060 <pid_lock>
    8020233e:	97ba                	add	a5,a5,a4
    80202340:	0907a703          	lw	a4,144(a5)
    80202344:	4785                	li	a5,1
    80202346:	06f71763          	bne	a4,a5,802023b4 <sched+0xa6>
  if(p->state == RUNNING)
    8020234a:	4c98                	lw	a4,24(s1)
    8020234c:	478d                	li	a5,3
    8020234e:	06f70b63          	beq	a4,a5,802023c4 <sched+0xb6>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202352:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202356:	8b89                	andi	a5,a5,2
  if(intr_get())
    80202358:	efb5                	bnez	a5,802023d4 <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    8020235a:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8020235c:	00018917          	auipc	s2,0x18
    80202360:	d0490913          	addi	s2,s2,-764 # 8021a060 <pid_lock>
    80202364:	2781                	sext.w	a5,a5
    80202366:	079e                	slli	a5,a5,0x7
    80202368:	97ca                	add	a5,a5,s2
    8020236a:	0947a983          	lw	s3,148(a5)
    8020236e:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80202370:	2781                	sext.w	a5,a5
    80202372:	079e                	slli	a5,a5,0x7
    80202374:	00018597          	auipc	a1,0x18
    80202378:	d0c58593          	addi	a1,a1,-756 # 8021a080 <cpus+0x8>
    8020237c:	95be                	add	a1,a1,a5
    8020237e:	06848513          	addi	a0,s1,104
    80202382:	00000097          	auipc	ra,0x0
    80202386:	684080e7          	jalr	1668(ra) # 80202a06 <swtch>
    8020238a:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8020238c:	2781                	sext.w	a5,a5
    8020238e:	079e                	slli	a5,a5,0x7
    80202390:	993e                	add	s2,s2,a5
    80202392:	09392a23          	sw	s3,148(s2)
}
    80202396:	70a2                	ld	ra,40(sp)
    80202398:	7402                	ld	s0,32(sp)
    8020239a:	64e2                	ld	s1,24(sp)
    8020239c:	6942                	ld	s2,16(sp)
    8020239e:	69a2                	ld	s3,8(sp)
    802023a0:	6145                	addi	sp,sp,48
    802023a2:	8082                	ret
    panic("sched p->lock");
    802023a4:	00008517          	auipc	a0,0x8
    802023a8:	29c50513          	addi	a0,a0,668 # 8020a640 <etext+0x640>
    802023ac:	ffffe097          	auipc	ra,0xffffe
    802023b0:	d98080e7          	jalr	-616(ra) # 80200144 <panic>
    panic("sched locks");
    802023b4:	00008517          	auipc	a0,0x8
    802023b8:	29c50513          	addi	a0,a0,668 # 8020a650 <etext+0x650>
    802023bc:	ffffe097          	auipc	ra,0xffffe
    802023c0:	d88080e7          	jalr	-632(ra) # 80200144 <panic>
    panic("sched running");
    802023c4:	00008517          	auipc	a0,0x8
    802023c8:	29c50513          	addi	a0,a0,668 # 8020a660 <etext+0x660>
    802023cc:	ffffe097          	auipc	ra,0xffffe
    802023d0:	d78080e7          	jalr	-648(ra) # 80200144 <panic>
    panic("sched interruptible");
    802023d4:	00008517          	auipc	a0,0x8
    802023d8:	29c50513          	addi	a0,a0,668 # 8020a670 <etext+0x670>
    802023dc:	ffffe097          	auipc	ra,0xffffe
    802023e0:	d68080e7          	jalr	-664(ra) # 80200144 <panic>

00000000802023e4 <exit>:
{
    802023e4:	7179                	addi	sp,sp,-48
    802023e6:	f406                	sd	ra,40(sp)
    802023e8:	f022                	sd	s0,32(sp)
    802023ea:	ec26                	sd	s1,24(sp)
    802023ec:	e84a                	sd	s2,16(sp)
    802023ee:	e44e                	sd	s3,8(sp)
    802023f0:	e052                	sd	s4,0(sp)
    802023f2:	1800                	addi	s0,sp,48
    802023f4:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    802023f6:	00000097          	auipc	ra,0x0
    802023fa:	826080e7          	jalr	-2010(ra) # 80201c1c <myproc>
    802023fe:	89aa                	mv	s3,a0
  if(p == initproc)
    80202400:	00018797          	auipc	a5,0x18
    80202404:	d787b783          	ld	a5,-648(a5) # 8021a178 <initproc>
    80202408:	0d850493          	addi	s1,a0,216
    8020240c:	15850913          	addi	s2,a0,344
    80202410:	02a79363          	bne	a5,a0,80202436 <exit+0x52>
    panic("init exiting");
    80202414:	00008517          	auipc	a0,0x8
    80202418:	27450513          	addi	a0,a0,628 # 8020a688 <etext+0x688>
    8020241c:	ffffe097          	auipc	ra,0xffffe
    80202420:	d28080e7          	jalr	-728(ra) # 80200144 <panic>
      fileclose(f);
    80202424:	00002097          	auipc	ra,0x2
    80202428:	fc0080e7          	jalr	-64(ra) # 802043e4 <fileclose>
      p->ofile[fd] = 0;
    8020242c:	0004b023          	sd	zero,0(s1)
  for(int fd = 0; fd < NOFILE; fd++){
    80202430:	04a1                	addi	s1,s1,8
    80202432:	01248563          	beq	s1,s2,8020243c <exit+0x58>
    if(p->ofile[fd]){
    80202436:	6088                	ld	a0,0(s1)
    80202438:	f575                	bnez	a0,80202424 <exit+0x40>
    8020243a:	bfdd                	j	80202430 <exit+0x4c>
  eput(p->cwd);
    8020243c:	1589b503          	ld	a0,344(s3)
    80202440:	00005097          	auipc	ra,0x5
    80202444:	3e4080e7          	jalr	996(ra) # 80207824 <eput>
  p->cwd = 0;
    80202448:	1409bc23          	sd	zero,344(s3)
  vma_free(p);
    8020244c:	854e                	mv	a0,s3
    8020244e:	fffff097          	auipc	ra,0xfffff
    80202452:	518080e7          	jalr	1304(ra) # 80201966 <vma_free>
  acquire(&initproc->lock);
    80202456:	00018497          	auipc	s1,0x18
    8020245a:	c0a48493          	addi	s1,s1,-1014 # 8021a060 <pid_lock>
    8020245e:	1184b503          	ld	a0,280(s1)
    80202462:	ffffe097          	auipc	ra,0xffffe
    80202466:	28c080e7          	jalr	652(ra) # 802006ee <acquire>
  wakeup1(initproc);
    8020246a:	1184b503          	ld	a0,280(s1)
    8020246e:	fffff097          	auipc	ra,0xfffff
    80202472:	5c2080e7          	jalr	1474(ra) # 80201a30 <wakeup1>
  release(&initproc->lock);
    80202476:	1184b503          	ld	a0,280(s1)
    8020247a:	ffffe097          	auipc	ra,0xffffe
    8020247e:	2c8080e7          	jalr	712(ra) # 80200742 <release>
  acquire(&p->lock);
    80202482:	854e                	mv	a0,s3
    80202484:	ffffe097          	auipc	ra,0xffffe
    80202488:	26a080e7          	jalr	618(ra) # 802006ee <acquire>
  struct proc *original_parent = p->parent;
    8020248c:	0209b483          	ld	s1,32(s3)
  release(&p->lock);
    80202490:	854e                	mv	a0,s3
    80202492:	ffffe097          	auipc	ra,0xffffe
    80202496:	2b0080e7          	jalr	688(ra) # 80200742 <release>
  acquire(&original_parent->lock);
    8020249a:	8526                	mv	a0,s1
    8020249c:	ffffe097          	auipc	ra,0xffffe
    802024a0:	252080e7          	jalr	594(ra) # 802006ee <acquire>
  acquire(&p->lock);
    802024a4:	854e                	mv	a0,s3
    802024a6:	ffffe097          	auipc	ra,0xffffe
    802024aa:	248080e7          	jalr	584(ra) # 802006ee <acquire>
  reparent(p);
    802024ae:	854e                	mv	a0,s3
    802024b0:	00000097          	auipc	ra,0x0
    802024b4:	d0e080e7          	jalr	-754(ra) # 802021be <reparent>
  wakeup1(original_parent);
    802024b8:	8526                	mv	a0,s1
    802024ba:	fffff097          	auipc	ra,0xfffff
    802024be:	576080e7          	jalr	1398(ra) # 80201a30 <wakeup1>
  p->xstate = status;
    802024c2:	0349aa23          	sw	s4,52(s3)
  p->state = ZOMBIE;
    802024c6:	4791                	li	a5,4
    802024c8:	00f9ac23          	sw	a5,24(s3)
  release(&original_parent->lock);
    802024cc:	8526                	mv	a0,s1
    802024ce:	ffffe097          	auipc	ra,0xffffe
    802024d2:	274080e7          	jalr	628(ra) # 80200742 <release>
  sched();
    802024d6:	00000097          	auipc	ra,0x0
    802024da:	e38080e7          	jalr	-456(ra) # 8020230e <sched>
  panic("zombie exit");
    802024de:	00008517          	auipc	a0,0x8
    802024e2:	1ba50513          	addi	a0,a0,442 # 8020a698 <etext+0x698>
    802024e6:	ffffe097          	auipc	ra,0xffffe
    802024ea:	c5e080e7          	jalr	-930(ra) # 80200144 <panic>

00000000802024ee <yield>:
{
    802024ee:	1101                	addi	sp,sp,-32
    802024f0:	ec06                	sd	ra,24(sp)
    802024f2:	e822                	sd	s0,16(sp)
    802024f4:	e426                	sd	s1,8(sp)
    802024f6:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802024f8:	fffff097          	auipc	ra,0xfffff
    802024fc:	724080e7          	jalr	1828(ra) # 80201c1c <myproc>
    80202500:	84aa                	mv	s1,a0
  acquire(&p->lock);
    80202502:	ffffe097          	auipc	ra,0xffffe
    80202506:	1ec080e7          	jalr	492(ra) # 802006ee <acquire>
  p->state = RUNNABLE;
    8020250a:	4789                	li	a5,2
    8020250c:	cc9c                	sw	a5,24(s1)
  sched();
    8020250e:	00000097          	auipc	ra,0x0
    80202512:	e00080e7          	jalr	-512(ra) # 8020230e <sched>
  release(&p->lock);
    80202516:	8526                	mv	a0,s1
    80202518:	ffffe097          	auipc	ra,0xffffe
    8020251c:	22a080e7          	jalr	554(ra) # 80200742 <release>
}
    80202520:	60e2                	ld	ra,24(sp)
    80202522:	6442                	ld	s0,16(sp)
    80202524:	64a2                	ld	s1,8(sp)
    80202526:	6105                	addi	sp,sp,32
    80202528:	8082                	ret

000000008020252a <sleep>:
{
    8020252a:	7179                	addi	sp,sp,-48
    8020252c:	f406                	sd	ra,40(sp)
    8020252e:	f022                	sd	s0,32(sp)
    80202530:	ec26                	sd	s1,24(sp)
    80202532:	e84a                	sd	s2,16(sp)
    80202534:	e44e                	sd	s3,8(sp)
    80202536:	1800                	addi	s0,sp,48
    80202538:	89aa                	mv	s3,a0
    8020253a:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8020253c:	fffff097          	auipc	ra,0xfffff
    80202540:	6e0080e7          	jalr	1760(ra) # 80201c1c <myproc>
    80202544:	84aa                	mv	s1,a0
  if(lk != &p->lock){  //DOC: sleeplock0
    80202546:	05250663          	beq	a0,s2,80202592 <sleep+0x68>
    acquire(&p->lock);  //DOC: sleeplock1
    8020254a:	ffffe097          	auipc	ra,0xffffe
    8020254e:	1a4080e7          	jalr	420(ra) # 802006ee <acquire>
    release(lk);
    80202552:	854a                	mv	a0,s2
    80202554:	ffffe097          	auipc	ra,0xffffe
    80202558:	1ee080e7          	jalr	494(ra) # 80200742 <release>
  p->chan = chan;
    8020255c:	0334b423          	sd	s3,40(s1)
  p->state = SLEEPING;
    80202560:	4785                	li	a5,1
    80202562:	cc9c                	sw	a5,24(s1)
  sched();
    80202564:	00000097          	auipc	ra,0x0
    80202568:	daa080e7          	jalr	-598(ra) # 8020230e <sched>
  p->chan = 0;
    8020256c:	0204b423          	sd	zero,40(s1)
    release(&p->lock);
    80202570:	8526                	mv	a0,s1
    80202572:	ffffe097          	auipc	ra,0xffffe
    80202576:	1d0080e7          	jalr	464(ra) # 80200742 <release>
    acquire(lk);
    8020257a:	854a                	mv	a0,s2
    8020257c:	ffffe097          	auipc	ra,0xffffe
    80202580:	172080e7          	jalr	370(ra) # 802006ee <acquire>
}
    80202584:	70a2                	ld	ra,40(sp)
    80202586:	7402                	ld	s0,32(sp)
    80202588:	64e2                	ld	s1,24(sp)
    8020258a:	6942                	ld	s2,16(sp)
    8020258c:	69a2                	ld	s3,8(sp)
    8020258e:	6145                	addi	sp,sp,48
    80202590:	8082                	ret
  p->chan = chan;
    80202592:	03353423          	sd	s3,40(a0)
  p->state = SLEEPING;
    80202596:	4785                	li	a5,1
    80202598:	cd1c                	sw	a5,24(a0)
  sched();
    8020259a:	00000097          	auipc	ra,0x0
    8020259e:	d74080e7          	jalr	-652(ra) # 8020230e <sched>
  p->chan = 0;
    802025a2:	0204b423          	sd	zero,40(s1)
  if(lk != &p->lock){
    802025a6:	bff9                	j	80202584 <sleep+0x5a>

00000000802025a8 <wait>:
{
    802025a8:	715d                	addi	sp,sp,-80
    802025aa:	e486                	sd	ra,72(sp)
    802025ac:	e0a2                	sd	s0,64(sp)
    802025ae:	fc26                	sd	s1,56(sp)
    802025b0:	f84a                	sd	s2,48(sp)
    802025b2:	f44e                	sd	s3,40(sp)
    802025b4:	f052                	sd	s4,32(sp)
    802025b6:	ec56                	sd	s5,24(sp)
    802025b8:	e85a                	sd	s6,16(sp)
    802025ba:	e45e                	sd	s7,8(sp)
    802025bc:	0880                	addi	s0,sp,80
    802025be:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    802025c0:	fffff097          	auipc	ra,0xfffff
    802025c4:	65c080e7          	jalr	1628(ra) # 80201c1c <myproc>
    802025c8:	892a                	mv	s2,a0
  acquire(&p->lock);
    802025ca:	ffffe097          	auipc	ra,0xffffe
    802025ce:	124080e7          	jalr	292(ra) # 802006ee <acquire>
    havekids = 0;
    802025d2:	4b81                	li	s7,0
        if(np->state == ZOMBIE){
    802025d4:	4a11                	li	s4,4
        havekids = 1;
    802025d6:	4a85                	li	s5,1
    for(np = proc; np < &proc[NPROC]; np++){
    802025d8:	00026997          	auipc	s3,0x26
    802025dc:	b1898993          	addi	s3,s3,-1256 # 802280f0 <bcache>
    802025e0:	a075                	j	8020268c <wait+0xe4>
          pid = np->pid;
    802025e2:	0384a983          	lw	s3,56(s1)
          if(addr != 0 && copyout2(addr, (char *)&np->xstate, sizeof(np->xstate)) < 0) {
    802025e6:	000b0c63          	beqz	s6,802025fe <wait+0x56>
    802025ea:	4611                	li	a2,4
    802025ec:	03448593          	addi	a1,s1,52
    802025f0:	855a                	mv	a0,s6
    802025f2:	fffff097          	auipc	ra,0xfffff
    802025f6:	ddc080e7          	jalr	-548(ra) # 802013ce <copyout2>
    802025fa:	02054d63          	bltz	a0,80202634 <wait+0x8c>
          freeproc(np);
    802025fe:	8526                	mv	a0,s1
    80202600:	fffff097          	auipc	ra,0xfffff
    80202604:	7ee080e7          	jalr	2030(ra) # 80201dee <freeproc>
          release(&np->lock);
    80202608:	8526                	mv	a0,s1
    8020260a:	ffffe097          	auipc	ra,0xffffe
    8020260e:	138080e7          	jalr	312(ra) # 80200742 <release>
          release(&p->lock);
    80202612:	854a                	mv	a0,s2
    80202614:	ffffe097          	auipc	ra,0xffffe
    80202618:	12e080e7          	jalr	302(ra) # 80200742 <release>
}
    8020261c:	854e                	mv	a0,s3
    8020261e:	60a6                	ld	ra,72(sp)
    80202620:	6406                	ld	s0,64(sp)
    80202622:	74e2                	ld	s1,56(sp)
    80202624:	7942                	ld	s2,48(sp)
    80202626:	79a2                	ld	s3,40(sp)
    80202628:	7a02                	ld	s4,32(sp)
    8020262a:	6ae2                	ld	s5,24(sp)
    8020262c:	6b42                	ld	s6,16(sp)
    8020262e:	6ba2                	ld	s7,8(sp)
    80202630:	6161                	addi	sp,sp,80
    80202632:	8082                	ret
            release(&np->lock);
    80202634:	8526                	mv	a0,s1
    80202636:	ffffe097          	auipc	ra,0xffffe
    8020263a:	10c080e7          	jalr	268(ra) # 80200742 <release>
            release(&p->lock);
    8020263e:	854a                	mv	a0,s2
    80202640:	ffffe097          	auipc	ra,0xffffe
    80202644:	102080e7          	jalr	258(ra) # 80200742 <release>
            return -1;
    80202648:	59fd                	li	s3,-1
    8020264a:	bfc9                	j	8020261c <wait+0x74>
    for(np = proc; np < &proc[NPROC]; np++){
    8020264c:	47848493          	addi	s1,s1,1144
    80202650:	03348463          	beq	s1,s3,80202678 <wait+0xd0>
      if(np->parent == p){
    80202654:	709c                	ld	a5,32(s1)
    80202656:	ff279be3          	bne	a5,s2,8020264c <wait+0xa4>
        acquire(&np->lock);
    8020265a:	8526                	mv	a0,s1
    8020265c:	ffffe097          	auipc	ra,0xffffe
    80202660:	092080e7          	jalr	146(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202664:	4c9c                	lw	a5,24(s1)
    80202666:	f7478ee3          	beq	a5,s4,802025e2 <wait+0x3a>
        release(&np->lock);
    8020266a:	8526                	mv	a0,s1
    8020266c:	ffffe097          	auipc	ra,0xffffe
    80202670:	0d6080e7          	jalr	214(ra) # 80200742 <release>
        havekids = 1;
    80202674:	8756                	mv	a4,s5
    80202676:	bfd9                	j	8020264c <wait+0xa4>
    if(!havekids || p->killed){
    80202678:	c305                	beqz	a4,80202698 <wait+0xf0>
    8020267a:	03092783          	lw	a5,48(s2)
    8020267e:	ef89                	bnez	a5,80202698 <wait+0xf0>
    sleep(p, &p->lock);  //DOC: wait-sleep
    80202680:	85ca                	mv	a1,s2
    80202682:	854a                	mv	a0,s2
    80202684:	00000097          	auipc	ra,0x0
    80202688:	ea6080e7          	jalr	-346(ra) # 8020252a <sleep>
    havekids = 0;
    8020268c:	875e                	mv	a4,s7
    for(np = proc; np < &proc[NPROC]; np++){
    8020268e:	00018497          	auipc	s1,0x18
    80202692:	af248493          	addi	s1,s1,-1294 # 8021a180 <proc>
    80202696:	bf7d                	j	80202654 <wait+0xac>
      release(&p->lock);
    80202698:	854a                	mv	a0,s2
    8020269a:	ffffe097          	auipc	ra,0xffffe
    8020269e:	0a8080e7          	jalr	168(ra) # 80200742 <release>
      return -1;
    802026a2:	59fd                	li	s3,-1
    802026a4:	bfa5                	j	8020261c <wait+0x74>

00000000802026a6 <wakeup>:
{
    802026a6:	7139                	addi	sp,sp,-64
    802026a8:	fc06                	sd	ra,56(sp)
    802026aa:	f822                	sd	s0,48(sp)
    802026ac:	f426                	sd	s1,40(sp)
    802026ae:	f04a                	sd	s2,32(sp)
    802026b0:	ec4e                	sd	s3,24(sp)
    802026b2:	e852                	sd	s4,16(sp)
    802026b4:	e456                	sd	s5,8(sp)
    802026b6:	0080                	addi	s0,sp,64
    802026b8:	8a2a                	mv	s4,a0
  for(p = proc; p < &proc[NPROC]; p++) {
    802026ba:	00018497          	auipc	s1,0x18
    802026be:	ac648493          	addi	s1,s1,-1338 # 8021a180 <proc>
    if(p->state == SLEEPING && p->chan == chan) {
    802026c2:	4985                	li	s3,1
      p->state = RUNNABLE;
    802026c4:	4a89                	li	s5,2
  for(p = proc; p < &proc[NPROC]; p++) {
    802026c6:	00026917          	auipc	s2,0x26
    802026ca:	a2a90913          	addi	s2,s2,-1494 # 802280f0 <bcache>
    802026ce:	a811                	j	802026e2 <wakeup+0x3c>
    release(&p->lock);
    802026d0:	8526                	mv	a0,s1
    802026d2:	ffffe097          	auipc	ra,0xffffe
    802026d6:	070080e7          	jalr	112(ra) # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++) {
    802026da:	47848493          	addi	s1,s1,1144
    802026de:	03248063          	beq	s1,s2,802026fe <wakeup+0x58>
    acquire(&p->lock);
    802026e2:	8526                	mv	a0,s1
    802026e4:	ffffe097          	auipc	ra,0xffffe
    802026e8:	00a080e7          	jalr	10(ra) # 802006ee <acquire>
    if(p->state == SLEEPING && p->chan == chan) {
    802026ec:	4c9c                	lw	a5,24(s1)
    802026ee:	ff3791e3          	bne	a5,s3,802026d0 <wakeup+0x2a>
    802026f2:	749c                	ld	a5,40(s1)
    802026f4:	fd479ee3          	bne	a5,s4,802026d0 <wakeup+0x2a>
      p->state = RUNNABLE;
    802026f8:	0154ac23          	sw	s5,24(s1)
    802026fc:	bfd1                	j	802026d0 <wakeup+0x2a>
}
    802026fe:	70e2                	ld	ra,56(sp)
    80202700:	7442                	ld	s0,48(sp)
    80202702:	74a2                	ld	s1,40(sp)
    80202704:	7902                	ld	s2,32(sp)
    80202706:	69e2                	ld	s3,24(sp)
    80202708:	6a42                	ld	s4,16(sp)
    8020270a:	6aa2                	ld	s5,8(sp)
    8020270c:	6121                	addi	sp,sp,64
    8020270e:	8082                	ret

0000000080202710 <kill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kill(int pid)
{
    80202710:	7179                	addi	sp,sp,-48
    80202712:	f406                	sd	ra,40(sp)
    80202714:	f022                	sd	s0,32(sp)
    80202716:	ec26                	sd	s1,24(sp)
    80202718:	e84a                	sd	s2,16(sp)
    8020271a:	e44e                	sd	s3,8(sp)
    8020271c:	1800                	addi	s0,sp,48
    8020271e:	892a                	mv	s2,a0
  struct proc *p;

  for(p = proc; p < &proc[NPROC]; p++){
    80202720:	00018497          	auipc	s1,0x18
    80202724:	a6048493          	addi	s1,s1,-1440 # 8021a180 <proc>
    80202728:	00026997          	auipc	s3,0x26
    8020272c:	9c898993          	addi	s3,s3,-1592 # 802280f0 <bcache>
    acquire(&p->lock);
    80202730:	8526                	mv	a0,s1
    80202732:	ffffe097          	auipc	ra,0xffffe
    80202736:	fbc080e7          	jalr	-68(ra) # 802006ee <acquire>
    if(p->pid == pid){
    8020273a:	5c9c                	lw	a5,56(s1)
    8020273c:	01278d63          	beq	a5,s2,80202756 <kill+0x46>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    80202740:	8526                	mv	a0,s1
    80202742:	ffffe097          	auipc	ra,0xffffe
    80202746:	000080e7          	jalr	ra # 80200742 <release>
  for(p = proc; p < &proc[NPROC]; p++){
    8020274a:	47848493          	addi	s1,s1,1144
    8020274e:	ff3491e3          	bne	s1,s3,80202730 <kill+0x20>
  }
  return -1;
    80202752:	557d                	li	a0,-1
    80202754:	a821                	j	8020276c <kill+0x5c>
      p->killed = 1;
    80202756:	4785                	li	a5,1
    80202758:	d89c                	sw	a5,48(s1)
      if(p->state == SLEEPING){
    8020275a:	4c98                	lw	a4,24(s1)
    8020275c:	00f70f63          	beq	a4,a5,8020277a <kill+0x6a>
      release(&p->lock);
    80202760:	8526                	mv	a0,s1
    80202762:	ffffe097          	auipc	ra,0xffffe
    80202766:	fe0080e7          	jalr	-32(ra) # 80200742 <release>
      return 0;
    8020276a:	4501                	li	a0,0
}
    8020276c:	70a2                	ld	ra,40(sp)
    8020276e:	7402                	ld	s0,32(sp)
    80202770:	64e2                	ld	s1,24(sp)
    80202772:	6942                	ld	s2,16(sp)
    80202774:	69a2                	ld	s3,8(sp)
    80202776:	6145                	addi	sp,sp,48
    80202778:	8082                	ret
        p->state = RUNNABLE;
    8020277a:	4789                	li	a5,2
    8020277c:	cc9c                	sw	a5,24(s1)
    8020277e:	b7cd                	j	80202760 <kill+0x50>

0000000080202780 <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80202780:	1101                	addi	sp,sp,-32
    80202782:	ec06                	sd	ra,24(sp)
    80202784:	e822                	sd	s0,16(sp)
    80202786:	e426                	sd	s1,8(sp)
    80202788:	1000                	addi	s0,sp,32
    8020278a:	84aa                	mv	s1,a0
    8020278c:	852e                	mv	a0,a1
    8020278e:	85b2                	mv	a1,a2
    80202790:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_dst){
    80202792:	c891                	beqz	s1,802027a6 <either_copyout+0x26>
    // return copyout(p->pagetable, dst, src, len);
    return copyout2(dst, src, len);
    80202794:	fffff097          	auipc	ra,0xfffff
    80202798:	c3a080e7          	jalr	-966(ra) # 802013ce <copyout2>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    8020279c:	60e2                	ld	ra,24(sp)
    8020279e:	6442                	ld	s0,16(sp)
    802027a0:	64a2                	ld	s1,8(sp)
    802027a2:	6105                	addi	sp,sp,32
    802027a4:	8082                	ret
    memmove((char *)dst, src, len);
    802027a6:	0006861b          	sext.w	a2,a3
    802027aa:	ffffe097          	auipc	ra,0xffffe
    802027ae:	03c080e7          	jalr	60(ra) # 802007e6 <memmove>
    return 0;
    802027b2:	8526                	mv	a0,s1
    802027b4:	b7e5                	j	8020279c <either_copyout+0x1c>

00000000802027b6 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    802027b6:	1101                	addi	sp,sp,-32
    802027b8:	ec06                	sd	ra,24(sp)
    802027ba:	e822                	sd	s0,16(sp)
    802027bc:	e426                	sd	s1,8(sp)
    802027be:	1000                	addi	s0,sp,32
    802027c0:	84ae                	mv	s1,a1
    802027c2:	85b2                	mv	a1,a2
    802027c4:	8636                	mv	a2,a3
  // struct proc *p = myproc();
  if(user_src){
    802027c6:	c891                	beqz	s1,802027da <either_copyin+0x24>
    // return copyin(p->pagetable, dst, src, len);
    return copyin2(dst, src, len);
    802027c8:	fffff097          	auipc	ra,0xfffff
    802027cc:	cd2080e7          	jalr	-814(ra) # 8020149a <copyin2>
  } else {
    memmove(dst, (char*)src, len);
    return 0;
  }
}
    802027d0:	60e2                	ld	ra,24(sp)
    802027d2:	6442                	ld	s0,16(sp)
    802027d4:	64a2                	ld	s1,8(sp)
    802027d6:	6105                	addi	sp,sp,32
    802027d8:	8082                	ret
    memmove(dst, (char*)src, len);
    802027da:	0006861b          	sext.w	a2,a3
    802027de:	ffffe097          	auipc	ra,0xffffe
    802027e2:	008080e7          	jalr	8(ra) # 802007e6 <memmove>
    return 0;
    802027e6:	8526                	mv	a0,s1
    802027e8:	b7e5                	j	802027d0 <either_copyin+0x1a>

00000000802027ea <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    802027ea:	715d                	addi	sp,sp,-80
    802027ec:	e486                	sd	ra,72(sp)
    802027ee:	e0a2                	sd	s0,64(sp)
    802027f0:	fc26                	sd	s1,56(sp)
    802027f2:	f84a                	sd	s2,48(sp)
    802027f4:	f44e                	sd	s3,40(sp)
    802027f6:	f052                	sd	s4,32(sp)
    802027f8:	ec56                	sd	s5,24(sp)
    802027fa:	e85a                	sd	s6,16(sp)
    802027fc:	e45e                	sd	s7,8(sp)
    802027fe:	0880                	addi	s0,sp,80
  [ZOMBIE]    "zombie"
  };
  struct proc *p;
  char *state;

  printf("\nPID\tSTATE\tNAME\tMEM\n");
    80202800:	00008517          	auipc	a0,0x8
    80202804:	eb050513          	addi	a0,a0,-336 # 8020a6b0 <etext+0x6b0>
    80202808:	ffffe097          	auipc	ra,0xffffe
    8020280c:	986080e7          	jalr	-1658(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202810:	00018497          	auipc	s1,0x18
    80202814:	ad048493          	addi	s1,s1,-1328 # 8021a2e0 <proc+0x160>
    80202818:	00026917          	auipc	s2,0x26
    8020281c:	a3890913          	addi	s2,s2,-1480 # 80228250 <bcache+0x160>
    if(p->state == UNUSED)
      continue;
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202820:	4b11                	li	s6,4
      state = states[p->state];
    else
      state = "???";
    80202822:	00008997          	auipc	s3,0x8
    80202826:	e8698993          	addi	s3,s3,-378 # 8020a6a8 <etext+0x6a8>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    8020282a:	00008a97          	auipc	s5,0x8
    8020282e:	e9ea8a93          	addi	s5,s5,-354 # 8020a6c8 <etext+0x6c8>
    printf("\n");
    80202832:	00007a17          	auipc	s4,0x7
    80202836:	7eea0a13          	addi	s4,s4,2030 # 8020a020 <etext+0x20>
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8020283a:	0000db97          	auipc	s7,0xd
    8020283e:	696b8b93          	addi	s7,s7,1686 # 8020fed0 <states.0>
    80202842:	a01d                	j	80202868 <procdump+0x7e>
    printf("%d\t%s\t%s\t%d", p->pid, state, p->name, p->sz);
    80202844:	ee86b703          	ld	a4,-280(a3)
    80202848:	ed86a583          	lw	a1,-296(a3)
    8020284c:	8556                	mv	a0,s5
    8020284e:	ffffe097          	auipc	ra,0xffffe
    80202852:	940080e7          	jalr	-1728(ra) # 8020018e <printf>
    printf("\n");
    80202856:	8552                	mv	a0,s4
    80202858:	ffffe097          	auipc	ra,0xffffe
    8020285c:	936080e7          	jalr	-1738(ra) # 8020018e <printf>
  for(p = proc; p < &proc[NPROC]; p++){
    80202860:	47848493          	addi	s1,s1,1144
    80202864:	03248263          	beq	s1,s2,80202888 <procdump+0x9e>
    if(p->state == UNUSED)
    80202868:	86a6                	mv	a3,s1
    8020286a:	eb84a783          	lw	a5,-328(s1)
    8020286e:	dbed                	beqz	a5,80202860 <procdump+0x76>
      state = "???";
    80202870:	864e                	mv	a2,s3
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80202872:	fcfb69e3          	bltu	s6,a5,80202844 <procdump+0x5a>
    80202876:	02079713          	slli	a4,a5,0x20
    8020287a:	01d75793          	srli	a5,a4,0x1d
    8020287e:	97de                	add	a5,a5,s7
    80202880:	6390                	ld	a2,0(a5)
    80202882:	f269                	bnez	a2,80202844 <procdump+0x5a>
      state = "???";
    80202884:	864e                	mv	a2,s3
    80202886:	bf7d                	j	80202844 <procdump+0x5a>
  }
}
    80202888:	60a6                	ld	ra,72(sp)
    8020288a:	6406                	ld	s0,64(sp)
    8020288c:	74e2                	ld	s1,56(sp)
    8020288e:	7942                	ld	s2,48(sp)
    80202890:	79a2                	ld	s3,40(sp)
    80202892:	7a02                	ld	s4,32(sp)
    80202894:	6ae2                	ld	s5,24(sp)
    80202896:	6b42                	ld	s6,16(sp)
    80202898:	6ba2                	ld	s7,8(sp)
    8020289a:	6161                	addi	sp,sp,80
    8020289c:	8082                	ret

000000008020289e <procnum>:

uint64
procnum(void)
{
    8020289e:	1141                	addi	sp,sp,-16
    802028a0:	e422                	sd	s0,8(sp)
    802028a2:	0800                	addi	s0,sp,16
  int num = 0;
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    802028a4:	00018797          	auipc	a5,0x18
    802028a8:	8dc78793          	addi	a5,a5,-1828 # 8021a180 <proc>
  int num = 0;
    802028ac:	4501                	li	a0,0
  for (p = proc; p < &proc[NPROC]; p++) {
    802028ae:	00026697          	auipc	a3,0x26
    802028b2:	84268693          	addi	a3,a3,-1982 # 802280f0 <bcache>
    802028b6:	a029                	j	802028c0 <procnum+0x22>
    802028b8:	47878793          	addi	a5,a5,1144
    802028bc:	00d78663          	beq	a5,a3,802028c8 <procnum+0x2a>
    if (p->state != UNUSED) {
    802028c0:	4f98                	lw	a4,24(a5)
    802028c2:	db7d                	beqz	a4,802028b8 <procnum+0x1a>
      num++;
    802028c4:	2505                	addiw	a0,a0,1
    802028c6:	bfcd                	j	802028b8 <procnum+0x1a>
    }
  }

  return num;
}
    802028c8:	6422                	ld	s0,8(sp)
    802028ca:	0141                	addi	sp,sp,16
    802028cc:	8082                	ret

00000000802028ce <wait4>:

int
wait4(int pid, uint64 addr, int options)
{
    802028ce:	7159                	addi	sp,sp,-112
    802028d0:	f486                	sd	ra,104(sp)
    802028d2:	f0a2                	sd	s0,96(sp)
    802028d4:	eca6                	sd	s1,88(sp)
    802028d6:	e8ca                	sd	s2,80(sp)
    802028d8:	e4ce                	sd	s3,72(sp)
    802028da:	e0d2                	sd	s4,64(sp)
    802028dc:	fc56                	sd	s5,56(sp)
    802028de:	f85a                	sd	s6,48(sp)
    802028e0:	f45e                	sd	s7,40(sp)
    802028e2:	f062                	sd	s8,32(sp)
    802028e4:	ec66                	sd	s9,24(sp)
    802028e6:	e86a                	sd	s10,16(sp)
    802028e8:	1880                	addi	s0,sp,112
    802028ea:	8a2a                	mv	s4,a0
    802028ec:	8c2e                	mv	s8,a1
    802028ee:	8bb2                	mv	s7,a2
  struct proc *np;
  int havekids, kidpid;
  struct proc *p = myproc();
    802028f0:	fffff097          	auipc	ra,0xfffff
    802028f4:	32c080e7          	jalr	812(ra) # 80201c1c <myproc>
    802028f8:	892a                	mv	s2,a0

  // 必须使用 p->lock，确保与 exit() 中的唤醒逻辑同步
  acquire(&p->lock);
    802028fa:	ffffe097          	auipc	ra,0xffffe
    802028fe:	df4080e7          	jalr	-524(ra) # 802006ee <acquire>

  for(;;){
    havekids = 0;
    80202902:	4c81                	li	s9,0
          continue;

        acquire(&np->lock);
        havekids = 1;

        if(np->state == ZOMBIE){
    80202904:	4a91                	li	s5,4
        havekids = 1;
    80202906:	4b05                	li	s6,1
    for(np = proc; np < &proc[NPROC]; np++){
    80202908:	00025997          	auipc	s3,0x25
    8020290c:	7e898993          	addi	s3,s3,2024 # 802280f0 <bcache>
      release(&p->lock);
      return -1;
    }
    
    // 如果 options 是 1 (WNOHANG)，且子进程还在运行，不阻塞直接返回 0
    if(options & 1){
    80202910:	001bfb93          	andi	s7,s7,1
    80202914:	a0f1                	j	802029e0 <wait4+0x112>
        acquire(&np->lock);
    80202916:	8526                	mv	a0,s1
    80202918:	ffffe097          	auipc	ra,0xffffe
    8020291c:	dd6080e7          	jalr	-554(ra) # 802006ee <acquire>
        if(np->state == ZOMBIE){
    80202920:	4c9c                	lw	a5,24(s1)
    80202922:	03578563          	beq	a5,s5,8020294c <wait4+0x7e>
        release(&np->lock);
    80202926:	8526                	mv	a0,s1
    80202928:	ffffe097          	auipc	ra,0xffffe
    8020292c:	e1a080e7          	jalr	-486(ra) # 80200742 <release>
        havekids = 1;
    80202930:	875a                	mv	a4,s6
    for(np = proc; np < &proc[NPROC]; np++){
    80202932:	47848493          	addi	s1,s1,1144
    80202936:	09348863          	beq	s1,s3,802029c6 <wait4+0xf8>
      if(np->parent == p){
    8020293a:	709c                	ld	a5,32(s1)
    8020293c:	ff279be3          	bne	a5,s2,80202932 <wait4+0x64>
        if(pid > 0 && np->pid != pid)
    80202940:	fd405be3          	blez	s4,80202916 <wait4+0x48>
    80202944:	5c9c                	lw	a5,56(s1)
    80202946:	fd4788e3          	beq	a5,s4,80202916 <wait4+0x48>
    8020294a:	b7e5                	j	80202932 <wait4+0x64>
          kidpid = np->pid;
    8020294c:	0384ad03          	lw	s10,56(s1)
          int status = (np->xstate << 8);
    80202950:	58dc                	lw	a5,52(s1)
    80202952:	0087979b          	slliw	a5,a5,0x8
    80202956:	f8f42e23          	sw	a5,-100(s0)
          if(addr != 0 && copyout2(addr, (char *)&status, sizeof(status)) < 0) {
    8020295a:	000c0c63          	beqz	s8,80202972 <wait4+0xa4>
    8020295e:	4611                	li	a2,4
    80202960:	f9c40593          	addi	a1,s0,-100
    80202964:	8562                	mv	a0,s8
    80202966:	fffff097          	auipc	ra,0xfffff
    8020296a:	a68080e7          	jalr	-1432(ra) # 802013ce <copyout2>
    8020296e:	04054063          	bltz	a0,802029ae <wait4+0xe0>
          freeproc(np);
    80202972:	8526                	mv	a0,s1
    80202974:	fffff097          	auipc	ra,0xfffff
    80202978:	47a080e7          	jalr	1146(ra) # 80201dee <freeproc>
          release(&np->lock);
    8020297c:	8526                	mv	a0,s1
    8020297e:	ffffe097          	auipc	ra,0xffffe
    80202982:	dc4080e7          	jalr	-572(ra) # 80200742 <release>
          release(&p->lock);
    80202986:	854a                	mv	a0,s2
    80202988:	ffffe097          	auipc	ra,0xffffe
    8020298c:	dba080e7          	jalr	-582(ra) # 80200742 <release>
    }

    // 阻塞等待子进程退出
    sleep(p, &p->lock);
  }
    80202990:	856a                	mv	a0,s10
    80202992:	70a6                	ld	ra,104(sp)
    80202994:	7406                	ld	s0,96(sp)
    80202996:	64e6                	ld	s1,88(sp)
    80202998:	6946                	ld	s2,80(sp)
    8020299a:	69a6                	ld	s3,72(sp)
    8020299c:	6a06                	ld	s4,64(sp)
    8020299e:	7ae2                	ld	s5,56(sp)
    802029a0:	7b42                	ld	s6,48(sp)
    802029a2:	7ba2                	ld	s7,40(sp)
    802029a4:	7c02                	ld	s8,32(sp)
    802029a6:	6ce2                	ld	s9,24(sp)
    802029a8:	6d42                	ld	s10,16(sp)
    802029aa:	6165                	addi	sp,sp,112
    802029ac:	8082                	ret
            release(&np->lock);
    802029ae:	8526                	mv	a0,s1
    802029b0:	ffffe097          	auipc	ra,0xffffe
    802029b4:	d92080e7          	jalr	-622(ra) # 80200742 <release>
            release(&p->lock);
    802029b8:	854a                	mv	a0,s2
    802029ba:	ffffe097          	auipc	ra,0xffffe
    802029be:	d88080e7          	jalr	-632(ra) # 80200742 <release>
            return -1;
    802029c2:	5d7d                	li	s10,-1
    802029c4:	b7f1                	j	80202990 <wait4+0xc2>
    if(!havekids || p->killed){
    802029c6:	c31d                	beqz	a4,802029ec <wait4+0x11e>
    802029c8:	03092d03          	lw	s10,48(s2)
    802029cc:	020d1063          	bnez	s10,802029ec <wait4+0x11e>
    if(options & 1){
    802029d0:	020b9563          	bnez	s7,802029fa <wait4+0x12c>
    sleep(p, &p->lock);
    802029d4:	85ca                	mv	a1,s2
    802029d6:	854a                	mv	a0,s2
    802029d8:	00000097          	auipc	ra,0x0
    802029dc:	b52080e7          	jalr	-1198(ra) # 8020252a <sleep>
    havekids = 0;
    802029e0:	8766                	mv	a4,s9
    for(np = proc; np < &proc[NPROC]; np++){
    802029e2:	00017497          	auipc	s1,0x17
    802029e6:	79e48493          	addi	s1,s1,1950 # 8021a180 <proc>
    802029ea:	bf81                	j	8020293a <wait4+0x6c>
      release(&p->lock);
    802029ec:	854a                	mv	a0,s2
    802029ee:	ffffe097          	auipc	ra,0xffffe
    802029f2:	d54080e7          	jalr	-684(ra) # 80200742 <release>
      return -1;
    802029f6:	5d7d                	li	s10,-1
    802029f8:	bf61                	j	80202990 <wait4+0xc2>
        release(&p->lock);
    802029fa:	854a                	mv	a0,s2
    802029fc:	ffffe097          	auipc	ra,0xffffe
    80202a00:	d46080e7          	jalr	-698(ra) # 80200742 <release>
        return 0;
    80202a04:	b771                	j	80202990 <wait4+0xc2>

0000000080202a06 <swtch>:
    80202a06:	00153023          	sd	ra,0(a0)
    80202a0a:	00253423          	sd	sp,8(a0)
    80202a0e:	e900                	sd	s0,16(a0)
    80202a10:	ed04                	sd	s1,24(a0)
    80202a12:	03253023          	sd	s2,32(a0)
    80202a16:	03353423          	sd	s3,40(a0)
    80202a1a:	03453823          	sd	s4,48(a0)
    80202a1e:	03553c23          	sd	s5,56(a0)
    80202a22:	05653023          	sd	s6,64(a0)
    80202a26:	05753423          	sd	s7,72(a0)
    80202a2a:	05853823          	sd	s8,80(a0)
    80202a2e:	05953c23          	sd	s9,88(a0)
    80202a32:	07a53023          	sd	s10,96(a0)
    80202a36:	07b53423          	sd	s11,104(a0)
    80202a3a:	0005b083          	ld	ra,0(a1)
    80202a3e:	0085b103          	ld	sp,8(a1)
    80202a42:	6980                	ld	s0,16(a1)
    80202a44:	6d84                	ld	s1,24(a1)
    80202a46:	0205b903          	ld	s2,32(a1)
    80202a4a:	0285b983          	ld	s3,40(a1)
    80202a4e:	0305ba03          	ld	s4,48(a1)
    80202a52:	0385ba83          	ld	s5,56(a1)
    80202a56:	0405bb03          	ld	s6,64(a1)
    80202a5a:	0485bb83          	ld	s7,72(a1)
    80202a5e:	0505bc03          	ld	s8,80(a1)
    80202a62:	0585bc83          	ld	s9,88(a1)
    80202a66:	0605bd03          	ld	s10,96(a1)
    80202a6a:	0685bd83          	ld	s11,104(a1)
    80202a6e:	8082                	ret

0000000080202a70 <trapinithart>:
// }

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80202a70:	1141                	addi	sp,sp,-16
    80202a72:	e406                	sd	ra,8(sp)
    80202a74:	e022                	sd	s0,0(sp)
    80202a76:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202a78:	0000f797          	auipc	a5,0xf
    80202a7c:	4f07b783          	ld	a5,1264(a5) # 80211f68 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202a80:	10579073          	csrw	stvec,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202a84:	100027f3          	csrr	a5,sstatus
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202a88:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202a8c:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80202a90:	104027f3          	csrr	a5,sie
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
    80202a94:	2227e793          	ori	a5,a5,546
  asm volatile("csrw sie, %0" : : "r" (x));
    80202a98:	10479073          	csrw	sie,a5
  set_next_timeout();
    80202a9c:	00004097          	auipc	ra,0x4
    80202aa0:	a6a080e7          	jalr	-1430(ra) # 80206506 <set_next_timeout>
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}
    80202aa4:	60a2                	ld	ra,8(sp)
    80202aa6:	6402                	ld	s0,0(sp)
    80202aa8:	0141                	addi	sp,sp,16
    80202aaa:	8082                	ret

0000000080202aac <usertrapret>:
//
// return to user space
//
void
usertrapret(void)
{
    80202aac:	1141                	addi	sp,sp,-16
    80202aae:	e406                	sd	ra,8(sp)
    80202ab0:	e022                	sd	s0,0(sp)
    80202ab2:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80202ab4:	fffff097          	auipc	ra,0xfffff
    80202ab8:	168080e7          	jalr	360(ra) # 80201c1c <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202abc:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    80202ac0:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202ac2:	10079073          	csrw	sstatus,a5
  // kerneltrap() to usertrap(), so turn off interrupts until
  // we're back in user space, where usertrap() is correct.
  intr_off();

  // send syscalls, interrupts, and exceptions to trampoline.S
  w_stvec(TRAMPOLINE + (uservec - trampoline));
    80202ac6:	0000f697          	auipc	a3,0xf
    80202aca:	4926b683          	ld	a3,1170(a3) # 80211f58 <_GLOBAL_OFFSET_TABLE_+0x8>
    80202ace:	0000f717          	auipc	a4,0xf
    80202ad2:	4ba73703          	ld	a4,1210(a4) # 80211f88 <_GLOBAL_OFFSET_TABLE_+0x38>
    80202ad6:	8f15                	sub	a4,a4,a3
    80202ad8:	040007b7          	lui	a5,0x4000
    80202adc:	17fd                	addi	a5,a5,-1 # 3ffffff <_entry-0x7c200001>
    80202ade:	07b2                	slli	a5,a5,0xc
    80202ae0:	973e                	add	a4,a4,a5
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202ae2:	10571073          	csrw	stvec,a4

  // set up trapframe values that uservec will need when
  // the process next re-enters the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    80202ae6:	7138                	ld	a4,96(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80202ae8:	18002673          	csrr	a2,satp
    80202aec:	e310                	sd	a2,0(a4)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80202aee:	7130                	ld	a2,96(a0)
    80202af0:	6138                	ld	a4,64(a0)
    80202af2:	6585                	lui	a1,0x1
    80202af4:	972e                	add	a4,a4,a1
    80202af6:	e618                	sd	a4,8(a2)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80202af8:	7138                	ld	a4,96(a0)
    80202afa:	00000617          	auipc	a2,0x0
    80202afe:	0fc60613          	addi	a2,a2,252 # 80202bf6 <usertrap>
    80202b02:	eb10                	sd	a2,16(a4)
  p->trapframe->kernel_hartid = r_tp();         // hartid for cpuid()
    80202b04:	7138                	ld	a4,96(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80202b06:	8612                	mv	a2,tp
    80202b08:	f310                	sd	a2,32(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202b0a:	10002773          	csrr	a4,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.
  
  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80202b0e:	eff77713          	andi	a4,a4,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    80202b12:	02076713          	ori	a4,a4,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202b16:	10071073          	csrw	sstatus,a4
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80202b1a:	7138                	ld	a4,96(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202b1c:	6f18                	ld	a4,24(a4)
    80202b1e:	14171073          	csrw	sepc,a4

  // tell trampoline.S the user page table to switch to.
  // printf("[usertrapret]p->pagetable: %p\n", p->pagetable);
  uint64 satp = MAKE_SATP(p->pagetable);
    80202b22:	692c                	ld	a1,80(a0)
    80202b24:	81b1                	srli	a1,a1,0xc

  // jump to trampoline.S at the top of memory, which 
  // switches to the user page table, restores user registers,
  // and switches to user mode with sret.
  uint64 fn = TRAMPOLINE + (userret - trampoline);
    80202b26:	0000f717          	auipc	a4,0xf
    80202b2a:	43a73703          	ld	a4,1082(a4) # 80211f60 <_GLOBAL_OFFSET_TABLE_+0x10>
    80202b2e:	8f15                	sub	a4,a4,a3
    80202b30:	97ba                	add	a5,a5,a4
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
    80202b32:	577d                	li	a4,-1
    80202b34:	177e                	slli	a4,a4,0x3f
    80202b36:	8dd9                	or	a1,a1,a4
    80202b38:	02000537          	lui	a0,0x2000
    80202b3c:	157d                	addi	a0,a0,-1 # 1ffffff <_entry-0x7e200001>
    80202b3e:	0536                	slli	a0,a0,0xd
    80202b40:	9782                	jalr	a5
}
    80202b42:	60a2                	ld	ra,8(sp)
    80202b44:	6402                	ld	s0,0(sp)
    80202b46:	0141                	addi	sp,sp,16
    80202b48:	8082                	ret

0000000080202b4a <devintr>:
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202b4a:	142027f3          	csrr	a5,scause
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
    80202b4e:	4501                	li	a0,0
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b50:	0a07d263          	bgez	a5,80202bf4 <devintr+0xaa>
int devintr(void) {
    80202b54:	1101                	addi	sp,sp,-32
    80202b56:	ec06                	sd	ra,24(sp)
    80202b58:	e822                	sd	s0,16(sp)
    80202b5a:	1000                	addi	s0,sp,32
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
    80202b5c:	0ff7f713          	zext.b	a4,a5
    80202b60:	46a5                	li	a3,9
    80202b62:	00d70c63          	beq	a4,a3,80202b7a <devintr+0x30>
	else if (0x8000000000000005L == scause) {
    80202b66:	577d                	li	a4,-1
    80202b68:	177e                	slli	a4,a4,0x3f
    80202b6a:	0715                	addi	a4,a4,5
	else { return 0;}
    80202b6c:	4501                	li	a0,0
	else if (0x8000000000000005L == scause) {
    80202b6e:	06e78d63          	beq	a5,a4,80202be8 <devintr+0x9e>
}
    80202b72:	60e2                	ld	ra,24(sp)
    80202b74:	6442                	ld	s0,16(sp)
    80202b76:	6105                	addi	sp,sp,32
    80202b78:	8082                	ret
    80202b7a:	e426                	sd	s1,8(sp)
		int irq = plic_claim();
    80202b7c:	00005097          	auipc	ra,0x5
    80202b80:	4e4080e7          	jalr	1252(ra) # 80208060 <plic_claim>
    80202b84:	84aa                	mv	s1,a0
		if (UART_IRQ == irq) {
    80202b86:	47a9                	li	a5,10
    80202b88:	00f50963          	beq	a0,a5,80202b9a <devintr+0x50>
		else if (DISK_IRQ == irq) {
    80202b8c:	4785                	li	a5,1
    80202b8e:	02f50e63          	beq	a0,a5,80202bca <devintr+0x80>
		return 1;
    80202b92:	4505                	li	a0,1
		else if (irq) {
    80202b94:	e0a1                	bnez	s1,80202bd4 <devintr+0x8a>
    80202b96:	64a2                	ld	s1,8(sp)
    80202b98:	bfe9                	j	80202b72 <devintr+0x28>
	return SBI_CALL_0(SBI_CONSOLE_GETCHAR);
    80202b9a:	4501                	li	a0,0
    80202b9c:	4581                	li	a1,0
    80202b9e:	4601                	li	a2,0
    80202ba0:	4681                	li	a3,0
    80202ba2:	4889                	li	a7,2
    80202ba4:	00000073          	ecall
    80202ba8:	2501                	sext.w	a0,a0
			if (-1 != c) {
    80202baa:	57fd                	li	a5,-1
    80202bac:	00f51a63          	bne	a0,a5,80202bc0 <devintr+0x76>
		if (irq) { plic_complete(irq);}
    80202bb0:	8526                	mv	a0,s1
    80202bb2:	00005097          	auipc	ra,0x5
    80202bb6:	4d8080e7          	jalr	1240(ra) # 8020808a <plic_complete>
		return 1;
    80202bba:	4505                	li	a0,1
    80202bbc:	64a2                	ld	s1,8(sp)
    80202bbe:	bf55                	j	80202b72 <devintr+0x28>
				consoleintr(c);
    80202bc0:	00005097          	auipc	ra,0x5
    80202bc4:	6ec080e7          	jalr	1772(ra) # 802082ac <consoleintr>
    80202bc8:	b7e5                	j	80202bb0 <devintr+0x66>
			disk_intr();
    80202bca:	00004097          	auipc	ra,0x4
    80202bce:	9fc080e7          	jalr	-1540(ra) # 802065c6 <disk_intr>
		if (irq) { plic_complete(irq);}
    80202bd2:	bff9                	j	80202bb0 <devintr+0x66>
			printf("unexpected interrupt irq = %d\n", irq);
    80202bd4:	85a6                	mv	a1,s1
    80202bd6:	00008517          	auipc	a0,0x8
    80202bda:	b2a50513          	addi	a0,a0,-1238 # 8020a700 <etext+0x700>
    80202bde:	ffffd097          	auipc	ra,0xffffd
    80202be2:	5b0080e7          	jalr	1456(ra) # 8020018e <printf>
		if (irq) { plic_complete(irq);}
    80202be6:	b7e9                	j	80202bb0 <devintr+0x66>
		timer_tick();
    80202be8:	00004097          	auipc	ra,0x4
    80202bec:	944080e7          	jalr	-1724(ra) # 8020652c <timer_tick>
		return 2;
    80202bf0:	4509                	li	a0,2
    80202bf2:	b741                	j	80202b72 <devintr+0x28>
}
    80202bf4:	8082                	ret

0000000080202bf6 <usertrap>:
{
    80202bf6:	7139                	addi	sp,sp,-64
    80202bf8:	fc06                	sd	ra,56(sp)
    80202bfa:	f822                	sd	s0,48(sp)
    80202bfc:	0080                	addi	s0,sp,64
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202bfe:	100027f3          	csrr	a5,sstatus
  if((r_sstatus() & SSTATUS_SPP) != 0)
    80202c02:	1007f793          	andi	a5,a5,256
    80202c06:	e7a5                	bnez	a5,80202c6e <usertrap+0x78>
    80202c08:	f426                	sd	s1,40(sp)
    80202c0a:	f04a                	sd	s2,32(sp)
  asm volatile("csrw stvec, %0" : : "r" (x));
    80202c0c:	0000f797          	auipc	a5,0xf
    80202c10:	35c7b783          	ld	a5,860(a5) # 80211f68 <_GLOBAL_OFFSET_TABLE_+0x18>
    80202c14:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80202c18:	fffff097          	auipc	ra,0xfffff
    80202c1c:	004080e7          	jalr	4(ra) # 80201c1c <myproc>
    80202c20:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80202c22:	713c                	ld	a5,96(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202c24:	14102773          	csrr	a4,sepc
    80202c28:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202c2a:	14202773          	csrr	a4,scause
  if(r_scause() == 8){
    80202c2e:	47a1                	li	a5,8
    80202c30:	06f71263          	bne	a4,a5,80202c94 <usertrap+0x9e>
    if(p->killed)
    80202c34:	591c                	lw	a5,48(a0)
    80202c36:	eba9                	bnez	a5,80202c88 <usertrap+0x92>
    p->trapframe->epc += 4;
    80202c38:	70b8                	ld	a4,96(s1)
    80202c3a:	6f1c                	ld	a5,24(a4)
    80202c3c:	0791                	addi	a5,a5,4
    80202c3e:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202c40:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80202c44:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202c48:	10079073          	csrw	sstatus,a5
    syscall();
    80202c4c:	00000097          	auipc	ra,0x0
    80202c50:	7a4080e7          	jalr	1956(ra) # 802033f0 <syscall>
  if(p->killed)
    80202c54:	589c                	lw	a5,48(s1)
    80202c56:	26079263          	bnez	a5,80202eba <usertrap+0x2c4>
  usertrapret();
    80202c5a:	00000097          	auipc	ra,0x0
    80202c5e:	e52080e7          	jalr	-430(ra) # 80202aac <usertrapret>
    80202c62:	74a2                	ld	s1,40(sp)
    80202c64:	7902                	ld	s2,32(sp)
}
    80202c66:	70e2                	ld	ra,56(sp)
    80202c68:	7442                	ld	s0,48(sp)
    80202c6a:	6121                	addi	sp,sp,64
    80202c6c:	8082                	ret
    80202c6e:	f426                	sd	s1,40(sp)
    80202c70:	f04a                	sd	s2,32(sp)
    80202c72:	ec4e                	sd	s3,24(sp)
    80202c74:	e852                	sd	s4,16(sp)
    80202c76:	e456                	sd	s5,8(sp)
    panic("usertrap: not from user mode");
    80202c78:	00008517          	auipc	a0,0x8
    80202c7c:	aa850513          	addi	a0,a0,-1368 # 8020a720 <etext+0x720>
    80202c80:	ffffd097          	auipc	ra,0xffffd
    80202c84:	4c4080e7          	jalr	1220(ra) # 80200144 <panic>
      exit(-1);
    80202c88:	557d                	li	a0,-1
    80202c8a:	fffff097          	auipc	ra,0xfffff
    80202c8e:	75a080e7          	jalr	1882(ra) # 802023e4 <exit>
    80202c92:	b75d                	j	80202c38 <usertrap+0x42>
  } else if((which_dev = devintr()) != 0){
    80202c94:	00000097          	auipc	ra,0x0
    80202c98:	eb6080e7          	jalr	-330(ra) # 80202b4a <devintr>
    80202c9c:	892a                	mv	s2,a0
    80202c9e:	20051b63          	bnez	a0,80202eb4 <usertrap+0x2be>
    80202ca2:	ec4e                	sd	s3,24(sp)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202ca4:	14202573          	csrr	a0,scause
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202ca8:	143029f3          	csrr	s3,stval
    if (scause == 12 || scause == 13 || scause == 15) {
    80202cac:	ff450713          	addi	a4,a0,-12
    80202cb0:	4785                	li	a5,1
    80202cb2:	00e7f563          	bgeu	a5,a4,80202cbc <usertrap+0xc6>
    80202cb6:	47bd                	li	a5,15
    80202cb8:	1af51563          	bne	a0,a5,80202e62 <usertrap+0x26c>
    80202cbc:	17848793          	addi	a5,s1,376
{
    80202cc0:	874a                	mv	a4,s2
      for (int i = 0; i < NVMA; i++) {
    80202cc2:	45c1                	li	a1,16
    80202cc4:	a025                	j	80202cec <usertrap+0xf6>
    80202cc6:	6a42                	ld	s4,16(sp)
        printf("usertrap(): segfault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202cc8:	86ce                	mv	a3,s3
    80202cca:	16048613          	addi	a2,s1,352
    80202cce:	5c8c                	lw	a1,56(s1)
    80202cd0:	00008517          	auipc	a0,0x8
    80202cd4:	a7050513          	addi	a0,a0,-1424 # 8020a740 <etext+0x740>
    80202cd8:	ffffd097          	auipc	ra,0xffffd
    80202cdc:	4b6080e7          	jalr	1206(ra) # 8020018e <printf>
        p->killed = 1;
    80202ce0:	aa55                	j	80202e94 <usertrap+0x29e>
      for (int i = 0; i < NVMA; i++) {
    80202ce2:	2705                	addiw	a4,a4,1
    80202ce4:	03078793          	addi	a5,a5,48
    80202ce8:	feb700e3          	beq	a4,a1,80202cc8 <usertrap+0xd2>
        if (p->vmas[i].valid && stval >= p->vmas[i].start && stval < p->vmas[i].end) {
    80202cec:	4394                	lw	a3,0(a5)
    80202cee:	daf5                	beqz	a3,80202ce2 <usertrap+0xec>
    80202cf0:	6794                	ld	a3,8(a5)
    80202cf2:	fed9e8e3          	bltu	s3,a3,80202ce2 <usertrap+0xec>
    80202cf6:	6b94                	ld	a3,16(a5)
    80202cf8:	fed9f5e3          	bgeu	s3,a3,80202ce2 <usertrap+0xec>
    80202cfc:	e852                	sd	s4,16(sp)
          v = &p->vmas[i];
    80202cfe:	00171a13          	slli	s4,a4,0x1
    80202d02:	9a3a                	add	s4,s4,a4
    80202d04:	0a12                	slli	s4,s4,0x4
    80202d06:	178a0a13          	addi	s4,s4,376
    80202d0a:	9a26                	add	s4,s4,s1
      if (v == 0) {
    80202d0c:	fa0a0de3          	beqz	s4,80202cc6 <usertrap+0xd0>
        if (
    80202d10:	47b1                	li	a5,12
    80202d12:	02f50763          	beq	a0,a5,80202d40 <usertrap+0x14a>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202d16:	47b5                	li	a5,13
    80202d18:	02f50a63          	beq	a0,a5,80202d4c <usertrap+0x156>
          (scause == 15 && !(v->prot & PROT_WRITE))      // 写缺页，但 VMA 不可写
    80202d1c:	018a2783          	lw	a5,24(s4)
    80202d20:	8b89                	andi	a5,a5,2
    80202d22:	eb9d                	bnez	a5,80202d58 <usertrap+0x162>
          printf("usertrap(): protection fault pid=%d %s, va=%p\n", p->pid, p->name, stval);
    80202d24:	86ce                	mv	a3,s3
    80202d26:	16048613          	addi	a2,s1,352
    80202d2a:	5c8c                	lw	a1,56(s1)
    80202d2c:	00008517          	auipc	a0,0x8
    80202d30:	a3c50513          	addi	a0,a0,-1476 # 8020a768 <etext+0x768>
    80202d34:	ffffd097          	auipc	ra,0xffffd
    80202d38:	45a080e7          	jalr	1114(ra) # 8020018e <printf>
          p->killed = 1;
    80202d3c:	6a42                	ld	s4,16(sp)
    80202d3e:	aa99                	j	80202e94 <usertrap+0x29e>
          (scause == 12 && !(v->prot & PROT_EXEC)) ||    // 取指缺页，但 VMA 不可执行
    80202d40:	018a2783          	lw	a5,24(s4)
    80202d44:	8b91                	andi	a5,a5,4
    80202d46:	dff9                	beqz	a5,80202d24 <usertrap+0x12e>
    80202d48:	e456                	sd	s5,8(sp)
    80202d4a:	a801                	j	80202d5a <usertrap+0x164>
          (scause == 13 && !(v->prot & PROT_READ)) ||    // 读缺页，但 VMA 不可读
    80202d4c:	018a2783          	lw	a5,24(s4)
    80202d50:	8b85                	andi	a5,a5,1
    80202d52:	dbe9                	beqz	a5,80202d24 <usertrap+0x12e>
    80202d54:	e456                	sd	s5,8(sp)
    80202d56:	a011                	j	80202d5a <usertrap+0x164>
    80202d58:	e456                	sd	s5,8(sp)
          char* mem = kalloc(); // 分配一页物理内存
    80202d5a:	ffffe097          	auipc	ra,0xffffe
    80202d5e:	828080e7          	jalr	-2008(ra) # 80200582 <kalloc>
    80202d62:	8aaa                	mv	s5,a0
          if (mem == 0) {
    80202d64:	c945                	beqz	a0,80202e14 <usertrap+0x21e>
          uint64 va_page_start = PGROUNDDOWN(stval); // 计算缺页所在页的起始地址
    80202d66:	77fd                	lui	a5,0xfffff
    80202d68:	00f9f9b3          	and	s3,s3,a5
            memset(mem, 0, PGSIZE); 
    80202d6c:	6605                	lui	a2,0x1
    80202d6e:	4581                	li	a1,0
    80202d70:	ffffe097          	auipc	ra,0xffffe
    80202d74:	a1a080e7          	jalr	-1510(ra) # 8020078a <memset>
            if (v->vm_file) {
    80202d78:	020a3783          	ld	a5,32(s4)
    80202d7c:	cbb1                	beqz	a5,80202dd0 <usertrap+0x1da>
              elock(v->vm_file->ep); // 必须加锁
    80202d7e:	6f88                	ld	a0,24(a5)
    80202d80:	00005097          	auipc	ra,0x5
    80202d84:	a20080e7          	jalr	-1504(ra) # 802077a0 <elock>
              uint64 file_offset = v->offset + (va_page_start - v->start); // 计算文件内偏移
    80202d88:	028a3783          	ld	a5,40(s4)
    80202d8c:	97ce                	add	a5,a5,s3
    80202d8e:	008a3683          	ld	a3,8(s4)
              v->vm_file->ep->cur_clus = v->vm_file->ep->first_clus;
    80202d92:	020a3703          	ld	a4,32(s4)
    80202d96:	6f18                	ld	a4,24(a4)
    80202d98:	10472603          	lw	a2,260(a4)
    80202d9c:	10c72623          	sw	a2,268(a4)
              v->vm_file->ep->clus_cnt = 0;
    80202da0:	020a3703          	ld	a4,32(s4)
    80202da4:	6f18                	ld	a4,24(a4)
    80202da6:	10072823          	sw	zero,272(a4)
              eread(v->vm_file->ep, 0, (uint64)mem, file_offset, PGSIZE); // 读取到内核地址 mem
    80202daa:	020a3503          	ld	a0,32(s4)
    80202dae:	6705                	lui	a4,0x1
    80202db0:	40d786bb          	subw	a3,a5,a3
    80202db4:	8656                	mv	a2,s5
    80202db6:	4581                	li	a1,0
    80202db8:	6d08                	ld	a0,24(a0)
    80202dba:	00004097          	auipc	ra,0x4
    80202dbe:	0ac080e7          	jalr	172(ra) # 80206e66 <eread>
              eunlock(v->vm_file->ep);
    80202dc2:	020a3783          	ld	a5,32(s4)
    80202dc6:	6f88                	ld	a0,24(a5)
    80202dc8:	00005097          	auipc	ra,0x5
    80202dcc:	a0e080e7          	jalr	-1522(ra) # 802077d6 <eunlock>
            if (v->prot & PROT_READ) pte_flags |= PTE_R;
    80202dd0:	018a2783          	lw	a5,24(s4)
    80202dd4:	0017f713          	andi	a4,a5,1
    80202dd8:	4a4d                	li	s4,19
    80202dda:	e311                	bnez	a4,80202dde <usertrap+0x1e8>
            int pte_flags = PTE_U | PTE_V; // PTE_V 必须有，PTE_U 表示用户态可访问
    80202ddc:	4a45                	li	s4,17
            if (v->prot & PROT_WRITE) pte_flags |= PTE_W;
    80202dde:	0027f713          	andi	a4,a5,2
    80202de2:	c319                	beqz	a4,80202de8 <usertrap+0x1f2>
    80202de4:	004a6a13          	ori	s4,s4,4
            if (v->prot & PROT_EXEC) pte_flags |= PTE_X;
    80202de8:	8b91                	andi	a5,a5,4
    80202dea:	c399                	beqz	a5,80202df0 <usertrap+0x1fa>
    80202dec:	008a6a13          	ori	s4,s4,8
            if (mappages(p->pagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags) != 0) {
    80202df0:	8752                	mv	a4,s4
    80202df2:	86d6                	mv	a3,s5
    80202df4:	6605                	lui	a2,0x1
    80202df6:	85ce                	mv	a1,s3
    80202df8:	68a8                	ld	a0,80(s1)
    80202dfa:	ffffe097          	auipc	ra,0xffffe
    80202dfe:	e8e080e7          	jalr	-370(ra) # 80200c88 <mappages>
    80202e02:	c505                	beqz	a0,80202e2a <usertrap+0x234>
              kfree(mem);
    80202e04:	8556                	mv	a0,s5
    80202e06:	ffffd097          	auipc	ra,0xffffd
    80202e0a:	662080e7          	jalr	1634(ra) # 80200468 <kfree>
              p->killed = 1;
    80202e0e:	6a42                	ld	s4,16(sp)
    80202e10:	6aa2                	ld	s5,8(sp)
    80202e12:	a049                	j	80202e94 <usertrap+0x29e>
            printf("usertrap(): out of memory\n");
    80202e14:	00008517          	auipc	a0,0x8
    80202e18:	98450513          	addi	a0,a0,-1660 # 8020a798 <etext+0x798>
    80202e1c:	ffffd097          	auipc	ra,0xffffd
    80202e20:	372080e7          	jalr	882(ra) # 8020018e <printf>
            p->killed = 1;
    80202e24:	6a42                	ld	s4,16(sp)
    80202e26:	6aa2                	ld	s5,8(sp)
    80202e28:	a0b5                	j	80202e94 <usertrap+0x29e>
            else if (mappages(p->kpagetable, va_page_start, PGSIZE, (uint64)mem, pte_flags & ~PTE_U) != 0) {
    80202e2a:	fefa7713          	andi	a4,s4,-17
    80202e2e:	86d6                	mv	a3,s5
    80202e30:	6605                	lui	a2,0x1
    80202e32:	85ce                	mv	a1,s3
    80202e34:	6ca8                	ld	a0,88(s1)
    80202e36:	ffffe097          	auipc	ra,0xffffe
    80202e3a:	e52080e7          	jalr	-430(ra) # 80200c88 <mappages>
    80202e3e:	e519                	bnez	a0,80202e4c <usertrap+0x256>
  asm volatile("sfence.vma");
    80202e40:	12000073          	sfence.vma
}
    80202e44:	69e2                	ld	s3,24(sp)
    80202e46:	6a42                	ld	s4,16(sp)
    80202e48:	6aa2                	ld	s5,8(sp)
    80202e4a:	b529                	j	80202c54 <usertrap+0x5e>
              vmunmap(p->pagetable, va_page_start, 1, 1); 
    80202e4c:	4685                	li	a3,1
    80202e4e:	4605                	li	a2,1
    80202e50:	85ce                	mv	a1,s3
    80202e52:	68a8                	ld	a0,80(s1)
    80202e54:	ffffe097          	auipc	ra,0xffffe
    80202e58:	fee080e7          	jalr	-18(ra) # 80200e42 <vmunmap>
              p->killed = 1;
    80202e5c:	6a42                	ld	s4,16(sp)
    80202e5e:	6aa2                	ld	s5,8(sp)
    80202e60:	a815                	j	80202e94 <usertrap+0x29e>
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202e62:	142025f3          	csrr	a1,scause
      printf("\nusertrap(): unexpected scause %p pid=%d %s\n", r_scause(), p->pid, p->name);
    80202e66:	16048693          	addi	a3,s1,352
    80202e6a:	5c90                	lw	a2,56(s1)
    80202e6c:	00008517          	auipc	a0,0x8
    80202e70:	94c50513          	addi	a0,a0,-1716 # 8020a7b8 <etext+0x7b8>
    80202e74:	ffffd097          	auipc	ra,0xffffd
    80202e78:	31a080e7          	jalr	794(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202e7c:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202e80:	14302673          	csrr	a2,stval
      printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    80202e84:	00008517          	auipc	a0,0x8
    80202e88:	96450513          	addi	a0,a0,-1692 # 8020a7e8 <etext+0x7e8>
    80202e8c:	ffffd097          	auipc	ra,0xffffd
    80202e90:	302080e7          	jalr	770(ra) # 8020018e <printf>
            p->killed = 1;
    80202e94:	4785                	li	a5,1
    80202e96:	d89c                	sw	a5,48(s1)
  if(p->killed)
    80202e98:	69e2                	ld	s3,24(sp)
    exit(-1);
    80202e9a:	557d                	li	a0,-1
    80202e9c:	fffff097          	auipc	ra,0xfffff
    80202ea0:	548080e7          	jalr	1352(ra) # 802023e4 <exit>
  if(which_dev == 2)
    80202ea4:	4789                	li	a5,2
    80202ea6:	daf91ae3          	bne	s2,a5,80202c5a <usertrap+0x64>
    yield();
    80202eaa:	fffff097          	auipc	ra,0xfffff
    80202eae:	644080e7          	jalr	1604(ra) # 802024ee <yield>
    80202eb2:	b365                	j	80202c5a <usertrap+0x64>
  if(p->killed)
    80202eb4:	589c                	lw	a5,48(s1)
    80202eb6:	d7fd                	beqz	a5,80202ea4 <usertrap+0x2ae>
    80202eb8:	b7cd                	j	80202e9a <usertrap+0x2a4>
    80202eba:	4901                	li	s2,0
    80202ebc:	bff9                	j	80202e9a <usertrap+0x2a4>

0000000080202ebe <kerneltrap>:
kerneltrap() {
    80202ebe:	7179                	addi	sp,sp,-48
    80202ec0:	f406                	sd	ra,40(sp)
    80202ec2:	f022                	sd	s0,32(sp)
    80202ec4:	ec26                	sd	s1,24(sp)
    80202ec6:	e84a                	sd	s2,16(sp)
    80202ec8:	e44e                	sd	s3,8(sp)
    80202eca:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202ecc:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ed0:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80202ed4:	142029f3          	csrr	s3,scause
  if((sstatus & SSTATUS_SPP) == 0)
    80202ed8:	1004f793          	andi	a5,s1,256
    80202edc:	cb85                	beqz	a5,80202f0c <kerneltrap+0x4e>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80202ede:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80202ee2:	8b89                	andi	a5,a5,2
  if(intr_get() != 0)
    80202ee4:	ef85                	bnez	a5,80202f1c <kerneltrap+0x5e>
  if((which_dev = devintr()) == 0){
    80202ee6:	00000097          	auipc	ra,0x0
    80202eea:	c64080e7          	jalr	-924(ra) # 80202b4a <devintr>
    80202eee:	cd1d                	beqz	a0,80202f2c <kerneltrap+0x6e>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202ef0:	4789                	li	a5,2
    80202ef2:	08f50b63          	beq	a0,a5,80202f88 <kerneltrap+0xca>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80202ef6:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80202efa:	10049073          	csrw	sstatus,s1
}
    80202efe:	70a2                	ld	ra,40(sp)
    80202f00:	7402                	ld	s0,32(sp)
    80202f02:	64e2                	ld	s1,24(sp)
    80202f04:	6942                	ld	s2,16(sp)
    80202f06:	69a2                	ld	s3,8(sp)
    80202f08:	6145                	addi	sp,sp,48
    80202f0a:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80202f0c:	00008517          	auipc	a0,0x8
    80202f10:	8fc50513          	addi	a0,a0,-1796 # 8020a808 <etext+0x808>
    80202f14:	ffffd097          	auipc	ra,0xffffd
    80202f18:	230080e7          	jalr	560(ra) # 80200144 <panic>
    panic("kerneltrap: interrupts enabled");
    80202f1c:	00008517          	auipc	a0,0x8
    80202f20:	91450513          	addi	a0,a0,-1772 # 8020a830 <etext+0x830>
    80202f24:	ffffd097          	auipc	ra,0xffffd
    80202f28:	220080e7          	jalr	544(ra) # 80200144 <panic>
    printf("\nscause %p\n", scause);
    80202f2c:	85ce                	mv	a1,s3
    80202f2e:	00008517          	auipc	a0,0x8
    80202f32:	92250513          	addi	a0,a0,-1758 # 8020a850 <etext+0x850>
    80202f36:	ffffd097          	auipc	ra,0xffffd
    80202f3a:	258080e7          	jalr	600(ra) # 8020018e <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80202f3e:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    80202f42:	14302673          	csrr	a2,stval
  asm volatile("mv %0, tp" : "=r" (x) );
    80202f46:	8692                	mv	a3,tp
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    80202f48:	00008517          	auipc	a0,0x8
    80202f4c:	91850513          	addi	a0,a0,-1768 # 8020a860 <etext+0x860>
    80202f50:	ffffd097          	auipc	ra,0xffffd
    80202f54:	23e080e7          	jalr	574(ra) # 8020018e <printf>
    struct proc *p = myproc();
    80202f58:	fffff097          	auipc	ra,0xfffff
    80202f5c:	cc4080e7          	jalr	-828(ra) # 80201c1c <myproc>
    if (p != 0) {
    80202f60:	cd01                	beqz	a0,80202f78 <kerneltrap+0xba>
      printf("pid: %d, name: %s\n", p->pid, p->name);
    80202f62:	16050613          	addi	a2,a0,352
    80202f66:	5d0c                	lw	a1,56(a0)
    80202f68:	00008517          	auipc	a0,0x8
    80202f6c:	91850513          	addi	a0,a0,-1768 # 8020a880 <etext+0x880>
    80202f70:	ffffd097          	auipc	ra,0xffffd
    80202f74:	21e080e7          	jalr	542(ra) # 8020018e <printf>
    panic("kerneltrap");
    80202f78:	00008517          	auipc	a0,0x8
    80202f7c:	92050513          	addi	a0,a0,-1760 # 8020a898 <etext+0x898>
    80202f80:	ffffd097          	auipc	ra,0xffffd
    80202f84:	1c4080e7          	jalr	452(ra) # 80200144 <panic>
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    80202f88:	fffff097          	auipc	ra,0xfffff
    80202f8c:	c94080e7          	jalr	-876(ra) # 80201c1c <myproc>
    80202f90:	d13d                	beqz	a0,80202ef6 <kerneltrap+0x38>
    80202f92:	fffff097          	auipc	ra,0xfffff
    80202f96:	c8a080e7          	jalr	-886(ra) # 80201c1c <myproc>
    80202f9a:	4d18                	lw	a4,24(a0)
    80202f9c:	478d                	li	a5,3
    80202f9e:	f4f71ce3          	bne	a4,a5,80202ef6 <kerneltrap+0x38>
    yield();
    80202fa2:	fffff097          	auipc	ra,0xfffff
    80202fa6:	54c080e7          	jalr	1356(ra) # 802024ee <yield>
    80202faa:	b7b1                	j	80202ef6 <kerneltrap+0x38>

0000000080202fac <trapframedump>:

void trapframedump(struct trapframe *tf)
{
    80202fac:	1101                	addi	sp,sp,-32
    80202fae:	ec06                	sd	ra,24(sp)
    80202fb0:	e822                	sd	s0,16(sp)
    80202fb2:	e426                	sd	s1,8(sp)
    80202fb4:	1000                	addi	s0,sp,32
    80202fb6:	84aa                	mv	s1,a0
  printf("a0: %p\t", tf->a0);
    80202fb8:	792c                	ld	a1,112(a0)
    80202fba:	00008517          	auipc	a0,0x8
    80202fbe:	8ee50513          	addi	a0,a0,-1810 # 8020a8a8 <etext+0x8a8>
    80202fc2:	ffffd097          	auipc	ra,0xffffd
    80202fc6:	1cc080e7          	jalr	460(ra) # 8020018e <printf>
  printf("a1: %p\t", tf->a1);
    80202fca:	7cac                	ld	a1,120(s1)
    80202fcc:	00008517          	auipc	a0,0x8
    80202fd0:	8e450513          	addi	a0,a0,-1820 # 8020a8b0 <etext+0x8b0>
    80202fd4:	ffffd097          	auipc	ra,0xffffd
    80202fd8:	1ba080e7          	jalr	442(ra) # 8020018e <printf>
  printf("a2: %p\t", tf->a2);
    80202fdc:	60cc                	ld	a1,128(s1)
    80202fde:	00008517          	auipc	a0,0x8
    80202fe2:	8da50513          	addi	a0,a0,-1830 # 8020a8b8 <etext+0x8b8>
    80202fe6:	ffffd097          	auipc	ra,0xffffd
    80202fea:	1a8080e7          	jalr	424(ra) # 8020018e <printf>
  printf("a3: %p\n", tf->a3);
    80202fee:	64cc                	ld	a1,136(s1)
    80202ff0:	00008517          	auipc	a0,0x8
    80202ff4:	8d050513          	addi	a0,a0,-1840 # 8020a8c0 <etext+0x8c0>
    80202ff8:	ffffd097          	auipc	ra,0xffffd
    80202ffc:	196080e7          	jalr	406(ra) # 8020018e <printf>
  printf("a4: %p\t", tf->a4);
    80203000:	68cc                	ld	a1,144(s1)
    80203002:	00008517          	auipc	a0,0x8
    80203006:	8c650513          	addi	a0,a0,-1850 # 8020a8c8 <etext+0x8c8>
    8020300a:	ffffd097          	auipc	ra,0xffffd
    8020300e:	184080e7          	jalr	388(ra) # 8020018e <printf>
  printf("a5: %p\t", tf->a5);
    80203012:	6ccc                	ld	a1,152(s1)
    80203014:	00008517          	auipc	a0,0x8
    80203018:	8bc50513          	addi	a0,a0,-1860 # 8020a8d0 <etext+0x8d0>
    8020301c:	ffffd097          	auipc	ra,0xffffd
    80203020:	172080e7          	jalr	370(ra) # 8020018e <printf>
  printf("a6: %p\t", tf->a6);
    80203024:	70cc                	ld	a1,160(s1)
    80203026:	00008517          	auipc	a0,0x8
    8020302a:	8b250513          	addi	a0,a0,-1870 # 8020a8d8 <etext+0x8d8>
    8020302e:	ffffd097          	auipc	ra,0xffffd
    80203032:	160080e7          	jalr	352(ra) # 8020018e <printf>
  printf("a7: %p\n", tf->a7);
    80203036:	74cc                	ld	a1,168(s1)
    80203038:	00008517          	auipc	a0,0x8
    8020303c:	8a850513          	addi	a0,a0,-1880 # 8020a8e0 <etext+0x8e0>
    80203040:	ffffd097          	auipc	ra,0xffffd
    80203044:	14e080e7          	jalr	334(ra) # 8020018e <printf>
  printf("t0: %p\t", tf->t0);
    80203048:	64ac                	ld	a1,72(s1)
    8020304a:	00008517          	auipc	a0,0x8
    8020304e:	89e50513          	addi	a0,a0,-1890 # 8020a8e8 <etext+0x8e8>
    80203052:	ffffd097          	auipc	ra,0xffffd
    80203056:	13c080e7          	jalr	316(ra) # 8020018e <printf>
  printf("t1: %p\t", tf->t1);
    8020305a:	68ac                	ld	a1,80(s1)
    8020305c:	00008517          	auipc	a0,0x8
    80203060:	89450513          	addi	a0,a0,-1900 # 8020a8f0 <etext+0x8f0>
    80203064:	ffffd097          	auipc	ra,0xffffd
    80203068:	12a080e7          	jalr	298(ra) # 8020018e <printf>
  printf("t2: %p\t", tf->t2);
    8020306c:	6cac                	ld	a1,88(s1)
    8020306e:	00008517          	auipc	a0,0x8
    80203072:	88a50513          	addi	a0,a0,-1910 # 8020a8f8 <etext+0x8f8>
    80203076:	ffffd097          	auipc	ra,0xffffd
    8020307a:	118080e7          	jalr	280(ra) # 8020018e <printf>
  printf("t3: %p\n", tf->t3);
    8020307e:	1004b583          	ld	a1,256(s1)
    80203082:	00008517          	auipc	a0,0x8
    80203086:	87e50513          	addi	a0,a0,-1922 # 8020a900 <etext+0x900>
    8020308a:	ffffd097          	auipc	ra,0xffffd
    8020308e:	104080e7          	jalr	260(ra) # 8020018e <printf>
  printf("t4: %p\t", tf->t4);
    80203092:	1084b583          	ld	a1,264(s1)
    80203096:	00008517          	auipc	a0,0x8
    8020309a:	87250513          	addi	a0,a0,-1934 # 8020a908 <etext+0x908>
    8020309e:	ffffd097          	auipc	ra,0xffffd
    802030a2:	0f0080e7          	jalr	240(ra) # 8020018e <printf>
  printf("t5: %p\t", tf->t5);
    802030a6:	1104b583          	ld	a1,272(s1)
    802030aa:	00008517          	auipc	a0,0x8
    802030ae:	86650513          	addi	a0,a0,-1946 # 8020a910 <etext+0x910>
    802030b2:	ffffd097          	auipc	ra,0xffffd
    802030b6:	0dc080e7          	jalr	220(ra) # 8020018e <printf>
  printf("t6: %p\t", tf->t6);
    802030ba:	1184b583          	ld	a1,280(s1)
    802030be:	00008517          	auipc	a0,0x8
    802030c2:	85a50513          	addi	a0,a0,-1958 # 8020a918 <etext+0x918>
    802030c6:	ffffd097          	auipc	ra,0xffffd
    802030ca:	0c8080e7          	jalr	200(ra) # 8020018e <printf>
  printf("s0: %p\n", tf->s0);
    802030ce:	70ac                	ld	a1,96(s1)
    802030d0:	00008517          	auipc	a0,0x8
    802030d4:	85050513          	addi	a0,a0,-1968 # 8020a920 <etext+0x920>
    802030d8:	ffffd097          	auipc	ra,0xffffd
    802030dc:	0b6080e7          	jalr	182(ra) # 8020018e <printf>
  printf("s1: %p\t", tf->s1);
    802030e0:	74ac                	ld	a1,104(s1)
    802030e2:	00008517          	auipc	a0,0x8
    802030e6:	84650513          	addi	a0,a0,-1978 # 8020a928 <etext+0x928>
    802030ea:	ffffd097          	auipc	ra,0xffffd
    802030ee:	0a4080e7          	jalr	164(ra) # 8020018e <printf>
  printf("s2: %p\t", tf->s2);
    802030f2:	78cc                	ld	a1,176(s1)
    802030f4:	00008517          	auipc	a0,0x8
    802030f8:	83c50513          	addi	a0,a0,-1988 # 8020a930 <etext+0x930>
    802030fc:	ffffd097          	auipc	ra,0xffffd
    80203100:	092080e7          	jalr	146(ra) # 8020018e <printf>
  printf("s3: %p\t", tf->s3);
    80203104:	7ccc                	ld	a1,184(s1)
    80203106:	00008517          	auipc	a0,0x8
    8020310a:	83250513          	addi	a0,a0,-1998 # 8020a938 <etext+0x938>
    8020310e:	ffffd097          	auipc	ra,0xffffd
    80203112:	080080e7          	jalr	128(ra) # 8020018e <printf>
  printf("s4: %p\n", tf->s4);
    80203116:	60ec                	ld	a1,192(s1)
    80203118:	00008517          	auipc	a0,0x8
    8020311c:	82850513          	addi	a0,a0,-2008 # 8020a940 <etext+0x940>
    80203120:	ffffd097          	auipc	ra,0xffffd
    80203124:	06e080e7          	jalr	110(ra) # 8020018e <printf>
  printf("s5: %p\t", tf->s5);
    80203128:	64ec                	ld	a1,200(s1)
    8020312a:	00008517          	auipc	a0,0x8
    8020312e:	81e50513          	addi	a0,a0,-2018 # 8020a948 <etext+0x948>
    80203132:	ffffd097          	auipc	ra,0xffffd
    80203136:	05c080e7          	jalr	92(ra) # 8020018e <printf>
  printf("s6: %p\t", tf->s6);
    8020313a:	68ec                	ld	a1,208(s1)
    8020313c:	00008517          	auipc	a0,0x8
    80203140:	81450513          	addi	a0,a0,-2028 # 8020a950 <etext+0x950>
    80203144:	ffffd097          	auipc	ra,0xffffd
    80203148:	04a080e7          	jalr	74(ra) # 8020018e <printf>
  printf("s7: %p\t", tf->s7);
    8020314c:	6cec                	ld	a1,216(s1)
    8020314e:	00008517          	auipc	a0,0x8
    80203152:	80a50513          	addi	a0,a0,-2038 # 8020a958 <etext+0x958>
    80203156:	ffffd097          	auipc	ra,0xffffd
    8020315a:	038080e7          	jalr	56(ra) # 8020018e <printf>
  printf("s8: %p\n", tf->s8);
    8020315e:	70ec                	ld	a1,224(s1)
    80203160:	00008517          	auipc	a0,0x8
    80203164:	80050513          	addi	a0,a0,-2048 # 8020a960 <etext+0x960>
    80203168:	ffffd097          	auipc	ra,0xffffd
    8020316c:	026080e7          	jalr	38(ra) # 8020018e <printf>
  printf("s9: %p\t", tf->s9);
    80203170:	74ec                	ld	a1,232(s1)
    80203172:	00007517          	auipc	a0,0x7
    80203176:	7f650513          	addi	a0,a0,2038 # 8020a968 <etext+0x968>
    8020317a:	ffffd097          	auipc	ra,0xffffd
    8020317e:	014080e7          	jalr	20(ra) # 8020018e <printf>
  printf("s10: %p\t", tf->s10);
    80203182:	78ec                	ld	a1,240(s1)
    80203184:	00007517          	auipc	a0,0x7
    80203188:	7ec50513          	addi	a0,a0,2028 # 8020a970 <etext+0x970>
    8020318c:	ffffd097          	auipc	ra,0xffffd
    80203190:	002080e7          	jalr	2(ra) # 8020018e <printf>
  printf("s11: %p\t", tf->s11);
    80203194:	7cec                	ld	a1,248(s1)
    80203196:	00007517          	auipc	a0,0x7
    8020319a:	7ea50513          	addi	a0,a0,2026 # 8020a980 <etext+0x980>
    8020319e:	ffffd097          	auipc	ra,0xffffd
    802031a2:	ff0080e7          	jalr	-16(ra) # 8020018e <printf>
  printf("ra: %p\n", tf->ra);
    802031a6:	748c                	ld	a1,40(s1)
    802031a8:	00007517          	auipc	a0,0x7
    802031ac:	46050513          	addi	a0,a0,1120 # 8020a608 <etext+0x608>
    802031b0:	ffffd097          	auipc	ra,0xffffd
    802031b4:	fde080e7          	jalr	-34(ra) # 8020018e <printf>
  printf("sp: %p\t", tf->sp);
    802031b8:	788c                	ld	a1,48(s1)
    802031ba:	00007517          	auipc	a0,0x7
    802031be:	7d650513          	addi	a0,a0,2006 # 8020a990 <etext+0x990>
    802031c2:	ffffd097          	auipc	ra,0xffffd
    802031c6:	fcc080e7          	jalr	-52(ra) # 8020018e <printf>
  printf("gp: %p\t", tf->gp);
    802031ca:	7c8c                	ld	a1,56(s1)
    802031cc:	00007517          	auipc	a0,0x7
    802031d0:	7cc50513          	addi	a0,a0,1996 # 8020a998 <etext+0x998>
    802031d4:	ffffd097          	auipc	ra,0xffffd
    802031d8:	fba080e7          	jalr	-70(ra) # 8020018e <printf>
  printf("tp: %p\t", tf->tp);
    802031dc:	60ac                	ld	a1,64(s1)
    802031de:	00007517          	auipc	a0,0x7
    802031e2:	7c250513          	addi	a0,a0,1986 # 8020a9a0 <etext+0x9a0>
    802031e6:	ffffd097          	auipc	ra,0xffffd
    802031ea:	fa8080e7          	jalr	-88(ra) # 8020018e <printf>
  printf("epc: %p\n", tf->epc);
    802031ee:	6c8c                	ld	a1,24(s1)
    802031f0:	00007517          	auipc	a0,0x7
    802031f4:	7b850513          	addi	a0,a0,1976 # 8020a9a8 <etext+0x9a8>
    802031f8:	ffffd097          	auipc	ra,0xffffd
    802031fc:	f96080e7          	jalr	-106(ra) # 8020018e <printf>
}
    80203200:	60e2                	ld	ra,24(sp)
    80203202:	6442                	ld	s0,16(sp)
    80203204:	64a2                	ld	s1,8(sp)
    80203206:	6105                	addi	sp,sp,32
    80203208:	8082                	ret

000000008020320a <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    8020320a:	1101                	addi	sp,sp,-32
    8020320c:	ec06                	sd	ra,24(sp)
    8020320e:	e822                	sd	s0,16(sp)
    80203210:	e426                	sd	s1,8(sp)
    80203212:	1000                	addi	s0,sp,32
    80203214:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80203216:	fffff097          	auipc	ra,0xfffff
    8020321a:	a06080e7          	jalr	-1530(ra) # 80201c1c <myproc>
  switch (n) {
    8020321e:	4795                	li	a5,5
    80203220:	0497e163          	bltu	a5,s1,80203262 <argraw+0x58>
    80203224:	048a                	slli	s1,s1,0x2
    80203226:	00008717          	auipc	a4,0x8
    8020322a:	c6e70713          	addi	a4,a4,-914 # 8020ae94 <digits+0x14>
    8020322e:	94ba                	add	s1,s1,a4
    80203230:	409c                	lw	a5,0(s1)
    80203232:	97ba                	add	a5,a5,a4
    80203234:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80203236:	713c                	ld	a5,96(a0)
    80203238:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    8020323a:	60e2                	ld	ra,24(sp)
    8020323c:	6442                	ld	s0,16(sp)
    8020323e:	64a2                	ld	s1,8(sp)
    80203240:	6105                	addi	sp,sp,32
    80203242:	8082                	ret
    return p->trapframe->a1;
    80203244:	713c                	ld	a5,96(a0)
    80203246:	7fa8                	ld	a0,120(a5)
    80203248:	bfcd                	j	8020323a <argraw+0x30>
    return p->trapframe->a2;
    8020324a:	713c                	ld	a5,96(a0)
    8020324c:	63c8                	ld	a0,128(a5)
    8020324e:	b7f5                	j	8020323a <argraw+0x30>
    return p->trapframe->a3;
    80203250:	713c                	ld	a5,96(a0)
    80203252:	67c8                	ld	a0,136(a5)
    80203254:	b7dd                	j	8020323a <argraw+0x30>
    return p->trapframe->a4;
    80203256:	713c                	ld	a5,96(a0)
    80203258:	6bc8                	ld	a0,144(a5)
    8020325a:	b7c5                	j	8020323a <argraw+0x30>
    return p->trapframe->a5;
    8020325c:	713c                	ld	a5,96(a0)
    8020325e:	6fc8                	ld	a0,152(a5)
    80203260:	bfe9                	j	8020323a <argraw+0x30>
  panic("argraw");
    80203262:	00007517          	auipc	a0,0x7
    80203266:	75650513          	addi	a0,a0,1878 # 8020a9b8 <etext+0x9b8>
    8020326a:	ffffd097          	auipc	ra,0xffffd
    8020326e:	eda080e7          	jalr	-294(ra) # 80200144 <panic>

0000000080203272 <sys_sysinfo>:
    return 0;
}

uint64
sys_sysinfo(void)
{
    80203272:	7179                	addi	sp,sp,-48
    80203274:	f406                	sd	ra,40(sp)
    80203276:	f022                	sd	s0,32(sp)
    80203278:	ec26                	sd	s1,24(sp)
    8020327a:	1800                	addi	s0,sp,48
  *ip = argraw(n);
    8020327c:	4501                	li	a0,0
    8020327e:	00000097          	auipc	ra,0x0
    80203282:	f8c080e7          	jalr	-116(ra) # 8020320a <argraw>
    80203286:	84aa                	mv	s1,a0
  if (argaddr(0, &addr) < 0) {
    return -1;
  }

  struct sysinfo info;
  info.freemem = freemem_amount();
    80203288:	ffffd097          	auipc	ra,0xffffd
    8020328c:	360080e7          	jalr	864(ra) # 802005e8 <freemem_amount>
    80203290:	fca43823          	sd	a0,-48(s0)
  info.nproc = procnum();
    80203294:	fffff097          	auipc	ra,0xfffff
    80203298:	60a080e7          	jalr	1546(ra) # 8020289e <procnum>
    8020329c:	fca43c23          	sd	a0,-40(s0)

  // if (copyout(p->pagetable, addr, (char *)&info, sizeof(info)) < 0) {
  if (copyout2(addr, (char *)&info, sizeof(info)) < 0) {
    802032a0:	4641                	li	a2,16
    802032a2:	fd040593          	addi	a1,s0,-48
    802032a6:	8526                	mv	a0,s1
    802032a8:	ffffe097          	auipc	ra,0xffffe
    802032ac:	126080e7          	jalr	294(ra) # 802013ce <copyout2>
    return -1;
  }

  return 0;
    802032b0:	957d                	srai	a0,a0,0x3f
    802032b2:	70a2                	ld	ra,40(sp)
    802032b4:	7402                	ld	s0,32(sp)
    802032b6:	64e2                	ld	s1,24(sp)
    802032b8:	6145                	addi	sp,sp,48
    802032ba:	8082                	ret

00000000802032bc <fetchaddr>:
{
    802032bc:	1101                	addi	sp,sp,-32
    802032be:	ec06                	sd	ra,24(sp)
    802032c0:	e822                	sd	s0,16(sp)
    802032c2:	e426                	sd	s1,8(sp)
    802032c4:	e04a                	sd	s2,0(sp)
    802032c6:	1000                	addi	s0,sp,32
    802032c8:	84aa                	mv	s1,a0
    802032ca:	892e                	mv	s2,a1
  struct proc *p = myproc();
    802032cc:	fffff097          	auipc	ra,0xfffff
    802032d0:	950080e7          	jalr	-1712(ra) # 80201c1c <myproc>
  if(addr >= p->sz || addr+sizeof(uint64) > p->sz)
    802032d4:	653c                	ld	a5,72(a0)
    802032d6:	02f4f763          	bgeu	s1,a5,80203304 <fetchaddr+0x48>
    802032da:	00848713          	addi	a4,s1,8
    802032de:	02e7e563          	bltu	a5,a4,80203308 <fetchaddr+0x4c>
  if(copyin2((char *)ip, addr, sizeof(*ip)) != 0)
    802032e2:	4621                	li	a2,8
    802032e4:	85a6                	mv	a1,s1
    802032e6:	854a                	mv	a0,s2
    802032e8:	ffffe097          	auipc	ra,0xffffe
    802032ec:	1b2080e7          	jalr	434(ra) # 8020149a <copyin2>
    802032f0:	00a03533          	snez	a0,a0
    802032f4:	40a00533          	neg	a0,a0
}
    802032f8:	60e2                	ld	ra,24(sp)
    802032fa:	6442                	ld	s0,16(sp)
    802032fc:	64a2                	ld	s1,8(sp)
    802032fe:	6902                	ld	s2,0(sp)
    80203300:	6105                	addi	sp,sp,32
    80203302:	8082                	ret
    return -1;
    80203304:	557d                	li	a0,-1
    80203306:	bfcd                	j	802032f8 <fetchaddr+0x3c>
    80203308:	557d                	li	a0,-1
    8020330a:	b7fd                	j	802032f8 <fetchaddr+0x3c>

000000008020330c <fetchstr>:
{
    8020330c:	1101                	addi	sp,sp,-32
    8020330e:	ec06                	sd	ra,24(sp)
    80203310:	e822                	sd	s0,16(sp)
    80203312:	e426                	sd	s1,8(sp)
    80203314:	1000                	addi	s0,sp,32
    80203316:	84ae                	mv	s1,a1
  int err = copyinstr2(buf, addr, max);
    80203318:	85aa                	mv	a1,a0
    8020331a:	8526                	mv	a0,s1
    8020331c:	ffffe097          	auipc	ra,0xffffe
    80203320:	28c080e7          	jalr	652(ra) # 802015a8 <copyinstr2>
  if(err < 0)
    80203324:	00054763          	bltz	a0,80203332 <fetchstr+0x26>
  return strlen(buf);
    80203328:	8526                	mv	a0,s1
    8020332a:	ffffd097          	auipc	ra,0xffffd
    8020332e:	5dc080e7          	jalr	1500(ra) # 80200906 <strlen>
}
    80203332:	60e2                	ld	ra,24(sp)
    80203334:	6442                	ld	s0,16(sp)
    80203336:	64a2                	ld	s1,8(sp)
    80203338:	6105                	addi	sp,sp,32
    8020333a:	8082                	ret

000000008020333c <argint>:
{
    8020333c:	1101                	addi	sp,sp,-32
    8020333e:	ec06                	sd	ra,24(sp)
    80203340:	e822                	sd	s0,16(sp)
    80203342:	e426                	sd	s1,8(sp)
    80203344:	1000                	addi	s0,sp,32
    80203346:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80203348:	00000097          	auipc	ra,0x0
    8020334c:	ec2080e7          	jalr	-318(ra) # 8020320a <argraw>
    80203350:	c088                	sw	a0,0(s1)
}
    80203352:	4501                	li	a0,0
    80203354:	60e2                	ld	ra,24(sp)
    80203356:	6442                	ld	s0,16(sp)
    80203358:	64a2                	ld	s1,8(sp)
    8020335a:	6105                	addi	sp,sp,32
    8020335c:	8082                	ret

000000008020335e <sys_test_proc>:
sys_test_proc(void) {
    8020335e:	1101                	addi	sp,sp,-32
    80203360:	ec06                	sd	ra,24(sp)
    80203362:	e822                	sd	s0,16(sp)
    80203364:	1000                	addi	s0,sp,32
    argint(0, &n);
    80203366:	fec40593          	addi	a1,s0,-20
    8020336a:	4501                	li	a0,0
    8020336c:	00000097          	auipc	ra,0x0
    80203370:	fd0080e7          	jalr	-48(ra) # 8020333c <argint>
    printf("hello world from proc %d, hart %d, arg %d\n", myproc()->pid, r_tp(), n);
    80203374:	fffff097          	auipc	ra,0xfffff
    80203378:	8a8080e7          	jalr	-1880(ra) # 80201c1c <myproc>
    8020337c:	8612                	mv	a2,tp
    8020337e:	fec42683          	lw	a3,-20(s0)
    80203382:	5d0c                	lw	a1,56(a0)
    80203384:	00007517          	auipc	a0,0x7
    80203388:	63c50513          	addi	a0,a0,1596 # 8020a9c0 <etext+0x9c0>
    8020338c:	ffffd097          	auipc	ra,0xffffd
    80203390:	e02080e7          	jalr	-510(ra) # 8020018e <printf>
}
    80203394:	4501                	li	a0,0
    80203396:	60e2                	ld	ra,24(sp)
    80203398:	6442                	ld	s0,16(sp)
    8020339a:	6105                	addi	sp,sp,32
    8020339c:	8082                	ret

000000008020339e <argaddr>:
{
    8020339e:	1101                	addi	sp,sp,-32
    802033a0:	ec06                	sd	ra,24(sp)
    802033a2:	e822                	sd	s0,16(sp)
    802033a4:	e426                	sd	s1,8(sp)
    802033a6:	1000                	addi	s0,sp,32
    802033a8:	84ae                	mv	s1,a1
  *ip = argraw(n);
    802033aa:	00000097          	auipc	ra,0x0
    802033ae:	e60080e7          	jalr	-416(ra) # 8020320a <argraw>
    802033b2:	e088                	sd	a0,0(s1)
}
    802033b4:	4501                	li	a0,0
    802033b6:	60e2                	ld	ra,24(sp)
    802033b8:	6442                	ld	s0,16(sp)
    802033ba:	64a2                	ld	s1,8(sp)
    802033bc:	6105                	addi	sp,sp,32
    802033be:	8082                	ret

00000000802033c0 <argstr>:
{
    802033c0:	1101                	addi	sp,sp,-32
    802033c2:	ec06                	sd	ra,24(sp)
    802033c4:	e822                	sd	s0,16(sp)
    802033c6:	e426                	sd	s1,8(sp)
    802033c8:	e04a                	sd	s2,0(sp)
    802033ca:	1000                	addi	s0,sp,32
    802033cc:	84ae                	mv	s1,a1
    802033ce:	8932                	mv	s2,a2
  *ip = argraw(n);
    802033d0:	00000097          	auipc	ra,0x0
    802033d4:	e3a080e7          	jalr	-454(ra) # 8020320a <argraw>
  return fetchstr(addr, buf, max);
    802033d8:	864a                	mv	a2,s2
    802033da:	85a6                	mv	a1,s1
    802033dc:	00000097          	auipc	ra,0x0
    802033e0:	f30080e7          	jalr	-208(ra) # 8020330c <fetchstr>
}
    802033e4:	60e2                	ld	ra,24(sp)
    802033e6:	6442                	ld	s0,16(sp)
    802033e8:	64a2                	ld	s1,8(sp)
    802033ea:	6902                	ld	s2,0(sp)
    802033ec:	6105                	addi	sp,sp,32
    802033ee:	8082                	ret

00000000802033f0 <syscall>:
{
    802033f0:	7179                	addi	sp,sp,-48
    802033f2:	f406                	sd	ra,40(sp)
    802033f4:	f022                	sd	s0,32(sp)
    802033f6:	ec26                	sd	s1,24(sp)
    802033f8:	e84a                	sd	s2,16(sp)
    802033fa:	e44e                	sd	s3,8(sp)
    802033fc:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    802033fe:	fffff097          	auipc	ra,0xfffff
    80203402:	81e080e7          	jalr	-2018(ra) # 80201c1c <myproc>
    80203406:	84aa                	mv	s1,a0
  num = p->trapframe->a7;
    80203408:	06053903          	ld	s2,96(a0)
    8020340c:	0a893783          	ld	a5,168(s2)
    80203410:	0007899b          	sext.w	s3,a5
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80203414:	37fd                	addiw	a5,a5,-1 # ffffffffffffefff <ebss_clear+0xffffffff7fdc8fff>
    80203416:	20200713          	li	a4,514
    8020341a:	04f76a63          	bltu	a4,a5,8020346e <syscall+0x7e>
    8020341e:	00399713          	slli	a4,s3,0x3
    80203422:	0000d797          	auipc	a5,0xd
    80203426:	ad678793          	addi	a5,a5,-1322 # 8020fef8 <syscalls>
    8020342a:	97ba                	add	a5,a5,a4
    8020342c:	639c                	ld	a5,0(a5)
    8020342e:	c3a1                	beqz	a5,8020346e <syscall+0x7e>
    p->trapframe->a0 = syscalls[num]();
    80203430:	9782                	jalr	a5
    80203432:	06a93823          	sd	a0,112(s2)
    if (num < 32 && (p->tmask & (1 << num)) != 0) {
    80203436:	47fd                	li	a5,31
    80203438:	0537ca63          	blt	a5,s3,8020348c <syscall+0x9c>
    8020343c:	1704a783          	lw	a5,368(s1)
    80203440:	4137d7bb          	sraw	a5,a5,s3
    80203444:	8b85                	andi	a5,a5,1
    80203446:	c3b9                	beqz	a5,8020348c <syscall+0x9c>
      printf("pid %d: %s -> %d\n", p->pid, sysnames[num], p->trapframe->a0);
    80203448:	70b8                	ld	a4,96(s1)
    8020344a:	098e                	slli	s3,s3,0x3
    8020344c:	0000e797          	auipc	a5,0xe
    80203450:	acc78793          	addi	a5,a5,-1332 # 80210f18 <sysnames>
    80203454:	97ce                	add	a5,a5,s3
    80203456:	7b34                	ld	a3,112(a4)
    80203458:	6390                	ld	a2,0(a5)
    8020345a:	5c8c                	lw	a1,56(s1)
    8020345c:	00007517          	auipc	a0,0x7
    80203460:	59450513          	addi	a0,a0,1428 # 8020a9f0 <etext+0x9f0>
    80203464:	ffffd097          	auipc	ra,0xffffd
    80203468:	d2a080e7          	jalr	-726(ra) # 8020018e <printf>
    8020346c:	a005                	j	8020348c <syscall+0x9c>
    printf("pid %d %s: unknown sys call %d\n",
    8020346e:	86ce                	mv	a3,s3
    80203470:	16048613          	addi	a2,s1,352
    80203474:	5c8c                	lw	a1,56(s1)
    80203476:	00007517          	auipc	a0,0x7
    8020347a:	59250513          	addi	a0,a0,1426 # 8020aa08 <etext+0xa08>
    8020347e:	ffffd097          	auipc	ra,0xffffd
    80203482:	d10080e7          	jalr	-752(ra) # 8020018e <printf>
    p->trapframe->a0 = -1;
    80203486:	70bc                	ld	a5,96(s1)
    80203488:	577d                	li	a4,-1
    8020348a:	fbb8                	sd	a4,112(a5)
}
    8020348c:	70a2                	ld	ra,40(sp)
    8020348e:	7402                	ld	s0,32(sp)
    80203490:	64e2                	ld	s1,24(sp)
    80203492:	6942                	ld	s2,16(sp)
    80203494:	69a2                	ld	s3,8(sp)
    80203496:	6145                	addi	sp,sp,48
    80203498:	8082                	ret

000000008020349a <sys_exec>:
extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
    8020349a:	da010113          	addi	sp,sp,-608
    8020349e:	24113c23          	sd	ra,600(sp)
    802034a2:	24813823          	sd	s0,592(sp)
    802034a6:	25213023          	sd	s2,576(sp)
    802034aa:	1480                	addi	s0,sp,608
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802034ac:	10400613          	li	a2,260
    802034b0:	eb840593          	addi	a1,s0,-328
    802034b4:	4501                	li	a0,0
    802034b6:	00000097          	auipc	ra,0x0
    802034ba:	f0a080e7          	jalr	-246(ra) # 802033c0 <argstr>
    return -1;
    802034be:	597d                	li	s2,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    802034c0:	12054e63          	bltz	a0,802035fc <sys_exec+0x162>
    802034c4:	db040593          	addi	a1,s0,-592
    802034c8:	4505                	li	a0,1
    802034ca:	00000097          	auipc	ra,0x0
    802034ce:	ed4080e7          	jalr	-300(ra) # 8020339e <argaddr>
    802034d2:	12054563          	bltz	a0,802035fc <sys_exec+0x162>
    802034d6:	24913423          	sd	s1,584(sp)
    802034da:	23313c23          	sd	s3,568(sp)
    802034de:	23413823          	sd	s4,560(sp)
    802034e2:	23513423          	sd	s5,552(sp)
    802034e6:	23613023          	sd	s6,544(sp)
  }
  memset(argv, 0, sizeof(argv));
    802034ea:	db840a13          	addi	s4,s0,-584
    802034ee:	10000613          	li	a2,256
    802034f2:	4581                	li	a1,0
    802034f4:	8552                	mv	a0,s4
    802034f6:	ffffd097          	auipc	ra,0xffffd
    802034fa:	294080e7          	jalr	660(ra) # 8020078a <memset>
  for(i=0;; i++){
    if(i >= NELEM(argv)){
    802034fe:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80203500:	89d2                	mv	s3,s4
    80203502:	4901                	li	s2,0
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    80203504:	da840a93          	addi	s5,s0,-600
    if(i >= NELEM(argv)){
    80203508:	02000b13          	li	s6,32
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8020350c:	00391513          	slli	a0,s2,0x3
    80203510:	85d6                	mv	a1,s5
    80203512:	db043783          	ld	a5,-592(s0)
    80203516:	953e                	add	a0,a0,a5
    80203518:	00000097          	auipc	ra,0x0
    8020351c:	da4080e7          	jalr	-604(ra) # 802032bc <fetchaddr>
    80203520:	02054a63          	bltz	a0,80203554 <sys_exec+0xba>
      goto bad;
    }
    if(uarg == 0){
    80203524:	da843783          	ld	a5,-600(s0)
    80203528:	cfa9                	beqz	a5,80203582 <sys_exec+0xe8>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    8020352a:	ffffd097          	auipc	ra,0xffffd
    8020352e:	058080e7          	jalr	88(ra) # 80200582 <kalloc>
    80203532:	85aa                	mv	a1,a0
    80203534:	00a9b023          	sd	a0,0(s3)
    if(argv[i] == 0)
    80203538:	cd11                	beqz	a0,80203554 <sys_exec+0xba>
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
    8020353a:	6605                	lui	a2,0x1
    8020353c:	da843503          	ld	a0,-600(s0)
    80203540:	00000097          	auipc	ra,0x0
    80203544:	dcc080e7          	jalr	-564(ra) # 8020330c <fetchstr>
    80203548:	00054663          	bltz	a0,80203554 <sys_exec+0xba>
    if(i >= NELEM(argv)){
    8020354c:	0905                	addi	s2,s2,1
    8020354e:	09a1                	addi	s3,s3,8
    80203550:	fb691ee3          	bne	s2,s6,8020350c <sys_exec+0x72>
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203554:	100a0a13          	addi	s4,s4,256
    80203558:	6088                	ld	a0,0(s1)
    8020355a:	c551                	beqz	a0,802035e6 <sys_exec+0x14c>
    kfree(argv[i]);
    8020355c:	ffffd097          	auipc	ra,0xffffd
    80203560:	f0c080e7          	jalr	-244(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80203564:	04a1                	addi	s1,s1,8
    80203566:	ff4499e3          	bne	s1,s4,80203558 <sys_exec+0xbe>
  return -1;
    8020356a:	597d                	li	s2,-1
    8020356c:	24813483          	ld	s1,584(sp)
    80203570:	23813983          	ld	s3,568(sp)
    80203574:	23013a03          	ld	s4,560(sp)
    80203578:	22813a83          	ld	s5,552(sp)
    8020357c:	22013b03          	ld	s6,544(sp)
    80203580:	a8b5                	j	802035fc <sys_exec+0x162>
      argv[i] = 0;
    80203582:	0009079b          	sext.w	a5,s2
    80203586:	078e                	slli	a5,a5,0x3
    80203588:	fc078793          	addi	a5,a5,-64
    8020358c:	97a2                	add	a5,a5,s0
    8020358e:	de07bc23          	sd	zero,-520(a5)
  int ret = exec(path, argv);
    80203592:	db840593          	addi	a1,s0,-584
    80203596:	eb840513          	addi	a0,s0,-328
    8020359a:	00001097          	auipc	ra,0x1
    8020359e:	550080e7          	jalr	1360(ra) # 80204aea <exec>
    802035a2:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802035a4:	100a0a13          	addi	s4,s4,256
    802035a8:	6088                	ld	a0,0(s1)
    802035aa:	c11d                	beqz	a0,802035d0 <sys_exec+0x136>
    kfree(argv[i]);
    802035ac:	ffffd097          	auipc	ra,0xffffd
    802035b0:	ebc080e7          	jalr	-324(ra) # 80200468 <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    802035b4:	04a1                	addi	s1,s1,8
    802035b6:	ff4499e3          	bne	s1,s4,802035a8 <sys_exec+0x10e>
    802035ba:	24813483          	ld	s1,584(sp)
    802035be:	23813983          	ld	s3,568(sp)
    802035c2:	23013a03          	ld	s4,560(sp)
    802035c6:	22813a83          	ld	s5,552(sp)
    802035ca:	22013b03          	ld	s6,544(sp)
    802035ce:	a03d                	j	802035fc <sys_exec+0x162>
  return ret;
    802035d0:	24813483          	ld	s1,584(sp)
    802035d4:	23813983          	ld	s3,568(sp)
    802035d8:	23013a03          	ld	s4,560(sp)
    802035dc:	22813a83          	ld	s5,552(sp)
    802035e0:	22013b03          	ld	s6,544(sp)
    802035e4:	a821                	j	802035fc <sys_exec+0x162>
  return -1;
    802035e6:	597d                	li	s2,-1
    802035e8:	24813483          	ld	s1,584(sp)
    802035ec:	23813983          	ld	s3,568(sp)
    802035f0:	23013a03          	ld	s4,560(sp)
    802035f4:	22813a83          	ld	s5,552(sp)
    802035f8:	22013b03          	ld	s6,544(sp)
}
    802035fc:	854a                	mv	a0,s2
    802035fe:	25813083          	ld	ra,600(sp)
    80203602:	25013403          	ld	s0,592(sp)
    80203606:	24013903          	ld	s2,576(sp)
    8020360a:	26010113          	addi	sp,sp,608
    8020360e:	8082                	ret

0000000080203610 <sys_exit>:

uint64
sys_exit(void)
{
    80203610:	1101                	addi	sp,sp,-32
    80203612:	ec06                	sd	ra,24(sp)
    80203614:	e822                	sd	s0,16(sp)
    80203616:	1000                	addi	s0,sp,32
  int n;
  if(argint(0, &n) < 0)
    80203618:	fec40593          	addi	a1,s0,-20
    8020361c:	4501                	li	a0,0
    8020361e:	00000097          	auipc	ra,0x0
    80203622:	d1e080e7          	jalr	-738(ra) # 8020333c <argint>
    return -1;
    80203626:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203628:	00054963          	bltz	a0,8020363a <sys_exit+0x2a>
  exit(n);
    8020362c:	fec42503          	lw	a0,-20(s0)
    80203630:	fffff097          	auipc	ra,0xfffff
    80203634:	db4080e7          	jalr	-588(ra) # 802023e4 <exit>
  return 0;  // not reached
    80203638:	4781                	li	a5,0
}
    8020363a:	853e                	mv	a0,a5
    8020363c:	60e2                	ld	ra,24(sp)
    8020363e:	6442                	ld	s0,16(sp)
    80203640:	6105                	addi	sp,sp,32
    80203642:	8082                	ret

0000000080203644 <sys_getpid>:

uint64
sys_getpid(void)
{
    80203644:	1141                	addi	sp,sp,-16
    80203646:	e406                	sd	ra,8(sp)
    80203648:	e022                	sd	s0,0(sp)
    8020364a:	0800                	addi	s0,sp,16
  return myproc()->pid;
    8020364c:	ffffe097          	auipc	ra,0xffffe
    80203650:	5d0080e7          	jalr	1488(ra) # 80201c1c <myproc>
}
    80203654:	5d08                	lw	a0,56(a0)
    80203656:	60a2                	ld	ra,8(sp)
    80203658:	6402                	ld	s0,0(sp)
    8020365a:	0141                	addi	sp,sp,16
    8020365c:	8082                	ret

000000008020365e <sys_fork>:

uint64
sys_fork(void)
{
    8020365e:	1141                	addi	sp,sp,-16
    80203660:	e406                	sd	ra,8(sp)
    80203662:	e022                	sd	s0,0(sp)
    80203664:	0800                	addi	s0,sp,16
  return clone(17, 0);
    80203666:	4581                	li	a1,0
    80203668:	4545                	li	a0,17
    8020366a:	fffff097          	auipc	ra,0xfffff
    8020366e:	9ce080e7          	jalr	-1586(ra) # 80202038 <clone>
}
    80203672:	60a2                	ld	ra,8(sp)
    80203674:	6402                	ld	s0,0(sp)
    80203676:	0141                	addi	sp,sp,16
    80203678:	8082                	ret

000000008020367a <sys_wait4>:

uint64
sys_wait4(void)
{
    8020367a:	1101                	addi	sp,sp,-32
    8020367c:	ec06                	sd	ra,24(sp)
    8020367e:	e822                	sd	s0,16(sp)
    80203680:	1000                	addi	s0,sp,32
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203682:	fec40593          	addi	a1,s0,-20
    80203686:	4501                	li	a0,0
    80203688:	00000097          	auipc	ra,0x0
    8020368c:	cb4080e7          	jalr	-844(ra) # 8020333c <argint>
    return -1;
    80203690:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    80203692:	04054163          	bltz	a0,802036d4 <sys_wait4+0x5a>
    80203696:	fe040593          	addi	a1,s0,-32
    8020369a:	4505                	li	a0,1
    8020369c:	00000097          	auipc	ra,0x0
    802036a0:	d02080e7          	jalr	-766(ra) # 8020339e <argaddr>
    return -1;
    802036a4:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802036a6:	02054763          	bltz	a0,802036d4 <sys_wait4+0x5a>
    802036aa:	fe840593          	addi	a1,s0,-24
    802036ae:	4509                	li	a0,2
    802036b0:	00000097          	auipc	ra,0x0
    802036b4:	c8c080e7          	jalr	-884(ra) # 8020333c <argint>
    return -1;
    802036b8:	57fd                	li	a5,-1
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    802036ba:	00054d63          	bltz	a0,802036d4 <sys_wait4+0x5a>
    
  return wait4(pid, status_addr, options);
    802036be:	fe842603          	lw	a2,-24(s0)
    802036c2:	fe043583          	ld	a1,-32(s0)
    802036c6:	fec42503          	lw	a0,-20(s0)
    802036ca:	fffff097          	auipc	ra,0xfffff
    802036ce:	204080e7          	jalr	516(ra) # 802028ce <wait4>
    802036d2:	87aa                	mv	a5,a0
}
    802036d4:	853e                	mv	a0,a5
    802036d6:	60e2                	ld	ra,24(sp)
    802036d8:	6442                	ld	s0,16(sp)
    802036da:	6105                	addi	sp,sp,32
    802036dc:	8082                	ret

00000000802036de <sys_wait>:

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
    802036de:	1101                	addi	sp,sp,-32
    802036e0:	ec06                	sd	ra,24(sp)
    802036e2:	e822                	sd	s0,16(sp)
    802036e4:	1000                	addi	s0,sp,32
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    802036e6:	fe840593          	addi	a1,s0,-24
    802036ea:	4501                	li	a0,0
    802036ec:	00000097          	auipc	ra,0x0
    802036f0:	cb2080e7          	jalr	-846(ra) # 8020339e <argaddr>
    802036f4:	87aa                	mv	a5,a0
    return -1;
    802036f6:	557d                	li	a0,-1
  if(argaddr(0, &status_addr) < 0)
    802036f8:	0007c963          	bltz	a5,8020370a <sys_wait+0x2c>
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
    802036fc:	4601                	li	a2,0
    802036fe:	fe843583          	ld	a1,-24(s0)
    80203702:	fffff097          	auipc	ra,0xfffff
    80203706:	1cc080e7          	jalr	460(ra) # 802028ce <wait4>
}
    8020370a:	60e2                	ld	ra,24(sp)
    8020370c:	6442                	ld	s0,16(sp)
    8020370e:	6105                	addi	sp,sp,32
    80203710:	8082                	ret

0000000080203712 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80203712:	7179                	addi	sp,sp,-48
    80203714:	f406                	sd	ra,40(sp)
    80203716:	f022                	sd	s0,32(sp)
    80203718:	1800                	addi	s0,sp,48
  int addr;
  int n;

  if(argint(0, &n) < 0)
    8020371a:	fdc40593          	addi	a1,s0,-36
    8020371e:	4501                	li	a0,0
    80203720:	00000097          	auipc	ra,0x0
    80203724:	c1c080e7          	jalr	-996(ra) # 8020333c <argint>
    80203728:	87aa                	mv	a5,a0
    return -1;
    8020372a:	557d                	li	a0,-1
  if(argint(0, &n) < 0)
    8020372c:	0207c263          	bltz	a5,80203750 <sys_sbrk+0x3e>
    80203730:	ec26                	sd	s1,24(sp)
  addr = myproc()->sz;
    80203732:	ffffe097          	auipc	ra,0xffffe
    80203736:	4ea080e7          	jalr	1258(ra) # 80201c1c <myproc>
    8020373a:	4524                	lw	s1,72(a0)
  if(growproc(n) < 0)
    8020373c:	fdc42503          	lw	a0,-36(s0)
    80203740:	fffff097          	auipc	ra,0xfffff
    80203744:	87c080e7          	jalr	-1924(ra) # 80201fbc <growproc>
    80203748:	00054863          	bltz	a0,80203758 <sys_sbrk+0x46>
    return -1;
  return addr;
    8020374c:	8526                	mv	a0,s1
    8020374e:	64e2                	ld	s1,24(sp)
}
    80203750:	70a2                	ld	ra,40(sp)
    80203752:	7402                	ld	s0,32(sp)
    80203754:	6145                	addi	sp,sp,48
    80203756:	8082                	ret
    return -1;
    80203758:	557d                	li	a0,-1
    8020375a:	64e2                	ld	s1,24(sp)
    8020375c:	bfd5                	j	80203750 <sys_sbrk+0x3e>

000000008020375e <sys_sleep>:

uint64
sys_sleep(void)
{
    8020375e:	7139                	addi	sp,sp,-64
    80203760:	fc06                	sd	ra,56(sp)
    80203762:	f822                	sd	s0,48(sp)
    80203764:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
    80203766:	fcc40593          	addi	a1,s0,-52
    8020376a:	4501                	li	a0,0
    8020376c:	00000097          	auipc	ra,0x0
    80203770:	bd0080e7          	jalr	-1072(ra) # 8020333c <argint>
    return -1;
    80203774:	57fd                	li	a5,-1
  if(argint(0, &n) < 0)
    80203776:	06054d63          	bltz	a0,802037f0 <sys_sleep+0x92>
    8020377a:	f04a                	sd	s2,32(sp)
  acquire(&tickslock);
    8020377c:	0000f517          	auipc	a0,0xf
    80203780:	80453503          	ld	a0,-2044(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203784:	ffffd097          	auipc	ra,0xffffd
    80203788:	f6a080e7          	jalr	-150(ra) # 802006ee <acquire>
  ticks0 = ticks;
    8020378c:	0000f797          	auipc	a5,0xf
    80203790:	8047b783          	ld	a5,-2044(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203794:	0007a903          	lw	s2,0(a5)
  while(ticks - ticks0 < n){
    80203798:	fcc42783          	lw	a5,-52(s0)
    8020379c:	c3a1                	beqz	a5,802037dc <sys_sleep+0x7e>
    8020379e:	f426                	sd	s1,40(sp)
    802037a0:	ec4e                	sd	s3,24(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    802037a2:	0000e997          	auipc	s3,0xe
    802037a6:	7de9b983          	ld	s3,2014(s3) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037aa:	0000e497          	auipc	s1,0xe
    802037ae:	7e64b483          	ld	s1,2022(s1) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    if(myproc()->killed){
    802037b2:	ffffe097          	auipc	ra,0xffffe
    802037b6:	46a080e7          	jalr	1130(ra) # 80201c1c <myproc>
    802037ba:	591c                	lw	a5,48(a0)
    802037bc:	ef9d                	bnez	a5,802037fa <sys_sleep+0x9c>
    sleep(&ticks, &tickslock);
    802037be:	85ce                	mv	a1,s3
    802037c0:	8526                	mv	a0,s1
    802037c2:	fffff097          	auipc	ra,0xfffff
    802037c6:	d68080e7          	jalr	-664(ra) # 8020252a <sleep>
  while(ticks - ticks0 < n){
    802037ca:	409c                	lw	a5,0(s1)
    802037cc:	412787bb          	subw	a5,a5,s2
    802037d0:	fcc42703          	lw	a4,-52(s0)
    802037d4:	fce7efe3          	bltu	a5,a4,802037b2 <sys_sleep+0x54>
    802037d8:	74a2                	ld	s1,40(sp)
    802037da:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    802037dc:	0000e517          	auipc	a0,0xe
    802037e0:	7a453503          	ld	a0,1956(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    802037e4:	ffffd097          	auipc	ra,0xffffd
    802037e8:	f5e080e7          	jalr	-162(ra) # 80200742 <release>
  return 0;
    802037ec:	4781                	li	a5,0
    802037ee:	7902                	ld	s2,32(sp)
}
    802037f0:	853e                	mv	a0,a5
    802037f2:	70e2                	ld	ra,56(sp)
    802037f4:	7442                	ld	s0,48(sp)
    802037f6:	6121                	addi	sp,sp,64
    802037f8:	8082                	ret
      release(&tickslock);
    802037fa:	0000e517          	auipc	a0,0xe
    802037fe:	78653503          	ld	a0,1926(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203802:	ffffd097          	auipc	ra,0xffffd
    80203806:	f40080e7          	jalr	-192(ra) # 80200742 <release>
      return -1;
    8020380a:	57fd                	li	a5,-1
    8020380c:	74a2                	ld	s1,40(sp)
    8020380e:	7902                	ld	s2,32(sp)
    80203810:	69e2                	ld	s3,24(sp)
    80203812:	bff9                	j	802037f0 <sys_sleep+0x92>

0000000080203814 <sys_kill>:

uint64
sys_kill(void)
{
    80203814:	1101                	addi	sp,sp,-32
    80203816:	ec06                	sd	ra,24(sp)
    80203818:	e822                	sd	s0,16(sp)
    8020381a:	1000                	addi	s0,sp,32
  int pid;

  if(argint(0, &pid) < 0)
    8020381c:	fec40593          	addi	a1,s0,-20
    80203820:	4501                	li	a0,0
    80203822:	00000097          	auipc	ra,0x0
    80203826:	b1a080e7          	jalr	-1254(ra) # 8020333c <argint>
    8020382a:	87aa                	mv	a5,a0
    return -1;
    8020382c:	557d                	li	a0,-1
  if(argint(0, &pid) < 0)
    8020382e:	0007c863          	bltz	a5,8020383e <sys_kill+0x2a>
  return kill(pid);
    80203832:	fec42503          	lw	a0,-20(s0)
    80203836:	fffff097          	auipc	ra,0xfffff
    8020383a:	eda080e7          	jalr	-294(ra) # 80202710 <kill>
}
    8020383e:	60e2                	ld	ra,24(sp)
    80203840:	6442                	ld	s0,16(sp)
    80203842:	6105                	addi	sp,sp,32
    80203844:	8082                	ret

0000000080203846 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80203846:	1101                	addi	sp,sp,-32
    80203848:	ec06                	sd	ra,24(sp)
    8020384a:	e822                	sd	s0,16(sp)
    8020384c:	e426                	sd	s1,8(sp)
    8020384e:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80203850:	0000e517          	auipc	a0,0xe
    80203854:	73053503          	ld	a0,1840(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203858:	ffffd097          	auipc	ra,0xffffd
    8020385c:	e96080e7          	jalr	-362(ra) # 802006ee <acquire>
  xticks = ticks;
    80203860:	0000e797          	auipc	a5,0xe
    80203864:	7307b783          	ld	a5,1840(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203868:	4384                	lw	s1,0(a5)
  release(&tickslock);
    8020386a:	0000e517          	auipc	a0,0xe
    8020386e:	71653503          	ld	a0,1814(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203872:	ffffd097          	auipc	ra,0xffffd
    80203876:	ed0080e7          	jalr	-304(ra) # 80200742 <release>
  return xticks;
}
    8020387a:	02049513          	slli	a0,s1,0x20
    8020387e:	9101                	srli	a0,a0,0x20
    80203880:	60e2                	ld	ra,24(sp)
    80203882:	6442                	ld	s0,16(sp)
    80203884:	64a2                	ld	s1,8(sp)
    80203886:	6105                	addi	sp,sp,32
    80203888:	8082                	ret

000000008020388a <sys_trace>:

uint64
sys_trace(void)
{
    8020388a:	1101                	addi	sp,sp,-32
    8020388c:	ec06                	sd	ra,24(sp)
    8020388e:	e822                	sd	s0,16(sp)
    80203890:	1000                	addi	s0,sp,32
  int mask;
  if(argint(0, &mask) < 0) {
    80203892:	fec40593          	addi	a1,s0,-20
    80203896:	4501                	li	a0,0
    80203898:	00000097          	auipc	ra,0x0
    8020389c:	aa4080e7          	jalr	-1372(ra) # 8020333c <argint>
    return -1;
    802038a0:	57fd                	li	a5,-1
  if(argint(0, &mask) < 0) {
    802038a2:	00054b63          	bltz	a0,802038b8 <sys_trace+0x2e>
  }
  myproc()->tmask = mask;
    802038a6:	ffffe097          	auipc	ra,0xffffe
    802038aa:	376080e7          	jalr	886(ra) # 80201c1c <myproc>
    802038ae:	fec42783          	lw	a5,-20(s0)
    802038b2:	16f52823          	sw	a5,368(a0)
  return 0;
    802038b6:	4781                	li	a5,0
}
    802038b8:	853e                	mv	a0,a5
    802038ba:	60e2                	ld	ra,24(sp)
    802038bc:	6442                	ld	s0,16(sp)
    802038be:	6105                	addi	sp,sp,32
    802038c0:	8082                	ret

00000000802038c2 <sys_times>:
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
    802038c2:	7139                	addi	sp,sp,-64
    802038c4:	fc06                	sd	ra,56(sp)
    802038c6:	f822                	sd	s0,48(sp)
    802038c8:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    802038ca:	fe840593          	addi	a1,s0,-24
    802038ce:	4501                	li	a0,0
    802038d0:	00000097          	auipc	ra,0x0
    802038d4:	ace080e7          	jalr	-1330(ra) # 8020339e <argaddr>
    return -1;
    802038d8:	57fd                	li	a5,-1
  if(argaddr(0, &addr) < 0)
    802038da:	04054263          	bltz	a0,8020391e <sys_times+0x5c>

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
    802038de:	0000e797          	auipc	a5,0xe
    802038e2:	6b27b783          	ld	a5,1714(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    802038e6:	0007e783          	lwu	a5,0(a5)
    802038ea:	fcf43423          	sd	a5,-56(s0)
  t.tms_stime = ticks;
    802038ee:	fcf43823          	sd	a5,-48(s0)
  t.tms_cutime = 0;
    802038f2:	fc043c23          	sd	zero,-40(s0)
  t.tms_cstime = 0;
    802038f6:	fe043023          	sd	zero,-32(s0)

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    802038fa:	02000613          	li	a2,32
    802038fe:	fc840593          	addi	a1,s0,-56
    80203902:	fe843503          	ld	a0,-24(s0)
    80203906:	ffffe097          	auipc	ra,0xffffe
    8020390a:	ac8080e7          	jalr	-1336(ra) # 802013ce <copyout2>
    8020390e:	00054d63          	bltz	a0,80203928 <sys_times+0x66>
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
    80203912:	0000e797          	auipc	a5,0xe
    80203916:	67e7b783          	ld	a5,1662(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    8020391a:	0007e783          	lwu	a5,0(a5)
}
    8020391e:	853e                	mv	a0,a5
    80203920:	70e2                	ld	ra,56(sp)
    80203922:	7442                	ld	s0,48(sp)
    80203924:	6121                	addi	sp,sp,64
    80203926:	8082                	ret
    return -1;
    80203928:	57fd                	li	a5,-1
    8020392a:	bfd5                	j	8020391e <sys_times+0x5c>

000000008020392c <sys_uname>:

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
    8020392c:	7125                	addi	sp,sp,-416
    8020392e:	ef06                	sd	ra,408(sp)
    80203930:	eb22                	sd	s0,400(sp)
    80203932:	1300                	addi	s0,sp,416
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203934:	fe840593          	addi	a1,s0,-24
    80203938:	4501                	li	a0,0
    8020393a:	00000097          	auipc	ra,0x0
    8020393e:	a64080e7          	jalr	-1436(ra) # 8020339e <argaddr>
    80203942:	87aa                	mv	a5,a0
    return -1;
    80203944:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203946:	0407cb63          	bltz	a5,8020399c <sys_uname+0x70>

  struct utsname un = {
    8020394a:	00007797          	auipc	a5,0x7
    8020394e:	56678793          	addi	a5,a5,1382 # 8020aeb0 <digits+0x30>
    80203952:	e6040713          	addi	a4,s0,-416
    80203956:	00007817          	auipc	a6,0x7
    8020395a:	6da80813          	addi	a6,a6,1754 # 8020b030 <digits+0x1b0>
    8020395e:	6388                	ld	a0,0(a5)
    80203960:	678c                	ld	a1,8(a5)
    80203962:	6b90                	ld	a2,16(a5)
    80203964:	6f94                	ld	a3,24(a5)
    80203966:	e308                	sd	a0,0(a4)
    80203968:	e70c                	sd	a1,8(a4)
    8020396a:	eb10                	sd	a2,16(a4)
    8020396c:	ef14                	sd	a3,24(a4)
    8020396e:	02078793          	addi	a5,a5,32
    80203972:	02070713          	addi	a4,a4,32
    80203976:	ff0794e3          	bne	a5,a6,8020395e <sys_uname+0x32>
    8020397a:	4394                	lw	a3,0(a5)
    8020397c:	c314                	sw	a3,0(a4)
    8020397e:	0047d783          	lhu	a5,4(a5)
    80203982:	00f71223          	sh	a5,4(a4)
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    80203986:	18600613          	li	a2,390
    8020398a:	e6040593          	addi	a1,s0,-416
    8020398e:	fe843503          	ld	a0,-24(s0)
    80203992:	ffffe097          	auipc	ra,0xffffe
    80203996:	a3c080e7          	jalr	-1476(ra) # 802013ce <copyout2>
    8020399a:	957d                	srai	a0,a0,0x3f
    return -1;
  }
  return 0; // 成功返回 0
} 
    8020399c:	60fa                	ld	ra,408(sp)
    8020399e:	645a                	ld	s0,400(sp)
    802039a0:	611d                	addi	sp,sp,416
    802039a2:	8082                	ret

00000000802039a4 <sys_getppid>:

uint64
sys_getppid(void)
{
    802039a4:	1101                	addi	sp,sp,-32
    802039a6:	ec06                	sd	ra,24(sp)
    802039a8:	e822                	sd	s0,16(sp)
    802039aa:	e426                	sd	s1,8(sp)
    802039ac:	e04a                	sd	s2,0(sp)
    802039ae:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    802039b0:	ffffe097          	auipc	ra,0xffffe
    802039b4:	26c080e7          	jalr	620(ra) # 80201c1c <myproc>
    802039b8:	84aa                	mv	s1,a0
  uint64 ppid;

  acquire(&p->lock);
    802039ba:	ffffd097          	auipc	ra,0xffffd
    802039be:	d34080e7          	jalr	-716(ra) # 802006ee <acquire>
  if(p->parent){
    802039c2:	709c                	ld	a5,32(s1)
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
    802039c4:	4901                	li	s2,0
  if(p->parent){
    802039c6:	c399                	beqz	a5,802039cc <sys_getppid+0x28>
    ppid = p->parent->pid;
    802039c8:	0387a903          	lw	s2,56(a5)
  }
  release(&p->lock);
    802039cc:	8526                	mv	a0,s1
    802039ce:	ffffd097          	auipc	ra,0xffffd
    802039d2:	d74080e7          	jalr	-652(ra) # 80200742 <release>

  return ppid;
}
    802039d6:	854a                	mv	a0,s2
    802039d8:	60e2                	ld	ra,24(sp)
    802039da:	6442                	ld	s0,16(sp)
    802039dc:	64a2                	ld	s1,8(sp)
    802039de:	6902                	ld	s2,0(sp)
    802039e0:	6105                	addi	sp,sp,32
    802039e2:	8082                	ret

00000000802039e4 <sys_sched_yield>:

uint64
sys_sched_yield(void)
{
    802039e4:	1141                	addi	sp,sp,-16
    802039e6:	e406                	sd	ra,8(sp)
    802039e8:	e022                	sd	s0,0(sp)
    802039ea:	0800                	addi	s0,sp,16
  yield();
    802039ec:	fffff097          	auipc	ra,0xfffff
    802039f0:	b02080e7          	jalr	-1278(ra) # 802024ee <yield>
  return 0; // 成功让出后返回 0
}
    802039f4:	4501                	li	a0,0
    802039f6:	60a2                	ld	ra,8(sp)
    802039f8:	6402                	ld	s0,0(sp)
    802039fa:	0141                	addi	sp,sp,16
    802039fc:	8082                	ret

00000000802039fe <sys_clone>:

uint64
sys_clone(void)
{
    802039fe:	1101                	addi	sp,sp,-32
    80203a00:	ec06                	sd	ra,24(sp)
    80203a02:	e822                	sd	s0,16(sp)
    80203a04:	1000                	addi	s0,sp,32
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a06:	fe840593          	addi	a1,s0,-24
    80203a0a:	4501                	li	a0,0
    80203a0c:	00000097          	auipc	ra,0x0
    80203a10:	930080e7          	jalr	-1744(ra) # 8020333c <argint>
    return -1;
    80203a14:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a16:	02054563          	bltz	a0,80203a40 <sys_clone+0x42>
    80203a1a:	fe040593          	addi	a1,s0,-32
    80203a1e:	4505                	li	a0,1
    80203a20:	00000097          	auipc	ra,0x0
    80203a24:	97e080e7          	jalr	-1666(ra) # 8020339e <argaddr>
    return -1;
    80203a28:	57fd                	li	a5,-1
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    80203a2a:	00054b63          	bltz	a0,80203a40 <sys_clone+0x42>
  
  return clone(flags, stack);
    80203a2e:	fe043583          	ld	a1,-32(s0)
    80203a32:	fe843503          	ld	a0,-24(s0)
    80203a36:	ffffe097          	auipc	ra,0xffffe
    80203a3a:	602080e7          	jalr	1538(ra) # 80202038 <clone>
    80203a3e:	87aa                	mv	a5,a0
}
    80203a40:	853e                	mv	a0,a5
    80203a42:	60e2                	ld	ra,24(sp)
    80203a44:	6442                	ld	s0,16(sp)
    80203a46:	6105                	addi	sp,sp,32
    80203a48:	8082                	ret

0000000080203a4a <sys_brk>:

// kernel/sysproc.c

uint64
sys_brk(void)
{
    80203a4a:	7179                	addi	sp,sp,-48
    80203a4c:	f406                	sd	ra,40(sp)
    80203a4e:	f022                	sd	s0,32(sp)
    80203a50:	ec26                	sd	s1,24(sp)
    80203a52:	e84a                	sd	s2,16(sp)
    80203a54:	1800                	addi	s0,sp,48
  uint64 n_addr;
  struct proc *p = myproc();
    80203a56:	ffffe097          	auipc	ra,0xffffe
    80203a5a:	1c6080e7          	jalr	454(ra) # 80201c1c <myproc>
    80203a5e:	84aa                	mv	s1,a0
  uint64 old_sz = p->sz;
    80203a60:	04853903          	ld	s2,72(a0)

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    80203a64:	fd840593          	addi	a1,s0,-40
    80203a68:	4501                	li	a0,0
    80203a6a:	00000097          	auipc	ra,0x0
    80203a6e:	934080e7          	jalr	-1740(ra) # 8020339e <argaddr>
    80203a72:	00054563          	bltz	a0,80203a7c <sys_brk+0x32>
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    80203a76:	fd843503          	ld	a0,-40(s0)
    80203a7a:	e901                	bnez	a0,80203a8a <sys_brk+0x40>
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}
    80203a7c:	854a                	mv	a0,s2
    80203a7e:	70a2                	ld	ra,40(sp)
    80203a80:	7402                	ld	s0,32(sp)
    80203a82:	64e2                	ld	s1,24(sp)
    80203a84:	6942                	ld	s2,16(sp)
    80203a86:	6145                	addi	sp,sp,48
    80203a88:	8082                	ret
  if(growproc(n_addr - old_sz) < 0)
    80203a8a:	4125053b          	subw	a0,a0,s2
    80203a8e:	ffffe097          	auipc	ra,0xffffe
    80203a92:	52e080e7          	jalr	1326(ra) # 80201fbc <growproc>
    80203a96:	fe0543e3          	bltz	a0,80203a7c <sys_brk+0x32>
  return p->sz;
    80203a9a:	0484b903          	ld	s2,72(s1)
    80203a9e:	bff9                	j	80203a7c <sys_brk+0x32>

0000000080203aa0 <sys_gettimeofday>:
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
    80203aa0:	7139                	addi	sp,sp,-64
    80203aa2:	fc06                	sd	ra,56(sp)
    80203aa4:	f822                	sd	s0,48(sp)
    80203aa6:	0080                	addi	s0,sp,64
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    80203aa8:	fd840593          	addi	a1,s0,-40
    80203aac:	4501                	li	a0,0
    80203aae:	00000097          	auipc	ra,0x0
    80203ab2:	8f0080e7          	jalr	-1808(ra) # 8020339e <argaddr>
    80203ab6:	87aa                	mv	a5,a0
    return -1;
    80203ab8:	557d                	li	a0,-1
  if(argaddr(0, &addr) < 0)
    80203aba:	0607c763          	bltz	a5,80203b28 <sys_gettimeofday+0x88>
    80203abe:	f426                	sd	s1,40(sp)

  acquire(&tickslock);
    80203ac0:	0000e517          	auipc	a0,0xe
    80203ac4:	4c053503          	ld	a0,1216(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203ac8:	ffffd097          	auipc	ra,0xffffd
    80203acc:	c26080e7          	jalr	-986(ra) # 802006ee <acquire>
  uint t = ticks;
    80203ad0:	0000e797          	auipc	a5,0xe
    80203ad4:	4c07b783          	ld	a5,1216(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203ad8:	4384                	lw	s1,0(a5)
  release(&tickslock);
    80203ada:	0000e517          	auipc	a0,0xe
    80203ade:	4a653503          	ld	a0,1190(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203ae2:	ffffd097          	auipc	ra,0xffffd
    80203ae6:	c60080e7          	jalr	-928(ra) # 80200742 <release>

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
    80203aea:	02049793          	slli	a5,s1,0x20
    80203aee:	9381                	srli	a5,a5,0x20
    80203af0:	6705                	lui	a4,0x1
    80203af2:	38870713          	addi	a4,a4,904 # 1388 <_entry-0x801fec78>
    80203af6:	02e787b3          	mul	a5,a5,a4
  tv.sec = usec / 1000000;
    80203afa:	000f4737          	lui	a4,0xf4
    80203afe:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x8010bdc0>
    80203b02:	02e7d6b3          	divu	a3,a5,a4
    80203b06:	fcd43423          	sd	a3,-56(s0)
  tv.usec = usec % 1000000;
    80203b0a:	02e7f7b3          	remu	a5,a5,a4
    80203b0e:	fcf43823          	sd	a5,-48(s0)

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    80203b12:	4641                	li	a2,16
    80203b14:	fc840593          	addi	a1,s0,-56
    80203b18:	fd843503          	ld	a0,-40(s0)
    80203b1c:	ffffe097          	auipc	ra,0xffffe
    80203b20:	8b2080e7          	jalr	-1870(ra) # 802013ce <copyout2>
    80203b24:	957d                	srai	a0,a0,0x3f
    80203b26:	74a2                	ld	s1,40(sp)
    return -1;
  return 0;
}
    80203b28:	70e2                	ld	ra,56(sp)
    80203b2a:	7442                	ld	s0,48(sp)
    80203b2c:	6121                	addi	sp,sp,64
    80203b2e:	8082                	ret

0000000080203b30 <sys_nanosleep>:

uint64
sys_nanosleep(void)
{
    80203b30:	715d                	addi	sp,sp,-80
    80203b32:	e486                	sd	ra,72(sp)
    80203b34:	e0a2                	sd	s0,64(sp)
    80203b36:	0880                	addi	s0,sp,80
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    80203b38:	fc840593          	addi	a1,s0,-56
    80203b3c:	4501                	li	a0,0
    80203b3e:	00000097          	auipc	ra,0x0
    80203b42:	860080e7          	jalr	-1952(ra) # 8020339e <argaddr>
    return -1;
    80203b46:	57fd                	li	a5,-1
  if(argaddr(0, &req_addr) < 0)
    80203b48:	0a054963          	bltz	a0,80203bfa <sys_nanosleep+0xca>

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203b4c:	4641                	li	a2,16
    80203b4e:	fc843583          	ld	a1,-56(s0)
    80203b52:	fb840513          	addi	a0,s0,-72
    80203b56:	ffffe097          	auipc	ra,0xffffe
    80203b5a:	944080e7          	jalr	-1724(ra) # 8020149a <copyin2>
    return -1;
    80203b5e:	57fd                	li	a5,-1
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    80203b60:	08054d63          	bltz	a0,80203bfa <sys_nanosleep+0xca>
    80203b64:	f84a                	sd	s2,48(sp)
    80203b66:	f44e                	sd	s3,40(sp)

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
    80203b68:	6785                	lui	a5,0x1
    80203b6a:	38778793          	addi	a5,a5,903 # 1387 <_entry-0x801fec79>
    80203b6e:	fc043903          	ld	s2,-64(s0)
    80203b72:	993e                	add	s2,s2,a5
    80203b74:	6785                	lui	a5,0x1
    80203b76:	38878793          	addi	a5,a5,904 # 1388 <_entry-0x801fec78>
    80203b7a:	02f95933          	divu	s2,s2,a5
    80203b7e:	0c800793          	li	a5,200
    80203b82:	fb843703          	ld	a4,-72(s0)
    80203b86:	02e787b3          	mul	a5,a5,a4
    80203b8a:	993e                	add	s2,s2,a5
  acquire(&tickslock);
    80203b8c:	0000e517          	auipc	a0,0xe
    80203b90:	3f453503          	ld	a0,1012(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203b94:	ffffd097          	auipc	ra,0xffffd
    80203b98:	b5a080e7          	jalr	-1190(ra) # 802006ee <acquire>
  uint ticks0 = ticks;
    80203b9c:	0000e797          	auipc	a5,0xe
    80203ba0:	3f47b783          	ld	a5,1012(a5) # 80211f90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80203ba4:	0007a983          	lw	s3,0(a5)
  while(ticks - ticks0 < wait_ticks){
    80203ba8:	02090e63          	beqz	s2,80203be4 <sys_nanosleep+0xb4>
    80203bac:	fc26                	sd	s1,56(sp)
    80203bae:	f052                	sd	s4,32(sp)
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
    80203bb0:	0000ea17          	auipc	s4,0xe
    80203bb4:	3d0a3a03          	ld	s4,976(s4) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203bb8:	84be                	mv	s1,a5
    if(myproc()->killed){
    80203bba:	ffffe097          	auipc	ra,0xffffe
    80203bbe:	062080e7          	jalr	98(ra) # 80201c1c <myproc>
    80203bc2:	591c                	lw	a5,48(a0)
    80203bc4:	e3a1                	bnez	a5,80203c04 <sys_nanosleep+0xd4>
    sleep(&ticks, &tickslock);
    80203bc6:	85d2                	mv	a1,s4
    80203bc8:	8526                	mv	a0,s1
    80203bca:	fffff097          	auipc	ra,0xfffff
    80203bce:	960080e7          	jalr	-1696(ra) # 8020252a <sleep>
  while(ticks - ticks0 < wait_ticks){
    80203bd2:	409c                	lw	a5,0(s1)
    80203bd4:	413787bb          	subw	a5,a5,s3
    80203bd8:	1782                	slli	a5,a5,0x20
    80203bda:	9381                	srli	a5,a5,0x20
    80203bdc:	fd27efe3          	bltu	a5,s2,80203bba <sys_nanosleep+0x8a>
    80203be0:	74e2                	ld	s1,56(sp)
    80203be2:	7a02                	ld	s4,32(sp)
  }
  release(&tickslock);
    80203be4:	0000e517          	auipc	a0,0xe
    80203be8:	39c53503          	ld	a0,924(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203bec:	ffffd097          	auipc	ra,0xffffd
    80203bf0:	b56080e7          	jalr	-1194(ra) # 80200742 <release>
  return 0;
    80203bf4:	4781                	li	a5,0
    80203bf6:	7942                	ld	s2,48(sp)
    80203bf8:	79a2                	ld	s3,40(sp)
}
    80203bfa:	853e                	mv	a0,a5
    80203bfc:	60a6                	ld	ra,72(sp)
    80203bfe:	6406                	ld	s0,64(sp)
    80203c00:	6161                	addi	sp,sp,80
    80203c02:	8082                	ret
      release(&tickslock);
    80203c04:	0000e517          	auipc	a0,0xe
    80203c08:	37c53503          	ld	a0,892(a0) # 80211f80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80203c0c:	ffffd097          	auipc	ra,0xffffd
    80203c10:	b36080e7          	jalr	-1226(ra) # 80200742 <release>
      return -1;
    80203c14:	57fd                	li	a5,-1
    80203c16:	74e2                	ld	s1,56(sp)
    80203c18:	7942                	ld	s2,48(sp)
    80203c1a:	79a2                	ld	s3,40(sp)
    80203c1c:	7a02                	ld	s4,32(sp)
    80203c1e:	bff1                	j	80203bfa <sys_nanosleep+0xca>

0000000080203c20 <sys_mmap>:

uint64
sys_mmap(void)
{
    80203c20:	715d                	addi	sp,sp,-80
    80203c22:	e486                	sd	ra,72(sp)
    80203c24:	e0a2                	sd	s0,64(sp)
    80203c26:	fc26                	sd	s1,56(sp)
    80203c28:	f84a                	sd	s2,48(sp)
    80203c2a:	0880                	addi	s0,sp,80
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();
    80203c2c:	ffffe097          	auipc	ra,0xffffe
    80203c30:	ff0080e7          	jalr	-16(ra) # 80201c1c <myproc>
    80203c34:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203c36:	fc840593          	addi	a1,s0,-56
    80203c3a:	4501                	li	a0,0
    80203c3c:	fffff097          	auipc	ra,0xfffff
    80203c40:	762080e7          	jalr	1890(ra) # 8020339e <argaddr>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;
    80203c44:	54fd                	li	s1,-1
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203c46:	10054c63          	bltz	a0,80203d5e <sys_mmap+0x13e>
    80203c4a:	fc040593          	addi	a1,s0,-64
    80203c4e:	4505                	li	a0,1
    80203c50:	fffff097          	auipc	ra,0xfffff
    80203c54:	74e080e7          	jalr	1870(ra) # 8020339e <argaddr>
    80203c58:	10054363          	bltz	a0,80203d5e <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203c5c:	fbc40593          	addi	a1,s0,-68
    80203c60:	4509                	li	a0,2
    80203c62:	fffff097          	auipc	ra,0xfffff
    80203c66:	6da080e7          	jalr	1754(ra) # 8020333c <argint>
  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
    80203c6a:	0e054a63          	bltz	a0,80203d5e <sys_mmap+0x13e>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203c6e:	fb840593          	addi	a1,s0,-72
    80203c72:	450d                	li	a0,3
    80203c74:	fffff097          	auipc	ra,0xfffff
    80203c78:	6c8080e7          	jalr	1736(ra) # 8020333c <argint>
    80203c7c:	0e054163          	bltz	a0,80203d5e <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c80:	fb440593          	addi	a1,s0,-76
    80203c84:	4511                	li	a0,4
    80203c86:	fffff097          	auipc	ra,0xfffff
    80203c8a:	6b6080e7          	jalr	1718(ra) # 8020333c <argint>
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
    80203c8e:	0c054863          	bltz	a0,80203d5e <sys_mmap+0x13e>
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    80203c92:	fb040593          	addi	a1,s0,-80
    80203c96:	4515                	li	a0,5
    80203c98:	fffff097          	auipc	ra,0xfffff
    80203c9c:	6a4080e7          	jalr	1700(ra) # 8020333c <argint>
    80203ca0:	0c054663          	bltz	a0,80203d6c <sys_mmap+0x14c>

  if (len == 0 || offset % PGSIZE != 0)
    80203ca4:	fc043583          	ld	a1,-64(s0)
    80203ca8:	c9dd                	beqz	a1,80203d5e <sys_mmap+0x13e>
    return -1;
  if (flags & MAP_FIXED)
    80203caa:	fb842783          	lw	a5,-72(s0)
    80203cae:	8bc1                	andi	a5,a5,16
    80203cb0:	fb042703          	lw	a4,-80(s0)
    80203cb4:	1752                	slli	a4,a4,0x34
    80203cb6:	9351                	srli	a4,a4,0x34
    80203cb8:	8fd9                	or	a5,a5,a4
    80203cba:	e3d5                	bnez	a5,80203d5e <sys_mmap+0x13e>
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小
    80203cbc:	6705                	lui	a4,0x1
    80203cbe:	177d                	addi	a4,a4,-1 # fff <_entry-0x801ff001>
    80203cc0:	95ba                	add	a1,a1,a4
    80203cc2:	777d                	lui	a4,0xfffff
    80203cc4:	8df9                	and	a1,a1,a4
    80203cc6:	fcb43023          	sd	a1,-64(s0)

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    80203cca:	17890713          	addi	a4,s2,376
    80203cce:	4641                	li	a2,16
    if (!p->vmas[i].valid) {
    80203cd0:	4314                	lw	a3,0(a4)
    80203cd2:	ca81                	beqz	a3,80203ce2 <sys_mmap+0xc2>
  for (int i = 0; i < NVMA; i++) {
    80203cd4:	2785                	addiw	a5,a5,1
    80203cd6:	03070713          	addi	a4,a4,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    80203cda:	fec79be3          	bne	a5,a2,80203cd0 <sys_mmap+0xb0>
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满
    80203cde:	54fd                	li	s1,-1
    80203ce0:	a8bd                	j	80203d5e <sys_mmap+0x13e>
    80203ce2:	f44e                	sd	s3,40(sp)
      v = &p->vmas[i];
    80203ce4:	00179993          	slli	s3,a5,0x1
    80203ce8:	99be                	add	s3,s3,a5
    80203cea:	0992                	slli	s3,s3,0x4
    80203cec:	17898993          	addi	s3,s3,376
    80203cf0:	99ca                	add	s3,s3,s2
  if (v == 0)
    80203cf2:	06098f63          	beqz	s3,80203d70 <sys_mmap+0x150>

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
    80203cf6:	854a                	mv	a0,s2
    80203cf8:	ffffe097          	auipc	ra,0xffffe
    80203cfc:	ce6080e7          	jalr	-794(ra) # 802019de <mmap_find_addr>
    80203d00:	84aa                	mv	s1,a0
  if (va == 0)
    80203d02:	c935                	beqz	a0,80203d76 <sys_mmap+0x156>
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    80203d04:	fb842703          	lw	a4,-72(s0)
    80203d08:	02077793          	andi	a5,a4,32
    80203d0c:	efb5                	bnez	a5,80203d88 <sys_mmap+0x168>
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
    80203d0e:	fb442783          	lw	a5,-76(s0)
    80203d12:	0007861b          	sext.w	a2,a5
    80203d16:	46bd                	li	a3,15
    80203d18:	06c6e263          	bltu	a3,a2,80203d7c <sys_mmap+0x15c>
    80203d1c:	07e9                	addi	a5,a5,26
    80203d1e:	078e                	slli	a5,a5,0x3
    80203d20:	00f90533          	add	a0,s2,a5
    80203d24:	6508                	ld	a0,8(a0)
    80203d26:	cd31                	beqz	a0,80203d82 <sys_mmap+0x162>
      return -1;
  }

  v->start = va;
    80203d28:	0099b423          	sd	s1,8(s3)
  v->end   = va + len;
    80203d2c:	fc043783          	ld	a5,-64(s0)
    80203d30:	97a6                	add	a5,a5,s1
    80203d32:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203d36:	fbc42783          	lw	a5,-68(s0)
    80203d3a:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203d3e:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203d42:	fb042783          	lw	a5,-80(s0)
    80203d46:	02f9b423          	sd	a5,40(s3)
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
    80203d4a:	00000097          	auipc	ra,0x0
    80203d4e:	648080e7          	jalr	1608(ra) # 80204392 <filedup>
    80203d52:	02a9b023          	sd	a0,32(s3)
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;
    80203d56:	4785                	li	a5,1
    80203d58:	00f9a023          	sw	a5,0(s3)

  return va;                   // 返回映射的起始地址
    80203d5c:	79a2                	ld	s3,40(sp)
}
    80203d5e:	8526                	mv	a0,s1
    80203d60:	60a6                	ld	ra,72(sp)
    80203d62:	6406                	ld	s0,64(sp)
    80203d64:	74e2                	ld	s1,56(sp)
    80203d66:	7942                	ld	s2,48(sp)
    80203d68:	6161                	addi	sp,sp,80
    80203d6a:	8082                	ret
    return -1;
    80203d6c:	54fd                	li	s1,-1
    80203d6e:	bfc5                	j	80203d5e <sys_mmap+0x13e>
    return -1;               // VMA 槽已满
    80203d70:	54fd                	li	s1,-1
    80203d72:	79a2                	ld	s3,40(sp)
    80203d74:	b7ed                	j	80203d5e <sys_mmap+0x13e>
    return -1;
    80203d76:	54fd                	li	s1,-1
    80203d78:	79a2                	ld	s3,40(sp)
    80203d7a:	b7d5                	j	80203d5e <sys_mmap+0x13e>
      return -1;
    80203d7c:	54fd                	li	s1,-1
    80203d7e:	79a2                	ld	s3,40(sp)
    80203d80:	bff9                	j	80203d5e <sys_mmap+0x13e>
    80203d82:	54fd                	li	s1,-1
    80203d84:	79a2                	ld	s3,40(sp)
    80203d86:	bfe1                	j	80203d5e <sys_mmap+0x13e>
  v->start = va;
    80203d88:	00a9b423          	sd	a0,8(s3)
  v->end   = va + len;
    80203d8c:	fc043783          	ld	a5,-64(s0)
    80203d90:	97aa                	add	a5,a5,a0
    80203d92:	00f9b823          	sd	a5,16(s3)
  v->prot  = prot;
    80203d96:	fbc42783          	lw	a5,-68(s0)
    80203d9a:	00f9ac23          	sw	a5,24(s3)
  v->flags = flags;
    80203d9e:	00e9ae23          	sw	a4,28(s3)
  v->offset = offset;
    80203da2:	fb042783          	lw	a5,-80(s0)
    80203da6:	02f9b423          	sd	a5,40(s3)
    80203daa:	4501                	li	a0,0
    80203dac:	b75d                	j	80203d52 <sys_mmap+0x132>

0000000080203dae <sys_munmap>:

uint64
sys_munmap(void)
{
    80203dae:	7139                	addi	sp,sp,-64
    80203db0:	fc06                	sd	ra,56(sp)
    80203db2:	f822                	sd	s0,48(sp)
    80203db4:	f04a                	sd	s2,32(sp)
    80203db6:	ec4e                	sd	s3,24(sp)
    80203db8:	0080                	addi	s0,sp,64
  uint64 addr;
  int len;
  struct proc *p = myproc();
    80203dba:	ffffe097          	auipc	ra,0xffffe
    80203dbe:	e62080e7          	jalr	-414(ra) # 80201c1c <myproc>
    80203dc2:	892a                	mv	s2,a0

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203dc4:	fc840593          	addi	a1,s0,-56
    80203dc8:	4501                	li	a0,0
    80203dca:	fffff097          	auipc	ra,0xfffff
    80203dce:	5d4080e7          	jalr	1492(ra) # 8020339e <argaddr>
    return -1;
    80203dd2:	59fd                	li	s3,-1
  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    80203dd4:	0c054e63          	bltz	a0,80203eb0 <sys_munmap+0x102>
    80203dd8:	fc440593          	addi	a1,s0,-60
    80203ddc:	4505                	li	a0,1
    80203dde:	fffff097          	auipc	ra,0xfffff
    80203de2:	55e080e7          	jalr	1374(ra) # 8020333c <argint>
    80203de6:	0c054c63          	bltz	a0,80203ebe <sys_munmap+0x110>

  if (addr % PGSIZE != 0)
    80203dea:	fc843503          	ld	a0,-56(s0)
    80203dee:	03451793          	slli	a5,a0,0x34
    80203df2:	0347d993          	srli	s3,a5,0x34
    80203df6:	e7f1                	bnez	a5,80203ec2 <sys_munmap+0x114>
    return -1;
  len = PGROUNDUP(len);
    80203df8:	fc442783          	lw	a5,-60(s0)
    80203dfc:	6685                	lui	a3,0x1
    80203dfe:	36fd                	addiw	a3,a3,-1 # fff <_entry-0x801ff001>
    80203e00:	9ebd                	addw	a3,a3,a5
    80203e02:	77fd                	lui	a5,0xfffff
    80203e04:	8efd                	and	a3,a3,a5
    80203e06:	2681                	sext.w	a3,a3
    80203e08:	fcd42223          	sw	a3,-60(s0)
  if (len == 0)
    80203e0c:	c2d5                	beqz	a3,80203eb0 <sys_munmap+0x102>
    80203e0e:	f426                	sd	s1,40(sp)
    80203e10:	17890793          	addi	a5,s2,376
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    80203e14:	4481                	li	s1,0
    80203e16:	45c1                	li	a1,16
    80203e18:	a031                	j	80203e24 <sys_munmap+0x76>
    80203e1a:	2485                	addiw	s1,s1,1
    80203e1c:	03078793          	addi	a5,a5,48 # fffffffffffff030 <ebss_clear+0xffffffff7fdc9030>
    80203e20:	08b48663          	beq	s1,a1,80203eac <sys_munmap+0xfe>
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
    80203e24:	4398                	lw	a4,0(a5)
    80203e26:	db75                	beqz	a4,80203e1a <sys_munmap+0x6c>
    80203e28:	6798                	ld	a4,8(a5)
    80203e2a:	fee518e3          	bne	a0,a4,80203e1a <sys_munmap+0x6c>
    80203e2e:	6b90                	ld	a2,16(a5)
    80203e30:	40e60733          	sub	a4,a2,a4
    80203e34:	fed713e3          	bne	a4,a3,80203e1a <sys_munmap+0x6c>
    80203e38:	e852                	sd	s4,16(sp)
    struct vma *v = &p->vmas[i];
    80203e3a:	00149a13          	slli	s4,s1,0x1
    80203e3e:	009a05b3          	add	a1,s4,s1
    80203e42:	0592                	slli	a1,a1,0x4
    80203e44:	17858593          	addi	a1,a1,376 # 1178 <_entry-0x801fee88>
      vma_writeback(p, v);    // 写回共享映射
    80203e48:	95ca                	add	a1,a1,s2
    80203e4a:	854a                	mv	a0,s2
    80203e4c:	ffffe097          	auipc	ra,0xffffe
    80203e50:	a58080e7          	jalr	-1448(ra) # 802018a4 <vma_writeback>

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
    80203e54:	9a26                	add	s4,s4,s1
    80203e56:	0a12                	slli	s4,s4,0x4
    80203e58:	9a4a                	add	s4,s4,s2
    80203e5a:	194a2683          	lw	a3,404(s4)
    80203e5e:	0016c693          	xori	a3,a3,1
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);
    80203e62:	fc442783          	lw	a5,-60(s0)
    80203e66:	41f7d61b          	sraiw	a2,a5,0x1f
    80203e6a:	0146561b          	srliw	a2,a2,0x14
    80203e6e:	9e3d                	addw	a2,a2,a5
    80203e70:	8a85                	andi	a3,a3,1
    80203e72:	40c6561b          	sraiw	a2,a2,0xc
    80203e76:	fc843583          	ld	a1,-56(s0)
    80203e7a:	05093503          	ld	a0,80(s2)
    80203e7e:	ffffd097          	auipc	ra,0xffffd
    80203e82:	fc4080e7          	jalr	-60(ra) # 80200e42 <vmunmap>

      if (v->vm_file) {
    80203e86:	198a3503          	ld	a0,408(s4)
    80203e8a:	c519                	beqz	a0,80203e98 <sys_munmap+0xea>
        fileclose(v->vm_file);
    80203e8c:	00000097          	auipc	ra,0x0
    80203e90:	558080e7          	jalr	1368(ra) # 802043e4 <fileclose>
        v->vm_file = 0;
    80203e94:	180a3c23          	sd	zero,408(s4)
      }
      v->valid = 0;
    80203e98:	00149793          	slli	a5,s1,0x1
    80203e9c:	97a6                	add	a5,a5,s1
    80203e9e:	0792                	slli	a5,a5,0x4
    80203ea0:	993e                	add	s2,s2,a5
    80203ea2:	16092c23          	sw	zero,376(s2)
      return 0;
    80203ea6:	74a2                	ld	s1,40(sp)
    80203ea8:	6a42                	ld	s4,16(sp)
    80203eaa:	a019                	j	80203eb0 <sys_munmap+0x102>
    }
  }
  return -1;                  // 未找到匹配的映射
    80203eac:	59fd                	li	s3,-1
    80203eae:	74a2                	ld	s1,40(sp)
    80203eb0:	854e                	mv	a0,s3
    80203eb2:	70e2                	ld	ra,56(sp)
    80203eb4:	7442                	ld	s0,48(sp)
    80203eb6:	7902                	ld	s2,32(sp)
    80203eb8:	69e2                	ld	s3,24(sp)
    80203eba:	6121                	addi	sp,sp,64
    80203ebc:	8082                	ret
    return -1;
    80203ebe:	59fd                	li	s3,-1
    80203ec0:	bfc5                	j	80203eb0 <sys_munmap+0x102>
    return -1;
    80203ec2:	59fd                	li	s3,-1
    80203ec4:	b7f5                	j	80203eb0 <sys_munmap+0x102>

0000000080203ec6 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80203ec6:	7139                	addi	sp,sp,-64
    80203ec8:	fc06                	sd	ra,56(sp)
    80203eca:	f822                	sd	s0,48(sp)
    80203ecc:	f426                	sd	s1,40(sp)
    80203ece:	f04a                	sd	s2,32(sp)
    80203ed0:	ec4e                	sd	s3,24(sp)
    80203ed2:	e852                	sd	s4,16(sp)
    80203ed4:	e456                	sd	s5,8(sp)
    80203ed6:	0080                	addi	s0,sp,64
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80203ed8:	00007597          	auipc	a1,0x7
    80203edc:	cc858593          	addi	a1,a1,-824 # 8020aba0 <etext+0xba0>
    80203ee0:	00024517          	auipc	a0,0x24
    80203ee4:	21050513          	addi	a0,a0,528 # 802280f0 <bcache>
    80203ee8:	ffffc097          	auipc	ra,0xffffc
    80203eec:	7c2080e7          	jalr	1986(ra) # 802006aa <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80203ef0:	00028797          	auipc	a5,0x28
    80203ef4:	20078793          	addi	a5,a5,512 # 8022c0f0 <bcache+0x4000>
    80203ef8:	00029717          	auipc	a4,0x29
    80203efc:	86070713          	addi	a4,a4,-1952 # 8022c758 <bcache+0x4668>
    80203f00:	6ae7b823          	sd	a4,1712(a5)
  bcache.head.next = &bcache.head;
    80203f04:	6ae7bc23          	sd	a4,1720(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203f08:	00024497          	auipc	s1,0x24
    80203f0c:	20048493          	addi	s1,s1,512 # 80228108 <bcache+0x18>
    b->refcnt = 0;
    b->sectorno = ~0;
    80203f10:	5a7d                	li	s4,-1
    b->dev = ~0;
    b->next = bcache.head.next;
    80203f12:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80203f14:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80203f16:	00007a97          	auipc	s5,0x7
    80203f1a:	c92a8a93          	addi	s5,s5,-878 # 8020aba8 <etext+0xba8>
    b->refcnt = 0;
    80203f1e:	0404a023          	sw	zero,64(s1)
    b->sectorno = ~0;
    80203f22:	0144a623          	sw	s4,12(s1)
    b->dev = ~0;
    80203f26:	0144a423          	sw	s4,8(s1)
    b->next = bcache.head.next;
    80203f2a:	6b893783          	ld	a5,1720(s2)
    80203f2e:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80203f30:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80203f34:	85d6                	mv	a1,s5
    80203f36:	01048513          	addi	a0,s1,16
    80203f3a:	00000097          	auipc	ra,0x0
    80203f3e:	26c080e7          	jalr	620(ra) # 802041a6 <initsleeplock>
    bcache.head.next->prev = b;
    80203f42:	6b893783          	ld	a5,1720(s2)
    80203f46:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80203f48:	6a993c23          	sd	s1,1720(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80203f4c:	25848493          	addi	s1,s1,600
    80203f50:	fd3497e3          	bne	s1,s3,80203f1e <binit+0x58>
  }
  #ifdef DEBUG
  printf("binit\n");
  #endif
}
    80203f54:	70e2                	ld	ra,56(sp)
    80203f56:	7442                	ld	s0,48(sp)
    80203f58:	74a2                	ld	s1,40(sp)
    80203f5a:	7902                	ld	s2,32(sp)
    80203f5c:	69e2                	ld	s3,24(sp)
    80203f5e:	6a42                	ld	s4,16(sp)
    80203f60:	6aa2                	ld	s5,8(sp)
    80203f62:	6121                	addi	sp,sp,64
    80203f64:	8082                	ret

0000000080203f66 <bread>:
  panic("bget: no buffers");
}

// Return a locked buf with the contents of the indicated block.
struct buf* 
bread(uint dev, uint sectorno) {
    80203f66:	7179                	addi	sp,sp,-48
    80203f68:	f406                	sd	ra,40(sp)
    80203f6a:	f022                	sd	s0,32(sp)
    80203f6c:	ec26                	sd	s1,24(sp)
    80203f6e:	e84a                	sd	s2,16(sp)
    80203f70:	e44e                	sd	s3,8(sp)
    80203f72:	1800                	addi	s0,sp,48
    80203f74:	892a                	mv	s2,a0
    80203f76:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80203f78:	00024517          	auipc	a0,0x24
    80203f7c:	17850513          	addi	a0,a0,376 # 802280f0 <bcache>
    80203f80:	ffffc097          	auipc	ra,0xffffc
    80203f84:	76e080e7          	jalr	1902(ra) # 802006ee <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80203f88:	00029497          	auipc	s1,0x29
    80203f8c:	8204b483          	ld	s1,-2016(s1) # 8022c7a8 <bcache+0x46b8>
    80203f90:	00028797          	auipc	a5,0x28
    80203f94:	7c878793          	addi	a5,a5,1992 # 8022c758 <bcache+0x4668>
    80203f98:	02f48f63          	beq	s1,a5,80203fd6 <bread+0x70>
    80203f9c:	873e                	mv	a4,a5
    80203f9e:	a021                	j	80203fa6 <bread+0x40>
    80203fa0:	68a4                	ld	s1,80(s1)
    80203fa2:	02e48a63          	beq	s1,a4,80203fd6 <bread+0x70>
    if(b->dev == dev && b->sectorno == sectorno){
    80203fa6:	449c                	lw	a5,8(s1)
    80203fa8:	ff279ce3          	bne	a5,s2,80203fa0 <bread+0x3a>
    80203fac:	44dc                	lw	a5,12(s1)
    80203fae:	ff3799e3          	bne	a5,s3,80203fa0 <bread+0x3a>
      b->refcnt++;
    80203fb2:	40bc                	lw	a5,64(s1)
    80203fb4:	2785                	addiw	a5,a5,1
    80203fb6:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80203fb8:	00024517          	auipc	a0,0x24
    80203fbc:	13850513          	addi	a0,a0,312 # 802280f0 <bcache>
    80203fc0:	ffffc097          	auipc	ra,0xffffc
    80203fc4:	782080e7          	jalr	1922(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80203fc8:	01048513          	addi	a0,s1,16
    80203fcc:	00000097          	auipc	ra,0x0
    80203fd0:	214080e7          	jalr	532(ra) # 802041e0 <acquiresleep>
      return b;
    80203fd4:	a8b9                	j	80204032 <bread+0xcc>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203fd6:	00028497          	auipc	s1,0x28
    80203fda:	7ca4b483          	ld	s1,1994(s1) # 8022c7a0 <bcache+0x46b0>
    80203fde:	00028797          	auipc	a5,0x28
    80203fe2:	77a78793          	addi	a5,a5,1914 # 8022c758 <bcache+0x4668>
    80203fe6:	00f48863          	beq	s1,a5,80203ff6 <bread+0x90>
    80203fea:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80203fec:	40bc                	lw	a5,64(s1)
    80203fee:	cf81                	beqz	a5,80204006 <bread+0xa0>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80203ff0:	64a4                	ld	s1,72(s1)
    80203ff2:	fee49de3          	bne	s1,a4,80203fec <bread+0x86>
  panic("bget: no buffers");
    80203ff6:	00007517          	auipc	a0,0x7
    80203ffa:	bba50513          	addi	a0,a0,-1094 # 8020abb0 <etext+0xbb0>
    80203ffe:	ffffc097          	auipc	ra,0xffffc
    80204002:	146080e7          	jalr	326(ra) # 80200144 <panic>
      b->dev = dev;
    80204006:	0124a423          	sw	s2,8(s1)
      b->sectorno = sectorno;
    8020400a:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    8020400e:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80204012:	4785                	li	a5,1
    80204014:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80204016:	00024517          	auipc	a0,0x24
    8020401a:	0da50513          	addi	a0,a0,218 # 802280f0 <bcache>
    8020401e:	ffffc097          	auipc	ra,0xffffc
    80204022:	724080e7          	jalr	1828(ra) # 80200742 <release>
      acquiresleep(&b->lock);
    80204026:	01048513          	addi	a0,s1,16
    8020402a:	00000097          	auipc	ra,0x0
    8020402e:	1b6080e7          	jalr	438(ra) # 802041e0 <acquiresleep>
  struct buf *b;

  b = bget(dev, sectorno);
  if (!b->valid) {
    80204032:	409c                	lw	a5,0(s1)
    80204034:	cb89                	beqz	a5,80204046 <bread+0xe0>
    disk_read(b);
    b->valid = 1;
  }

  return b;
}
    80204036:	8526                	mv	a0,s1
    80204038:	70a2                	ld	ra,40(sp)
    8020403a:	7402                	ld	s0,32(sp)
    8020403c:	64e2                	ld	s1,24(sp)
    8020403e:	6942                	ld	s2,16(sp)
    80204040:	69a2                	ld	s3,8(sp)
    80204042:	6145                	addi	sp,sp,48
    80204044:	8082                	ret
    disk_read(b);
    80204046:	8526                	mv	a0,s1
    80204048:	00002097          	auipc	ra,0x2
    8020404c:	54a080e7          	jalr	1354(ra) # 80206592 <disk_read>
    b->valid = 1;
    80204050:	4785                	li	a5,1
    80204052:	c09c                	sw	a5,0(s1)
  return b;
    80204054:	b7cd                	j	80204036 <bread+0xd0>

0000000080204056 <bwrite>:

// Write b's contents to disk.  Must be locked.
void 
bwrite(struct buf *b) {
    80204056:	1101                	addi	sp,sp,-32
    80204058:	ec06                	sd	ra,24(sp)
    8020405a:	e822                	sd	s0,16(sp)
    8020405c:	e426                	sd	s1,8(sp)
    8020405e:	1000                	addi	s0,sp,32
    80204060:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80204062:	0541                	addi	a0,a0,16
    80204064:	00000097          	auipc	ra,0x0
    80204068:	216080e7          	jalr	534(ra) # 8020427a <holdingsleep>
    8020406c:	c919                	beqz	a0,80204082 <bwrite+0x2c>
    panic("bwrite");
  disk_write(b);
    8020406e:	8526                	mv	a0,s1
    80204070:	00002097          	auipc	ra,0x2
    80204074:	53c080e7          	jalr	1340(ra) # 802065ac <disk_write>
}
    80204078:	60e2                	ld	ra,24(sp)
    8020407a:	6442                	ld	s0,16(sp)
    8020407c:	64a2                	ld	s1,8(sp)
    8020407e:	6105                	addi	sp,sp,32
    80204080:	8082                	ret
    panic("bwrite");
    80204082:	00007517          	auipc	a0,0x7
    80204086:	b4650513          	addi	a0,a0,-1210 # 8020abc8 <etext+0xbc8>
    8020408a:	ffffc097          	auipc	ra,0xffffc
    8020408e:	0ba080e7          	jalr	186(ra) # 80200144 <panic>

0000000080204092 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80204092:	1101                	addi	sp,sp,-32
    80204094:	ec06                	sd	ra,24(sp)
    80204096:	e822                	sd	s0,16(sp)
    80204098:	e426                	sd	s1,8(sp)
    8020409a:	e04a                	sd	s2,0(sp)
    8020409c:	1000                	addi	s0,sp,32
    8020409e:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    802040a0:	01050913          	addi	s2,a0,16
    802040a4:	854a                	mv	a0,s2
    802040a6:	00000097          	auipc	ra,0x0
    802040aa:	1d4080e7          	jalr	468(ra) # 8020427a <holdingsleep>
    802040ae:	c925                	beqz	a0,8020411e <brelse+0x8c>
    panic("brelse");

  releasesleep(&b->lock);
    802040b0:	854a                	mv	a0,s2
    802040b2:	00000097          	auipc	ra,0x0
    802040b6:	184080e7          	jalr	388(ra) # 80204236 <releasesleep>

  acquire(&bcache.lock);
    802040ba:	00024517          	auipc	a0,0x24
    802040be:	03650513          	addi	a0,a0,54 # 802280f0 <bcache>
    802040c2:	ffffc097          	auipc	ra,0xffffc
    802040c6:	62c080e7          	jalr	1580(ra) # 802006ee <acquire>
  b->refcnt--;
    802040ca:	40bc                	lw	a5,64(s1)
    802040cc:	37fd                	addiw	a5,a5,-1
    802040ce:	0007871b          	sext.w	a4,a5
    802040d2:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    802040d4:	e71d                	bnez	a4,80204102 <brelse+0x70>
    // no one is waiting for it.
    b->next->prev = b->prev;
    802040d6:	68b8                	ld	a4,80(s1)
    802040d8:	64bc                	ld	a5,72(s1)
    802040da:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    802040dc:	68b8                	ld	a4,80(s1)
    802040de:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    802040e0:	00028797          	auipc	a5,0x28
    802040e4:	01078793          	addi	a5,a5,16 # 8022c0f0 <bcache+0x4000>
    802040e8:	6b87b703          	ld	a4,1720(a5)
    802040ec:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    802040ee:	00028717          	auipc	a4,0x28
    802040f2:	66a70713          	addi	a4,a4,1642 # 8022c758 <bcache+0x4668>
    802040f6:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    802040f8:	6b87b703          	ld	a4,1720(a5)
    802040fc:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    802040fe:	6a97bc23          	sd	s1,1720(a5)
  }
  
  release(&bcache.lock);
    80204102:	00024517          	auipc	a0,0x24
    80204106:	fee50513          	addi	a0,a0,-18 # 802280f0 <bcache>
    8020410a:	ffffc097          	auipc	ra,0xffffc
    8020410e:	638080e7          	jalr	1592(ra) # 80200742 <release>
}
    80204112:	60e2                	ld	ra,24(sp)
    80204114:	6442                	ld	s0,16(sp)
    80204116:	64a2                	ld	s1,8(sp)
    80204118:	6902                	ld	s2,0(sp)
    8020411a:	6105                	addi	sp,sp,32
    8020411c:	8082                	ret
    panic("brelse");
    8020411e:	00007517          	auipc	a0,0x7
    80204122:	ab250513          	addi	a0,a0,-1358 # 8020abd0 <etext+0xbd0>
    80204126:	ffffc097          	auipc	ra,0xffffc
    8020412a:	01e080e7          	jalr	30(ra) # 80200144 <panic>

000000008020412e <bpin>:

void
bpin(struct buf *b) {
    8020412e:	1101                	addi	sp,sp,-32
    80204130:	ec06                	sd	ra,24(sp)
    80204132:	e822                	sd	s0,16(sp)
    80204134:	e426                	sd	s1,8(sp)
    80204136:	1000                	addi	s0,sp,32
    80204138:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8020413a:	00024517          	auipc	a0,0x24
    8020413e:	fb650513          	addi	a0,a0,-74 # 802280f0 <bcache>
    80204142:	ffffc097          	auipc	ra,0xffffc
    80204146:	5ac080e7          	jalr	1452(ra) # 802006ee <acquire>
  b->refcnt++;
    8020414a:	40bc                	lw	a5,64(s1)
    8020414c:	2785                	addiw	a5,a5,1
    8020414e:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80204150:	00024517          	auipc	a0,0x24
    80204154:	fa050513          	addi	a0,a0,-96 # 802280f0 <bcache>
    80204158:	ffffc097          	auipc	ra,0xffffc
    8020415c:	5ea080e7          	jalr	1514(ra) # 80200742 <release>
}
    80204160:	60e2                	ld	ra,24(sp)
    80204162:	6442                	ld	s0,16(sp)
    80204164:	64a2                	ld	s1,8(sp)
    80204166:	6105                	addi	sp,sp,32
    80204168:	8082                	ret

000000008020416a <bunpin>:

void
bunpin(struct buf *b) {
    8020416a:	1101                	addi	sp,sp,-32
    8020416c:	ec06                	sd	ra,24(sp)
    8020416e:	e822                	sd	s0,16(sp)
    80204170:	e426                	sd	s1,8(sp)
    80204172:	1000                	addi	s0,sp,32
    80204174:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80204176:	00024517          	auipc	a0,0x24
    8020417a:	f7a50513          	addi	a0,a0,-134 # 802280f0 <bcache>
    8020417e:	ffffc097          	auipc	ra,0xffffc
    80204182:	570080e7          	jalr	1392(ra) # 802006ee <acquire>
  b->refcnt--;
    80204186:	40bc                	lw	a5,64(s1)
    80204188:	37fd                	addiw	a5,a5,-1
    8020418a:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    8020418c:	00024517          	auipc	a0,0x24
    80204190:	f6450513          	addi	a0,a0,-156 # 802280f0 <bcache>
    80204194:	ffffc097          	auipc	ra,0xffffc
    80204198:	5ae080e7          	jalr	1454(ra) # 80200742 <release>
}
    8020419c:	60e2                	ld	ra,24(sp)
    8020419e:	6442                	ld	s0,16(sp)
    802041a0:	64a2                	ld	s1,8(sp)
    802041a2:	6105                	addi	sp,sp,32
    802041a4:	8082                	ret

00000000802041a6 <initsleeplock>:
#include "include/proc.h"
#include "include/sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    802041a6:	1101                	addi	sp,sp,-32
    802041a8:	ec06                	sd	ra,24(sp)
    802041aa:	e822                	sd	s0,16(sp)
    802041ac:	e426                	sd	s1,8(sp)
    802041ae:	e04a                	sd	s2,0(sp)
    802041b0:	1000                	addi	s0,sp,32
    802041b2:	84aa                	mv	s1,a0
    802041b4:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    802041b6:	00007597          	auipc	a1,0x7
    802041ba:	a2258593          	addi	a1,a1,-1502 # 8020abd8 <etext+0xbd8>
    802041be:	0521                	addi	a0,a0,8
    802041c0:	ffffc097          	auipc	ra,0xffffc
    802041c4:	4ea080e7          	jalr	1258(ra) # 802006aa <initlock>
  lk->name = name;
    802041c8:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    802041cc:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    802041d0:	0204a423          	sw	zero,40(s1)
}
    802041d4:	60e2                	ld	ra,24(sp)
    802041d6:	6442                	ld	s0,16(sp)
    802041d8:	64a2                	ld	s1,8(sp)
    802041da:	6902                	ld	s2,0(sp)
    802041dc:	6105                	addi	sp,sp,32
    802041de:	8082                	ret

00000000802041e0 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    802041e0:	1101                	addi	sp,sp,-32
    802041e2:	ec06                	sd	ra,24(sp)
    802041e4:	e822                	sd	s0,16(sp)
    802041e6:	e426                	sd	s1,8(sp)
    802041e8:	e04a                	sd	s2,0(sp)
    802041ea:	1000                	addi	s0,sp,32
    802041ec:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    802041ee:	00850913          	addi	s2,a0,8
    802041f2:	854a                	mv	a0,s2
    802041f4:	ffffc097          	auipc	ra,0xffffc
    802041f8:	4fa080e7          	jalr	1274(ra) # 802006ee <acquire>
  while (lk->locked) {
    802041fc:	409c                	lw	a5,0(s1)
    802041fe:	cb89                	beqz	a5,80204210 <acquiresleep+0x30>
    sleep(lk, &lk->lk);
    80204200:	85ca                	mv	a1,s2
    80204202:	8526                	mv	a0,s1
    80204204:	ffffe097          	auipc	ra,0xffffe
    80204208:	326080e7          	jalr	806(ra) # 8020252a <sleep>
  while (lk->locked) {
    8020420c:	409c                	lw	a5,0(s1)
    8020420e:	fbed                	bnez	a5,80204200 <acquiresleep+0x20>
  }
  lk->locked = 1;
    80204210:	4785                	li	a5,1
    80204212:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80204214:	ffffe097          	auipc	ra,0xffffe
    80204218:	a08080e7          	jalr	-1528(ra) # 80201c1c <myproc>
    8020421c:	5d1c                	lw	a5,56(a0)
    8020421e:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80204220:	854a                	mv	a0,s2
    80204222:	ffffc097          	auipc	ra,0xffffc
    80204226:	520080e7          	jalr	1312(ra) # 80200742 <release>
}
    8020422a:	60e2                	ld	ra,24(sp)
    8020422c:	6442                	ld	s0,16(sp)
    8020422e:	64a2                	ld	s1,8(sp)
    80204230:	6902                	ld	s2,0(sp)
    80204232:	6105                	addi	sp,sp,32
    80204234:	8082                	ret

0000000080204236 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80204236:	1101                	addi	sp,sp,-32
    80204238:	ec06                	sd	ra,24(sp)
    8020423a:	e822                	sd	s0,16(sp)
    8020423c:	e426                	sd	s1,8(sp)
    8020423e:	e04a                	sd	s2,0(sp)
    80204240:	1000                	addi	s0,sp,32
    80204242:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80204244:	00850913          	addi	s2,a0,8
    80204248:	854a                	mv	a0,s2
    8020424a:	ffffc097          	auipc	ra,0xffffc
    8020424e:	4a4080e7          	jalr	1188(ra) # 802006ee <acquire>
  lk->locked = 0;
    80204252:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80204256:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    8020425a:	8526                	mv	a0,s1
    8020425c:	ffffe097          	auipc	ra,0xffffe
    80204260:	44a080e7          	jalr	1098(ra) # 802026a6 <wakeup>
  release(&lk->lk);
    80204264:	854a                	mv	a0,s2
    80204266:	ffffc097          	auipc	ra,0xffffc
    8020426a:	4dc080e7          	jalr	1244(ra) # 80200742 <release>
}
    8020426e:	60e2                	ld	ra,24(sp)
    80204270:	6442                	ld	s0,16(sp)
    80204272:	64a2                	ld	s1,8(sp)
    80204274:	6902                	ld	s2,0(sp)
    80204276:	6105                	addi	sp,sp,32
    80204278:	8082                	ret

000000008020427a <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    8020427a:	7179                	addi	sp,sp,-48
    8020427c:	f406                	sd	ra,40(sp)
    8020427e:	f022                	sd	s0,32(sp)
    80204280:	ec26                	sd	s1,24(sp)
    80204282:	e84a                	sd	s2,16(sp)
    80204284:	1800                	addi	s0,sp,48
    80204286:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80204288:	00850913          	addi	s2,a0,8
    8020428c:	854a                	mv	a0,s2
    8020428e:	ffffc097          	auipc	ra,0xffffc
    80204292:	460080e7          	jalr	1120(ra) # 802006ee <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80204296:	409c                	lw	a5,0(s1)
    80204298:	ef91                	bnez	a5,802042b4 <holdingsleep+0x3a>
    8020429a:	4481                	li	s1,0
  release(&lk->lk);
    8020429c:	854a                	mv	a0,s2
    8020429e:	ffffc097          	auipc	ra,0xffffc
    802042a2:	4a4080e7          	jalr	1188(ra) # 80200742 <release>
  return r;
}
    802042a6:	8526                	mv	a0,s1
    802042a8:	70a2                	ld	ra,40(sp)
    802042aa:	7402                	ld	s0,32(sp)
    802042ac:	64e2                	ld	s1,24(sp)
    802042ae:	6942                	ld	s2,16(sp)
    802042b0:	6145                	addi	sp,sp,48
    802042b2:	8082                	ret
    802042b4:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    802042b6:	0284a983          	lw	s3,40(s1)
    802042ba:	ffffe097          	auipc	ra,0xffffe
    802042be:	962080e7          	jalr	-1694(ra) # 80201c1c <myproc>
    802042c2:	5d04                	lw	s1,56(a0)
    802042c4:	413484b3          	sub	s1,s1,s3
    802042c8:	0014b493          	seqz	s1,s1
    802042cc:	69a2                	ld	s3,8(sp)
    802042ce:	b7f9                	j	8020429c <holdingsleep+0x22>

00000000802042d0 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    802042d0:	1101                	addi	sp,sp,-32
    802042d2:	ec06                	sd	ra,24(sp)
    802042d4:	e822                	sd	s0,16(sp)
    802042d6:	e426                	sd	s1,8(sp)
    802042d8:	e04a                	sd	s2,0(sp)
    802042da:	1000                	addi	s0,sp,32
  initlock(&ftable.lock, "ftable");
    802042dc:	00007597          	auipc	a1,0x7
    802042e0:	90c58593          	addi	a1,a1,-1780 # 8020abe8 <etext+0xbe8>
    802042e4:	00028517          	auipc	a0,0x28
    802042e8:	76c50513          	addi	a0,a0,1900 # 8022ca50 <ftable>
    802042ec:	ffffc097          	auipc	ra,0xffffc
    802042f0:	3be080e7          	jalr	958(ra) # 802006aa <initlock>
  struct file *f;
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    802042f4:	00028497          	auipc	s1,0x28
    802042f8:	77448493          	addi	s1,s1,1908 # 8022ca68 <ftable+0x18>
    802042fc:	00029917          	auipc	s2,0x29
    80204300:	70c90913          	addi	s2,s2,1804 # 8022da08 <tickslock>
    memset(f, 0, sizeof(struct file));
    80204304:	02800613          	li	a2,40
    80204308:	4581                	li	a1,0
    8020430a:	8526                	mv	a0,s1
    8020430c:	ffffc097          	auipc	ra,0xffffc
    80204310:	47e080e7          	jalr	1150(ra) # 8020078a <memset>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204314:	02848493          	addi	s1,s1,40
    80204318:	ff2496e3          	bne	s1,s2,80204304 <fileinit+0x34>
  }
  #ifdef DEBUG
  printf("fileinit\n");
  #endif
}
    8020431c:	60e2                	ld	ra,24(sp)
    8020431e:	6442                	ld	s0,16(sp)
    80204320:	64a2                	ld	s1,8(sp)
    80204322:	6902                	ld	s2,0(sp)
    80204324:	6105                	addi	sp,sp,32
    80204326:	8082                	ret

0000000080204328 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
    80204328:	1101                	addi	sp,sp,-32
    8020432a:	ec06                	sd	ra,24(sp)
    8020432c:	e822                	sd	s0,16(sp)
    8020432e:	e426                	sd	s1,8(sp)
    80204330:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80204332:	00028517          	auipc	a0,0x28
    80204336:	71e50513          	addi	a0,a0,1822 # 8022ca50 <ftable>
    8020433a:	ffffc097          	auipc	ra,0xffffc
    8020433e:	3b4080e7          	jalr	948(ra) # 802006ee <acquire>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204342:	00028497          	auipc	s1,0x28
    80204346:	72648493          	addi	s1,s1,1830 # 8022ca68 <ftable+0x18>
    8020434a:	00029717          	auipc	a4,0x29
    8020434e:	6be70713          	addi	a4,a4,1726 # 8022da08 <tickslock>
    if(f->ref == 0){
    80204352:	40dc                	lw	a5,4(s1)
    80204354:	cf99                	beqz	a5,80204372 <filealloc+0x4a>
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80204356:	02848493          	addi	s1,s1,40
    8020435a:	fee49ce3          	bne	s1,a4,80204352 <filealloc+0x2a>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    8020435e:	00028517          	auipc	a0,0x28
    80204362:	6f250513          	addi	a0,a0,1778 # 8022ca50 <ftable>
    80204366:	ffffc097          	auipc	ra,0xffffc
    8020436a:	3dc080e7          	jalr	988(ra) # 80200742 <release>
  return NULL;
    8020436e:	4481                	li	s1,0
    80204370:	a819                	j	80204386 <filealloc+0x5e>
      f->ref = 1;
    80204372:	4785                	li	a5,1
    80204374:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80204376:	00028517          	auipc	a0,0x28
    8020437a:	6da50513          	addi	a0,a0,1754 # 8022ca50 <ftable>
    8020437e:	ffffc097          	auipc	ra,0xffffc
    80204382:	3c4080e7          	jalr	964(ra) # 80200742 <release>
}
    80204386:	8526                	mv	a0,s1
    80204388:	60e2                	ld	ra,24(sp)
    8020438a:	6442                	ld	s0,16(sp)
    8020438c:	64a2                	ld	s1,8(sp)
    8020438e:	6105                	addi	sp,sp,32
    80204390:	8082                	ret

0000000080204392 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
    80204392:	1101                	addi	sp,sp,-32
    80204394:	ec06                	sd	ra,24(sp)
    80204396:	e822                	sd	s0,16(sp)
    80204398:	e426                	sd	s1,8(sp)
    8020439a:	1000                	addi	s0,sp,32
    8020439c:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    8020439e:	00028517          	auipc	a0,0x28
    802043a2:	6b250513          	addi	a0,a0,1714 # 8022ca50 <ftable>
    802043a6:	ffffc097          	auipc	ra,0xffffc
    802043aa:	348080e7          	jalr	840(ra) # 802006ee <acquire>
  if(f->ref < 1)
    802043ae:	40dc                	lw	a5,4(s1)
    802043b0:	02f05263          	blez	a5,802043d4 <filedup+0x42>
    panic("filedup");
  f->ref++;
    802043b4:	2785                	addiw	a5,a5,1
    802043b6:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    802043b8:	00028517          	auipc	a0,0x28
    802043bc:	69850513          	addi	a0,a0,1688 # 8022ca50 <ftable>
    802043c0:	ffffc097          	auipc	ra,0xffffc
    802043c4:	382080e7          	jalr	898(ra) # 80200742 <release>
  return f;
}
    802043c8:	8526                	mv	a0,s1
    802043ca:	60e2                	ld	ra,24(sp)
    802043cc:	6442                	ld	s0,16(sp)
    802043ce:	64a2                	ld	s1,8(sp)
    802043d0:	6105                	addi	sp,sp,32
    802043d2:	8082                	ret
    panic("filedup");
    802043d4:	00007517          	auipc	a0,0x7
    802043d8:	81c50513          	addi	a0,a0,-2020 # 8020abf0 <etext+0xbf0>
    802043dc:	ffffc097          	auipc	ra,0xffffc
    802043e0:	d68080e7          	jalr	-664(ra) # 80200144 <panic>

00000000802043e4 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    802043e4:	7139                	addi	sp,sp,-64
    802043e6:	fc06                	sd	ra,56(sp)
    802043e8:	f822                	sd	s0,48(sp)
    802043ea:	f426                	sd	s1,40(sp)
    802043ec:	0080                	addi	s0,sp,64
    802043ee:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    802043f0:	00028517          	auipc	a0,0x28
    802043f4:	66050513          	addi	a0,a0,1632 # 8022ca50 <ftable>
    802043f8:	ffffc097          	auipc	ra,0xffffc
    802043fc:	2f6080e7          	jalr	758(ra) # 802006ee <acquire>
  if(f->ref < 1)
    80204400:	40dc                	lw	a5,4(s1)
    80204402:	04f05b63          	blez	a5,80204458 <fileclose+0x74>
    panic("fileclose");
  if(--f->ref > 0){
    80204406:	37fd                	addiw	a5,a5,-1
    80204408:	0007871b          	sext.w	a4,a5
    8020440c:	c0dc                	sw	a5,4(s1)
    8020440e:	06e04163          	bgtz	a4,80204470 <fileclose+0x8c>
    80204412:	f04a                	sd	s2,32(sp)
    80204414:	ec4e                	sd	s3,24(sp)
    80204416:	e852                	sd	s4,16(sp)
    80204418:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    8020441a:	0004a903          	lw	s2,0(s1)
    8020441e:	0094ca03          	lbu	s4,9(s1)
    80204422:	0104b983          	ld	s3,16(s1)
    80204426:	0184ba83          	ld	s5,24(s1)
  f->ref = 0;
    8020442a:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    8020442e:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80204432:	00028517          	auipc	a0,0x28
    80204436:	61e50513          	addi	a0,a0,1566 # 8022ca50 <ftable>
    8020443a:	ffffc097          	auipc	ra,0xffffc
    8020443e:	308080e7          	jalr	776(ra) # 80200742 <release>

  if(ff.type == FD_PIPE){
    80204442:	4785                	li	a5,1
    80204444:	04f90363          	beq	s2,a5,8020448a <fileclose+0xa6>
    pipeclose(ff.pipe, ff.writable);
  } else if(ff.type == FD_ENTRY){
    80204448:	4789                	li	a5,2
    8020444a:	04f90b63          	beq	s2,a5,802044a0 <fileclose+0xbc>
    8020444e:	7902                	ld	s2,32(sp)
    80204450:	69e2                	ld	s3,24(sp)
    80204452:	6a42                	ld	s4,16(sp)
    80204454:	6aa2                	ld	s5,8(sp)
    80204456:	a02d                	j	80204480 <fileclose+0x9c>
    80204458:	f04a                	sd	s2,32(sp)
    8020445a:	ec4e                	sd	s3,24(sp)
    8020445c:	e852                	sd	s4,16(sp)
    8020445e:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80204460:	00006517          	auipc	a0,0x6
    80204464:	79850513          	addi	a0,a0,1944 # 8020abf8 <etext+0xbf8>
    80204468:	ffffc097          	auipc	ra,0xffffc
    8020446c:	cdc080e7          	jalr	-804(ra) # 80200144 <panic>
    release(&ftable.lock);
    80204470:	00028517          	auipc	a0,0x28
    80204474:	5e050513          	addi	a0,a0,1504 # 8022ca50 <ftable>
    80204478:	ffffc097          	auipc	ra,0xffffc
    8020447c:	2ca080e7          	jalr	714(ra) # 80200742 <release>
    eput(ff.ep);
  } else if (ff.type == FD_DEVICE) {

  }
}
    80204480:	70e2                	ld	ra,56(sp)
    80204482:	7442                	ld	s0,48(sp)
    80204484:	74a2                	ld	s1,40(sp)
    80204486:	6121                	addi	sp,sp,64
    80204488:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    8020448a:	85d2                	mv	a1,s4
    8020448c:	854e                	mv	a0,s3
    8020448e:	00000097          	auipc	ra,0x0
    80204492:	408080e7          	jalr	1032(ra) # 80204896 <pipeclose>
    80204496:	7902                	ld	s2,32(sp)
    80204498:	69e2                	ld	s3,24(sp)
    8020449a:	6a42                	ld	s4,16(sp)
    8020449c:	6aa2                	ld	s5,8(sp)
    8020449e:	b7cd                	j	80204480 <fileclose+0x9c>
    eput(ff.ep);
    802044a0:	8556                	mv	a0,s5
    802044a2:	00003097          	auipc	ra,0x3
    802044a6:	382080e7          	jalr	898(ra) # 80207824 <eput>
    802044aa:	7902                	ld	s2,32(sp)
    802044ac:	69e2                	ld	s3,24(sp)
    802044ae:	6a42                	ld	s4,16(sp)
    802044b0:	6aa2                	ld	s5,8(sp)
    802044b2:	b7f9                	j	80204480 <fileclose+0x9c>

00000000802044b4 <filestat>:
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
  struct stat st;
  if(f->type == FD_ENTRY){
    802044b4:	4118                	lw	a4,0(a0)
    802044b6:	4789                	li	a5,2
    802044b8:	04f71e63          	bne	a4,a5,80204514 <filestat+0x60>
{
    802044bc:	7171                	addi	sp,sp,-176
    802044be:	f506                	sd	ra,168(sp)
    802044c0:	f122                	sd	s0,160(sp)
    802044c2:	ed26                	sd	s1,152(sp)
    802044c4:	e94a                	sd	s2,144(sp)
    802044c6:	e54e                	sd	s3,136(sp)
    802044c8:	1900                	addi	s0,sp,176
    802044ca:	84aa                	mv	s1,a0
    802044cc:	892e                	mv	s2,a1
    elock(f->ep);
    802044ce:	6d08                	ld	a0,24(a0)
    802044d0:	00003097          	auipc	ra,0x3
    802044d4:	2d0080e7          	jalr	720(ra) # 802077a0 <elock>
    estat(f->ep, &st);
    802044d8:	f5840993          	addi	s3,s0,-168
    802044dc:	85ce                	mv	a1,s3
    802044de:	6c88                	ld	a0,24(s1)
    802044e0:	00003097          	auipc	ra,0x3
    802044e4:	480080e7          	jalr	1152(ra) # 80207960 <estat>
    eunlock(f->ep);
    802044e8:	6c88                	ld	a0,24(s1)
    802044ea:	00003097          	auipc	ra,0x3
    802044ee:	2ec080e7          	jalr	748(ra) # 802077d6 <eunlock>
    if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    802044f2:	07800613          	li	a2,120
    802044f6:	85ce                	mv	a1,s3
    802044f8:	854a                	mv	a0,s2
    802044fa:	ffffd097          	auipc	ra,0xffffd
    802044fe:	ed4080e7          	jalr	-300(ra) # 802013ce <copyout2>
    80204502:	41f5551b          	sraiw	a0,a0,0x1f
      return -1;
    return 0;
  }
  return -1;
}
    80204506:	70aa                	ld	ra,168(sp)
    80204508:	740a                	ld	s0,160(sp)
    8020450a:	64ea                	ld	s1,152(sp)
    8020450c:	694a                	ld	s2,144(sp)
    8020450e:	69aa                	ld	s3,136(sp)
    80204510:	614d                	addi	sp,sp,176
    80204512:	8082                	ret
  return -1;
    80204514:	557d                	li	a0,-1
}
    80204516:	8082                	ret

0000000080204518 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80204518:	7179                	addi	sp,sp,-48
    8020451a:	f406                	sd	ra,40(sp)
    8020451c:	f022                	sd	s0,32(sp)
    8020451e:	e84a                	sd	s2,16(sp)
    80204520:	1800                	addi	s0,sp,48
  int r = 0;

  if(f->readable == 0)
    80204522:	00854783          	lbu	a5,8(a0)
    80204526:	cbc5                	beqz	a5,802045d6 <fileread+0xbe>
    80204528:	ec26                	sd	s1,24(sp)
    8020452a:	e44e                	sd	s3,8(sp)
    8020452c:	84aa                	mv	s1,a0
    8020452e:	892e                	mv	s2,a1
    80204530:	89b2                	mv	s3,a2
    return -1;

  switch (f->type) {
    80204532:	411c                	lw	a5,0(a0)
    80204534:	4709                	li	a4,2
    80204536:	04e78c63          	beq	a5,a4,8020458e <fileread+0x76>
    8020453a:	470d                	li	a4,3
    8020453c:	02e78363          	beq	a5,a4,80204562 <fileread+0x4a>
    80204540:	4705                	li	a4,1
    80204542:	08e79263          	bne	a5,a4,802045c6 <fileread+0xae>
    case FD_PIPE:
        r = piperead(f->pipe, addr, n);
    80204546:	6908                	ld	a0,16(a0)
    80204548:	00000097          	auipc	ra,0x0
    8020454c:	4b4080e7          	jalr	1204(ra) # 802049fc <piperead>
    80204550:	892a                	mv	s2,a0
        break;
    80204552:	64e2                	ld	s1,24(sp)
    80204554:	69a2                	ld	s3,8(sp)
    default:
      panic("fileread");
  }

  return r;
}
    80204556:	854a                	mv	a0,s2
    80204558:	70a2                	ld	ra,40(sp)
    8020455a:	7402                	ld	s0,32(sp)
    8020455c:	6942                	ld	s2,16(sp)
    8020455e:	6145                	addi	sp,sp,48
    80204560:	8082                	ret
        if(f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80204562:	02451783          	lh	a5,36(a0)
    80204566:	03079693          	slli	a3,a5,0x30
    8020456a:	92c1                	srli	a3,a3,0x30
    8020456c:	4725                	li	a4,9
    8020456e:	06d76663          	bltu	a4,a3,802045da <fileread+0xc2>
    80204572:	0792                	slli	a5,a5,0x4
    80204574:	00028717          	auipc	a4,0x28
    80204578:	43c70713          	addi	a4,a4,1084 # 8022c9b0 <devsw>
    8020457c:	97ba                	add	a5,a5,a4
    8020457e:	639c                	ld	a5,0(a5)
    80204580:	c3ad                	beqz	a5,802045e2 <fileread+0xca>
        r = devsw[f->major].read(1, addr, n);
    80204582:	4505                	li	a0,1
    80204584:	9782                	jalr	a5
    80204586:	892a                	mv	s2,a0
        break;
    80204588:	64e2                	ld	s1,24(sp)
    8020458a:	69a2                	ld	s3,8(sp)
    8020458c:	b7e9                	j	80204556 <fileread+0x3e>
        elock(f->ep);
    8020458e:	6d08                	ld	a0,24(a0)
    80204590:	00003097          	auipc	ra,0x3
    80204594:	210080e7          	jalr	528(ra) # 802077a0 <elock>
          if((r = eread(f->ep, 1, addr, f->off, n)) > 0)
    80204598:	874e                	mv	a4,s3
    8020459a:	5094                	lw	a3,32(s1)
    8020459c:	864a                	mv	a2,s2
    8020459e:	4585                	li	a1,1
    802045a0:	6c88                	ld	a0,24(s1)
    802045a2:	00003097          	auipc	ra,0x3
    802045a6:	8c4080e7          	jalr	-1852(ra) # 80206e66 <eread>
    802045aa:	892a                	mv	s2,a0
    802045ac:	00a05563          	blez	a0,802045b6 <fileread+0x9e>
            f->off += r;
    802045b0:	509c                	lw	a5,32(s1)
    802045b2:	9fa9                	addw	a5,a5,a0
    802045b4:	d09c                	sw	a5,32(s1)
        eunlock(f->ep);
    802045b6:	6c88                	ld	a0,24(s1)
    802045b8:	00003097          	auipc	ra,0x3
    802045bc:	21e080e7          	jalr	542(ra) # 802077d6 <eunlock>
        break;
    802045c0:	64e2                	ld	s1,24(sp)
    802045c2:	69a2                	ld	s3,8(sp)
    802045c4:	bf49                	j	80204556 <fileread+0x3e>
      panic("fileread");
    802045c6:	00006517          	auipc	a0,0x6
    802045ca:	64250513          	addi	a0,a0,1602 # 8020ac08 <etext+0xc08>
    802045ce:	ffffc097          	auipc	ra,0xffffc
    802045d2:	b76080e7          	jalr	-1162(ra) # 80200144 <panic>
    return -1;
    802045d6:	597d                	li	s2,-1
    802045d8:	bfbd                	j	80204556 <fileread+0x3e>
          return -1;
    802045da:	597d                	li	s2,-1
    802045dc:	64e2                	ld	s1,24(sp)
    802045de:	69a2                	ld	s3,8(sp)
    802045e0:	bf9d                	j	80204556 <fileread+0x3e>
    802045e2:	597d                	li	s2,-1
    802045e4:	64e2                	ld	s1,24(sp)
    802045e6:	69a2                	ld	s3,8(sp)
    802045e8:	b7bd                	j	80204556 <fileread+0x3e>

00000000802045ea <filewrite>:

// Write to file f.
// addr is a user virtual address.
int
filewrite(struct file *f, uint64 addr, int n)
{
    802045ea:	7179                	addi	sp,sp,-48
    802045ec:	f406                	sd	ra,40(sp)
    802045ee:	f022                	sd	s0,32(sp)
    802045f0:	e84a                	sd	s2,16(sp)
    802045f2:	1800                	addi	s0,sp,48
  int ret = 0;

  if(f->writable == 0)
    802045f4:	00954783          	lbu	a5,9(a0)
    802045f8:	cfdd                	beqz	a5,802046b6 <filewrite+0xcc>
    802045fa:	ec26                	sd	s1,24(sp)
    802045fc:	e44e                	sd	s3,8(sp)
    802045fe:	84aa                	mv	s1,a0
    80204600:	892e                	mv	s2,a1
    80204602:	89b2                	mv	s3,a2
    return -1;

  if(f->type == FD_PIPE){
    80204604:	411c                	lw	a5,0(a0)
    80204606:	4705                	li	a4,1
    80204608:	04e78a63          	beq	a5,a4,8020465c <filewrite+0x72>
    ret = pipewrite(f->pipe, addr, n);
  } else if(f->type == FD_DEVICE){
    8020460c:	470d                	li	a4,3
    8020460e:	06e78063          	beq	a5,a4,8020466e <filewrite+0x84>
    80204612:	e052                	sd	s4,0(sp)
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if(f->type == FD_ENTRY){
    80204614:	4709                	li	a4,2
    80204616:	08e79863          	bne	a5,a4,802046a6 <filewrite+0xbc>
    elock(f->ep);
    8020461a:	6d08                	ld	a0,24(a0)
    8020461c:	00003097          	auipc	ra,0x3
    80204620:	184080e7          	jalr	388(ra) # 802077a0 <elock>
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    80204624:	00098a1b          	sext.w	s4,s3
    80204628:	8752                	mv	a4,s4
    8020462a:	5094                	lw	a3,32(s1)
    8020462c:	864a                	mv	a2,s2
    8020462e:	4585                	li	a1,1
    80204630:	6c88                	ld	a0,24(s1)
    80204632:	00003097          	auipc	ra,0x3
    80204636:	942080e7          	jalr	-1726(ra) # 80206f74 <ewrite>
      ret = n;
      f->off += n;
    } else {
      ret = -1;
    8020463a:	597d                	li	s2,-1
    if (ewrite(f->ep, 1, addr, f->off, n) == n) {
    8020463c:	05350f63          	beq	a0,s3,8020469a <filewrite+0xb0>
    }
    eunlock(f->ep);
    80204640:	6c88                	ld	a0,24(s1)
    80204642:	00003097          	auipc	ra,0x3
    80204646:	194080e7          	jalr	404(ra) # 802077d6 <eunlock>
    8020464a:	64e2                	ld	s1,24(sp)
    8020464c:	69a2                	ld	s3,8(sp)
    8020464e:	6a02                	ld	s4,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80204650:	854a                	mv	a0,s2
    80204652:	70a2                	ld	ra,40(sp)
    80204654:	7402                	ld	s0,32(sp)
    80204656:	6942                	ld	s2,16(sp)
    80204658:	6145                	addi	sp,sp,48
    8020465a:	8082                	ret
    ret = pipewrite(f->pipe, addr, n);
    8020465c:	6908                	ld	a0,16(a0)
    8020465e:	00000097          	auipc	ra,0x0
    80204662:	2a8080e7          	jalr	680(ra) # 80204906 <pipewrite>
    80204666:	892a                	mv	s2,a0
    80204668:	64e2                	ld	s1,24(sp)
    8020466a:	69a2                	ld	s3,8(sp)
    8020466c:	b7d5                	j	80204650 <filewrite+0x66>
    if(f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    8020466e:	02451783          	lh	a5,36(a0)
    80204672:	03079693          	slli	a3,a5,0x30
    80204676:	92c1                	srli	a3,a3,0x30
    80204678:	4725                	li	a4,9
    8020467a:	04d76063          	bltu	a4,a3,802046ba <filewrite+0xd0>
    8020467e:	0792                	slli	a5,a5,0x4
    80204680:	00028717          	auipc	a4,0x28
    80204684:	33070713          	addi	a4,a4,816 # 8022c9b0 <devsw>
    80204688:	97ba                	add	a5,a5,a4
    8020468a:	679c                	ld	a5,8(a5)
    8020468c:	cb9d                	beqz	a5,802046c2 <filewrite+0xd8>
    ret = devsw[f->major].write(1, addr, n);
    8020468e:	4505                	li	a0,1
    80204690:	9782                	jalr	a5
    80204692:	892a                	mv	s2,a0
    80204694:	64e2                	ld	s1,24(sp)
    80204696:	69a2                	ld	s3,8(sp)
    80204698:	bf65                	j	80204650 <filewrite+0x66>
      f->off += n;
    8020469a:	509c                	lw	a5,32(s1)
    8020469c:	014787bb          	addw	a5,a5,s4
    802046a0:	d09c                	sw	a5,32(s1)
      ret = n;
    802046a2:	894e                	mv	s2,s3
    802046a4:	bf71                	j	80204640 <filewrite+0x56>
    panic("filewrite");
    802046a6:	00006517          	auipc	a0,0x6
    802046aa:	57250513          	addi	a0,a0,1394 # 8020ac18 <etext+0xc18>
    802046ae:	ffffc097          	auipc	ra,0xffffc
    802046b2:	a96080e7          	jalr	-1386(ra) # 80200144 <panic>
    return -1;
    802046b6:	597d                	li	s2,-1
    802046b8:	bf61                	j	80204650 <filewrite+0x66>
      return -1;
    802046ba:	597d                	li	s2,-1
    802046bc:	64e2                	ld	s1,24(sp)
    802046be:	69a2                	ld	s3,8(sp)
    802046c0:	bf41                	j	80204650 <filewrite+0x66>
    802046c2:	597d                	li	s2,-1
    802046c4:	64e2                	ld	s1,24(sp)
    802046c6:	69a2                	ld	s3,8(sp)
    802046c8:	b761                	j	80204650 <filewrite+0x66>

00000000802046ca <dirnext>:
int
dirnext(struct file *f, uint64 addr)
{
  // struct proc *p = myproc();

  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802046ca:	00854783          	lbu	a5,8(a0)
    802046ce:	cbf9                	beqz	a5,802047a4 <dirnext+0xda>
{
    802046d0:	dd010113          	addi	sp,sp,-560
    802046d4:	22113423          	sd	ra,552(sp)
    802046d8:	22813023          	sd	s0,544(sp)
    802046dc:	20913c23          	sd	s1,536(sp)
    802046e0:	ffd6                	sd	s5,504(sp)
    802046e2:	1c00                	addi	s0,sp,560
    802046e4:	84aa                	mv	s1,a0
    802046e6:	8aae                	mv	s5,a1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802046e8:	6d18                	ld	a4,24(a0)
    802046ea:	10074783          	lbu	a5,256(a4)
    802046ee:	8bc1                	andi	a5,a5,16
    return -1;
    802046f0:	557d                	li	a0,-1
  if(f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    802046f2:	eb99                	bnez	a5,80204708 <dirnext+0x3e>
  // if(copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    return -1;

  return 1;
    802046f4:	22813083          	ld	ra,552(sp)
    802046f8:	22013403          	ld	s0,544(sp)
    802046fc:	21813483          	ld	s1,536(sp)
    80204700:	7afe                	ld	s5,504(sp)
    80204702:	23010113          	addi	sp,sp,560
    80204706:	8082                	ret
    80204708:	21213823          	sd	s2,528(sp)
    8020470c:	21313423          	sd	s3,520(sp)
    80204710:	21413023          	sd	s4,512(sp)
  int count = 0;
    80204714:	dc042e23          	sw	zero,-548(s0)
  elock(f->ep);
    80204718:	853a                	mv	a0,a4
    8020471a:	00003097          	auipc	ra,0x3
    8020471e:	086080e7          	jalr	134(ra) # 802077a0 <elock>
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    80204722:	ddc40a13          	addi	s4,s0,-548
    80204726:	e5840993          	addi	s3,s0,-424
    8020472a:	a801                	j	8020473a <dirnext+0x70>
    f->off += count * 32;
    8020472c:	ddc42783          	lw	a5,-548(s0)
    80204730:	0057979b          	slliw	a5,a5,0x5
    80204734:	5098                	lw	a4,32(s1)
    80204736:	9fb9                	addw	a5,a5,a4
    80204738:	d09c                	sw	a5,32(s1)
  while ((ret = enext(f->ep, &de, f->off, &count)) == 0) {  // skip empty entry
    8020473a:	86d2                	mv	a3,s4
    8020473c:	5090                	lw	a2,32(s1)
    8020473e:	85ce                	mv	a1,s3
    80204740:	6c88                	ld	a0,24(s1)
    80204742:	00003097          	auipc	ra,0x3
    80204746:	24c080e7          	jalr	588(ra) # 8020798e <enext>
    8020474a:	892a                	mv	s2,a0
    8020474c:	d165                	beqz	a0,8020472c <dirnext+0x62>
  eunlock(f->ep);
    8020474e:	6c88                	ld	a0,24(s1)
    80204750:	00003097          	auipc	ra,0x3
    80204754:	086080e7          	jalr	134(ra) # 802077d6 <eunlock>
  if (ret == -1)
    80204758:	57fd                	li	a5,-1
    return 0;
    8020475a:	4501                	li	a0,0
  if (ret == -1)
    8020475c:	04f90663          	beq	s2,a5,802047a8 <dirnext+0xde>
  f->off += count * 32;
    80204760:	ddc42783          	lw	a5,-548(s0)
    80204764:	0057979b          	slliw	a5,a5,0x5
    80204768:	5098                	lw	a4,32(s1)
    8020476a:	9fb9                	addw	a5,a5,a4
    8020476c:	d09c                	sw	a5,32(s1)
  estat(&de, &st);
    8020476e:	de040493          	addi	s1,s0,-544
    80204772:	85a6                	mv	a1,s1
    80204774:	e5840513          	addi	a0,s0,-424
    80204778:	00003097          	auipc	ra,0x3
    8020477c:	1e8080e7          	jalr	488(ra) # 80207960 <estat>
  if(copyout2(addr, (char *)&st, sizeof(st)) < 0)
    80204780:	07800613          	li	a2,120
    80204784:	85a6                	mv	a1,s1
    80204786:	8556                	mv	a0,s5
    80204788:	ffffd097          	auipc	ra,0xffffd
    8020478c:	c46080e7          	jalr	-954(ra) # 802013ce <copyout2>
  return 1;
    80204790:	957d                	srai	a0,a0,0x3f
    80204792:	00156513          	ori	a0,a0,1
    80204796:	21013903          	ld	s2,528(sp)
    8020479a:	20813983          	ld	s3,520(sp)
    8020479e:	20013a03          	ld	s4,512(sp)
    802047a2:	bf89                	j	802046f4 <dirnext+0x2a>
    return -1;
    802047a4:	557d                	li	a0,-1
    802047a6:	8082                	ret
    802047a8:	21013903          	ld	s2,528(sp)
    802047ac:	20813983          	ld	s3,520(sp)
    802047b0:	20013a03          	ld	s4,512(sp)
    802047b4:	b781                	j	802046f4 <dirnext+0x2a>

00000000802047b6 <pipealloc>:
#include "include/kalloc.h"
#include "include/vm.h"

int
pipealloc(struct file **f0, struct file **f1)
{
    802047b6:	7179                	addi	sp,sp,-48
    802047b8:	f406                	sd	ra,40(sp)
    802047ba:	f022                	sd	s0,32(sp)
    802047bc:	ec26                	sd	s1,24(sp)
    802047be:	e052                	sd	s4,0(sp)
    802047c0:	1800                	addi	s0,sp,48
    802047c2:	84aa                	mv	s1,a0
    802047c4:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    802047c6:	0005b023          	sd	zero,0(a1)
    802047ca:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == NULL || (*f1 = filealloc()) == NULL)
    802047ce:	00000097          	auipc	ra,0x0
    802047d2:	b5a080e7          	jalr	-1190(ra) # 80204328 <filealloc>
    802047d6:	e088                	sd	a0,0(s1)
    802047d8:	cd49                	beqz	a0,80204872 <pipealloc+0xbc>
    802047da:	00000097          	auipc	ra,0x0
    802047de:	b4e080e7          	jalr	-1202(ra) # 80204328 <filealloc>
    802047e2:	00aa3023          	sd	a0,0(s4)
    802047e6:	c141                	beqz	a0,80204866 <pipealloc+0xb0>
    802047e8:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == NULL)
    802047ea:	ffffc097          	auipc	ra,0xffffc
    802047ee:	d98080e7          	jalr	-616(ra) # 80200582 <kalloc>
    802047f2:	892a                	mv	s2,a0
    802047f4:	c13d                	beqz	a0,8020485a <pipealloc+0xa4>
    802047f6:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    802047f8:	4985                	li	s3,1
    802047fa:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    802047fe:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80204802:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80204806:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    8020480a:	00006597          	auipc	a1,0x6
    8020480e:	27658593          	addi	a1,a1,630 # 8020aa80 <etext+0xa80>
    80204812:	ffffc097          	auipc	ra,0xffffc
    80204816:	e98080e7          	jalr	-360(ra) # 802006aa <initlock>
  (*f0)->type = FD_PIPE;
    8020481a:	609c                	ld	a5,0(s1)
    8020481c:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80204820:	609c                	ld	a5,0(s1)
    80204822:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80204826:	609c                	ld	a5,0(s1)
    80204828:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    8020482c:	609c                	ld	a5,0(s1)
    8020482e:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80204832:	000a3783          	ld	a5,0(s4)
    80204836:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    8020483a:	000a3783          	ld	a5,0(s4)
    8020483e:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80204842:	000a3783          	ld	a5,0(s4)
    80204846:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    8020484a:	000a3783          	ld	a5,0(s4)
    8020484e:	0127b823          	sd	s2,16(a5)
  return 0;
    80204852:	4501                	li	a0,0
    80204854:	6942                	ld	s2,16(sp)
    80204856:	69a2                	ld	s3,8(sp)
    80204858:	a03d                	j	80204886 <pipealloc+0xd0>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    8020485a:	6088                	ld	a0,0(s1)
    8020485c:	c119                	beqz	a0,80204862 <pipealloc+0xac>
    8020485e:	6942                	ld	s2,16(sp)
    80204860:	a029                	j	8020486a <pipealloc+0xb4>
    80204862:	6942                	ld	s2,16(sp)
    80204864:	a039                	j	80204872 <pipealloc+0xbc>
    80204866:	6088                	ld	a0,0(s1)
    80204868:	c50d                	beqz	a0,80204892 <pipealloc+0xdc>
    fileclose(*f0);
    8020486a:	00000097          	auipc	ra,0x0
    8020486e:	b7a080e7          	jalr	-1158(ra) # 802043e4 <fileclose>
  if(*f1)
    80204872:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80204876:	557d                	li	a0,-1
  if(*f1)
    80204878:	c799                	beqz	a5,80204886 <pipealloc+0xd0>
    fileclose(*f1);
    8020487a:	853e                	mv	a0,a5
    8020487c:	00000097          	auipc	ra,0x0
    80204880:	b68080e7          	jalr	-1176(ra) # 802043e4 <fileclose>
  return -1;
    80204884:	557d                	li	a0,-1
}
    80204886:	70a2                	ld	ra,40(sp)
    80204888:	7402                	ld	s0,32(sp)
    8020488a:	64e2                	ld	s1,24(sp)
    8020488c:	6a02                	ld	s4,0(sp)
    8020488e:	6145                	addi	sp,sp,48
    80204890:	8082                	ret
  return -1;
    80204892:	557d                	li	a0,-1
    80204894:	bfcd                	j	80204886 <pipealloc+0xd0>

0000000080204896 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80204896:	1101                	addi	sp,sp,-32
    80204898:	ec06                	sd	ra,24(sp)
    8020489a:	e822                	sd	s0,16(sp)
    8020489c:	e426                	sd	s1,8(sp)
    8020489e:	e04a                	sd	s2,0(sp)
    802048a0:	1000                	addi	s0,sp,32
    802048a2:	84aa                	mv	s1,a0
    802048a4:	892e                	mv	s2,a1
  acquire(&pi->lock);
    802048a6:	ffffc097          	auipc	ra,0xffffc
    802048aa:	e48080e7          	jalr	-440(ra) # 802006ee <acquire>
  if(writable){
    802048ae:	02090d63          	beqz	s2,802048e8 <pipeclose+0x52>
    pi->writeopen = 0;
    802048b2:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    802048b6:	21848513          	addi	a0,s1,536
    802048ba:	ffffe097          	auipc	ra,0xffffe
    802048be:	dec080e7          	jalr	-532(ra) # 802026a6 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    802048c2:	2204b783          	ld	a5,544(s1)
    802048c6:	eb95                	bnez	a5,802048fa <pipeclose+0x64>
    release(&pi->lock);
    802048c8:	8526                	mv	a0,s1
    802048ca:	ffffc097          	auipc	ra,0xffffc
    802048ce:	e78080e7          	jalr	-392(ra) # 80200742 <release>
    kfree((char*)pi);
    802048d2:	8526                	mv	a0,s1
    802048d4:	ffffc097          	auipc	ra,0xffffc
    802048d8:	b94080e7          	jalr	-1132(ra) # 80200468 <kfree>
  } else
    release(&pi->lock);
}
    802048dc:	60e2                	ld	ra,24(sp)
    802048de:	6442                	ld	s0,16(sp)
    802048e0:	64a2                	ld	s1,8(sp)
    802048e2:	6902                	ld	s2,0(sp)
    802048e4:	6105                	addi	sp,sp,32
    802048e6:	8082                	ret
    pi->readopen = 0;
    802048e8:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    802048ec:	21c48513          	addi	a0,s1,540
    802048f0:	ffffe097          	auipc	ra,0xffffe
    802048f4:	db6080e7          	jalr	-586(ra) # 802026a6 <wakeup>
    802048f8:	b7e9                	j	802048c2 <pipeclose+0x2c>
    release(&pi->lock);
    802048fa:	8526                	mv	a0,s1
    802048fc:	ffffc097          	auipc	ra,0xffffc
    80204900:	e46080e7          	jalr	-442(ra) # 80200742 <release>
}
    80204904:	bfe1                	j	802048dc <pipeclose+0x46>

0000000080204906 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80204906:	711d                	addi	sp,sp,-96
    80204908:	ec86                	sd	ra,88(sp)
    8020490a:	e8a2                	sd	s0,80(sp)
    8020490c:	e4a6                	sd	s1,72(sp)
    8020490e:	e0ca                	sd	s2,64(sp)
    80204910:	fc4e                	sd	s3,56(sp)
    80204912:	f852                	sd	s4,48(sp)
    80204914:	f456                	sd	s5,40(sp)
    80204916:	f05a                	sd	s6,32(sp)
    80204918:	ec5e                	sd	s7,24(sp)
    8020491a:	1080                	addi	s0,sp,96
    8020491c:	84aa                	mv	s1,a0
    8020491e:	8b2e                	mv	s6,a1
    80204920:	8ab2                	mv	s5,a2
  int i;
  char ch;
  struct proc *pr = myproc();
    80204922:	ffffd097          	auipc	ra,0xffffd
    80204926:	2fa080e7          	jalr	762(ra) # 80201c1c <myproc>
    8020492a:	892a                	mv	s2,a0

  acquire(&pi->lock);
    8020492c:	8526                	mv	a0,s1
    8020492e:	ffffc097          	auipc	ra,0xffffc
    80204932:	dc0080e7          	jalr	-576(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    80204936:	4b81                	li	s7,0
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
      if(pi->readopen == 0 || pr->killed){
        release(&pi->lock);
        return -1;
      }
      wakeup(&pi->nread);
    80204938:	21848a13          	addi	s4,s1,536
      sleep(&pi->nwrite, &pi->lock);
    8020493c:	21c48993          	addi	s3,s1,540
  for(i = 0; i < n; i++){
    80204940:	09505063          	blez	s5,802049c0 <pipewrite+0xba>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204944:	2184a783          	lw	a5,536(s1)
    80204948:	21c4a703          	lw	a4,540(s1)
    8020494c:	2007879b          	addiw	a5,a5,512
    80204950:	02f71b63          	bne	a4,a5,80204986 <pipewrite+0x80>
      if(pi->readopen == 0 || pr->killed){
    80204954:	2204a783          	lw	a5,544(s1)
    80204958:	c3c1                	beqz	a5,802049d8 <pipewrite+0xd2>
    8020495a:	03092783          	lw	a5,48(s2)
    8020495e:	efad                	bnez	a5,802049d8 <pipewrite+0xd2>
      wakeup(&pi->nread);
    80204960:	8552                	mv	a0,s4
    80204962:	ffffe097          	auipc	ra,0xffffe
    80204966:	d44080e7          	jalr	-700(ra) # 802026a6 <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    8020496a:	85a6                	mv	a1,s1
    8020496c:	854e                	mv	a0,s3
    8020496e:	ffffe097          	auipc	ra,0xffffe
    80204972:	bbc080e7          	jalr	-1092(ra) # 8020252a <sleep>
    while(pi->nwrite == pi->nread + PIPESIZE){  //DOC: pipewrite-full
    80204976:	2184a783          	lw	a5,536(s1)
    8020497a:	21c4a703          	lw	a4,540(s1)
    8020497e:	2007879b          	addiw	a5,a5,512
    80204982:	fcf709e3          	beq	a4,a5,80204954 <pipewrite+0x4e>
    }
    // if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    if(copyin2(&ch, addr + i, 1) == -1)
    80204986:	4605                	li	a2,1
    80204988:	85da                	mv	a1,s6
    8020498a:	faf40513          	addi	a0,s0,-81
    8020498e:	ffffd097          	auipc	ra,0xffffd
    80204992:	b0c080e7          	jalr	-1268(ra) # 8020149a <copyin2>
    80204996:	57fd                	li	a5,-1
    80204998:	02f50463          	beq	a0,a5,802049c0 <pipewrite+0xba>
      break;
    pi->data[pi->nwrite++ % PIPESIZE] = ch;
    8020499c:	21c4a783          	lw	a5,540(s1)
    802049a0:	0017871b          	addiw	a4,a5,1
    802049a4:	20e4ae23          	sw	a4,540(s1)
    802049a8:	1ff7f793          	andi	a5,a5,511
    802049ac:	97a6                	add	a5,a5,s1
    802049ae:	faf44703          	lbu	a4,-81(s0)
    802049b2:	00e78c23          	sb	a4,24(a5)
  for(i = 0; i < n; i++){
    802049b6:	2b85                	addiw	s7,s7,1
    802049b8:	0b05                	addi	s6,s6,1
    802049ba:	f97a95e3          	bne	s5,s7,80204944 <pipewrite+0x3e>
    802049be:	8bd6                	mv	s7,s5
  }
  wakeup(&pi->nread);
    802049c0:	21848513          	addi	a0,s1,536
    802049c4:	ffffe097          	auipc	ra,0xffffe
    802049c8:	ce2080e7          	jalr	-798(ra) # 802026a6 <wakeup>
  release(&pi->lock);
    802049cc:	8526                	mv	a0,s1
    802049ce:	ffffc097          	auipc	ra,0xffffc
    802049d2:	d74080e7          	jalr	-652(ra) # 80200742 <release>
  return i;
    802049d6:	a039                	j	802049e4 <pipewrite+0xde>
        release(&pi->lock);
    802049d8:	8526                	mv	a0,s1
    802049da:	ffffc097          	auipc	ra,0xffffc
    802049de:	d68080e7          	jalr	-664(ra) # 80200742 <release>
        return -1;
    802049e2:	5bfd                	li	s7,-1
}
    802049e4:	855e                	mv	a0,s7
    802049e6:	60e6                	ld	ra,88(sp)
    802049e8:	6446                	ld	s0,80(sp)
    802049ea:	64a6                	ld	s1,72(sp)
    802049ec:	6906                	ld	s2,64(sp)
    802049ee:	79e2                	ld	s3,56(sp)
    802049f0:	7a42                	ld	s4,48(sp)
    802049f2:	7aa2                	ld	s5,40(sp)
    802049f4:	7b02                	ld	s6,32(sp)
    802049f6:	6be2                	ld	s7,24(sp)
    802049f8:	6125                	addi	sp,sp,96
    802049fa:	8082                	ret

00000000802049fc <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    802049fc:	715d                	addi	sp,sp,-80
    802049fe:	e486                	sd	ra,72(sp)
    80204a00:	e0a2                	sd	s0,64(sp)
    80204a02:	fc26                	sd	s1,56(sp)
    80204a04:	f84a                	sd	s2,48(sp)
    80204a06:	f44e                	sd	s3,40(sp)
    80204a08:	f052                	sd	s4,32(sp)
    80204a0a:	ec56                	sd	s5,24(sp)
    80204a0c:	0880                	addi	s0,sp,80
    80204a0e:	84aa                	mv	s1,a0
    80204a10:	892e                	mv	s2,a1
    80204a12:	8a32                	mv	s4,a2
  int i;
  struct proc *pr = myproc();
    80204a14:	ffffd097          	auipc	ra,0xffffd
    80204a18:	208080e7          	jalr	520(ra) # 80201c1c <myproc>
    80204a1c:	89aa                	mv	s3,a0
  char ch;

  acquire(&pi->lock);
    80204a1e:	8526                	mv	a0,s1
    80204a20:	ffffc097          	auipc	ra,0xffffc
    80204a24:	cce080e7          	jalr	-818(ra) # 802006ee <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204a28:	2184a703          	lw	a4,536(s1)
    80204a2c:	21c4a783          	lw	a5,540(s1)
    if(pr->killed){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204a30:	21848a93          	addi	s5,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204a34:	02f71663          	bne	a4,a5,80204a60 <piperead+0x64>
    80204a38:	2244a783          	lw	a5,548(s1)
    80204a3c:	cb9d                	beqz	a5,80204a72 <piperead+0x76>
    if(pr->killed){
    80204a3e:	0309a783          	lw	a5,48(s3)
    80204a42:	e38d                	bnez	a5,80204a64 <piperead+0x68>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80204a44:	85a6                	mv	a1,s1
    80204a46:	8556                	mv	a0,s5
    80204a48:	ffffe097          	auipc	ra,0xffffe
    80204a4c:	ae2080e7          	jalr	-1310(ra) # 8020252a <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80204a50:	2184a703          	lw	a4,536(s1)
    80204a54:	21c4a783          	lw	a5,540(s1)
    80204a58:	fef700e3          	beq	a4,a5,80204a38 <piperead+0x3c>
    80204a5c:	e85a                	sd	s6,16(sp)
    80204a5e:	a819                	j	80204a74 <piperead+0x78>
    80204a60:	e85a                	sd	s6,16(sp)
    80204a62:	a809                	j	80204a74 <piperead+0x78>
      release(&pi->lock);
    80204a64:	8526                	mv	a0,s1
    80204a66:	ffffc097          	auipc	ra,0xffffc
    80204a6a:	cdc080e7          	jalr	-804(ra) # 80200742 <release>
      return -1;
    80204a6e:	59fd                	li	s3,-1
    80204a70:	a09d                	j	80204ad6 <piperead+0xda>
    80204a72:	e85a                	sd	s6,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204a74:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    // if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204a76:	fbf40b13          	addi	s6,s0,-65
    80204a7a:	5afd                	li	s5,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204a7c:	05405163          	blez	s4,80204abe <piperead+0xc2>
    if(pi->nread == pi->nwrite)
    80204a80:	2184a783          	lw	a5,536(s1)
    80204a84:	21c4a703          	lw	a4,540(s1)
    80204a88:	02f70b63          	beq	a4,a5,80204abe <piperead+0xc2>
    ch = pi->data[pi->nread++ % PIPESIZE];
    80204a8c:	0017871b          	addiw	a4,a5,1
    80204a90:	20e4ac23          	sw	a4,536(s1)
    80204a94:	1ff7f793          	andi	a5,a5,511
    80204a98:	97a6                	add	a5,a5,s1
    80204a9a:	0187c783          	lbu	a5,24(a5)
    80204a9e:	faf40fa3          	sb	a5,-65(s0)
    if(copyout2(addr + i, &ch, 1) == -1)
    80204aa2:	4605                	li	a2,1
    80204aa4:	85da                	mv	a1,s6
    80204aa6:	854a                	mv	a0,s2
    80204aa8:	ffffd097          	auipc	ra,0xffffd
    80204aac:	926080e7          	jalr	-1754(ra) # 802013ce <copyout2>
    80204ab0:	01550763          	beq	a0,s5,80204abe <piperead+0xc2>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80204ab4:	2985                	addiw	s3,s3,1
    80204ab6:	0905                	addi	s2,s2,1
    80204ab8:	fd3a14e3          	bne	s4,s3,80204a80 <piperead+0x84>
    80204abc:	89d2                	mv	s3,s4
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    80204abe:	21c48513          	addi	a0,s1,540
    80204ac2:	ffffe097          	auipc	ra,0xffffe
    80204ac6:	be4080e7          	jalr	-1052(ra) # 802026a6 <wakeup>
  release(&pi->lock);
    80204aca:	8526                	mv	a0,s1
    80204acc:	ffffc097          	auipc	ra,0xffffc
    80204ad0:	c76080e7          	jalr	-906(ra) # 80200742 <release>
    80204ad4:	6b42                	ld	s6,16(sp)
  return i;
}
    80204ad6:	854e                	mv	a0,s3
    80204ad8:	60a6                	ld	ra,72(sp)
    80204ada:	6406                	ld	s0,64(sp)
    80204adc:	74e2                	ld	s1,56(sp)
    80204ade:	7942                	ld	s2,48(sp)
    80204ae0:	79a2                	ld	s3,40(sp)
    80204ae2:	7a02                	ld	s4,32(sp)
    80204ae4:	6ae2                	ld	s5,24(sp)
    80204ae6:	6161                	addi	sp,sp,80
    80204ae8:	8082                	ret

0000000080204aea <exec>:
  return 0;
}


int exec(char *path, char **argv)
{
    80204aea:	de010113          	addi	sp,sp,-544
    80204aee:	20113c23          	sd	ra,536(sp)
    80204af2:	20813823          	sd	s0,528(sp)
    80204af6:	20913423          	sd	s1,520(sp)
    80204afa:	21213023          	sd	s2,512(sp)
    80204afe:	1400                	addi	s0,sp,544
    80204b00:	892a                	mv	s2,a0
    80204b02:	dea43423          	sd	a0,-536(s0)
    80204b06:	deb43c23          	sd	a1,-520(s0)
  struct elfhdr elf;
  struct dirent *ep;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  pagetable_t kpagetable = 0, oldkpagetable;
  struct proc *p = myproc();
    80204b0a:	ffffd097          	auipc	ra,0xffffd
    80204b0e:	112080e7          	jalr	274(ra) # 80201c1c <myproc>
    80204b12:	84aa                	mv	s1,a0

  // Make a copy of p->kpt without old user space, 
  // but with the same kstack we are using now, which can't be changed
  if ((kpagetable = (pagetable_t)kalloc()) == NULL) {
    80204b14:	ffffc097          	auipc	ra,0xffffc
    80204b18:	a6e080e7          	jalr	-1426(ra) # 80200582 <kalloc>
    80204b1c:	3c050e63          	beqz	a0,80204ef8 <exec+0x40e>
    80204b20:	ffce                	sd	s3,504(sp)
    80204b22:	f3da                	sd	s6,480(sp)
    80204b24:	8b2a                	mv	s6,a0
    return -1;
  }
  memmove(kpagetable, p->kpagetable, PGSIZE);
    80204b26:	6605                	lui	a2,0x1
    80204b28:	6cac                	ld	a1,88(s1)
    80204b2a:	ffffc097          	auipc	ra,0xffffc
    80204b2e:	cbc080e7          	jalr	-836(ra) # 802007e6 <memmove>
  for (int i = 0; i < PX(2, MAXUVA); i++) {
    kpagetable[i] = 0;
    80204b32:	000b3023          	sd	zero,0(s6)
    80204b36:	000b3423          	sd	zero,8(s6)
  }

  if((ep = ename(path)) == NULL) {
    80204b3a:	854a                	mv	a0,s2
    80204b3c:	00003097          	auipc	ra,0x3
    80204b40:	48a080e7          	jalr	1162(ra) # 80207fc6 <ename>
    80204b44:	89aa                	mv	s3,a0
    80204b46:	3c050063          	beqz	a0,80204f06 <exec+0x41c>
    #ifdef DEBUG
    printf("[exec] %s not found\n", path);
    #endif
    goto bad;
  }
  elock(ep);
    80204b4a:	00003097          	auipc	ra,0x3
    80204b4e:	c56080e7          	jalr	-938(ra) # 802077a0 <elock>

  // Check ELF header
  if(eread(ep, 0, (uint64) &elf, 0, sizeof(elf)) != sizeof(elf))
    80204b52:	04000713          	li	a4,64
    80204b56:	4681                	li	a3,0
    80204b58:	e4840613          	addi	a2,s0,-440
    80204b5c:	4581                	li	a1,0
    80204b5e:	854e                	mv	a0,s3
    80204b60:	00002097          	auipc	ra,0x2
    80204b64:	306080e7          	jalr	774(ra) # 80206e66 <eread>
    80204b68:	04000793          	li	a5,64
    80204b6c:	00f51a63          	bne	a0,a5,80204b80 <exec+0x96>
    goto bad;
  if(elf.magic != ELF_MAGIC)
    80204b70:	e4842703          	lw	a4,-440(s0)
    80204b74:	464c47b7          	lui	a5,0x464c4
    80204b78:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39d3ba81>
    80204b7c:	00f70963          	beq	a4,a5,80204b8e <exec+0xa4>
  printf("[exec] reach bad\n");
  #endif
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(kpagetable)
    kvmfree(kpagetable, 0);
    80204b80:	4581                	li	a1,0
    80204b82:	855a                	mv	a0,s6
    80204b84:	ffffd097          	auipc	ra,0xffffd
    80204b88:	b42080e7          	jalr	-1214(ra) # 802016c6 <kvmfree>
  if(ep){
    80204b8c:	a60d                	j	80204eae <exec+0x3c4>
    80204b8e:	efde                	sd	s7,472(sp)
  if((pagetable = proc_pagetable(p)) == NULL)
    80204b90:	8526                	mv	a0,s1
    80204b92:	ffffd097          	auipc	ra,0xffffd
    80204b96:	16e080e7          	jalr	366(ra) # 80201d00 <proc_pagetable>
    80204b9a:	8baa                	mv	s7,a0
    80204b9c:	36050363          	beqz	a0,80204f02 <exec+0x418>
    80204ba0:	fbd2                	sd	s4,496(sp)
    80204ba2:	f7d6                	sd	s5,488(sp)
    80204ba4:	ebe2                	sd	s8,464(sp)
    80204ba6:	e7e6                	sd	s9,456(sp)
    80204ba8:	e3ea                	sd	s10,448(sp)
    80204baa:	ff6e                	sd	s11,440(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204bac:	e6842783          	lw	a5,-408(s0)
    80204bb0:	e8045703          	lhu	a4,-384(s0)
    80204bb4:	10070663          	beqz	a4,80204cc0 <exec+0x1d6>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204bb8:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204bba:	4d81                	li	s11,0
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204bbc:	e1040713          	addi	a4,s0,-496
    80204bc0:	dee43823          	sd	a4,-528(s0)
    if(ph.vaddr % PGSIZE != 0)
    80204bc4:	6d05                	lui	s10,0x1
    80204bc6:	fffd0713          	addi	a4,s10,-1 # fff <_entry-0x801ff001>
    80204bca:	dee43023          	sd	a4,-544(s0)
    if(sz - i < PGSIZE)
    80204bce:	6a85                	lui	s5,0x1
    80204bd0:	a885                	j	80204c40 <exec+0x156>
      panic("loadseg: address should exist");
    80204bd2:	00006517          	auipc	a0,0x6
    80204bd6:	05650513          	addi	a0,a0,86 # 8020ac28 <etext+0xc28>
    80204bda:	ffffb097          	auipc	ra,0xffffb
    80204bde:	56a080e7          	jalr	1386(ra) # 80200144 <panic>
    if(sz - i < PGSIZE)
    80204be2:	2481                	sext.w	s1,s1
    if(eread(ep, 0, (uint64)pa, offset+i, n) != n)
    80204be4:	8726                	mv	a4,s1
    80204be6:	012c86bb          	addw	a3,s9,s2
    80204bea:	4581                	li	a1,0
    80204bec:	854e                	mv	a0,s3
    80204bee:	00002097          	auipc	ra,0x2
    80204bf2:	278080e7          	jalr	632(ra) # 80206e66 <eread>
    80204bf6:	2501                	sext.w	a0,a0
    80204bf8:	28a49463          	bne	s1,a0,80204e80 <exec+0x396>
  for(i = 0; i < sz; i += PGSIZE){
    80204bfc:	012a893b          	addw	s2,s5,s2
    80204c00:	03497563          	bgeu	s2,s4,80204c2a <exec+0x140>
    pa = walkaddr(pagetable, va + i);
    80204c04:	02091593          	slli	a1,s2,0x20
    80204c08:	9181                	srli	a1,a1,0x20
    80204c0a:	95e2                	add	a1,a1,s8
    80204c0c:	855e                	mv	a0,s7
    80204c0e:	ffffc097          	auipc	ra,0xffffc
    80204c12:	fc0080e7          	jalr	-64(ra) # 80200bce <walkaddr>
    80204c16:	862a                	mv	a2,a0
    if(pa == NULL)
    80204c18:	dd4d                	beqz	a0,80204bd2 <exec+0xe8>
    if(sz - i < PGSIZE)
    80204c1a:	412a04bb          	subw	s1,s4,s2
    80204c1e:	0004879b          	sext.w	a5,s1
    80204c22:	fcfd70e3          	bgeu	s10,a5,80204be2 <exec+0xf8>
    80204c26:	84d6                	mv	s1,s5
    80204c28:	bf6d                	j	80204be2 <exec+0xf8>
    sz = sz1;
    80204c2a:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    80204c2e:	2d85                	addiw	s11,s11,1 # 1001 <_entry-0x801fefff>
    80204c30:	e0843783          	ld	a5,-504(s0)
    80204c34:	0387879b          	addiw	a5,a5,56
    80204c38:	e8045703          	lhu	a4,-384(s0)
    80204c3c:	08edd363          	bge	s11,a4,80204cc2 <exec+0x1d8>
    if(eread(ep, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80204c40:	2781                	sext.w	a5,a5
    80204c42:	e0f43423          	sd	a5,-504(s0)
    80204c46:	03800713          	li	a4,56
    80204c4a:	86be                	mv	a3,a5
    80204c4c:	df043603          	ld	a2,-528(s0)
    80204c50:	4581                	li	a1,0
    80204c52:	854e                	mv	a0,s3
    80204c54:	00002097          	auipc	ra,0x2
    80204c58:	212080e7          	jalr	530(ra) # 80206e66 <eread>
    80204c5c:	03800793          	li	a5,56
    80204c60:	20f51e63          	bne	a0,a5,80204e7c <exec+0x392>
    if(ph.type != ELF_PROG_LOAD)
    80204c64:	e1042783          	lw	a5,-496(s0)
    80204c68:	4705                	li	a4,1
    80204c6a:	fce792e3          	bne	a5,a4,80204c2e <exec+0x144>
    if(ph.memsz < ph.filesz)
    80204c6e:	e3843683          	ld	a3,-456(s0)
    80204c72:	e3043783          	ld	a5,-464(s0)
    80204c76:	26f6e463          	bltu	a3,a5,80204ede <exec+0x3f4>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80204c7a:	e2043783          	ld	a5,-480(s0)
    80204c7e:	96be                	add	a3,a3,a5
    80204c80:	26f6e263          	bltu	a3,a5,80204ee4 <exec+0x3fa>
    if((sz1 = uvmalloc(pagetable, kpagetable, sz, ph.vaddr + ph.memsz)) == 0)
    80204c84:	8626                	mv	a2,s1
    80204c86:	85da                	mv	a1,s6
    80204c88:	855e                	mv	a0,s7
    80204c8a:	ffffc097          	auipc	ra,0xffffc
    80204c8e:	3ca080e7          	jalr	970(ra) # 80201054 <uvmalloc>
    80204c92:	e0a43023          	sd	a0,-512(s0)
    80204c96:	24050a63          	beqz	a0,80204eea <exec+0x400>
    if(ph.vaddr % PGSIZE != 0)
    80204c9a:	e2043c03          	ld	s8,-480(s0)
    80204c9e:	de043783          	ld	a5,-544(s0)
    80204ca2:	00fc77b3          	and	a5,s8,a5
    80204ca6:	1c079d63          	bnez	a5,80204e80 <exec+0x396>
    if(loadseg(pagetable, ph.vaddr, ep, ph.off, ph.filesz) < 0)
    80204caa:	e1842c83          	lw	s9,-488(s0)
    80204cae:	e3042a03          	lw	s4,-464(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80204cb2:	000a0463          	beqz	s4,80204cba <exec+0x1d0>
    80204cb6:	4901                	li	s2,0
    80204cb8:	b7b1                	j	80204c04 <exec+0x11a>
    sz = sz1;
    80204cba:	e0043483          	ld	s1,-512(s0)
    80204cbe:	bf85                	j	80204c2e <exec+0x144>
  uint64 argc, sz = 0, sp, ustack[MAXARG+1], stackbase;
    80204cc0:	4481                	li	s1,0
  eunlock(ep);
    80204cc2:	854e                	mv	a0,s3
    80204cc4:	00003097          	auipc	ra,0x3
    80204cc8:	b12080e7          	jalr	-1262(ra) # 802077d6 <eunlock>
  eput(ep);
    80204ccc:	854e                	mv	a0,s3
    80204cce:	00003097          	auipc	ra,0x3
    80204cd2:	b56080e7          	jalr	-1194(ra) # 80207824 <eput>
  p = myproc();
    80204cd6:	ffffd097          	auipc	ra,0xffffd
    80204cda:	f46080e7          	jalr	-186(ra) # 80201c1c <myproc>
    80204cde:	8aaa                	mv	s5,a0
  uint64 oldsz = p->sz;
    80204ce0:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80204ce4:	6985                	lui	s3,0x1
    80204ce6:	19fd                	addi	s3,s3,-1 # fff <_entry-0x801ff001>
    80204ce8:	99a6                	add	s3,s3,s1
    80204cea:	77fd                	lui	a5,0xfffff
    80204cec:	00f9f9b3          	and	s3,s3,a5
  if((sz1 = uvmalloc(pagetable, kpagetable, sz, sz + 2*PGSIZE)) == 0)
    80204cf0:	6689                	lui	a3,0x2
    80204cf2:	96ce                	add	a3,a3,s3
    80204cf4:	864e                	mv	a2,s3
    80204cf6:	85da                	mv	a1,s6
    80204cf8:	855e                	mv	a0,s7
    80204cfa:	ffffc097          	auipc	ra,0xffffc
    80204cfe:	35a080e7          	jalr	858(ra) # 80201054 <uvmalloc>
    80204d02:	892a                	mv	s2,a0
    80204d04:	e0a43023          	sd	a0,-512(s0)
    80204d08:	e509                	bnez	a0,80204d12 <exec+0x228>
  if(pagetable)
    80204d0a:	e1343023          	sd	s3,-512(s0)
    80204d0e:	4981                	li	s3,0
    80204d10:	aa85                	j	80204e80 <exec+0x396>
  uvmclear(pagetable, sz-2*PGSIZE);
    80204d12:	75f9                	lui	a1,0xffffe
    80204d14:	95aa                	add	a1,a1,a0
    80204d16:	855e                	mv	a0,s7
    80204d18:	ffffc097          	auipc	ra,0xffffc
    80204d1c:	5f8080e7          	jalr	1528(ra) # 80201310 <uvmclear>
  stackbase = sp - PGSIZE;
    80204d20:	7c7d                	lui	s8,0xfffff
    80204d22:	9c4a                	add	s8,s8,s2
  for(argc = 0; argv[argc]; argc++) {
    80204d24:	df843783          	ld	a5,-520(s0)
    80204d28:	6388                	ld	a0,0(a5)
    80204d2a:	c52d                	beqz	a0,80204d94 <exec+0x2aa>
    80204d2c:	e8840993          	addi	s3,s0,-376
    80204d30:	f8840c93          	addi	s9,s0,-120
    80204d34:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80204d36:	ffffc097          	auipc	ra,0xffffc
    80204d3a:	bd0080e7          	jalr	-1072(ra) # 80200906 <strlen>
    80204d3e:	0015079b          	addiw	a5,a0,1
    80204d42:	40f907b3          	sub	a5,s2,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80204d46:	ff07f913          	andi	s2,a5,-16
    if(sp < stackbase)
    80204d4a:	1b896363          	bltu	s2,s8,80204ef0 <exec+0x406>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80204d4e:	df843d83          	ld	s11,-520(s0)
    80204d52:	000dba03          	ld	s4,0(s11)
    80204d56:	8552                	mv	a0,s4
    80204d58:	ffffc097          	auipc	ra,0xffffc
    80204d5c:	bae080e7          	jalr	-1106(ra) # 80200906 <strlen>
    80204d60:	0015069b          	addiw	a3,a0,1
    80204d64:	8652                	mv	a2,s4
    80204d66:	85ca                	mv	a1,s2
    80204d68:	855e                	mv	a0,s7
    80204d6a:	ffffc097          	auipc	ra,0xffffc
    80204d6e:	5d8080e7          	jalr	1496(ra) # 80201342 <copyout>
    80204d72:	18054163          	bltz	a0,80204ef4 <exec+0x40a>
    ustack[argc] = sp;
    80204d76:	0129b023          	sd	s2,0(s3)
  for(argc = 0; argv[argc]; argc++) {
    80204d7a:	0485                	addi	s1,s1,1
    80204d7c:	008d8793          	addi	a5,s11,8
    80204d80:	def43c23          	sd	a5,-520(s0)
    80204d84:	008db503          	ld	a0,8(s11)
    80204d88:	c909                	beqz	a0,80204d9a <exec+0x2b0>
    if(argc >= MAXARG)
    80204d8a:	09a1                	addi	s3,s3,8
    80204d8c:	fb9995e3          	bne	s3,s9,80204d36 <exec+0x24c>
  ep = 0;
    80204d90:	4981                	li	s3,0
    80204d92:	a0fd                	j	80204e80 <exec+0x396>
  sp = sz;
    80204d94:	e0043903          	ld	s2,-512(s0)
  for(argc = 0; argv[argc]; argc++) {
    80204d98:	4481                	li	s1,0
  ustack[argc] = 0;
    80204d9a:	00349793          	slli	a5,s1,0x3
    80204d9e:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <ebss_clear+0xffffffff7fdc8f90>
    80204da2:	97a2                	add	a5,a5,s0
    80204da4:	ee07bc23          	sd	zero,-264(a5)
  sp -= (argc+1) * sizeof(uint64);
    80204da8:	00148693          	addi	a3,s1,1
    80204dac:	068e                	slli	a3,a3,0x3
    80204dae:	40d90933          	sub	s2,s2,a3
  sp -= sp % 16;
    80204db2:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80204db6:	e0043983          	ld	s3,-512(s0)
  if(sp < stackbase)
    80204dba:	f58968e3          	bltu	s2,s8,80204d0a <exec+0x220>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80204dbe:	e8840613          	addi	a2,s0,-376
    80204dc2:	85ca                	mv	a1,s2
    80204dc4:	855e                	mv	a0,s7
    80204dc6:	ffffc097          	auipc	ra,0xffffc
    80204dca:	57c080e7          	jalr	1404(ra) # 80201342 <copyout>
    80204dce:	12054763          	bltz	a0,80204efc <exec+0x412>
  p->trapframe->a1 = sp;
    80204dd2:	060ab783          	ld	a5,96(s5) # 1060 <_entry-0x801fefa0>
    80204dd6:	0727bc23          	sd	s2,120(a5)
  for(last=s=path; *s; s++)
    80204dda:	de843783          	ld	a5,-536(s0)
    80204dde:	0007c703          	lbu	a4,0(a5)
    80204de2:	cf11                	beqz	a4,80204dfe <exec+0x314>
    80204de4:	0785                	addi	a5,a5,1
    if(*s == '/')
    80204de6:	02f00693          	li	a3,47
    80204dea:	a039                	j	80204df8 <exec+0x30e>
      last = s+1;
    80204dec:	def43423          	sd	a5,-536(s0)
  for(last=s=path; *s; s++)
    80204df0:	0785                	addi	a5,a5,1
    80204df2:	fff7c703          	lbu	a4,-1(a5)
    80204df6:	c701                	beqz	a4,80204dfe <exec+0x314>
    if(*s == '/')
    80204df8:	fed71ce3          	bne	a4,a3,80204df0 <exec+0x306>
    80204dfc:	bfc5                	j	80204dec <exec+0x302>
  safestrcpy(p->name, last, sizeof(p->name));
    80204dfe:	4641                	li	a2,16
    80204e00:	de843583          	ld	a1,-536(s0)
    80204e04:	160a8513          	addi	a0,s5,352
    80204e08:	ffffc097          	auipc	ra,0xffffc
    80204e0c:	acc080e7          	jalr	-1332(ra) # 802008d4 <safestrcpy>
  oldpagetable = p->pagetable;
    80204e10:	050ab503          	ld	a0,80(s5)
  oldkpagetable = p->kpagetable;
    80204e14:	058ab983          	ld	s3,88(s5)
  p->pagetable = pagetable;
    80204e18:	057ab823          	sd	s7,80(s5)
  p->kpagetable = kpagetable;
    80204e1c:	056abc23          	sd	s6,88(s5)
  p->sz = sz;
    80204e20:	e0043783          	ld	a5,-512(s0)
    80204e24:	04fab423          	sd	a5,72(s5)
  p->trapframe->epc = elf.entry;  // initial program counter = main
    80204e28:	060ab783          	ld	a5,96(s5)
    80204e2c:	e6043703          	ld	a4,-416(s0)
    80204e30:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80204e32:	060ab783          	ld	a5,96(s5)
    80204e36:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80204e3a:	85ea                	mv	a1,s10
    80204e3c:	ffffd097          	auipc	ra,0xffffd
    80204e40:	f60080e7          	jalr	-160(ra) # 80201d9c <proc_freepagetable>
  w_satp(MAKE_SATP(p->kpagetable));
    80204e44:	058ab783          	ld	a5,88(s5)
    80204e48:	83b1                	srli	a5,a5,0xc
    80204e4a:	577d                	li	a4,-1
    80204e4c:	177e                	slli	a4,a4,0x3f
    80204e4e:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80204e50:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma");
    80204e54:	12000073          	sfence.vma
  kvmfree(oldkpagetable, 0);
    80204e58:	4581                	li	a1,0
    80204e5a:	854e                	mv	a0,s3
    80204e5c:	ffffd097          	auipc	ra,0xffffd
    80204e60:	86a080e7          	jalr	-1942(ra) # 802016c6 <kvmfree>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80204e64:	0004851b          	sext.w	a0,s1
    80204e68:	79fe                	ld	s3,504(sp)
    80204e6a:	7a5e                	ld	s4,496(sp)
    80204e6c:	7abe                	ld	s5,488(sp)
    80204e6e:	7b1e                	ld	s6,480(sp)
    80204e70:	6bfe                	ld	s7,472(sp)
    80204e72:	6c5e                	ld	s8,464(sp)
    80204e74:	6cbe                	ld	s9,456(sp)
    80204e76:	6d1e                	ld	s10,448(sp)
    80204e78:	7dfa                	ld	s11,440(sp)
    80204e7a:	a0b9                	j	80204ec8 <exec+0x3de>
    80204e7c:	e0943023          	sd	s1,-512(s0)
    proc_freepagetable(pagetable, sz);
    80204e80:	e0043583          	ld	a1,-512(s0)
    80204e84:	855e                	mv	a0,s7
    80204e86:	ffffd097          	auipc	ra,0xffffd
    80204e8a:	f16080e7          	jalr	-234(ra) # 80201d9c <proc_freepagetable>
    kvmfree(kpagetable, 0);
    80204e8e:	4581                	li	a1,0
    80204e90:	855a                	mv	a0,s6
    80204e92:	ffffd097          	auipc	ra,0xffffd
    80204e96:	834080e7          	jalr	-1996(ra) # 802016c6 <kvmfree>
    eunlock(ep);
    eput(ep);
  }
  return -1;
    80204e9a:	557d                	li	a0,-1
  if(ep){
    80204e9c:	06098f63          	beqz	s3,80204f1a <exec+0x430>
    80204ea0:	7a5e                	ld	s4,496(sp)
    80204ea2:	7abe                	ld	s5,488(sp)
    80204ea4:	6bfe                	ld	s7,472(sp)
    80204ea6:	6c5e                	ld	s8,464(sp)
    80204ea8:	6cbe                	ld	s9,456(sp)
    80204eaa:	6d1e                	ld	s10,448(sp)
    80204eac:	7dfa                	ld	s11,440(sp)
    eunlock(ep);
    80204eae:	854e                	mv	a0,s3
    80204eb0:	00003097          	auipc	ra,0x3
    80204eb4:	926080e7          	jalr	-1754(ra) # 802077d6 <eunlock>
    eput(ep);
    80204eb8:	854e                	mv	a0,s3
    80204eba:	00003097          	auipc	ra,0x3
    80204ebe:	96a080e7          	jalr	-1686(ra) # 80207824 <eput>
  return -1;
    80204ec2:	557d                	li	a0,-1
    80204ec4:	79fe                	ld	s3,504(sp)
    80204ec6:	7b1e                	ld	s6,480(sp)
}
    80204ec8:	21813083          	ld	ra,536(sp)
    80204ecc:	21013403          	ld	s0,528(sp)
    80204ed0:	20813483          	ld	s1,520(sp)
    80204ed4:	20013903          	ld	s2,512(sp)
    80204ed8:	22010113          	addi	sp,sp,544
    80204edc:	8082                	ret
    80204ede:	e0943023          	sd	s1,-512(s0)
    80204ee2:	bf79                	j	80204e80 <exec+0x396>
    80204ee4:	e0943023          	sd	s1,-512(s0)
    80204ee8:	bf61                	j	80204e80 <exec+0x396>
    80204eea:	e0943023          	sd	s1,-512(s0)
    80204eee:	bf49                	j	80204e80 <exec+0x396>
  ep = 0;
    80204ef0:	4981                	li	s3,0
    80204ef2:	b779                	j	80204e80 <exec+0x396>
    80204ef4:	4981                	li	s3,0
  if(pagetable)
    80204ef6:	b769                	j	80204e80 <exec+0x396>
    return -1;
    80204ef8:	557d                	li	a0,-1
    80204efa:	b7f9                	j	80204ec8 <exec+0x3de>
  sz = sz1;
    80204efc:	e0043983          	ld	s3,-512(s0)
    80204f00:	b529                	j	80204d0a <exec+0x220>
    80204f02:	6bfe                	ld	s7,472(sp)
    80204f04:	b9b5                	j	80204b80 <exec+0x96>
    kvmfree(kpagetable, 0);
    80204f06:	4581                	li	a1,0
    80204f08:	855a                	mv	a0,s6
    80204f0a:	ffffc097          	auipc	ra,0xffffc
    80204f0e:	7bc080e7          	jalr	1980(ra) # 802016c6 <kvmfree>
  return -1;
    80204f12:	557d                	li	a0,-1
    80204f14:	79fe                	ld	s3,504(sp)
    80204f16:	7b1e                	ld	s6,480(sp)
    80204f18:	bf45                	j	80204ec8 <exec+0x3de>
    80204f1a:	79fe                	ld	s3,504(sp)
    80204f1c:	7a5e                	ld	s4,496(sp)
    80204f1e:	7abe                	ld	s5,488(sp)
    80204f20:	7b1e                	ld	s6,480(sp)
    80204f22:	6bfe                	ld	s7,472(sp)
    80204f24:	6c5e                	ld	s8,464(sp)
    80204f26:	6cbe                	ld	s9,456(sp)
    80204f28:	6d1e                	ld	s10,448(sp)
    80204f2a:	7dfa                	ld	s11,440(sp)
    80204f2c:	bf71                	j	80204ec8 <exec+0x3de>

0000000080204f2e <argfd>:
#define LINUX_O_CREAT 64
// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80204f2e:	7179                	addi	sp,sp,-48
    80204f30:	f406                	sd	ra,40(sp)
    80204f32:	f022                	sd	s0,32(sp)
    80204f34:	ec26                	sd	s1,24(sp)
    80204f36:	e84a                	sd	s2,16(sp)
    80204f38:	1800                	addi	s0,sp,48
    80204f3a:	892e                	mv	s2,a1
    80204f3c:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  if(argint(n, &fd) < 0)
    80204f3e:	fdc40593          	addi	a1,s0,-36
    80204f42:	ffffe097          	auipc	ra,0xffffe
    80204f46:	3fa080e7          	jalr	1018(ra) # 8020333c <argint>
    80204f4a:	04054063          	bltz	a0,80204f8a <argfd+0x5c>
    return -1;
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == NULL)
    80204f4e:	fdc42703          	lw	a4,-36(s0)
    80204f52:	47bd                	li	a5,15
    80204f54:	02e7ed63          	bltu	a5,a4,80204f8e <argfd+0x60>
    80204f58:	ffffd097          	auipc	ra,0xffffd
    80204f5c:	cc4080e7          	jalr	-828(ra) # 80201c1c <myproc>
    80204f60:	fdc42703          	lw	a4,-36(s0)
    80204f64:	01a70793          	addi	a5,a4,26
    80204f68:	078e                	slli	a5,a5,0x3
    80204f6a:	953e                	add	a0,a0,a5
    80204f6c:	651c                	ld	a5,8(a0)
    80204f6e:	c395                	beqz	a5,80204f92 <argfd+0x64>
    return -1;
  if(pfd)
    80204f70:	00090463          	beqz	s2,80204f78 <argfd+0x4a>
    *pfd = fd;
    80204f74:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80204f78:	4501                	li	a0,0
  if(pf)
    80204f7a:	c091                	beqz	s1,80204f7e <argfd+0x50>
    *pf = f;
    80204f7c:	e09c                	sd	a5,0(s1)
}
    80204f7e:	70a2                	ld	ra,40(sp)
    80204f80:	7402                	ld	s0,32(sp)
    80204f82:	64e2                	ld	s1,24(sp)
    80204f84:	6942                	ld	s2,16(sp)
    80204f86:	6145                	addi	sp,sp,48
    80204f88:	8082                	ret
    return -1;
    80204f8a:	557d                	li	a0,-1
    80204f8c:	bfcd                	j	80204f7e <argfd+0x50>
    return -1;
    80204f8e:	557d                	li	a0,-1
    80204f90:	b7fd                	j	80204f7e <argfd+0x50>
    80204f92:	557d                	li	a0,-1
    80204f94:	b7ed                	j	80204f7e <argfd+0x50>

0000000080204f96 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80204f96:	1101                	addi	sp,sp,-32
    80204f98:	ec06                	sd	ra,24(sp)
    80204f9a:	e822                	sd	s0,16(sp)
    80204f9c:	e426                	sd	s1,8(sp)
    80204f9e:	1000                	addi	s0,sp,32
    80204fa0:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80204fa2:	ffffd097          	auipc	ra,0xffffd
    80204fa6:	c7a080e7          	jalr	-902(ra) # 80201c1c <myproc>
    80204faa:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80204fac:	0d850793          	addi	a5,a0,216
    80204fb0:	4501                	li	a0,0
    80204fb2:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    80204fb4:	6398                	ld	a4,0(a5)
    80204fb6:	cb19                	beqz	a4,80204fcc <fdalloc+0x36>
  for(fd = 0; fd < NOFILE; fd++){
    80204fb8:	2505                	addiw	a0,a0,1
    80204fba:	07a1                	addi	a5,a5,8
    80204fbc:	fed51ce3          	bne	a0,a3,80204fb4 <fdalloc+0x1e>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80204fc0:	557d                	li	a0,-1
}
    80204fc2:	60e2                	ld	ra,24(sp)
    80204fc4:	6442                	ld	s0,16(sp)
    80204fc6:	64a2                	ld	s1,8(sp)
    80204fc8:	6105                	addi	sp,sp,32
    80204fca:	8082                	ret
      p->ofile[fd] = f;
    80204fcc:	01a50793          	addi	a5,a0,26
    80204fd0:	078e                	slli	a5,a5,0x3
    80204fd2:	963e                	add	a2,a2,a5
    80204fd4:	e604                	sd	s1,8(a2)
      return fd;
    80204fd6:	b7f5                	j	80204fc2 <fdalloc+0x2c>

0000000080204fd8 <isdirempty>:
}

// Is the directory dp empty except for "." and ".." ?
static int
isdirempty(struct dirent *dp)
{
    80204fd8:	7109                	addi	sp,sp,-384
    80204fda:	fe86                	sd	ra,376(sp)
    80204fdc:	faa2                	sd	s0,368(sp)
    80204fde:	0300                	addi	s0,sp,384
  struct dirent ep;
  int count;
  int ret;
  ep.valid = 0;
    80204fe0:	f8041f23          	sh	zero,-98(s0)
  ret = enext(dp, &ep, 2 * 32, &count);   // skip the "." and ".."
    80204fe4:	e8440693          	addi	a3,s0,-380
    80204fe8:	04000613          	li	a2,64
    80204fec:	e8840593          	addi	a1,s0,-376
    80204ff0:	00003097          	auipc	ra,0x3
    80204ff4:	99e080e7          	jalr	-1634(ra) # 8020798e <enext>
  return ret == -1;
    80204ff8:	0505                	addi	a0,a0,1
}
    80204ffa:	00153513          	seqz	a0,a0
    80204ffe:	70f6                	ld	ra,376(sp)
    80205000:	7456                	ld	s0,368(sp)
    80205002:	6119                	addi	sp,sp,384
    80205004:	8082                	ret

0000000080205006 <get_abspath>:
    sbi_shutdown();
    return 0;
}

// 递归获取一个 dirent 的绝对路径
static int get_abspath(struct dirent *de, char *buf, int size) {
    80205006:	7179                	addi	sp,sp,-48
    80205008:	f406                	sd	ra,40(sp)
    8020500a:	f022                	sd	s0,32(sp)
    8020500c:	ec26                	sd	s1,24(sp)
    8020500e:	e84a                	sd	s2,16(sp)
    80205010:	1800                	addi	s0,sp,48
    80205012:	84ae                	mv	s1,a1
    80205014:	8932                	mv	s2,a2
    if (de == 0 || de->parent == 0) {
    80205016:	cd29                	beqz	a0,80205070 <get_abspath+0x6a>
    80205018:	e44e                	sd	s3,8(sp)
    8020501a:	89aa                	mv	s3,a0
    8020501c:	12053503          	ld	a0,288(a0)
    80205020:	c539                	beqz	a0,8020506e <get_abspath+0x68>
        if (size < 2) return -1;
        strncpy(buf, "/", size);
        return 0;
    }
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    80205022:	00000097          	auipc	ra,0x0
    80205026:	fe4080e7          	jalr	-28(ra) # 80205006 <get_abspath>
    8020502a:	06054963          	bltz	a0,8020509c <get_abspath+0x96>
    int len = strlen(buf);
    8020502e:	8526                	mv	a0,s1
    80205030:	ffffc097          	auipc	ra,0xffffc
    80205034:	8d6080e7          	jalr	-1834(ra) # 80200906 <strlen>
    80205038:	87aa                	mv	a5,a0
    if (len > 1) {           // 非根目录需要加 '/'
    8020503a:	4705                	li	a4,1
    8020503c:	00a75e63          	bge	a4,a0,80205058 <get_abspath+0x52>
        if (len + 1 >= size) return -1;
    80205040:	2505                	addiw	a0,a0,1
    80205042:	07255063          	bge	a0,s2,802050a2 <get_abspath+0x9c>
        buf[len++] = '/';
    80205046:	97a6                	add	a5,a5,s1
    80205048:	02f00713          	li	a4,47
    8020504c:	00e78023          	sb	a4,0(a5)
        buf[len] = '\0';
    80205050:	00a487b3          	add	a5,s1,a0
    80205054:	00078023          	sb	zero,0(a5)
    }
    safestrcpy(buf + len, de->filename, size - len);
    80205058:	40a9063b          	subw	a2,s2,a0
    8020505c:	85ce                	mv	a1,s3
    8020505e:	9526                	add	a0,a0,s1
    80205060:	ffffc097          	auipc	ra,0xffffc
    80205064:	874080e7          	jalr	-1932(ra) # 802008d4 <safestrcpy>
    return 0;
    80205068:	4501                	li	a0,0
    8020506a:	69a2                	ld	s3,8(sp)
    8020506c:	a005                	j	8020508c <get_abspath+0x86>
    8020506e:	69a2                	ld	s3,8(sp)
        if (size < 2) return -1;
    80205070:	4785                	li	a5,1
    80205072:	0327d363          	bge	a5,s2,80205098 <get_abspath+0x92>
        strncpy(buf, "/", size);
    80205076:	864a                	mv	a2,s2
    80205078:	00005597          	auipc	a1,0x5
    8020507c:	5b058593          	addi	a1,a1,1456 # 8020a628 <etext+0x628>
    80205080:	8526                	mv	a0,s1
    80205082:	ffffc097          	auipc	ra,0xffffc
    80205086:	816080e7          	jalr	-2026(ra) # 80200898 <strncpy>
        return 0;
    8020508a:	4501                	li	a0,0
}
    8020508c:	70a2                	ld	ra,40(sp)
    8020508e:	7402                	ld	s0,32(sp)
    80205090:	64e2                	ld	s1,24(sp)
    80205092:	6942                	ld	s2,16(sp)
    80205094:	6145                	addi	sp,sp,48
    80205096:	8082                	ret
        if (size < 2) return -1;
    80205098:	557d                	li	a0,-1
    8020509a:	bfcd                	j	8020508c <get_abspath+0x86>
    if (get_abspath(de->parent, buf, size) < 0) return -1;
    8020509c:	557d                	li	a0,-1
    8020509e:	69a2                	ld	s3,8(sp)
    802050a0:	b7f5                	j	8020508c <get_abspath+0x86>
        if (len + 1 >= size) return -1;
    802050a2:	557d                	li	a0,-1
    802050a4:	69a2                	ld	s3,8(sp)
    802050a6:	b7dd                	j	8020508c <get_abspath+0x86>

00000000802050a8 <sys_dup>:
{
    802050a8:	7179                	addi	sp,sp,-48
    802050aa:	f406                	sd	ra,40(sp)
    802050ac:	f022                	sd	s0,32(sp)
    802050ae:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    802050b0:	fd840613          	addi	a2,s0,-40
    802050b4:	4581                	li	a1,0
    802050b6:	4501                	li	a0,0
    802050b8:	00000097          	auipc	ra,0x0
    802050bc:	e76080e7          	jalr	-394(ra) # 80204f2e <argfd>
    return -1;
    802050c0:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    802050c2:	02054763          	bltz	a0,802050f0 <sys_dup+0x48>
    802050c6:	ec26                	sd	s1,24(sp)
    802050c8:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    802050ca:	fd843903          	ld	s2,-40(s0)
    802050ce:	854a                	mv	a0,s2
    802050d0:	00000097          	auipc	ra,0x0
    802050d4:	ec6080e7          	jalr	-314(ra) # 80204f96 <fdalloc>
    802050d8:	84aa                	mv	s1,a0
    return -1;
    802050da:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    802050dc:	00054f63          	bltz	a0,802050fa <sys_dup+0x52>
  filedup(f);
    802050e0:	854a                	mv	a0,s2
    802050e2:	fffff097          	auipc	ra,0xfffff
    802050e6:	2b0080e7          	jalr	688(ra) # 80204392 <filedup>
  return fd;
    802050ea:	87a6                	mv	a5,s1
    802050ec:	64e2                	ld	s1,24(sp)
    802050ee:	6942                	ld	s2,16(sp)
}
    802050f0:	853e                	mv	a0,a5
    802050f2:	70a2                	ld	ra,40(sp)
    802050f4:	7402                	ld	s0,32(sp)
    802050f6:	6145                	addi	sp,sp,48
    802050f8:	8082                	ret
    802050fa:	64e2                	ld	s1,24(sp)
    802050fc:	6942                	ld	s2,16(sp)
    802050fe:	bfcd                	j	802050f0 <sys_dup+0x48>

0000000080205100 <sys_dup3>:
{
    80205100:	7179                	addi	sp,sp,-48
    80205102:	f406                	sd	ra,40(sp)
    80205104:	f022                	sd	s0,32(sp)
    80205106:	ec26                	sd	s1,24(sp)
    80205108:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    8020510a:	ffffd097          	auipc	ra,0xffffd
    8020510e:	b12080e7          	jalr	-1262(ra) # 80201c1c <myproc>
    80205112:	84aa                	mv	s1,a0
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205114:	fd040613          	addi	a2,s0,-48
    80205118:	fdc40593          	addi	a1,s0,-36
    8020511c:	4501                	li	a0,0
    8020511e:	00000097          	auipc	ra,0x0
    80205122:	e10080e7          	jalr	-496(ra) # 80204f2e <argfd>
    return -1;
    80205126:	577d                	li	a4,-1
  if(argfd(0, &oldfd, &f) < 0 || argint(1, &newfd) < 0)
    80205128:	06054063          	bltz	a0,80205188 <sys_dup3+0x88>
    8020512c:	fd840593          	addi	a1,s0,-40
    80205130:	4505                	li	a0,1
    80205132:	ffffe097          	auipc	ra,0xffffe
    80205136:	20a080e7          	jalr	522(ra) # 8020333c <argint>
    8020513a:	04054d63          	bltz	a0,80205194 <sys_dup3+0x94>
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    8020513e:	fd842783          	lw	a5,-40(s0)
    80205142:	0007861b          	sext.w	a2,a5
    80205146:	46bd                	li	a3,15
    return -1;
    80205148:	577d                	li	a4,-1
  if(newfd < 0 || newfd >= NOFILE || oldfd == newfd)
    8020514a:	02c6ef63          	bltu	a3,a2,80205188 <sys_dup3+0x88>
    8020514e:	fdc42703          	lw	a4,-36(s0)
    80205152:	04f70363          	beq	a4,a5,80205198 <sys_dup3+0x98>
  if(p->ofile[newfd]) {
    80205156:	078e                	slli	a5,a5,0x3
    80205158:	97a6                	add	a5,a5,s1
    8020515a:	6fe8                	ld	a0,216(a5)
    8020515c:	c519                	beqz	a0,8020516a <sys_dup3+0x6a>
    p->ofile[newfd] = 0;
    8020515e:	0c07bc23          	sd	zero,216(a5)
    fileclose(old);
    80205162:	fffff097          	auipc	ra,0xfffff
    80205166:	282080e7          	jalr	642(ra) # 802043e4 <fileclose>
  p->ofile[newfd] = f;
    8020516a:	fd043503          	ld	a0,-48(s0)
    8020516e:	fd842703          	lw	a4,-40(s0)
    80205172:	0769                	addi	a4,a4,26
    80205174:	070e                	slli	a4,a4,0x3
    80205176:	00e487b3          	add	a5,s1,a4
    8020517a:	e788                	sd	a0,8(a5)
  filedup(f);
    8020517c:	fffff097          	auipc	ra,0xfffff
    80205180:	216080e7          	jalr	534(ra) # 80204392 <filedup>
  return newfd;
    80205184:	fd842703          	lw	a4,-40(s0)
}
    80205188:	853a                	mv	a0,a4
    8020518a:	70a2                	ld	ra,40(sp)
    8020518c:	7402                	ld	s0,32(sp)
    8020518e:	64e2                	ld	s1,24(sp)
    80205190:	6145                	addi	sp,sp,48
    80205192:	8082                	ret
    return -1;
    80205194:	577d                	li	a4,-1
    80205196:	bfcd                	j	80205188 <sys_dup3+0x88>
    return -1;
    80205198:	577d                	li	a4,-1
    8020519a:	b7fd                	j	80205188 <sys_dup3+0x88>

000000008020519c <sys_read>:
{
    8020519c:	7179                	addi	sp,sp,-48
    8020519e:	f406                	sd	ra,40(sp)
    802051a0:	f022                	sd	s0,32(sp)
    802051a2:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051a4:	fe840613          	addi	a2,s0,-24
    802051a8:	4581                	li	a1,0
    802051aa:	4501                	li	a0,0
    802051ac:	00000097          	auipc	ra,0x0
    802051b0:	d82080e7          	jalr	-638(ra) # 80204f2e <argfd>
    return -1;
    802051b4:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051b6:	04054163          	bltz	a0,802051f8 <sys_read+0x5c>
    802051ba:	fe440593          	addi	a1,s0,-28
    802051be:	4509                	li	a0,2
    802051c0:	ffffe097          	auipc	ra,0xffffe
    802051c4:	17c080e7          	jalr	380(ra) # 8020333c <argint>
    return -1;
    802051c8:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051ca:	02054763          	bltz	a0,802051f8 <sys_read+0x5c>
    802051ce:	fd840593          	addi	a1,s0,-40
    802051d2:	4505                	li	a0,1
    802051d4:	ffffe097          	auipc	ra,0xffffe
    802051d8:	1ca080e7          	jalr	458(ra) # 8020339e <argaddr>
    return -1;
    802051dc:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    802051de:	00054d63          	bltz	a0,802051f8 <sys_read+0x5c>
  return fileread(f, p, n);
    802051e2:	fe442603          	lw	a2,-28(s0)
    802051e6:	fd843583          	ld	a1,-40(s0)
    802051ea:	fe843503          	ld	a0,-24(s0)
    802051ee:	fffff097          	auipc	ra,0xfffff
    802051f2:	32a080e7          	jalr	810(ra) # 80204518 <fileread>
    802051f6:	87aa                	mv	a5,a0
}
    802051f8:	853e                	mv	a0,a5
    802051fa:	70a2                	ld	ra,40(sp)
    802051fc:	7402                	ld	s0,32(sp)
    802051fe:	6145                	addi	sp,sp,48
    80205200:	8082                	ret

0000000080205202 <sys_write>:
{
    80205202:	7179                	addi	sp,sp,-48
    80205204:	f406                	sd	ra,40(sp)
    80205206:	f022                	sd	s0,32(sp)
    80205208:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020520a:	fe840613          	addi	a2,s0,-24
    8020520e:	4581                	li	a1,0
    80205210:	4501                	li	a0,0
    80205212:	00000097          	auipc	ra,0x0
    80205216:	d1c080e7          	jalr	-740(ra) # 80204f2e <argfd>
    return -1;
    8020521a:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    8020521c:	04054163          	bltz	a0,8020525e <sys_write+0x5c>
    80205220:	fe440593          	addi	a1,s0,-28
    80205224:	4509                	li	a0,2
    80205226:	ffffe097          	auipc	ra,0xffffe
    8020522a:	116080e7          	jalr	278(ra) # 8020333c <argint>
    return -1;
    8020522e:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205230:	02054763          	bltz	a0,8020525e <sys_write+0x5c>
    80205234:	fd840593          	addi	a1,s0,-40
    80205238:	4505                	li	a0,1
    8020523a:	ffffe097          	auipc	ra,0xffffe
    8020523e:	164080e7          	jalr	356(ra) # 8020339e <argaddr>
    return -1;
    80205242:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argaddr(1, &p) < 0)
    80205244:	00054d63          	bltz	a0,8020525e <sys_write+0x5c>
  return filewrite(f, p, n);
    80205248:	fe442603          	lw	a2,-28(s0)
    8020524c:	fd843583          	ld	a1,-40(s0)
    80205250:	fe843503          	ld	a0,-24(s0)
    80205254:	fffff097          	auipc	ra,0xfffff
    80205258:	396080e7          	jalr	918(ra) # 802045ea <filewrite>
    8020525c:	87aa                	mv	a5,a0
}
    8020525e:	853e                	mv	a0,a5
    80205260:	70a2                	ld	ra,40(sp)
    80205262:	7402                	ld	s0,32(sp)
    80205264:	6145                	addi	sp,sp,48
    80205266:	8082                	ret

0000000080205268 <sys_close>:
{
    80205268:	1101                	addi	sp,sp,-32
    8020526a:	ec06                	sd	ra,24(sp)
    8020526c:	e822                	sd	s0,16(sp)
    8020526e:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80205270:	fe040613          	addi	a2,s0,-32
    80205274:	fec40593          	addi	a1,s0,-20
    80205278:	4501                	li	a0,0
    8020527a:	00000097          	auipc	ra,0x0
    8020527e:	cb4080e7          	jalr	-844(ra) # 80204f2e <argfd>
    return -1;
    80205282:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80205284:	02054463          	bltz	a0,802052ac <sys_close+0x44>
  myproc()->ofile[fd] = 0;
    80205288:	ffffd097          	auipc	ra,0xffffd
    8020528c:	994080e7          	jalr	-1644(ra) # 80201c1c <myproc>
    80205290:	fec42783          	lw	a5,-20(s0)
    80205294:	07e9                	addi	a5,a5,26
    80205296:	078e                	slli	a5,a5,0x3
    80205298:	953e                	add	a0,a0,a5
    8020529a:	00053423          	sd	zero,8(a0)
  fileclose(f);
    8020529e:	fe043503          	ld	a0,-32(s0)
    802052a2:	fffff097          	auipc	ra,0xfffff
    802052a6:	142080e7          	jalr	322(ra) # 802043e4 <fileclose>
  return 0;
    802052aa:	4781                	li	a5,0
}
    802052ac:	853e                	mv	a0,a5
    802052ae:	60e2                	ld	ra,24(sp)
    802052b0:	6442                	ld	s0,16(sp)
    802052b2:	6105                	addi	sp,sp,32
    802052b4:	8082                	ret

00000000802052b6 <sys_fstat>:
{
    802052b6:	1101                	addi	sp,sp,-32
    802052b8:	ec06                	sd	ra,24(sp)
    802052ba:	e822                	sd	s0,16(sp)
    802052bc:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052be:	fe840613          	addi	a2,s0,-24
    802052c2:	4581                	li	a1,0
    802052c4:	4501                	li	a0,0
    802052c6:	00000097          	auipc	ra,0x0
    802052ca:	c68080e7          	jalr	-920(ra) # 80204f2e <argfd>
    return -1;
    802052ce:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052d0:	02054563          	bltz	a0,802052fa <sys_fstat+0x44>
    802052d4:	fe040593          	addi	a1,s0,-32
    802052d8:	4505                	li	a0,1
    802052da:	ffffe097          	auipc	ra,0xffffe
    802052de:	0c4080e7          	jalr	196(ra) # 8020339e <argaddr>
    return -1;
    802052e2:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &st) < 0)
    802052e4:	00054b63          	bltz	a0,802052fa <sys_fstat+0x44>
  return filestat(f, st);
    802052e8:	fe043583          	ld	a1,-32(s0)
    802052ec:	fe843503          	ld	a0,-24(s0)
    802052f0:	fffff097          	auipc	ra,0xfffff
    802052f4:	1c4080e7          	jalr	452(ra) # 802044b4 <filestat>
    802052f8:	87aa                	mv	a5,a0
}
    802052fa:	853e                	mv	a0,a5
    802052fc:	60e2                	ld	ra,24(sp)
    802052fe:	6442                	ld	s0,16(sp)
    80205300:	6105                	addi	sp,sp,32
    80205302:	8082                	ret

0000000080205304 <create>:
{
    80205304:	7169                	addi	sp,sp,-304
    80205306:	f606                	sd	ra,296(sp)
    80205308:	f222                	sd	s0,288(sp)
    8020530a:	ee26                	sd	s1,280(sp)
    8020530c:	ea4a                	sd	s2,272(sp)
    8020530e:	e64e                	sd	s3,264(sp)
    80205310:	1a00                	addi	s0,sp,304
    80205312:	89ae                	mv	s3,a1
  if((dp = enameparent(path, name)) == NULL)
    80205314:	ed040593          	addi	a1,s0,-304
    80205318:	00003097          	auipc	ra,0x3
    8020531c:	ccc080e7          	jalr	-820(ra) # 80207fe4 <enameparent>
    80205320:	84aa                	mv	s1,a0
    80205322:	c545                	beqz	a0,802053ca <create+0xc6>
  elock(dp);
    80205324:	00002097          	auipc	ra,0x2
    80205328:	47c080e7          	jalr	1148(ra) # 802077a0 <elock>
  if (type == T_DIR) {
    8020532c:	fff98613          	addi	a2,s3,-1
    80205330:	00163613          	seqz	a2,a2
  if ((ep = ealloc(dp, name, mode)) == NULL) {
    80205334:	0612                	slli	a2,a2,0x4
    80205336:	ed040593          	addi	a1,s0,-304
    8020533a:	8526                	mv	a0,s1
    8020533c:	00003097          	auipc	ra,0x3
    80205340:	996080e7          	jalr	-1642(ra) # 80207cd2 <ealloc>
    80205344:	892a                	mv	s2,a0
    80205346:	c131                	beqz	a0,8020538a <create+0x86>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    80205348:	4785                	li	a5,1
    8020534a:	04f98b63          	beq	s3,a5,802053a0 <create+0x9c>
    8020534e:	4789                	li	a5,2
    80205350:	00f99663          	bne	s3,a5,8020535c <create+0x58>
      (type == T_FILE && (ep->attribute & ATTR_DIRECTORY))) {
    80205354:	10054783          	lbu	a5,256(a0)
    80205358:	8bc1                	andi	a5,a5,16
    8020535a:	e7b9                	bnez	a5,802053a8 <create+0xa4>
  eunlock(dp);
    8020535c:	8526                	mv	a0,s1
    8020535e:	00002097          	auipc	ra,0x2
    80205362:	478080e7          	jalr	1144(ra) # 802077d6 <eunlock>
  eput(dp);
    80205366:	8526                	mv	a0,s1
    80205368:	00002097          	auipc	ra,0x2
    8020536c:	4bc080e7          	jalr	1212(ra) # 80207824 <eput>
  elock(ep);
    80205370:	854a                	mv	a0,s2
    80205372:	00002097          	auipc	ra,0x2
    80205376:	42e080e7          	jalr	1070(ra) # 802077a0 <elock>
}
    8020537a:	854a                	mv	a0,s2
    8020537c:	70b2                	ld	ra,296(sp)
    8020537e:	7412                	ld	s0,288(sp)
    80205380:	64f2                	ld	s1,280(sp)
    80205382:	6952                	ld	s2,272(sp)
    80205384:	69b2                	ld	s3,264(sp)
    80205386:	6155                	addi	sp,sp,304
    80205388:	8082                	ret
    eunlock(dp);
    8020538a:	8526                	mv	a0,s1
    8020538c:	00002097          	auipc	ra,0x2
    80205390:	44a080e7          	jalr	1098(ra) # 802077d6 <eunlock>
    eput(dp);
    80205394:	8526                	mv	a0,s1
    80205396:	00002097          	auipc	ra,0x2
    8020539a:	48e080e7          	jalr	1166(ra) # 80207824 <eput>
    return NULL;
    8020539e:	bff1                	j	8020537a <create+0x76>
  if ((type == T_DIR && !(ep->attribute & ATTR_DIRECTORY)) ||
    802053a0:	10054783          	lbu	a5,256(a0)
    802053a4:	8bc1                	andi	a5,a5,16
    802053a6:	fbdd                	bnez	a5,8020535c <create+0x58>
    eunlock(dp);
    802053a8:	8526                	mv	a0,s1
    802053aa:	00002097          	auipc	ra,0x2
    802053ae:	42c080e7          	jalr	1068(ra) # 802077d6 <eunlock>
    eput(ep);
    802053b2:	854a                	mv	a0,s2
    802053b4:	00002097          	auipc	ra,0x2
    802053b8:	470080e7          	jalr	1136(ra) # 80207824 <eput>
    eput(dp);
    802053bc:	8526                	mv	a0,s1
    802053be:	00002097          	auipc	ra,0x2
    802053c2:	466080e7          	jalr	1126(ra) # 80207824 <eput>
    return NULL;
    802053c6:	4901                	li	s2,0
    802053c8:	bf4d                	j	8020537a <create+0x76>
    return NULL;
    802053ca:	892a                	mv	s2,a0
    802053cc:	b77d                	j	8020537a <create+0x76>

00000000802053ce <sys_open>:
{
    802053ce:	7129                	addi	sp,sp,-320
    802053d0:	fe06                	sd	ra,312(sp)
    802053d2:	fa22                	sd	s0,304(sp)
    802053d4:	0280                	addi	s0,sp,320
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053d6:	10400613          	li	a2,260
    802053da:	ec840593          	addi	a1,s0,-312
    802053de:	4501                	li	a0,0
    802053e0:	ffffe097          	auipc	ra,0xffffe
    802053e4:	fe0080e7          	jalr	-32(ra) # 802033c0 <argstr>
    802053e8:	87aa                	mv	a5,a0
    return -1;
    802053ea:	557d                	li	a0,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argint(1, &omode) < 0)
    802053ec:	0a07c463          	bltz	a5,80205494 <sys_open+0xc6>
    802053f0:	ec440593          	addi	a1,s0,-316
    802053f4:	4505                	li	a0,1
    802053f6:	ffffe097          	auipc	ra,0xffffe
    802053fa:	f46080e7          	jalr	-186(ra) # 8020333c <argint>
    802053fe:	10054963          	bltz	a0,80205510 <sys_open+0x142>
    80205402:	f24a                	sd	s2,288(sp)
  if(omode & O_CREATE){
    80205404:	ec442603          	lw	a2,-316(s0)
    80205408:	20067793          	andi	a5,a2,512
    8020540c:	cbc1                	beqz	a5,8020549c <sys_open+0xce>
    ep = create(path, T_FILE, omode);
    8020540e:	4589                	li	a1,2
    80205410:	ec840513          	addi	a0,s0,-312
    80205414:	00000097          	auipc	ra,0x0
    80205418:	ef0080e7          	jalr	-272(ra) # 80205304 <create>
    8020541c:	892a                	mv	s2,a0
    if(ep == NULL){
    8020541e:	c97d                	beqz	a0,80205514 <sys_open+0x146>
    80205420:	ee4e                	sd	s3,280(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205422:	fffff097          	auipc	ra,0xfffff
    80205426:	f06080e7          	jalr	-250(ra) # 80204328 <filealloc>
    8020542a:	89aa                	mv	s3,a0
    8020542c:	cd55                	beqz	a0,802054e8 <sys_open+0x11a>
    8020542e:	f626                	sd	s1,296(sp)
    80205430:	00000097          	auipc	ra,0x0
    80205434:	b66080e7          	jalr	-1178(ra) # 80204f96 <fdalloc>
    80205438:	84aa                	mv	s1,a0
    8020543a:	0a054163          	bltz	a0,802054dc <sys_open+0x10e>
  if(!(ep->attribute & ATTR_DIRECTORY) && (omode & O_TRUNC)){
    8020543e:	10094783          	lbu	a5,256(s2)
    80205442:	8bc1                	andi	a5,a5,16
    80205444:	e791                	bnez	a5,80205450 <sys_open+0x82>
    80205446:	ec442783          	lw	a5,-316(s0)
    8020544a:	4007f793          	andi	a5,a5,1024
    8020544e:	ebdd                	bnez	a5,80205504 <sys_open+0x136>
  f->type = FD_ENTRY;
    80205450:	4789                	li	a5,2
    80205452:	00f9a023          	sw	a5,0(s3)
  f->off = (omode & O_APPEND) ? ep->file_size : 0;
    80205456:	ec442783          	lw	a5,-316(s0)
    8020545a:	0047f693          	andi	a3,a5,4
    8020545e:	4701                	li	a4,0
    80205460:	c299                	beqz	a3,80205466 <sys_open+0x98>
    80205462:	10892703          	lw	a4,264(s2)
    80205466:	02e9a023          	sw	a4,32(s3)
  f->ep = ep;
    8020546a:	0129bc23          	sd	s2,24(s3)
  f->readable = !(omode & O_WRONLY);
    8020546e:	0017c713          	xori	a4,a5,1
    80205472:	8b05                	andi	a4,a4,1
    80205474:	00e98423          	sb	a4,8(s3)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80205478:	8b8d                	andi	a5,a5,3
    8020547a:	00f037b3          	snez	a5,a5
    8020547e:	00f984a3          	sb	a5,9(s3)
  eunlock(ep);
    80205482:	854a                	mv	a0,s2
    80205484:	00002097          	auipc	ra,0x2
    80205488:	352080e7          	jalr	850(ra) # 802077d6 <eunlock>
  return fd;
    8020548c:	8526                	mv	a0,s1
    8020548e:	74b2                	ld	s1,296(sp)
    80205490:	7912                	ld	s2,288(sp)
    80205492:	69f2                	ld	s3,280(sp)
}
    80205494:	70f2                	ld	ra,312(sp)
    80205496:	7452                	ld	s0,304(sp)
    80205498:	6131                	addi	sp,sp,320
    8020549a:	8082                	ret
    if((ep = ename(path)) == NULL){
    8020549c:	ec840513          	addi	a0,s0,-312
    802054a0:	00003097          	auipc	ra,0x3
    802054a4:	b26080e7          	jalr	-1242(ra) # 80207fc6 <ename>
    802054a8:	892a                	mv	s2,a0
    802054aa:	c925                	beqz	a0,8020551a <sys_open+0x14c>
    elock(ep);
    802054ac:	00002097          	auipc	ra,0x2
    802054b0:	2f4080e7          	jalr	756(ra) # 802077a0 <elock>
    if((ep->attribute & ATTR_DIRECTORY) && omode != O_RDONLY){
    802054b4:	10094783          	lbu	a5,256(s2)
    802054b8:	8bc1                	andi	a5,a5,16
    802054ba:	d3bd                	beqz	a5,80205420 <sys_open+0x52>
    802054bc:	ec442783          	lw	a5,-316(s0)
    802054c0:	d3a5                	beqz	a5,80205420 <sys_open+0x52>
      eunlock(ep);
    802054c2:	854a                	mv	a0,s2
    802054c4:	00002097          	auipc	ra,0x2
    802054c8:	312080e7          	jalr	786(ra) # 802077d6 <eunlock>
      eput(ep);
    802054cc:	854a                	mv	a0,s2
    802054ce:	00002097          	auipc	ra,0x2
    802054d2:	356080e7          	jalr	854(ra) # 80207824 <eput>
      return -1;
    802054d6:	557d                	li	a0,-1
    802054d8:	7912                	ld	s2,288(sp)
    802054da:	bf6d                	j	80205494 <sys_open+0xc6>
      fileclose(f);
    802054dc:	854e                	mv	a0,s3
    802054de:	fffff097          	auipc	ra,0xfffff
    802054e2:	f06080e7          	jalr	-250(ra) # 802043e4 <fileclose>
    802054e6:	74b2                	ld	s1,296(sp)
    eunlock(ep);
    802054e8:	854a                	mv	a0,s2
    802054ea:	00002097          	auipc	ra,0x2
    802054ee:	2ec080e7          	jalr	748(ra) # 802077d6 <eunlock>
    eput(ep);
    802054f2:	854a                	mv	a0,s2
    802054f4:	00002097          	auipc	ra,0x2
    802054f8:	330080e7          	jalr	816(ra) # 80207824 <eput>
    return -1;
    802054fc:	557d                	li	a0,-1
    802054fe:	7912                	ld	s2,288(sp)
    80205500:	69f2                	ld	s3,280(sp)
    80205502:	bf49                	j	80205494 <sys_open+0xc6>
    etrunc(ep);
    80205504:	854a                	mv	a0,s2
    80205506:	00002097          	auipc	ra,0x2
    8020550a:	230080e7          	jalr	560(ra) # 80207736 <etrunc>
    8020550e:	b789                	j	80205450 <sys_open+0x82>
    return -1;
    80205510:	557d                	li	a0,-1
    80205512:	b749                	j	80205494 <sys_open+0xc6>
      return -1;
    80205514:	557d                	li	a0,-1
    80205516:	7912                	ld	s2,288(sp)
    80205518:	bfb5                	j	80205494 <sys_open+0xc6>
      return -1;
    8020551a:	557d                	li	a0,-1
    8020551c:	7912                	ld	s2,288(sp)
    8020551e:	bf9d                	j	80205494 <sys_open+0xc6>

0000000080205520 <sys_mkdir>:
{
    80205520:	7169                	addi	sp,sp,-304
    80205522:	f606                	sd	ra,296(sp)
    80205524:	f222                	sd	s0,288(sp)
    80205526:	1a00                	addi	s0,sp,304
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    80205528:	10400613          	li	a2,260
    8020552c:	ed840593          	addi	a1,s0,-296
    80205530:	4501                	li	a0,0
    80205532:	ffffe097          	auipc	ra,0xffffe
    80205536:	e8e080e7          	jalr	-370(ra) # 802033c0 <argstr>
    return -1;
    8020553a:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = create(path, T_DIR, 0)) == 0){
    8020553c:	02054863          	bltz	a0,8020556c <sys_mkdir+0x4c>
    80205540:	ee26                	sd	s1,280(sp)
    80205542:	4601                	li	a2,0
    80205544:	4585                	li	a1,1
    80205546:	ed840513          	addi	a0,s0,-296
    8020554a:	00000097          	auipc	ra,0x0
    8020554e:	dba080e7          	jalr	-582(ra) # 80205304 <create>
    80205552:	84aa                	mv	s1,a0
    80205554:	c10d                	beqz	a0,80205576 <sys_mkdir+0x56>
  eunlock(ep);
    80205556:	00002097          	auipc	ra,0x2
    8020555a:	280080e7          	jalr	640(ra) # 802077d6 <eunlock>
  eput(ep);
    8020555e:	8526                	mv	a0,s1
    80205560:	00002097          	auipc	ra,0x2
    80205564:	2c4080e7          	jalr	708(ra) # 80207824 <eput>
  return 0;
    80205568:	4781                	li	a5,0
    8020556a:	64f2                	ld	s1,280(sp)
}
    8020556c:	853e                	mv	a0,a5
    8020556e:	70b2                	ld	ra,296(sp)
    80205570:	7412                	ld	s0,288(sp)
    80205572:	6155                	addi	sp,sp,304
    80205574:	8082                	ret
    return -1;
    80205576:	57fd                	li	a5,-1
    80205578:	64f2                	ld	s1,280(sp)
    8020557a:	bfcd                	j	8020556c <sys_mkdir+0x4c>

000000008020557c <sys_chdir>:
{
    8020557c:	7169                	addi	sp,sp,-304
    8020557e:	f606                	sd	ra,296(sp)
    80205580:	f222                	sd	s0,288(sp)
    80205582:	ea4a                	sd	s2,272(sp)
    80205584:	1a00                	addi	s0,sp,304
  struct proc *p = myproc();
    80205586:	ffffc097          	auipc	ra,0xffffc
    8020558a:	696080e7          	jalr	1686(ra) # 80201c1c <myproc>
    8020558e:	892a                	mv	s2,a0
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    80205590:	10400613          	li	a2,260
    80205594:	ed840593          	addi	a1,s0,-296
    80205598:	4501                	li	a0,0
    8020559a:	ffffe097          	auipc	ra,0xffffe
    8020559e:	e26080e7          	jalr	-474(ra) # 802033c0 <argstr>
    return -1;
    802055a2:	57fd                	li	a5,-1
  if(argstr(0, path, FAT32_MAX_PATH) < 0 || (ep = ename(path)) == NULL){
    802055a4:	04054263          	bltz	a0,802055e8 <sys_chdir+0x6c>
    802055a8:	ee26                	sd	s1,280(sp)
    802055aa:	ed840513          	addi	a0,s0,-296
    802055ae:	00003097          	auipc	ra,0x3
    802055b2:	a18080e7          	jalr	-1512(ra) # 80207fc6 <ename>
    802055b6:	84aa                	mv	s1,a0
    802055b8:	c939                	beqz	a0,8020560e <sys_chdir+0x92>
  elock(ep);
    802055ba:	00002097          	auipc	ra,0x2
    802055be:	1e6080e7          	jalr	486(ra) # 802077a0 <elock>
  if(!(ep->attribute & ATTR_DIRECTORY)){
    802055c2:	1004c783          	lbu	a5,256(s1)
    802055c6:	8bc1                	andi	a5,a5,16
    802055c8:	c795                	beqz	a5,802055f4 <sys_chdir+0x78>
  eunlock(ep);
    802055ca:	8526                	mv	a0,s1
    802055cc:	00002097          	auipc	ra,0x2
    802055d0:	20a080e7          	jalr	522(ra) # 802077d6 <eunlock>
  eput(p->cwd);
    802055d4:	15893503          	ld	a0,344(s2)
    802055d8:	00002097          	auipc	ra,0x2
    802055dc:	24c080e7          	jalr	588(ra) # 80207824 <eput>
  p->cwd = ep;
    802055e0:	14993c23          	sd	s1,344(s2)
  return 0;
    802055e4:	4781                	li	a5,0
    802055e6:	64f2                	ld	s1,280(sp)
}
    802055e8:	853e                	mv	a0,a5
    802055ea:	70b2                	ld	ra,296(sp)
    802055ec:	7412                	ld	s0,288(sp)
    802055ee:	6952                	ld	s2,272(sp)
    802055f0:	6155                	addi	sp,sp,304
    802055f2:	8082                	ret
    eunlock(ep);
    802055f4:	8526                	mv	a0,s1
    802055f6:	00002097          	auipc	ra,0x2
    802055fa:	1e0080e7          	jalr	480(ra) # 802077d6 <eunlock>
    eput(ep);
    802055fe:	8526                	mv	a0,s1
    80205600:	00002097          	auipc	ra,0x2
    80205604:	224080e7          	jalr	548(ra) # 80207824 <eput>
    return -1;
    80205608:	57fd                	li	a5,-1
    8020560a:	64f2                	ld	s1,280(sp)
    8020560c:	bff1                	j	802055e8 <sys_chdir+0x6c>
    return -1;
    8020560e:	57fd                	li	a5,-1
    80205610:	64f2                	ld	s1,280(sp)
    80205612:	bfd9                	j	802055e8 <sys_chdir+0x6c>

0000000080205614 <sys_pipe>:
{
    80205614:	7139                	addi	sp,sp,-64
    80205616:	fc06                	sd	ra,56(sp)
    80205618:	f822                	sd	s0,48(sp)
    8020561a:	f426                	sd	s1,40(sp)
    8020561c:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    8020561e:	ffffc097          	auipc	ra,0xffffc
    80205622:	5fe080e7          	jalr	1534(ra) # 80201c1c <myproc>
    80205626:	84aa                	mv	s1,a0
  if(argaddr(0, &fdarray) < 0)
    80205628:	fd840593          	addi	a1,s0,-40
    8020562c:	4501                	li	a0,0
    8020562e:	ffffe097          	auipc	ra,0xffffe
    80205632:	d70080e7          	jalr	-656(ra) # 8020339e <argaddr>
    return -1;
    80205636:	57fd                	li	a5,-1
  if(argaddr(0, &fdarray) < 0)
    80205638:	0c054e63          	bltz	a0,80205714 <sys_pipe+0x100>
  if(pipealloc(&rf, &wf) < 0)
    8020563c:	fc840593          	addi	a1,s0,-56
    80205640:	fd040513          	addi	a0,s0,-48
    80205644:	fffff097          	auipc	ra,0xfffff
    80205648:	172080e7          	jalr	370(ra) # 802047b6 <pipealloc>
    return -1;
    8020564c:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    8020564e:	0c054363          	bltz	a0,80205714 <sys_pipe+0x100>
  fd0 = -1;
    80205652:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    80205656:	fd043503          	ld	a0,-48(s0)
    8020565a:	00000097          	auipc	ra,0x0
    8020565e:	93c080e7          	jalr	-1732(ra) # 80204f96 <fdalloc>
    80205662:	fca42223          	sw	a0,-60(s0)
    80205666:	08054a63          	bltz	a0,802056fa <sys_pipe+0xe6>
    8020566a:	fc843503          	ld	a0,-56(s0)
    8020566e:	00000097          	auipc	ra,0x0
    80205672:	928080e7          	jalr	-1752(ra) # 80204f96 <fdalloc>
    80205676:	fca42023          	sw	a0,-64(s0)
    8020567a:	06054763          	bltz	a0,802056e8 <sys_pipe+0xd4>
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8020567e:	4611                	li	a2,4
    80205680:	fc440593          	addi	a1,s0,-60
    80205684:	fd843503          	ld	a0,-40(s0)
    80205688:	ffffc097          	auipc	ra,0xffffc
    8020568c:	d46080e7          	jalr	-698(ra) # 802013ce <copyout2>
    80205690:	00054f63          	bltz	a0,802056ae <sys_pipe+0x9a>
     copyout2(fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    80205694:	4611                	li	a2,4
    80205696:	fc040593          	addi	a1,s0,-64
    8020569a:	fd843503          	ld	a0,-40(s0)
    8020569e:	0511                	addi	a0,a0,4
    802056a0:	ffffc097          	auipc	ra,0xffffc
    802056a4:	d2e080e7          	jalr	-722(ra) # 802013ce <copyout2>
  return 0;
    802056a8:	4781                	li	a5,0
  if(copyout2(fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    802056aa:	06055563          	bgez	a0,80205714 <sys_pipe+0x100>
    p->ofile[fd0] = 0;
    802056ae:	fc442783          	lw	a5,-60(s0)
    802056b2:	07e9                	addi	a5,a5,26
    802056b4:	078e                	slli	a5,a5,0x3
    802056b6:	97a6                	add	a5,a5,s1
    802056b8:	0007b423          	sd	zero,8(a5)
    p->ofile[fd1] = 0;
    802056bc:	fc042783          	lw	a5,-64(s0)
    802056c0:	07e9                	addi	a5,a5,26
    802056c2:	078e                	slli	a5,a5,0x3
    802056c4:	00f48533          	add	a0,s1,a5
    802056c8:	00053423          	sd	zero,8(a0)
    fileclose(rf);
    802056cc:	fd043503          	ld	a0,-48(s0)
    802056d0:	fffff097          	auipc	ra,0xfffff
    802056d4:	d14080e7          	jalr	-748(ra) # 802043e4 <fileclose>
    fileclose(wf);
    802056d8:	fc843503          	ld	a0,-56(s0)
    802056dc:	fffff097          	auipc	ra,0xfffff
    802056e0:	d08080e7          	jalr	-760(ra) # 802043e4 <fileclose>
    return -1;
    802056e4:	57fd                	li	a5,-1
    802056e6:	a03d                	j	80205714 <sys_pipe+0x100>
    if(fd0 >= 0)
    802056e8:	fc442783          	lw	a5,-60(s0)
    802056ec:	0007c763          	bltz	a5,802056fa <sys_pipe+0xe6>
      p->ofile[fd0] = 0;
    802056f0:	07e9                	addi	a5,a5,26
    802056f2:	078e                	slli	a5,a5,0x3
    802056f4:	97a6                	add	a5,a5,s1
    802056f6:	0007b423          	sd	zero,8(a5)
    fileclose(rf);
    802056fa:	fd043503          	ld	a0,-48(s0)
    802056fe:	fffff097          	auipc	ra,0xfffff
    80205702:	ce6080e7          	jalr	-794(ra) # 802043e4 <fileclose>
    fileclose(wf);
    80205706:	fc843503          	ld	a0,-56(s0)
    8020570a:	fffff097          	auipc	ra,0xfffff
    8020570e:	cda080e7          	jalr	-806(ra) # 802043e4 <fileclose>
    return -1;
    80205712:	57fd                	li	a5,-1
}
    80205714:	853e                	mv	a0,a5
    80205716:	70e2                	ld	ra,56(sp)
    80205718:	7442                	ld	s0,48(sp)
    8020571a:	74a2                	ld	s1,40(sp)
    8020571c:	6121                	addi	sp,sp,64
    8020571e:	8082                	ret

0000000080205720 <sys_dev>:
{
    80205720:	7179                	addi	sp,sp,-48
    80205722:	f406                	sd	ra,40(sp)
    80205724:	f022                	sd	s0,32(sp)
    80205726:	1800                	addi	s0,sp,48
  if(argint(0, &omode) < 0 || argint(1, &major) < 0 || argint(2, &minor) < 0){
    80205728:	fdc40593          	addi	a1,s0,-36
    8020572c:	4501                	li	a0,0
    8020572e:	ffffe097          	auipc	ra,0xffffe
    80205732:	c0e080e7          	jalr	-1010(ra) # 8020333c <argint>
    80205736:	0a054563          	bltz	a0,802057e0 <sys_dev+0xc0>
    8020573a:	fd840593          	addi	a1,s0,-40
    8020573e:	4505                	li	a0,1
    80205740:	ffffe097          	auipc	ra,0xffffe
    80205744:	bfc080e7          	jalr	-1028(ra) # 8020333c <argint>
    80205748:	0a054163          	bltz	a0,802057ea <sys_dev+0xca>
    8020574c:	fd440593          	addi	a1,s0,-44
    80205750:	4509                	li	a0,2
    80205752:	ffffe097          	auipc	ra,0xffffe
    80205756:	bea080e7          	jalr	-1046(ra) # 8020333c <argint>
    8020575a:	08054a63          	bltz	a0,802057ee <sys_dev+0xce>
  if(omode & O_CREATE){
    8020575e:	fdc42783          	lw	a5,-36(s0)
    80205762:	2007f793          	andi	a5,a5,512
    80205766:	efa1                	bnez	a5,802057be <sys_dev+0x9e>
  if(major < 0 || major >= NDEV)
    80205768:	fd842703          	lw	a4,-40(s0)
    8020576c:	47a5                	li	a5,9
    return -1;
    8020576e:	557d                	li	a0,-1
  if(major < 0 || major >= NDEV)
    80205770:	06e7e963          	bltu	a5,a4,802057e2 <sys_dev+0xc2>
    80205774:	ec26                	sd	s1,24(sp)
  if((f = filealloc()) == NULL || (fd = fdalloc(f)) < 0){
    80205776:	fffff097          	auipc	ra,0xfffff
    8020577a:	bb2080e7          	jalr	-1102(ra) # 80204328 <filealloc>
    8020577e:	84aa                	mv	s1,a0
    80205780:	c92d                	beqz	a0,802057f2 <sys_dev+0xd2>
    80205782:	00000097          	auipc	ra,0x0
    80205786:	814080e7          	jalr	-2028(ra) # 80204f96 <fdalloc>
    8020578a:	04054363          	bltz	a0,802057d0 <sys_dev+0xb0>
  f->type = FD_DEVICE;
    8020578e:	478d                	li	a5,3
    80205790:	c09c                	sw	a5,0(s1)
  f->off = 0;
    80205792:	0204a023          	sw	zero,32(s1)
  f->ep = 0;
    80205796:	0004bc23          	sd	zero,24(s1)
  f->major = major;
    8020579a:	fd842783          	lw	a5,-40(s0)
    8020579e:	02f49223          	sh	a5,36(s1)
  f->readable = !(omode & O_WRONLY);
    802057a2:	fdc42783          	lw	a5,-36(s0)
    802057a6:	0017c713          	xori	a4,a5,1
    802057aa:	8b05                	andi	a4,a4,1
    802057ac:	00e48423          	sb	a4,8(s1)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    802057b0:	8b8d                	andi	a5,a5,3
    802057b2:	00f037b3          	snez	a5,a5
    802057b6:	00f484a3          	sb	a5,9(s1)
  return fd;
    802057ba:	64e2                	ld	s1,24(sp)
    802057bc:	a01d                	j	802057e2 <sys_dev+0xc2>
    802057be:	ec26                	sd	s1,24(sp)
    panic("dev file on FAT");
    802057c0:	00005517          	auipc	a0,0x5
    802057c4:	48850513          	addi	a0,a0,1160 # 8020ac48 <etext+0xc48>
    802057c8:	ffffb097          	auipc	ra,0xffffb
    802057cc:	97c080e7          	jalr	-1668(ra) # 80200144 <panic>
      fileclose(f);
    802057d0:	8526                	mv	a0,s1
    802057d2:	fffff097          	auipc	ra,0xfffff
    802057d6:	c12080e7          	jalr	-1006(ra) # 802043e4 <fileclose>
    return -1;
    802057da:	557d                	li	a0,-1
    802057dc:	64e2                	ld	s1,24(sp)
    802057de:	a011                	j	802057e2 <sys_dev+0xc2>
    return -1;
    802057e0:	557d                	li	a0,-1
}
    802057e2:	70a2                	ld	ra,40(sp)
    802057e4:	7402                	ld	s0,32(sp)
    802057e6:	6145                	addi	sp,sp,48
    802057e8:	8082                	ret
    return -1;
    802057ea:	557d                	li	a0,-1
    802057ec:	bfdd                	j	802057e2 <sys_dev+0xc2>
    802057ee:	557d                	li	a0,-1
    802057f0:	bfcd                	j	802057e2 <sys_dev+0xc2>
    return -1;
    802057f2:	557d                	li	a0,-1
    802057f4:	64e2                	ld	s1,24(sp)
    802057f6:	b7f5                	j	802057e2 <sys_dev+0xc2>

00000000802057f8 <sys_readdir>:
{
    802057f8:	1101                	addi	sp,sp,-32
    802057fa:	ec06                	sd	ra,24(sp)
    802057fc:	e822                	sd	s0,16(sp)
    802057fe:	1000                	addi	s0,sp,32
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205800:	fe840613          	addi	a2,s0,-24
    80205804:	4581                	li	a1,0
    80205806:	4501                	li	a0,0
    80205808:	fffff097          	auipc	ra,0xfffff
    8020580c:	726080e7          	jalr	1830(ra) # 80204f2e <argfd>
    return -1;
    80205810:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205812:	02054563          	bltz	a0,8020583c <sys_readdir+0x44>
    80205816:	fe040593          	addi	a1,s0,-32
    8020581a:	4505                	li	a0,1
    8020581c:	ffffe097          	auipc	ra,0xffffe
    80205820:	b82080e7          	jalr	-1150(ra) # 8020339e <argaddr>
    return -1;
    80205824:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &p) < 0)
    80205826:	00054b63          	bltz	a0,8020583c <sys_readdir+0x44>
  return dirnext(f, p);
    8020582a:	fe043583          	ld	a1,-32(s0)
    8020582e:	fe843503          	ld	a0,-24(s0)
    80205832:	fffff097          	auipc	ra,0xfffff
    80205836:	e98080e7          	jalr	-360(ra) # 802046ca <dirnext>
    8020583a:	87aa                	mv	a5,a0
}
    8020583c:	853e                	mv	a0,a5
    8020583e:	60e2                	ld	ra,24(sp)
    80205840:	6442                	ld	s0,16(sp)
    80205842:	6105                	addi	sp,sp,32
    80205844:	8082                	ret

0000000080205846 <sys_getdents64>:
{
    80205846:	cf010113          	addi	sp,sp,-784
    8020584a:	30113423          	sd	ra,776(sp)
    8020584e:	30813023          	sd	s0,768(sp)
    80205852:	2f413023          	sd	s4,736(sp)
    80205856:	0e00                	addi	s0,sp,784
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    80205858:	f8840613          	addi	a2,s0,-120
    8020585c:	4581                	li	a1,0
    8020585e:	4501                	li	a0,0
    80205860:	fffff097          	auipc	ra,0xfffff
    80205864:	6ce080e7          	jalr	1742(ra) # 80204f2e <argfd>
    return -1;
    80205868:	5a7d                	li	s4,-1
  if(argfd(0, 0, &f) < 0 || argaddr(1, &addr) < 0 || argint(2, &len) < 0)
    8020586a:	1c054363          	bltz	a0,80205a30 <sys_getdents64+0x1ea>
    8020586e:	f8040593          	addi	a1,s0,-128
    80205872:	4505                	li	a0,1
    80205874:	ffffe097          	auipc	ra,0xffffe
    80205878:	b2a080e7          	jalr	-1238(ra) # 8020339e <argaddr>
    8020587c:	1a054a63          	bltz	a0,80205a30 <sys_getdents64+0x1ea>
    80205880:	f7c40593          	addi	a1,s0,-132
    80205884:	4509                	li	a0,2
    80205886:	ffffe097          	auipc	ra,0xffffe
    8020588a:	ab6080e7          	jalr	-1354(ra) # 8020333c <argint>
    8020588e:	1a054b63          	bltz	a0,80205a44 <sys_getdents64+0x1fe>
  if(len <= 0 || f->readable == 0 || !(f->ep->attribute & ATTR_DIRECTORY))
    80205892:	f7c42783          	lw	a5,-132(s0)
    80205896:	1af05963          	blez	a5,80205a48 <sys_getdents64+0x202>
    8020589a:	2e913c23          	sd	s1,760(sp)
    8020589e:	f8843483          	ld	s1,-120(s0)
    802058a2:	0084c783          	lbu	a5,8(s1)
    802058a6:	1a078363          	beqz	a5,80205a4c <sys_getdents64+0x206>
    802058aa:	6c88                	ld	a0,24(s1)
    802058ac:	10054783          	lbu	a5,256(a0)
    802058b0:	8bc1                	andi	a5,a5,16
    802058b2:	1a078063          	beqz	a5,80205a52 <sys_getdents64+0x20c>
    802058b6:	2f213823          	sd	s2,752(sp)
    802058ba:	2f313423          	sd	s3,744(sp)
    802058be:	2d513c23          	sd	s5,728(sp)
    802058c2:	2d613823          	sd	s6,720(sp)
    802058c6:	2d713423          	sd	s7,712(sp)
    802058ca:	2d813023          	sd	s8,704(sp)
    802058ce:	2b913c23          	sd	s9,696(sp)
    802058d2:	2ba13823          	sd	s10,688(sp)
    802058d6:	2bb13423          	sd	s11,680(sp)
  elock(f->ep);
    802058da:	00002097          	auipc	ra,0x2
    802058de:	ec6080e7          	jalr	-314(ra) # 802077a0 <elock>
  int used = 0;
    802058e2:	4a01                	li	s4,0
    memset(&de, 0, sizeof(de));
    802058e4:	e1040913          	addi	s2,s0,-496
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802058e8:	cf440993          	addi	s3,s0,-780
    if(ret == -1)
    802058ec:	5b7d                	li	s6,-1
    memset(&out, 0, sizeof(out));
    802058ee:	cf840a93          	addi	s5,s0,-776
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    802058f2:	4c21                	li	s8,8
    802058f4:	4c91                	li	s9,4
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    802058f6:	d0b40b93          	addi	s7,s0,-757
    802058fa:	a865                	j	802059b2 <sys_getdents64+0x16c>
      f->off += count * 32;
    802058fc:	cf442783          	lw	a5,-780(s0)
    80205900:	0057979b          	slliw	a5,a5,0x5
    80205904:	5098                	lw	a4,32(s1)
    80205906:	9fb9                	addw	a5,a5,a4
    80205908:	d09c                	sw	a5,32(s1)
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    8020590a:	86ce                	mv	a3,s3
    8020590c:	5090                	lw	a2,32(s1)
    8020590e:	85ca                	mv	a1,s2
    80205910:	6c88                	ld	a0,24(s1)
    80205912:	00002097          	auipc	ra,0x2
    80205916:	07c080e7          	jalr	124(ra) # 8020798e <enext>
    8020591a:	d16d                	beqz	a0,802058fc <sys_getdents64+0xb6>
    if(ret == -1)
    8020591c:	0f650163          	beq	a0,s6,802059fe <sys_getdents64+0x1b8>
    int namelen = strlen(de.filename);
    80205920:	854a                	mv	a0,s2
    80205922:	ffffb097          	auipc	ra,0xffffb
    80205926:	fe4080e7          	jalr	-28(ra) # 80200906 <strlen>
    int reclen = ((int)sizeof(uint64) + (int)sizeof(long) + (int)sizeof(ushort) + (int)sizeof(uchar) + namelen + 1 + 7) & ~7;
    8020592a:	01b50d1b          	addiw	s10,a0,27
    8020592e:	ff8d7d13          	andi	s10,s10,-8
    80205932:	000d0d9b          	sext.w	s11,s10
    if(used + reclen > len)
    80205936:	01aa0d3b          	addw	s10,s4,s10
    8020593a:	f7c42783          	lw	a5,-132(s0)
    8020593e:	0da7c063          	blt	a5,s10,802059fe <sys_getdents64+0x1b8>
    memset(&out, 0, sizeof(out));
    80205942:	11800613          	li	a2,280
    80205946:	4581                	li	a1,0
    80205948:	8556                	mv	a0,s5
    8020594a:	ffffb097          	auipc	ra,0xffffb
    8020594e:	e40080e7          	jalr	-448(ra) # 8020078a <memset>
    out.d_ino = f->off / 32 + 1;
    80205952:	5098                	lw	a4,32(s1)
    80205954:	0057579b          	srliw	a5,a4,0x5
    80205958:	2785                	addiw	a5,a5,1
    8020595a:	1782                	slli	a5,a5,0x20
    8020595c:	9381                	srli	a5,a5,0x20
    8020595e:	cef43c23          	sd	a5,-776(s0)
    f->off += count * 32;
    80205962:	cf442783          	lw	a5,-780(s0)
    80205966:	0057979b          	slliw	a5,a5,0x5
    8020596a:	9fb9                	addw	a5,a5,a4
    8020596c:	d09c                	sw	a5,32(s1)
    out.d_off = f->off;
    8020596e:	1782                	slli	a5,a5,0x20
    80205970:	9381                	srli	a5,a5,0x20
    80205972:	d0f43023          	sd	a5,-768(s0)
    out.d_reclen = reclen;
    80205976:	d1b41423          	sh	s11,-760(s0)
    out.d_type = (de.attribute & ATTR_DIRECTORY) ? 4 : 8;
    8020597a:	f1044783          	lbu	a5,-240(s0)
    8020597e:	8bc1                	andi	a5,a5,16
    80205980:	8762                	mv	a4,s8
    80205982:	c391                	beqz	a5,80205986 <sys_getdents64+0x140>
    80205984:	8766                	mv	a4,s9
    80205986:	d0e40523          	sb	a4,-758(s0)
    safestrcpy(out.d_name, de.filename, sizeof(out.d_name));
    8020598a:	10000613          	li	a2,256
    8020598e:	85ca                	mv	a1,s2
    80205990:	855e                	mv	a0,s7
    80205992:	ffffb097          	auipc	ra,0xffffb
    80205996:	f42080e7          	jalr	-190(ra) # 802008d4 <safestrcpy>
    if(copyout2(addr + used, (char *)&out, reclen) < 0) {
    8020599a:	866e                	mv	a2,s11
    8020599c:	85d6                	mv	a1,s5
    8020599e:	f8043503          	ld	a0,-128(s0)
    802059a2:	9552                	add	a0,a0,s4
    802059a4:	ffffc097          	auipc	ra,0xffffc
    802059a8:	a2a080e7          	jalr	-1494(ra) # 802013ce <copyout2>
    802059ac:	00054e63          	bltz	a0,802059c8 <sys_getdents64+0x182>
    used += reclen;
    802059b0:	8a6a                	mv	s4,s10
    int count = 0;
    802059b2:	ce042a23          	sw	zero,-780(s0)
    memset(&de, 0, sizeof(de));
    802059b6:	16800613          	li	a2,360
    802059ba:	4581                	li	a1,0
    802059bc:	854a                	mv	a0,s2
    802059be:	ffffb097          	auipc	ra,0xffffb
    802059c2:	dcc080e7          	jalr	-564(ra) # 8020078a <memset>
    while ((ret = enext(f->ep, &de, f->off, &count)) == 0)
    802059c6:	b791                	j	8020590a <sys_getdents64+0xc4>
      eunlock(f->ep);
    802059c8:	6c88                	ld	a0,24(s1)
    802059ca:	00002097          	auipc	ra,0x2
    802059ce:	e0c080e7          	jalr	-500(ra) # 802077d6 <eunlock>
      return -1;
    802059d2:	5a7d                	li	s4,-1
    802059d4:	2f813483          	ld	s1,760(sp)
    802059d8:	2f013903          	ld	s2,752(sp)
    802059dc:	2e813983          	ld	s3,744(sp)
    802059e0:	2d813a83          	ld	s5,728(sp)
    802059e4:	2d013b03          	ld	s6,720(sp)
    802059e8:	2c813b83          	ld	s7,712(sp)
    802059ec:	2c013c03          	ld	s8,704(sp)
    802059f0:	2b813c83          	ld	s9,696(sp)
    802059f4:	2b013d03          	ld	s10,688(sp)
    802059f8:	2a813d83          	ld	s11,680(sp)
    802059fc:	a815                	j	80205a30 <sys_getdents64+0x1ea>
  eunlock(f->ep);
    802059fe:	6c88                	ld	a0,24(s1)
    80205a00:	00002097          	auipc	ra,0x2
    80205a04:	dd6080e7          	jalr	-554(ra) # 802077d6 <eunlock>
  return used;
    80205a08:	2f813483          	ld	s1,760(sp)
    80205a0c:	2f013903          	ld	s2,752(sp)
    80205a10:	2e813983          	ld	s3,744(sp)
    80205a14:	2d813a83          	ld	s5,728(sp)
    80205a18:	2d013b03          	ld	s6,720(sp)
    80205a1c:	2c813b83          	ld	s7,712(sp)
    80205a20:	2c013c03          	ld	s8,704(sp)
    80205a24:	2b813c83          	ld	s9,696(sp)
    80205a28:	2b013d03          	ld	s10,688(sp)
    80205a2c:	2a813d83          	ld	s11,680(sp)
}
    80205a30:	8552                	mv	a0,s4
    80205a32:	30813083          	ld	ra,776(sp)
    80205a36:	30013403          	ld	s0,768(sp)
    80205a3a:	2e013a03          	ld	s4,736(sp)
    80205a3e:	31010113          	addi	sp,sp,784
    80205a42:	8082                	ret
    return -1;
    80205a44:	5a7d                	li	s4,-1
    80205a46:	b7ed                	j	80205a30 <sys_getdents64+0x1ea>
    return -1;
    80205a48:	5a7d                	li	s4,-1
    80205a4a:	b7dd                	j	80205a30 <sys_getdents64+0x1ea>
    80205a4c:	2f813483          	ld	s1,760(sp)
    80205a50:	b7c5                	j	80205a30 <sys_getdents64+0x1ea>
    80205a52:	2f813483          	ld	s1,760(sp)
    80205a56:	bfe9                	j	80205a30 <sys_getdents64+0x1ea>

0000000080205a58 <sys_getcwd>:
sys_getcwd(void) {
    80205a58:	714d                	addi	sp,sp,-336
    80205a5a:	e686                	sd	ra,328(sp)
    80205a5c:	e2a2                	sd	s0,320(sp)
    80205a5e:	0a80                	addi	s0,sp,336
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a60:	fb840593          	addi	a1,s0,-72
    80205a64:	4501                	li	a0,0
    80205a66:	ffffe097          	auipc	ra,0xffffe
    80205a6a:	938080e7          	jalr	-1736(ra) # 8020339e <argaddr>
    return 0;
    80205a6e:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a70:	0c054063          	bltz	a0,80205b30 <sys_getcwd+0xd8>
    80205a74:	fb440593          	addi	a1,s0,-76
    80205a78:	4505                	li	a0,1
    80205a7a:	ffffe097          	auipc	ra,0xffffe
    80205a7e:	8c2080e7          	jalr	-1854(ra) # 8020333c <argint>
    return 0;
    80205a82:	4781                	li	a5,0
  if (argaddr(0, &addr) < 0 || argint(1, &size) < 0)
    80205a84:	0a054663          	bltz	a0,80205b30 <sys_getcwd+0xd8>
    80205a88:	fe26                	sd	s1,312(sp)
    80205a8a:	f64e                	sd	s3,296(sp)
    80205a8c:	f252                	sd	s4,288(sp)
    80205a8e:	ee56                	sd	s5,280(sp)
  struct dirent* de = myproc()->cwd;
    80205a90:	ffffc097          	auipc	ra,0xffffc
    80205a94:	18c080e7          	jalr	396(ra) # 80201c1c <myproc>
    80205a98:	15853483          	ld	s1,344(a0)
  *s = '\0';
    80205a9c:	fa0409a3          	sb	zero,-77(s0)
  if (de->parent == NULL) {
    80205aa0:	1204b783          	ld	a5,288(s1)
  char* s = path + sizeof(path) - 1;
    80205aa4:	fb340993          	addi	s3,s0,-77
      if (s < path)
    80205aa8:	eb040a13          	addi	s4,s0,-336
      *s = '/'; // 加上分隔符
    80205aac:	02f00a93          	li	s5,47
  if (de->parent == NULL) {
    80205ab0:	c3a1                	beqz	a5,80205af0 <sys_getcwd+0x98>
    80205ab2:	fa4a                	sd	s2,304(sp)
      int len = strlen(de->filename);
    80205ab4:	8526                	mv	a0,s1
    80205ab6:	ffffb097          	auipc	ra,0xffffb
    80205aba:	e50080e7          	jalr	-432(ra) # 80200906 <strlen>
      s -= len;
    80205abe:	40a98933          	sub	s2,s3,a0
      if (s < path)
    80205ac2:	09496f63          	bltu	s2,s4,80205b60 <sys_getcwd+0x108>
      memmove(s, de->filename, len); // 拷贝当前目录名
    80205ac6:	0005061b          	sext.w	a2,a0
    80205aca:	85a6                	mv	a1,s1
    80205acc:	854a                	mv	a0,s2
    80205ace:	ffffb097          	auipc	ra,0xffffb
    80205ad2:	d18080e7          	jalr	-744(ra) # 802007e6 <memmove>
      s--;
    80205ad6:	fff90993          	addi	s3,s2,-1
      if (s < path)
    80205ada:	0949ea63          	bltu	s3,s4,80205b6e <sys_getcwd+0x116>
      *s = '/'; // 加上分隔符
    80205ade:	ff590fa3          	sb	s5,-1(s2)
      de = de->parent;
    80205ae2:	1204b483          	ld	s1,288(s1)
    while (de->parent) {
    80205ae6:	1204b783          	ld	a5,288(s1)
    80205aea:	f7e9                	bnez	a5,80205ab4 <sys_getcwd+0x5c>
    80205aec:	7952                	ld	s2,304(sp)
    80205aee:	a039                	j	80205afc <sys_getcwd+0xa4>
    *s = '/';
    80205af0:	02f00793          	li	a5,47
    80205af4:	faf40923          	sb	a5,-78(s0)
    s--;
    80205af8:	fb240993          	addi	s3,s0,-78
  int actual_len = strlen(s) + 1;
    80205afc:	854e                	mv	a0,s3
    80205afe:	ffffb097          	auipc	ra,0xffffb
    80205b02:	e08080e7          	jalr	-504(ra) # 80200906 <strlen>
    80205b06:	0015061b          	addiw	a2,a0,1
    80205b0a:	0006049b          	sext.w	s1,a2
  memmove(path, s, actual_len); 
    80205b0e:	8626                	mv	a2,s1
    80205b10:	85ce                	mv	a1,s3
    80205b12:	eb040513          	addi	a0,s0,-336
    80205b16:	ffffb097          	auipc	ra,0xffffb
    80205b1a:	cd0080e7          	jalr	-816(ra) # 802007e6 <memmove>
  if (actual_len > size) {
    80205b1e:	fb442703          	lw	a4,-76(s0)
    return 0;
    80205b22:	4781                	li	a5,0
  if (actual_len > size) {
    80205b24:	00975b63          	bge	a4,s1,80205b3a <sys_getcwd+0xe2>
    80205b28:	74f2                	ld	s1,312(sp)
    80205b2a:	79b2                	ld	s3,296(sp)
    80205b2c:	7a12                	ld	s4,288(sp)
    80205b2e:	6af2                	ld	s5,280(sp)
}
    80205b30:	853e                	mv	a0,a5
    80205b32:	60b6                	ld	ra,328(sp)
    80205b34:	6416                	ld	s0,320(sp)
    80205b36:	6171                	addi	sp,sp,336
    80205b38:	8082                	ret
  if (copyout2(addr, path, actual_len) < 0)
    80205b3a:	8626                	mv	a2,s1
    80205b3c:	eb040593          	addi	a1,s0,-336
    80205b40:	fb843503          	ld	a0,-72(s0)
    80205b44:	ffffc097          	auipc	ra,0xffffc
    80205b48:	88a080e7          	jalr	-1910(ra) # 802013ce <copyout2>
    return 0;
    80205b4c:	4781                	li	a5,0
  if (copyout2(addr, path, actual_len) < 0)
    80205b4e:	02054763          	bltz	a0,80205b7c <sys_getcwd+0x124>
  return addr;
    80205b52:	fb843783          	ld	a5,-72(s0)
    80205b56:	74f2                	ld	s1,312(sp)
    80205b58:	79b2                	ld	s3,296(sp)
    80205b5a:	7a12                	ld	s4,288(sp)
    80205b5c:	6af2                	ld	s5,280(sp)
    80205b5e:	bfc9                	j	80205b30 <sys_getcwd+0xd8>
        return 0;
    80205b60:	4781                	li	a5,0
    80205b62:	74f2                	ld	s1,312(sp)
    80205b64:	7952                	ld	s2,304(sp)
    80205b66:	79b2                	ld	s3,296(sp)
    80205b68:	7a12                	ld	s4,288(sp)
    80205b6a:	6af2                	ld	s5,280(sp)
    80205b6c:	b7d1                	j	80205b30 <sys_getcwd+0xd8>
        return 0;
    80205b6e:	4781                	li	a5,0
    80205b70:	74f2                	ld	s1,312(sp)
    80205b72:	7952                	ld	s2,304(sp)
    80205b74:	79b2                	ld	s3,296(sp)
    80205b76:	7a12                	ld	s4,288(sp)
    80205b78:	6af2                	ld	s5,280(sp)
    80205b7a:	bf5d                	j	80205b30 <sys_getcwd+0xd8>
    80205b7c:	74f2                	ld	s1,312(sp)
    80205b7e:	79b2                	ld	s3,296(sp)
    80205b80:	7a12                	ld	s4,288(sp)
    80205b82:	6af2                	ld	s5,280(sp)
    80205b84:	b775                	j	80205b30 <sys_getcwd+0xd8>

0000000080205b86 <sys_remove>:
{
    80205b86:	7169                	addi	sp,sp,-304
    80205b88:	f606                	sd	ra,296(sp)
    80205b8a:	f222                	sd	s0,288(sp)
    80205b8c:	1a00                	addi	s0,sp,304
  if((len = argstr(0, path, FAT32_MAX_PATH)) <= 0)
    80205b8e:	10400613          	li	a2,260
    80205b92:	ed840593          	addi	a1,s0,-296
    80205b96:	4501                	li	a0,0
    80205b98:	ffffe097          	auipc	ra,0xffffe
    80205b9c:	828080e7          	jalr	-2008(ra) # 802033c0 <argstr>
    80205ba0:	0ea05463          	blez	a0,80205c88 <sys_remove+0x102>
  char *s = path + len - 1;
    80205ba4:	157d                	addi	a0,a0,-1
    80205ba6:	ed840713          	addi	a4,s0,-296
    80205baa:	00a707b3          	add	a5,a4,a0
  while (s >= path && *s == '/') {
    80205bae:	02f00693          	li	a3,47
    80205bb2:	863a                	mv	a2,a4
    80205bb4:	08e7e163          	bltu	a5,a4,80205c36 <sys_remove+0xb0>
    80205bb8:	0007c703          	lbu	a4,0(a5)
    80205bbc:	06d71f63          	bne	a4,a3,80205c3a <sys_remove+0xb4>
    s--;
    80205bc0:	17fd                	addi	a5,a5,-1
  while (s >= path && *s == '/') {
    80205bc2:	fec7fbe3          	bgeu	a5,a2,80205bb8 <sys_remove+0x32>
    80205bc6:	ee26                	sd	s1,280(sp)
  if((ep = ename(path)) == NULL){
    80205bc8:	ed840513          	addi	a0,s0,-296
    80205bcc:	00002097          	auipc	ra,0x2
    80205bd0:	3fa080e7          	jalr	1018(ra) # 80207fc6 <ename>
    80205bd4:	84aa                	mv	s1,a0
    80205bd6:	cd5d                	beqz	a0,80205c94 <sys_remove+0x10e>
  elock(ep);
    80205bd8:	00002097          	auipc	ra,0x2
    80205bdc:	bc8080e7          	jalr	-1080(ra) # 802077a0 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80205be0:	1004c783          	lbu	a5,256(s1)
    80205be4:	8bc1                	andi	a5,a5,16
    80205be6:	c799                	beqz	a5,80205bf4 <sys_remove+0x6e>
    80205be8:	8526                	mv	a0,s1
    80205bea:	fffff097          	auipc	ra,0xfffff
    80205bee:	3ee080e7          	jalr	1006(ra) # 80204fd8 <isdirempty>
    80205bf2:	cd35                	beqz	a0,80205c6e <sys_remove+0xe8>
  elock(ep->parent);      // Will this lead to deadlock?
    80205bf4:	1204b503          	ld	a0,288(s1)
    80205bf8:	00002097          	auipc	ra,0x2
    80205bfc:	ba8080e7          	jalr	-1112(ra) # 802077a0 <elock>
  eremove(ep);
    80205c00:	8526                	mv	a0,s1
    80205c02:	00002097          	auipc	ra,0x2
    80205c06:	a6a080e7          	jalr	-1430(ra) # 8020766c <eremove>
  eunlock(ep->parent);
    80205c0a:	1204b503          	ld	a0,288(s1)
    80205c0e:	00002097          	auipc	ra,0x2
    80205c12:	bc8080e7          	jalr	-1080(ra) # 802077d6 <eunlock>
  eunlock(ep);
    80205c16:	8526                	mv	a0,s1
    80205c18:	00002097          	auipc	ra,0x2
    80205c1c:	bbe080e7          	jalr	-1090(ra) # 802077d6 <eunlock>
  eput(ep);
    80205c20:	8526                	mv	a0,s1
    80205c22:	00002097          	auipc	ra,0x2
    80205c26:	c02080e7          	jalr	-1022(ra) # 80207824 <eput>
  return 0;
    80205c2a:	4501                	li	a0,0
    80205c2c:	64f2                	ld	s1,280(sp)
}
    80205c2e:	70b2                	ld	ra,296(sp)
    80205c30:	7412                	ld	s0,288(sp)
    80205c32:	6155                	addi	sp,sp,304
    80205c34:	8082                	ret
    80205c36:	ee26                	sd	s1,280(sp)
    80205c38:	bf41                	j	80205bc8 <sys_remove+0x42>
  if (s >= path && *s == '.' && (s == path || *--s == '/')) {
    80205c3a:	ed840713          	addi	a4,s0,-296
    80205c3e:	02e7e663          	bltu	a5,a4,80205c6a <sys_remove+0xe4>
    80205c42:	0007c683          	lbu	a3,0(a5)
    80205c46:	02e00713          	li	a4,46
    80205c4a:	00e68463          	beq	a3,a4,80205c52 <sys_remove+0xcc>
    80205c4e:	ee26                	sd	s1,280(sp)
    80205c50:	bfa5                	j	80205bc8 <sys_remove+0x42>
    80205c52:	ed840713          	addi	a4,s0,-296
    80205c56:	02e78b63          	beq	a5,a4,80205c8c <sys_remove+0x106>
    80205c5a:	fff7c703          	lbu	a4,-1(a5)
    80205c5e:	02f00793          	li	a5,47
    80205c62:	02f70763          	beq	a4,a5,80205c90 <sys_remove+0x10a>
    80205c66:	ee26                	sd	s1,280(sp)
    80205c68:	b785                	j	80205bc8 <sys_remove+0x42>
    80205c6a:	ee26                	sd	s1,280(sp)
    80205c6c:	bfb1                	j	80205bc8 <sys_remove+0x42>
      eunlock(ep);
    80205c6e:	8526                	mv	a0,s1
    80205c70:	00002097          	auipc	ra,0x2
    80205c74:	b66080e7          	jalr	-1178(ra) # 802077d6 <eunlock>
      eput(ep);
    80205c78:	8526                	mv	a0,s1
    80205c7a:	00002097          	auipc	ra,0x2
    80205c7e:	baa080e7          	jalr	-1110(ra) # 80207824 <eput>
      return -1;
    80205c82:	557d                	li	a0,-1
    80205c84:	64f2                	ld	s1,280(sp)
    80205c86:	b765                	j	80205c2e <sys_remove+0xa8>
    return -1;
    80205c88:	557d                	li	a0,-1
    80205c8a:	b755                	j	80205c2e <sys_remove+0xa8>
    return -1;
    80205c8c:	557d                	li	a0,-1
    80205c8e:	b745                	j	80205c2e <sys_remove+0xa8>
    80205c90:	557d                	li	a0,-1
    80205c92:	bf71                	j	80205c2e <sys_remove+0xa8>
    return -1;
    80205c94:	557d                	li	a0,-1
    80205c96:	64f2                	ld	s1,280(sp)
    80205c98:	bf59                	j	80205c2e <sys_remove+0xa8>

0000000080205c9a <sys_rename>:
{
    80205c9a:	db010113          	addi	sp,sp,-592
    80205c9e:	24113423          	sd	ra,584(sp)
    80205ca2:	24813023          	sd	s0,576(sp)
    80205ca6:	0c80                	addi	s0,sp,592
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205ca8:	10400613          	li	a2,260
    80205cac:	ec840593          	addi	a1,s0,-312
    80205cb0:	4501                	li	a0,0
    80205cb2:	ffffd097          	auipc	ra,0xffffd
    80205cb6:	70e080e7          	jalr	1806(ra) # 802033c0 <argstr>
      return -1;
    80205cba:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205cbc:	10054163          	bltz	a0,80205dbe <sys_rename+0x124>
    80205cc0:	10400613          	li	a2,260
    80205cc4:	dc040593          	addi	a1,s0,-576
    80205cc8:	4505                	li	a0,1
    80205cca:	ffffd097          	auipc	ra,0xffffd
    80205cce:	6f6080e7          	jalr	1782(ra) # 802033c0 <argstr>
      return -1;
    80205cd2:	57fd                	li	a5,-1
  if (argstr(0, old, FAT32_MAX_PATH) < 0 || argstr(1, new, FAT32_MAX_PATH) < 0) {
    80205cd4:	0e054563          	bltz	a0,80205dbe <sys_rename+0x124>
    80205cd8:	22913c23          	sd	s1,568(sp)
    80205cdc:	23213823          	sd	s2,560(sp)
  if ((src = ename(old)) == NULL || (pdst = enameparent(new, old)) == NULL
    80205ce0:	ec840513          	addi	a0,s0,-312
    80205ce4:	00002097          	auipc	ra,0x2
    80205ce8:	2e2080e7          	jalr	738(ra) # 80207fc6 <ename>
    80205cec:	84aa                	mv	s1,a0
    80205cee:	1e050563          	beqz	a0,80205ed8 <sys_rename+0x23e>
    80205cf2:	ec840593          	addi	a1,s0,-312
    80205cf6:	dc040513          	addi	a0,s0,-576
    80205cfa:	00002097          	auipc	ra,0x2
    80205cfe:	2ea080e7          	jalr	746(ra) # 80207fe4 <enameparent>
    80205d02:	892a                	mv	s2,a0
    80205d04:	c949                	beqz	a0,80205d96 <sys_rename+0xfc>
    80205d06:	23313423          	sd	s3,552(sp)
      || (name = formatname(old)) == NULL) {
    80205d0a:	ec840513          	addi	a0,s0,-312
    80205d0e:	00001097          	auipc	ra,0x1
    80205d12:	39a080e7          	jalr	922(ra) # 802070a8 <formatname>
    80205d16:	89aa                	mv	s3,a0
    80205d18:	1a050a63          	beqz	a0,80205ecc <sys_rename+0x232>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205d1c:	1b248b63          	beq	s1,s2,80205ed2 <sys_rename+0x238>
  for (struct dirent *ep = pdst; ep != NULL; ep = ep->parent) {
    80205d20:	87ca                	mv	a5,s2
    80205d22:	1207b783          	ld	a5,288(a5)
    80205d26:	c791                	beqz	a5,80205d32 <sys_rename+0x98>
    if (ep == src) {    // In what universe can we move a directory into its child?
    80205d28:	fef49de3          	bne	s1,a5,80205d22 <sys_rename+0x88>
    80205d2c:	22813983          	ld	s3,552(sp)
    80205d30:	a09d                	j	80205d96 <sys_rename+0xfc>
    80205d32:	23413023          	sd	s4,544(sp)
  elock(src);     // must hold child's lock before acquiring parent's, because we do so in other similar cases
    80205d36:	8526                	mv	a0,s1
    80205d38:	00002097          	auipc	ra,0x2
    80205d3c:	a68080e7          	jalr	-1432(ra) # 802077a0 <elock>
  elock(pdst);
    80205d40:	854a                	mv	a0,s2
    80205d42:	00002097          	auipc	ra,0x2
    80205d46:	a5e080e7          	jalr	-1442(ra) # 802077a0 <elock>
  dst = dirlookup(pdst, name, &off);
    80205d4a:	dbc40613          	addi	a2,s0,-580
    80205d4e:	85ce                	mv	a1,s3
    80205d50:	854a                	mv	a0,s2
    80205d52:	00002097          	auipc	ra,0x2
    80205d56:	e16080e7          	jalr	-490(ra) # 80207b68 <dirlookup>
    80205d5a:	8a2a                	mv	s4,a0
  if (dst != NULL) {
    80205d5c:	c15d                	beqz	a0,80205e02 <sys_rename+0x168>
    eunlock(pdst);
    80205d5e:	854a                	mv	a0,s2
    80205d60:	00002097          	auipc	ra,0x2
    80205d64:	a76080e7          	jalr	-1418(ra) # 802077d6 <eunlock>
    if (src == dst) {
    80205d68:	01448963          	beq	s1,s4,80205d7a <sys_rename+0xe0>
    } else if (src->attribute & dst->attribute & ATTR_DIRECTORY) {
    80205d6c:	1004c783          	lbu	a5,256(s1)
    80205d70:	100a4703          	lbu	a4,256(s4)
    80205d74:	8ff9                	and	a5,a5,a4
    80205d76:	8bc1                	andi	a5,a5,16
    80205d78:	ebb9                	bnez	a5,80205dce <sys_rename+0x134>
    eunlock(src);
    80205d7a:	8526                	mv	a0,s1
    80205d7c:	00002097          	auipc	ra,0x2
    80205d80:	a5a080e7          	jalr	-1446(ra) # 802077d6 <eunlock>
    eput(dst);
    80205d84:	8552                	mv	a0,s4
    80205d86:	00002097          	auipc	ra,0x2
    80205d8a:	a9e080e7          	jalr	-1378(ra) # 80207824 <eput>
    80205d8e:	22813983          	ld	s3,552(sp)
    80205d92:	22013a03          	ld	s4,544(sp)
  if (pdst)
    80205d96:	00090763          	beqz	s2,80205da4 <sys_rename+0x10a>
    eput(pdst);
    80205d9a:	854a                	mv	a0,s2
    80205d9c:	00002097          	auipc	ra,0x2
    80205da0:	a88080e7          	jalr	-1400(ra) # 80207824 <eput>
  return -1;
    80205da4:	57fd                	li	a5,-1
  if (src)
    80205da6:	12048b63          	beqz	s1,80205edc <sys_rename+0x242>
    eput(src);
    80205daa:	8526                	mv	a0,s1
    80205dac:	00002097          	auipc	ra,0x2
    80205db0:	a78080e7          	jalr	-1416(ra) # 80207824 <eput>
  return -1;
    80205db4:	57fd                	li	a5,-1
    80205db6:	23813483          	ld	s1,568(sp)
    80205dba:	23013903          	ld	s2,560(sp)
}
    80205dbe:	853e                	mv	a0,a5
    80205dc0:	24813083          	ld	ra,584(sp)
    80205dc4:	24013403          	ld	s0,576(sp)
    80205dc8:	25010113          	addi	sp,sp,592
    80205dcc:	8082                	ret
      elock(dst);
    80205dce:	8552                	mv	a0,s4
    80205dd0:	00002097          	auipc	ra,0x2
    80205dd4:	9d0080e7          	jalr	-1584(ra) # 802077a0 <elock>
      if (!isdirempty(dst)) {    // it's ok to overwrite an empty dir
    80205dd8:	8552                	mv	a0,s4
    80205dda:	fffff097          	auipc	ra,0xfffff
    80205dde:	1fe080e7          	jalr	510(ra) # 80204fd8 <isdirempty>
    80205de2:	cd79                	beqz	a0,80205ec0 <sys_rename+0x226>
      elock(pdst);
    80205de4:	854a                	mv	a0,s2
    80205de6:	00002097          	auipc	ra,0x2
    80205dea:	9ba080e7          	jalr	-1606(ra) # 802077a0 <elock>
    eremove(dst);
    80205dee:	8552                	mv	a0,s4
    80205df0:	00002097          	auipc	ra,0x2
    80205df4:	87c080e7          	jalr	-1924(ra) # 8020766c <eremove>
    eunlock(dst);
    80205df8:	8552                	mv	a0,s4
    80205dfa:	00002097          	auipc	ra,0x2
    80205dfe:	9dc080e7          	jalr	-1572(ra) # 802077d6 <eunlock>
  memmove(src->filename, name, FAT32_MAX_FILENAME);
    80205e02:	0ff00613          	li	a2,255
    80205e06:	85ce                	mv	a1,s3
    80205e08:	8526                	mv	a0,s1
    80205e0a:	ffffb097          	auipc	ra,0xffffb
    80205e0e:	9dc080e7          	jalr	-1572(ra) # 802007e6 <memmove>
  emake(pdst, src, off);
    80205e12:	dbc42603          	lw	a2,-580(s0)
    80205e16:	85a6                	mv	a1,s1
    80205e18:	854a                	mv	a0,s2
    80205e1a:	00001097          	auipc	ra,0x1
    80205e1e:	34e080e7          	jalr	846(ra) # 80207168 <emake>
  if (src->parent != pdst) {
    80205e22:	1204b783          	ld	a5,288(s1)
    80205e26:	01278d63          	beq	a5,s2,80205e40 <sys_rename+0x1a6>
    eunlock(pdst);
    80205e2a:	854a                	mv	a0,s2
    80205e2c:	00002097          	auipc	ra,0x2
    80205e30:	9aa080e7          	jalr	-1622(ra) # 802077d6 <eunlock>
    elock(src->parent);
    80205e34:	1204b503          	ld	a0,288(s1)
    80205e38:	00002097          	auipc	ra,0x2
    80205e3c:	968080e7          	jalr	-1688(ra) # 802077a0 <elock>
  eremove(src);
    80205e40:	8526                	mv	a0,s1
    80205e42:	00002097          	auipc	ra,0x2
    80205e46:	82a080e7          	jalr	-2006(ra) # 8020766c <eremove>
  eunlock(src->parent);
    80205e4a:	1204b503          	ld	a0,288(s1)
    80205e4e:	00002097          	auipc	ra,0x2
    80205e52:	988080e7          	jalr	-1656(ra) # 802077d6 <eunlock>
  struct dirent *psrc = src->parent;  // src must not be root, or it won't pass the for-loop test
    80205e56:	1204b983          	ld	s3,288(s1)
  src->parent = edup(pdst);
    80205e5a:	854a                	mv	a0,s2
    80205e5c:	00001097          	auipc	ra,0x1
    80205e60:	6e6080e7          	jalr	1766(ra) # 80207542 <edup>
    80205e64:	12a4b023          	sd	a0,288(s1)
  src->off = off;
    80205e68:	dbc42783          	lw	a5,-580(s0)
    80205e6c:	10f4ae23          	sw	a5,284(s1)
  src->valid = 1;
    80205e70:	4785                	li	a5,1
    80205e72:	10f49b23          	sh	a5,278(s1)
  eunlock(src);
    80205e76:	8526                	mv	a0,s1
    80205e78:	00002097          	auipc	ra,0x2
    80205e7c:	95e080e7          	jalr	-1698(ra) # 802077d6 <eunlock>
  eput(psrc);
    80205e80:	854e                	mv	a0,s3
    80205e82:	00002097          	auipc	ra,0x2
    80205e86:	9a2080e7          	jalr	-1630(ra) # 80207824 <eput>
  if (dst) {
    80205e8a:	000a0763          	beqz	s4,80205e98 <sys_rename+0x1fe>
    eput(dst);
    80205e8e:	8552                	mv	a0,s4
    80205e90:	00002097          	auipc	ra,0x2
    80205e94:	994080e7          	jalr	-1644(ra) # 80207824 <eput>
  eput(pdst);
    80205e98:	854a                	mv	a0,s2
    80205e9a:	00002097          	auipc	ra,0x2
    80205e9e:	98a080e7          	jalr	-1654(ra) # 80207824 <eput>
  eput(src);
    80205ea2:	8526                	mv	a0,s1
    80205ea4:	00002097          	auipc	ra,0x2
    80205ea8:	980080e7          	jalr	-1664(ra) # 80207824 <eput>
  return 0;
    80205eac:	4781                	li	a5,0
    80205eae:	23813483          	ld	s1,568(sp)
    80205eb2:	23013903          	ld	s2,560(sp)
    80205eb6:	22813983          	ld	s3,552(sp)
    80205eba:	22013a03          	ld	s4,544(sp)
    80205ebe:	b701                	j	80205dbe <sys_rename+0x124>
        eunlock(dst);
    80205ec0:	8552                	mv	a0,s4
    80205ec2:	00002097          	auipc	ra,0x2
    80205ec6:	914080e7          	jalr	-1772(ra) # 802077d6 <eunlock>
        goto fail;
    80205eca:	bd45                	j	80205d7a <sys_rename+0xe0>
    80205ecc:	22813983          	ld	s3,552(sp)
    80205ed0:	b5d9                	j	80205d96 <sys_rename+0xfc>
    80205ed2:	22813983          	ld	s3,552(sp)
    80205ed6:	b5c1                	j	80205d96 <sys_rename+0xfc>
  struct dirent *src = NULL, *dst = NULL, *pdst = NULL;
    80205ed8:	892a                	mv	s2,a0
  if (dst)
    80205eda:	bd75                	j	80205d96 <sys_rename+0xfc>
    80205edc:	23813483          	ld	s1,568(sp)
    80205ee0:	23013903          	ld	s2,560(sp)
    80205ee4:	bde9                	j	80205dbe <sys_rename+0x124>

0000000080205ee6 <sys_shutdown>:
uint64 sys_shutdown() {
    80205ee6:	1141                	addi	sp,sp,-16
    80205ee8:	e422                	sd	s0,8(sp)
    80205eea:	0800                	addi	s0,sp,16
	SBI_CALL_0(SBI_SHUTDOWN);
    80205eec:	4501                	li	a0,0
    80205eee:	4581                	li	a1,0
    80205ef0:	4601                	li	a2,0
    80205ef2:	4681                	li	a3,0
    80205ef4:	48a1                	li	a7,8
    80205ef6:	00000073          	ecall
}
    80205efa:	4501                	li	a0,0
    80205efc:	6422                	ld	s0,8(sp)
    80205efe:	0141                	addi	sp,sp,16
    80205f00:	8082                	ret

0000000080205f02 <get_path>:

// 对外接口：将 path 转换成绝对路径，基于 dirfd
int get_path(char *path, int fd) {
    if (path == 0) return -1;
    80205f02:	14050863          	beqz	a0,80206052 <get_path+0x150>
int get_path(char *path, int fd) {
    80205f06:	dc010113          	addi	sp,sp,-576
    80205f0a:	22113c23          	sd	ra,568(sp)
    80205f0e:	22813823          	sd	s0,560(sp)
    80205f12:	23213023          	sd	s2,544(sp)
    80205f16:	21313c23          	sd	s3,536(sp)
    80205f1a:	0480                	addi	s0,sp,576
    80205f1c:	89aa                	mv	s3,a0
    80205f1e:	892e                	mv	s2,a1
    if (path[0] == '/') return 0;
    80205f20:	00054783          	lbu	a5,0(a0)
    80205f24:	02f00713          	li	a4,47
    80205f28:	4501                	li	a0,0
    80205f2a:	10e78063          	beq	a5,a4,8020602a <get_path+0x128>
    80205f2e:	22913423          	sd	s1,552(sp)

    char *rel = path;
    while (rel[0] == '.' && rel[1] == '/')
    80205f32:	02e00613          	li	a2,46
    char *rel = path;
    80205f36:	84ce                	mv	s1,s3
    while (rel[0] == '.' && rel[1] == '/')
    80205f38:	02e00693          	li	a3,46
    80205f3c:	00c79b63          	bne	a5,a2,80205f52 <get_path+0x50>
    80205f40:	0014c783          	lbu	a5,1(s1)
    80205f44:	00e79763          	bne	a5,a4,80205f52 <get_path+0x50>
        rel += 2;
    80205f48:	0489                	addi	s1,s1,2
    while (rel[0] == '.' && rel[1] == '/')
    80205f4a:	0004c783          	lbu	a5,0(s1)
    80205f4e:	fed789e3          	beq	a5,a3,80205f40 <get_path+0x3e>

    char base[FAT32_MAX_PATH];
    struct dirent *base_de = 0;

    if (fd == AT_FDCWD) {
    80205f52:	f9c00793          	li	a5,-100
    80205f56:	0ef90563          	beq	s2,a5,80206040 <get_path+0x13e>
        base_de = myproc()->cwd;
    } else {
        if (fd < 0 || fd >= NOFILE) return -1;
    80205f5a:	0009079b          	sext.w	a5,s2
    80205f5e:	473d                	li	a4,15
    80205f60:	0ef76b63          	bltu	a4,a5,80206056 <get_path+0x154>
        struct file *f = myproc()->ofile[fd];
    80205f64:	ffffc097          	auipc	ra,0xffffc
    80205f68:	cb8080e7          	jalr	-840(ra) # 80201c1c <myproc>
    80205f6c:	0969                	addi	s2,s2,26
    80205f6e:	090e                	slli	s2,s2,0x3
    80205f70:	954a                	add	a0,a0,s2
    80205f72:	651c                	ld	a5,8(a0)
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    80205f74:	c7ed                	beqz	a5,8020605e <get_path+0x15c>
    80205f76:	6f88                	ld	a0,24(a5)
    80205f78:	10054783          	lbu	a5,256(a0)
    80205f7c:	8bc1                	andi	a5,a5,16
    80205f7e:	c7e5                	beqz	a5,80206066 <get_path+0x164>
        base_de = f->ep;
    }

    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    80205f80:	10400613          	li	a2,260
    80205f84:	ec840593          	addi	a1,s0,-312
    80205f88:	fffff097          	auipc	ra,0xfffff
    80205f8c:	07e080e7          	jalr	126(ra) # 80205006 <get_abspath>
    80205f90:	0c054f63          	bltz	a0,8020606e <get_path+0x16c>

    char final[FAT32_MAX_PATH];
    safestrcpy(final, base, FAT32_MAX_PATH);
    80205f94:	10400613          	li	a2,260
    80205f98:	ec840593          	addi	a1,s0,-312
    80205f9c:	dc040913          	addi	s2,s0,-576
    80205fa0:	854a                	mv	a0,s2
    80205fa2:	ffffb097          	auipc	ra,0xffffb
    80205fa6:	932080e7          	jalr	-1742(ra) # 802008d4 <safestrcpy>
    int len = strlen(final);
    80205faa:	854a                	mv	a0,s2
    80205fac:	ffffb097          	auipc	ra,0xffffb
    80205fb0:	95a080e7          	jalr	-1702(ra) # 80200906 <strlen>
    if (len > 1) {
    80205fb4:	4785                	li	a5,1
    80205fb6:	08a7dc63          	bge	a5,a0,8020604e <get_path+0x14c>
        if (len + 1 >= sizeof(final)) return -1;
    80205fba:	0015079b          	addiw	a5,a0,1
    80205fbe:	0007891b          	sext.w	s2,a5
    80205fc2:	10300713          	li	a4,259
    80205fc6:	0b276863          	bltu	a4,s2,80206076 <get_path+0x174>
        final[len++] = '/';
    80205fca:	fd050793          	addi	a5,a0,-48
    80205fce:	00878533          	add	a0,a5,s0
    80205fd2:	02f00793          	li	a5,47
    80205fd6:	def50823          	sb	a5,-528(a0)
        final[len] = 0;
    80205fda:	fd090793          	addi	a5,s2,-48
    80205fde:	97a2                	add	a5,a5,s0
    80205fe0:	de078823          	sb	zero,-528(a5)
    }
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    80205fe4:	8526                	mv	a0,s1
    80205fe6:	ffffb097          	auipc	ra,0xffffb
    80205fea:	920080e7          	jalr	-1760(ra) # 80200906 <strlen>
    80205fee:	0125053b          	addw	a0,a0,s2
    80205ff2:	10300793          	li	a5,259
    80205ff6:	08a7c463          	blt	a5,a0,8020607e <get_path+0x17c>
    safestrcpy(final + len, rel, FAT32_MAX_PATH - len);
    80205ffa:	10400613          	li	a2,260
    80205ffe:	4126063b          	subw	a2,a2,s2
    80206002:	85a6                	mv	a1,s1
    80206004:	dc040493          	addi	s1,s0,-576
    80206008:	01248533          	add	a0,s1,s2
    8020600c:	ffffb097          	auipc	ra,0xffffb
    80206010:	8c8080e7          	jalr	-1848(ra) # 802008d4 <safestrcpy>
    safestrcpy(path, final, FAT32_MAX_PATH);
    80206014:	10400613          	li	a2,260
    80206018:	85a6                	mv	a1,s1
    8020601a:	854e                	mv	a0,s3
    8020601c:	ffffb097          	auipc	ra,0xffffb
    80206020:	8b8080e7          	jalr	-1864(ra) # 802008d4 <safestrcpy>
    return 0;
    80206024:	4501                	li	a0,0
    80206026:	22813483          	ld	s1,552(sp)
}
    8020602a:	23813083          	ld	ra,568(sp)
    8020602e:	23013403          	ld	s0,560(sp)
    80206032:	22013903          	ld	s2,544(sp)
    80206036:	21813983          	ld	s3,536(sp)
    8020603a:	24010113          	addi	sp,sp,576
    8020603e:	8082                	ret
        base_de = myproc()->cwd;
    80206040:	ffffc097          	auipc	ra,0xffffc
    80206044:	bdc080e7          	jalr	-1060(ra) # 80201c1c <myproc>
    80206048:	15853503          	ld	a0,344(a0)
    8020604c:	bf15                	j	80205f80 <get_path+0x7e>
    int len = strlen(final);
    8020604e:	892a                	mv	s2,a0
    80206050:	bf51                	j	80205fe4 <get_path+0xe2>
    if (path == 0) return -1;
    80206052:	557d                	li	a0,-1
}
    80206054:	8082                	ret
        if (fd < 0 || fd >= NOFILE) return -1;
    80206056:	557d                	li	a0,-1
    80206058:	22813483          	ld	s1,552(sp)
    8020605c:	b7f9                	j	8020602a <get_path+0x128>
        if (f == 0 || !(f->ep->attribute & ATTR_DIRECTORY)) return -1;
    8020605e:	557d                	li	a0,-1
    80206060:	22813483          	ld	s1,552(sp)
    80206064:	b7d9                	j	8020602a <get_path+0x128>
    80206066:	557d                	li	a0,-1
    80206068:	22813483          	ld	s1,552(sp)
    8020606c:	bf7d                	j	8020602a <get_path+0x128>
    if (get_abspath(base_de, base, FAT32_MAX_PATH) < 0) return -1;
    8020606e:	557d                	li	a0,-1
    80206070:	22813483          	ld	s1,552(sp)
    80206074:	bf5d                	j	8020602a <get_path+0x128>
        if (len + 1 >= sizeof(final)) return -1;
    80206076:	557d                	li	a0,-1
    80206078:	22813483          	ld	s1,552(sp)
    8020607c:	b77d                	j	8020602a <get_path+0x128>
    if (len + strlen(rel) + 1 > FAT32_MAX_PATH) return -1;
    8020607e:	557d                	li	a0,-1
    80206080:	22813483          	ld	s1,552(sp)
    80206084:	b75d                	j	8020602a <get_path+0x128>

0000000080206086 <sys_openat>:


  uint64
sys_openat(void)
{
    80206086:	714d                	addi	sp,sp,-336
    80206088:	e686                	sd	ra,328(sp)
    8020608a:	e2a2                	sd	s0,320(sp)
    8020608c:	fe26                	sd	s1,312(sp)
    8020608e:	0a80                	addi	s0,sp,336
    char path[FAT32_MAX_PATH];
    int dirfd, flags, mode, fd;
    struct file *f;
    struct dirent *ep;

    if (argint(0, &dirfd) < 0 ||
    80206090:	ec440593          	addi	a1,s0,-316
    80206094:	4501                	li	a0,0
    80206096:	ffffd097          	auipc	ra,0xffffd
    8020609a:	2a6080e7          	jalr	678(ra) # 8020333c <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
        argint(2, &flags) < 0 ||
        argint(3, &mode) < 0)
        return -1;
    8020609e:	54fd                	li	s1,-1
    if (argint(0, &dirfd) < 0 ||
    802060a0:	10054163          	bltz	a0,802061a2 <sys_openat+0x11c>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    802060a4:	10400613          	li	a2,260
    802060a8:	ec840593          	addi	a1,s0,-312
    802060ac:	4505                	li	a0,1
    802060ae:	ffffd097          	auipc	ra,0xffffd
    802060b2:	312080e7          	jalr	786(ra) # 802033c0 <argstr>
    if (argint(0, &dirfd) < 0 ||
    802060b6:	0e054663          	bltz	a0,802061a2 <sys_openat+0x11c>
        argint(2, &flags) < 0 ||
    802060ba:	ec040593          	addi	a1,s0,-320
    802060be:	4509                	li	a0,2
    802060c0:	ffffd097          	auipc	ra,0xffffd
    802060c4:	27c080e7          	jalr	636(ra) # 8020333c <argint>
        argstr(1, path, FAT32_MAX_PATH) < 0 ||
    802060c8:	0c054d63          	bltz	a0,802061a2 <sys_openat+0x11c>
        argint(3, &mode) < 0)
    802060cc:	ebc40593          	addi	a1,s0,-324
    802060d0:	450d                	li	a0,3
    802060d2:	ffffd097          	auipc	ra,0xffffd
    802060d6:	26a080e7          	jalr	618(ra) # 8020333c <argint>
        argint(2, &flags) < 0 ||
    802060da:	0c054463          	bltz	a0,802061a2 <sys_openat+0x11c>
    if (strlen(path) == 0)
    802060de:	ec840513          	addi	a0,s0,-312
    802060e2:	ffffb097          	auipc	ra,0xffffb
    802060e6:	824080e7          	jalr	-2012(ra) # 80200906 <strlen>
    802060ea:	cd45                	beqz	a0,802061a2 <sys_openat+0x11c>
        return -1;

    if (get_path(path, dirfd) < 0)
    802060ec:	ec442583          	lw	a1,-316(s0)
    802060f0:	ec840513          	addi	a0,s0,-312
    802060f4:	00000097          	auipc	ra,0x0
    802060f8:	e0e080e7          	jalr	-498(ra) # 80205f02 <get_path>
    802060fc:	12054363          	bltz	a0,80206222 <sys_openat+0x19c>
    80206100:	fa4a                	sd	s2,304(sp)
        return -1;

    if (flags & LINUX_O_CREAT) {
    80206102:	ec042783          	lw	a5,-320(s0)
    80206106:	0407f713          	andi	a4,a5,64
    8020610a:	c709                	beqz	a4,80206114 <sys_openat+0x8e>
        flags |= O_CREATE; 
    8020610c:	2007e793          	ori	a5,a5,512
    80206110:	ecf42023          	sw	a5,-320(s0)
    }

    if (flags & O_CREATE) {
    80206114:	ec042783          	lw	a5,-320(s0)
    80206118:	2007f793          	andi	a5,a5,512
    8020611c:	cbc9                	beqz	a5,802061ae <sys_openat+0x128>
        ep = create(path, T_FILE, mode);
    8020611e:	ebc42603          	lw	a2,-324(s0)
    80206122:	4589                	li	a1,2
    80206124:	ec840513          	addi	a0,s0,-312
    80206128:	fffff097          	auipc	ra,0xfffff
    8020612c:	1dc080e7          	jalr	476(ra) # 80205304 <create>
    80206130:	892a                	mv	s2,a0
        if (ep == 0)
    80206132:	c975                	beqz	a0,80206226 <sys_openat+0x1a0>
    80206134:	f64e                	sd	s3,296(sp)
            eput(ep);
            return -1;
        }
    }

    if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    80206136:	ffffe097          	auipc	ra,0xffffe
    8020613a:	1f2080e7          	jalr	498(ra) # 80204328 <filealloc>
    8020613e:	89aa                	mv	s3,a0
    80206140:	cd4d                	beqz	a0,802061fa <sys_openat+0x174>
    80206142:	fffff097          	auipc	ra,0xfffff
    80206146:	e54080e7          	jalr	-428(ra) # 80204f96 <fdalloc>
    8020614a:	84aa                	mv	s1,a0
    8020614c:	0a054263          	bltz	a0,802061f0 <sys_openat+0x16a>
        eunlock(ep);
        eput(ep);
        return -1;
    }

    if (!(ep->attribute & ATTR_DIRECTORY) && (flags & O_TRUNC))
    80206150:	10094783          	lbu	a5,256(s2)
    80206154:	8bc1                	andi	a5,a5,16
    80206156:	e791                	bnez	a5,80206162 <sys_openat+0xdc>
    80206158:	ec042783          	lw	a5,-320(s0)
    8020615c:	4007f793          	andi	a5,a5,1024
    80206160:	ebdd                	bnez	a5,80206216 <sys_openat+0x190>
        etrunc(ep);

    f->type = FD_ENTRY;
    80206162:	4789                	li	a5,2
    80206164:	00f9a023          	sw	a5,0(s3)
    f->off = (flags & O_APPEND) ? ep->file_size : 0;
    80206168:	ec042783          	lw	a5,-320(s0)
    8020616c:	0047f693          	andi	a3,a5,4
    80206170:	4701                	li	a4,0
    80206172:	c299                	beqz	a3,80206178 <sys_openat+0xf2>
    80206174:	10892703          	lw	a4,264(s2)
    80206178:	02e9a023          	sw	a4,32(s3)
    f->ep = ep;
    8020617c:	0129bc23          	sd	s2,24(s3)
    f->readable = !(flags & O_WRONLY);
    80206180:	0017c713          	xori	a4,a5,1
    80206184:	8b05                	andi	a4,a4,1
    80206186:	00e98423          	sb	a4,8(s3)
    f->writable = (flags & O_WRONLY) || (flags & O_RDWR);
    8020618a:	8b8d                	andi	a5,a5,3
    8020618c:	00f037b3          	snez	a5,a5
    80206190:	00f984a3          	sb	a5,9(s3)

    eunlock(ep);
    80206194:	854a                	mv	a0,s2
    80206196:	00001097          	auipc	ra,0x1
    8020619a:	640080e7          	jalr	1600(ra) # 802077d6 <eunlock>
    return fd;
    8020619e:	7952                	ld	s2,304(sp)
    802061a0:	79b2                	ld	s3,296(sp)
}
    802061a2:	8526                	mv	a0,s1
    802061a4:	60b6                	ld	ra,328(sp)
    802061a6:	6416                	ld	s0,320(sp)
    802061a8:	74f2                	ld	s1,312(sp)
    802061aa:	6171                	addi	sp,sp,336
    802061ac:	8082                	ret
        if ((ep = ename(path)) == 0)
    802061ae:	ec840513          	addi	a0,s0,-312
    802061b2:	00002097          	auipc	ra,0x2
    802061b6:	e14080e7          	jalr	-492(ra) # 80207fc6 <ename>
    802061ba:	892a                	mv	s2,a0
    802061bc:	c925                	beqz	a0,8020622c <sys_openat+0x1a6>
        elock(ep);
    802061be:	00001097          	auipc	ra,0x1
    802061c2:	5e2080e7          	jalr	1506(ra) # 802077a0 <elock>
        if ((ep->attribute & ATTR_DIRECTORY) && (flags & (O_WRONLY | O_RDWR))) {
    802061c6:	10094783          	lbu	a5,256(s2)
    802061ca:	8bc1                	andi	a5,a5,16
    802061cc:	d7a5                	beqz	a5,80206134 <sys_openat+0xae>
    802061ce:	ec042783          	lw	a5,-320(s0)
    802061d2:	8b8d                	andi	a5,a5,3
    802061d4:	d3a5                	beqz	a5,80206134 <sys_openat+0xae>
            eunlock(ep);
    802061d6:	854a                	mv	a0,s2
    802061d8:	00001097          	auipc	ra,0x1
    802061dc:	5fe080e7          	jalr	1534(ra) # 802077d6 <eunlock>
            eput(ep);
    802061e0:	854a                	mv	a0,s2
    802061e2:	00001097          	auipc	ra,0x1
    802061e6:	642080e7          	jalr	1602(ra) # 80207824 <eput>
            return -1;
    802061ea:	54fd                	li	s1,-1
    802061ec:	7952                	ld	s2,304(sp)
    802061ee:	bf55                	j	802061a2 <sys_openat+0x11c>
        if (f) fileclose(f);
    802061f0:	854e                	mv	a0,s3
    802061f2:	ffffe097          	auipc	ra,0xffffe
    802061f6:	1f2080e7          	jalr	498(ra) # 802043e4 <fileclose>
        eunlock(ep);
    802061fa:	854a                	mv	a0,s2
    802061fc:	00001097          	auipc	ra,0x1
    80206200:	5da080e7          	jalr	1498(ra) # 802077d6 <eunlock>
        eput(ep);
    80206204:	854a                	mv	a0,s2
    80206206:	00001097          	auipc	ra,0x1
    8020620a:	61e080e7          	jalr	1566(ra) # 80207824 <eput>
        return -1;
    8020620e:	54fd                	li	s1,-1
    80206210:	7952                	ld	s2,304(sp)
    80206212:	79b2                	ld	s3,296(sp)
    80206214:	b779                	j	802061a2 <sys_openat+0x11c>
        etrunc(ep);
    80206216:	854a                	mv	a0,s2
    80206218:	00001097          	auipc	ra,0x1
    8020621c:	51e080e7          	jalr	1310(ra) # 80207736 <etrunc>
    80206220:	b789                	j	80206162 <sys_openat+0xdc>
        return -1;
    80206222:	54fd                	li	s1,-1
    80206224:	bfbd                	j	802061a2 <sys_openat+0x11c>
            return -1;
    80206226:	54fd                	li	s1,-1
    80206228:	7952                	ld	s2,304(sp)
    8020622a:	bfa5                	j	802061a2 <sys_openat+0x11c>
            return -1;
    8020622c:	54fd                	li	s1,-1
    8020622e:	7952                	ld	s2,304(sp)
    80206230:	bf8d                	j	802061a2 <sys_openat+0x11c>

0000000080206232 <sys_mkdirat>:


uint64
sys_mkdirat(void)
{
    80206232:	7169                	addi	sp,sp,-304
    80206234:	f606                	sd	ra,296(sp)
    80206236:	f222                	sd	s0,288(sp)
    80206238:	1a00                	addi	s0,sp,304
  int dirfd, mode;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    8020623a:	fdc40593          	addi	a1,s0,-36
    8020623e:	4501                	li	a0,0
    80206240:	ffffd097          	auipc	ra,0xffffd
    80206244:	0fc080e7          	jalr	252(ra) # 8020333c <argint>
    return -1;
    80206248:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    8020624a:	06054a63          	bltz	a0,802062be <sys_mkdirat+0x8c>
    8020624e:	10400613          	li	a2,260
    80206252:	ed040593          	addi	a1,s0,-304
    80206256:	4505                	li	a0,1
    80206258:	ffffd097          	auipc	ra,0xffffd
    8020625c:	168080e7          	jalr	360(ra) # 802033c0 <argstr>
    return -1;
    80206260:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206262:	04054e63          	bltz	a0,802062be <sys_mkdirat+0x8c>
    80206266:	fd840593          	addi	a1,s0,-40
    8020626a:	4509                	li	a0,2
    8020626c:	ffffd097          	auipc	ra,0xffffd
    80206270:	0d0080e7          	jalr	208(ra) # 8020333c <argint>
    return -1;
    80206274:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &mode) < 0)
    80206276:	04054463          	bltz	a0,802062be <sys_mkdirat+0x8c>
  if(get_path(path, dirfd) < 0)
    8020627a:	fdc42583          	lw	a1,-36(s0)
    8020627e:	ed040513          	addi	a0,s0,-304
    80206282:	00000097          	auipc	ra,0x0
    80206286:	c80080e7          	jalr	-896(ra) # 80205f02 <get_path>
    return -1;
    8020628a:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    8020628c:	02054963          	bltz	a0,802062be <sys_mkdirat+0x8c>
    80206290:	ee26                	sd	s1,280(sp)
  if((ep = create(path, T_DIR, mode)) == 0)
    80206292:	fd842603          	lw	a2,-40(s0)
    80206296:	4585                	li	a1,1
    80206298:	ed040513          	addi	a0,s0,-304
    8020629c:	fffff097          	auipc	ra,0xfffff
    802062a0:	068080e7          	jalr	104(ra) # 80205304 <create>
    802062a4:	84aa                	mv	s1,a0
    802062a6:	c10d                	beqz	a0,802062c8 <sys_mkdirat+0x96>
    return -1;
  eunlock(ep);
    802062a8:	00001097          	auipc	ra,0x1
    802062ac:	52e080e7          	jalr	1326(ra) # 802077d6 <eunlock>
  eput(ep);
    802062b0:	8526                	mv	a0,s1
    802062b2:	00001097          	auipc	ra,0x1
    802062b6:	572080e7          	jalr	1394(ra) # 80207824 <eput>
  return 0;
    802062ba:	4781                	li	a5,0
    802062bc:	64f2                	ld	s1,280(sp)
}
    802062be:	853e                	mv	a0,a5
    802062c0:	70b2                	ld	ra,296(sp)
    802062c2:	7412                	ld	s0,288(sp)
    802062c4:	6155                	addi	sp,sp,304
    802062c6:	8082                	ret
    return -1;
    802062c8:	57fd                	li	a5,-1
    802062ca:	64f2                	ld	s1,280(sp)
    802062cc:	bfcd                	j	802062be <sys_mkdirat+0x8c>

00000000802062ce <sys_unlinkat>:

uint64
sys_unlinkat(void)
{
    802062ce:	7169                	addi	sp,sp,-304
    802062d0:	f606                	sd	ra,296(sp)
    802062d2:	f222                	sd	s0,288(sp)
    802062d4:	1a00                	addi	s0,sp,304
  int dirfd, flags;
  char path[FAT32_MAX_PATH];
  struct dirent *ep;

  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802062d6:	fdc40593          	addi	a1,s0,-36
    802062da:	4501                	li	a0,0
    802062dc:	ffffd097          	auipc	ra,0xffffd
    802062e0:	060080e7          	jalr	96(ra) # 8020333c <argint>
    return -1;
    802062e4:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802062e6:	02054d63          	bltz	a0,80206320 <sys_unlinkat+0x52>
    802062ea:	10400613          	li	a2,260
    802062ee:	ed040593          	addi	a1,s0,-304
    802062f2:	4505                	li	a0,1
    802062f4:	ffffd097          	auipc	ra,0xffffd
    802062f8:	0cc080e7          	jalr	204(ra) # 802033c0 <argstr>
    return -1;
    802062fc:	57fd                	li	a5,-1
  if(argint(0, &dirfd) < 0 || argstr(1, path, FAT32_MAX_PATH) < 0 || argint(2, &flags) < 0)
    802062fe:	02054163          	bltz	a0,80206320 <sys_unlinkat+0x52>
    80206302:	fd840593          	addi	a1,s0,-40
    80206306:	4509                	li	a0,2
    80206308:	ffffd097          	auipc	ra,0xffffd
    8020630c:	034080e7          	jalr	52(ra) # 8020333c <argint>
    80206310:	10054663          	bltz	a0,8020641c <sys_unlinkat+0x14e>
  if(flags != 0 && flags != 0x200)
    80206314:	fd842703          	lw	a4,-40(s0)
    80206318:	dff77713          	andi	a4,a4,-513
    return -1;
    8020631c:	57fd                	li	a5,-1
  if(flags != 0 && flags != 0x200)
    8020631e:	c711                	beqz	a4,8020632a <sys_unlinkat+0x5c>
  eremove(ep);
  eunlock(ep->parent);
  eunlock(ep);
  eput(ep);
  return 0;
}
    80206320:	853e                	mv	a0,a5
    80206322:	70b2                	ld	ra,296(sp)
    80206324:	7412                	ld	s0,288(sp)
    80206326:	6155                	addi	sp,sp,304
    80206328:	8082                	ret
  if(get_path(path, dirfd) < 0)
    8020632a:	fdc42583          	lw	a1,-36(s0)
    8020632e:	ed040513          	addi	a0,s0,-304
    80206332:	00000097          	auipc	ra,0x0
    80206336:	bd0080e7          	jalr	-1072(ra) # 80205f02 <get_path>
    return -1;
    8020633a:	57fd                	li	a5,-1
  if(get_path(path, dirfd) < 0)
    8020633c:	fe0542e3          	bltz	a0,80206320 <sys_unlinkat+0x52>
    80206340:	ee26                	sd	s1,280(sp)
  int len = strlen(path);
    80206342:	ed040493          	addi	s1,s0,-304
    80206346:	8526                	mv	a0,s1
    80206348:	ffffa097          	auipc	ra,0xffffa
    8020634c:	5be080e7          	jalr	1470(ra) # 80200906 <strlen>
  char *s = path + len - 1;
    80206350:	157d                	addi	a0,a0,-1
    80206352:	9526                	add	a0,a0,s1
  while (s >= path && *s == '/')
    80206354:	02f00713          	li	a4,47
    80206358:	86a6                	mv	a3,s1
    8020635a:	00956963          	bltu	a0,s1,8020636c <sys_unlinkat+0x9e>
    8020635e:	00054783          	lbu	a5,0(a0)
    80206362:	06e79963          	bne	a5,a4,802063d4 <sys_unlinkat+0x106>
    s--;
    80206366:	157d                	addi	a0,a0,-1
  while (s >= path && *s == '/')
    80206368:	fed57be3          	bgeu	a0,a3,8020635e <sys_unlinkat+0x90>
  if((ep = ename(path)) == NULL)
    8020636c:	ed040513          	addi	a0,s0,-304
    80206370:	00002097          	auipc	ra,0x2
    80206374:	c56080e7          	jalr	-938(ra) # 80207fc6 <ename>
    80206378:	84aa                	mv	s1,a0
    8020637a:	c555                	beqz	a0,80206426 <sys_unlinkat+0x158>
  elock(ep);
    8020637c:	00001097          	auipc	ra,0x1
    80206380:	424080e7          	jalr	1060(ra) # 802077a0 <elock>
  if((ep->attribute & ATTR_DIRECTORY) && !isdirempty(ep)){
    80206384:	1004c783          	lbu	a5,256(s1)
    80206388:	8bc1                	andi	a5,a5,16
    8020638a:	c799                	beqz	a5,80206398 <sys_unlinkat+0xca>
    8020638c:	8526                	mv	a0,s1
    8020638e:	fffff097          	auipc	ra,0xfffff
    80206392:	c4a080e7          	jalr	-950(ra) # 80204fd8 <isdirempty>
    80206396:	c535                	beqz	a0,80206402 <sys_unlinkat+0x134>
  elock(ep->parent);
    80206398:	1204b503          	ld	a0,288(s1)
    8020639c:	00001097          	auipc	ra,0x1
    802063a0:	404080e7          	jalr	1028(ra) # 802077a0 <elock>
  eremove(ep);
    802063a4:	8526                	mv	a0,s1
    802063a6:	00001097          	auipc	ra,0x1
    802063aa:	2c6080e7          	jalr	710(ra) # 8020766c <eremove>
  eunlock(ep->parent);
    802063ae:	1204b503          	ld	a0,288(s1)
    802063b2:	00001097          	auipc	ra,0x1
    802063b6:	424080e7          	jalr	1060(ra) # 802077d6 <eunlock>
  eunlock(ep);
    802063ba:	8526                	mv	a0,s1
    802063bc:	00001097          	auipc	ra,0x1
    802063c0:	41a080e7          	jalr	1050(ra) # 802077d6 <eunlock>
  eput(ep);
    802063c4:	8526                	mv	a0,s1
    802063c6:	00001097          	auipc	ra,0x1
    802063ca:	45e080e7          	jalr	1118(ra) # 80207824 <eput>
  return 0;
    802063ce:	4781                	li	a5,0
    802063d0:	64f2                	ld	s1,280(sp)
    802063d2:	b7b9                	j	80206320 <sys_unlinkat+0x52>
  if (s >= path && *s == '.' && (s == path || *(s - 1) == '/'))
    802063d4:	ed040793          	addi	a5,s0,-304
    802063d8:	f8f56ae3          	bltu	a0,a5,8020636c <sys_unlinkat+0x9e>
    802063dc:	00054703          	lbu	a4,0(a0)
    802063e0:	02e00793          	li	a5,46
    802063e4:	f8f714e3          	bne	a4,a5,8020636c <sys_unlinkat+0x9e>
    802063e8:	ed040793          	addi	a5,s0,-304
    802063ec:	02f50a63          	beq	a0,a5,80206420 <sys_unlinkat+0x152>
    802063f0:	fff54703          	lbu	a4,-1(a0)
    802063f4:	02f00793          	li	a5,47
    802063f8:	f6f71ae3          	bne	a4,a5,8020636c <sys_unlinkat+0x9e>
    return -1;
    802063fc:	57fd                	li	a5,-1
    802063fe:	64f2                	ld	s1,280(sp)
    80206400:	b705                	j	80206320 <sys_unlinkat+0x52>
    eunlock(ep);
    80206402:	8526                	mv	a0,s1
    80206404:	00001097          	auipc	ra,0x1
    80206408:	3d2080e7          	jalr	978(ra) # 802077d6 <eunlock>
    eput(ep);
    8020640c:	8526                	mv	a0,s1
    8020640e:	00001097          	auipc	ra,0x1
    80206412:	416080e7          	jalr	1046(ra) # 80207824 <eput>
    return -1;
    80206416:	57fd                	li	a5,-1
    80206418:	64f2                	ld	s1,280(sp)
    8020641a:	b719                	j	80206320 <sys_unlinkat+0x52>
    return -1;
    8020641c:	57fd                	li	a5,-1
    8020641e:	b709                	j	80206320 <sys_unlinkat+0x52>
    return -1;
    80206420:	57fd                	li	a5,-1
    80206422:	64f2                	ld	s1,280(sp)
    80206424:	bdf5                	j	80206320 <sys_unlinkat+0x52>
    return -1;
    80206426:	57fd                	li	a5,-1
    80206428:	64f2                	ld	s1,280(sp)
    8020642a:	bddd                	j	80206320 <sys_unlinkat+0x52>

000000008020642c <sys_mount>:

uint64
sys_mount(void)
{
    8020642c:	1141                	addi	sp,sp,-16
    8020642e:	e422                	sd	s0,8(sp)
    80206430:	0800                	addi	s0,sp,16
  return 0;
}
    80206432:	4501                	li	a0,0
    80206434:	6422                	ld	s0,8(sp)
    80206436:	0141                	addi	sp,sp,16
    80206438:	8082                	ret

000000008020643a <sys_umount2>:

uint64
sys_umount2(void)
{
    8020643a:	1141                	addi	sp,sp,-16
    8020643c:	e422                	sd	s0,8(sp)
    8020643e:	0800                	addi	s0,sp,16
  return 0;
}
    80206440:	4501                	li	a0,0
    80206442:	6422                	ld	s0,8(sp)
    80206444:	0141                	addi	sp,sp,16
    80206446:	8082                	ret
	...

0000000080206450 <kernelvec>:
    80206450:	7111                	addi	sp,sp,-256
    80206452:	e006                	sd	ra,0(sp)
    80206454:	e40a                	sd	sp,8(sp)
    80206456:	e80e                	sd	gp,16(sp)
    80206458:	ec12                	sd	tp,24(sp)
    8020645a:	f016                	sd	t0,32(sp)
    8020645c:	f41a                	sd	t1,40(sp)
    8020645e:	f81e                	sd	t2,48(sp)
    80206460:	fc22                	sd	s0,56(sp)
    80206462:	e0a6                	sd	s1,64(sp)
    80206464:	e4aa                	sd	a0,72(sp)
    80206466:	e8ae                	sd	a1,80(sp)
    80206468:	ecb2                	sd	a2,88(sp)
    8020646a:	f0b6                	sd	a3,96(sp)
    8020646c:	f4ba                	sd	a4,104(sp)
    8020646e:	f8be                	sd	a5,112(sp)
    80206470:	fcc2                	sd	a6,120(sp)
    80206472:	e146                	sd	a7,128(sp)
    80206474:	e54a                	sd	s2,136(sp)
    80206476:	e94e                	sd	s3,144(sp)
    80206478:	ed52                	sd	s4,152(sp)
    8020647a:	f156                	sd	s5,160(sp)
    8020647c:	f55a                	sd	s6,168(sp)
    8020647e:	f95e                	sd	s7,176(sp)
    80206480:	fd62                	sd	s8,184(sp)
    80206482:	e1e6                	sd	s9,192(sp)
    80206484:	e5ea                	sd	s10,200(sp)
    80206486:	e9ee                	sd	s11,208(sp)
    80206488:	edf2                	sd	t3,216(sp)
    8020648a:	f1f6                	sd	t4,224(sp)
    8020648c:	f5fa                	sd	t5,232(sp)
    8020648e:	f9fe                	sd	t6,240(sp)
    80206490:	a2ffc0ef          	jal	80202ebe <kerneltrap>
    80206494:	6082                	ld	ra,0(sp)
    80206496:	6122                	ld	sp,8(sp)
    80206498:	61c2                	ld	gp,16(sp)
    8020649a:	7282                	ld	t0,32(sp)
    8020649c:	7322                	ld	t1,40(sp)
    8020649e:	73c2                	ld	t2,48(sp)
    802064a0:	7462                	ld	s0,56(sp)
    802064a2:	6486                	ld	s1,64(sp)
    802064a4:	6526                	ld	a0,72(sp)
    802064a6:	65c6                	ld	a1,80(sp)
    802064a8:	6666                	ld	a2,88(sp)
    802064aa:	7686                	ld	a3,96(sp)
    802064ac:	7726                	ld	a4,104(sp)
    802064ae:	77c6                	ld	a5,112(sp)
    802064b0:	7866                	ld	a6,120(sp)
    802064b2:	688a                	ld	a7,128(sp)
    802064b4:	692a                	ld	s2,136(sp)
    802064b6:	69ca                	ld	s3,144(sp)
    802064b8:	6a6a                	ld	s4,152(sp)
    802064ba:	7a8a                	ld	s5,160(sp)
    802064bc:	7b2a                	ld	s6,168(sp)
    802064be:	7bca                	ld	s7,176(sp)
    802064c0:	7c6a                	ld	s8,184(sp)
    802064c2:	6c8e                	ld	s9,192(sp)
    802064c4:	6d2e                	ld	s10,200(sp)
    802064c6:	6dce                	ld	s11,208(sp)
    802064c8:	6e6e                	ld	t3,216(sp)
    802064ca:	7e8e                	ld	t4,224(sp)
    802064cc:	7f2e                	ld	t5,232(sp)
    802064ce:	7fce                	ld	t6,240(sp)
    802064d0:	6111                	addi	sp,sp,256
    802064d2:	10200073          	sret
	...

00000000802064de <timerinit>:
#include "include/proc.h"

struct spinlock tickslock;
uint ticks;

void timerinit() {
    802064de:	1141                	addi	sp,sp,-16
    802064e0:	e406                	sd	ra,8(sp)
    802064e2:	e022                	sd	s0,0(sp)
    802064e4:	0800                	addi	s0,sp,16
    initlock(&tickslock, "time");
    802064e6:	00004597          	auipc	a1,0x4
    802064ea:	77258593          	addi	a1,a1,1906 # 8020ac58 <etext+0xc58>
    802064ee:	00027517          	auipc	a0,0x27
    802064f2:	51a50513          	addi	a0,a0,1306 # 8022da08 <tickslock>
    802064f6:	ffffa097          	auipc	ra,0xffffa
    802064fa:	1b4080e7          	jalr	436(ra) # 802006aa <initlock>
    #ifdef DEBUG
    printf("timerinit\n");
    #endif
}
    802064fe:	60a2                	ld	ra,8(sp)
    80206500:	6402                	ld	s0,0(sp)
    80206502:	0141                	addi	sp,sp,16
    80206504:	8082                	ret

0000000080206506 <set_next_timeout>:

void
set_next_timeout() {
    80206506:	1141                	addi	sp,sp,-16
    80206508:	e422                	sd	s0,8(sp)
    8020650a:	0800                	addi	s0,sp,16
  asm volatile("rdtime %0" : "=r" (x) );
    8020650c:	c0102573          	rdtime	a0
    // if comment the `printf` line below
    // the timer will not work.

    // this bug seems to disappear automatically
    // printf("");
    sbi_set_timer(r_time() + INTERVAL);
    80206510:	001dc7b7          	lui	a5,0x1dc
    80206514:	13078793          	addi	a5,a5,304 # 1dc130 <_entry-0x80023ed0>
    80206518:	953e                	add	a0,a0,a5
	SBI_CALL_1(SBI_SET_TIMER, stime_value);
    8020651a:	4581                	li	a1,0
    8020651c:	4601                	li	a2,0
    8020651e:	4681                	li	a3,0
    80206520:	4881                	li	a7,0
    80206522:	00000073          	ecall
}
    80206526:	6422                	ld	s0,8(sp)
    80206528:	0141                	addi	sp,sp,16
    8020652a:	8082                	ret

000000008020652c <timer_tick>:

void timer_tick() {
    8020652c:	1101                	addi	sp,sp,-32
    8020652e:	ec06                	sd	ra,24(sp)
    80206530:	e822                	sd	s0,16(sp)
    80206532:	e426                	sd	s1,8(sp)
    80206534:	1000                	addi	s0,sp,32
    acquire(&tickslock);
    80206536:	00027497          	auipc	s1,0x27
    8020653a:	4d248493          	addi	s1,s1,1234 # 8022da08 <tickslock>
    8020653e:	8526                	mv	a0,s1
    80206540:	ffffa097          	auipc	ra,0xffffa
    80206544:	1ae080e7          	jalr	430(ra) # 802006ee <acquire>
    ticks++;
    80206548:	4c9c                	lw	a5,24(s1)
    8020654a:	2785                	addiw	a5,a5,1
    8020654c:	cc9c                	sw	a5,24(s1)
    wakeup(&ticks);
    8020654e:	00027517          	auipc	a0,0x27
    80206552:	4d250513          	addi	a0,a0,1234 # 8022da20 <ticks>
    80206556:	ffffc097          	auipc	ra,0xffffc
    8020655a:	150080e7          	jalr	336(ra) # 802026a6 <wakeup>
    release(&tickslock);
    8020655e:	8526                	mv	a0,s1
    80206560:	ffffa097          	auipc	ra,0xffffa
    80206564:	1e2080e7          	jalr	482(ra) # 80200742 <release>
    set_next_timeout();
    80206568:	00000097          	auipc	ra,0x0
    8020656c:	f9e080e7          	jalr	-98(ra) # 80206506 <set_next_timeout>
}
    80206570:	60e2                	ld	ra,24(sp)
    80206572:	6442                	ld	s0,16(sp)
    80206574:	64a2                	ld	s1,8(sp)
    80206576:	6105                	addi	sp,sp,32
    80206578:	8082                	ret

000000008020657a <disk_init>:
#else
#include "include/virtio.h"
#endif 

void disk_init(void)
{
    8020657a:	1141                	addi	sp,sp,-16
    8020657c:	e406                	sd	ra,8(sp)
    8020657e:	e022                	sd	s0,0(sp)
    80206580:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_init();
    80206582:	00002097          	auipc	ra,0x2
    80206586:	f9a080e7          	jalr	-102(ra) # 8020851c <virtio_disk_init>
	#else 
	sdcard_init();
    #endif
}
    8020658a:	60a2                	ld	ra,8(sp)
    8020658c:	6402                	ld	s0,0(sp)
    8020658e:	0141                	addi	sp,sp,16
    80206590:	8082                	ret

0000000080206592 <disk_read>:

void disk_read(struct buf *b)
{
    80206592:	1141                	addi	sp,sp,-16
    80206594:	e406                	sd	ra,8(sp)
    80206596:	e022                	sd	s0,0(sp)
    80206598:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 0);
    8020659a:	4581                	li	a1,0
    8020659c:	00002097          	auipc	ra,0x2
    802065a0:	10e080e7          	jalr	270(ra) # 802086aa <virtio_disk_rw>
    #else 
	sdcard_read_sector(b->data, b->sectorno);
	#endif
}
    802065a4:	60a2                	ld	ra,8(sp)
    802065a6:	6402                	ld	s0,0(sp)
    802065a8:	0141                	addi	sp,sp,16
    802065aa:	8082                	ret

00000000802065ac <disk_write>:

void disk_write(struct buf *b)
{
    802065ac:	1141                	addi	sp,sp,-16
    802065ae:	e406                	sd	ra,8(sp)
    802065b0:	e022                	sd	s0,0(sp)
    802065b2:	0800                	addi	s0,sp,16
    #ifdef QEMU
	virtio_disk_rw(b, 1);
    802065b4:	4585                	li	a1,1
    802065b6:	00002097          	auipc	ra,0x2
    802065ba:	0f4080e7          	jalr	244(ra) # 802086aa <virtio_disk_rw>
    #else 
	sdcard_write_sector(b->data, b->sectorno);
	#endif
}
    802065be:	60a2                	ld	ra,8(sp)
    802065c0:	6402                	ld	s0,0(sp)
    802065c2:	0141                	addi	sp,sp,16
    802065c4:	8082                	ret

00000000802065c6 <disk_intr>:

void disk_intr(void)
{
    802065c6:	1141                	addi	sp,sp,-16
    802065c8:	e406                	sd	ra,8(sp)
    802065ca:	e022                	sd	s0,0(sp)
    802065cc:	0800                	addi	s0,sp,16
    #ifdef QEMU
    virtio_disk_intr();
    802065ce:	00002097          	auipc	ra,0x2
    802065d2:	366080e7          	jalr	870(ra) # 80208934 <virtio_disk_intr>
    #else 
    dmac_intr(DMAC_CHANNEL0);
    #endif
}
    802065d6:	60a2                	ld	ra,8(sp)
    802065d8:	6402                	ld	s0,0(sp)
    802065da:	0141                	addi	sp,sp,16
    802065dc:	8082                	ret

00000000802065de <read_fat>:
/**
 * Read the FAT table content corresponded to the given cluster number.
 * @param   cluster     the number of cluster which you want to read its content in FAT table
 */
static uint32 read_fat(uint32 cluster)
{
    802065de:	1101                	addi	sp,sp,-32
    802065e0:	ec06                	sd	ra,24(sp)
    802065e2:	e822                	sd	s0,16(sp)
    802065e4:	e426                	sd	s1,8(sp)
    802065e6:	1000                	addi	s0,sp,32
    if (cluster >= FAT32_EOC) {
    802065e8:	100007b7          	lui	a5,0x10000
    802065ec:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
        return cluster;
    802065ee:	84aa                	mv	s1,a0
    if (cluster >= FAT32_EOC) {
    802065f0:	00a7ea63          	bltu	a5,a0,80206604 <read_fat+0x26>
    }
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    802065f4:	00027797          	auipc	a5,0x27
    802065f8:	43c7a783          	lw	a5,1084(a5) # 8022da30 <fat+0x8>
    802065fc:	2785                	addiw	a5,a5,1
        return 0;
    802065fe:	4481                	li	s1,0
    if (cluster > fat.data_clus_cnt + 1) {     // because cluster number starts at 2, not 0
    80206600:	00a7f863          	bgeu	a5,a0,80206610 <read_fat+0x32>
    // here should be a cache layer for FAT table, but not implemented yet.
    struct buf *b = bread(0, fat_sec);
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    brelse(b);
    return next_clus;
}
    80206604:	8526                	mv	a0,s1
    80206606:	60e2                	ld	ra,24(sp)
    80206608:	6442                	ld	s0,16(sp)
    8020660a:	64a2                	ld	s1,8(sp)
    8020660c:	6105                	addi	sp,sp,32
    8020660e:	8082                	ret
    80206610:	e04a                	sd	s2,0(sp)
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    80206612:	0025149b          	slliw	s1,a0,0x2
    80206616:	00027917          	auipc	s2,0x27
    8020661a:	41290913          	addi	s2,s2,1042 # 8022da28 <fat>
    8020661e:	01095783          	lhu	a5,16(s2)
    80206622:	02f4d7bb          	divuw	a5,s1,a5
    80206626:	01495583          	lhu	a1,20(s2)
    struct buf *b = bread(0, fat_sec);
    8020662a:	9dbd                	addw	a1,a1,a5
    8020662c:	4501                	li	a0,0
    8020662e:	ffffe097          	auipc	ra,0xffffe
    80206632:	938080e7          	jalr	-1736(ra) # 80203f66 <bread>
    return (cluster << 2) % fat.bpb.byts_per_sec;
    80206636:	01095783          	lhu	a5,16(s2)
    8020663a:	02f4f4bb          	remuw	s1,s1,a5
    uint32 next_clus = *(uint32 *)(b->data + fat_offset_of_clus(cluster));
    8020663e:	1482                	slli	s1,s1,0x20
    80206640:	9081                	srli	s1,s1,0x20
    80206642:	009507b3          	add	a5,a0,s1
    80206646:	4fa4                	lw	s1,88(a5)
    brelse(b);
    80206648:	ffffe097          	auipc	ra,0xffffe
    8020664c:	a4a080e7          	jalr	-1462(ra) # 80204092 <brelse>
    return next_clus;
    80206650:	6902                	ld	s2,0(sp)
    80206652:	bf4d                	j	80206604 <read_fat+0x26>

0000000080206654 <alloc_clus>:
        brelse(b);
    }
}

static uint32 alloc_clus(uint8 dev)
{
    80206654:	711d                	addi	sp,sp,-96
    80206656:	ec86                	sd	ra,88(sp)
    80206658:	e8a2                	sd	s0,80(sp)
    8020665a:	e4a6                	sd	s1,72(sp)
    8020665c:	e0ca                	sd	s2,64(sp)
    8020665e:	fc4e                	sd	s3,56(sp)
    80206660:	f852                	sd	s4,48(sp)
    80206662:	f456                	sd	s5,40(sp)
    80206664:	f05a                	sd	s6,32(sp)
    80206666:	ec5e                	sd	s7,24(sp)
    80206668:	e862                	sd	s8,16(sp)
    8020666a:	e466                	sd	s9,8(sp)
    8020666c:	1080                	addi	s0,sp,96
    // should we keep a free cluster list? instead of searching fat every time.
    struct buf *b;
    uint32 sec = fat.bpb.rsvd_sec_cnt;
    8020666e:	00027797          	auipc	a5,0x27
    80206672:	3ba78793          	addi	a5,a5,954 # 8022da28 <fat>
    80206676:	0147db83          	lhu	s7,20(a5)
    uint32 const ent_per_sec = fat.bpb.byts_per_sec / sizeof(uint32);
    8020667a:	0107d903          	lhu	s2,16(a5)
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    8020667e:	539c                	lw	a5,32(a5)
    80206680:	10078263          	beqz	a5,80206784 <alloc_clus+0x130>
    80206684:	0029591b          	srliw	s2,s2,0x2
    80206688:	0009099b          	sext.w	s3,s2
    8020668c:	4b01                	li	s6,0
        b = bread(dev, sec);
    8020668e:	00050a9b          	sext.w	s5,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    80206692:	4c01                	li	s8,0
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206694:	00027c97          	auipc	s9,0x27
    80206698:	394c8c93          	addi	s9,s9,916 # 8022da28 <fat>
    8020669c:	a0c9                	j	8020675e <alloc_clus+0x10a>
            if (((uint32 *)(b->data))[j] == 0) {
                ((uint32 *)(b->data))[j] = FAT32_EOC + 7;
    8020669e:	10000737          	lui	a4,0x10000
    802066a2:	177d                	addi	a4,a4,-1 # fffffff <_entry-0x70200001>
    802066a4:	c398                	sw	a4,0(a5)
                bwrite(b);
    802066a6:	8552                	mv	a0,s4
    802066a8:	ffffe097          	auipc	ra,0xffffe
    802066ac:	9ae080e7          	jalr	-1618(ra) # 80204056 <bwrite>
                brelse(b);
    802066b0:	8552                	mv	a0,s4
    802066b2:	ffffe097          	auipc	ra,0xffffe
    802066b6:	9e0080e7          	jalr	-1568(ra) # 80204092 <brelse>
                uint32 clus = i * ent_per_sec + j;
    802066ba:	0369093b          	mulw	s2,s2,s6
    802066be:	0099093b          	addw	s2,s2,s1
    802066c2:	00090a9b          	sext.w	s5,s2
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    802066c6:	00027717          	auipc	a4,0x27
    802066ca:	36270713          	addi	a4,a4,866 # 8022da28 <fat>
    802066ce:	01274783          	lbu	a5,18(a4)
    802066d2:	ffe9099b          	addiw	s3,s2,-2
    802066d6:	02f989bb          	mulw	s3,s3,a5
    802066da:	4318                	lw	a4,0(a4)
    802066dc:	00e989bb          	addw	s3,s3,a4
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    802066e0:	c7b1                	beqz	a5,8020672c <alloc_clus+0xd8>
    802066e2:	4901                	li	s2,0
    802066e4:	00027a17          	auipc	s4,0x27
    802066e8:	344a0a13          	addi	s4,s4,836 # 8022da28 <fat>
        b = bread(0, sec++);
    802066ec:	013905bb          	addw	a1,s2,s3
    802066f0:	4501                	li	a0,0
    802066f2:	ffffe097          	auipc	ra,0xffffe
    802066f6:	874080e7          	jalr	-1932(ra) # 80203f66 <bread>
    802066fa:	84aa                	mv	s1,a0
        memset(b->data, 0, BSIZE);
    802066fc:	20000613          	li	a2,512
    80206700:	4581                	li	a1,0
    80206702:	05850513          	addi	a0,a0,88
    80206706:	ffffa097          	auipc	ra,0xffffa
    8020670a:	084080e7          	jalr	132(ra) # 8020078a <memset>
        bwrite(b);
    8020670e:	8526                	mv	a0,s1
    80206710:	ffffe097          	auipc	ra,0xffffe
    80206714:	946080e7          	jalr	-1722(ra) # 80204056 <bwrite>
        brelse(b);
    80206718:	8526                	mv	a0,s1
    8020671a:	ffffe097          	auipc	ra,0xffffe
    8020671e:	978080e7          	jalr	-1672(ra) # 80204092 <brelse>
    for (int i = 0; i < fat.bpb.sec_per_clus; i++) {
    80206722:	2905                	addiw	s2,s2,1
    80206724:	012a4783          	lbu	a5,18(s4)
    80206728:	fcf942e3          	blt	s2,a5,802066ec <alloc_clus+0x98>
            }
        }
        brelse(b);
    }
    panic("no clusters");
}
    8020672c:	8556                	mv	a0,s5
    8020672e:	60e6                	ld	ra,88(sp)
    80206730:	6446                	ld	s0,80(sp)
    80206732:	64a6                	ld	s1,72(sp)
    80206734:	6906                	ld	s2,64(sp)
    80206736:	79e2                	ld	s3,56(sp)
    80206738:	7a42                	ld	s4,48(sp)
    8020673a:	7aa2                	ld	s5,40(sp)
    8020673c:	7b02                	ld	s6,32(sp)
    8020673e:	6be2                	ld	s7,24(sp)
    80206740:	6c42                	ld	s8,16(sp)
    80206742:	6ca2                	ld	s9,8(sp)
    80206744:	6125                	addi	sp,sp,96
    80206746:	8082                	ret
        brelse(b);
    80206748:	8552                	mv	a0,s4
    8020674a:	ffffe097          	auipc	ra,0xffffe
    8020674e:	948080e7          	jalr	-1720(ra) # 80204092 <brelse>
    for (uint32 i = 0; i < fat.bpb.fat_sz; i++, sec++) {
    80206752:	2b05                	addiw	s6,s6,1
    80206754:	2b85                	addiw	s7,s7,1
    80206756:	020ca783          	lw	a5,32(s9)
    8020675a:	02fb7563          	bgeu	s6,a5,80206784 <alloc_clus+0x130>
        b = bread(dev, sec);
    8020675e:	85de                	mv	a1,s7
    80206760:	8556                	mv	a0,s5
    80206762:	ffffe097          	auipc	ra,0xffffe
    80206766:	804080e7          	jalr	-2044(ra) # 80203f66 <bread>
    8020676a:	8a2a                	mv	s4,a0
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020676c:	fc098ee3          	beqz	s3,80206748 <alloc_clus+0xf4>
    80206770:	05850793          	addi	a5,a0,88
    80206774:	84e2                	mv	s1,s8
            if (((uint32 *)(b->data))[j] == 0) {
    80206776:	4398                	lw	a4,0(a5)
    80206778:	d31d                	beqz	a4,8020669e <alloc_clus+0x4a>
        for (uint32 j = 0; j < ent_per_sec; j++) {
    8020677a:	2485                	addiw	s1,s1,1
    8020677c:	0791                	addi	a5,a5,4
    8020677e:	fe999ce3          	bne	s3,s1,80206776 <alloc_clus+0x122>
    80206782:	b7d9                	j	80206748 <alloc_clus+0xf4>
    panic("no clusters");
    80206784:	00004517          	auipc	a0,0x4
    80206788:	4dc50513          	addi	a0,a0,1244 # 8020ac60 <etext+0xc60>
    8020678c:	ffffa097          	auipc	ra,0xffffa
    80206790:	9b8080e7          	jalr	-1608(ra) # 80200144 <panic>

0000000080206794 <write_fat>:
    if (cluster > fat.data_clus_cnt + 1) {
    80206794:	00027797          	auipc	a5,0x27
    80206798:	29c7a783          	lw	a5,668(a5) # 8022da30 <fat+0x8>
    8020679c:	2785                	addiw	a5,a5,1
    8020679e:	06a7e963          	bltu	a5,a0,80206810 <write_fat+0x7c>
{
    802067a2:	7179                	addi	sp,sp,-48
    802067a4:	f406                	sd	ra,40(sp)
    802067a6:	f022                	sd	s0,32(sp)
    802067a8:	ec26                	sd	s1,24(sp)
    802067aa:	e84a                	sd	s2,16(sp)
    802067ac:	e44e                	sd	s3,8(sp)
    802067ae:	e052                	sd	s4,0(sp)
    802067b0:	1800                	addi	s0,sp,48
    802067b2:	89ae                	mv	s3,a1
    return fat.bpb.rsvd_sec_cnt + (cluster << 2) / fat.bpb.byts_per_sec + fat.bpb.fat_sz * (fat_num - 1);
    802067b4:	0025149b          	slliw	s1,a0,0x2
    802067b8:	00027a17          	auipc	s4,0x27
    802067bc:	270a0a13          	addi	s4,s4,624 # 8022da28 <fat>
    802067c0:	010a5783          	lhu	a5,16(s4)
    802067c4:	02f4d7bb          	divuw	a5,s1,a5
    802067c8:	014a5583          	lhu	a1,20(s4)
    struct buf *b = bread(0, fat_sec);
    802067cc:	9dbd                	addw	a1,a1,a5
    802067ce:	4501                	li	a0,0
    802067d0:	ffffd097          	auipc	ra,0xffffd
    802067d4:	796080e7          	jalr	1942(ra) # 80203f66 <bread>
    802067d8:	892a                	mv	s2,a0
    return (cluster << 2) % fat.bpb.byts_per_sec;
    802067da:	010a5783          	lhu	a5,16(s4)
    802067de:	02f4f4bb          	remuw	s1,s1,a5
    *(uint32 *)(b->data + off) = content;
    802067e2:	1482                	slli	s1,s1,0x20
    802067e4:	9081                	srli	s1,s1,0x20
    802067e6:	94aa                	add	s1,s1,a0
    802067e8:	0534ac23          	sw	s3,88(s1)
    bwrite(b);
    802067ec:	ffffe097          	auipc	ra,0xffffe
    802067f0:	86a080e7          	jalr	-1942(ra) # 80204056 <bwrite>
    brelse(b);
    802067f4:	854a                	mv	a0,s2
    802067f6:	ffffe097          	auipc	ra,0xffffe
    802067fa:	89c080e7          	jalr	-1892(ra) # 80204092 <brelse>
    return 0;
    802067fe:	4501                	li	a0,0
}
    80206800:	70a2                	ld	ra,40(sp)
    80206802:	7402                	ld	s0,32(sp)
    80206804:	64e2                	ld	s1,24(sp)
    80206806:	6942                	ld	s2,16(sp)
    80206808:	69a2                	ld	s3,8(sp)
    8020680a:	6a02                	ld	s4,0(sp)
    8020680c:	6145                	addi	sp,sp,48
    8020680e:	8082                	ret
        return -1;
    80206810:	557d                	li	a0,-1
}
    80206812:	8082                	ret

0000000080206814 <reloc_clus>:
 * @param   off         the offset from the beginning of the relative file
 * @param   alloc       whether alloc new cluster when meeting end of FAT chains
 * @return              the offset from the new cur_clus
 */
static int reloc_clus(struct dirent *entry, uint off, int alloc)
{
    80206814:	715d                	addi	sp,sp,-80
    80206816:	e486                	sd	ra,72(sp)
    80206818:	e0a2                	sd	s0,64(sp)
    8020681a:	fc26                	sd	s1,56(sp)
    8020681c:	f84a                	sd	s2,48(sp)
    8020681e:	f44e                	sd	s3,40(sp)
    80206820:	f052                	sd	s4,32(sp)
    80206822:	e45e                	sd	s7,8(sp)
    80206824:	0880                	addi	s0,sp,80
    80206826:	84aa                	mv	s1,a0
    80206828:	8a2e                	mv	s4,a1
    int clus_num = off / fat.byts_per_clus;
    8020682a:	00027b97          	auipc	s7,0x27
    8020682e:	20abab83          	lw	s7,522(s7) # 8022da34 <fat+0xc>
    80206832:	0375d9bb          	divuw	s3,a1,s7
    while (clus_num > entry->clus_cnt) {
    80206836:	11052703          	lw	a4,272(a0)
    8020683a:	07377b63          	bgeu	a4,s3,802068b0 <reloc_clus+0x9c>
    8020683e:	ec56                	sd	s5,24(sp)
    80206840:	e85a                	sd	s6,16(sp)
    80206842:	8b32                	mv	s6,a2
        int clus = read_fat(entry->cur_clus);
        if (clus >= FAT32_EOC) {
    80206844:	10000ab7          	lui	s5,0x10000
    80206848:	1add                	addi	s5,s5,-9 # ffffff7 <_entry-0x70200009>
    8020684a:	a81d                	j	80206880 <reloc_clus+0x6c>
            if (alloc) {
                clus = alloc_clus(entry->dev);
    8020684c:	1144c503          	lbu	a0,276(s1)
    80206850:	00000097          	auipc	ra,0x0
    80206854:	e04080e7          	jalr	-508(ra) # 80206654 <alloc_clus>
    80206858:	0005091b          	sext.w	s2,a0
                write_fat(entry->cur_clus, clus);
    8020685c:	85ca                	mv	a1,s2
    8020685e:	10c4a503          	lw	a0,268(s1)
    80206862:	00000097          	auipc	ra,0x0
    80206866:	f32080e7          	jalr	-206(ra) # 80206794 <write_fat>
                entry->cur_clus = entry->first_clus;
                entry->clus_cnt = 0;
                return -1;
            }
        }
        entry->cur_clus = clus;
    8020686a:	1124a623          	sw	s2,268(s1)
        entry->clus_cnt++;
    8020686e:	1104a783          	lw	a5,272(s1)
    80206872:	2785                	addiw	a5,a5,1
    80206874:	0007871b          	sext.w	a4,a5
    80206878:	10f4a823          	sw	a5,272(s1)
    while (clus_num > entry->clus_cnt) {
    8020687c:	03377863          	bgeu	a4,s3,802068ac <reloc_clus+0x98>
        int clus = read_fat(entry->cur_clus);
    80206880:	10c4a503          	lw	a0,268(s1)
    80206884:	00000097          	auipc	ra,0x0
    80206888:	d5a080e7          	jalr	-678(ra) # 802065de <read_fat>
    8020688c:	0005091b          	sext.w	s2,a0
        if (clus >= FAT32_EOC) {
    80206890:	fd2adde3          	bge	s5,s2,8020686a <reloc_clus+0x56>
            if (alloc) {
    80206894:	fa0b1ce3          	bnez	s6,8020684c <reloc_clus+0x38>
                entry->cur_clus = entry->first_clus;
    80206898:	1044a783          	lw	a5,260(s1)
    8020689c:	10f4a623          	sw	a5,268(s1)
                entry->clus_cnt = 0;
    802068a0:	1004a823          	sw	zero,272(s1)
                return -1;
    802068a4:	557d                	li	a0,-1
    802068a6:	6ae2                	ld	s5,24(sp)
    802068a8:	6b42                	ld	s6,16(sp)
    802068aa:	a891                	j	802068fe <reloc_clus+0xea>
    802068ac:	6ae2                	ld	s5,24(sp)
    802068ae:	6b42                	ld	s6,16(sp)
    }
    if (clus_num < entry->clus_cnt) {
    802068b0:	04e9f163          	bgeu	s3,a4,802068f2 <reloc_clus+0xde>
        entry->cur_clus = entry->first_clus;
    802068b4:	1044a783          	lw	a5,260(s1)
    802068b8:	10f4a623          	sw	a5,268(s1)
        entry->clus_cnt = 0;
    802068bc:	1004a823          	sw	zero,272(s1)
        while (entry->clus_cnt < clus_num) {
    802068c0:	037a6963          	bltu	s4,s7,802068f2 <reloc_clus+0xde>
            entry->cur_clus = read_fat(entry->cur_clus);
            if (entry->cur_clus >= FAT32_EOC) {
    802068c4:	10000937          	lui	s2,0x10000
    802068c8:	195d                	addi	s2,s2,-9 # ffffff7 <_entry-0x70200009>
            entry->cur_clus = read_fat(entry->cur_clus);
    802068ca:	10c4a503          	lw	a0,268(s1)
    802068ce:	00000097          	auipc	ra,0x0
    802068d2:	d10080e7          	jalr	-752(ra) # 802065de <read_fat>
    802068d6:	2501                	sext.w	a0,a0
    802068d8:	10a4a623          	sw	a0,268(s1)
            if (entry->cur_clus >= FAT32_EOC) {
    802068dc:	02a96a63          	bltu	s2,a0,80206910 <reloc_clus+0xfc>
                panic("reloc_clus");
            }
            entry->clus_cnt++;
    802068e0:	1104a783          	lw	a5,272(s1)
    802068e4:	2785                	addiw	a5,a5,1
    802068e6:	0007871b          	sext.w	a4,a5
    802068ea:	10f4a823          	sw	a5,272(s1)
        while (entry->clus_cnt < clus_num) {
    802068ee:	fd376ee3          	bltu	a4,s3,802068ca <reloc_clus+0xb6>
        }
    }
    return off % fat.byts_per_clus;
    802068f2:	00027797          	auipc	a5,0x27
    802068f6:	1427a783          	lw	a5,322(a5) # 8022da34 <fat+0xc>
    802068fa:	02fa753b          	remuw	a0,s4,a5
}
    802068fe:	60a6                	ld	ra,72(sp)
    80206900:	6406                	ld	s0,64(sp)
    80206902:	74e2                	ld	s1,56(sp)
    80206904:	7942                	ld	s2,48(sp)
    80206906:	79a2                	ld	s3,40(sp)
    80206908:	7a02                	ld	s4,32(sp)
    8020690a:	6ba2                	ld	s7,8(sp)
    8020690c:	6161                	addi	sp,sp,80
    8020690e:	8082                	ret
    80206910:	ec56                	sd	s5,24(sp)
    80206912:	e85a                	sd	s6,16(sp)
                panic("reloc_clus");
    80206914:	00004517          	auipc	a0,0x4
    80206918:	35c50513          	addi	a0,a0,860 # 8020ac70 <etext+0xc70>
    8020691c:	ffffa097          	auipc	ra,0xffffa
    80206920:	828080e7          	jalr	-2008(ra) # 80200144 <panic>

0000000080206924 <rw_clus>:
{
    80206924:	7119                	addi	sp,sp,-128
    80206926:	fc86                	sd	ra,120(sp)
    80206928:	f8a2                	sd	s0,112(sp)
    8020692a:	e0da                	sd	s6,64(sp)
    8020692c:	f862                	sd	s8,48(sp)
    8020692e:	0100                	addi	s0,sp,128
    80206930:	f8c43423          	sd	a2,-120(s0)
    80206934:	8b36                	mv	s6,a3
    80206936:	8c3e                	mv	s8,a5
    if (off + n > fat.byts_per_clus)
    80206938:	00f706bb          	addw	a3,a4,a5
    8020693c:	00027797          	auipc	a5,0x27
    80206940:	0f87a783          	lw	a5,248(a5) # 8022da34 <fat+0xc>
    80206944:	04d7ea63          	bltu	a5,a3,80206998 <rw_clus+0x74>
    80206948:	ecce                	sd	s3,88(sp)
    8020694a:	e8d2                	sd	s4,80(sp)
    8020694c:	e4d6                	sd	s5,72(sp)
    8020694e:	f466                	sd	s9,40(sp)
    80206950:	8cae                	mv	s9,a1
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206952:	00027797          	auipc	a5,0x27
    80206956:	0d678793          	addi	a5,a5,214 # 8022da28 <fat>
    8020695a:	0107d683          	lhu	a3,16(a5)
    return ((cluster - 2) * fat.bpb.sec_per_clus) + fat.first_data_sec;
    8020695e:	ffe5099b          	addiw	s3,a0,-2
    80206962:	0127c603          	lbu	a2,18(a5)
    80206966:	02c989bb          	mulw	s3,s3,a2
    8020696a:	439c                	lw	a5,0(a5)
    8020696c:	00f989bb          	addw	s3,s3,a5
    uint sec = first_sec_of_clus(cluster) + off / fat.bpb.byts_per_sec;
    80206970:	02d757bb          	divuw	a5,a4,a3
    80206974:	00f989bb          	addw	s3,s3,a5
    off = off % fat.bpb.byts_per_sec;
    80206978:	02d7773b          	remuw	a4,a4,a3
    8020697c:	00070a9b          	sext.w	s5,a4
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206980:	100c0763          	beqz	s8,80206a8e <rw_clus+0x16a>
    80206984:	f4a6                	sd	s1,104(sp)
    80206986:	f0ca                	sd	s2,96(sp)
    80206988:	fc5e                	sd	s7,56(sp)
    8020698a:	f06a                	sd	s10,32(sp)
    8020698c:	ec6e                	sd	s11,24(sp)
    8020698e:	4a01                	li	s4,0
        m = BSIZE - off % BSIZE;
    80206990:	20000d93          	li	s11,512
        if (bad == -1) {
    80206994:	5d7d                	li	s10,-1
    80206996:	a89d                	j	80206a0c <rw_clus+0xe8>
    80206998:	f4a6                	sd	s1,104(sp)
    8020699a:	f0ca                	sd	s2,96(sp)
    8020699c:	ecce                	sd	s3,88(sp)
    8020699e:	e8d2                	sd	s4,80(sp)
    802069a0:	e4d6                	sd	s5,72(sp)
    802069a2:	fc5e                	sd	s7,56(sp)
    802069a4:	f466                	sd	s9,40(sp)
    802069a6:	f06a                	sd	s10,32(sp)
    802069a8:	ec6e                	sd	s11,24(sp)
        panic("offset out of range");
    802069aa:	00004517          	auipc	a0,0x4
    802069ae:	2d650513          	addi	a0,a0,726 # 8020ac80 <etext+0xc80>
    802069b2:	ffff9097          	auipc	ra,0xffff9
    802069b6:	792080e7          	jalr	1938(ra) # 80200144 <panic>
                bwrite(bp);
    802069ba:	854a                	mv	a0,s2
    802069bc:	ffffd097          	auipc	ra,0xffffd
    802069c0:	69a080e7          	jalr	1690(ra) # 80204056 <bwrite>
        brelse(bp);
    802069c4:	854a                	mv	a0,s2
    802069c6:	ffffd097          	auipc	ra,0xffffd
    802069ca:	6cc080e7          	jalr	1740(ra) # 80204092 <brelse>
        if (bad == -1) {
    802069ce:	a02d                	j	802069f8 <rw_clus+0xd4>
            bad = either_copyout(user, data, bp->data + (off % BSIZE), m);
    802069d0:	05890613          	addi	a2,s2,88
    802069d4:	1682                	slli	a3,a3,0x20
    802069d6:	9281                	srli	a3,a3,0x20
    802069d8:	963a                	add	a2,a2,a4
    802069da:	85da                	mv	a1,s6
    802069dc:	f8843503          	ld	a0,-120(s0)
    802069e0:	ffffc097          	auipc	ra,0xffffc
    802069e4:	da0080e7          	jalr	-608(ra) # 80202780 <either_copyout>
    802069e8:	8baa                	mv	s7,a0
        brelse(bp);
    802069ea:	854a                	mv	a0,s2
    802069ec:	ffffd097          	auipc	ra,0xffffd
    802069f0:	6a6080e7          	jalr	1702(ra) # 80204092 <brelse>
        if (bad == -1) {
    802069f4:	09ab8f63          	beq	s7,s10,80206a92 <rw_clus+0x16e>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    802069f8:	01448a3b          	addw	s4,s1,s4
    802069fc:	01548abb          	addw	s5,s1,s5
    80206a00:	1482                	slli	s1,s1,0x20
    80206a02:	9081                	srli	s1,s1,0x20
    80206a04:	9b26                	add	s6,s6,s1
    80206a06:	2985                	addiw	s3,s3,1
    80206a08:	078a7d63          	bgeu	s4,s8,80206a82 <rw_clus+0x15e>
        bp = bread(0, sec);
    80206a0c:	85ce                	mv	a1,s3
    80206a0e:	4501                	li	a0,0
    80206a10:	ffffd097          	auipc	ra,0xffffd
    80206a14:	556080e7          	jalr	1366(ra) # 80203f66 <bread>
    80206a18:	892a                	mv	s2,a0
        m = BSIZE - off % BSIZE;
    80206a1a:	1ffaf713          	andi	a4,s5,511
        if (n - tot < m) {
    80206a1e:	414c07bb          	subw	a5,s8,s4
        m = BSIZE - off % BSIZE;
    80206a22:	40ed863b          	subw	a2,s11,a4
        if (n - tot < m) {
    80206a26:	86be                	mv	a3,a5
    80206a28:	2781                	sext.w	a5,a5
    80206a2a:	0006059b          	sext.w	a1,a2
    80206a2e:	00f5f363          	bgeu	a1,a5,80206a34 <rw_clus+0x110>
    80206a32:	86b2                	mv	a3,a2
    80206a34:	0006849b          	sext.w	s1,a3
        if (write) {
    80206a38:	f80c8ce3          	beqz	s9,802069d0 <rw_clus+0xac>
            if ((bad = either_copyin(bp->data + (off % BSIZE), user, data, m)) != -1) {
    80206a3c:	05890513          	addi	a0,s2,88
    80206a40:	1682                	slli	a3,a3,0x20
    80206a42:	9281                	srli	a3,a3,0x20
    80206a44:	865a                	mv	a2,s6
    80206a46:	f8843583          	ld	a1,-120(s0)
    80206a4a:	953a                	add	a0,a0,a4
    80206a4c:	ffffc097          	auipc	ra,0xffffc
    80206a50:	d6a080e7          	jalr	-662(ra) # 802027b6 <either_copyin>
    80206a54:	f7a513e3          	bne	a0,s10,802069ba <rw_clus+0x96>
        brelse(bp);
    80206a58:	854a                	mv	a0,s2
    80206a5a:	ffffd097          	auipc	ra,0xffffd
    80206a5e:	638080e7          	jalr	1592(ra) # 80204092 <brelse>
    80206a62:	74a6                	ld	s1,104(sp)
    80206a64:	7906                	ld	s2,96(sp)
    80206a66:	7be2                	ld	s7,56(sp)
    80206a68:	7d02                	ld	s10,32(sp)
    80206a6a:	6de2                	ld	s11,24(sp)
}
    80206a6c:	8552                	mv	a0,s4
    80206a6e:	69e6                	ld	s3,88(sp)
    80206a70:	6a46                	ld	s4,80(sp)
    80206a72:	6aa6                	ld	s5,72(sp)
    80206a74:	7ca2                	ld	s9,40(sp)
    80206a76:	70e6                	ld	ra,120(sp)
    80206a78:	7446                	ld	s0,112(sp)
    80206a7a:	6b06                	ld	s6,64(sp)
    80206a7c:	7c42                	ld	s8,48(sp)
    80206a7e:	6109                	addi	sp,sp,128
    80206a80:	8082                	ret
    80206a82:	74a6                	ld	s1,104(sp)
    80206a84:	7906                	ld	s2,96(sp)
    80206a86:	7be2                	ld	s7,56(sp)
    80206a88:	7d02                	ld	s10,32(sp)
    80206a8a:	6de2                	ld	s11,24(sp)
    80206a8c:	b7c5                	j	80206a6c <rw_clus+0x148>
    for (tot = 0; tot < n; tot += m, off += m, data += m, sec++) {
    80206a8e:	8a62                	mv	s4,s8
    80206a90:	bff1                	j	80206a6c <rw_clus+0x148>
    80206a92:	74a6                	ld	s1,104(sp)
    80206a94:	7906                	ld	s2,96(sp)
    80206a96:	7be2                	ld	s7,56(sp)
    80206a98:	7d02                	ld	s10,32(sp)
    80206a9a:	6de2                	ld	s11,24(sp)
    80206a9c:	bfc1                	j	80206a6c <rw_clus+0x148>

0000000080206a9e <eget>:
// by their whole path. But when parsing a path, we open all the directories through it, 
// which forms a linked list from the final file to the root. Thus, we use the "parent" pointer 
// to recognize whether an entry with the "name" as given is really the file we want in the right path.
// Should never get root by eget, it's easy to understand.
static struct dirent *eget(struct dirent *parent, char *name)
{
    80206a9e:	7139                	addi	sp,sp,-64
    80206aa0:	fc06                	sd	ra,56(sp)
    80206aa2:	f822                	sd	s0,48(sp)
    80206aa4:	f426                	sd	s1,40(sp)
    80206aa6:	e852                	sd	s4,16(sp)
    80206aa8:	e456                	sd	s5,8(sp)
    80206aaa:	0080                	addi	s0,sp,64
    80206aac:	8a2a                	mv	s4,a0
    80206aae:	8aae                	mv	s5,a1
    struct dirent *ep;
    acquire(&ecache.lock);
    80206ab0:	00027517          	auipc	a0,0x27
    80206ab4:	10850513          	addi	a0,a0,264 # 8022dbb8 <ecache>
    80206ab8:	ffffa097          	auipc	ra,0xffffa
    80206abc:	c36080e7          	jalr	-970(ra) # 802006ee <acquire>
    if (name) {
    80206ac0:	080a8163          	beqz	s5,80206b42 <eget+0xa4>
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206ac4:	00027497          	auipc	s1,0x27
    80206ac8:	0b44b483          	ld	s1,180(s1) # 8022db78 <root+0x128>
    80206acc:	00027797          	auipc	a5,0x27
    80206ad0:	f8478793          	addi	a5,a5,-124 # 8022da50 <root>
    80206ad4:	06f48763          	beq	s1,a5,80206b42 <eget+0xa4>
    80206ad8:	f04a                	sd	s2,32(sp)
    80206ada:	ec4e                	sd	s3,24(sp)
            if (ep->valid == 1 && ep->parent == parent
    80206adc:	4905                	li	s2,1
        for (ep = root.next; ep != &root; ep = ep->next) {          // LRU algo
    80206ade:	89be                	mv	s3,a5
    80206ae0:	a029                	j	80206aea <eget+0x4c>
    80206ae2:	1284b483          	ld	s1,296(s1)
    80206ae6:	05348c63          	beq	s1,s3,80206b3e <eget+0xa0>
            if (ep->valid == 1 && ep->parent == parent
    80206aea:	11649783          	lh	a5,278(s1)
    80206aee:	ff279ae3          	bne	a5,s2,80206ae2 <eget+0x44>
    80206af2:	1204b783          	ld	a5,288(s1)
    80206af6:	ff4796e3          	bne	a5,s4,80206ae2 <eget+0x44>
                && strncmp(ep->filename, name, FAT32_MAX_FILENAME) == 0) {
    80206afa:	0ff00613          	li	a2,255
    80206afe:	85d6                	mv	a1,s5
    80206b00:	8526                	mv	a0,s1
    80206b02:	ffffa097          	auipc	ra,0xffffa
    80206b06:	d60080e7          	jalr	-672(ra) # 80200862 <strncmp>
    80206b0a:	fd61                	bnez	a0,80206ae2 <eget+0x44>
                if (ep->ref++ == 0) {
    80206b0c:	1184a783          	lw	a5,280(s1)
    80206b10:	0017871b          	addiw	a4,a5,1
    80206b14:	10e4ac23          	sw	a4,280(s1)
    80206b18:	eb81                	bnez	a5,80206b28 <eget+0x8a>
                    ep->parent->ref++;
    80206b1a:	1204b703          	ld	a4,288(s1)
    80206b1e:	11872783          	lw	a5,280(a4)
    80206b22:	2785                	addiw	a5,a5,1
    80206b24:	10f72c23          	sw	a5,280(a4)
                }
                release(&ecache.lock);
    80206b28:	00027517          	auipc	a0,0x27
    80206b2c:	09050513          	addi	a0,a0,144 # 8022dbb8 <ecache>
    80206b30:	ffffa097          	auipc	ra,0xffffa
    80206b34:	c12080e7          	jalr	-1006(ra) # 80200742 <release>
                // edup(ep->parent);
                return ep;
    80206b38:	7902                	ld	s2,32(sp)
    80206b3a:	69e2                	ld	s3,24(sp)
    80206b3c:	a0a5                	j	80206ba4 <eget+0x106>
    80206b3e:	7902                	ld	s2,32(sp)
    80206b40:	69e2                	ld	s3,24(sp)
            }
        }
    }
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206b42:	00027497          	auipc	s1,0x27
    80206b46:	03e4b483          	ld	s1,62(s1) # 8022db80 <root+0x130>
    80206b4a:	00027797          	auipc	a5,0x27
    80206b4e:	f0678793          	addi	a5,a5,-250 # 8022da50 <root>
    80206b52:	00f48a63          	beq	s1,a5,80206b66 <eget+0xc8>
    80206b56:	873e                	mv	a4,a5
        if (ep->ref == 0) {
    80206b58:	1184a783          	lw	a5,280(s1)
    80206b5c:	cf99                	beqz	a5,80206b7a <eget+0xdc>
    for (ep = root.prev; ep != &root; ep = ep->prev) {              // LRU algo
    80206b5e:	1304b483          	ld	s1,304(s1)
    80206b62:	fee49be3          	bne	s1,a4,80206b58 <eget+0xba>
    80206b66:	f04a                	sd	s2,32(sp)
    80206b68:	ec4e                	sd	s3,24(sp)
            ep->dirty = 0;
            release(&ecache.lock);
            return ep;
        }
    }
    panic("eget: insufficient ecache");
    80206b6a:	00004517          	auipc	a0,0x4
    80206b6e:	12e50513          	addi	a0,a0,302 # 8020ac98 <etext+0xc98>
    80206b72:	ffff9097          	auipc	ra,0xffff9
    80206b76:	5d2080e7          	jalr	1490(ra) # 80200144 <panic>
            ep->ref = 1;
    80206b7a:	4785                	li	a5,1
    80206b7c:	10f4ac23          	sw	a5,280(s1)
            ep->dev = parent->dev;
    80206b80:	114a4783          	lbu	a5,276(s4)
    80206b84:	10f48a23          	sb	a5,276(s1)
            ep->off = 0;
    80206b88:	1004ae23          	sw	zero,284(s1)
            ep->valid = 0;
    80206b8c:	10049b23          	sh	zero,278(s1)
            ep->dirty = 0;
    80206b90:	10048aa3          	sb	zero,277(s1)
            release(&ecache.lock);
    80206b94:	00027517          	auipc	a0,0x27
    80206b98:	02450513          	addi	a0,a0,36 # 8022dbb8 <ecache>
    80206b9c:	ffffa097          	auipc	ra,0xffffa
    80206ba0:	ba6080e7          	jalr	-1114(ra) # 80200742 <release>
    return 0;
}
    80206ba4:	8526                	mv	a0,s1
    80206ba6:	70e2                	ld	ra,56(sp)
    80206ba8:	7442                	ld	s0,48(sp)
    80206baa:	74a2                	ld	s1,40(sp)
    80206bac:	6a42                	ld	s4,16(sp)
    80206bae:	6aa2                	ld	s5,8(sp)
    80206bb0:	6121                	addi	sp,sp,64
    80206bb2:	8082                	ret

0000000080206bb4 <read_entry_name>:
 * @param   buffer      pointer to the array that stores the name
 * @param   raw_entry   pointer to the entry in a sector buffer
 * @param   islong      if non-zero, read as l-n-e, otherwise s-n-e.
 */
static void read_entry_name(char *buffer, union dentry *d)
{
    80206bb4:	7139                	addi	sp,sp,-64
    80206bb6:	fc06                	sd	ra,56(sp)
    80206bb8:	f822                	sd	s0,48(sp)
    80206bba:	f426                	sd	s1,40(sp)
    80206bbc:	f04a                	sd	s2,32(sp)
    80206bbe:	0080                	addi	s0,sp,64
    80206bc0:	84aa                	mv	s1,a0
    80206bc2:	892e                	mv	s2,a1
    if (d->lne.attr == ATTR_LONG_NAME) {                       // long entry branch
    80206bc4:	00b5c703          	lbu	a4,11(a1)
    80206bc8:	47bd                	li	a5,15
    80206bca:	08f70463          	beq	a4,a5,80206c52 <read_entry_name+0x9e>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
        buffer += NELEM(d->lne.name2);
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    } else {
        // assert: only "." and ".." will enter this branch
        memset(buffer, 0, CHAR_SHORT_NAME + 2); // plus '.' and '\0'
    80206bce:	4635                	li	a2,13
    80206bd0:	4581                	li	a1,0
    80206bd2:	ffffa097          	auipc	ra,0xffffa
    80206bd6:	bb8080e7          	jalr	-1096(ra) # 8020078a <memset>
        int i;
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206bda:	00094703          	lbu	a4,0(s2)
    80206bde:	02000793          	li	a5,32
    80206be2:	0af70d63          	beq	a4,a5,80206c9c <read_entry_name+0xe8>
    80206be6:	4785                	li	a5,1
    80206be8:	02000613          	li	a2,32
    80206bec:	45a5                	li	a1,9
            buffer[i] = d->sne.name[i];
    80206bee:	00f486b3          	add	a3,s1,a5
    80206bf2:	fee68fa3          	sb	a4,-1(a3) # 1fff <_entry-0x801fe001>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206bf6:	0007869b          	sext.w	a3,a5
    80206bfa:	00f90733          	add	a4,s2,a5
    80206bfe:	00074703          	lbu	a4,0(a4)
    80206c02:	00c70563          	beq	a4,a2,80206c0c <read_entry_name+0x58>
    80206c06:	0785                	addi	a5,a5,1
    80206c08:	feb793e3          	bne	a5,a1,80206bee <read_entry_name+0x3a>
        }
        if (d->sne.name[8] != ' ') {
    80206c0c:	00894703          	lbu	a4,8(s2)
    80206c10:	02000793          	li	a5,32
    80206c14:	00f70963          	beq	a4,a5,80206c26 <read_entry_name+0x72>
            buffer[i++] = '.';
    80206c18:	00d487b3          	add	a5,s1,a3
    80206c1c:	02e00713          	li	a4,46
    80206c20:	00e78023          	sb	a4,0(a5)
    80206c24:	2685                	addiw	a3,a3,1
        }
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206c26:	00890793          	addi	a5,s2,8
    80206c2a:	94b6                	add	s1,s1,a3
    80206c2c:	092d                	addi	s2,s2,11
            if (d->sne.name[j] == ' ') { break; }
    80206c2e:	02000693          	li	a3,32
    80206c32:	0007c703          	lbu	a4,0(a5)
    80206c36:	00d70863          	beq	a4,a3,80206c46 <read_entry_name+0x92>
            buffer[i] = d->sne.name[j];
    80206c3a:	00e48023          	sb	a4,0(s1)
        for (int j = 8; j < CHAR_SHORT_NAME; j++, i++) {
    80206c3e:	0785                	addi	a5,a5,1
    80206c40:	0485                	addi	s1,s1,1
    80206c42:	ff2798e3          	bne	a5,s2,80206c32 <read_entry_name+0x7e>
        }
    }
}
    80206c46:	70e2                	ld	ra,56(sp)
    80206c48:	7442                	ld	s0,48(sp)
    80206c4a:	74a2                	ld	s1,40(sp)
    80206c4c:	7902                	ld	s2,32(sp)
    80206c4e:	6121                	addi	sp,sp,64
    80206c50:	8082                	ret
    80206c52:	ec4e                	sd	s3,24(sp)
        memmove(temp, d->lne.name1, sizeof(temp));
    80206c54:	4629                	li	a2,10
    80206c56:	0585                	addi	a1,a1,1
    80206c58:	fc040993          	addi	s3,s0,-64
    80206c5c:	854e                	mv	a0,s3
    80206c5e:	ffffa097          	auipc	ra,0xffffa
    80206c62:	b88080e7          	jalr	-1144(ra) # 802007e6 <memmove>
        snstr(buffer, temp, NELEM(d->lne.name1));
    80206c66:	4615                	li	a2,5
    80206c68:	85ce                	mv	a1,s3
    80206c6a:	8526                	mv	a0,s1
    80206c6c:	ffffa097          	auipc	ra,0xffffa
    80206c70:	cf6080e7          	jalr	-778(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name2, NELEM(d->lne.name2));
    80206c74:	4619                	li	a2,6
    80206c76:	00e90593          	addi	a1,s2,14
    80206c7a:	00548513          	addi	a0,s1,5
    80206c7e:	ffffa097          	auipc	ra,0xffffa
    80206c82:	ce4080e7          	jalr	-796(ra) # 80200962 <snstr>
        snstr(buffer, d->lne.name3, NELEM(d->lne.name3));
    80206c86:	4609                	li	a2,2
    80206c88:	01c90593          	addi	a1,s2,28
    80206c8c:	00b48513          	addi	a0,s1,11
    80206c90:	ffffa097          	auipc	ra,0xffffa
    80206c94:	cd2080e7          	jalr	-814(ra) # 80200962 <snstr>
    80206c98:	69e2                	ld	s3,24(sp)
    80206c9a:	b775                	j	80206c46 <read_entry_name+0x92>
        for (i = 0; d->sne.name[i] != ' ' && i < 8; i++) {
    80206c9c:	4681                	li	a3,0
    80206c9e:	b7bd                	j	80206c0c <read_entry_name+0x58>

0000000080206ca0 <fat32_init>:
{
    80206ca0:	7139                	addi	sp,sp,-64
    80206ca2:	fc06                	sd	ra,56(sp)
    80206ca4:	f822                	sd	s0,48(sp)
    80206ca6:	f426                	sd	s1,40(sp)
    80206ca8:	f04a                	sd	s2,32(sp)
    80206caa:	ec4e                	sd	s3,24(sp)
    80206cac:	e852                	sd	s4,16(sp)
    80206cae:	e456                	sd	s5,8(sp)
    80206cb0:	0080                	addi	s0,sp,64
    struct buf *b = bread(0, 0);
    80206cb2:	4581                	li	a1,0
    80206cb4:	4501                	li	a0,0
    80206cb6:	ffffd097          	auipc	ra,0xffffd
    80206cba:	2b0080e7          	jalr	688(ra) # 80203f66 <bread>
    80206cbe:	892a                	mv	s2,a0
    if (strncmp((char const*)(b->data + 82), "FAT32", 5))
    80206cc0:	4615                	li	a2,5
    80206cc2:	00004597          	auipc	a1,0x4
    80206cc6:	ff658593          	addi	a1,a1,-10 # 8020acb8 <etext+0xcb8>
    80206cca:	0aa50513          	addi	a0,a0,170
    80206cce:	ffffa097          	auipc	ra,0xffffa
    80206cd2:	b94080e7          	jalr	-1132(ra) # 80200862 <strncmp>
    80206cd6:	16051863          	bnez	a0,80206e46 <fat32_init+0x1a6>
    memmove(&fat.bpb.byts_per_sec, b->data + 11, 2);            // avoid misaligned load on k210
    80206cda:	00027497          	auipc	s1,0x27
    80206cde:	d4e48493          	addi	s1,s1,-690 # 8022da28 <fat>
    80206ce2:	4609                	li	a2,2
    80206ce4:	06390593          	addi	a1,s2,99
    80206ce8:	00027517          	auipc	a0,0x27
    80206cec:	d5050513          	addi	a0,a0,-688 # 8022da38 <fat+0x10>
    80206cf0:	ffffa097          	auipc	ra,0xffffa
    80206cf4:	af6080e7          	jalr	-1290(ra) # 802007e6 <memmove>
    fat.bpb.sec_per_clus = *(b->data + 13);
    80206cf8:	06594683          	lbu	a3,101(s2)
    80206cfc:	00d48923          	sb	a3,18(s1)
    fat.bpb.rsvd_sec_cnt = *(uint16 *)(b->data + 14);
    80206d00:	06695603          	lhu	a2,102(s2)
    80206d04:	00c49a23          	sh	a2,20(s1)
    fat.bpb.fat_cnt = *(b->data + 16);
    80206d08:	06894703          	lbu	a4,104(s2)
    80206d0c:	00e48b23          	sb	a4,22(s1)
    fat.bpb.hidd_sec = *(uint32 *)(b->data + 28);
    80206d10:	07492783          	lw	a5,116(s2)
    80206d14:	cc9c                	sw	a5,24(s1)
    fat.bpb.tot_sec = *(uint32 *)(b->data + 32);
    80206d16:	07892783          	lw	a5,120(s2)
    80206d1a:	ccdc                	sw	a5,28(s1)
    fat.bpb.fat_sz = *(uint32 *)(b->data + 36);
    80206d1c:	07c92583          	lw	a1,124(s2)
    80206d20:	d08c                	sw	a1,32(s1)
    fat.bpb.root_clus = *(uint32 *)(b->data + 44);
    80206d22:	08492503          	lw	a0,132(s2)
    80206d26:	d0c8                	sw	a0,36(s1)
    fat.first_data_sec = fat.bpb.rsvd_sec_cnt + fat.bpb.fat_cnt * fat.bpb.fat_sz;
    80206d28:	02b7073b          	mulw	a4,a4,a1
    80206d2c:	9f31                	addw	a4,a4,a2
    80206d2e:	c098                	sw	a4,0(s1)
    fat.data_sec_cnt = fat.bpb.tot_sec - fat.first_data_sec;
    80206d30:	9f99                	subw	a5,a5,a4
    80206d32:	c0dc                	sw	a5,4(s1)
    fat.data_clus_cnt = fat.data_sec_cnt / fat.bpb.sec_per_clus;
    80206d34:	02d7d7bb          	divuw	a5,a5,a3
    80206d38:	c49c                	sw	a5,8(s1)
    fat.byts_per_clus = fat.bpb.sec_per_clus * fat.bpb.byts_per_sec;
    80206d3a:	0104d783          	lhu	a5,16(s1)
    80206d3e:	02d787bb          	mulw	a5,a5,a3
    80206d42:	c4dc                	sw	a5,12(s1)
    brelse(b);
    80206d44:	854a                	mv	a0,s2
    80206d46:	ffffd097          	auipc	ra,0xffffd
    80206d4a:	34c080e7          	jalr	844(ra) # 80204092 <brelse>
    if (BSIZE != fat.bpb.byts_per_sec) 
    80206d4e:	0104d703          	lhu	a4,16(s1)
    80206d52:	20000793          	li	a5,512
    80206d56:	10f71063          	bne	a4,a5,80206e56 <fat32_init+0x1b6>
    initlock(&ecache.lock, "ecache");
    80206d5a:	00004597          	auipc	a1,0x4
    80206d5e:	f9658593          	addi	a1,a1,-106 # 8020acf0 <etext+0xcf0>
    80206d62:	00027517          	auipc	a0,0x27
    80206d66:	e5650513          	addi	a0,a0,-426 # 8022dbb8 <ecache>
    80206d6a:	ffffa097          	auipc	ra,0xffffa
    80206d6e:	940080e7          	jalr	-1728(ra) # 802006aa <initlock>
    memset(&root, 0, sizeof(root));
    80206d72:	00027497          	auipc	s1,0x27
    80206d76:	cb648493          	addi	s1,s1,-842 # 8022da28 <fat>
    80206d7a:	00027917          	auipc	s2,0x27
    80206d7e:	cd690913          	addi	s2,s2,-810 # 8022da50 <root>
    80206d82:	16800613          	li	a2,360
    80206d86:	4581                	li	a1,0
    80206d88:	854a                	mv	a0,s2
    80206d8a:	ffffa097          	auipc	ra,0xffffa
    80206d8e:	a00080e7          	jalr	-1536(ra) # 8020078a <memset>
    initsleeplock(&root.lock, "entry");
    80206d92:	00004597          	auipc	a1,0x4
    80206d96:	f6658593          	addi	a1,a1,-154 # 8020acf8 <etext+0xcf8>
    80206d9a:	00027517          	auipc	a0,0x27
    80206d9e:	dee50513          	addi	a0,a0,-530 # 8022db88 <root+0x138>
    80206da2:	ffffd097          	auipc	ra,0xffffd
    80206da6:	404080e7          	jalr	1028(ra) # 802041a6 <initsleeplock>
    root.attribute = (ATTR_DIRECTORY | ATTR_SYSTEM);
    80206daa:	47d1                	li	a5,20
    80206dac:	12f48423          	sb	a5,296(s1)
    root.first_clus = root.cur_clus = fat.bpb.root_clus;
    80206db0:	50dc                	lw	a5,36(s1)
    80206db2:	12f4aa23          	sw	a5,308(s1)
    80206db6:	12f4a623          	sw	a5,300(s1)
    root.valid = 1;
    80206dba:	4785                	li	a5,1
    80206dbc:	12f49f23          	sh	a5,318(s1)
    root.prev = &root;
    80206dc0:	1524bc23          	sd	s2,344(s1)
    root.next = &root;
    80206dc4:	1524b823          	sd	s2,336(s1)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206dc8:	00027497          	auipc	s1,0x27
    80206dcc:	e0848493          	addi	s1,s1,-504 # 8022dbd0 <ecache+0x18>
        de->next = root.next;
    80206dd0:	00027917          	auipc	s2,0x27
    80206dd4:	c5890913          	addi	s2,s2,-936 # 8022da28 <fat>
        de->prev = &root;
    80206dd8:	00027a97          	auipc	s5,0x27
    80206ddc:	c78a8a93          	addi	s5,s5,-904 # 8022da50 <root>
        initsleeplock(&de->lock, "entry");
    80206de0:	00004a17          	auipc	s4,0x4
    80206de4:	f18a0a13          	addi	s4,s4,-232 # 8020acf8 <etext+0xcf8>
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206de8:	0002b997          	auipc	s3,0x2b
    80206dec:	43898993          	addi	s3,s3,1080 # 80232220 <cons>
        de->dev = 0;
    80206df0:	10048a23          	sb	zero,276(s1)
        de->valid = 0;
    80206df4:	10049b23          	sh	zero,278(s1)
        de->ref = 0;
    80206df8:	1004ac23          	sw	zero,280(s1)
        de->dirty = 0;
    80206dfc:	10048aa3          	sb	zero,277(s1)
        de->parent = 0;
    80206e00:	1204b023          	sd	zero,288(s1)
        de->next = root.next;
    80206e04:	15093783          	ld	a5,336(s2)
    80206e08:	12f4b423          	sd	a5,296(s1)
        de->prev = &root;
    80206e0c:	1354b823          	sd	s5,304(s1)
        initsleeplock(&de->lock, "entry");
    80206e10:	85d2                	mv	a1,s4
    80206e12:	13848513          	addi	a0,s1,312
    80206e16:	ffffd097          	auipc	ra,0xffffd
    80206e1a:	390080e7          	jalr	912(ra) # 802041a6 <initsleeplock>
        root.next->prev = de;
    80206e1e:	15093783          	ld	a5,336(s2)
    80206e22:	1297b823          	sd	s1,304(a5)
        root.next = de;
    80206e26:	14993823          	sd	s1,336(s2)
    for(struct dirent *de = ecache.entries; de < ecache.entries + ENTRY_CACHE_NUM; de++) {
    80206e2a:	16848493          	addi	s1,s1,360
    80206e2e:	fd3491e3          	bne	s1,s3,80206df0 <fat32_init+0x150>
}
    80206e32:	4501                	li	a0,0
    80206e34:	70e2                	ld	ra,56(sp)
    80206e36:	7442                	ld	s0,48(sp)
    80206e38:	74a2                	ld	s1,40(sp)
    80206e3a:	7902                	ld	s2,32(sp)
    80206e3c:	69e2                	ld	s3,24(sp)
    80206e3e:	6a42                	ld	s4,16(sp)
    80206e40:	6aa2                	ld	s5,8(sp)
    80206e42:	6121                	addi	sp,sp,64
    80206e44:	8082                	ret
        panic("not FAT32 volume");
    80206e46:	00004517          	auipc	a0,0x4
    80206e4a:	e7a50513          	addi	a0,a0,-390 # 8020acc0 <etext+0xcc0>
    80206e4e:	ffff9097          	auipc	ra,0xffff9
    80206e52:	2f6080e7          	jalr	758(ra) # 80200144 <panic>
        panic("byts_per_sec != BSIZE");
    80206e56:	00004517          	auipc	a0,0x4
    80206e5a:	e8250513          	addi	a0,a0,-382 # 8020acd8 <etext+0xcd8>
    80206e5e:	ffff9097          	auipc	ra,0xffff9
    80206e62:	2e6080e7          	jalr	742(ra) # 80200144 <panic>

0000000080206e66 <eread>:
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206e66:	10852783          	lw	a5,264(a0)
    80206e6a:	10d7e363          	bltu	a5,a3,80206f70 <eread+0x10a>
{
    80206e6e:	711d                	addi	sp,sp,-96
    80206e70:	ec86                	sd	ra,88(sp)
    80206e72:	e8a2                	sd	s0,80(sp)
    80206e74:	e0ca                	sd	s2,64(sp)
    80206e76:	f852                	sd	s4,48(sp)
    80206e78:	f456                	sd	s5,40(sp)
    80206e7a:	f05a                	sd	s6,32(sp)
    80206e7c:	ec5e                	sd	s7,24(sp)
    80206e7e:	1080                	addi	s0,sp,96
    80206e80:	8a2a                	mv	s4,a0
    80206e82:	8bae                	mv	s7,a1
    80206e84:	8ab2                	mv	s5,a2
    80206e86:	8936                	mv	s2,a3
    80206e88:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206e8a:	9eb9                	addw	a3,a3,a4
        return 0;
    80206e8c:	4501                	li	a0,0
    if (off > entry->file_size || off + n < off || (entry->attribute & ATTR_DIRECTORY)) {
    80206e8e:	0d26e363          	bltu	a3,s2,80206f54 <eread+0xee>
    80206e92:	100a4703          	lbu	a4,256(s4)
    80206e96:	8b41                	andi	a4,a4,16
    80206e98:	ef55                	bnez	a4,80206f54 <eread+0xee>
    80206e9a:	fc4e                	sd	s3,56(sp)
    if (off + n > entry->file_size) {
    80206e9c:	00d7f463          	bgeu	a5,a3,80206ea4 <eread+0x3e>
        n = entry->file_size - off;
    80206ea0:	41278b3b          	subw	s6,a5,s2
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206ea4:	10ca2703          	lw	a4,268(s4)
    80206ea8:	100007b7          	lui	a5,0x10000
    80206eac:	17dd                	addi	a5,a5,-9 # ffffff7 <_entry-0x70200009>
    80206eae:	08e7e863          	bltu	a5,a4,80206f3e <eread+0xd8>
    80206eb2:	080b0863          	beqz	s6,80206f42 <eread+0xdc>
    80206eb6:	e4a6                	sd	s1,72(sp)
    80206eb8:	e862                	sd	s8,16(sp)
    80206eba:	e466                	sd	s9,8(sp)
    80206ebc:	e06a                	sd	s10,0(sp)
    80206ebe:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206ec0:	00027c97          	auipc	s9,0x27
    80206ec4:	b68c8c93          	addi	s9,s9,-1176 # 8022da28 <fat>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206ec8:	8c3e                	mv	s8,a5
    80206eca:	a82d                	j	80206f04 <eread+0x9e>
        if (n - tot < m) {
    80206ecc:	00048d1b          	sext.w	s10,s1
        if (rw_clus(entry->cur_clus, 0, user_dst, dst, off % fat.byts_per_clus, m) != m) {
    80206ed0:	87ea                	mv	a5,s10
    80206ed2:	86d6                	mv	a3,s5
    80206ed4:	865e                	mv	a2,s7
    80206ed6:	4581                	li	a1,0
    80206ed8:	10ca2503          	lw	a0,268(s4)
    80206edc:	00000097          	auipc	ra,0x0
    80206ee0:	a48080e7          	jalr	-1464(ra) # 80206924 <rw_clus>
    80206ee4:	2501                	sext.w	a0,a0
    80206ee6:	06ad1063          	bne	s10,a0,80206f46 <eread+0xe0>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206eea:	013489bb          	addw	s3,s1,s3
    80206eee:	0124893b          	addw	s2,s1,s2
    80206ef2:	1482                	slli	s1,s1,0x20
    80206ef4:	9081                	srli	s1,s1,0x20
    80206ef6:	9aa6                	add	s5,s5,s1
    80206ef8:	10ca2783          	lw	a5,268(s4)
    80206efc:	06fc6563          	bltu	s8,a5,80206f66 <eread+0x100>
    80206f00:	0369fa63          	bgeu	s3,s6,80206f34 <eread+0xce>
        reloc_clus(entry, off, 0);
    80206f04:	4601                	li	a2,0
    80206f06:	85ca                	mv	a1,s2
    80206f08:	8552                	mv	a0,s4
    80206f0a:	00000097          	auipc	ra,0x0
    80206f0e:	90a080e7          	jalr	-1782(ra) # 80206814 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f12:	00cca683          	lw	a3,12(s9)
    80206f16:	02d9763b          	remuw	a2,s2,a3
    80206f1a:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80206f1e:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206f22:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    80206f24:	84be                	mv	s1,a5
    80206f26:	2781                	sext.w	a5,a5
    80206f28:	0006861b          	sext.w	a2,a3
    80206f2c:	faf670e3          	bgeu	a2,a5,80206ecc <eread+0x66>
    80206f30:	84b6                	mv	s1,a3
    80206f32:	bf69                	j	80206ecc <eread+0x66>
    80206f34:	64a6                	ld	s1,72(sp)
    80206f36:	6c42                	ld	s8,16(sp)
    80206f38:	6ca2                	ld	s9,8(sp)
    80206f3a:	6d02                	ld	s10,0(sp)
    80206f3c:	a809                	j	80206f4e <eread+0xe8>
    for (tot = 0; entry->cur_clus < FAT32_EOC && tot < n; tot += m, off += m, dst += m) {
    80206f3e:	4981                	li	s3,0
    80206f40:	a039                	j	80206f4e <eread+0xe8>
    80206f42:	89da                	mv	s3,s6
    80206f44:	a029                	j	80206f4e <eread+0xe8>
    80206f46:	64a6                	ld	s1,72(sp)
    80206f48:	6c42                	ld	s8,16(sp)
    80206f4a:	6ca2                	ld	s9,8(sp)
    80206f4c:	6d02                	ld	s10,0(sp)
    return tot;
    80206f4e:	0009851b          	sext.w	a0,s3
    80206f52:	79e2                	ld	s3,56(sp)
}
    80206f54:	60e6                	ld	ra,88(sp)
    80206f56:	6446                	ld	s0,80(sp)
    80206f58:	6906                	ld	s2,64(sp)
    80206f5a:	7a42                	ld	s4,48(sp)
    80206f5c:	7aa2                	ld	s5,40(sp)
    80206f5e:	7b02                	ld	s6,32(sp)
    80206f60:	6be2                	ld	s7,24(sp)
    80206f62:	6125                	addi	sp,sp,96
    80206f64:	8082                	ret
    80206f66:	64a6                	ld	s1,72(sp)
    80206f68:	6c42                	ld	s8,16(sp)
    80206f6a:	6ca2                	ld	s9,8(sp)
    80206f6c:	6d02                	ld	s10,0(sp)
    80206f6e:	b7c5                	j	80206f4e <eread+0xe8>
        return 0;
    80206f70:	4501                	li	a0,0
}
    80206f72:	8082                	ret

0000000080206f74 <ewrite>:
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206f74:	10852783          	lw	a5,264(a0)
    80206f78:	12d7e063          	bltu	a5,a3,80207098 <ewrite+0x124>
{
    80206f7c:	711d                	addi	sp,sp,-96
    80206f7e:	ec86                	sd	ra,88(sp)
    80206f80:	e8a2                	sd	s0,80(sp)
    80206f82:	e0ca                	sd	s2,64(sp)
    80206f84:	f852                	sd	s4,48(sp)
    80206f86:	f456                	sd	s5,40(sp)
    80206f88:	f05a                	sd	s6,32(sp)
    80206f8a:	ec5e                	sd	s7,24(sp)
    80206f8c:	1080                	addi	s0,sp,96
    80206f8e:	8aaa                	mv	s5,a0
    80206f90:	8bae                	mv	s7,a1
    80206f92:	8a32                	mv	s4,a2
    80206f94:	8936                	mv	s2,a3
    80206f96:	8b3a                	mv	s6,a4
    if (off > entry->file_size || off + n < off || (uint64)off + n > 0xffffffff
    80206f98:	00e687bb          	addw	a5,a3,a4
    80206f9c:	10d7e063          	bltu	a5,a3,8020709c <ewrite+0x128>
    80206fa0:	02069793          	slli	a5,a3,0x20
    80206fa4:	9381                	srli	a5,a5,0x20
    80206fa6:	1702                	slli	a4,a4,0x20
    80206fa8:	9301                	srli	a4,a4,0x20
    80206faa:	97ba                	add	a5,a5,a4
    80206fac:	577d                	li	a4,-1
    80206fae:	9301                	srli	a4,a4,0x20
    80206fb0:	0ef76863          	bltu	a4,a5,802070a0 <ewrite+0x12c>
        || (entry->attribute & ATTR_READ_ONLY)) {
    80206fb4:	10054783          	lbu	a5,256(a0)
    80206fb8:	8b85                	andi	a5,a5,1
    80206fba:	e7ed                	bnez	a5,802070a4 <ewrite+0x130>
    80206fbc:	fc4e                	sd	s3,56(sp)
    if (entry->first_clus == 0) {   // so file_size if 0 too, which requests off == 0
    80206fbe:	10452783          	lw	a5,260(a0)
    80206fc2:	cf81                	beqz	a5,80206fda <ewrite+0x66>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80206fc4:	0a0b0963          	beqz	s6,80207076 <ewrite+0x102>
    80206fc8:	e4a6                	sd	s1,72(sp)
    80206fca:	e862                	sd	s8,16(sp)
    80206fcc:	e466                	sd	s9,8(sp)
    80206fce:	4981                	li	s3,0
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    80206fd0:	00027c17          	auipc	s8,0x27
    80206fd4:	a58c0c13          	addi	s8,s8,-1448 # 8022da28 <fat>
    80206fd8:	a891                	j	8020702c <ewrite+0xb8>
        entry->cur_clus = entry->first_clus = alloc_clus(entry->dev);
    80206fda:	11454503          	lbu	a0,276(a0)
    80206fde:	fffff097          	auipc	ra,0xfffff
    80206fe2:	676080e7          	jalr	1654(ra) # 80206654 <alloc_clus>
    80206fe6:	2501                	sext.w	a0,a0
    80206fe8:	10aaa223          	sw	a0,260(s5)
    80206fec:	10aaa623          	sw	a0,268(s5)
        entry->clus_cnt = 0;
    80206ff0:	100aa823          	sw	zero,272(s5)
        entry->dirty = 1;
    80206ff4:	4785                	li	a5,1
    80206ff6:	10fa8aa3          	sb	a5,277(s5)
    80206ffa:	b7e9                	j	80206fc4 <ewrite+0x50>
        if (n - tot < m) {
    80206ffc:	00048c9b          	sext.w	s9,s1
        if (rw_clus(entry->cur_clus, 1, user_src, src, off % fat.byts_per_clus, m) != m) {
    80207000:	87e6                	mv	a5,s9
    80207002:	86d2                	mv	a3,s4
    80207004:	865e                	mv	a2,s7
    80207006:	4585                	li	a1,1
    80207008:	10caa503          	lw	a0,268(s5)
    8020700c:	00000097          	auipc	ra,0x0
    80207010:	918080e7          	jalr	-1768(ra) # 80206924 <rw_clus>
    80207014:	2501                	sext.w	a0,a0
    80207016:	04ac9363          	bne	s9,a0,8020705c <ewrite+0xe8>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    8020701a:	013489bb          	addw	s3,s1,s3
    8020701e:	0124893b          	addw	s2,s1,s2
    80207022:	1482                	slli	s1,s1,0x20
    80207024:	9081                	srli	s1,s1,0x20
    80207026:	9a26                	add	s4,s4,s1
    80207028:	0369fa63          	bgeu	s3,s6,8020705c <ewrite+0xe8>
        reloc_clus(entry, off, 1);
    8020702c:	4605                	li	a2,1
    8020702e:	85ca                	mv	a1,s2
    80207030:	8556                	mv	a0,s5
    80207032:	fffff097          	auipc	ra,0xfffff
    80207036:	7e2080e7          	jalr	2018(ra) # 80206814 <reloc_clus>
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    8020703a:	00cc2683          	lw	a3,12(s8)
    8020703e:	02d9763b          	remuw	a2,s2,a3
    80207042:	0006071b          	sext.w	a4,a2
        if (n - tot < m) {
    80207046:	413b07bb          	subw	a5,s6,s3
        m = fat.byts_per_clus - off % fat.byts_per_clus;
    8020704a:	9e91                	subw	a3,a3,a2
        if (n - tot < m) {
    8020704c:	84be                	mv	s1,a5
    8020704e:	2781                	sext.w	a5,a5
    80207050:	0006861b          	sext.w	a2,a3
    80207054:	faf674e3          	bgeu	a2,a5,80206ffc <ewrite+0x88>
    80207058:	84b6                	mv	s1,a3
    8020705a:	b74d                	j	80206ffc <ewrite+0x88>
        if(off > entry->file_size) {
    8020705c:	108aa783          	lw	a5,264(s5)
    80207060:	0127fd63          	bgeu	a5,s2,8020707a <ewrite+0x106>
            entry->file_size = off;
    80207064:	112aa423          	sw	s2,264(s5)
            entry->dirty = 1;
    80207068:	4785                	li	a5,1
    8020706a:	10fa8aa3          	sb	a5,277(s5)
    8020706e:	64a6                	ld	s1,72(sp)
    80207070:	6c42                	ld	s8,16(sp)
    80207072:	6ca2                	ld	s9,8(sp)
    80207074:	a031                	j	80207080 <ewrite+0x10c>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80207076:	89da                	mv	s3,s6
    80207078:	a021                	j	80207080 <ewrite+0x10c>
    8020707a:	64a6                	ld	s1,72(sp)
    8020707c:	6c42                	ld	s8,16(sp)
    8020707e:	6ca2                	ld	s9,8(sp)
    return tot;
    80207080:	0009851b          	sext.w	a0,s3
    80207084:	79e2                	ld	s3,56(sp)
}
    80207086:	60e6                	ld	ra,88(sp)
    80207088:	6446                	ld	s0,80(sp)
    8020708a:	6906                	ld	s2,64(sp)
    8020708c:	7a42                	ld	s4,48(sp)
    8020708e:	7aa2                	ld	s5,40(sp)
    80207090:	7b02                	ld	s6,32(sp)
    80207092:	6be2                	ld	s7,24(sp)
    80207094:	6125                	addi	sp,sp,96
    80207096:	8082                	ret
        return -1;
    80207098:	557d                	li	a0,-1
}
    8020709a:	8082                	ret
        return -1;
    8020709c:	557d                	li	a0,-1
    8020709e:	b7e5                	j	80207086 <ewrite+0x112>
    802070a0:	557d                	li	a0,-1
    802070a2:	b7d5                	j	80207086 <ewrite+0x112>
    802070a4:	557d                	li	a0,-1
    802070a6:	b7c5                	j	80207086 <ewrite+0x112>

00000000802070a8 <formatname>:
{
    802070a8:	7179                	addi	sp,sp,-48
    802070aa:	f406                	sd	ra,40(sp)
    802070ac:	f022                	sd	s0,32(sp)
    802070ae:	ec26                	sd	s1,24(sp)
    802070b0:	e84a                	sd	s2,16(sp)
    802070b2:	1800                	addi	s0,sp,48
    802070b4:	84aa                	mv	s1,a0
    while (*name == ' ' || *name == '.') { name++; }
    802070b6:	02000793          	li	a5,32
    802070ba:	02e00713          	li	a4,46
    802070be:	a011                	j	802070c2 <formatname+0x1a>
    802070c0:	0485                	addi	s1,s1,1
    802070c2:	0004c583          	lbu	a1,0(s1)
    802070c6:	fef58de3          	beq	a1,a5,802070c0 <formatname+0x18>
    802070ca:	fee58be3          	beq	a1,a4,802070c0 <formatname+0x18>
    for (p = name; *p; p++) {
    802070ce:	c5a9                	beqz	a1,80207118 <formatname+0x70>
    802070d0:	e44e                	sd	s3,8(sp)
    802070d2:	e052                	sd	s4,0(sp)
    802070d4:	8926                	mv	s2,s1
        if (c < 0x20 || strchr(illegal, c)) {
    802070d6:	49fd                	li	s3,31
    802070d8:	0000ba17          	auipc	s4,0xb
    802070dc:	e60a0a13          	addi	s4,s4,-416 # 80211f38 <illegal.1>
    802070e0:	04b9f063          	bgeu	s3,a1,80207120 <formatname+0x78>
    802070e4:	8552                	mv	a0,s4
    802070e6:	ffffa097          	auipc	ra,0xffffa
    802070ea:	8fa080e7          	jalr	-1798(ra) # 802009e0 <strchr>
    802070ee:	e131                	bnez	a0,80207132 <formatname+0x8a>
    for (p = name; *p; p++) {
    802070f0:	0905                	addi	s2,s2,1
    802070f2:	00094583          	lbu	a1,0(s2)
    802070f6:	f5ed                	bnez	a1,802070e0 <formatname+0x38>
    802070f8:	69a2                	ld	s3,8(sp)
    802070fa:	6a02                	ld	s4,0(sp)
        if (*p != ' ') {
    802070fc:	02000713          	li	a4,32
    80207100:	86ca                	mv	a3,s2
    while (p-- > name) {
    80207102:	0124fd63          	bgeu	s1,s2,8020711c <formatname+0x74>
        if (*p != ' ') {
    80207106:	197d                	addi	s2,s2,-1
    80207108:	00094783          	lbu	a5,0(s2)
    8020710c:	fee78ae3          	beq	a5,a4,80207100 <formatname+0x58>
            p[1] = '\0';
    80207110:	00068023          	sb	zero,0(a3)
    return name;
    80207114:	8526                	mv	a0,s1
            break;
    80207116:	a801                	j	80207126 <formatname+0x7e>
    for (p = name; *p; p++) {
    80207118:	8926                	mv	s2,s1
    8020711a:	b7cd                	j	802070fc <formatname+0x54>
    return name;
    8020711c:	8526                	mv	a0,s1
    8020711e:	a021                	j	80207126 <formatname+0x7e>
            return 0;
    80207120:	4501                	li	a0,0
    80207122:	69a2                	ld	s3,8(sp)
    80207124:	6a02                	ld	s4,0(sp)
}
    80207126:	70a2                	ld	ra,40(sp)
    80207128:	7402                	ld	s0,32(sp)
    8020712a:	64e2                	ld	s1,24(sp)
    8020712c:	6942                	ld	s2,16(sp)
    8020712e:	6145                	addi	sp,sp,48
    80207130:	8082                	ret
            return 0;
    80207132:	4501                	li	a0,0
    80207134:	69a2                	ld	s3,8(sp)
    80207136:	6a02                	ld	s4,0(sp)
    80207138:	b7fd                	j	80207126 <formatname+0x7e>

000000008020713a <cal_checksum>:
{
    8020713a:	1141                	addi	sp,sp,-16
    8020713c:	e422                	sd	s0,8(sp)
    8020713e:	0800                	addi	s0,sp,16
    80207140:	872a                	mv	a4,a0
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    80207142:	00b50613          	addi	a2,a0,11
    uint8 sum = 0;
    80207146:	4501                	li	a0,0
        sum = ((sum & 1) ? 0x80 : 0) + (sum >> 1) + *shortname++;
    80207148:	0015579b          	srliw	a5,a0,0x1
    8020714c:	0075151b          	slliw	a0,a0,0x7
    80207150:	8fc9                	or	a5,a5,a0
    80207152:	0705                	addi	a4,a4,1
    80207154:	fff74683          	lbu	a3,-1(a4)
    80207158:	97b6                	add	a5,a5,a3
    8020715a:	0ff7f513          	zext.b	a0,a5
    for (int i = CHAR_SHORT_NAME; i != 0; i--) {
    8020715e:	fee615e3          	bne	a2,a4,80207148 <cal_checksum+0xe>
}
    80207162:	6422                	ld	s0,8(sp)
    80207164:	0141                	addi	sp,sp,16
    80207166:	8082                	ret

0000000080207168 <emake>:
{
    80207168:	7131                	addi	sp,sp,-192
    8020716a:	fd06                	sd	ra,184(sp)
    8020716c:	f922                	sd	s0,176(sp)
    8020716e:	0180                	addi	s0,sp,192
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207170:	10054783          	lbu	a5,256(a0)
    80207174:	8bc1                	andi	a5,a5,16
    80207176:	cfc9                	beqz	a5,80207210 <emake+0xa8>
    80207178:	e952                	sd	s4,144(sp)
    8020717a:	f8e2                	sd	s8,112(sp)
    8020717c:	f4e6                	sd	s9,104(sp)
    8020717e:	8a2a                	mv	s4,a0
    80207180:	8cae                	mv	s9,a1
    80207182:	8c32                	mv	s8,a2
    if (off % sizeof(union dentry))
    80207184:	01f67793          	andi	a5,a2,31
    80207188:	e7dd                	bnez	a5,80207236 <emake+0xce>
    memset(&de, 0, sizeof(de));
    8020718a:	02000613          	li	a2,32
    8020718e:	4581                	li	a1,0
    80207190:	f7040513          	addi	a0,s0,-144
    80207194:	ffff9097          	auipc	ra,0xffff9
    80207198:	5f6080e7          	jalr	1526(ra) # 8020078a <memset>
    if (off <= 32) {
    8020719c:	02000793          	li	a5,32
    802071a0:	0d87e763          	bltu	a5,s8,8020726e <emake+0x106>
        if (off == 0) {
    802071a4:	0a0c1963          	bnez	s8,80207256 <emake+0xee>
            strncpy(de.sne.name, ".          ", sizeof(de.sne.name));
    802071a8:	462d                	li	a2,11
    802071aa:	00004597          	auipc	a1,0x4
    802071ae:	b7e58593          	addi	a1,a1,-1154 # 8020ad28 <etext+0xd28>
    802071b2:	f7040513          	addi	a0,s0,-144
    802071b6:	ffff9097          	auipc	ra,0xffff9
    802071ba:	6e2080e7          	jalr	1762(ra) # 80200898 <strncpy>
        de.sne.attr = ATTR_DIRECTORY;
    802071be:	47c1                	li	a5,16
    802071c0:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);        // first clus high 16 bits
    802071c4:	104ca783          	lw	a5,260(s9)
    802071c8:	0107d71b          	srliw	a4,a5,0x10
    802071cc:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);       // low 16 bits
    802071d0:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = 0;                                       // filesize is updated in eupdate()
    802071d4:	f8042623          	sw	zero,-116(s0)
        off = reloc_clus(dp, off, 1);
    802071d8:	4605                	li	a2,1
    802071da:	85e2                	mv	a1,s8
    802071dc:	8552                	mv	a0,s4
    802071de:	fffff097          	auipc	ra,0xfffff
    802071e2:	636080e7          	jalr	1590(ra) # 80206814 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802071e6:	02000793          	li	a5,32
    802071ea:	0005071b          	sext.w	a4,a0
    802071ee:	f7040693          	addi	a3,s0,-144
    802071f2:	4601                	li	a2,0
    802071f4:	4585                	li	a1,1
    802071f6:	10ca2503          	lw	a0,268(s4)
    802071fa:	fffff097          	auipc	ra,0xfffff
    802071fe:	72a080e7          	jalr	1834(ra) # 80206924 <rw_clus>
    80207202:	6a4a                	ld	s4,144(sp)
    80207204:	7c46                	ld	s8,112(sp)
    80207206:	7ca6                	ld	s9,104(sp)
}
    80207208:	70ea                	ld	ra,184(sp)
    8020720a:	744a                	ld	s0,176(sp)
    8020720c:	6129                	addi	sp,sp,192
    8020720e:	8082                	ret
    80207210:	f526                	sd	s1,168(sp)
    80207212:	f14a                	sd	s2,160(sp)
    80207214:	ed4e                	sd	s3,152(sp)
    80207216:	e952                	sd	s4,144(sp)
    80207218:	e556                	sd	s5,136(sp)
    8020721a:	e15a                	sd	s6,128(sp)
    8020721c:	fcde                	sd	s7,120(sp)
    8020721e:	f8e2                	sd	s8,112(sp)
    80207220:	f4e6                	sd	s9,104(sp)
    80207222:	f0ea                	sd	s10,96(sp)
    80207224:	ecee                	sd	s11,88(sp)
        panic("emake: not dir");
    80207226:	00004517          	auipc	a0,0x4
    8020722a:	ada50513          	addi	a0,a0,-1318 # 8020ad00 <etext+0xd00>
    8020722e:	ffff9097          	auipc	ra,0xffff9
    80207232:	f16080e7          	jalr	-234(ra) # 80200144 <panic>
    80207236:	f526                	sd	s1,168(sp)
    80207238:	f14a                	sd	s2,160(sp)
    8020723a:	ed4e                	sd	s3,152(sp)
    8020723c:	e556                	sd	s5,136(sp)
    8020723e:	e15a                	sd	s6,128(sp)
    80207240:	fcde                	sd	s7,120(sp)
    80207242:	f0ea                	sd	s10,96(sp)
    80207244:	ecee                	sd	s11,88(sp)
        panic("emake: not aligned");
    80207246:	00004517          	auipc	a0,0x4
    8020724a:	aca50513          	addi	a0,a0,-1334 # 8020ad10 <etext+0xd10>
    8020724e:	ffff9097          	auipc	ra,0xffff9
    80207252:	ef6080e7          	jalr	-266(ra) # 80200144 <panic>
            strncpy(de.sne.name, "..         ", sizeof(de.sne.name));
    80207256:	462d                	li	a2,11
    80207258:	00004597          	auipc	a1,0x4
    8020725c:	ae058593          	addi	a1,a1,-1312 # 8020ad38 <etext+0xd38>
    80207260:	f7040513          	addi	a0,s0,-144
    80207264:	ffff9097          	auipc	ra,0xffff9
    80207268:	634080e7          	jalr	1588(ra) # 80200898 <strncpy>
    8020726c:	bf89                	j	802071be <emake+0x56>
    8020726e:	f526                	sd	s1,168(sp)
    80207270:	f14a                	sd	s2,160(sp)
    80207272:	ed4e                	sd	s3,152(sp)
    80207274:	e556                	sd	s5,136(sp)
    80207276:	e15a                	sd	s6,128(sp)
    80207278:	fcde                	sd	s7,120(sp)
    8020727a:	f0ea                	sd	s10,96(sp)
    8020727c:	ecee                	sd	s11,88(sp)
        int entcnt = (strlen(ep->filename) + CHAR_LONG_NAME - 1) / CHAR_LONG_NAME;   // count of l-n-entries, rounds up
    8020727e:	84e6                	mv	s1,s9
    80207280:	8566                	mv	a0,s9
    80207282:	ffff9097          	auipc	ra,0xffff9
    80207286:	684080e7          	jalr	1668(ra) # 80200906 <strlen>
    8020728a:	f4a43c23          	sd	a0,-168(s0)
    8020728e:	00c5071b          	addiw	a4,a0,12
    80207292:	47b5                	li	a5,13
    80207294:	02f747bb          	divw	a5,a4,a5
    80207298:	f4f42823          	sw	a5,-176(s0)
    8020729c:	00078d1b          	sext.w	s10,a5
        memset(shortname, 0, sizeof(shortname));
    802072a0:	4631                	li	a2,12
    802072a2:	4581                	li	a1,0
    802072a4:	f6040513          	addi	a0,s0,-160
    802072a8:	ffff9097          	auipc	ra,0xffff9
    802072ac:	4e2080e7          	jalr	1250(ra) # 8020078a <memset>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802072b0:	8566                	mv	a0,s9
    802072b2:	ffff9097          	auipc	ra,0xffff9
    802072b6:	654080e7          	jalr	1620(ra) # 80200906 <strlen>
    802072ba:	fff5079b          	addiw	a5,a0,-1
    802072be:	0207cd63          	bltz	a5,802072f8 <emake+0x190>
    802072c2:	97e6                	add	a5,a5,s9
    802072c4:	ffec8693          	addi	a3,s9,-2
    802072c8:	96aa                	add	a3,a3,a0
    802072ca:	fff5071b          	addiw	a4,a0,-1
    802072ce:	1702                	slli	a4,a4,0x20
    802072d0:	9301                	srli	a4,a4,0x20
    802072d2:	8e99                	sub	a3,a3,a4
        if (name[j] == '.') {
    802072d4:	02e00613          	li	a2,46
    802072d8:	89be                	mv	s3,a5
    802072da:	0007c703          	lbu	a4,0(a5)
    802072de:	00c70663          	beq	a4,a2,802072ea <emake+0x182>
    for (int j = strlen(name) - 1; j >= 0; j--) {
    802072e2:	17fd                	addi	a5,a5,-1
    802072e4:	fed79ae3          	bne	a5,a3,802072d8 <emake+0x170>
    char c, *p = name;
    802072e8:	89e6                	mv	s3,s9
                c = '_';
    802072ea:	4901                	li	s2,0
        if (i == 8 && p) {
    802072ec:	4b21                	li	s6,8
        if (c == ' ') { continue; }
    802072ee:	02000b93          	li	s7,32
        if (c == '.') {
    802072f2:	02e00d93          	li	s11,46
    802072f6:	a8e5                	j	802073ee <emake+0x286>
    char c, *p = name;
    802072f8:	89e6                	mv	s3,s9
    802072fa:	bfc5                	j	802072ea <emake+0x182>
        if (i == 8 && p) {
    802072fc:	10098063          	beqz	s3,802073fc <emake+0x294>
            if (p + 1 < name) { break; }            // no '.'
    80207300:	0985                	addi	s3,s3,1
    80207302:	0959f763          	bgeu	s3,s5,80207390 <emake+0x228>
    while (i < CHAR_SHORT_NAME) {
    80207306:	f6040793          	addi	a5,s0,-160
    8020730a:	97ca                	add	a5,a5,s2
    8020730c:	f6140713          	addi	a4,s0,-159
    80207310:	974a                	add	a4,a4,s2
    80207312:	46a9                	li	a3,10
    80207314:	412686bb          	subw	a3,a3,s2
    80207318:	1682                	slli	a3,a3,0x20
    8020731a:	9281                	srli	a3,a3,0x20
    8020731c:	9736                	add	a4,a4,a3
        shortname[i++] = ' ';
    8020731e:	02000693          	li	a3,32
    80207322:	00d78023          	sb	a3,0(a5)
    while (i < CHAR_SHORT_NAME) {
    80207326:	0785                	addi	a5,a5,1
    80207328:	fee79de3          	bne	a5,a4,80207322 <emake+0x1ba>
        de.lne.checksum = cal_checksum((uchar *)shortname);
    8020732c:	f6040513          	addi	a0,s0,-160
    80207330:	00000097          	auipc	ra,0x0
    80207334:	e0a080e7          	jalr	-502(ra) # 8020713a <cal_checksum>
    80207338:	f6a40ea3          	sb	a0,-131(s0)
        de.lne.attr = ATTR_LONG_NAME;
    8020733c:	47bd                	li	a5,15
    8020733e:	f6f40da3          	sb	a5,-133(s0)
        for (int i = entcnt; i > 0; i--) {
    80207342:	f5843783          	ld	a5,-168(s0)
    80207346:	14f05763          	blez	a5,80207494 <emake+0x32c>
    8020734a:	f5042783          	lw	a5,-176(s0)
    8020734e:	37fd                	addiw	a5,a5,-1
    80207350:	f4f42223          	sw	a5,-188(s0)
    80207354:	00179a9b          	slliw	s5,a5,0x1
    80207358:	00fa8abb          	addw	s5,s5,a5
    8020735c:	002a9a9b          	slliw	s5,s5,0x2
    80207360:	00fa8abb          	addw	s5,s5,a5
    80207364:	9ae6                	add	s5,s5,s9
    80207366:	89ea                	mv	s3,s10
    80207368:	8be2                	mv	s7,s8
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    8020736a:	4b05                	li	s6,1
            int end = 0;
    8020736c:	4901                	li	s2,0
            uint8 *w = (uint8 *)de.lne.name1;
    8020736e:	f7140793          	addi	a5,s0,-143
    80207372:	f4f43423          	sd	a5,-184(s0)
    80207376:	0ff00493          	li	s1,255
                switch (j) {
    8020737a:	f7e40793          	addi	a5,s0,-130
    8020737e:	f4f43c23          	sd	a5,-168(s0)
                    case 11:    w = (uint8 *)de.lne.name3; break;
    80207382:	f8c40793          	addi	a5,s0,-116
    80207386:	f4f43823          	sd	a5,-176(s0)
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    8020738a:	f7040d93          	addi	s11,s0,-144
    8020738e:	a8d9                	j	80207464 <emake+0x2fc>
                name = p + 1, p = 0;
    80207390:	8ace                	mv	s5,s3
    80207392:	4981                	li	s3,0
    80207394:	a019                	j	8020739a <emake+0x232>
            if (name > p) {                    // last '.'
    80207396:	0159e463          	bltu	s3,s5,8020739e <emake+0x236>
                c = '_';
    8020739a:	87ca                	mv	a5,s2
    8020739c:	a0b9                	j	802073ea <emake+0x282>
                memset(shortname + i, ' ', 8 - i);
    8020739e:	4621                	li	a2,8
    802073a0:	4126063b          	subw	a2,a2,s2
    802073a4:	02000593          	li	a1,32
    802073a8:	f6040513          	addi	a0,s0,-160
    802073ac:	954a                	add	a0,a0,s2
    802073ae:	ffff9097          	auipc	ra,0xffff9
    802073b2:	3dc080e7          	jalr	988(ra) # 8020078a <memset>
                i = 8, p = 0;
    802073b6:	4981                	li	s3,0
    802073b8:	4921                	li	s2,8
    802073ba:	b7c5                	j	8020739a <emake+0x232>
            if (strchr(illegal, c) != NULL) {
    802073bc:	85a6                	mv	a1,s1
    802073be:	0000b517          	auipc	a0,0xb
    802073c2:	b8a50513          	addi	a0,a0,-1142 # 80211f48 <illegal.0>
    802073c6:	ffff9097          	auipc	ra,0xffff9
    802073ca:	61a080e7          	jalr	1562(ra) # 802009e0 <strchr>
    802073ce:	c119                	beqz	a0,802073d4 <emake+0x26c>
                c = '_';
    802073d0:	05f00493          	li	s1,95
        shortname[i++] = c;
    802073d4:	0019079b          	addiw	a5,s2,1
    802073d8:	f9090713          	addi	a4,s2,-112
    802073dc:	00870933          	add	s2,a4,s0
    802073e0:	fc990823          	sb	s1,-48(s2)
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802073e4:	4729                	li	a4,10
    802073e6:	f4f743e3          	blt	a4,a5,8020732c <emake+0x1c4>
                c = '_';
    802073ea:	84d6                	mv	s1,s5
    802073ec:	893e                	mv	s2,a5
    while (i < CHAR_SHORT_NAME && (c = *name++)) {
    802073ee:	00148a93          	addi	s5,s1,1
    802073f2:	0004c483          	lbu	s1,0(s1)
    802073f6:	d881                	beqz	s1,80207306 <emake+0x19e>
        if (i == 8 && p) {
    802073f8:	f16902e3          	beq	s2,s6,802072fc <emake+0x194>
        if (c == ' ') { continue; }
    802073fc:	f9748fe3          	beq	s1,s7,8020739a <emake+0x232>
        if (c == '.') {
    80207400:	f9b48be3          	beq	s1,s11,80207396 <emake+0x22e>
        if (c >= 'a' && c <= 'z') {
    80207404:	f9f4879b          	addiw	a5,s1,-97
    80207408:	0ff7f793          	zext.b	a5,a5
    8020740c:	4765                	li	a4,25
    8020740e:	faf767e3          	bltu	a4,a5,802073bc <emake+0x254>
            c += 'A' - 'a';
    80207412:	3481                	addiw	s1,s1,-32
    80207414:	0ff4f493          	zext.b	s1,s1
    80207418:	bf75                	j	802073d4 <emake+0x26c>
                de.lne.order |= LAST_LONG_ENTRY;
    8020741a:	0407e793          	ori	a5,a5,64
    8020741e:	a0b9                	j	8020746c <emake+0x304>
                    if ((*w++ = *p++) == 0) {
    80207420:	00054683          	lbu	a3,0(a0)
    80207424:	0016b593          	seqz	a1,a3
                    *w++ = 0;
    80207428:	00270813          	addi	a6,a4,2
                    if ((*w++ = *p++) == 0) {
    8020742c:	0505                	addi	a0,a0,1
                    *w++ = 0;
    8020742e:	864a                	mv	a2,s2
    80207430:	a8cd                	j	80207522 <emake+0x3ba>
            uint off2 = reloc_clus(dp, off, 1);
    80207432:	865a                	mv	a2,s6
    80207434:	85de                	mv	a1,s7
    80207436:	8552                	mv	a0,s4
    80207438:	fffff097          	auipc	ra,0xfffff
    8020743c:	3dc080e7          	jalr	988(ra) # 80206814 <reloc_clus>
            rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off2, sizeof(de));
    80207440:	02000793          	li	a5,32
    80207444:	0005071b          	sext.w	a4,a0
    80207448:	86ee                	mv	a3,s11
    8020744a:	864a                	mv	a2,s2
    8020744c:	85da                	mv	a1,s6
    8020744e:	10ca2503          	lw	a0,268(s4)
    80207452:	fffff097          	auipc	ra,0xfffff
    80207456:	4d2080e7          	jalr	1234(ra) # 80206924 <rw_clus>
            off += sizeof(de);
    8020745a:	020b8b9b          	addiw	s7,s7,32
        for (int i = entcnt; i > 0; i--) {
    8020745e:	1acd                	addi	s5,s5,-13
    80207460:	02098263          	beqz	s3,80207484 <emake+0x31c>
            if ((de.lne.order = i) == entcnt) {
    80207464:	0ff9f793          	zext.b	a5,s3
    80207468:	fba789e3          	beq	a5,s10,8020741a <emake+0x2b2>
    8020746c:	f6f40823          	sb	a5,-144(s0)
            char *p = ep->filename + (i - 1) * CHAR_LONG_NAME;
    80207470:	39fd                	addiw	s3,s3,-1
    80207472:	8556                	mv	a0,s5
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207474:	87da                	mv	a5,s6
            int end = 0;
    80207476:	85ca                	mv	a1,s2
            uint8 *w = (uint8 *)de.lne.name1;
    80207478:	f4843703          	ld	a4,-184(s0)
                switch (j) {
    8020747c:	4895                	li	a7,5
    8020747e:	432d                	li	t1,11
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207480:	4e39                	li	t3,14
    80207482:	a859                	j	80207518 <emake+0x3b0>
    80207484:	020c0c1b          	addiw	s8,s8,32
    80207488:	f4442783          	lw	a5,-188(s0)
    8020748c:	0057979b          	slliw	a5,a5,0x5
    80207490:	01878c3b          	addw	s8,a5,s8
        memset(&de, 0, sizeof(de));
    80207494:	02000613          	li	a2,32
    80207498:	4581                	li	a1,0
    8020749a:	f7040493          	addi	s1,s0,-144
    8020749e:	8526                	mv	a0,s1
    802074a0:	ffff9097          	auipc	ra,0xffff9
    802074a4:	2ea080e7          	jalr	746(ra) # 8020078a <memset>
        strncpy(de.sne.name, shortname, sizeof(de.sne.name));
    802074a8:	462d                	li	a2,11
    802074aa:	f6040593          	addi	a1,s0,-160
    802074ae:	8526                	mv	a0,s1
    802074b0:	ffff9097          	auipc	ra,0xffff9
    802074b4:	3e8080e7          	jalr	1000(ra) # 80200898 <strncpy>
        de.sne.attr = ep->attribute;
    802074b8:	100cc783          	lbu	a5,256(s9)
    802074bc:	f6f40da3          	sb	a5,-133(s0)
        de.sne.fst_clus_hi = (uint16)(ep->first_clus >> 16);      // first clus high 16 bits
    802074c0:	104ca783          	lw	a5,260(s9)
    802074c4:	0107d71b          	srliw	a4,a5,0x10
    802074c8:	f8e41223          	sh	a4,-124(s0)
        de.sne.fst_clus_lo = (uint16)(ep->first_clus & 0xffff);     // low 16 bits
    802074cc:	f8f41523          	sh	a5,-118(s0)
        de.sne.file_size = ep->file_size;                         // filesize is updated in eupdate()
    802074d0:	108ca783          	lw	a5,264(s9)
    802074d4:	f8f42623          	sw	a5,-116(s0)
        off = reloc_clus(dp, off, 1);
    802074d8:	4605                	li	a2,1
    802074da:	85e2                	mv	a1,s8
    802074dc:	8552                	mv	a0,s4
    802074de:	fffff097          	auipc	ra,0xfffff
    802074e2:	336080e7          	jalr	822(ra) # 80206814 <reloc_clus>
        rw_clus(dp->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    802074e6:	02000793          	li	a5,32
    802074ea:	0005071b          	sext.w	a4,a0
    802074ee:	86a6                	mv	a3,s1
    802074f0:	4601                	li	a2,0
    802074f2:	4585                	li	a1,1
    802074f4:	10ca2503          	lw	a0,268(s4)
    802074f8:	fffff097          	auipc	ra,0xfffff
    802074fc:	42c080e7          	jalr	1068(ra) # 80206924 <rw_clus>
}
    80207500:	74aa                	ld	s1,168(sp)
    80207502:	790a                	ld	s2,160(sp)
    80207504:	69ea                	ld	s3,152(sp)
    80207506:	6aaa                	ld	s5,136(sp)
    80207508:	6b0a                	ld	s6,128(sp)
    8020750a:	7be6                	ld	s7,120(sp)
    8020750c:	7d06                	ld	s10,96(sp)
    8020750e:	6de6                	ld	s11,88(sp)
    80207510:	b9cd                	j	80207202 <emake+0x9a>
                switch (j) {
    80207512:	f5843703          	ld	a4,-168(s0)
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207516:	2785                	addiw	a5,a5,1
                if (end) {
    80207518:	d581                	beqz	a1,80207420 <emake+0x2b8>
                    *w++ = 0xff;
    8020751a:	00270813          	addi	a6,a4,2
    8020751e:	86a6                	mv	a3,s1
    80207520:	8626                	mv	a2,s1
                    *w++ = 0xff;            // on k210, unaligned reading is illegal
    80207522:	00d70023          	sb	a3,0(a4)
                    *w++ = 0xff;
    80207526:	00c700a3          	sb	a2,1(a4)
                switch (j) {
    8020752a:	ff1784e3          	beq	a5,a7,80207512 <emake+0x3aa>
    8020752e:	00678763          	beq	a5,t1,8020753c <emake+0x3d4>
            for (int j = 1; j <= CHAR_LONG_NAME; j++) {
    80207532:	2785                	addiw	a5,a5,1
    80207534:	efc78fe3          	beq	a5,t3,80207432 <emake+0x2ca>
    80207538:	8742                	mv	a4,a6
    8020753a:	bff9                	j	80207518 <emake+0x3b0>
                    case 11:    w = (uint8 *)de.lne.name3; break;
    8020753c:	f5043703          	ld	a4,-176(s0)
    80207540:	bfd9                	j	80207516 <emake+0x3ae>

0000000080207542 <edup>:
{
    80207542:	1101                	addi	sp,sp,-32
    80207544:	ec06                	sd	ra,24(sp)
    80207546:	e822                	sd	s0,16(sp)
    80207548:	e426                	sd	s1,8(sp)
    8020754a:	1000                	addi	s0,sp,32
    8020754c:	84aa                	mv	s1,a0
    if (entry != 0) {
    8020754e:	c515                	beqz	a0,8020757a <edup+0x38>
        acquire(&ecache.lock);
    80207550:	00026517          	auipc	a0,0x26
    80207554:	66850513          	addi	a0,a0,1640 # 8022dbb8 <ecache>
    80207558:	ffff9097          	auipc	ra,0xffff9
    8020755c:	196080e7          	jalr	406(ra) # 802006ee <acquire>
        entry->ref++;
    80207560:	1184a783          	lw	a5,280(s1)
    80207564:	2785                	addiw	a5,a5,1
    80207566:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020756a:	00026517          	auipc	a0,0x26
    8020756e:	64e50513          	addi	a0,a0,1614 # 8022dbb8 <ecache>
    80207572:	ffff9097          	auipc	ra,0xffff9
    80207576:	1d0080e7          	jalr	464(ra) # 80200742 <release>
}
    8020757a:	8526                	mv	a0,s1
    8020757c:	60e2                	ld	ra,24(sp)
    8020757e:	6442                	ld	s0,16(sp)
    80207580:	64a2                	ld	s1,8(sp)
    80207582:	6105                	addi	sp,sp,32
    80207584:	8082                	ret

0000000080207586 <eupdate>:
    if (!entry->dirty || entry->valid != 1) { return; }
    80207586:	11554783          	lbu	a5,277(a0)
    8020758a:	c3e5                	beqz	a5,8020766a <eupdate+0xe4>
{
    8020758c:	711d                	addi	sp,sp,-96
    8020758e:	ec86                	sd	ra,88(sp)
    80207590:	e8a2                	sd	s0,80(sp)
    80207592:	e4a6                	sd	s1,72(sp)
    80207594:	1080                	addi	s0,sp,96
    80207596:	84aa                	mv	s1,a0
    if (!entry->dirty || entry->valid != 1) { return; }
    80207598:	11651703          	lh	a4,278(a0)
    8020759c:	4785                	li	a5,1
    8020759e:	00f70763          	beq	a4,a5,802075ac <eupdate+0x26>
}
    802075a2:	60e6                	ld	ra,88(sp)
    802075a4:	6446                	ld	s0,80(sp)
    802075a6:	64a6                	ld	s1,72(sp)
    802075a8:	6125                	addi	sp,sp,96
    802075aa:	8082                	ret
    802075ac:	e0ca                	sd	s2,64(sp)
    802075ae:	fc4e                	sd	s3,56(sp)
    uint entcnt = 0;
    802075b0:	fc042623          	sw	zero,-52(s0)
    uint32 off = reloc_clus(entry->parent, entry->off, 0);
    802075b4:	4601                	li	a2,0
    802075b6:	11c52583          	lw	a1,284(a0)
    802075ba:	12053503          	ld	a0,288(a0)
    802075be:	fffff097          	auipc	ra,0xfffff
    802075c2:	256080e7          	jalr	598(ra) # 80206814 <reloc_clus>
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off, 1);
    802075c6:	1204b803          	ld	a6,288(s1)
    802075ca:	4785                	li	a5,1
    802075cc:	0005071b          	sext.w	a4,a0
    802075d0:	fcc40693          	addi	a3,s0,-52
    802075d4:	4601                	li	a2,0
    802075d6:	4581                	li	a1,0
    802075d8:	10c82503          	lw	a0,268(a6)
    802075dc:	fffff097          	auipc	ra,0xfffff
    802075e0:	348080e7          	jalr	840(ra) # 80206924 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802075e4:	fcc42583          	lw	a1,-52(s0)
    802075e8:	fbf5f593          	andi	a1,a1,-65
    802075ec:	fcb42623          	sw	a1,-52(s0)
    off = reloc_clus(entry->parent, entry->off + (entcnt << 5), 0);
    802075f0:	0055959b          	slliw	a1,a1,0x5
    802075f4:	11c4a783          	lw	a5,284(s1)
    802075f8:	4601                	li	a2,0
    802075fa:	9dbd                	addw	a1,a1,a5
    802075fc:	1204b503          	ld	a0,288(s1)
    80207600:	fffff097          	auipc	ra,0xfffff
    80207604:	214080e7          	jalr	532(ra) # 80206814 <reloc_clus>
    80207608:	0005099b          	sext.w	s3,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64)&de, off, sizeof(de));
    8020760c:	1204b503          	ld	a0,288(s1)
    80207610:	02000793          	li	a5,32
    80207614:	874e                	mv	a4,s3
    80207616:	fa840913          	addi	s2,s0,-88
    8020761a:	86ca                	mv	a3,s2
    8020761c:	4601                	li	a2,0
    8020761e:	4581                	li	a1,0
    80207620:	10c52503          	lw	a0,268(a0)
    80207624:	fffff097          	auipc	ra,0xfffff
    80207628:	300080e7          	jalr	768(ra) # 80206924 <rw_clus>
    de.sne.fst_clus_hi = (uint16)(entry->first_clus >> 16);
    8020762c:	1044a783          	lw	a5,260(s1)
    80207630:	0107d71b          	srliw	a4,a5,0x10
    80207634:	fae41e23          	sh	a4,-68(s0)
    de.sne.fst_clus_lo = (uint16)(entry->first_clus & 0xffff);
    80207638:	fcf41123          	sh	a5,-62(s0)
    de.sne.file_size = entry->file_size;
    8020763c:	1084a783          	lw	a5,264(s1)
    80207640:	fcf42223          	sw	a5,-60(s0)
    rw_clus(entry->parent->cur_clus, 1, 0, (uint64)&de, off, sizeof(de));
    80207644:	1204b503          	ld	a0,288(s1)
    80207648:	02000793          	li	a5,32
    8020764c:	874e                	mv	a4,s3
    8020764e:	86ca                	mv	a3,s2
    80207650:	4601                	li	a2,0
    80207652:	4585                	li	a1,1
    80207654:	10c52503          	lw	a0,268(a0)
    80207658:	fffff097          	auipc	ra,0xfffff
    8020765c:	2cc080e7          	jalr	716(ra) # 80206924 <rw_clus>
    entry->dirty = 0;
    80207660:	10048aa3          	sb	zero,277(s1)
    80207664:	6906                	ld	s2,64(sp)
    80207666:	79e2                	ld	s3,56(sp)
    80207668:	bf2d                	j	802075a2 <eupdate+0x1c>
    8020766a:	8082                	ret

000000008020766c <eremove>:
    if (entry->valid != 1) { return; }
    8020766c:	11651703          	lh	a4,278(a0)
    80207670:	4785                	li	a5,1
    80207672:	00f70363          	beq	a4,a5,80207678 <eremove+0xc>
    80207676:	8082                	ret
{
    80207678:	715d                	addi	sp,sp,-80
    8020767a:	e486                	sd	ra,72(sp)
    8020767c:	e0a2                	sd	s0,64(sp)
    8020767e:	fc26                	sd	s1,56(sp)
    80207680:	f84a                	sd	s2,48(sp)
    80207682:	f44e                	sd	s3,40(sp)
    80207684:	f052                	sd	s4,32(sp)
    80207686:	ec56                	sd	s5,24(sp)
    80207688:	0880                	addi	s0,sp,80
    8020768a:	89aa                	mv	s3,a0
    uint entcnt = 0;
    8020768c:	fa042e23          	sw	zero,-68(s0)
    uint32 off = entry->off;
    80207690:	11c52a03          	lw	s4,284(a0)
    uint32 off2 = reloc_clus(entry->parent, off, 0);
    80207694:	4601                	li	a2,0
    80207696:	85d2                	mv	a1,s4
    80207698:	12053503          	ld	a0,288(a0)
    8020769c:	fffff097          	auipc	ra,0xfffff
    802076a0:	178080e7          	jalr	376(ra) # 80206814 <reloc_clus>
    802076a4:	0005049b          	sext.w	s1,a0
    rw_clus(entry->parent->cur_clus, 0, 0, (uint64) &entcnt, off2, 1);
    802076a8:	1209b503          	ld	a0,288(s3)
    802076ac:	4785                	li	a5,1
    802076ae:	8726                	mv	a4,s1
    802076b0:	fbc40693          	addi	a3,s0,-68
    802076b4:	4601                	li	a2,0
    802076b6:	4581                	li	a1,0
    802076b8:	10c52503          	lw	a0,268(a0)
    802076bc:	fffff097          	auipc	ra,0xfffff
    802076c0:	268080e7          	jalr	616(ra) # 80206924 <rw_clus>
    entcnt &= ~LAST_LONG_ENTRY;
    802076c4:	fbc42783          	lw	a5,-68(s0)
    802076c8:	fbf7f793          	andi	a5,a5,-65
    802076cc:	faf42e23          	sw	a5,-68(s0)
    uint8 flag = EMPTY_ENTRY;
    802076d0:	5795                	li	a5,-27
    802076d2:	faf40da3          	sb	a5,-69(s0)
    for (int i = 0; i <= entcnt; i++) {
    802076d6:	4901                	li	s2,0
        rw_clus(entry->parent->cur_clus, 1, 0, (uint64) &flag, off2, 1);
    802076d8:	fbb40a93          	addi	s5,s0,-69
    802076dc:	1209b503          	ld	a0,288(s3)
    802076e0:	4785                	li	a5,1
    802076e2:	8726                	mv	a4,s1
    802076e4:	86d6                	mv	a3,s5
    802076e6:	4601                	li	a2,0
    802076e8:	4585                	li	a1,1
    802076ea:	10c52503          	lw	a0,268(a0)
    802076ee:	fffff097          	auipc	ra,0xfffff
    802076f2:	236080e7          	jalr	566(ra) # 80206924 <rw_clus>
        off += 32;
    802076f6:	020a0a1b          	addiw	s4,s4,32
        off2 = reloc_clus(entry->parent, off, 0);
    802076fa:	4601                	li	a2,0
    802076fc:	85d2                	mv	a1,s4
    802076fe:	1209b503          	ld	a0,288(s3)
    80207702:	fffff097          	auipc	ra,0xfffff
    80207706:	112080e7          	jalr	274(ra) # 80206814 <reloc_clus>
    8020770a:	0005049b          	sext.w	s1,a0
    for (int i = 0; i <= entcnt; i++) {
    8020770e:	0019079b          	addiw	a5,s2,1
    80207712:	0007891b          	sext.w	s2,a5
    80207716:	fbc42703          	lw	a4,-68(s0)
    8020771a:	fd2771e3          	bgeu	a4,s2,802076dc <eremove+0x70>
    entry->valid = -1;
    8020771e:	57fd                	li	a5,-1
    80207720:	10f99b23          	sh	a5,278(s3)
}
    80207724:	60a6                	ld	ra,72(sp)
    80207726:	6406                	ld	s0,64(sp)
    80207728:	74e2                	ld	s1,56(sp)
    8020772a:	7942                	ld	s2,48(sp)
    8020772c:	79a2                	ld	s3,40(sp)
    8020772e:	7a02                	ld	s4,32(sp)
    80207730:	6ae2                	ld	s5,24(sp)
    80207732:	6161                	addi	sp,sp,80
    80207734:	8082                	ret

0000000080207736 <etrunc>:
{
    80207736:	7179                	addi	sp,sp,-48
    80207738:	f406                	sd	ra,40(sp)
    8020773a:	f022                	sd	s0,32(sp)
    8020773c:	ec26                	sd	s1,24(sp)
    8020773e:	e052                	sd	s4,0(sp)
    80207740:	1800                	addi	s0,sp,48
    80207742:	8a2a                	mv	s4,a0
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    80207744:	10452483          	lw	s1,260(a0)
    80207748:	ffe4871b          	addiw	a4,s1,-2
    8020774c:	100007b7          	lui	a5,0x10000
    80207750:	17d5                	addi	a5,a5,-11 # ffffff5 <_entry-0x7020000b>
    80207752:	02e7ea63          	bltu	a5,a4,80207786 <etrunc+0x50>
    80207756:	e84a                	sd	s2,16(sp)
    80207758:	e44e                	sd	s3,8(sp)
    8020775a:	89be                	mv	s3,a5
        uint32 next = read_fat(clus);
    8020775c:	0004891b          	sext.w	s2,s1
    80207760:	8526                	mv	a0,s1
    80207762:	fffff097          	auipc	ra,0xfffff
    80207766:	e7c080e7          	jalr	-388(ra) # 802065de <read_fat>
    8020776a:	0005049b          	sext.w	s1,a0
    write_fat(cluster, 0);
    8020776e:	4581                	li	a1,0
    80207770:	854a                	mv	a0,s2
    80207772:	fffff097          	auipc	ra,0xfffff
    80207776:	022080e7          	jalr	34(ra) # 80206794 <write_fat>
    for (uint32 clus = entry->first_clus; clus >= 2 && clus < FAT32_EOC; ) {
    8020777a:	ffe4879b          	addiw	a5,s1,-2
    8020777e:	fcf9ffe3          	bgeu	s3,a5,8020775c <etrunc+0x26>
    80207782:	6942                	ld	s2,16(sp)
    80207784:	69a2                	ld	s3,8(sp)
    entry->file_size = 0;
    80207786:	100a2423          	sw	zero,264(s4)
    entry->first_clus = 0;
    8020778a:	100a2223          	sw	zero,260(s4)
    entry->dirty = 1;
    8020778e:	4785                	li	a5,1
    80207790:	10fa0aa3          	sb	a5,277(s4)
}
    80207794:	70a2                	ld	ra,40(sp)
    80207796:	7402                	ld	s0,32(sp)
    80207798:	64e2                	ld	s1,24(sp)
    8020779a:	6a02                	ld	s4,0(sp)
    8020779c:	6145                	addi	sp,sp,48
    8020779e:	8082                	ret

00000000802077a0 <elock>:
{
    802077a0:	1141                	addi	sp,sp,-16
    802077a2:	e406                	sd	ra,8(sp)
    802077a4:	e022                	sd	s0,0(sp)
    802077a6:	0800                	addi	s0,sp,16
    if (entry == 0 || entry->ref < 1)
    802077a8:	cd19                	beqz	a0,802077c6 <elock+0x26>
    802077aa:	11852783          	lw	a5,280(a0)
    802077ae:	00f05c63          	blez	a5,802077c6 <elock+0x26>
    acquiresleep(&entry->lock);
    802077b2:	13850513          	addi	a0,a0,312
    802077b6:	ffffd097          	auipc	ra,0xffffd
    802077ba:	a2a080e7          	jalr	-1494(ra) # 802041e0 <acquiresleep>
}
    802077be:	60a2                	ld	ra,8(sp)
    802077c0:	6402                	ld	s0,0(sp)
    802077c2:	0141                	addi	sp,sp,16
    802077c4:	8082                	ret
        panic("elock");
    802077c6:	00003517          	auipc	a0,0x3
    802077ca:	58250513          	addi	a0,a0,1410 # 8020ad48 <etext+0xd48>
    802077ce:	ffff9097          	auipc	ra,0xffff9
    802077d2:	976080e7          	jalr	-1674(ra) # 80200144 <panic>

00000000802077d6 <eunlock>:
{
    802077d6:	1101                	addi	sp,sp,-32
    802077d8:	ec06                	sd	ra,24(sp)
    802077da:	e822                	sd	s0,16(sp)
    802077dc:	e426                	sd	s1,8(sp)
    802077de:	e04a                	sd	s2,0(sp)
    802077e0:	1000                	addi	s0,sp,32
    if (entry == 0 || !holdingsleep(&entry->lock) || entry->ref < 1)
    802077e2:	c90d                	beqz	a0,80207814 <eunlock+0x3e>
    802077e4:	84aa                	mv	s1,a0
    802077e6:	13850913          	addi	s2,a0,312
    802077ea:	854a                	mv	a0,s2
    802077ec:	ffffd097          	auipc	ra,0xffffd
    802077f0:	a8e080e7          	jalr	-1394(ra) # 8020427a <holdingsleep>
    802077f4:	c105                	beqz	a0,80207814 <eunlock+0x3e>
    802077f6:	1184a783          	lw	a5,280(s1)
    802077fa:	00f05d63          	blez	a5,80207814 <eunlock+0x3e>
    releasesleep(&entry->lock);
    802077fe:	854a                	mv	a0,s2
    80207800:	ffffd097          	auipc	ra,0xffffd
    80207804:	a36080e7          	jalr	-1482(ra) # 80204236 <releasesleep>
}
    80207808:	60e2                	ld	ra,24(sp)
    8020780a:	6442                	ld	s0,16(sp)
    8020780c:	64a2                	ld	s1,8(sp)
    8020780e:	6902                	ld	s2,0(sp)
    80207810:	6105                	addi	sp,sp,32
    80207812:	8082                	ret
        panic("eunlock");
    80207814:	00003517          	auipc	a0,0x3
    80207818:	53c50513          	addi	a0,a0,1340 # 8020ad50 <etext+0xd50>
    8020781c:	ffff9097          	auipc	ra,0xffff9
    80207820:	928080e7          	jalr	-1752(ra) # 80200144 <panic>

0000000080207824 <eput>:
{
    80207824:	1101                	addi	sp,sp,-32
    80207826:	ec06                	sd	ra,24(sp)
    80207828:	e822                	sd	s0,16(sp)
    8020782a:	e426                	sd	s1,8(sp)
    8020782c:	1000                	addi	s0,sp,32
    8020782e:	84aa                	mv	s1,a0
    acquire(&ecache.lock);
    80207830:	00026517          	auipc	a0,0x26
    80207834:	38850513          	addi	a0,a0,904 # 8022dbb8 <ecache>
    80207838:	ffff9097          	auipc	ra,0xffff9
    8020783c:	eb6080e7          	jalr	-330(ra) # 802006ee <acquire>
    if (entry != &root && entry->valid != 0 && entry->ref == 1) {
    80207840:	00026797          	auipc	a5,0x26
    80207844:	21078793          	addi	a5,a5,528 # 8022da50 <root>
    80207848:	00f48a63          	beq	s1,a5,8020785c <eput+0x38>
    8020784c:	11649783          	lh	a5,278(s1)
    80207850:	c791                	beqz	a5,8020785c <eput+0x38>
    80207852:	1184a703          	lw	a4,280(s1)
    80207856:	4785                	li	a5,1
    80207858:	02f70463          	beq	a4,a5,80207880 <eput+0x5c>
    entry->ref--;
    8020785c:	1184a783          	lw	a5,280(s1)
    80207860:	37fd                	addiw	a5,a5,-1
    80207862:	10f4ac23          	sw	a5,280(s1)
    release(&ecache.lock);
    80207866:	00026517          	auipc	a0,0x26
    8020786a:	35250513          	addi	a0,a0,850 # 8022dbb8 <ecache>
    8020786e:	ffff9097          	auipc	ra,0xffff9
    80207872:	ed4080e7          	jalr	-300(ra) # 80200742 <release>
}
    80207876:	60e2                	ld	ra,24(sp)
    80207878:	6442                	ld	s0,16(sp)
    8020787a:	64a2                	ld	s1,8(sp)
    8020787c:	6105                	addi	sp,sp,32
    8020787e:	8082                	ret
    80207880:	e04a                	sd	s2,0(sp)
        acquiresleep(&entry->lock);
    80207882:	13848913          	addi	s2,s1,312
    80207886:	854a                	mv	a0,s2
    80207888:	ffffd097          	auipc	ra,0xffffd
    8020788c:	958080e7          	jalr	-1704(ra) # 802041e0 <acquiresleep>
        entry->next->prev = entry->prev;
    80207890:	1284b703          	ld	a4,296(s1)
    80207894:	1304b783          	ld	a5,304(s1)
    80207898:	12f73823          	sd	a5,304(a4)
        entry->prev->next = entry->next;
    8020789c:	1284b703          	ld	a4,296(s1)
    802078a0:	12e7b423          	sd	a4,296(a5)
        entry->next = root.next;
    802078a4:	00026797          	auipc	a5,0x26
    802078a8:	18478793          	addi	a5,a5,388 # 8022da28 <fat>
    802078ac:	1507b703          	ld	a4,336(a5)
    802078b0:	12e4b423          	sd	a4,296(s1)
        entry->prev = &root;
    802078b4:	00026697          	auipc	a3,0x26
    802078b8:	19c68693          	addi	a3,a3,412 # 8022da50 <root>
    802078bc:	12d4b823          	sd	a3,304(s1)
        root.next->prev = entry;
    802078c0:	12973823          	sd	s1,304(a4)
        root.next = entry;
    802078c4:	1497b823          	sd	s1,336(a5)
        release(&ecache.lock);
    802078c8:	00026517          	auipc	a0,0x26
    802078cc:	2f050513          	addi	a0,a0,752 # 8022dbb8 <ecache>
    802078d0:	ffff9097          	auipc	ra,0xffff9
    802078d4:	e72080e7          	jalr	-398(ra) # 80200742 <release>
        if (entry->valid == -1) {       // this means some one has called eremove()
    802078d8:	11649703          	lh	a4,278(s1)
    802078dc:	57fd                	li	a5,-1
    802078de:	06f70463          	beq	a4,a5,80207946 <eput+0x122>
            elock(entry->parent);
    802078e2:	1204b503          	ld	a0,288(s1)
    802078e6:	00000097          	auipc	ra,0x0
    802078ea:	eba080e7          	jalr	-326(ra) # 802077a0 <elock>
            eupdate(entry);
    802078ee:	8526                	mv	a0,s1
    802078f0:	00000097          	auipc	ra,0x0
    802078f4:	c96080e7          	jalr	-874(ra) # 80207586 <eupdate>
            eunlock(entry->parent);
    802078f8:	1204b503          	ld	a0,288(s1)
    802078fc:	00000097          	auipc	ra,0x0
    80207900:	eda080e7          	jalr	-294(ra) # 802077d6 <eunlock>
        releasesleep(&entry->lock);
    80207904:	854a                	mv	a0,s2
    80207906:	ffffd097          	auipc	ra,0xffffd
    8020790a:	930080e7          	jalr	-1744(ra) # 80204236 <releasesleep>
        struct dirent *eparent = entry->parent;
    8020790e:	1204b903          	ld	s2,288(s1)
        acquire(&ecache.lock);
    80207912:	00026517          	auipc	a0,0x26
    80207916:	2a650513          	addi	a0,a0,678 # 8022dbb8 <ecache>
    8020791a:	ffff9097          	auipc	ra,0xffff9
    8020791e:	dd4080e7          	jalr	-556(ra) # 802006ee <acquire>
        entry->ref--;
    80207922:	1184a783          	lw	a5,280(s1)
    80207926:	37fd                	addiw	a5,a5,-1
    80207928:	10f4ac23          	sw	a5,280(s1)
        release(&ecache.lock);
    8020792c:	00026517          	auipc	a0,0x26
    80207930:	28c50513          	addi	a0,a0,652 # 8022dbb8 <ecache>
    80207934:	ffff9097          	auipc	ra,0xffff9
    80207938:	e0e080e7          	jalr	-498(ra) # 80200742 <release>
        if (entry->ref == 0) {
    8020793c:	1184a783          	lw	a5,280(s1)
    80207940:	cb89                	beqz	a5,80207952 <eput+0x12e>
    80207942:	6902                	ld	s2,0(sp)
    80207944:	bf0d                	j	80207876 <eput+0x52>
            etrunc(entry);
    80207946:	8526                	mv	a0,s1
    80207948:	00000097          	auipc	ra,0x0
    8020794c:	dee080e7          	jalr	-530(ra) # 80207736 <etrunc>
    80207950:	bf55                	j	80207904 <eput+0xe0>
            eput(eparent);
    80207952:	854a                	mv	a0,s2
    80207954:	00000097          	auipc	ra,0x0
    80207958:	ed0080e7          	jalr	-304(ra) # 80207824 <eput>
    8020795c:	6902                	ld	s2,0(sp)
    8020795e:	bf21                	j	80207876 <eput+0x52>

0000000080207960 <estat>:
{
    80207960:	1141                	addi	sp,sp,-16
    80207962:	e422                	sd	s0,8(sp)
    80207964:	0800                	addi	s0,sp,16
  st->dev = de->dev;
    80207966:	11454783          	lbu	a5,276(a0)
    8020796a:	e19c                	sd	a5,0(a1)
  st->ino = 0;
    8020796c:	0005b423          	sd	zero,8(a1)
  st->type = (de->attribute & ATTR_DIRECTORY) ? T_DIR : T_FILE;
    80207970:	10054783          	lbu	a5,256(a0)
    80207974:	8bc1                	andi	a5,a5,16
    80207976:	0017b793          	seqz	a5,a5
    8020797a:	0785                	addi	a5,a5,1
    8020797c:	c99c                	sw	a5,16(a1)
  st->nlink = 1;
    8020797e:	4785                	li	a5,1
    80207980:	c9dc                	sw	a5,20(a1)
  st->size = de->file_size;
    80207982:	10856783          	lwu	a5,264(a0)
    80207986:	f99c                	sd	a5,48(a1)
}
    80207988:	6422                	ld	s0,8(sp)
    8020798a:	0141                	addi	sp,sp,16
    8020798c:	8082                	ret

000000008020798e <enext>:
 * @return  -1      meet the end of dir
 *          0       find empty slots
 *          1       find a file with all its entries
 */
int enext(struct dirent *dp, struct dirent *ep, uint off, int *count)
{
    8020798e:	7119                	addi	sp,sp,-128
    80207990:	fc86                	sd	ra,120(sp)
    80207992:	f8a2                	sd	s0,112(sp)
    80207994:	0100                	addi	s0,sp,128
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207996:	10054783          	lbu	a5,256(a0)
    8020799a:	8bc1                	andi	a5,a5,16
    8020799c:	cf8d                	beqz	a5,802079d6 <enext+0x48>
    8020799e:	f4a6                	sd	s1,104(sp)
    802079a0:	f0ca                	sd	s2,96(sp)
    802079a2:	ecce                	sd	s3,88(sp)
    802079a4:	e4d6                	sd	s5,72(sp)
    802079a6:	892a                	mv	s2,a0
    802079a8:	89ae                	mv	s3,a1
    802079aa:	84b2                	mv	s1,a2
    802079ac:	8ab6                	mv	s5,a3
        panic("enext not dir");
    if (ep->valid)
    802079ae:	11659783          	lh	a5,278(a1)
    802079b2:	e3b9                	bnez	a5,802079f8 <enext+0x6a>
        panic("enext ep valid");
    if (off % 32)
    802079b4:	01f67793          	andi	a5,a2,31
    802079b8:	efa9                	bnez	a5,80207a12 <enext+0x84>
        panic("enext not align");
    if (dp->valid != 1) { return -1; }
    802079ba:	11651703          	lh	a4,278(a0)
    802079be:	4785                	li	a5,1
    802079c0:	557d                	li	a0,-1
    802079c2:	06f70563          	beq	a4,a5,80207a2c <enext+0x9e>
            read_entry_info(ep, &de);
            return 1;
        }
    }
    return -1;
}
    802079c6:	74a6                	ld	s1,104(sp)
    802079c8:	7906                	ld	s2,96(sp)
    802079ca:	69e6                	ld	s3,88(sp)
    802079cc:	6aa6                	ld	s5,72(sp)
    802079ce:	70e6                	ld	ra,120(sp)
    802079d0:	7446                	ld	s0,112(sp)
    802079d2:	6109                	addi	sp,sp,128
    802079d4:	8082                	ret
    802079d6:	f4a6                	sd	s1,104(sp)
    802079d8:	f0ca                	sd	s2,96(sp)
    802079da:	ecce                	sd	s3,88(sp)
    802079dc:	e8d2                	sd	s4,80(sp)
    802079de:	e4d6                	sd	s5,72(sp)
    802079e0:	e0da                	sd	s6,64(sp)
    802079e2:	fc5e                	sd	s7,56(sp)
    802079e4:	f862                	sd	s8,48(sp)
    802079e6:	f466                	sd	s9,40(sp)
        panic("enext not dir");
    802079e8:	00003517          	auipc	a0,0x3
    802079ec:	37050513          	addi	a0,a0,880 # 8020ad58 <etext+0xd58>
    802079f0:	ffff8097          	auipc	ra,0xffff8
    802079f4:	754080e7          	jalr	1876(ra) # 80200144 <panic>
    802079f8:	e8d2                	sd	s4,80(sp)
    802079fa:	e0da                	sd	s6,64(sp)
    802079fc:	fc5e                	sd	s7,56(sp)
    802079fe:	f862                	sd	s8,48(sp)
    80207a00:	f466                	sd	s9,40(sp)
        panic("enext ep valid");
    80207a02:	00003517          	auipc	a0,0x3
    80207a06:	36650513          	addi	a0,a0,870 # 8020ad68 <etext+0xd68>
    80207a0a:	ffff8097          	auipc	ra,0xffff8
    80207a0e:	73a080e7          	jalr	1850(ra) # 80200144 <panic>
    80207a12:	e8d2                	sd	s4,80(sp)
    80207a14:	e0da                	sd	s6,64(sp)
    80207a16:	fc5e                	sd	s7,56(sp)
    80207a18:	f862                	sd	s8,48(sp)
    80207a1a:	f466                	sd	s9,40(sp)
        panic("enext not align");
    80207a1c:	00003517          	auipc	a0,0x3
    80207a20:	35c50513          	addi	a0,a0,860 # 8020ad78 <etext+0xd78>
    80207a24:	ffff8097          	auipc	ra,0xffff8
    80207a28:	720080e7          	jalr	1824(ra) # 80200144 <panic>
    80207a2c:	e8d2                	sd	s4,80(sp)
    80207a2e:	e0da                	sd	s6,64(sp)
    80207a30:	fc5e                	sd	s7,56(sp)
    80207a32:	f862                	sd	s8,48(sp)
    80207a34:	f466                	sd	s9,40(sp)
    memset(ep->filename, 0, FAT32_MAX_FILENAME + 1);
    80207a36:	10000613          	li	a2,256
    80207a3a:	4581                	li	a1,0
    80207a3c:	854e                	mv	a0,s3
    80207a3e:	ffff9097          	auipc	ra,0xffff9
    80207a42:	d4c080e7          	jalr	-692(ra) # 8020078a <memset>
    int cnt = 0;
    80207a46:	4b01                	li	s6,0
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a48:	5bfd                	li	s7,-1
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207a4a:	f8040a13          	addi	s4,s0,-128
        if (de.lne.order == EMPTY_ENTRY) {
    80207a4e:	0e500c13          	li	s8,229
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207a52:	4cbd                	li	s9,15
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a54:	a825                	j	80207a8c <enext+0xfe>
            cnt++;
    80207a56:	2b05                	addiw	s6,s6,1
            continue;
    80207a58:	a805                	j	80207a88 <enext+0xfa>
            *count = cnt;
    80207a5a:	016aa023          	sw	s6,0(s5)
            return 0;
    80207a5e:	4501                	li	a0,0
    80207a60:	6a46                	ld	s4,80(sp)
    80207a62:	6b06                	ld	s6,64(sp)
    80207a64:	7be2                	ld	s7,56(sp)
    80207a66:	7c42                	ld	s8,48(sp)
    80207a68:	7ca2                	ld	s9,40(sp)
    80207a6a:	bfb1                	j	802079c6 <enext+0x38>
            read_entry_name(ep->filename + (lcnt - 1) * CHAR_LONG_NAME, &de);
    80207a6c:	fff7079b          	addiw	a5,a4,-1
    80207a70:	0017951b          	slliw	a0,a5,0x1
    80207a74:	9d3d                	addw	a0,a0,a5
    80207a76:	0025151b          	slliw	a0,a0,0x2
    80207a7a:	9d3d                	addw	a0,a0,a5
    80207a7c:	85d2                	mv	a1,s4
    80207a7e:	954e                	add	a0,a0,s3
    80207a80:	fffff097          	auipc	ra,0xfffff
    80207a84:	134080e7          	jalr	308(ra) # 80206bb4 <read_entry_name>
    for (int off2; (off2 = reloc_clus(dp, off, 0)) != -1; off += 32) {
    80207a88:	0204849b          	addiw	s1,s1,32
    80207a8c:	4601                	li	a2,0
    80207a8e:	85a6                	mv	a1,s1
    80207a90:	854a                	mv	a0,s2
    80207a92:	fffff097          	auipc	ra,0xfffff
    80207a96:	d82080e7          	jalr	-638(ra) # 80206814 <reloc_clus>
    80207a9a:	0b750363          	beq	a0,s7,80207b40 <enext+0x1b2>
        if (rw_clus(dp->cur_clus, 0, 0, (uint64)&de, off2, 32) != 32 || de.lne.order == END_OF_ENTRY) {
    80207a9e:	02000793          	li	a5,32
    80207aa2:	0005071b          	sext.w	a4,a0
    80207aa6:	86d2                	mv	a3,s4
    80207aa8:	4601                	li	a2,0
    80207aaa:	4581                	li	a1,0
    80207aac:	10c92503          	lw	a0,268(s2)
    80207ab0:	fffff097          	auipc	ra,0xfffff
    80207ab4:	e74080e7          	jalr	-396(ra) # 80206924 <rw_clus>
    80207ab8:	2501                	sext.w	a0,a0
    80207aba:	02000793          	li	a5,32
    80207abe:	08f51763          	bne	a0,a5,80207b4c <enext+0x1be>
    80207ac2:	f8044783          	lbu	a5,-128(s0)
    80207ac6:	cbd1                	beqz	a5,80207b5a <enext+0x1cc>
        if (de.lne.order == EMPTY_ENTRY) {
    80207ac8:	f98787e3          	beq	a5,s8,80207a56 <enext+0xc8>
        } else if (cnt) {
    80207acc:	f80b17e3          	bnez	s6,80207a5a <enext+0xcc>
        if (de.lne.attr == ATTR_LONG_NAME) {
    80207ad0:	f8b44703          	lbu	a4,-117(s0)
    80207ad4:	01971d63          	bne	a4,s9,80207aee <enext+0x160>
            int lcnt = de.lne.order & ~LAST_LONG_ENTRY;
    80207ad8:	0bf7f713          	andi	a4,a5,191
            if (de.lne.order & LAST_LONG_ENTRY) {
    80207adc:	0407f793          	andi	a5,a5,64
    80207ae0:	d7d1                	beqz	a5,80207a6c <enext+0xde>
                *count = lcnt + 1;                              // plus the s-n-e;
    80207ae2:	0017079b          	addiw	a5,a4,1
    80207ae6:	00faa023          	sw	a5,0(s5)
                count = 0;
    80207aea:	4a81                	li	s5,0
    80207aec:	b741                	j	80207a6c <enext+0xde>
            if (count) {
    80207aee:	000a8c63          	beqz	s5,80207b06 <enext+0x178>
                *count = 1;
    80207af2:	4785                	li	a5,1
    80207af4:	00faa023          	sw	a5,0(s5)
                read_entry_name(ep->filename, &de);
    80207af8:	f8040593          	addi	a1,s0,-128
    80207afc:	854e                	mv	a0,s3
    80207afe:	fffff097          	auipc	ra,0xfffff
    80207b02:	0b6080e7          	jalr	182(ra) # 80206bb4 <read_entry_name>
    entry->attribute = d->sne.attr;
    80207b06:	f8b44783          	lbu	a5,-117(s0)
    80207b0a:	10f98023          	sb	a5,256(s3)
    entry->first_clus = ((uint32)d->sne.fst_clus_hi << 16) | d->sne.fst_clus_lo;
    80207b0e:	f9445783          	lhu	a5,-108(s0)
    80207b12:	0107979b          	slliw	a5,a5,0x10
    80207b16:	f9a45703          	lhu	a4,-102(s0)
    80207b1a:	8fd9                	or	a5,a5,a4
    80207b1c:	2781                	sext.w	a5,a5
    80207b1e:	10f9a223          	sw	a5,260(s3)
    entry->file_size = d->sne.file_size;
    80207b22:	f9c42703          	lw	a4,-100(s0)
    80207b26:	10e9a423          	sw	a4,264(s3)
    entry->cur_clus = entry->first_clus;
    80207b2a:	10f9a623          	sw	a5,268(s3)
    entry->clus_cnt = 0;
    80207b2e:	1009a823          	sw	zero,272(s3)
            return 1;
    80207b32:	4505                	li	a0,1
}
    80207b34:	6a46                	ld	s4,80(sp)
    80207b36:	6b06                	ld	s6,64(sp)
    80207b38:	7be2                	ld	s7,56(sp)
    80207b3a:	7c42                	ld	s8,48(sp)
    80207b3c:	7ca2                	ld	s9,40(sp)
    80207b3e:	b561                	j	802079c6 <enext+0x38>
    80207b40:	6a46                	ld	s4,80(sp)
    80207b42:	6b06                	ld	s6,64(sp)
    80207b44:	7be2                	ld	s7,56(sp)
    80207b46:	7c42                	ld	s8,48(sp)
    80207b48:	7ca2                	ld	s9,40(sp)
    80207b4a:	bdb5                	j	802079c6 <enext+0x38>
            return -1;
    80207b4c:	557d                	li	a0,-1
    80207b4e:	6a46                	ld	s4,80(sp)
    80207b50:	6b06                	ld	s6,64(sp)
    80207b52:	7be2                	ld	s7,56(sp)
    80207b54:	7c42                	ld	s8,48(sp)
    80207b56:	7ca2                	ld	s9,40(sp)
    80207b58:	b5bd                	j	802079c6 <enext+0x38>
    80207b5a:	557d                	li	a0,-1
    80207b5c:	6a46                	ld	s4,80(sp)
    80207b5e:	6b06                	ld	s6,64(sp)
    80207b60:	7be2                	ld	s7,56(sp)
    80207b62:	7c42                	ld	s8,48(sp)
    80207b64:	7ca2                	ld	s9,40(sp)
    80207b66:	b585                	j	802079c6 <enext+0x38>

0000000080207b68 <dirlookup>:
 * @param   dp          entry of a directory file
 * @param   filename    target filename
 * @param   poff        offset of proper empty entry slots from the beginning of the dir
 */
struct dirent *dirlookup(struct dirent *dp, char *filename, uint *poff)
{
    80207b68:	711d                	addi	sp,sp,-96
    80207b6a:	ec86                	sd	ra,88(sp)
    80207b6c:	e8a2                	sd	s0,80(sp)
    80207b6e:	e4a6                	sd	s1,72(sp)
    80207b70:	e0ca                	sd	s2,64(sp)
    80207b72:	fc4e                	sd	s3,56(sp)
    80207b74:	f456                	sd	s5,40(sp)
    80207b76:	1080                	addi	s0,sp,96
    if (!(dp->attribute & ATTR_DIRECTORY))
    80207b78:	10054783          	lbu	a5,256(a0)
    80207b7c:	8bc1                	andi	a5,a5,16
    80207b7e:	cbb1                	beqz	a5,80207bd2 <dirlookup+0x6a>
    80207b80:	84aa                	mv	s1,a0
    80207b82:	89ae                	mv	s3,a1
    80207b84:	8ab2                	mv	s5,a2
        panic("dirlookup not DIR");
    if (strncmp(filename, ".", FAT32_MAX_FILENAME) == 0) {
    80207b86:	0ff00613          	li	a2,255
    80207b8a:	00003597          	auipc	a1,0x3
    80207b8e:	21658593          	addi	a1,a1,534 # 8020ada0 <etext+0xda0>
    80207b92:	854e                	mv	a0,s3
    80207b94:	ffff9097          	auipc	ra,0xffff9
    80207b98:	cce080e7          	jalr	-818(ra) # 80200862 <strncmp>
    80207b9c:	c531                	beqz	a0,80207be8 <dirlookup+0x80>
        return edup(dp);
    } else if (strncmp(filename, "..", FAT32_MAX_FILENAME) == 0) {
    80207b9e:	0ff00613          	li	a2,255
    80207ba2:	00003597          	auipc	a1,0x3
    80207ba6:	20658593          	addi	a1,a1,518 # 8020ada8 <etext+0xda8>
    80207baa:	854e                	mv	a0,s3
    80207bac:	ffff9097          	auipc	ra,0xffff9
    80207bb0:	cb6080e7          	jalr	-842(ra) # 80200862 <strncmp>
    80207bb4:	e125                	bnez	a0,80207c14 <dirlookup+0xac>
        if (dp == &root) {
    80207bb6:	00026797          	auipc	a5,0x26
    80207bba:	e9a78793          	addi	a5,a5,-358 # 8022da50 <root>
    80207bbe:	04f48463          	beq	s1,a5,80207c06 <dirlookup+0x9e>
            return edup(&root);
        }
        return edup(dp->parent);
    80207bc2:	1204b503          	ld	a0,288(s1)
    80207bc6:	00000097          	auipc	ra,0x0
    80207bca:	97c080e7          	jalr	-1668(ra) # 80207542 <edup>
    80207bce:	892a                	mv	s2,a0
    80207bd0:	a015                	j	80207bf4 <dirlookup+0x8c>
    80207bd2:	f852                	sd	s4,48(sp)
    80207bd4:	f05a                	sd	s6,32(sp)
    80207bd6:	ec5e                	sd	s7,24(sp)
        panic("dirlookup not DIR");
    80207bd8:	00003517          	auipc	a0,0x3
    80207bdc:	1b050513          	addi	a0,a0,432 # 8020ad88 <etext+0xd88>
    80207be0:	ffff8097          	auipc	ra,0xffff8
    80207be4:	564080e7          	jalr	1380(ra) # 80200144 <panic>
        return edup(dp);
    80207be8:	8526                	mv	a0,s1
    80207bea:	00000097          	auipc	ra,0x0
    80207bee:	958080e7          	jalr	-1704(ra) # 80207542 <edup>
    80207bf2:	892a                	mv	s2,a0
    if (poff) {
        *poff = off;
    }
    eput(ep);
    return NULL;
}
    80207bf4:	854a                	mv	a0,s2
    80207bf6:	60e6                	ld	ra,88(sp)
    80207bf8:	6446                	ld	s0,80(sp)
    80207bfa:	64a6                	ld	s1,72(sp)
    80207bfc:	6906                	ld	s2,64(sp)
    80207bfe:	79e2                	ld	s3,56(sp)
    80207c00:	7aa2                	ld	s5,40(sp)
    80207c02:	6125                	addi	sp,sp,96
    80207c04:	8082                	ret
            return edup(&root);
    80207c06:	853e                	mv	a0,a5
    80207c08:	00000097          	auipc	ra,0x0
    80207c0c:	93a080e7          	jalr	-1734(ra) # 80207542 <edup>
    80207c10:	892a                	mv	s2,a0
    80207c12:	b7cd                	j	80207bf4 <dirlookup+0x8c>
    if (dp->valid != 1) {
    80207c14:	11649703          	lh	a4,278(s1)
    80207c18:	4785                	li	a5,1
        return NULL;
    80207c1a:	4901                	li	s2,0
    if (dp->valid != 1) {
    80207c1c:	fcf71ce3          	bne	a4,a5,80207bf4 <dirlookup+0x8c>
    struct dirent *ep = eget(dp, filename);
    80207c20:	85ce                	mv	a1,s3
    80207c22:	8526                	mv	a0,s1
    80207c24:	fffff097          	auipc	ra,0xfffff
    80207c28:	e7a080e7          	jalr	-390(ra) # 80206a9e <eget>
    80207c2c:	892a                	mv	s2,a0
    if (ep->valid == 1) { return ep; }                               // ecache hits
    80207c2e:	11651703          	lh	a4,278(a0)
    80207c32:	4785                	li	a5,1
    80207c34:	fcf700e3          	beq	a4,a5,80207bf4 <dirlookup+0x8c>
    80207c38:	f852                	sd	s4,48(sp)
    80207c3a:	f05a                	sd	s6,32(sp)
    80207c3c:	ec5e                	sd	s7,24(sp)
    int len = strlen(filename);
    80207c3e:	854e                	mv	a0,s3
    80207c40:	ffff9097          	auipc	ra,0xffff9
    80207c44:	cc6080e7          	jalr	-826(ra) # 80200906 <strlen>
    int count = 0;
    80207c48:	fa042623          	sw	zero,-84(s0)
    reloc_clus(dp, 0, 0);
    80207c4c:	4601                	li	a2,0
    80207c4e:	4581                	li	a1,0
    80207c50:	8526                	mv	a0,s1
    80207c52:	fffff097          	auipc	ra,0xfffff
    80207c56:	bc2080e7          	jalr	-1086(ra) # 80206814 <reloc_clus>
    uint off = 0;
    80207c5a:	4a01                	li	s4,0
    while ((type = enext(dp, ep, off, &count) != -1)) {
    80207c5c:	fac40b93          	addi	s7,s0,-84
    80207c60:	5b7d                	li	s6,-1
    80207c62:	86de                	mv	a3,s7
    80207c64:	8652                	mv	a2,s4
    80207c66:	85ca                	mv	a1,s2
    80207c68:	8526                	mv	a0,s1
    80207c6a:	00000097          	auipc	ra,0x0
    80207c6e:	d24080e7          	jalr	-732(ra) # 8020798e <enext>
    80207c72:	05650263          	beq	a0,s6,80207cb6 <dirlookup+0x14e>
        } else if (strncmp(filename, ep->filename, FAT32_MAX_FILENAME) == 0) {
    80207c76:	0ff00613          	li	a2,255
    80207c7a:	85ca                	mv	a1,s2
    80207c7c:	854e                	mv	a0,s3
    80207c7e:	ffff9097          	auipc	ra,0xffff9
    80207c82:	be4080e7          	jalr	-1052(ra) # 80200862 <strncmp>
    80207c86:	c901                	beqz	a0,80207c96 <dirlookup+0x12e>
        off += count << 5;
    80207c88:	fac42783          	lw	a5,-84(s0)
    80207c8c:	0057979b          	slliw	a5,a5,0x5
    80207c90:	01478a3b          	addw	s4,a5,s4
    80207c94:	b7f9                	j	80207c62 <dirlookup+0xfa>
            ep->parent = edup(dp);
    80207c96:	8526                	mv	a0,s1
    80207c98:	00000097          	auipc	ra,0x0
    80207c9c:	8aa080e7          	jalr	-1878(ra) # 80207542 <edup>
    80207ca0:	12a93023          	sd	a0,288(s2)
            ep->off = off;
    80207ca4:	11492e23          	sw	s4,284(s2)
            ep->valid = 1;
    80207ca8:	4785                	li	a5,1
    80207caa:	10f91b23          	sh	a5,278(s2)
            return ep;
    80207cae:	7a42                	ld	s4,48(sp)
    80207cb0:	7b02                	ld	s6,32(sp)
    80207cb2:	6be2                	ld	s7,24(sp)
    80207cb4:	b781                	j	80207bf4 <dirlookup+0x8c>
    if (poff) {
    80207cb6:	000a8463          	beqz	s5,80207cbe <dirlookup+0x156>
        *poff = off;
    80207cba:	014aa023          	sw	s4,0(s5)
    eput(ep);
    80207cbe:	854a                	mv	a0,s2
    80207cc0:	00000097          	auipc	ra,0x0
    80207cc4:	b64080e7          	jalr	-1180(ra) # 80207824 <eput>
    return NULL;
    80207cc8:	4901                	li	s2,0
    80207cca:	7a42                	ld	s4,48(sp)
    80207ccc:	7b02                	ld	s6,32(sp)
    80207cce:	6be2                	ld	s7,24(sp)
    80207cd0:	b715                	j	80207bf4 <dirlookup+0x8c>

0000000080207cd2 <ealloc>:
{
    80207cd2:	715d                	addi	sp,sp,-80
    80207cd4:	e486                	sd	ra,72(sp)
    80207cd6:	e0a2                	sd	s0,64(sp)
    80207cd8:	f84a                	sd	s2,48(sp)
    80207cda:	0880                	addi	s0,sp,80
    80207cdc:	892a                	mv	s2,a0
    if (!(dp->attribute & ATTR_DIRECTORY)) {
    80207cde:	10054783          	lbu	a5,256(a0)
    80207ce2:	8bc1                	andi	a5,a5,16
    80207ce4:	cba1                	beqz	a5,80207d34 <ealloc+0x62>
    80207ce6:	fc26                	sd	s1,56(sp)
    80207ce8:	f052                	sd	s4,32(sp)
    80207cea:	852e                	mv	a0,a1
    80207cec:	8a32                	mv	s4,a2
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207cee:	11691703          	lh	a4,278(s2)
    80207cf2:	4785                	li	a5,1
        return NULL;
    80207cf4:	4481                	li	s1,0
    if (dp->valid != 1 || !(name = formatname(name))) {        // detect illegal character
    80207cf6:	02f71763          	bne	a4,a5,80207d24 <ealloc+0x52>
    80207cfa:	f44e                	sd	s3,40(sp)
    80207cfc:	fffff097          	auipc	ra,0xfffff
    80207d00:	3ac080e7          	jalr	940(ra) # 802070a8 <formatname>
    80207d04:	89aa                	mv	s3,a0
    80207d06:	10050c63          	beqz	a0,80207e1e <ealloc+0x14c>
    uint off = 0;
    80207d0a:	fa042e23          	sw	zero,-68(s0)
    if ((ep = dirlookup(dp, name, &off)) != 0) {      // entry exists
    80207d0e:	fbc40613          	addi	a2,s0,-68
    80207d12:	85aa                	mv	a1,a0
    80207d14:	854a                	mv	a0,s2
    80207d16:	00000097          	auipc	ra,0x0
    80207d1a:	e52080e7          	jalr	-430(ra) # 80207b68 <dirlookup>
    80207d1e:	84aa                	mv	s1,a0
    80207d20:	c515                	beqz	a0,80207d4c <ealloc+0x7a>
    80207d22:	79a2                	ld	s3,40(sp)
}
    80207d24:	8526                	mv	a0,s1
    80207d26:	74e2                	ld	s1,56(sp)
    80207d28:	7a02                	ld	s4,32(sp)
    80207d2a:	60a6                	ld	ra,72(sp)
    80207d2c:	6406                	ld	s0,64(sp)
    80207d2e:	7942                	ld	s2,48(sp)
    80207d30:	6161                	addi	sp,sp,80
    80207d32:	8082                	ret
    80207d34:	fc26                	sd	s1,56(sp)
    80207d36:	f44e                	sd	s3,40(sp)
    80207d38:	f052                	sd	s4,32(sp)
    80207d3a:	ec56                	sd	s5,24(sp)
        panic("ealloc not dir");
    80207d3c:	00003517          	auipc	a0,0x3
    80207d40:	07450513          	addi	a0,a0,116 # 8020adb0 <etext+0xdb0>
    80207d44:	ffff8097          	auipc	ra,0xffff8
    80207d48:	400080e7          	jalr	1024(ra) # 80200144 <panic>
    80207d4c:	ec56                	sd	s5,24(sp)
    ep = eget(dp, name);
    80207d4e:	85ce                	mv	a1,s3
    80207d50:	854a                	mv	a0,s2
    80207d52:	fffff097          	auipc	ra,0xfffff
    80207d56:	d4c080e7          	jalr	-692(ra) # 80206a9e <eget>
    80207d5a:	84aa                	mv	s1,a0
    elock(ep);
    80207d5c:	00000097          	auipc	ra,0x0
    80207d60:	a44080e7          	jalr	-1468(ra) # 802077a0 <elock>
    ep->attribute = attr;
    80207d64:	11448023          	sb	s4,256(s1)
    ep->file_size = 0;
    80207d68:	1004a423          	sw	zero,264(s1)
    ep->first_clus = 0;
    80207d6c:	1004a223          	sw	zero,260(s1)
    ep->parent = edup(dp);
    80207d70:	854a                	mv	a0,s2
    80207d72:	fffff097          	auipc	ra,0xfffff
    80207d76:	7d0080e7          	jalr	2000(ra) # 80207542 <edup>
    80207d7a:	12a4b023          	sd	a0,288(s1)
    ep->off = off;
    80207d7e:	fbc42a83          	lw	s5,-68(s0)
    80207d82:	1154ae23          	sw	s5,284(s1)
    ep->clus_cnt = 0;
    80207d86:	1004a823          	sw	zero,272(s1)
    ep->cur_clus = 0;
    80207d8a:	1004a623          	sw	zero,268(s1)
    ep->dirty = 0;
    80207d8e:	10048aa3          	sb	zero,277(s1)
    strncpy(ep->filename, name, FAT32_MAX_FILENAME);
    80207d92:	0ff00613          	li	a2,255
    80207d96:	85ce                	mv	a1,s3
    80207d98:	8526                	mv	a0,s1
    80207d9a:	ffff9097          	auipc	ra,0xffff9
    80207d9e:	afe080e7          	jalr	-1282(ra) # 80200898 <strncpy>
    ep->filename[FAT32_MAX_FILENAME] = '\0';
    80207da2:	0e048fa3          	sb	zero,255(s1)
    if (attr == ATTR_DIRECTORY) {    // generate "." and ".." for ep
    80207da6:	47c1                	li	a5,16
    80207da8:	02fa0a63          	beq	s4,a5,80207ddc <ealloc+0x10a>
        ep->attribute |= ATTR_ARCHIVE;
    80207dac:	1004c783          	lbu	a5,256(s1)
    80207db0:	0207e793          	ori	a5,a5,32
    80207db4:	10f48023          	sb	a5,256(s1)
    emake(dp, ep, off);
    80207db8:	8656                	mv	a2,s5
    80207dba:	85a6                	mv	a1,s1
    80207dbc:	854a                	mv	a0,s2
    80207dbe:	fffff097          	auipc	ra,0xfffff
    80207dc2:	3aa080e7          	jalr	938(ra) # 80207168 <emake>
    ep->valid = 1;
    80207dc6:	4785                	li	a5,1
    80207dc8:	10f49b23          	sh	a5,278(s1)
    eunlock(ep);
    80207dcc:	8526                	mv	a0,s1
    80207dce:	00000097          	auipc	ra,0x0
    80207dd2:	a08080e7          	jalr	-1528(ra) # 802077d6 <eunlock>
    return ep;
    80207dd6:	79a2                	ld	s3,40(sp)
    80207dd8:	6ae2                	ld	s5,24(sp)
    80207dda:	b7a9                	j	80207d24 <ealloc+0x52>
        ep->attribute |= ATTR_DIRECTORY;
    80207ddc:	1004c783          	lbu	a5,256(s1)
    80207de0:	0107e793          	ori	a5,a5,16
    80207de4:	10f48023          	sb	a5,256(s1)
        ep->cur_clus = ep->first_clus = alloc_clus(dp->dev);
    80207de8:	11494503          	lbu	a0,276(s2)
    80207dec:	fffff097          	auipc	ra,0xfffff
    80207df0:	868080e7          	jalr	-1944(ra) # 80206654 <alloc_clus>
    80207df4:	2501                	sext.w	a0,a0
    80207df6:	10a4a223          	sw	a0,260(s1)
    80207dfa:	10a4a623          	sw	a0,268(s1)
        emake(ep, ep, 0);
    80207dfe:	4601                	li	a2,0
    80207e00:	85a6                	mv	a1,s1
    80207e02:	8526                	mv	a0,s1
    80207e04:	fffff097          	auipc	ra,0xfffff
    80207e08:	364080e7          	jalr	868(ra) # 80207168 <emake>
        emake(ep, dp, 32);
    80207e0c:	02000613          	li	a2,32
    80207e10:	85ca                	mv	a1,s2
    80207e12:	8526                	mv	a0,s1
    80207e14:	fffff097          	auipc	ra,0xfffff
    80207e18:	354080e7          	jalr	852(ra) # 80207168 <emake>
    80207e1c:	bf71                	j	80207db8 <ealloc+0xe6>
        return NULL;
    80207e1e:	84aa                	mv	s1,a0
    80207e20:	79a2                	ld	s3,40(sp)
    80207e22:	b709                	j	80207d24 <ealloc+0x52>

0000000080207e24 <lookup_path>:
    return path;
}

// FAT32 version of namex in xv6's original file system.
static struct dirent *lookup_path(char *path, int parent, char *name)
{
    80207e24:	715d                	addi	sp,sp,-80
    80207e26:	e486                	sd	ra,72(sp)
    80207e28:	e0a2                	sd	s0,64(sp)
    80207e2a:	fc26                	sd	s1,56(sp)
    80207e2c:	f44e                	sd	s3,40(sp)
    80207e2e:	ec56                	sd	s5,24(sp)
    80207e30:	e85a                	sd	s6,16(sp)
    80207e32:	0880                	addi	s0,sp,80
    80207e34:	84aa                	mv	s1,a0
    80207e36:	8b2e                	mv	s6,a1
    80207e38:	8ab2                	mv	s5,a2
    struct dirent *entry, *next;
    if (*path == '/') {
    80207e3a:	00054783          	lbu	a5,0(a0)
    80207e3e:	02f00713          	li	a4,47
    80207e42:	02e78a63          	beq	a5,a4,80207e76 <lookup_path+0x52>
        entry = edup(&root);
    } else if (*path != '\0') {
        entry = edup(myproc()->cwd);
    } else {
        return NULL;
    80207e46:	4981                	li	s3,0
    } else if (*path != '\0') {
    80207e48:	c7a5                	beqz	a5,80207eb0 <lookup_path+0x8c>
    80207e4a:	f84a                	sd	s2,48(sp)
    80207e4c:	f052                	sd	s4,32(sp)
    80207e4e:	e45e                	sd	s7,8(sp)
    80207e50:	e062                	sd	s8,0(sp)
        entry = edup(myproc()->cwd);
    80207e52:	ffffa097          	auipc	ra,0xffffa
    80207e56:	dca080e7          	jalr	-566(ra) # 80201c1c <myproc>
    80207e5a:	15853503          	ld	a0,344(a0)
    80207e5e:	fffff097          	auipc	ra,0xfffff
    80207e62:	6e4080e7          	jalr	1764(ra) # 80207542 <edup>
    80207e66:	89aa                	mv	s3,a0
    while (*path == '/') {
    80207e68:	02f00913          	li	s2,47
    if (len > FAT32_MAX_FILENAME) {
    80207e6c:	0ff00b93          	li	s7,255
    80207e70:	0ff00c13          	li	s8,255
    80207e74:	a8f5                	j	80207f70 <lookup_path+0x14c>
    80207e76:	f84a                	sd	s2,48(sp)
    80207e78:	f052                	sd	s4,32(sp)
    80207e7a:	e45e                	sd	s7,8(sp)
    80207e7c:	e062                	sd	s8,0(sp)
        entry = edup(&root);
    80207e7e:	00026517          	auipc	a0,0x26
    80207e82:	bd250513          	addi	a0,a0,-1070 # 8022da50 <root>
    80207e86:	fffff097          	auipc	ra,0xfffff
    80207e8a:	6bc080e7          	jalr	1724(ra) # 80207542 <edup>
    80207e8e:	89aa                	mv	s3,a0
    80207e90:	bfe1                	j	80207e68 <lookup_path+0x44>
    }
    while ((path = skipelem(path, name)) != 0) {
        elock(entry);
        if (!(entry->attribute & ATTR_DIRECTORY)) {
            eunlock(entry);
    80207e92:	854e                	mv	a0,s3
    80207e94:	00000097          	auipc	ra,0x0
    80207e98:	942080e7          	jalr	-1726(ra) # 802077d6 <eunlock>
            eput(entry);
    80207e9c:	854e                	mv	a0,s3
    80207e9e:	00000097          	auipc	ra,0x0
    80207ea2:	986080e7          	jalr	-1658(ra) # 80207824 <eput>
            return NULL;
    80207ea6:	4981                	li	s3,0
    80207ea8:	7942                	ld	s2,48(sp)
    80207eaa:	7a02                	ld	s4,32(sp)
    80207eac:	6ba2                	ld	s7,8(sp)
    80207eae:	6c02                	ld	s8,0(sp)
    if (parent) {
        eput(entry);
        return NULL;
    }
    return entry;
}
    80207eb0:	854e                	mv	a0,s3
    80207eb2:	60a6                	ld	ra,72(sp)
    80207eb4:	6406                	ld	s0,64(sp)
    80207eb6:	74e2                	ld	s1,56(sp)
    80207eb8:	79a2                	ld	s3,40(sp)
    80207eba:	6ae2                	ld	s5,24(sp)
    80207ebc:	6b42                	ld	s6,16(sp)
    80207ebe:	6161                	addi	sp,sp,80
    80207ec0:	8082                	ret
            eunlock(entry);
    80207ec2:	854e                	mv	a0,s3
    80207ec4:	00000097          	auipc	ra,0x0
    80207ec8:	912080e7          	jalr	-1774(ra) # 802077d6 <eunlock>
            return entry;
    80207ecc:	7942                	ld	s2,48(sp)
    80207ece:	7a02                	ld	s4,32(sp)
    80207ed0:	6ba2                	ld	s7,8(sp)
    80207ed2:	6c02                	ld	s8,0(sp)
    80207ed4:	bff1                	j	80207eb0 <lookup_path+0x8c>
            eunlock(entry);
    80207ed6:	854e                	mv	a0,s3
    80207ed8:	00000097          	auipc	ra,0x0
    80207edc:	8fe080e7          	jalr	-1794(ra) # 802077d6 <eunlock>
            eput(entry);
    80207ee0:	854e                	mv	a0,s3
    80207ee2:	00000097          	auipc	ra,0x0
    80207ee6:	942080e7          	jalr	-1726(ra) # 80207824 <eput>
            return NULL;
    80207eea:	89d2                	mv	s3,s4
    80207eec:	7942                	ld	s2,48(sp)
    80207eee:	7a02                	ld	s4,32(sp)
    80207ef0:	6ba2                	ld	s7,8(sp)
    80207ef2:	6c02                	ld	s8,0(sp)
    80207ef4:	bf75                	j	80207eb0 <lookup_path+0x8c>
    int len = path - s;
    80207ef6:	40b487b3          	sub	a5,s1,a1
    80207efa:	863e                	mv	a2,a5
    if (len > FAT32_MAX_FILENAME) {
    80207efc:	2781                	sext.w	a5,a5
    80207efe:	00fbd363          	bge	s7,a5,80207f04 <lookup_path+0xe0>
    80207f02:	8662                	mv	a2,s8
    80207f04:	0006079b          	sext.w	a5,a2
    name[len] = 0;
    80207f08:	97d6                	add	a5,a5,s5
    80207f0a:	00078023          	sb	zero,0(a5)
    memmove(name, s, len);
    80207f0e:	2601                	sext.w	a2,a2
    80207f10:	8556                	mv	a0,s5
    80207f12:	ffff9097          	auipc	ra,0xffff9
    80207f16:	8d4080e7          	jalr	-1836(ra) # 802007e6 <memmove>
    while (*path == '/') {
    80207f1a:	0004c783          	lbu	a5,0(s1)
    80207f1e:	01279763          	bne	a5,s2,80207f2c <lookup_path+0x108>
        path++;
    80207f22:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80207f24:	0004c783          	lbu	a5,0(s1)
    80207f28:	ff278de3          	beq	a5,s2,80207f22 <lookup_path+0xfe>
        elock(entry);
    80207f2c:	854e                	mv	a0,s3
    80207f2e:	00000097          	auipc	ra,0x0
    80207f32:	872080e7          	jalr	-1934(ra) # 802077a0 <elock>
        if (!(entry->attribute & ATTR_DIRECTORY)) {
    80207f36:	1009c783          	lbu	a5,256(s3)
    80207f3a:	8bc1                	andi	a5,a5,16
    80207f3c:	dbb9                	beqz	a5,80207e92 <lookup_path+0x6e>
        if (parent && *path == '\0') {
    80207f3e:	000b0563          	beqz	s6,80207f48 <lookup_path+0x124>
    80207f42:	0004c783          	lbu	a5,0(s1)
    80207f46:	dfb5                	beqz	a5,80207ec2 <lookup_path+0x9e>
        if ((next = dirlookup(entry, name, 0)) == 0) {
    80207f48:	4601                	li	a2,0
    80207f4a:	85d6                	mv	a1,s5
    80207f4c:	854e                	mv	a0,s3
    80207f4e:	00000097          	auipc	ra,0x0
    80207f52:	c1a080e7          	jalr	-998(ra) # 80207b68 <dirlookup>
    80207f56:	8a2a                	mv	s4,a0
    80207f58:	dd3d                	beqz	a0,80207ed6 <lookup_path+0xb2>
        eunlock(entry);
    80207f5a:	854e                	mv	a0,s3
    80207f5c:	00000097          	auipc	ra,0x0
    80207f60:	87a080e7          	jalr	-1926(ra) # 802077d6 <eunlock>
        eput(entry);
    80207f64:	854e                	mv	a0,s3
    80207f66:	00000097          	auipc	ra,0x0
    80207f6a:	8be080e7          	jalr	-1858(ra) # 80207824 <eput>
        entry = next;
    80207f6e:	89d2                	mv	s3,s4
    while (*path == '/') {
    80207f70:	0004c783          	lbu	a5,0(s1)
    80207f74:	05279463          	bne	a5,s2,80207fbc <lookup_path+0x198>
        path++;
    80207f78:	0485                	addi	s1,s1,1
    while (*path == '/') {
    80207f7a:	0004c783          	lbu	a5,0(s1)
    80207f7e:	ff278de3          	beq	a5,s2,80207f78 <lookup_path+0x154>
    if (*path == 0) { return NULL; }
    80207f82:	cb99                	beqz	a5,80207f98 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80207f84:	85a6                	mv	a1,s1
    80207f86:	f72788e3          	beq	a5,s2,80207ef6 <lookup_path+0xd2>
    80207f8a:	d7b5                	beqz	a5,80207ef6 <lookup_path+0xd2>
        path++;
    80207f8c:	0485                	addi	s1,s1,1
    while (*path != '/' && *path != 0) {
    80207f8e:	0004c783          	lbu	a5,0(s1)
    80207f92:	ff279ce3          	bne	a5,s2,80207f8a <lookup_path+0x166>
    80207f96:	b785                	j	80207ef6 <lookup_path+0xd2>
    if (parent) {
    80207f98:	000b1763          	bnez	s6,80207fa6 <lookup_path+0x182>
    80207f9c:	7942                	ld	s2,48(sp)
    80207f9e:	7a02                	ld	s4,32(sp)
    80207fa0:	6ba2                	ld	s7,8(sp)
    80207fa2:	6c02                	ld	s8,0(sp)
    80207fa4:	b731                	j	80207eb0 <lookup_path+0x8c>
        eput(entry);
    80207fa6:	854e                	mv	a0,s3
    80207fa8:	00000097          	auipc	ra,0x0
    80207fac:	87c080e7          	jalr	-1924(ra) # 80207824 <eput>
        return NULL;
    80207fb0:	4981                	li	s3,0
    80207fb2:	7942                	ld	s2,48(sp)
    80207fb4:	7a02                	ld	s4,32(sp)
    80207fb6:	6ba2                	ld	s7,8(sp)
    80207fb8:	6c02                	ld	s8,0(sp)
    80207fba:	bddd                	j	80207eb0 <lookup_path+0x8c>
    if (*path == 0) { return NULL; }
    80207fbc:	dff1                	beqz	a5,80207f98 <lookup_path+0x174>
    while (*path != '/' && *path != 0) {
    80207fbe:	0004c783          	lbu	a5,0(s1)
    80207fc2:	85a6                	mv	a1,s1
    80207fc4:	b7d9                	j	80207f8a <lookup_path+0x166>

0000000080207fc6 <ename>:

struct dirent *ename(char *path)
{
    80207fc6:	716d                	addi	sp,sp,-272
    80207fc8:	e606                	sd	ra,264(sp)
    80207fca:	e222                	sd	s0,256(sp)
    80207fcc:	0a00                	addi	s0,sp,272
    char name[FAT32_MAX_FILENAME + 1];
    return lookup_path(path, 0, name);
    80207fce:	ef040613          	addi	a2,s0,-272
    80207fd2:	4581                	li	a1,0
    80207fd4:	00000097          	auipc	ra,0x0
    80207fd8:	e50080e7          	jalr	-432(ra) # 80207e24 <lookup_path>
}
    80207fdc:	60b2                	ld	ra,264(sp)
    80207fde:	6412                	ld	s0,256(sp)
    80207fe0:	6151                	addi	sp,sp,272
    80207fe2:	8082                	ret

0000000080207fe4 <enameparent>:

struct dirent *enameparent(char *path, char *name)
{
    80207fe4:	1141                	addi	sp,sp,-16
    80207fe6:	e406                	sd	ra,8(sp)
    80207fe8:	e022                	sd	s0,0(sp)
    80207fea:	0800                	addi	s0,sp,16
    80207fec:	862e                	mv	a2,a1
    return lookup_path(path, 1, name);
    80207fee:	4585                	li	a1,1
    80207ff0:	00000097          	auipc	ra,0x0
    80207ff4:	e34080e7          	jalr	-460(ra) # 80207e24 <lookup_path>
}
    80207ff8:	60a2                	ld	ra,8(sp)
    80207ffa:	6402                	ld	s0,0(sp)
    80207ffc:	0141                	addi	sp,sp,16
    80207ffe:	8082                	ret

0000000080208000 <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    80208000:	1141                	addi	sp,sp,-16
    80208002:	e422                	sd	s0,8(sp)
    80208004:	0800                	addi	s0,sp,16
	writed(1, PLIC_V + DISK_IRQ * sizeof(uint32));
    80208006:	00fc37b7          	lui	a5,0xfc3
    8020800a:	07ba                	slli	a5,a5,0xe
    8020800c:	4705                	li	a4,1
    8020800e:	c3d8                	sw	a4,4(a5)
	writed(1, PLIC_V + UART_IRQ * sizeof(uint32));
    80208010:	00fc37b7          	lui	a5,0xfc3
    80208014:	07ba                	slli	a5,a5,0xe
    80208016:	d798                	sw	a4,40(a5)

	#ifdef DEBUG 
	printf("plicinit\n");
	#endif 
}
    80208018:	6422                	ld	s0,8(sp)
    8020801a:	0141                	addi	sp,sp,16
    8020801c:	8082                	ret

000000008020801e <plicinithart>:

void
plicinithart(void)
{
    8020801e:	1141                	addi	sp,sp,-16
    80208020:	e406                	sd	ra,8(sp)
    80208022:	e022                	sd	s0,0(sp)
    80208024:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80208026:	ffffa097          	auipc	ra,0xffffa
    8020802a:	bca080e7          	jalr	-1078(ra) # 80201bf0 <cpuid>
  #ifdef QEMU
  // set uart's enable bit for this hart's S-mode. 
  *(uint32*)PLIC_SENABLE(hart)= (1 << UART_IRQ) | (1 << DISK_IRQ);
    8020802e:	0085171b          	slliw	a4,a0,0x8
    80208032:	01f867b7          	lui	a5,0x1f86
    80208036:	0785                	addi	a5,a5,1 # 1f86001 <_entry-0x7e279fff>
    80208038:	07b6                	slli	a5,a5,0xd
    8020803a:	97ba                	add	a5,a5,a4
    8020803c:	40200713          	li	a4,1026
    80208040:	08e7a023          	sw	a4,128(a5)
  // set this hart's S-mode priority threshold to 0.
  *(uint32*)PLIC_SPRIORITY(hart) = 0;
    80208044:	00d5151b          	slliw	a0,a0,0xd
    80208048:	03f0c7b7          	lui	a5,0x3f0c
    8020804c:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    80208050:	07b2                	slli	a5,a5,0xc
    80208052:	97aa                	add	a5,a5,a0
    80208054:	0007a023          	sw	zero,0(a5)
  *(hart0_m_int_enable_hi) = readd(hart0_m_int_enable_hi) | (1 << (UART_IRQ % 32));
  #endif
  #ifdef DEBUG
  printf("plicinithart\n");
  #endif
}
    80208058:	60a2                	ld	ra,8(sp)
    8020805a:	6402                	ld	s0,0(sp)
    8020805c:	0141                	addi	sp,sp,16
    8020805e:	8082                	ret

0000000080208060 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80208060:	1141                	addi	sp,sp,-16
    80208062:	e406                	sd	ra,8(sp)
    80208064:	e022                	sd	s0,0(sp)
    80208066:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80208068:	ffffa097          	auipc	ra,0xffffa
    8020806c:	b88080e7          	jalr	-1144(ra) # 80201bf0 <cpuid>
  int irq;
  #ifndef QEMU
  irq = *(uint32*)PLIC_MCLAIM(hart);
  #else
  irq = *(uint32*)PLIC_SCLAIM(hart);
    80208070:	00d5151b          	slliw	a0,a0,0xd
    80208074:	03f0c7b7          	lui	a5,0x3f0c
    80208078:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    8020807c:	07b2                	slli	a5,a5,0xc
    8020807e:	97aa                	add	a5,a5,a0
  #endif
  return irq;
}
    80208080:	43c8                	lw	a0,4(a5)
    80208082:	60a2                	ld	ra,8(sp)
    80208084:	6402                	ld	s0,0(sp)
    80208086:	0141                	addi	sp,sp,16
    80208088:	8082                	ret

000000008020808a <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    8020808a:	1101                	addi	sp,sp,-32
    8020808c:	ec06                	sd	ra,24(sp)
    8020808e:	e822                	sd	s0,16(sp)
    80208090:	e426                	sd	s1,8(sp)
    80208092:	1000                	addi	s0,sp,32
    80208094:	84aa                	mv	s1,a0
  int hart = cpuid();
    80208096:	ffffa097          	auipc	ra,0xffffa
    8020809a:	b5a080e7          	jalr	-1190(ra) # 80201bf0 <cpuid>
  #ifndef QEMU
  *(uint32*)PLIC_MCLAIM(hart) = irq;
  #else
  *(uint32*)PLIC_SCLAIM(hart) = irq;
    8020809e:	00d5151b          	slliw	a0,a0,0xd
    802080a2:	03f0c7b7          	lui	a5,0x3f0c
    802080a6:	20178793          	addi	a5,a5,513 # 3f0c201 <_entry-0x7c2f3dff>
    802080aa:	07b2                	slli	a5,a5,0xc
    802080ac:	97aa                	add	a5,a5,a0
    802080ae:	c3c4                	sw	s1,4(a5)
  #endif
}
    802080b0:	60e2                	ld	ra,24(sp)
    802080b2:	6442                	ld	s0,16(sp)
    802080b4:	64a2                	ld	s1,8(sp)
    802080b6:	6105                	addi	sp,sp,32
    802080b8:	8082                	ret

00000000802080ba <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    802080ba:	715d                	addi	sp,sp,-80
    802080bc:	e486                	sd	ra,72(sp)
    802080be:	e0a2                	sd	s0,64(sp)
    802080c0:	fc26                	sd	s1,56(sp)
    802080c2:	f84a                	sd	s2,48(sp)
    802080c4:	f44e                	sd	s3,40(sp)
    802080c6:	f052                	sd	s4,32(sp)
    802080c8:	0880                	addi	s0,sp,80
    802080ca:	8a2a                	mv	s4,a0
    802080cc:	84ae                	mv	s1,a1
    802080ce:	89b2                	mv	s3,a2
  int i;

  acquire(&cons.lock);
    802080d0:	0002a517          	auipc	a0,0x2a
    802080d4:	15050513          	addi	a0,a0,336 # 80232220 <cons>
    802080d8:	ffff8097          	auipc	ra,0xffff8
    802080dc:	616080e7          	jalr	1558(ra) # 802006ee <acquire>
  for(i = 0; i < n; i++){
    802080e0:	05305263          	blez	s3,80208124 <consolewrite+0x6a>
    802080e4:	ec56                	sd	s5,24(sp)
    802080e6:	e85a                	sd	s6,16(sp)
    802080e8:	4901                	li	s2,0
    char c;
    if(either_copyin(&c, user_src, src+i, 1) == -1)
    802080ea:	fbf40b13          	addi	s6,s0,-65
    802080ee:	5afd                	li	s5,-1
    802080f0:	4685                	li	a3,1
    802080f2:	8626                	mv	a2,s1
    802080f4:	85d2                	mv	a1,s4
    802080f6:	855a                	mv	a0,s6
    802080f8:	ffffa097          	auipc	ra,0xffffa
    802080fc:	6be080e7          	jalr	1726(ra) # 802027b6 <either_copyin>
    80208100:	03550463          	beq	a0,s5,80208128 <consolewrite+0x6e>
	SBI_CALL_1(SBI_CONSOLE_PUTCHAR, ch);
    80208104:	fbf44503          	lbu	a0,-65(s0)
    80208108:	4581                	li	a1,0
    8020810a:	4601                	li	a2,0
    8020810c:	4681                	li	a3,0
    8020810e:	4885                	li	a7,1
    80208110:	00000073          	ecall
  for(i = 0; i < n; i++){
    80208114:	2905                	addiw	s2,s2,1
    80208116:	0485                	addi	s1,s1,1
    80208118:	fd299ce3          	bne	s3,s2,802080f0 <consolewrite+0x36>
    8020811c:	894e                	mv	s2,s3
    8020811e:	6ae2                	ld	s5,24(sp)
    80208120:	6b42                	ld	s6,16(sp)
    80208122:	a029                	j	8020812c <consolewrite+0x72>
    80208124:	4901                	li	s2,0
    80208126:	a019                	j	8020812c <consolewrite+0x72>
    80208128:	6ae2                	ld	s5,24(sp)
    8020812a:	6b42                	ld	s6,16(sp)
      break;
    sbi_console_putchar(c);
  }
  release(&cons.lock);
    8020812c:	0002a517          	auipc	a0,0x2a
    80208130:	0f450513          	addi	a0,a0,244 # 80232220 <cons>
    80208134:	ffff8097          	auipc	ra,0xffff8
    80208138:	60e080e7          	jalr	1550(ra) # 80200742 <release>

  return i;
}
    8020813c:	854a                	mv	a0,s2
    8020813e:	60a6                	ld	ra,72(sp)
    80208140:	6406                	ld	s0,64(sp)
    80208142:	74e2                	ld	s1,56(sp)
    80208144:	7942                	ld	s2,48(sp)
    80208146:	79a2                	ld	s3,40(sp)
    80208148:	7a02                	ld	s4,32(sp)
    8020814a:	6161                	addi	sp,sp,80
    8020814c:	8082                	ret

000000008020814e <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    8020814e:	711d                	addi	sp,sp,-96
    80208150:	ec86                	sd	ra,88(sp)
    80208152:	e8a2                	sd	s0,80(sp)
    80208154:	e4a6                	sd	s1,72(sp)
    80208156:	e0ca                	sd	s2,64(sp)
    80208158:	fc4e                	sd	s3,56(sp)
    8020815a:	f852                	sd	s4,48(sp)
    8020815c:	f456                	sd	s5,40(sp)
    8020815e:	f05a                	sd	s6,32(sp)
    80208160:	1080                	addi	s0,sp,96
    80208162:	8aaa                	mv	s5,a0
    80208164:	8a2e                	mv	s4,a1
    80208166:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80208168:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    8020816c:	0002a517          	auipc	a0,0x2a
    80208170:	0b450513          	addi	a0,a0,180 # 80232220 <cons>
    80208174:	ffff8097          	auipc	ra,0xffff8
    80208178:	57a080e7          	jalr	1402(ra) # 802006ee <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    8020817c:	0002a497          	auipc	s1,0x2a
    80208180:	0a448493          	addi	s1,s1,164 # 80232220 <cons>
      if(myproc()->killed){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    80208184:	0002a917          	auipc	s2,0x2a
    80208188:	13490913          	addi	s2,s2,308 # 802322b8 <cons+0x98>
  while(n > 0){
    8020818c:	0d305463          	blez	s3,80208254 <consoleread+0x106>
    while(cons.r == cons.w){
    80208190:	0984a783          	lw	a5,152(s1)
    80208194:	09c4a703          	lw	a4,156(s1)
    80208198:	0af71963          	bne	a4,a5,8020824a <consoleread+0xfc>
      if(myproc()->killed){
    8020819c:	ffffa097          	auipc	ra,0xffffa
    802081a0:	a80080e7          	jalr	-1408(ra) # 80201c1c <myproc>
    802081a4:	591c                	lw	a5,48(a0)
    802081a6:	e7ad                	bnez	a5,80208210 <consoleread+0xc2>
      sleep(&cons.r, &cons.lock);
    802081a8:	85a6                	mv	a1,s1
    802081aa:	854a                	mv	a0,s2
    802081ac:	ffffa097          	auipc	ra,0xffffa
    802081b0:	37e080e7          	jalr	894(ra) # 8020252a <sleep>
    while(cons.r == cons.w){
    802081b4:	0984a783          	lw	a5,152(s1)
    802081b8:	09c4a703          	lw	a4,156(s1)
    802081bc:	fef700e3          	beq	a4,a5,8020819c <consoleread+0x4e>
    802081c0:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF];
    802081c2:	0002a717          	auipc	a4,0x2a
    802081c6:	05e70713          	addi	a4,a4,94 # 80232220 <cons>
    802081ca:	0017869b          	addiw	a3,a5,1
    802081ce:	08d72c23          	sw	a3,152(a4)
    802081d2:	07f7f693          	andi	a3,a5,127
    802081d6:	9736                	add	a4,a4,a3
    802081d8:	01874703          	lbu	a4,24(a4)
    802081dc:	00070b9b          	sext.w	s7,a4

    if(c == C('D')){  // end-of-file
    802081e0:	4691                	li	a3,4
    802081e2:	04db8a63          	beq	s7,a3,80208236 <consoleread+0xe8>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    802081e6:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    802081ea:	4685                	li	a3,1
    802081ec:	faf40613          	addi	a2,s0,-81
    802081f0:	85d2                	mv	a1,s4
    802081f2:	8556                	mv	a0,s5
    802081f4:	ffffa097          	auipc	ra,0xffffa
    802081f8:	58c080e7          	jalr	1420(ra) # 80202780 <either_copyout>
    802081fc:	57fd                	li	a5,-1
    802081fe:	04f50a63          	beq	a0,a5,80208252 <consoleread+0x104>
      break;

    dst++;
    80208202:	0a05                	addi	s4,s4,1
    --n;
    80208204:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80208206:	47a9                	li	a5,10
    80208208:	06fb8163          	beq	s7,a5,8020826a <consoleread+0x11c>
    8020820c:	6be2                	ld	s7,24(sp)
    8020820e:	bfbd                	j	8020818c <consoleread+0x3e>
        release(&cons.lock);
    80208210:	0002a517          	auipc	a0,0x2a
    80208214:	01050513          	addi	a0,a0,16 # 80232220 <cons>
    80208218:	ffff8097          	auipc	ra,0xffff8
    8020821c:	52a080e7          	jalr	1322(ra) # 80200742 <release>
        return -1;
    80208220:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80208222:	60e6                	ld	ra,88(sp)
    80208224:	6446                	ld	s0,80(sp)
    80208226:	64a6                	ld	s1,72(sp)
    80208228:	6906                	ld	s2,64(sp)
    8020822a:	79e2                	ld	s3,56(sp)
    8020822c:	7a42                	ld	s4,48(sp)
    8020822e:	7aa2                	ld	s5,40(sp)
    80208230:	7b02                	ld	s6,32(sp)
    80208232:	6125                	addi	sp,sp,96
    80208234:	8082                	ret
      if(n < target){
    80208236:	0009871b          	sext.w	a4,s3
    8020823a:	01677a63          	bgeu	a4,s6,8020824e <consoleread+0x100>
        cons.r--;
    8020823e:	0002a717          	auipc	a4,0x2a
    80208242:	06f72d23          	sw	a5,122(a4) # 802322b8 <cons+0x98>
    80208246:	6be2                	ld	s7,24(sp)
    80208248:	a031                	j	80208254 <consoleread+0x106>
    8020824a:	ec5e                	sd	s7,24(sp)
    8020824c:	bf9d                	j	802081c2 <consoleread+0x74>
    8020824e:	6be2                	ld	s7,24(sp)
    80208250:	a011                	j	80208254 <consoleread+0x106>
    80208252:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    80208254:	0002a517          	auipc	a0,0x2a
    80208258:	fcc50513          	addi	a0,a0,-52 # 80232220 <cons>
    8020825c:	ffff8097          	auipc	ra,0xffff8
    80208260:	4e6080e7          	jalr	1254(ra) # 80200742 <release>
  return target - n;
    80208264:	413b053b          	subw	a0,s6,s3
    80208268:	bf6d                	j	80208222 <consoleread+0xd4>
    8020826a:	6be2                	ld	s7,24(sp)
    8020826c:	b7e5                	j	80208254 <consoleread+0x106>

000000008020826e <consputc>:
void consputc(int c) {
    8020826e:	1141                	addi	sp,sp,-16
    80208270:	e422                	sd	s0,8(sp)
    80208272:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    80208274:	10000793          	li	a5,256
    80208278:	00f50b63          	beq	a0,a5,8020828e <consputc+0x20>
    8020827c:	4581                	li	a1,0
    8020827e:	4601                	li	a2,0
    80208280:	4681                	li	a3,0
    80208282:	4885                	li	a7,1
    80208284:	00000073          	ecall
}
    80208288:	6422                	ld	s0,8(sp)
    8020828a:	0141                	addi	sp,sp,16
    8020828c:	8082                	ret
    8020828e:	4521                	li	a0,8
    80208290:	4581                	li	a1,0
    80208292:	4601                	li	a2,0
    80208294:	4681                	li	a3,0
    80208296:	4885                	li	a7,1
    80208298:	00000073          	ecall
    8020829c:	02000513          	li	a0,32
    802082a0:	00000073          	ecall
    802082a4:	4521                	li	a0,8
    802082a6:	00000073          	ecall
}
    802082aa:	bff9                	j	80208288 <consputc+0x1a>

00000000802082ac <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    802082ac:	1101                	addi	sp,sp,-32
    802082ae:	ec06                	sd	ra,24(sp)
    802082b0:	e822                	sd	s0,16(sp)
    802082b2:	e426                	sd	s1,8(sp)
    802082b4:	1000                	addi	s0,sp,32
    802082b6:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    802082b8:	0002a517          	auipc	a0,0x2a
    802082bc:	f6850513          	addi	a0,a0,-152 # 80232220 <cons>
    802082c0:	ffff8097          	auipc	ra,0xffff8
    802082c4:	42e080e7          	jalr	1070(ra) # 802006ee <acquire>

  switch(c){
    802082c8:	47d5                	li	a5,21
    802082ca:	0af48563          	beq	s1,a5,80208374 <consoleintr+0xc8>
    802082ce:	0297c963          	blt	a5,s1,80208300 <consoleintr+0x54>
    802082d2:	47a1                	li	a5,8
    802082d4:	0ef48c63          	beq	s1,a5,802083cc <consoleintr+0x120>
    802082d8:	47c1                	li	a5,16
    802082da:	10f49f63          	bne	s1,a5,802083f8 <consoleintr+0x14c>
  case C('P'):  // Print process list.
    procdump();
    802082de:	ffffa097          	auipc	ra,0xffffa
    802082e2:	50c080e7          	jalr	1292(ra) # 802027ea <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    802082e6:	0002a517          	auipc	a0,0x2a
    802082ea:	f3a50513          	addi	a0,a0,-198 # 80232220 <cons>
    802082ee:	ffff8097          	auipc	ra,0xffff8
    802082f2:	454080e7          	jalr	1108(ra) # 80200742 <release>
}
    802082f6:	60e2                	ld	ra,24(sp)
    802082f8:	6442                	ld	s0,16(sp)
    802082fa:	64a2                	ld	s1,8(sp)
    802082fc:	6105                	addi	sp,sp,32
    802082fe:	8082                	ret
  switch(c){
    80208300:	07f00793          	li	a5,127
    80208304:	0cf48463          	beq	s1,a5,802083cc <consoleintr+0x120>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    80208308:	0002a717          	auipc	a4,0x2a
    8020830c:	f1870713          	addi	a4,a4,-232 # 80232220 <cons>
    80208310:	0a072783          	lw	a5,160(a4)
    80208314:	09872703          	lw	a4,152(a4)
    80208318:	9f99                	subw	a5,a5,a4
    8020831a:	07f00713          	li	a4,127
    8020831e:	fcf764e3          	bltu	a4,a5,802082e6 <consoleintr+0x3a>
      c = (c == '\r') ? '\n' : c;
    80208322:	47b5                	li	a5,13
    80208324:	0cf48d63          	beq	s1,a5,802083fe <consoleintr+0x152>
      consputc(c);
    80208328:	8526                	mv	a0,s1
    8020832a:	00000097          	auipc	ra,0x0
    8020832e:	f44080e7          	jalr	-188(ra) # 8020826e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208332:	0002a797          	auipc	a5,0x2a
    80208336:	eee78793          	addi	a5,a5,-274 # 80232220 <cons>
    8020833a:	0a07a703          	lw	a4,160(a5)
    8020833e:	0017069b          	addiw	a3,a4,1
    80208342:	0006861b          	sext.w	a2,a3
    80208346:	0ad7a023          	sw	a3,160(a5)
    8020834a:	07f77713          	andi	a4,a4,127
    8020834e:	97ba                	add	a5,a5,a4
    80208350:	00978c23          	sb	s1,24(a5)
      if(c == '\n' || c == C('D') || cons.e == cons.r+INPUT_BUF){
    80208354:	47a9                	li	a5,10
    80208356:	0cf48b63          	beq	s1,a5,8020842c <consoleintr+0x180>
    8020835a:	4791                	li	a5,4
    8020835c:	0cf48863          	beq	s1,a5,8020842c <consoleintr+0x180>
    80208360:	0002a797          	auipc	a5,0x2a
    80208364:	f587a783          	lw	a5,-168(a5) # 802322b8 <cons+0x98>
    80208368:	0807879b          	addiw	a5,a5,128
    8020836c:	f6f61de3          	bne	a2,a5,802082e6 <consoleintr+0x3a>
    80208370:	863e                	mv	a2,a5
    80208372:	a86d                	j	8020842c <consoleintr+0x180>
    80208374:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80208376:	0002a717          	auipc	a4,0x2a
    8020837a:	eaa70713          	addi	a4,a4,-342 # 80232220 <cons>
    8020837e:	0a072783          	lw	a5,160(a4)
    80208382:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208386:	0002a497          	auipc	s1,0x2a
    8020838a:	e9a48493          	addi	s1,s1,-358 # 80232220 <cons>
    while(cons.e != cons.w &&
    8020838e:	4929                	li	s2,10
    80208390:	02f70a63          	beq	a4,a5,802083c4 <consoleintr+0x118>
          cons.buf[(cons.e-1) % INPUT_BUF] != '\n'){
    80208394:	37fd                	addiw	a5,a5,-1
    80208396:	07f7f713          	andi	a4,a5,127
    8020839a:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    8020839c:	01874703          	lbu	a4,24(a4)
    802083a0:	03270463          	beq	a4,s2,802083c8 <consoleintr+0x11c>
      cons.e--;
    802083a4:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    802083a8:	10000513          	li	a0,256
    802083ac:	00000097          	auipc	ra,0x0
    802083b0:	ec2080e7          	jalr	-318(ra) # 8020826e <consputc>
    while(cons.e != cons.w &&
    802083b4:	0a04a783          	lw	a5,160(s1)
    802083b8:	09c4a703          	lw	a4,156(s1)
    802083bc:	fcf71ce3          	bne	a4,a5,80208394 <consoleintr+0xe8>
    802083c0:	6902                	ld	s2,0(sp)
    802083c2:	b715                	j	802082e6 <consoleintr+0x3a>
    802083c4:	6902                	ld	s2,0(sp)
    802083c6:	b705                	j	802082e6 <consoleintr+0x3a>
    802083c8:	6902                	ld	s2,0(sp)
    802083ca:	bf31                	j	802082e6 <consoleintr+0x3a>
    if(cons.e != cons.w){
    802083cc:	0002a717          	auipc	a4,0x2a
    802083d0:	e5470713          	addi	a4,a4,-428 # 80232220 <cons>
    802083d4:	0a072783          	lw	a5,160(a4)
    802083d8:	09c72703          	lw	a4,156(a4)
    802083dc:	f0f705e3          	beq	a4,a5,802082e6 <consoleintr+0x3a>
      cons.e--;
    802083e0:	37fd                	addiw	a5,a5,-1
    802083e2:	0002a717          	auipc	a4,0x2a
    802083e6:	ecf72f23          	sw	a5,-290(a4) # 802322c0 <cons+0xa0>
      consputc(BACKSPACE);
    802083ea:	10000513          	li	a0,256
    802083ee:	00000097          	auipc	ra,0x0
    802083f2:	e80080e7          	jalr	-384(ra) # 8020826e <consputc>
    802083f6:	bdc5                	j	802082e6 <consoleintr+0x3a>
    if(c != 0 && cons.e-cons.r < INPUT_BUF){
    802083f8:	ee0487e3          	beqz	s1,802082e6 <consoleintr+0x3a>
    802083fc:	b731                	j	80208308 <consoleintr+0x5c>
      consputc(c);
    802083fe:	4529                	li	a0,10
    80208400:	00000097          	auipc	ra,0x0
    80208404:	e6e080e7          	jalr	-402(ra) # 8020826e <consputc>
      cons.buf[cons.e++ % INPUT_BUF] = c;
    80208408:	0002a797          	auipc	a5,0x2a
    8020840c:	e1878793          	addi	a5,a5,-488 # 80232220 <cons>
    80208410:	0a07a703          	lw	a4,160(a5)
    80208414:	0017069b          	addiw	a3,a4,1
    80208418:	0006861b          	sext.w	a2,a3
    8020841c:	0ad7a023          	sw	a3,160(a5)
    80208420:	07f77713          	andi	a4,a4,127
    80208424:	97ba                	add	a5,a5,a4
    80208426:	4729                	li	a4,10
    80208428:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    8020842c:	0002a797          	auipc	a5,0x2a
    80208430:	e8c7a823          	sw	a2,-368(a5) # 802322bc <cons+0x9c>
        wakeup(&cons.r);
    80208434:	0002a517          	auipc	a0,0x2a
    80208438:	e8450513          	addi	a0,a0,-380 # 802322b8 <cons+0x98>
    8020843c:	ffffa097          	auipc	ra,0xffffa
    80208440:	26a080e7          	jalr	618(ra) # 802026a6 <wakeup>
    80208444:	b54d                	j	802082e6 <consoleintr+0x3a>

0000000080208446 <consoleinit>:

void
consoleinit(void)
{
    80208446:	1101                	addi	sp,sp,-32
    80208448:	ec06                	sd	ra,24(sp)
    8020844a:	e822                	sd	s0,16(sp)
    8020844c:	e426                	sd	s1,8(sp)
    8020844e:	1000                	addi	s0,sp,32
  initlock(&cons.lock, "cons");
    80208450:	0002a497          	auipc	s1,0x2a
    80208454:	dd048493          	addi	s1,s1,-560 # 80232220 <cons>
    80208458:	00003597          	auipc	a1,0x3
    8020845c:	96858593          	addi	a1,a1,-1688 # 8020adc0 <etext+0xdc0>
    80208460:	8526                	mv	a0,s1
    80208462:	ffff8097          	auipc	ra,0xffff8
    80208466:	248080e7          	jalr	584(ra) # 802006aa <initlock>

  cons.e = cons.w = cons.r = 0;
    8020846a:	0804ac23          	sw	zero,152(s1)
    8020846e:	0804ae23          	sw	zero,156(s1)
    80208472:	0a04a023          	sw	zero,160(s1)
  
  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80208476:	0000a797          	auipc	a5,0xa
    8020847a:	b327b783          	ld	a5,-1230(a5) # 80211fa8 <_GLOBAL_OFFSET_TABLE_+0x58>
    8020847e:	00000717          	auipc	a4,0x0
    80208482:	cd070713          	addi	a4,a4,-816 # 8020814e <consoleread>
    80208486:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80208488:	00000717          	auipc	a4,0x0
    8020848c:	c3270713          	addi	a4,a4,-974 # 802080ba <consolewrite>
    80208490:	ef98                	sd	a4,24(a5)
}
    80208492:	60e2                	ld	ra,24(sp)
    80208494:	6442                	ld	s0,16(sp)
    80208496:	64a2                	ld	s1,8(sp)
    80208498:	6105                	addi	sp,sp,32
    8020849a:	8082                	ret

000000008020849c <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    8020849c:	1141                	addi	sp,sp,-16
    8020849e:	e406                	sd	ra,8(sp)
    802084a0:	e022                	sd	s0,0(sp)
    802084a2:	0800                	addi	s0,sp,16
  if(i >= NUM)
    802084a4:	479d                	li	a5,7
    802084a6:	04a7cb63          	blt	a5,a0,802084fc <free_desc+0x60>
    panic("virtio_disk_intr 1");
  if(disk.free[i])
    802084aa:	0002b717          	auipc	a4,0x2b
    802084ae:	b5670713          	addi	a4,a4,-1194 # 80233000 <disk>
    802084b2:	972a                	add	a4,a4,a0
    802084b4:	6789                	lui	a5,0x2
    802084b6:	97ba                	add	a5,a5,a4
    802084b8:	0187c783          	lbu	a5,24(a5) # 2018 <_entry-0x801fdfe8>
    802084bc:	eba1                	bnez	a5,8020850c <free_desc+0x70>
    panic("virtio_disk_intr 2");
  disk.desc[i].addr = 0;
    802084be:	00451713          	slli	a4,a0,0x4
    802084c2:	0002d797          	auipc	a5,0x2d
    802084c6:	b3e7b783          	ld	a5,-1218(a5) # 80235000 <disk+0x2000>
    802084ca:	97ba                	add	a5,a5,a4
    802084cc:	0007b023          	sd	zero,0(a5)
  disk.free[i] = 1;
    802084d0:	0002b717          	auipc	a4,0x2b
    802084d4:	b3070713          	addi	a4,a4,-1232 # 80233000 <disk>
    802084d8:	972a                	add	a4,a4,a0
    802084da:	6789                	lui	a5,0x2
    802084dc:	97ba                	add	a5,a5,a4
    802084de:	4705                	li	a4,1
    802084e0:	00e78c23          	sb	a4,24(a5) # 2018 <_entry-0x801fdfe8>
  wakeup(&disk.free[0]);
    802084e4:	0002d517          	auipc	a0,0x2d
    802084e8:	b3450513          	addi	a0,a0,-1228 # 80235018 <disk+0x2018>
    802084ec:	ffffa097          	auipc	ra,0xffffa
    802084f0:	1ba080e7          	jalr	442(ra) # 802026a6 <wakeup>
}
    802084f4:	60a2                	ld	ra,8(sp)
    802084f6:	6402                	ld	s0,0(sp)
    802084f8:	0141                	addi	sp,sp,16
    802084fa:	8082                	ret
    panic("virtio_disk_intr 1");
    802084fc:	00003517          	auipc	a0,0x3
    80208500:	8cc50513          	addi	a0,a0,-1844 # 8020adc8 <etext+0xdc8>
    80208504:	ffff8097          	auipc	ra,0xffff8
    80208508:	c40080e7          	jalr	-960(ra) # 80200144 <panic>
    panic("virtio_disk_intr 2");
    8020850c:	00003517          	auipc	a0,0x3
    80208510:	8d450513          	addi	a0,a0,-1836 # 8020ade0 <etext+0xde0>
    80208514:	ffff8097          	auipc	ra,0xffff8
    80208518:	c30080e7          	jalr	-976(ra) # 80200144 <panic>

000000008020851c <virtio_disk_init>:
{
    8020851c:	1141                	addi	sp,sp,-16
    8020851e:	e406                	sd	ra,8(sp)
    80208520:	e022                	sd	s0,0(sp)
    80208522:	0800                	addi	s0,sp,16
  initlock(&disk.vdisk_lock, "virtio_disk");
    80208524:	00003597          	auipc	a1,0x3
    80208528:	8d458593          	addi	a1,a1,-1836 # 8020adf8 <etext+0xdf8>
    8020852c:	0002d517          	auipc	a0,0x2d
    80208530:	b7c50513          	addi	a0,a0,-1156 # 802350a8 <disk+0x20a8>
    80208534:	ffff8097          	auipc	ra,0xffff8
    80208538:	176080e7          	jalr	374(ra) # 802006aa <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    8020853c:	03f107b7          	lui	a5,0x3f10
    80208540:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208542:	07b2                	slli	a5,a5,0xc
    80208544:	4398                	lw	a4,0(a5)
    80208546:	2701                	sext.w	a4,a4
    80208548:	747277b7          	lui	a5,0x74727
    8020854c:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xbad968a>
    80208550:	12f71563          	bne	a4,a5,8020867a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208554:	03f107b7          	lui	a5,0x3f10
    80208558:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020855a:	07b2                	slli	a5,a5,0xc
    8020855c:	0791                	addi	a5,a5,4
    8020855e:	439c                	lw	a5,0(a5)
    80208560:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80208562:	4705                	li	a4,1
    80208564:	10e79b63          	bne	a5,a4,8020867a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208568:	03f107b7          	lui	a5,0x3f10
    8020856c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020856e:	07b2                	slli	a5,a5,0xc
    80208570:	07a1                	addi	a5,a5,8
    80208572:	439c                	lw	a5,0(a5)
    80208574:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 1 ||
    80208576:	4709                	li	a4,2
    80208578:	10e79163          	bne	a5,a4,8020867a <virtio_disk_init+0x15e>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    8020857c:	03f107b7          	lui	a5,0x3f10
    80208580:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208582:	07b2                	slli	a5,a5,0xc
    80208584:	47d8                	lw	a4,12(a5)
    80208586:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80208588:	554d47b7          	lui	a5,0x554d4
    8020858c:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ad2baaf>
    80208590:	0ef71563          	bne	a4,a5,8020867a <virtio_disk_init+0x15e>
  *R(VIRTIO_MMIO_STATUS) = status;
    80208594:	03f107b7          	lui	a5,0x3f10
    80208598:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020859a:	07b2                	slli	a5,a5,0xc
    8020859c:	4705                	li	a4,1
    8020859e:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802085a0:	470d                	li	a4,3
    802085a2:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    802085a4:	03f10737          	lui	a4,0x3f10
    802085a8:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802085aa:	0732                	slli	a4,a4,0xc
    802085ac:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    802085ae:	c7ffe737          	lui	a4,0xc7ffe
    802085b2:	75f70713          	addi	a4,a4,1887 # ffffffffc7ffe75f <ebss_clear+0xffffffff47dc875f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    802085b6:	8ef9                	and	a3,a3,a4
    802085b8:	03f10737          	lui	a4,0x3f10
    802085bc:	0705                	addi	a4,a4,1 # 3f10001 <_entry-0x7c2effff>
    802085be:	0732                	slli	a4,a4,0xc
    802085c0:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    802085c2:	472d                	li	a4,11
    802085c4:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    802085c6:	473d                	li	a4,15
    802085c8:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_GUEST_PAGE_SIZE) = PGSIZE;
    802085ca:	03f107b7          	lui	a5,0x3f10
    802085ce:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802085d0:	07b2                	slli	a5,a5,0xc
    802085d2:	6705                	lui	a4,0x1
    802085d4:	d798                	sw	a4,40(a5)
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    802085d6:	03f107b7          	lui	a5,0x3f10
    802085da:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802085dc:	07b2                	slli	a5,a5,0xc
    802085de:	0207a823          	sw	zero,48(a5)
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    802085e2:	03f107b7          	lui	a5,0x3f10
    802085e6:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802085e8:	07b2                	slli	a5,a5,0xc
    802085ea:	03478793          	addi	a5,a5,52
    802085ee:	439c                	lw	a5,0(a5)
    802085f0:	2781                	sext.w	a5,a5
  if(max == 0)
    802085f2:	cfc1                	beqz	a5,8020868a <virtio_disk_init+0x16e>
  if(max < NUM)
    802085f4:	471d                	li	a4,7
    802085f6:	0af77263          	bgeu	a4,a5,8020869a <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    802085fa:	03f107b7          	lui	a5,0x3f10
    802085fe:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    80208600:	07b2                	slli	a5,a5,0xc
    80208602:	4721                	li	a4,8
    80208604:	df98                	sw	a4,56(a5)
  memset(disk.pages, 0, sizeof(disk.pages));
    80208606:	6609                	lui	a2,0x2
    80208608:	4581                	li	a1,0
    8020860a:	0002b517          	auipc	a0,0x2b
    8020860e:	9f650513          	addi	a0,a0,-1546 # 80233000 <disk>
    80208612:	ffff8097          	auipc	ra,0xffff8
    80208616:	178080e7          	jalr	376(ra) # 8020078a <memset>
  *R(VIRTIO_MMIO_QUEUE_PFN) = ((uint64)disk.pages) >> PGSHIFT;
    8020861a:	0002b697          	auipc	a3,0x2b
    8020861e:	9e668693          	addi	a3,a3,-1562 # 80233000 <disk>
    80208622:	00c6d713          	srli	a4,a3,0xc
    80208626:	2701                	sext.w	a4,a4
    80208628:	03f107b7          	lui	a5,0x3f10
    8020862c:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020862e:	07b2                	slli	a5,a5,0xc
    80208630:	c3b8                	sw	a4,64(a5)
  disk.desc = (struct VRingDesc *) disk.pages;
    80208632:	0002d797          	auipc	a5,0x2d
    80208636:	9ce78793          	addi	a5,a5,-1586 # 80235000 <disk+0x2000>
    8020863a:	e394                	sd	a3,0(a5)
  disk.avail = (uint16*)(((char*)disk.desc) + NUM*sizeof(struct VRingDesc));
    8020863c:	0002b717          	auipc	a4,0x2b
    80208640:	a4470713          	addi	a4,a4,-1468 # 80233080 <disk+0x80>
    80208644:	e798                	sd	a4,8(a5)
  disk.used = (struct UsedArea *) (disk.pages + PGSIZE);
    80208646:	0002c717          	auipc	a4,0x2c
    8020864a:	9ba70713          	addi	a4,a4,-1606 # 80234000 <disk+0x1000>
    8020864e:	eb98                	sd	a4,16(a5)
    disk.free[i] = 1;
    80208650:	4705                	li	a4,1
    80208652:	00e78c23          	sb	a4,24(a5)
    80208656:	00e78ca3          	sb	a4,25(a5)
    8020865a:	00e78d23          	sb	a4,26(a5)
    8020865e:	00e78da3          	sb	a4,27(a5)
    80208662:	00e78e23          	sb	a4,28(a5)
    80208666:	00e78ea3          	sb	a4,29(a5)
    8020866a:	00e78f23          	sb	a4,30(a5)
    8020866e:	00e78fa3          	sb	a4,31(a5)
}
    80208672:	60a2                	ld	ra,8(sp)
    80208674:	6402                	ld	s0,0(sp)
    80208676:	0141                	addi	sp,sp,16
    80208678:	8082                	ret
    panic("could not find virtio disk");
    8020867a:	00002517          	auipc	a0,0x2
    8020867e:	78e50513          	addi	a0,a0,1934 # 8020ae08 <etext+0xe08>
    80208682:	ffff8097          	auipc	ra,0xffff8
    80208686:	ac2080e7          	jalr	-1342(ra) # 80200144 <panic>
    panic("virtio disk has no queue 0");
    8020868a:	00002517          	auipc	a0,0x2
    8020868e:	79e50513          	addi	a0,a0,1950 # 8020ae28 <etext+0xe28>
    80208692:	ffff8097          	auipc	ra,0xffff8
    80208696:	ab2080e7          	jalr	-1358(ra) # 80200144 <panic>
    panic("virtio disk max queue too short");
    8020869a:	00002517          	auipc	a0,0x2
    8020869e:	7ae50513          	addi	a0,a0,1966 # 8020ae48 <etext+0xe48>
    802086a2:	ffff8097          	auipc	ra,0xffff8
    802086a6:	aa2080e7          	jalr	-1374(ra) # 80200144 <panic>

00000000802086aa <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    802086aa:	7119                	addi	sp,sp,-128
    802086ac:	fc86                	sd	ra,120(sp)
    802086ae:	f8a2                	sd	s0,112(sp)
    802086b0:	f4a6                	sd	s1,104(sp)
    802086b2:	f0ca                	sd	s2,96(sp)
    802086b4:	ecce                	sd	s3,88(sp)
    802086b6:	e8d2                	sd	s4,80(sp)
    802086b8:	e4d6                	sd	s5,72(sp)
    802086ba:	e0da                	sd	s6,64(sp)
    802086bc:	fc5e                	sd	s7,56(sp)
    802086be:	f862                	sd	s8,48(sp)
    802086c0:	f466                	sd	s9,40(sp)
    802086c2:	0100                	addi	s0,sp,128
    802086c4:	8a2a                	mv	s4,a0
    802086c6:	8c2e                	mv	s8,a1
  uint64 sector = b->sectorno;
    802086c8:	00c56c83          	lwu	s9,12(a0)

  acquire(&disk.vdisk_lock);
    802086cc:	0002d517          	auipc	a0,0x2d
    802086d0:	9dc50513          	addi	a0,a0,-1572 # 802350a8 <disk+0x20a8>
    802086d4:	ffff8097          	auipc	ra,0xffff8
    802086d8:	01a080e7          	jalr	26(ra) # 802006ee <acquire>
  for(int i = 0; i < 3; i++){
    802086dc:	4981                	li	s3,0
  for(int i = 0; i < NUM; i++){
    802086de:	44a1                	li	s1,8
      disk.free[i] = 0;
    802086e0:	0002bb97          	auipc	s7,0x2b
    802086e4:	920b8b93          	addi	s7,s7,-1760 # 80233000 <disk>
    802086e8:	6b09                	lui	s6,0x2
  for(int i = 0; i < 3; i++){
    802086ea:	4a8d                	li	s5,3
    802086ec:	a88d                	j	8020875e <virtio_disk_rw+0xb4>
      disk.free[i] = 0;
    802086ee:	00fb8733          	add	a4,s7,a5
    802086f2:	975a                	add	a4,a4,s6
    802086f4:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    802086f8:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    802086fa:	0207c563          	bltz	a5,80208724 <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    802086fe:	2905                	addiw	s2,s2,1
    80208700:	0611                	addi	a2,a2,4 # 2004 <_entry-0x801fdffc>
    80208702:	19590f63          	beq	s2,s5,802088a0 <virtio_disk_rw+0x1f6>
    idx[i] = alloc_desc();
    80208706:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    80208708:	0002d717          	auipc	a4,0x2d
    8020870c:	91070713          	addi	a4,a4,-1776 # 80235018 <disk+0x2018>
    80208710:	87ce                	mv	a5,s3
    if(disk.free[i]){
    80208712:	00074683          	lbu	a3,0(a4)
    80208716:	fee1                	bnez	a3,802086ee <virtio_disk_rw+0x44>
  for(int i = 0; i < NUM; i++){
    80208718:	2785                	addiw	a5,a5,1
    8020871a:	0705                	addi	a4,a4,1
    8020871c:	fe979be3          	bne	a5,s1,80208712 <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    80208720:	57fd                	li	a5,-1
    80208722:	c19c                	sw	a5,0(a1)
      for(int j = 0; j < i; j++)
    80208724:	03205163          	blez	s2,80208746 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    80208728:	f9042503          	lw	a0,-112(s0)
    8020872c:	00000097          	auipc	ra,0x0
    80208730:	d70080e7          	jalr	-656(ra) # 8020849c <free_desc>
      for(int j = 0; j < i; j++)
    80208734:	4785                	li	a5,1
    80208736:	0127d863          	bge	a5,s2,80208746 <virtio_disk_rw+0x9c>
        free_desc(idx[j]);
    8020873a:	f9442503          	lw	a0,-108(s0)
    8020873e:	00000097          	auipc	ra,0x0
    80208742:	d5e080e7          	jalr	-674(ra) # 8020849c <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80208746:	0002d597          	auipc	a1,0x2d
    8020874a:	96258593          	addi	a1,a1,-1694 # 802350a8 <disk+0x20a8>
    8020874e:	0002d517          	auipc	a0,0x2d
    80208752:	8ca50513          	addi	a0,a0,-1846 # 80235018 <disk+0x2018>
    80208756:	ffffa097          	auipc	ra,0xffffa
    8020875a:	dd4080e7          	jalr	-556(ra) # 8020252a <sleep>
  for(int i = 0; i < 3; i++){
    8020875e:	f9040613          	addi	a2,s0,-112
    80208762:	894e                	mv	s2,s3
    80208764:	b74d                	j	80208706 <virtio_disk_rw+0x5c>
  disk.desc[idx[0]].next = idx[1];

  disk.desc[idx[1]].addr = (uint64) b->data;
  disk.desc[idx[1]].len = BSIZE;
  if(write)
    disk.desc[idx[1]].flags = 0; // device reads b->data
    80208766:	0002d717          	auipc	a4,0x2d
    8020876a:	89a73703          	ld	a4,-1894(a4) # 80235000 <disk+0x2000>
    8020876e:	973e                	add	a4,a4,a5
    80208770:	00071623          	sh	zero,12(a4)
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80208774:	0002b517          	auipc	a0,0x2b
    80208778:	88c50513          	addi	a0,a0,-1908 # 80233000 <disk>
    8020877c:	0002d717          	auipc	a4,0x2d
    80208780:	88470713          	addi	a4,a4,-1916 # 80235000 <disk+0x2000>
    80208784:	6314                	ld	a3,0(a4)
    80208786:	96be                	add	a3,a3,a5
    80208788:	00c6d603          	lhu	a2,12(a3)
    8020878c:	00166613          	ori	a2,a2,1
    80208790:	00c69623          	sh	a2,12(a3)
  disk.desc[idx[1]].next = idx[2];
    80208794:	f9842683          	lw	a3,-104(s0)
    80208798:	6310                	ld	a2,0(a4)
    8020879a:	97b2                	add	a5,a5,a2
    8020879c:	00d79723          	sh	a3,14(a5)

  disk.info[idx[0]].status = 0;
    802087a0:	20048613          	addi	a2,s1,512
    802087a4:	0612                	slli	a2,a2,0x4
    802087a6:	962a                	add	a2,a2,a0
    802087a8:	02060823          	sb	zero,48(a2)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    802087ac:	00469793          	slli	a5,a3,0x4
    802087b0:	630c                	ld	a1,0(a4)
    802087b2:	95be                	add	a1,a1,a5
    802087b4:	6689                	lui	a3,0x2
    802087b6:	03068693          	addi	a3,a3,48 # 2030 <_entry-0x801fdfd0>
    802087ba:	96ce                	add	a3,a3,s3
    802087bc:	96aa                	add	a3,a3,a0
    802087be:	e194                	sd	a3,0(a1)
  disk.desc[idx[2]].len = 1;
    802087c0:	6314                	ld	a3,0(a4)
    802087c2:	96be                	add	a3,a3,a5
    802087c4:	4585                	li	a1,1
    802087c6:	c68c                	sw	a1,8(a3)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    802087c8:	6314                	ld	a3,0(a4)
    802087ca:	96be                	add	a3,a3,a5
    802087cc:	4509                	li	a0,2
    802087ce:	00a69623          	sh	a0,12(a3)
  disk.desc[idx[2]].next = 0;
    802087d2:	6314                	ld	a3,0(a4)
    802087d4:	97b6                	add	a5,a5,a3
    802087d6:	00079723          	sh	zero,14(a5)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    802087da:	00ba2223          	sw	a1,4(s4)
  disk.info[idx[0]].b = b;
    802087de:	03463423          	sd	s4,40(a2)

  // avail[0] is flags
  // avail[1] tells the device how far to look in avail[2...].
  // avail[2...] are desc[] indices the device should process.
  // we only tell device the first index in our chain of descriptors.
  disk.avail[2 + (disk.avail[1] % NUM)] = idx[0];
    802087e2:	6714                	ld	a3,8(a4)
    802087e4:	0026d783          	lhu	a5,2(a3)
    802087e8:	8b9d                	andi	a5,a5,7
    802087ea:	0789                	addi	a5,a5,2
    802087ec:	0786                	slli	a5,a5,0x1
    802087ee:	96be                	add	a3,a3,a5
    802087f0:	00969023          	sh	s1,0(a3)
  __sync_synchronize();
    802087f4:	0330000f          	fence	rw,rw
  disk.avail[1] = disk.avail[1] + 1;
    802087f8:	6718                	ld	a4,8(a4)
    802087fa:	00275783          	lhu	a5,2(a4)
    802087fe:	2785                	addiw	a5,a5,1
    80208800:	00f71123          	sh	a5,2(a4)

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80208804:	03f107b7          	lui	a5,0x3f10
    80208808:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    8020880a:	07b2                	slli	a5,a5,0xc
    8020880c:	0407a823          	sw	zero,80(a5)

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80208810:	004a2783          	lw	a5,4(s4)
    80208814:	02b79163          	bne	a5,a1,80208836 <virtio_disk_rw+0x18c>
    sleep(b, &disk.vdisk_lock);
    80208818:	0002d917          	auipc	s2,0x2d
    8020881c:	89090913          	addi	s2,s2,-1904 # 802350a8 <disk+0x20a8>
  while(b->disk == 1) {
    80208820:	4485                	li	s1,1
    sleep(b, &disk.vdisk_lock);
    80208822:	85ca                	mv	a1,s2
    80208824:	8552                	mv	a0,s4
    80208826:	ffffa097          	auipc	ra,0xffffa
    8020882a:	d04080e7          	jalr	-764(ra) # 8020252a <sleep>
  while(b->disk == 1) {
    8020882e:	004a2783          	lw	a5,4(s4)
    80208832:	fe9788e3          	beq	a5,s1,80208822 <virtio_disk_rw+0x178>
  }

  disk.info[idx[0]].b = 0;
    80208836:	f9042483          	lw	s1,-112(s0)
    8020883a:	20048713          	addi	a4,s1,512
    8020883e:	0712                	slli	a4,a4,0x4
    80208840:	0002a797          	auipc	a5,0x2a
    80208844:	7c078793          	addi	a5,a5,1984 # 80233000 <disk>
    80208848:	97ba                	add	a5,a5,a4
    8020884a:	0207b423          	sd	zero,40(a5)
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    8020884e:	0002c917          	auipc	s2,0x2c
    80208852:	7b290913          	addi	s2,s2,1970 # 80235000 <disk+0x2000>
    80208856:	a019                	j	8020885c <virtio_disk_rw+0x1b2>
      i = disk.desc[i].next;
    80208858:	00e7d483          	lhu	s1,14(a5)
    free_desc(i);
    8020885c:	8526                	mv	a0,s1
    8020885e:	00000097          	auipc	ra,0x0
    80208862:	c3e080e7          	jalr	-962(ra) # 8020849c <free_desc>
    if(disk.desc[i].flags & VRING_DESC_F_NEXT)
    80208866:	0492                	slli	s1,s1,0x4
    80208868:	00093783          	ld	a5,0(s2)
    8020886c:	97a6                	add	a5,a5,s1
    8020886e:	00c7d703          	lhu	a4,12(a5)
    80208872:	8b05                	andi	a4,a4,1
    80208874:	f375                	bnez	a4,80208858 <virtio_disk_rw+0x1ae>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80208876:	0002d517          	auipc	a0,0x2d
    8020887a:	83250513          	addi	a0,a0,-1998 # 802350a8 <disk+0x20a8>
    8020887e:	ffff8097          	auipc	ra,0xffff8
    80208882:	ec4080e7          	jalr	-316(ra) # 80200742 <release>
}
    80208886:	70e6                	ld	ra,120(sp)
    80208888:	7446                	ld	s0,112(sp)
    8020888a:	74a6                	ld	s1,104(sp)
    8020888c:	7906                	ld	s2,96(sp)
    8020888e:	69e6                	ld	s3,88(sp)
    80208890:	6a46                	ld	s4,80(sp)
    80208892:	6aa6                	ld	s5,72(sp)
    80208894:	6b06                	ld	s6,64(sp)
    80208896:	7be2                	ld	s7,56(sp)
    80208898:	7c42                	ld	s8,48(sp)
    8020889a:	7ca2                	ld	s9,40(sp)
    8020889c:	6109                	addi	sp,sp,128
    8020889e:	8082                	ret
  if(write)
    802088a0:	018037b3          	snez	a5,s8
    802088a4:	f8f42023          	sw	a5,-128(s0)
  buf0.reserved = 0;
    802088a8:	f8042223          	sw	zero,-124(s0)
  buf0.sector = sector;
    802088ac:	f9943423          	sd	s9,-120(s0)
  disk.desc[idx[0]].addr = (uint64) kwalkaddr(myproc()->kpagetable, (uint64) &buf0);
    802088b0:	ffff9097          	auipc	ra,0xffff9
    802088b4:	36c080e7          	jalr	876(ra) # 80201c1c <myproc>
    802088b8:	f9042483          	lw	s1,-112(s0)
    802088bc:	00449993          	slli	s3,s1,0x4
    802088c0:	0002c917          	auipc	s2,0x2c
    802088c4:	74090913          	addi	s2,s2,1856 # 80235000 <disk+0x2000>
    802088c8:	00093a83          	ld	s5,0(s2)
    802088cc:	9ace                	add	s5,s5,s3
    802088ce:	f8040593          	addi	a1,s0,-128
    802088d2:	6d28                	ld	a0,88(a0)
    802088d4:	ffff8097          	auipc	ra,0xffff8
    802088d8:	33c080e7          	jalr	828(ra) # 80200c10 <kwalkaddr>
    802088dc:	00aab023          	sd	a0,0(s5)
  disk.desc[idx[0]].len = sizeof(buf0);
    802088e0:	00093783          	ld	a5,0(s2)
    802088e4:	97ce                	add	a5,a5,s3
    802088e6:	4741                	li	a4,16
    802088e8:	c798                	sw	a4,8(a5)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    802088ea:	00093783          	ld	a5,0(s2)
    802088ee:	97ce                	add	a5,a5,s3
    802088f0:	4705                	li	a4,1
    802088f2:	00e79623          	sh	a4,12(a5)
  disk.desc[idx[0]].next = idx[1];
    802088f6:	f9442783          	lw	a5,-108(s0)
    802088fa:	00093703          	ld	a4,0(s2)
    802088fe:	974e                	add	a4,a4,s3
    80208900:	00f71723          	sh	a5,14(a4)
  disk.desc[idx[1]].addr = (uint64) b->data;
    80208904:	0792                	slli	a5,a5,0x4
    80208906:	00093703          	ld	a4,0(s2)
    8020890a:	973e                	add	a4,a4,a5
    8020890c:	058a0693          	addi	a3,s4,88
    80208910:	e314                	sd	a3,0(a4)
  disk.desc[idx[1]].len = BSIZE;
    80208912:	00093703          	ld	a4,0(s2)
    80208916:	973e                	add	a4,a4,a5
    80208918:	20000693          	li	a3,512
    8020891c:	c714                	sw	a3,8(a4)
  if(write)
    8020891e:	e40c14e3          	bnez	s8,80208766 <virtio_disk_rw+0xbc>
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
    80208922:	0002c717          	auipc	a4,0x2c
    80208926:	6de73703          	ld	a4,1758(a4) # 80235000 <disk+0x2000>
    8020892a:	973e                	add	a4,a4,a5
    8020892c:	4689                	li	a3,2
    8020892e:	00d71623          	sh	a3,12(a4)
    80208932:	b589                	j	80208774 <virtio_disk_rw+0xca>

0000000080208934 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80208934:	1101                	addi	sp,sp,-32
    80208936:	ec06                	sd	ra,24(sp)
    80208938:	e822                	sd	s0,16(sp)
    8020893a:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    8020893c:	0002c517          	auipc	a0,0x2c
    80208940:	76c50513          	addi	a0,a0,1900 # 802350a8 <disk+0x20a8>
    80208944:	ffff8097          	auipc	ra,0xffff8
    80208948:	daa080e7          	jalr	-598(ra) # 802006ee <acquire>

  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    8020894c:	0002c717          	auipc	a4,0x2c
    80208950:	6b470713          	addi	a4,a4,1716 # 80235000 <disk+0x2000>
    80208954:	02075783          	lhu	a5,32(a4)
    80208958:	6b18                	ld	a4,16(a4)
    8020895a:	00275683          	lhu	a3,2(a4)
    8020895e:	8ebd                	xor	a3,a3,a5
    80208960:	8a9d                	andi	a3,a3,7
    80208962:	ceb9                	beqz	a3,802089c0 <virtio_disk_intr+0x8c>
    80208964:	e426                	sd	s1,8(sp)
    80208966:	e04a                	sd	s2,0(sp)
    int id = disk.used->elems[disk.used_idx].id;

    if(disk.info[id].status != 0)
    80208968:	0002a917          	auipc	s2,0x2a
    8020896c:	69890913          	addi	s2,s2,1688 # 80233000 <disk>
      panic("virtio_disk_intr status");
    
    disk.info[id].b->disk = 0;   // disk is done with buf
    wakeup(disk.info[id].b);

    disk.used_idx = (disk.used_idx + 1) % NUM;
    80208970:	0002c497          	auipc	s1,0x2c
    80208974:	69048493          	addi	s1,s1,1680 # 80235000 <disk+0x2000>
    int id = disk.used->elems[disk.used_idx].id;
    80208978:	078e                	slli	a5,a5,0x3
    8020897a:	973e                	add	a4,a4,a5
    8020897c:	435c                	lw	a5,4(a4)
    if(disk.info[id].status != 0)
    8020897e:	20078713          	addi	a4,a5,512
    80208982:	0712                	slli	a4,a4,0x4
    80208984:	974a                	add	a4,a4,s2
    80208986:	03074703          	lbu	a4,48(a4)
    8020898a:	e335                	bnez	a4,802089ee <virtio_disk_intr+0xba>
    disk.info[id].b->disk = 0;   // disk is done with buf
    8020898c:	20078793          	addi	a5,a5,512
    80208990:	0792                	slli	a5,a5,0x4
    80208992:	97ca                	add	a5,a5,s2
    80208994:	7798                	ld	a4,40(a5)
    80208996:	00072223          	sw	zero,4(a4)
    wakeup(disk.info[id].b);
    8020899a:	7788                	ld	a0,40(a5)
    8020899c:	ffffa097          	auipc	ra,0xffffa
    802089a0:	d0a080e7          	jalr	-758(ra) # 802026a6 <wakeup>
    disk.used_idx = (disk.used_idx + 1) % NUM;
    802089a4:	0204d783          	lhu	a5,32(s1)
    802089a8:	2785                	addiw	a5,a5,1
    802089aa:	8b9d                	andi	a5,a5,7
    802089ac:	02f49023          	sh	a5,32(s1)
  while((disk.used_idx % NUM) != (disk.used->id % NUM)){
    802089b0:	6898                	ld	a4,16(s1)
    802089b2:	00275683          	lhu	a3,2(a4)
    802089b6:	8a9d                	andi	a3,a3,7
    802089b8:	fcf690e3          	bne	a3,a5,80208978 <virtio_disk_intr+0x44>
    802089bc:	64a2                	ld	s1,8(sp)
    802089be:	6902                	ld	s2,0(sp)
  }
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    802089c0:	03f107b7          	lui	a5,0x3f10
    802089c4:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089c6:	07b2                	slli	a5,a5,0xc
    802089c8:	53b8                	lw	a4,96(a5)
    802089ca:	8b0d                	andi	a4,a4,3
    802089cc:	03f107b7          	lui	a5,0x3f10
    802089d0:	0785                	addi	a5,a5,1 # 3f10001 <_entry-0x7c2effff>
    802089d2:	07b2                	slli	a5,a5,0xc
    802089d4:	d3f8                	sw	a4,100(a5)

  release(&disk.vdisk_lock);
    802089d6:	0002c517          	auipc	a0,0x2c
    802089da:	6d250513          	addi	a0,a0,1746 # 802350a8 <disk+0x20a8>
    802089de:	ffff8097          	auipc	ra,0xffff8
    802089e2:	d64080e7          	jalr	-668(ra) # 80200742 <release>
}
    802089e6:	60e2                	ld	ra,24(sp)
    802089e8:	6442                	ld	s0,16(sp)
    802089ea:	6105                	addi	sp,sp,32
    802089ec:	8082                	ret
      panic("virtio_disk_intr status");
    802089ee:	00002517          	auipc	a0,0x2
    802089f2:	47a50513          	addi	a0,a0,1146 # 8020ae68 <etext+0xe68>
    802089f6:	ffff7097          	auipc	ra,0xffff7
    802089fa:	74e080e7          	jalr	1870(ra) # 80200144 <panic>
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
