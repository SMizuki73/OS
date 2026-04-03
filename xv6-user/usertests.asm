
xv6-user/_usertests:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <copyinstr1>:
}

// what if you pass ridiculous string pointers to system calls?
void
copyinstr1(char *s)
{
       0:	1141                	addi	sp,sp,-16
       2:	e406                	sd	ra,8(sp)
       4:	e022                	sd	s0,0(sp)
       6:	0800                	addi	s0,sp,16
  uint64 addrs[] = { 0x80000000LL, 0xffffffffffffffff };

  for(int ai = 0; ai < 2; ai++){
    uint64 addr = addrs[ai];

    int fd = open((char *)addr, O_CREATE|O_WRONLY);
       8:	20100593          	li	a1,513
       c:	4505                	li	a0,1
       e:	057e                	slli	a0,a0,0x1f
      10:	00005097          	auipc	ra,0x5
      14:	9ba080e7          	jalr	-1606(ra) # 49ca <open>
    if(fd >= 0){
      18:	02055063          	bgez	a0,38 <copyinstr1+0x38>
    int fd = open((char *)addr, O_CREATE|O_WRONLY);
      1c:	20100593          	li	a1,513
      20:	557d                	li	a0,-1
      22:	00005097          	auipc	ra,0x5
      26:	9a8080e7          	jalr	-1624(ra) # 49ca <open>
    if(fd >= 0){
      2a:	55fd                	li	a1,-1
      2c:	00055863          	bgez	a0,3c <copyinstr1+0x3c>
      printf("open(%p) returned %d, not -1\n", addr, fd);
      exit(1);
    }
  }
}
      30:	60a2                	ld	ra,8(sp)
      32:	6402                	ld	s0,0(sp)
      34:	0141                	addi	sp,sp,16
      36:	8082                	ret
    uint64 addr = addrs[ai];
      38:	4585                	li	a1,1
      3a:	05fe                	slli	a1,a1,0x1f
      printf("open(%p) returned %d, not -1\n", addr, fd);
      3c:	862a                	mv	a2,a0
      3e:	00005517          	auipc	a0,0x5
      42:	eba50513          	addi	a0,a0,-326 # 4ef8 <malloc+0x106>
      46:	00005097          	auipc	ra,0x5
      4a:	cf4080e7          	jalr	-780(ra) # 4d3a <printf>
      exit(1);
      4e:	4505                	li	a0,1
      50:	00005097          	auipc	ra,0x5
      54:	936080e7          	jalr	-1738(ra) # 4986 <exit>

0000000000000058 <validatetest>:
  } 
}

void
validatetest(char *s)
{
      58:	7139                	addi	sp,sp,-64
      5a:	fc06                	sd	ra,56(sp)
      5c:	f822                	sd	s0,48(sp)
      5e:	f426                	sd	s1,40(sp)
      60:	f04a                	sd	s2,32(sp)
      62:	ec4e                	sd	s3,24(sp)
      64:	e852                	sd	s4,16(sp)
      66:	e456                	sd	s5,8(sp)
      68:	0080                	addi	s0,sp,64
      6a:	8aaa                	mv	s5,a0
  int hi;
  uint64 p;

  hi = 1100*1024;
  for(p = 0; p <= (uint)hi; p += PGSIZE){
      6c:	4481                	li	s1,0
    // try to crash the kernel by passing in a bad string pointer
    if(open((char*)p, O_RDONLY) != -1){
      6e:	597d                	li	s2,-1
  for(p = 0; p <= (uint)hi; p += PGSIZE){
      70:	6a05                	lui	s4,0x1
      72:	001149b7          	lui	s3,0x114
    if(open((char*)p, O_RDONLY) != -1){
      76:	4581                	li	a1,0
      78:	8526                	mv	a0,s1
      7a:	00005097          	auipc	ra,0x5
      7e:	950080e7          	jalr	-1712(ra) # 49ca <open>
      82:	01251e63          	bne	a0,s2,9e <validatetest+0x46>
  for(p = 0; p <= (uint)hi; p += PGSIZE){
      86:	94d2                	add	s1,s1,s4
      88:	ff3497e3          	bne	s1,s3,76 <validatetest+0x1e>
      printf("%s: link should not succeed\n", s);
      printf("bad string:[%s]\n", (char*)p);
      exit(1);
    }
  }
}
      8c:	70e2                	ld	ra,56(sp)
      8e:	7442                	ld	s0,48(sp)
      90:	74a2                	ld	s1,40(sp)
      92:	7902                	ld	s2,32(sp)
      94:	69e2                	ld	s3,24(sp)
      96:	6a42                	ld	s4,16(sp)
      98:	6aa2                	ld	s5,8(sp)
      9a:	6121                	addi	sp,sp,64
      9c:	8082                	ret
      printf("%s: link should not succeed\n", s);
      9e:	85d6                	mv	a1,s5
      a0:	00005517          	auipc	a0,0x5
      a4:	e7850513          	addi	a0,a0,-392 # 4f18 <malloc+0x126>
      a8:	00005097          	auipc	ra,0x5
      ac:	c92080e7          	jalr	-878(ra) # 4d3a <printf>
      printf("bad string:[%s]\n", (char*)p);
      b0:	85a6                	mv	a1,s1
      b2:	00005517          	auipc	a0,0x5
      b6:	e8650513          	addi	a0,a0,-378 # 4f38 <malloc+0x146>
      ba:	00005097          	auipc	ra,0x5
      be:	c80080e7          	jalr	-896(ra) # 4d3a <printf>
      exit(1);
      c2:	4505                	li	a0,1
      c4:	00005097          	auipc	ra,0x5
      c8:	8c2080e7          	jalr	-1854(ra) # 4986 <exit>

00000000000000cc <bsstest>:
void
bsstest(char *s)
{
  int i;

  for(i = 0; i < sizeof(uninit); i++){
      cc:	00009797          	auipc	a5,0x9
      d0:	1c478793          	addi	a5,a5,452 # 9290 <uninit>
      d4:	0000c697          	auipc	a3,0xc
      d8:	8cc68693          	addi	a3,a3,-1844 # b9a0 <buf>
    if(uninit[i] != '\0'){
      dc:	0007c703          	lbu	a4,0(a5)
      e0:	e709                	bnez	a4,ea <bsstest+0x1e>
  for(i = 0; i < sizeof(uninit); i++){
      e2:	0785                	addi	a5,a5,1
      e4:	fed79ce3          	bne	a5,a3,dc <bsstest+0x10>
      e8:	8082                	ret
{
      ea:	1141                	addi	sp,sp,-16
      ec:	e406                	sd	ra,8(sp)
      ee:	e022                	sd	s0,0(sp)
      f0:	0800                	addi	s0,sp,16
      printf("%s: bss test failed\n", s);
      f2:	85aa                	mv	a1,a0
      f4:	00005517          	auipc	a0,0x5
      f8:	e5c50513          	addi	a0,a0,-420 # 4f50 <malloc+0x15e>
      fc:	00005097          	auipc	ra,0x5
     100:	c3e080e7          	jalr	-962(ra) # 4d3a <printf>
      exit(1);
     104:	4505                	li	a0,1
     106:	00005097          	auipc	ra,0x5
     10a:	880080e7          	jalr	-1920(ra) # 4986 <exit>

000000000000010e <opentest>:
{
     10e:	1101                	addi	sp,sp,-32
     110:	ec06                	sd	ra,24(sp)
     112:	e822                	sd	s0,16(sp)
     114:	e426                	sd	s1,8(sp)
     116:	1000                	addi	s0,sp,32
     118:	84aa                	mv	s1,a0
  fd = open("echo", 0);
     11a:	4581                	li	a1,0
     11c:	00005517          	auipc	a0,0x5
     120:	e4c50513          	addi	a0,a0,-436 # 4f68 <malloc+0x176>
     124:	00005097          	auipc	ra,0x5
     128:	8a6080e7          	jalr	-1882(ra) # 49ca <open>
  if(fd < 0){
     12c:	02054663          	bltz	a0,158 <opentest+0x4a>
  close(fd);
     130:	00005097          	auipc	ra,0x5
     134:	882080e7          	jalr	-1918(ra) # 49b2 <close>
  fd = open("doesnotexist", 0);
     138:	4581                	li	a1,0
     13a:	00005517          	auipc	a0,0x5
     13e:	e4e50513          	addi	a0,a0,-434 # 4f88 <malloc+0x196>
     142:	00005097          	auipc	ra,0x5
     146:	888080e7          	jalr	-1912(ra) # 49ca <open>
  if(fd >= 0){
     14a:	02055563          	bgez	a0,174 <opentest+0x66>
}
     14e:	60e2                	ld	ra,24(sp)
     150:	6442                	ld	s0,16(sp)
     152:	64a2                	ld	s1,8(sp)
     154:	6105                	addi	sp,sp,32
     156:	8082                	ret
    printf("%s: open echo failed!\n", s);
     158:	85a6                	mv	a1,s1
     15a:	00005517          	auipc	a0,0x5
     15e:	e1650513          	addi	a0,a0,-490 # 4f70 <malloc+0x17e>
     162:	00005097          	auipc	ra,0x5
     166:	bd8080e7          	jalr	-1064(ra) # 4d3a <printf>
    exit(1);
     16a:	4505                	li	a0,1
     16c:	00005097          	auipc	ra,0x5
     170:	81a080e7          	jalr	-2022(ra) # 4986 <exit>
    printf("%s: open doesnotexist succeeded!\n", s);
     174:	85a6                	mv	a1,s1
     176:	00005517          	auipc	a0,0x5
     17a:	e2250513          	addi	a0,a0,-478 # 4f98 <malloc+0x1a6>
     17e:	00005097          	auipc	ra,0x5
     182:	bbc080e7          	jalr	-1092(ra) # 4d3a <printf>
    exit(1);
     186:	4505                	li	a0,1
     188:	00004097          	auipc	ra,0x4
     18c:	7fe080e7          	jalr	2046(ra) # 4986 <exit>

0000000000000190 <truncate2>:
{
     190:	7179                	addi	sp,sp,-48
     192:	f406                	sd	ra,40(sp)
     194:	f022                	sd	s0,32(sp)
     196:	ec26                	sd	s1,24(sp)
     198:	e84a                	sd	s2,16(sp)
     19a:	e44e                	sd	s3,8(sp)
     19c:	1800                	addi	s0,sp,48
     19e:	89aa                	mv	s3,a0
  remove("truncfile");
     1a0:	00005517          	auipc	a0,0x5
     1a4:	e2050513          	addi	a0,a0,-480 # 4fc0 <malloc+0x1ce>
     1a8:	00005097          	auipc	ra,0x5
     1ac:	88c080e7          	jalr	-1908(ra) # 4a34 <remove>
  int fd1 = open("truncfile", O_CREATE|O_TRUNC|O_WRONLY);
     1b0:	60100593          	li	a1,1537
     1b4:	00005517          	auipc	a0,0x5
     1b8:	e0c50513          	addi	a0,a0,-500 # 4fc0 <malloc+0x1ce>
     1bc:	00005097          	auipc	ra,0x5
     1c0:	80e080e7          	jalr	-2034(ra) # 49ca <open>
     1c4:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     1c6:	4611                	li	a2,4
     1c8:	00005597          	auipc	a1,0x5
     1cc:	e0858593          	addi	a1,a1,-504 # 4fd0 <malloc+0x1de>
     1d0:	00004097          	auipc	ra,0x4
     1d4:	7d8080e7          	jalr	2008(ra) # 49a8 <write>
  int fd2 = open("truncfile", O_TRUNC|O_WRONLY);
     1d8:	40100593          	li	a1,1025
     1dc:	00005517          	auipc	a0,0x5
     1e0:	de450513          	addi	a0,a0,-540 # 4fc0 <malloc+0x1ce>
     1e4:	00004097          	auipc	ra,0x4
     1e8:	7e6080e7          	jalr	2022(ra) # 49ca <open>
     1ec:	892a                	mv	s2,a0
  int n = write(fd1, "x", 1);
     1ee:	4605                	li	a2,1
     1f0:	00005597          	auipc	a1,0x5
     1f4:	de858593          	addi	a1,a1,-536 # 4fd8 <malloc+0x1e6>
     1f8:	8526                	mv	a0,s1
     1fa:	00004097          	auipc	ra,0x4
     1fe:	7ae080e7          	jalr	1966(ra) # 49a8 <write>
  if(n != -1){
     202:	57fd                	li	a5,-1
     204:	02f51b63          	bne	a0,a5,23a <truncate2+0xaa>
  remove("truncfile");
     208:	00005517          	auipc	a0,0x5
     20c:	db850513          	addi	a0,a0,-584 # 4fc0 <malloc+0x1ce>
     210:	00005097          	auipc	ra,0x5
     214:	824080e7          	jalr	-2012(ra) # 4a34 <remove>
  close(fd1);
     218:	8526                	mv	a0,s1
     21a:	00004097          	auipc	ra,0x4
     21e:	798080e7          	jalr	1944(ra) # 49b2 <close>
  close(fd2);
     222:	854a                	mv	a0,s2
     224:	00004097          	auipc	ra,0x4
     228:	78e080e7          	jalr	1934(ra) # 49b2 <close>
}
     22c:	70a2                	ld	ra,40(sp)
     22e:	7402                	ld	s0,32(sp)
     230:	64e2                	ld	s1,24(sp)
     232:	6942                	ld	s2,16(sp)
     234:	69a2                	ld	s3,8(sp)
     236:	6145                	addi	sp,sp,48
     238:	8082                	ret
    printf("%s: write returned %d, expected -1\n", s, n);
     23a:	862a                	mv	a2,a0
     23c:	85ce                	mv	a1,s3
     23e:	00005517          	auipc	a0,0x5
     242:	da250513          	addi	a0,a0,-606 # 4fe0 <malloc+0x1ee>
     246:	00005097          	auipc	ra,0x5
     24a:	af4080e7          	jalr	-1292(ra) # 4d3a <printf>
    exit(1);
     24e:	4505                	li	a0,1
     250:	00004097          	auipc	ra,0x4
     254:	736080e7          	jalr	1846(ra) # 4986 <exit>

0000000000000258 <createtest>:
{
     258:	7179                	addi	sp,sp,-48
     25a:	f406                	sd	ra,40(sp)
     25c:	f022                	sd	s0,32(sp)
     25e:	ec26                	sd	s1,24(sp)
     260:	e84a                	sd	s2,16(sp)
     262:	e44e                	sd	s3,8(sp)
     264:	1800                	addi	s0,sp,48
  name[0] = 'a';
     266:	00008797          	auipc	a5,0x8
     26a:	f1a78793          	addi	a5,a5,-230 # 8180 <name>
     26e:	06100713          	li	a4,97
     272:	00e78023          	sb	a4,0(a5)
  name[2] = '\0';
     276:	00078123          	sb	zero,2(a5)
     27a:	03000493          	li	s1,48
    name[1] = '0' + i;
     27e:	893e                	mv	s2,a5
  for(i = 0; i < N; i++){
     280:	06400993          	li	s3,100
    name[1] = '0' + i;
     284:	009900a3          	sb	s1,1(s2)
    fd = open(name, O_CREATE|O_RDWR);
     288:	20200593          	li	a1,514
     28c:	854a                	mv	a0,s2
     28e:	00004097          	auipc	ra,0x4
     292:	73c080e7          	jalr	1852(ra) # 49ca <open>
    close(fd);
     296:	00004097          	auipc	ra,0x4
     29a:	71c080e7          	jalr	1820(ra) # 49b2 <close>
  for(i = 0; i < N; i++){
     29e:	2485                	addiw	s1,s1,1
     2a0:	0ff4f493          	zext.b	s1,s1
     2a4:	ff3490e3          	bne	s1,s3,284 <createtest+0x2c>
  name[0] = 'a';
     2a8:	00008797          	auipc	a5,0x8
     2ac:	ed878793          	addi	a5,a5,-296 # 8180 <name>
     2b0:	06100713          	li	a4,97
     2b4:	00e78023          	sb	a4,0(a5)
  name[2] = '\0';
     2b8:	00078123          	sb	zero,2(a5)
     2bc:	03000493          	li	s1,48
    name[1] = '0' + i;
     2c0:	893e                	mv	s2,a5
  for(i = 0; i < N; i++){
     2c2:	06400993          	li	s3,100
    name[1] = '0' + i;
     2c6:	009900a3          	sb	s1,1(s2)
    remove(name);
     2ca:	854a                	mv	a0,s2
     2cc:	00004097          	auipc	ra,0x4
     2d0:	768080e7          	jalr	1896(ra) # 4a34 <remove>
  for(i = 0; i < N; i++){
     2d4:	2485                	addiw	s1,s1,1
     2d6:	0ff4f493          	zext.b	s1,s1
     2da:	ff3496e3          	bne	s1,s3,2c6 <createtest+0x6e>
}
     2de:	70a2                	ld	ra,40(sp)
     2e0:	7402                	ld	s0,32(sp)
     2e2:	64e2                	ld	s1,24(sp)
     2e4:	6942                	ld	s2,16(sp)
     2e6:	69a2                	ld	s3,8(sp)
     2e8:	6145                	addi	sp,sp,48
     2ea:	8082                	ret

00000000000002ec <bigwrite>:
{
     2ec:	715d                	addi	sp,sp,-80
     2ee:	e486                	sd	ra,72(sp)
     2f0:	e0a2                	sd	s0,64(sp)
     2f2:	fc26                	sd	s1,56(sp)
     2f4:	f84a                	sd	s2,48(sp)
     2f6:	f44e                	sd	s3,40(sp)
     2f8:	f052                	sd	s4,32(sp)
     2fa:	ec56                	sd	s5,24(sp)
     2fc:	e85a                	sd	s6,16(sp)
     2fe:	e45e                	sd	s7,8(sp)
     300:	0880                	addi	s0,sp,80
     302:	8baa                	mv	s7,a0
  remove("bigwrite");
     304:	00005517          	auipc	a0,0x5
     308:	d0450513          	addi	a0,a0,-764 # 5008 <malloc+0x216>
     30c:	00004097          	auipc	ra,0x4
     310:	728080e7          	jalr	1832(ra) # 4a34 <remove>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     314:	1f300493          	li	s1,499
    fd = open("bigwrite", O_CREATE | O_RDWR);
     318:	00005a97          	auipc	s5,0x5
     31c:	cf0a8a93          	addi	s5,s5,-784 # 5008 <malloc+0x216>
      int cc = write(fd, buf, sz);
     320:	0000ba17          	auipc	s4,0xb
     324:	680a0a13          	addi	s4,s4,1664 # b9a0 <buf>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     328:	6b09                	lui	s6,0x2
     32a:	807b0b13          	addi	s6,s6,-2041 # 1807 <forkfork+0x11>
    fd = open("bigwrite", O_CREATE | O_RDWR);
     32e:	20200593          	li	a1,514
     332:	8556                	mv	a0,s5
     334:	00004097          	auipc	ra,0x4
     338:	696080e7          	jalr	1686(ra) # 49ca <open>
     33c:	892a                	mv	s2,a0
    if(fd < 0){
     33e:	04054d63          	bltz	a0,398 <bigwrite+0xac>
      int cc = write(fd, buf, sz);
     342:	8626                	mv	a2,s1
     344:	85d2                	mv	a1,s4
     346:	00004097          	auipc	ra,0x4
     34a:	662080e7          	jalr	1634(ra) # 49a8 <write>
     34e:	89aa                	mv	s3,a0
      if(cc != sz){
     350:	06a49263          	bne	s1,a0,3b4 <bigwrite+0xc8>
      int cc = write(fd, buf, sz);
     354:	8626                	mv	a2,s1
     356:	85d2                	mv	a1,s4
     358:	854a                	mv	a0,s2
     35a:	00004097          	auipc	ra,0x4
     35e:	64e080e7          	jalr	1614(ra) # 49a8 <write>
      if(cc != sz){
     362:	04951a63          	bne	a0,s1,3b6 <bigwrite+0xca>
    close(fd);
     366:	854a                	mv	a0,s2
     368:	00004097          	auipc	ra,0x4
     36c:	64a080e7          	jalr	1610(ra) # 49b2 <close>
    remove("bigwrite");
     370:	8556                	mv	a0,s5
     372:	00004097          	auipc	ra,0x4
     376:	6c2080e7          	jalr	1730(ra) # 4a34 <remove>
  for(sz = 499; sz < (MAXOPBLOCKS+2)*BSIZE; sz += 471){
     37a:	1d74849b          	addiw	s1,s1,471
     37e:	fb6498e3          	bne	s1,s6,32e <bigwrite+0x42>
}
     382:	60a6                	ld	ra,72(sp)
     384:	6406                	ld	s0,64(sp)
     386:	74e2                	ld	s1,56(sp)
     388:	7942                	ld	s2,48(sp)
     38a:	79a2                	ld	s3,40(sp)
     38c:	7a02                	ld	s4,32(sp)
     38e:	6ae2                	ld	s5,24(sp)
     390:	6b42                	ld	s6,16(sp)
     392:	6ba2                	ld	s7,8(sp)
     394:	6161                	addi	sp,sp,80
     396:	8082                	ret
      printf("%s: cannot create bigwrite\n", s);
     398:	85de                	mv	a1,s7
     39a:	00005517          	auipc	a0,0x5
     39e:	c7e50513          	addi	a0,a0,-898 # 5018 <malloc+0x226>
     3a2:	00005097          	auipc	ra,0x5
     3a6:	998080e7          	jalr	-1640(ra) # 4d3a <printf>
      exit(1);
     3aa:	4505                	li	a0,1
     3ac:	00004097          	auipc	ra,0x4
     3b0:	5da080e7          	jalr	1498(ra) # 4986 <exit>
      if(cc != sz){
     3b4:	89a6                	mv	s3,s1
        printf("%s: write(%d) ret %d\n", s, sz, cc);
     3b6:	86aa                	mv	a3,a0
     3b8:	864e                	mv	a2,s3
     3ba:	85de                	mv	a1,s7
     3bc:	00005517          	auipc	a0,0x5
     3c0:	c7c50513          	addi	a0,a0,-900 # 5038 <malloc+0x246>
     3c4:	00005097          	auipc	ra,0x5
     3c8:	976080e7          	jalr	-1674(ra) # 4d3a <printf>
        exit(1);
     3cc:	4505                	li	a0,1
     3ce:	00004097          	auipc	ra,0x4
     3d2:	5b8080e7          	jalr	1464(ra) # 4986 <exit>

00000000000003d6 <badwrite>:
// file is deleted? if the kernel has this bug, it will panic: balloc:
// out of blocks. assumed_free may need to be raised to be more than
// the number of free blocks. this test takes a long time.
void
badwrite(char *s)
{
     3d6:	7179                	addi	sp,sp,-48
     3d8:	f406                	sd	ra,40(sp)
     3da:	f022                	sd	s0,32(sp)
     3dc:	ec26                	sd	s1,24(sp)
     3de:	e84a                	sd	s2,16(sp)
     3e0:	e44e                	sd	s3,8(sp)
     3e2:	e052                	sd	s4,0(sp)
     3e4:	1800                	addi	s0,sp,48
  int assumed_free = 600;
  
  remove("junk");
     3e6:	00005517          	auipc	a0,0x5
     3ea:	c6a50513          	addi	a0,a0,-918 # 5050 <malloc+0x25e>
     3ee:	00004097          	auipc	ra,0x4
     3f2:	646080e7          	jalr	1606(ra) # 4a34 <remove>
     3f6:	25800913          	li	s2,600
  for(int i = 0; i < assumed_free; i++){
    int fd = open("junk", O_CREATE|O_WRONLY);
     3fa:	00005997          	auipc	s3,0x5
     3fe:	c5698993          	addi	s3,s3,-938 # 5050 <malloc+0x25e>
    if(fd < 0){
      printf("open junk failed\n");
      exit(1);
    }
    write(fd, (char*)0xffffffffffL, 1);
     402:	5a7d                	li	s4,-1
     404:	018a5a13          	srli	s4,s4,0x18
    int fd = open("junk", O_CREATE|O_WRONLY);
     408:	20100593          	li	a1,513
     40c:	854e                	mv	a0,s3
     40e:	00004097          	auipc	ra,0x4
     412:	5bc080e7          	jalr	1468(ra) # 49ca <open>
     416:	84aa                	mv	s1,a0
    if(fd < 0){
     418:	06054b63          	bltz	a0,48e <badwrite+0xb8>
    write(fd, (char*)0xffffffffffL, 1);
     41c:	4605                	li	a2,1
     41e:	85d2                	mv	a1,s4
     420:	00004097          	auipc	ra,0x4
     424:	588080e7          	jalr	1416(ra) # 49a8 <write>
    close(fd);
     428:	8526                	mv	a0,s1
     42a:	00004097          	auipc	ra,0x4
     42e:	588080e7          	jalr	1416(ra) # 49b2 <close>
    remove("junk");
     432:	854e                	mv	a0,s3
     434:	00004097          	auipc	ra,0x4
     438:	600080e7          	jalr	1536(ra) # 4a34 <remove>
  for(int i = 0; i < assumed_free; i++){
     43c:	397d                	addiw	s2,s2,-1
     43e:	fc0915e3          	bnez	s2,408 <badwrite+0x32>
  }

  int fd = open("junk", O_CREATE|O_WRONLY);
     442:	20100593          	li	a1,513
     446:	00005517          	auipc	a0,0x5
     44a:	c0a50513          	addi	a0,a0,-1014 # 5050 <malloc+0x25e>
     44e:	00004097          	auipc	ra,0x4
     452:	57c080e7          	jalr	1404(ra) # 49ca <open>
     456:	84aa                	mv	s1,a0
  if(fd < 0){
     458:	04054863          	bltz	a0,4a8 <badwrite+0xd2>
    printf("open junk failed\n");
    exit(1);
  }
  if(write(fd, "x", 1) != 1){
     45c:	4605                	li	a2,1
     45e:	00005597          	auipc	a1,0x5
     462:	b7a58593          	addi	a1,a1,-1158 # 4fd8 <malloc+0x1e6>
     466:	00004097          	auipc	ra,0x4
     46a:	542080e7          	jalr	1346(ra) # 49a8 <write>
     46e:	4785                	li	a5,1
     470:	04f50963          	beq	a0,a5,4c2 <badwrite+0xec>
    printf("write failed\n");
     474:	00005517          	auipc	a0,0x5
     478:	bfc50513          	addi	a0,a0,-1028 # 5070 <malloc+0x27e>
     47c:	00005097          	auipc	ra,0x5
     480:	8be080e7          	jalr	-1858(ra) # 4d3a <printf>
    exit(1);
     484:	4505                	li	a0,1
     486:	00004097          	auipc	ra,0x4
     48a:	500080e7          	jalr	1280(ra) # 4986 <exit>
      printf("open junk failed\n");
     48e:	00005517          	auipc	a0,0x5
     492:	bca50513          	addi	a0,a0,-1078 # 5058 <malloc+0x266>
     496:	00005097          	auipc	ra,0x5
     49a:	8a4080e7          	jalr	-1884(ra) # 4d3a <printf>
      exit(1);
     49e:	4505                	li	a0,1
     4a0:	00004097          	auipc	ra,0x4
     4a4:	4e6080e7          	jalr	1254(ra) # 4986 <exit>
    printf("open junk failed\n");
     4a8:	00005517          	auipc	a0,0x5
     4ac:	bb050513          	addi	a0,a0,-1104 # 5058 <malloc+0x266>
     4b0:	00005097          	auipc	ra,0x5
     4b4:	88a080e7          	jalr	-1910(ra) # 4d3a <printf>
    exit(1);
     4b8:	4505                	li	a0,1
     4ba:	00004097          	auipc	ra,0x4
     4be:	4cc080e7          	jalr	1228(ra) # 4986 <exit>
  }
  close(fd);
     4c2:	8526                	mv	a0,s1
     4c4:	00004097          	auipc	ra,0x4
     4c8:	4ee080e7          	jalr	1262(ra) # 49b2 <close>
  remove("junk");
     4cc:	00005517          	auipc	a0,0x5
     4d0:	b8450513          	addi	a0,a0,-1148 # 5050 <malloc+0x25e>
     4d4:	00004097          	auipc	ra,0x4
     4d8:	560080e7          	jalr	1376(ra) # 4a34 <remove>

  exit(0);
     4dc:	4501                	li	a0,0
     4de:	00004097          	auipc	ra,0x4
     4e2:	4a8080e7          	jalr	1192(ra) # 4986 <exit>

00000000000004e6 <copyin>:
{
     4e6:	7159                	addi	sp,sp,-112
     4e8:	f486                	sd	ra,104(sp)
     4ea:	f0a2                	sd	s0,96(sp)
     4ec:	eca6                	sd	s1,88(sp)
     4ee:	e8ca                	sd	s2,80(sp)
     4f0:	e4ce                	sd	s3,72(sp)
     4f2:	e0d2                	sd	s4,64(sp)
     4f4:	fc56                	sd	s5,56(sp)
     4f6:	1880                	addi	s0,sp,112
  uint64 addrs[] = { 0x80000000LL, 0xffffffffffffffff };
     4f8:	4785                	li	a5,1
     4fa:	07fe                	slli	a5,a5,0x1f
     4fc:	faf43823          	sd	a5,-80(s0)
     500:	57fd                	li	a5,-1
     502:	faf43c23          	sd	a5,-72(s0)
  for(int ai = 0; ai < 2; ai++){
     506:	fb040913          	addi	s2,s0,-80
     50a:	fc040793          	addi	a5,s0,-64
     50e:	f8f43c23          	sd	a5,-104(s0)
    int fd = open("copyin1", O_CREATE|O_WRONLY);
     512:	00005a17          	auipc	s4,0x5
     516:	b6ea0a13          	addi	s4,s4,-1170 # 5080 <malloc+0x28e>
    if(pipe(fds) < 0){
     51a:	fa840a93          	addi	s5,s0,-88
    uint64 addr = addrs[ai];
     51e:	00093983          	ld	s3,0(s2)
    int fd = open("copyin1", O_CREATE|O_WRONLY);
     522:	20100593          	li	a1,513
     526:	8552                	mv	a0,s4
     528:	00004097          	auipc	ra,0x4
     52c:	4a2080e7          	jalr	1186(ra) # 49ca <open>
     530:	84aa                	mv	s1,a0
    if(fd < 0){
     532:	08054863          	bltz	a0,5c2 <copyin+0xdc>
    int n = write(fd, (void*)addr, 8192);
     536:	6609                	lui	a2,0x2
     538:	85ce                	mv	a1,s3
     53a:	00004097          	auipc	ra,0x4
     53e:	46e080e7          	jalr	1134(ra) # 49a8 <write>
    if(n >= 0){
     542:	08055d63          	bgez	a0,5dc <copyin+0xf6>
    close(fd);
     546:	8526                	mv	a0,s1
     548:	00004097          	auipc	ra,0x4
     54c:	46a080e7          	jalr	1130(ra) # 49b2 <close>
    remove("copyin1");
     550:	8552                	mv	a0,s4
     552:	00004097          	auipc	ra,0x4
     556:	4e2080e7          	jalr	1250(ra) # 4a34 <remove>
    n = write(1, (char*)addr, 8192);
     55a:	6609                	lui	a2,0x2
     55c:	85ce                	mv	a1,s3
     55e:	4505                	li	a0,1
     560:	00004097          	auipc	ra,0x4
     564:	448080e7          	jalr	1096(ra) # 49a8 <write>
    if(n > 0){
     568:	08a04963          	bgtz	a0,5fa <copyin+0x114>
    if(pipe(fds) < 0){
     56c:	8556                	mv	a0,s5
     56e:	00004097          	auipc	ra,0x4
     572:	42a080e7          	jalr	1066(ra) # 4998 <pipe>
     576:	0a054163          	bltz	a0,618 <copyin+0x132>
    n = write(fds[1], (char*)addr, 8192);
     57a:	6609                	lui	a2,0x2
     57c:	85ce                	mv	a1,s3
     57e:	fac42503          	lw	a0,-84(s0)
     582:	00004097          	auipc	ra,0x4
     586:	426080e7          	jalr	1062(ra) # 49a8 <write>
    if(n > 0){
     58a:	0aa04463          	bgtz	a0,632 <copyin+0x14c>
    close(fds[0]);
     58e:	fa842503          	lw	a0,-88(s0)
     592:	00004097          	auipc	ra,0x4
     596:	420080e7          	jalr	1056(ra) # 49b2 <close>
    close(fds[1]);
     59a:	fac42503          	lw	a0,-84(s0)
     59e:	00004097          	auipc	ra,0x4
     5a2:	414080e7          	jalr	1044(ra) # 49b2 <close>
  for(int ai = 0; ai < 2; ai++){
     5a6:	0921                	addi	s2,s2,8
     5a8:	f9843783          	ld	a5,-104(s0)
     5ac:	f6f919e3          	bne	s2,a5,51e <copyin+0x38>
}
     5b0:	70a6                	ld	ra,104(sp)
     5b2:	7406                	ld	s0,96(sp)
     5b4:	64e6                	ld	s1,88(sp)
     5b6:	6946                	ld	s2,80(sp)
     5b8:	69a6                	ld	s3,72(sp)
     5ba:	6a06                	ld	s4,64(sp)
     5bc:	7ae2                	ld	s5,56(sp)
     5be:	6165                	addi	sp,sp,112
     5c0:	8082                	ret
      printf("open(copyin1) failed\n");
     5c2:	00005517          	auipc	a0,0x5
     5c6:	ac650513          	addi	a0,a0,-1338 # 5088 <malloc+0x296>
     5ca:	00004097          	auipc	ra,0x4
     5ce:	770080e7          	jalr	1904(ra) # 4d3a <printf>
      exit(1);
     5d2:	4505                	li	a0,1
     5d4:	00004097          	auipc	ra,0x4
     5d8:	3b2080e7          	jalr	946(ra) # 4986 <exit>
      printf("write(fd, %p, 8192) returned %d, not -1\n", addr, n);
     5dc:	862a                	mv	a2,a0
     5de:	85ce                	mv	a1,s3
     5e0:	00005517          	auipc	a0,0x5
     5e4:	ac050513          	addi	a0,a0,-1344 # 50a0 <malloc+0x2ae>
     5e8:	00004097          	auipc	ra,0x4
     5ec:	752080e7          	jalr	1874(ra) # 4d3a <printf>
      exit(1);
     5f0:	4505                	li	a0,1
     5f2:	00004097          	auipc	ra,0x4
     5f6:	394080e7          	jalr	916(ra) # 4986 <exit>
      printf("write(1, %p, 8192) returned %d, not -1 or 0\n", addr, n);
     5fa:	862a                	mv	a2,a0
     5fc:	85ce                	mv	a1,s3
     5fe:	00005517          	auipc	a0,0x5
     602:	ad250513          	addi	a0,a0,-1326 # 50d0 <malloc+0x2de>
     606:	00004097          	auipc	ra,0x4
     60a:	734080e7          	jalr	1844(ra) # 4d3a <printf>
      exit(1);
     60e:	4505                	li	a0,1
     610:	00004097          	auipc	ra,0x4
     614:	376080e7          	jalr	886(ra) # 4986 <exit>
      printf("pipe() failed\n");
     618:	00005517          	auipc	a0,0x5
     61c:	ae850513          	addi	a0,a0,-1304 # 5100 <malloc+0x30e>
     620:	00004097          	auipc	ra,0x4
     624:	71a080e7          	jalr	1818(ra) # 4d3a <printf>
      exit(1);
     628:	4505                	li	a0,1
     62a:	00004097          	auipc	ra,0x4
     62e:	35c080e7          	jalr	860(ra) # 4986 <exit>
      printf("write(pipe, %p, 8192) returned %d, not -1 or 0\n", addr, n);
     632:	862a                	mv	a2,a0
     634:	85ce                	mv	a1,s3
     636:	00005517          	auipc	a0,0x5
     63a:	ada50513          	addi	a0,a0,-1318 # 5110 <malloc+0x31e>
     63e:	00004097          	auipc	ra,0x4
     642:	6fc080e7          	jalr	1788(ra) # 4d3a <printf>
      exit(1);
     646:	4505                	li	a0,1
     648:	00004097          	auipc	ra,0x4
     64c:	33e080e7          	jalr	830(ra) # 4986 <exit>

0000000000000650 <copyout>:
{
     650:	7159                	addi	sp,sp,-112
     652:	f486                	sd	ra,104(sp)
     654:	f0a2                	sd	s0,96(sp)
     656:	eca6                	sd	s1,88(sp)
     658:	e8ca                	sd	s2,80(sp)
     65a:	e4ce                	sd	s3,72(sp)
     65c:	e0d2                	sd	s4,64(sp)
     65e:	fc56                	sd	s5,56(sp)
     660:	f85a                	sd	s6,48(sp)
     662:	1880                	addi	s0,sp,112
  uint64 addrs[] = { 0x80000000LL, 0xffffffffffffffff };
     664:	4785                	li	a5,1
     666:	07fe                	slli	a5,a5,0x1f
     668:	faf43823          	sd	a5,-80(s0)
     66c:	57fd                	li	a5,-1
     66e:	faf43c23          	sd	a5,-72(s0)
  for(int ai = 0; ai < 2; ai++){
     672:	fb040913          	addi	s2,s0,-80
     676:	fc040793          	addi	a5,s0,-64
     67a:	f8f43c23          	sd	a5,-104(s0)
    int fd = open("README", 0);
     67e:	00005a97          	auipc	s5,0x5
     682:	ac2a8a93          	addi	s5,s5,-1342 # 5140 <malloc+0x34e>
    if(pipe(fds) < 0){
     686:	fa840a13          	addi	s4,s0,-88
    n = write(fds[1], "x", 1);
     68a:	00005b17          	auipc	s6,0x5
     68e:	94eb0b13          	addi	s6,s6,-1714 # 4fd8 <malloc+0x1e6>
    uint64 addr = addrs[ai];
     692:	00093983          	ld	s3,0(s2)
    int fd = open("README", 0);
     696:	4581                	li	a1,0
     698:	8556                	mv	a0,s5
     69a:	00004097          	auipc	ra,0x4
     69e:	330080e7          	jalr	816(ra) # 49ca <open>
     6a2:	84aa                	mv	s1,a0
    if(fd < 0){
     6a4:	08054663          	bltz	a0,730 <copyout+0xe0>
    int n = read(fd, (void*)addr, 8192);
     6a8:	6609                	lui	a2,0x2
     6aa:	85ce                	mv	a1,s3
     6ac:	00004097          	auipc	ra,0x4
     6b0:	2f4080e7          	jalr	756(ra) # 49a0 <read>
    if(n > 0){
     6b4:	08a04b63          	bgtz	a0,74a <copyout+0xfa>
    close(fd);
     6b8:	8526                	mv	a0,s1
     6ba:	00004097          	auipc	ra,0x4
     6be:	2f8080e7          	jalr	760(ra) # 49b2 <close>
    if(pipe(fds) < 0){
     6c2:	8552                	mv	a0,s4
     6c4:	00004097          	auipc	ra,0x4
     6c8:	2d4080e7          	jalr	724(ra) # 4998 <pipe>
     6cc:	08054e63          	bltz	a0,768 <copyout+0x118>
    n = write(fds[1], "x", 1);
     6d0:	4605                	li	a2,1
     6d2:	85da                	mv	a1,s6
     6d4:	fac42503          	lw	a0,-84(s0)
     6d8:	00004097          	auipc	ra,0x4
     6dc:	2d0080e7          	jalr	720(ra) # 49a8 <write>
    if(n != 1){
     6e0:	4785                	li	a5,1
     6e2:	0af51063          	bne	a0,a5,782 <copyout+0x132>
    n = read(fds[0], (void*)addr, 8192);
     6e6:	6609                	lui	a2,0x2
     6e8:	85ce                	mv	a1,s3
     6ea:	fa842503          	lw	a0,-88(s0)
     6ee:	00004097          	auipc	ra,0x4
     6f2:	2b2080e7          	jalr	690(ra) # 49a0 <read>
    if(n > 0){
     6f6:	0aa04363          	bgtz	a0,79c <copyout+0x14c>
    close(fds[0]);
     6fa:	fa842503          	lw	a0,-88(s0)
     6fe:	00004097          	auipc	ra,0x4
     702:	2b4080e7          	jalr	692(ra) # 49b2 <close>
    close(fds[1]);
     706:	fac42503          	lw	a0,-84(s0)
     70a:	00004097          	auipc	ra,0x4
     70e:	2a8080e7          	jalr	680(ra) # 49b2 <close>
  for(int ai = 0; ai < 2; ai++){
     712:	0921                	addi	s2,s2,8
     714:	f9843783          	ld	a5,-104(s0)
     718:	f6f91de3          	bne	s2,a5,692 <copyout+0x42>
}
     71c:	70a6                	ld	ra,104(sp)
     71e:	7406                	ld	s0,96(sp)
     720:	64e6                	ld	s1,88(sp)
     722:	6946                	ld	s2,80(sp)
     724:	69a6                	ld	s3,72(sp)
     726:	6a06                	ld	s4,64(sp)
     728:	7ae2                	ld	s5,56(sp)
     72a:	7b42                	ld	s6,48(sp)
     72c:	6165                	addi	sp,sp,112
     72e:	8082                	ret
      printf("open(README) failed\n");
     730:	00005517          	auipc	a0,0x5
     734:	a1850513          	addi	a0,a0,-1512 # 5148 <malloc+0x356>
     738:	00004097          	auipc	ra,0x4
     73c:	602080e7          	jalr	1538(ra) # 4d3a <printf>
      exit(1);
     740:	4505                	li	a0,1
     742:	00004097          	auipc	ra,0x4
     746:	244080e7          	jalr	580(ra) # 4986 <exit>
      printf("read(fd, %p, 8192) returned %d, not -1 or 0\n", addr, n);
     74a:	862a                	mv	a2,a0
     74c:	85ce                	mv	a1,s3
     74e:	00005517          	auipc	a0,0x5
     752:	a1250513          	addi	a0,a0,-1518 # 5160 <malloc+0x36e>
     756:	00004097          	auipc	ra,0x4
     75a:	5e4080e7          	jalr	1508(ra) # 4d3a <printf>
      exit(1);
     75e:	4505                	li	a0,1
     760:	00004097          	auipc	ra,0x4
     764:	226080e7          	jalr	550(ra) # 4986 <exit>
      printf("pipe() failed\n");
     768:	00005517          	auipc	a0,0x5
     76c:	99850513          	addi	a0,a0,-1640 # 5100 <malloc+0x30e>
     770:	00004097          	auipc	ra,0x4
     774:	5ca080e7          	jalr	1482(ra) # 4d3a <printf>
      exit(1);
     778:	4505                	li	a0,1
     77a:	00004097          	auipc	ra,0x4
     77e:	20c080e7          	jalr	524(ra) # 4986 <exit>
      printf("pipe write failed\n");
     782:	00005517          	auipc	a0,0x5
     786:	a0e50513          	addi	a0,a0,-1522 # 5190 <malloc+0x39e>
     78a:	00004097          	auipc	ra,0x4
     78e:	5b0080e7          	jalr	1456(ra) # 4d3a <printf>
      exit(1);
     792:	4505                	li	a0,1
     794:	00004097          	auipc	ra,0x4
     798:	1f2080e7          	jalr	498(ra) # 4986 <exit>
      printf("read(pipe, %p, 8192) returned %d, not -1 or 0\n", addr, n);
     79c:	862a                	mv	a2,a0
     79e:	85ce                	mv	a1,s3
     7a0:	00005517          	auipc	a0,0x5
     7a4:	a0850513          	addi	a0,a0,-1528 # 51a8 <malloc+0x3b6>
     7a8:	00004097          	auipc	ra,0x4
     7ac:	592080e7          	jalr	1426(ra) # 4d3a <printf>
      exit(1);
     7b0:	4505                	li	a0,1
     7b2:	00004097          	auipc	ra,0x4
     7b6:	1d4080e7          	jalr	468(ra) # 4986 <exit>

00000000000007ba <truncate1>:
{
     7ba:	711d                	addi	sp,sp,-96
     7bc:	ec86                	sd	ra,88(sp)
     7be:	e8a2                	sd	s0,80(sp)
     7c0:	e4a6                	sd	s1,72(sp)
     7c2:	e0ca                	sd	s2,64(sp)
     7c4:	fc4e                	sd	s3,56(sp)
     7c6:	f852                	sd	s4,48(sp)
     7c8:	f456                	sd	s5,40(sp)
     7ca:	1080                	addi	s0,sp,96
     7cc:	8aaa                	mv	s5,a0
  remove("truncfile");
     7ce:	00004517          	auipc	a0,0x4
     7d2:	7f250513          	addi	a0,a0,2034 # 4fc0 <malloc+0x1ce>
     7d6:	00004097          	auipc	ra,0x4
     7da:	25e080e7          	jalr	606(ra) # 4a34 <remove>
  int fd1 = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
     7de:	60100593          	li	a1,1537
     7e2:	00004517          	auipc	a0,0x4
     7e6:	7de50513          	addi	a0,a0,2014 # 4fc0 <malloc+0x1ce>
     7ea:	00004097          	auipc	ra,0x4
     7ee:	1e0080e7          	jalr	480(ra) # 49ca <open>
     7f2:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     7f4:	4611                	li	a2,4
     7f6:	00004597          	auipc	a1,0x4
     7fa:	7da58593          	addi	a1,a1,2010 # 4fd0 <malloc+0x1de>
     7fe:	00004097          	auipc	ra,0x4
     802:	1aa080e7          	jalr	426(ra) # 49a8 <write>
  close(fd1);
     806:	8526                	mv	a0,s1
     808:	00004097          	auipc	ra,0x4
     80c:	1aa080e7          	jalr	426(ra) # 49b2 <close>
  int fd2 = open("truncfile", O_RDONLY);
     810:	4581                	li	a1,0
     812:	00004517          	auipc	a0,0x4
     816:	7ae50513          	addi	a0,a0,1966 # 4fc0 <malloc+0x1ce>
     81a:	00004097          	auipc	ra,0x4
     81e:	1b0080e7          	jalr	432(ra) # 49ca <open>
     822:	84aa                	mv	s1,a0
  int n = read(fd2, buf, sizeof(buf));
     824:	02000613          	li	a2,32
     828:	fa040593          	addi	a1,s0,-96
     82c:	00004097          	auipc	ra,0x4
     830:	174080e7          	jalr	372(ra) # 49a0 <read>
  if(n != 4){
     834:	4791                	li	a5,4
     836:	0cf51e63          	bne	a0,a5,912 <truncate1+0x158>
  fd1 = open("truncfile", O_WRONLY|O_TRUNC);
     83a:	40100593          	li	a1,1025
     83e:	00004517          	auipc	a0,0x4
     842:	78250513          	addi	a0,a0,1922 # 4fc0 <malloc+0x1ce>
     846:	00004097          	auipc	ra,0x4
     84a:	184080e7          	jalr	388(ra) # 49ca <open>
     84e:	89aa                	mv	s3,a0
  int fd3 = open("truncfile", O_RDONLY);
     850:	4581                	li	a1,0
     852:	00004517          	auipc	a0,0x4
     856:	76e50513          	addi	a0,a0,1902 # 4fc0 <malloc+0x1ce>
     85a:	00004097          	auipc	ra,0x4
     85e:	170080e7          	jalr	368(ra) # 49ca <open>
     862:	892a                	mv	s2,a0
  n = read(fd3, buf, sizeof(buf));
     864:	02000613          	li	a2,32
     868:	fa040593          	addi	a1,s0,-96
     86c:	00004097          	auipc	ra,0x4
     870:	134080e7          	jalr	308(ra) # 49a0 <read>
     874:	8a2a                	mv	s4,a0
  if(n != 0){
     876:	ed4d                	bnez	a0,930 <truncate1+0x176>
  n = read(fd2, buf, sizeof(buf));
     878:	02000613          	li	a2,32
     87c:	fa040593          	addi	a1,s0,-96
     880:	8526                	mv	a0,s1
     882:	00004097          	auipc	ra,0x4
     886:	11e080e7          	jalr	286(ra) # 49a0 <read>
     88a:	8a2a                	mv	s4,a0
  if(n != 0){
     88c:	e971                	bnez	a0,960 <truncate1+0x1a6>
  write(fd1, "abcdef", 6);
     88e:	4619                	li	a2,6
     890:	00005597          	auipc	a1,0x5
     894:	9a858593          	addi	a1,a1,-1624 # 5238 <malloc+0x446>
     898:	854e                	mv	a0,s3
     89a:	00004097          	auipc	ra,0x4
     89e:	10e080e7          	jalr	270(ra) # 49a8 <write>
  n = read(fd3, buf, sizeof(buf));
     8a2:	02000613          	li	a2,32
     8a6:	fa040593          	addi	a1,s0,-96
     8aa:	854a                	mv	a0,s2
     8ac:	00004097          	auipc	ra,0x4
     8b0:	0f4080e7          	jalr	244(ra) # 49a0 <read>
  if(n != 6){
     8b4:	4799                	li	a5,6
     8b6:	0cf51d63          	bne	a0,a5,990 <truncate1+0x1d6>
  n = read(fd2, buf, sizeof(buf));
     8ba:	02000613          	li	a2,32
     8be:	fa040593          	addi	a1,s0,-96
     8c2:	8526                	mv	a0,s1
     8c4:	00004097          	auipc	ra,0x4
     8c8:	0dc080e7          	jalr	220(ra) # 49a0 <read>
  if(n != 2){
     8cc:	4789                	li	a5,2
     8ce:	0ef51063          	bne	a0,a5,9ae <truncate1+0x1f4>
  remove("truncfile");
     8d2:	00004517          	auipc	a0,0x4
     8d6:	6ee50513          	addi	a0,a0,1774 # 4fc0 <malloc+0x1ce>
     8da:	00004097          	auipc	ra,0x4
     8de:	15a080e7          	jalr	346(ra) # 4a34 <remove>
  close(fd1);
     8e2:	854e                	mv	a0,s3
     8e4:	00004097          	auipc	ra,0x4
     8e8:	0ce080e7          	jalr	206(ra) # 49b2 <close>
  close(fd2);
     8ec:	8526                	mv	a0,s1
     8ee:	00004097          	auipc	ra,0x4
     8f2:	0c4080e7          	jalr	196(ra) # 49b2 <close>
  close(fd3);
     8f6:	854a                	mv	a0,s2
     8f8:	00004097          	auipc	ra,0x4
     8fc:	0ba080e7          	jalr	186(ra) # 49b2 <close>
}
     900:	60e6                	ld	ra,88(sp)
     902:	6446                	ld	s0,80(sp)
     904:	64a6                	ld	s1,72(sp)
     906:	6906                	ld	s2,64(sp)
     908:	79e2                	ld	s3,56(sp)
     90a:	7a42                	ld	s4,48(sp)
     90c:	7aa2                	ld	s5,40(sp)
     90e:	6125                	addi	sp,sp,96
     910:	8082                	ret
    printf("%s: read %d bytes, wanted 4\n", s, n);
     912:	862a                	mv	a2,a0
     914:	85d6                	mv	a1,s5
     916:	00005517          	auipc	a0,0x5
     91a:	8c250513          	addi	a0,a0,-1854 # 51d8 <malloc+0x3e6>
     91e:	00004097          	auipc	ra,0x4
     922:	41c080e7          	jalr	1052(ra) # 4d3a <printf>
    exit(1);
     926:	4505                	li	a0,1
     928:	00004097          	auipc	ra,0x4
     92c:	05e080e7          	jalr	94(ra) # 4986 <exit>
    printf("aaa fd3=%d\n", fd3);
     930:	85ca                	mv	a1,s2
     932:	00005517          	auipc	a0,0x5
     936:	8c650513          	addi	a0,a0,-1850 # 51f8 <malloc+0x406>
     93a:	00004097          	auipc	ra,0x4
     93e:	400080e7          	jalr	1024(ra) # 4d3a <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     942:	8652                	mv	a2,s4
     944:	85d6                	mv	a1,s5
     946:	00005517          	auipc	a0,0x5
     94a:	8c250513          	addi	a0,a0,-1854 # 5208 <malloc+0x416>
     94e:	00004097          	auipc	ra,0x4
     952:	3ec080e7          	jalr	1004(ra) # 4d3a <printf>
    exit(1);
     956:	4505                	li	a0,1
     958:	00004097          	auipc	ra,0x4
     95c:	02e080e7          	jalr	46(ra) # 4986 <exit>
    printf("bbb fd2=%d\n", fd2);
     960:	85a6                	mv	a1,s1
     962:	00005517          	auipc	a0,0x5
     966:	8c650513          	addi	a0,a0,-1850 # 5228 <malloc+0x436>
     96a:	00004097          	auipc	ra,0x4
     96e:	3d0080e7          	jalr	976(ra) # 4d3a <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     972:	8652                	mv	a2,s4
     974:	85d6                	mv	a1,s5
     976:	00005517          	auipc	a0,0x5
     97a:	89250513          	addi	a0,a0,-1902 # 5208 <malloc+0x416>
     97e:	00004097          	auipc	ra,0x4
     982:	3bc080e7          	jalr	956(ra) # 4d3a <printf>
    exit(1);
     986:	4505                	li	a0,1
     988:	00004097          	auipc	ra,0x4
     98c:	ffe080e7          	jalr	-2(ra) # 4986 <exit>
    printf("%s: read %d bytes, wanted 6\n", s, n);
     990:	862a                	mv	a2,a0
     992:	85d6                	mv	a1,s5
     994:	00005517          	auipc	a0,0x5
     998:	8ac50513          	addi	a0,a0,-1876 # 5240 <malloc+0x44e>
     99c:	00004097          	auipc	ra,0x4
     9a0:	39e080e7          	jalr	926(ra) # 4d3a <printf>
    exit(1);
     9a4:	4505                	li	a0,1
     9a6:	00004097          	auipc	ra,0x4
     9aa:	fe0080e7          	jalr	-32(ra) # 4986 <exit>
    printf("%s: read %d bytes, wanted 2\n", s, n);
     9ae:	862a                	mv	a2,a0
     9b0:	85d6                	mv	a1,s5
     9b2:	00005517          	auipc	a0,0x5
     9b6:	8ae50513          	addi	a0,a0,-1874 # 5260 <malloc+0x46e>
     9ba:	00004097          	auipc	ra,0x4
     9be:	380080e7          	jalr	896(ra) # 4d3a <printf>
    exit(1);
     9c2:	4505                	li	a0,1
     9c4:	00004097          	auipc	ra,0x4
     9c8:	fc2080e7          	jalr	-62(ra) # 4986 <exit>

00000000000009cc <writetest>:
{
     9cc:	7139                	addi	sp,sp,-64
     9ce:	fc06                	sd	ra,56(sp)
     9d0:	f822                	sd	s0,48(sp)
     9d2:	f426                	sd	s1,40(sp)
     9d4:	f04a                	sd	s2,32(sp)
     9d6:	ec4e                	sd	s3,24(sp)
     9d8:	e852                	sd	s4,16(sp)
     9da:	e456                	sd	s5,8(sp)
     9dc:	e05a                	sd	s6,0(sp)
     9de:	0080                	addi	s0,sp,64
     9e0:	8b2a                	mv	s6,a0
  fd = open("small", O_CREATE|O_RDWR);
     9e2:	20200593          	li	a1,514
     9e6:	00005517          	auipc	a0,0x5
     9ea:	89a50513          	addi	a0,a0,-1894 # 5280 <malloc+0x48e>
     9ee:	00004097          	auipc	ra,0x4
     9f2:	fdc080e7          	jalr	-36(ra) # 49ca <open>
  if(fd < 0){
     9f6:	0a054d63          	bltz	a0,ab0 <writetest+0xe4>
     9fa:	892a                	mv	s2,a0
     9fc:	4481                	li	s1,0
    if(write(fd, "aaaaaaaaaa", SZ) != SZ){
     9fe:	00005997          	auipc	s3,0x5
     a02:	8aa98993          	addi	s3,s3,-1878 # 52a8 <malloc+0x4b6>
    if(write(fd, "bbbbbbbbbb", SZ) != SZ){
     a06:	00005a97          	auipc	s5,0x5
     a0a:	8daa8a93          	addi	s5,s5,-1830 # 52e0 <malloc+0x4ee>
  for(i = 0; i < N; i++){
     a0e:	06400a13          	li	s4,100
    if(write(fd, "aaaaaaaaaa", SZ) != SZ){
     a12:	4629                	li	a2,10
     a14:	85ce                	mv	a1,s3
     a16:	854a                	mv	a0,s2
     a18:	00004097          	auipc	ra,0x4
     a1c:	f90080e7          	jalr	-112(ra) # 49a8 <write>
     a20:	47a9                	li	a5,10
     a22:	0af51563          	bne	a0,a5,acc <writetest+0x100>
    if(write(fd, "bbbbbbbbbb", SZ) != SZ){
     a26:	4629                	li	a2,10
     a28:	85d6                	mv	a1,s5
     a2a:	854a                	mv	a0,s2
     a2c:	00004097          	auipc	ra,0x4
     a30:	f7c080e7          	jalr	-132(ra) # 49a8 <write>
     a34:	47a9                	li	a5,10
     a36:	0af51963          	bne	a0,a5,ae8 <writetest+0x11c>
  for(i = 0; i < N; i++){
     a3a:	2485                	addiw	s1,s1,1
     a3c:	fd449be3          	bne	s1,s4,a12 <writetest+0x46>
  close(fd);
     a40:	854a                	mv	a0,s2
     a42:	00004097          	auipc	ra,0x4
     a46:	f70080e7          	jalr	-144(ra) # 49b2 <close>
  fd = open("small", O_RDONLY);
     a4a:	4581                	li	a1,0
     a4c:	00005517          	auipc	a0,0x5
     a50:	83450513          	addi	a0,a0,-1996 # 5280 <malloc+0x48e>
     a54:	00004097          	auipc	ra,0x4
     a58:	f76080e7          	jalr	-138(ra) # 49ca <open>
     a5c:	84aa                	mv	s1,a0
  if(fd < 0){
     a5e:	0a054363          	bltz	a0,b04 <writetest+0x138>
  i = read(fd, buf, N*SZ*2);
     a62:	7d000613          	li	a2,2000
     a66:	0000b597          	auipc	a1,0xb
     a6a:	f3a58593          	addi	a1,a1,-198 # b9a0 <buf>
     a6e:	00004097          	auipc	ra,0x4
     a72:	f32080e7          	jalr	-206(ra) # 49a0 <read>
  if(i != N*SZ*2){
     a76:	7d000793          	li	a5,2000
     a7a:	0af51363          	bne	a0,a5,b20 <writetest+0x154>
  close(fd);
     a7e:	8526                	mv	a0,s1
     a80:	00004097          	auipc	ra,0x4
     a84:	f32080e7          	jalr	-206(ra) # 49b2 <close>
  if(remove("small") < 0){
     a88:	00004517          	auipc	a0,0x4
     a8c:	7f850513          	addi	a0,a0,2040 # 5280 <malloc+0x48e>
     a90:	00004097          	auipc	ra,0x4
     a94:	fa4080e7          	jalr	-92(ra) # 4a34 <remove>
     a98:	0a054263          	bltz	a0,b3c <writetest+0x170>
}
     a9c:	70e2                	ld	ra,56(sp)
     a9e:	7442                	ld	s0,48(sp)
     aa0:	74a2                	ld	s1,40(sp)
     aa2:	7902                	ld	s2,32(sp)
     aa4:	69e2                	ld	s3,24(sp)
     aa6:	6a42                	ld	s4,16(sp)
     aa8:	6aa2                	ld	s5,8(sp)
     aaa:	6b02                	ld	s6,0(sp)
     aac:	6121                	addi	sp,sp,64
     aae:	8082                	ret
    printf("%s: error: creat small failed!\n", s);
     ab0:	85da                	mv	a1,s6
     ab2:	00004517          	auipc	a0,0x4
     ab6:	7d650513          	addi	a0,a0,2006 # 5288 <malloc+0x496>
     aba:	00004097          	auipc	ra,0x4
     abe:	280080e7          	jalr	640(ra) # 4d3a <printf>
    exit(1);
     ac2:	4505                	li	a0,1
     ac4:	00004097          	auipc	ra,0x4
     ac8:	ec2080e7          	jalr	-318(ra) # 4986 <exit>
      printf("%s: error: write aa %d new file failed\n", i);
     acc:	85a6                	mv	a1,s1
     ace:	00004517          	auipc	a0,0x4
     ad2:	7ea50513          	addi	a0,a0,2026 # 52b8 <malloc+0x4c6>
     ad6:	00004097          	auipc	ra,0x4
     ada:	264080e7          	jalr	612(ra) # 4d3a <printf>
      exit(1);
     ade:	4505                	li	a0,1
     ae0:	00004097          	auipc	ra,0x4
     ae4:	ea6080e7          	jalr	-346(ra) # 4986 <exit>
      printf("%s: error: write bb %d new file failed\n", i);
     ae8:	85a6                	mv	a1,s1
     aea:	00005517          	auipc	a0,0x5
     aee:	80650513          	addi	a0,a0,-2042 # 52f0 <malloc+0x4fe>
     af2:	00004097          	auipc	ra,0x4
     af6:	248080e7          	jalr	584(ra) # 4d3a <printf>
      exit(1);
     afa:	4505                	li	a0,1
     afc:	00004097          	auipc	ra,0x4
     b00:	e8a080e7          	jalr	-374(ra) # 4986 <exit>
    printf("%s: error: open small failed!\n", s);
     b04:	85da                	mv	a1,s6
     b06:	00005517          	auipc	a0,0x5
     b0a:	81250513          	addi	a0,a0,-2030 # 5318 <malloc+0x526>
     b0e:	00004097          	auipc	ra,0x4
     b12:	22c080e7          	jalr	556(ra) # 4d3a <printf>
    exit(1);
     b16:	4505                	li	a0,1
     b18:	00004097          	auipc	ra,0x4
     b1c:	e6e080e7          	jalr	-402(ra) # 4986 <exit>
    printf("%s: read failed\n", s);
     b20:	85da                	mv	a1,s6
     b22:	00005517          	auipc	a0,0x5
     b26:	81650513          	addi	a0,a0,-2026 # 5338 <malloc+0x546>
     b2a:	00004097          	auipc	ra,0x4
     b2e:	210080e7          	jalr	528(ra) # 4d3a <printf>
    exit(1);
     b32:	4505                	li	a0,1
     b34:	00004097          	auipc	ra,0x4
     b38:	e52080e7          	jalr	-430(ra) # 4986 <exit>
    printf("%s: remove small failed\n", s);
     b3c:	85da                	mv	a1,s6
     b3e:	00005517          	auipc	a0,0x5
     b42:	81250513          	addi	a0,a0,-2030 # 5350 <malloc+0x55e>
     b46:	00004097          	auipc	ra,0x4
     b4a:	1f4080e7          	jalr	500(ra) # 4d3a <printf>
    exit(1);
     b4e:	4505                	li	a0,1
     b50:	00004097          	auipc	ra,0x4
     b54:	e36080e7          	jalr	-458(ra) # 4986 <exit>

0000000000000b58 <writebig>:
{
     b58:	7179                	addi	sp,sp,-48
     b5a:	f406                	sd	ra,40(sp)
     b5c:	f022                	sd	s0,32(sp)
     b5e:	ec26                	sd	s1,24(sp)
     b60:	e84a                	sd	s2,16(sp)
     b62:	e44e                	sd	s3,8(sp)
     b64:	e052                	sd	s4,0(sp)
     b66:	1800                	addi	s0,sp,48
     b68:	8a2a                	mv	s4,a0
  fd = open("big", O_CREATE|O_RDWR);
     b6a:	20200593          	li	a1,514
     b6e:	00005517          	auipc	a0,0x5
     b72:	80250513          	addi	a0,a0,-2046 # 5370 <malloc+0x57e>
     b76:	00004097          	auipc	ra,0x4
     b7a:	e54080e7          	jalr	-428(ra) # 49ca <open>
     b7e:	89aa                	mv	s3,a0
  for(i = 0; i < MAXFILE; i++){
     b80:	4481                	li	s1,0
    ((int*)buf)[0] = i;
     b82:	0000b917          	auipc	s2,0xb
     b86:	e1e90913          	addi	s2,s2,-482 # b9a0 <buf>
  if(fd < 0){
     b8a:	06054e63          	bltz	a0,c06 <writebig+0xae>
    ((int*)buf)[0] = i;
     b8e:	00992023          	sw	s1,0(s2)
    if(write(fd, buf, BSIZE) != BSIZE){
     b92:	20000613          	li	a2,512
     b96:	85ca                	mv	a1,s2
     b98:	854e                	mv	a0,s3
     b9a:	00004097          	auipc	ra,0x4
     b9e:	e0e080e7          	jalr	-498(ra) # 49a8 <write>
     ba2:	20000793          	li	a5,512
     ba6:	06f51e63          	bne	a0,a5,c22 <writebig+0xca>
  for(i = 0; i < MAXFILE; i++){
     baa:	2485                	addiw	s1,s1,1
     bac:	20000793          	li	a5,512
     bb0:	fcf49fe3          	bne	s1,a5,b8e <writebig+0x36>
  close(fd);
     bb4:	854e                	mv	a0,s3
     bb6:	00004097          	auipc	ra,0x4
     bba:	dfc080e7          	jalr	-516(ra) # 49b2 <close>
  fd = open("big", O_RDONLY);
     bbe:	4581                	li	a1,0
     bc0:	00004517          	auipc	a0,0x4
     bc4:	7b050513          	addi	a0,a0,1968 # 5370 <malloc+0x57e>
     bc8:	00004097          	auipc	ra,0x4
     bcc:	e02080e7          	jalr	-510(ra) # 49ca <open>
     bd0:	89aa                	mv	s3,a0
  n = 0;
     bd2:	4481                	li	s1,0
    i = read(fd, buf, BSIZE);
     bd4:	0000b917          	auipc	s2,0xb
     bd8:	dcc90913          	addi	s2,s2,-564 # b9a0 <buf>
  if(fd < 0){
     bdc:	06054163          	bltz	a0,c3e <writebig+0xe6>
    i = read(fd, buf, BSIZE);
     be0:	20000613          	li	a2,512
     be4:	85ca                	mv	a1,s2
     be6:	854e                	mv	a0,s3
     be8:	00004097          	auipc	ra,0x4
     bec:	db8080e7          	jalr	-584(ra) # 49a0 <read>
    if(i == 0){
     bf0:	c52d                	beqz	a0,c5a <writebig+0x102>
    } else if(i != BSIZE){
     bf2:	20000793          	li	a5,512
     bf6:	0af51c63          	bne	a0,a5,cae <writebig+0x156>
    if(((int*)buf)[0] != n){
     bfa:	00092603          	lw	a2,0(s2)
     bfe:	0c961663          	bne	a2,s1,cca <writebig+0x172>
    n++;
     c02:	2485                	addiw	s1,s1,1
    i = read(fd, buf, BSIZE);
     c04:	bff1                	j	be0 <writebig+0x88>
    printf("%s: error: creat big failed!\n", s);
     c06:	85d2                	mv	a1,s4
     c08:	00004517          	auipc	a0,0x4
     c0c:	77050513          	addi	a0,a0,1904 # 5378 <malloc+0x586>
     c10:	00004097          	auipc	ra,0x4
     c14:	12a080e7          	jalr	298(ra) # 4d3a <printf>
    exit(1);
     c18:	4505                	li	a0,1
     c1a:	00004097          	auipc	ra,0x4
     c1e:	d6c080e7          	jalr	-660(ra) # 4986 <exit>
      printf("%s: error: write big file failed\n", i);
     c22:	85a6                	mv	a1,s1
     c24:	00004517          	auipc	a0,0x4
     c28:	77450513          	addi	a0,a0,1908 # 5398 <malloc+0x5a6>
     c2c:	00004097          	auipc	ra,0x4
     c30:	10e080e7          	jalr	270(ra) # 4d3a <printf>
      exit(1);
     c34:	4505                	li	a0,1
     c36:	00004097          	auipc	ra,0x4
     c3a:	d50080e7          	jalr	-688(ra) # 4986 <exit>
    printf("%s: error: open big failed!\n", s);
     c3e:	85d2                	mv	a1,s4
     c40:	00004517          	auipc	a0,0x4
     c44:	78050513          	addi	a0,a0,1920 # 53c0 <malloc+0x5ce>
     c48:	00004097          	auipc	ra,0x4
     c4c:	0f2080e7          	jalr	242(ra) # 4d3a <printf>
    exit(1);
     c50:	4505                	li	a0,1
     c52:	00004097          	auipc	ra,0x4
     c56:	d34080e7          	jalr	-716(ra) # 4986 <exit>
      if(n == MAXFILE - 1){
     c5a:	1ff00793          	li	a5,511
     c5e:	02f48963          	beq	s1,a5,c90 <writebig+0x138>
  close(fd);
     c62:	854e                	mv	a0,s3
     c64:	00004097          	auipc	ra,0x4
     c68:	d4e080e7          	jalr	-690(ra) # 49b2 <close>
  if(remove("big") < 0){
     c6c:	00004517          	auipc	a0,0x4
     c70:	70450513          	addi	a0,a0,1796 # 5370 <malloc+0x57e>
     c74:	00004097          	auipc	ra,0x4
     c78:	dc0080e7          	jalr	-576(ra) # 4a34 <remove>
     c7c:	06054563          	bltz	a0,ce6 <writebig+0x18e>
}
     c80:	70a2                	ld	ra,40(sp)
     c82:	7402                	ld	s0,32(sp)
     c84:	64e2                	ld	s1,24(sp)
     c86:	6942                	ld	s2,16(sp)
     c88:	69a2                	ld	s3,8(sp)
     c8a:	6a02                	ld	s4,0(sp)
     c8c:	6145                	addi	sp,sp,48
     c8e:	8082                	ret
        printf("%s: read only %d blocks from big", n);
     c90:	1ff00593          	li	a1,511
     c94:	00004517          	auipc	a0,0x4
     c98:	74c50513          	addi	a0,a0,1868 # 53e0 <malloc+0x5ee>
     c9c:	00004097          	auipc	ra,0x4
     ca0:	09e080e7          	jalr	158(ra) # 4d3a <printf>
        exit(1);
     ca4:	4505                	li	a0,1
     ca6:	00004097          	auipc	ra,0x4
     caa:	ce0080e7          	jalr	-800(ra) # 4986 <exit>
      printf("%s: read failed %d\n", i);
     cae:	85aa                	mv	a1,a0
     cb0:	00004517          	auipc	a0,0x4
     cb4:	75850513          	addi	a0,a0,1880 # 5408 <malloc+0x616>
     cb8:	00004097          	auipc	ra,0x4
     cbc:	082080e7          	jalr	130(ra) # 4d3a <printf>
      exit(1);
     cc0:	4505                	li	a0,1
     cc2:	00004097          	auipc	ra,0x4
     cc6:	cc4080e7          	jalr	-828(ra) # 4986 <exit>
      printf("%s: read content of block %d is %d\n",
     cca:	85a6                	mv	a1,s1
     ccc:	00004517          	auipc	a0,0x4
     cd0:	75450513          	addi	a0,a0,1876 # 5420 <malloc+0x62e>
     cd4:	00004097          	auipc	ra,0x4
     cd8:	066080e7          	jalr	102(ra) # 4d3a <printf>
      exit(1);
     cdc:	4505                	li	a0,1
     cde:	00004097          	auipc	ra,0x4
     ce2:	ca8080e7          	jalr	-856(ra) # 4986 <exit>
    printf("%s: remove big failed\n", s);
     ce6:	85d2                	mv	a1,s4
     ce8:	00004517          	auipc	a0,0x4
     cec:	76050513          	addi	a0,a0,1888 # 5448 <malloc+0x656>
     cf0:	00004097          	auipc	ra,0x4
     cf4:	04a080e7          	jalr	74(ra) # 4d3a <printf>
    exit(1);
     cf8:	4505                	li	a0,1
     cfa:	00004097          	auipc	ra,0x4
     cfe:	c8c080e7          	jalr	-884(ra) # 4986 <exit>

0000000000000d02 <removeread>:
{
     d02:	7179                	addi	sp,sp,-48
     d04:	f406                	sd	ra,40(sp)
     d06:	f022                	sd	s0,32(sp)
     d08:	ec26                	sd	s1,24(sp)
     d0a:	e84a                	sd	s2,16(sp)
     d0c:	e44e                	sd	s3,8(sp)
     d0e:	1800                	addi	s0,sp,48
     d10:	89aa                	mv	s3,a0
  fd = open("removeread", O_CREATE | O_RDWR);
     d12:	20200593          	li	a1,514
     d16:	00004517          	auipc	a0,0x4
     d1a:	74a50513          	addi	a0,a0,1866 # 5460 <malloc+0x66e>
     d1e:	00004097          	auipc	ra,0x4
     d22:	cac080e7          	jalr	-852(ra) # 49ca <open>
  if(fd < 0){
     d26:	0e054763          	bltz	a0,e14 <removeread+0x112>
     d2a:	84aa                	mv	s1,a0
  write(fd, "hello", SZ);
     d2c:	4615                	li	a2,5
     d2e:	00004597          	auipc	a1,0x4
     d32:	76258593          	addi	a1,a1,1890 # 5490 <malloc+0x69e>
     d36:	00004097          	auipc	ra,0x4
     d3a:	c72080e7          	jalr	-910(ra) # 49a8 <write>
  close(fd);
     d3e:	8526                	mv	a0,s1
     d40:	00004097          	auipc	ra,0x4
     d44:	c72080e7          	jalr	-910(ra) # 49b2 <close>
  fd = open("removeread", O_RDWR);
     d48:	4589                	li	a1,2
     d4a:	00004517          	auipc	a0,0x4
     d4e:	71650513          	addi	a0,a0,1814 # 5460 <malloc+0x66e>
     d52:	00004097          	auipc	ra,0x4
     d56:	c78080e7          	jalr	-904(ra) # 49ca <open>
     d5a:	84aa                	mv	s1,a0
  if(fd < 0){
     d5c:	0c054a63          	bltz	a0,e30 <removeread+0x12e>
  if(remove("removeread") != 0){
     d60:	00004517          	auipc	a0,0x4
     d64:	70050513          	addi	a0,a0,1792 # 5460 <malloc+0x66e>
     d68:	00004097          	auipc	ra,0x4
     d6c:	ccc080e7          	jalr	-820(ra) # 4a34 <remove>
     d70:	ed71                	bnez	a0,e4c <removeread+0x14a>
  fd1 = open("removeread", O_CREATE | O_RDWR);
     d72:	20200593          	li	a1,514
     d76:	00004517          	auipc	a0,0x4
     d7a:	6ea50513          	addi	a0,a0,1770 # 5460 <malloc+0x66e>
     d7e:	00004097          	auipc	ra,0x4
     d82:	c4c080e7          	jalr	-948(ra) # 49ca <open>
     d86:	892a                	mv	s2,a0
  write(fd1, "yyy", 3);
     d88:	460d                	li	a2,3
     d8a:	00004597          	auipc	a1,0x4
     d8e:	74e58593          	addi	a1,a1,1870 # 54d8 <malloc+0x6e6>
     d92:	00004097          	auipc	ra,0x4
     d96:	c16080e7          	jalr	-1002(ra) # 49a8 <write>
  close(fd1);
     d9a:	854a                	mv	a0,s2
     d9c:	00004097          	auipc	ra,0x4
     da0:	c16080e7          	jalr	-1002(ra) # 49b2 <close>
  if(read(fd, buf, sizeof(buf)) != SZ){
     da4:	6609                	lui	a2,0x2
     da6:	80060613          	addi	a2,a2,-2048 # 1800 <forkfork+0xa>
     daa:	0000b597          	auipc	a1,0xb
     dae:	bf658593          	addi	a1,a1,-1034 # b9a0 <buf>
     db2:	8526                	mv	a0,s1
     db4:	00004097          	auipc	ra,0x4
     db8:	bec080e7          	jalr	-1044(ra) # 49a0 <read>
     dbc:	4795                	li	a5,5
     dbe:	0af51563          	bne	a0,a5,e68 <removeread+0x166>
  if(buf[0] != 'h'){
     dc2:	0000b717          	auipc	a4,0xb
     dc6:	bde74703          	lbu	a4,-1058(a4) # b9a0 <buf>
     dca:	06800793          	li	a5,104
     dce:	0af71b63          	bne	a4,a5,e84 <removeread+0x182>
  if(write(fd, buf, 10) != 10){
     dd2:	4629                	li	a2,10
     dd4:	0000b597          	auipc	a1,0xb
     dd8:	bcc58593          	addi	a1,a1,-1076 # b9a0 <buf>
     ddc:	8526                	mv	a0,s1
     dde:	00004097          	auipc	ra,0x4
     de2:	bca080e7          	jalr	-1078(ra) # 49a8 <write>
     de6:	47a9                	li	a5,10
     de8:	0af51c63          	bne	a0,a5,ea0 <removeread+0x19e>
  close(fd);
     dec:	8526                	mv	a0,s1
     dee:	00004097          	auipc	ra,0x4
     df2:	bc4080e7          	jalr	-1084(ra) # 49b2 <close>
  remove("removeread");
     df6:	00004517          	auipc	a0,0x4
     dfa:	66a50513          	addi	a0,a0,1642 # 5460 <malloc+0x66e>
     dfe:	00004097          	auipc	ra,0x4
     e02:	c36080e7          	jalr	-970(ra) # 4a34 <remove>
}
     e06:	70a2                	ld	ra,40(sp)
     e08:	7402                	ld	s0,32(sp)
     e0a:	64e2                	ld	s1,24(sp)
     e0c:	6942                	ld	s2,16(sp)
     e0e:	69a2                	ld	s3,8(sp)
     e10:	6145                	addi	sp,sp,48
     e12:	8082                	ret
    printf("%s: create removeread failed\n", s);
     e14:	85ce                	mv	a1,s3
     e16:	00004517          	auipc	a0,0x4
     e1a:	65a50513          	addi	a0,a0,1626 # 5470 <malloc+0x67e>
     e1e:	00004097          	auipc	ra,0x4
     e22:	f1c080e7          	jalr	-228(ra) # 4d3a <printf>
    exit(1);
     e26:	4505                	li	a0,1
     e28:	00004097          	auipc	ra,0x4
     e2c:	b5e080e7          	jalr	-1186(ra) # 4986 <exit>
    printf("%s: open removeread failed\n", s);
     e30:	85ce                	mv	a1,s3
     e32:	00004517          	auipc	a0,0x4
     e36:	66650513          	addi	a0,a0,1638 # 5498 <malloc+0x6a6>
     e3a:	00004097          	auipc	ra,0x4
     e3e:	f00080e7          	jalr	-256(ra) # 4d3a <printf>
    exit(1);
     e42:	4505                	li	a0,1
     e44:	00004097          	auipc	ra,0x4
     e48:	b42080e7          	jalr	-1214(ra) # 4986 <exit>
    printf("%s: remove removeread failed\n", s);
     e4c:	85ce                	mv	a1,s3
     e4e:	00004517          	auipc	a0,0x4
     e52:	66a50513          	addi	a0,a0,1642 # 54b8 <malloc+0x6c6>
     e56:	00004097          	auipc	ra,0x4
     e5a:	ee4080e7          	jalr	-284(ra) # 4d3a <printf>
    exit(1);
     e5e:	4505                	li	a0,1
     e60:	00004097          	auipc	ra,0x4
     e64:	b26080e7          	jalr	-1242(ra) # 4986 <exit>
    printf("%s: removeread read failed", s);
     e68:	85ce                	mv	a1,s3
     e6a:	00004517          	auipc	a0,0x4
     e6e:	67650513          	addi	a0,a0,1654 # 54e0 <malloc+0x6ee>
     e72:	00004097          	auipc	ra,0x4
     e76:	ec8080e7          	jalr	-312(ra) # 4d3a <printf>
    exit(1);
     e7a:	4505                	li	a0,1
     e7c:	00004097          	auipc	ra,0x4
     e80:	b0a080e7          	jalr	-1270(ra) # 4986 <exit>
    printf("%s: removeread wrong data\n", s);
     e84:	85ce                	mv	a1,s3
     e86:	00004517          	auipc	a0,0x4
     e8a:	67a50513          	addi	a0,a0,1658 # 5500 <malloc+0x70e>
     e8e:	00004097          	auipc	ra,0x4
     e92:	eac080e7          	jalr	-340(ra) # 4d3a <printf>
    exit(1);
     e96:	4505                	li	a0,1
     e98:	00004097          	auipc	ra,0x4
     e9c:	aee080e7          	jalr	-1298(ra) # 4986 <exit>
    printf("%s: removeread write failed\n", s);
     ea0:	85ce                	mv	a1,s3
     ea2:	00004517          	auipc	a0,0x4
     ea6:	67e50513          	addi	a0,a0,1662 # 5520 <malloc+0x72e>
     eaa:	00004097          	auipc	ra,0x4
     eae:	e90080e7          	jalr	-368(ra) # 4d3a <printf>
    exit(1);
     eb2:	4505                	li	a0,1
     eb4:	00004097          	auipc	ra,0x4
     eb8:	ad2080e7          	jalr	-1326(ra) # 4986 <exit>

0000000000000ebc <pgbug>:
{
     ebc:	7179                	addi	sp,sp,-48
     ebe:	f406                	sd	ra,40(sp)
     ec0:	f022                	sd	s0,32(sp)
     ec2:	ec26                	sd	s1,24(sp)
     ec4:	1800                	addi	s0,sp,48
  argv[0] = 0;
     ec6:	fc043c23          	sd	zero,-40(s0)
  exec((char*)0xeaeb0b5b00002f5e, argv);
     eca:	eaeb14b7          	lui	s1,0xeaeb1
     ece:	b5b48493          	addi	s1,s1,-1189 # ffffffffeaeb0b5b <__BSS_END__+0xffffffffeaea39a3>
     ed2:	04d2                	slli	s1,s1,0x14
     ed4:	048d                	addi	s1,s1,3
     ed6:	04b2                	slli	s1,s1,0xc
     ed8:	f5e48493          	addi	s1,s1,-162
     edc:	fd840593          	addi	a1,s0,-40
     ee0:	8526                	mv	a0,s1
     ee2:	00004097          	auipc	ra,0x4
     ee6:	ae0080e7          	jalr	-1312(ra) # 49c2 <exec>
  pipe((int*)0xeaeb0b5b00002f5e);
     eea:	8526                	mv	a0,s1
     eec:	00004097          	auipc	ra,0x4
     ef0:	aac080e7          	jalr	-1364(ra) # 4998 <pipe>
  exit(0);
     ef4:	4501                	li	a0,0
     ef6:	00004097          	auipc	ra,0x4
     efa:	a90080e7          	jalr	-1392(ra) # 4986 <exit>

0000000000000efe <badarg>:

// regression test. test whether exec() leaks memory if one of the
// arguments is invalid. the test passes if the kernel doesn't panic.
void
badarg(char *s)
{
     efe:	7139                	addi	sp,sp,-64
     f00:	fc06                	sd	ra,56(sp)
     f02:	f822                	sd	s0,48(sp)
     f04:	f426                	sd	s1,40(sp)
     f06:	f04a                	sd	s2,32(sp)
     f08:	ec4e                	sd	s3,24(sp)
     f0a:	e852                	sd	s4,16(sp)
     f0c:	0080                	addi	s0,sp,64
     f0e:	64b1                	lui	s1,0xc
     f10:	35048493          	addi	s1,s1,848 # c350 <buf+0x9b0>
  for(int i = 0; i < 50000; i++){
    char *argv[2];
    argv[0] = (char*)0xffffffff;
     f14:	597d                	li	s2,-1
     f16:	02095913          	srli	s2,s2,0x20
    argv[1] = 0;
    exec("echo", argv);
     f1a:	fc040a13          	addi	s4,s0,-64
     f1e:	00004997          	auipc	s3,0x4
     f22:	04a98993          	addi	s3,s3,74 # 4f68 <malloc+0x176>
    argv[0] = (char*)0xffffffff;
     f26:	fd243023          	sd	s2,-64(s0)
    argv[1] = 0;
     f2a:	fc043423          	sd	zero,-56(s0)
    exec("echo", argv);
     f2e:	85d2                	mv	a1,s4
     f30:	854e                	mv	a0,s3
     f32:	00004097          	auipc	ra,0x4
     f36:	a90080e7          	jalr	-1392(ra) # 49c2 <exec>
  for(int i = 0; i < 50000; i++){
     f3a:	34fd                	addiw	s1,s1,-1
     f3c:	f4ed                	bnez	s1,f26 <badarg+0x28>
  }
  
  exit(0);
     f3e:	4501                	li	a0,0
     f40:	00004097          	auipc	ra,0x4
     f44:	a46080e7          	jalr	-1466(ra) # 4986 <exit>

0000000000000f48 <copyinstr2>:
{
     f48:	714d                	addi	sp,sp,-336
     f4a:	e686                	sd	ra,328(sp)
     f4c:	e2a2                	sd	s0,320(sp)
     f4e:	0a80                	addi	s0,sp,336
  for(int i = 0; i < MAXPATH; i++)
     f50:	ee840793          	addi	a5,s0,-280
     f54:	fec40693          	addi	a3,s0,-20
    b[i] = 'x';
     f58:	07800713          	li	a4,120
     f5c:	00e78023          	sb	a4,0(a5)
  for(int i = 0; i < MAXPATH; i++)
     f60:	0785                	addi	a5,a5,1
     f62:	fed79de3          	bne	a5,a3,f5c <copyinstr2+0x14>
  b[MAXPATH] = '\0';
     f66:	fe040623          	sb	zero,-20(s0)
  int ret = remove(b);
     f6a:	ee840513          	addi	a0,s0,-280
     f6e:	00004097          	auipc	ra,0x4
     f72:	ac6080e7          	jalr	-1338(ra) # 4a34 <remove>
  if(ret != -1){
     f76:	57fd                	li	a5,-1
     f78:	0cf51663          	bne	a0,a5,1044 <copyinstr2+0xfc>
  int fd = open(b, O_CREATE | O_WRONLY);
     f7c:	20100593          	li	a1,513
     f80:	ee840513          	addi	a0,s0,-280
     f84:	00004097          	auipc	ra,0x4
     f88:	a46080e7          	jalr	-1466(ra) # 49ca <open>
  if(fd != -1){
     f8c:	57fd                	li	a5,-1
     f8e:	0cf51b63          	bne	a0,a5,1064 <copyinstr2+0x11c>
  char *args[] = { "xx", 0 };
     f92:	00005797          	auipc	a5,0x5
     f96:	1c678793          	addi	a5,a5,454 # 6158 <malloc+0x1366>
     f9a:	ecf43c23          	sd	a5,-296(s0)
     f9e:	ee043023          	sd	zero,-288(s0)
  ret = exec(b, args);
     fa2:	ed840593          	addi	a1,s0,-296
     fa6:	ee840513          	addi	a0,s0,-280
     faa:	00004097          	auipc	ra,0x4
     fae:	a18080e7          	jalr	-1512(ra) # 49c2 <exec>
  if(ret != -1){
     fb2:	57fd                	li	a5,-1
     fb4:	0cf51863          	bne	a0,a5,1084 <copyinstr2+0x13c>
  int pid = fork();
     fb8:	00004097          	auipc	ra,0x4
     fbc:	9c6080e7          	jalr	-1594(ra) # 497e <fork>
  if(pid < 0){
     fc0:	0e054263          	bltz	a0,10a4 <copyinstr2+0x15c>
  if(pid == 0){
     fc4:	10051363          	bnez	a0,10ca <copyinstr2+0x182>
     fc8:	00007797          	auipc	a5,0x7
     fcc:	2c078793          	addi	a5,a5,704 # 8288 <big.0>
     fd0:	00008697          	auipc	a3,0x8
     fd4:	2b868693          	addi	a3,a3,696 # 9288 <__global_pointer$+0x908>
      big[i] = 'x';
     fd8:	07800713          	li	a4,120
     fdc:	00e78023          	sb	a4,0(a5)
    for(int i = 0; i < PGSIZE; i++)
     fe0:	0785                	addi	a5,a5,1
     fe2:	fed79de3          	bne	a5,a3,fdc <copyinstr2+0x94>
    big[PGSIZE] = '\0';
     fe6:	00008797          	auipc	a5,0x8
     fea:	2a078123          	sb	zero,674(a5) # 9288 <__global_pointer$+0x908>
    char *args2[] = { big, big, big, 0 };
     fee:	00007797          	auipc	a5,0x7
     ff2:	e2a78793          	addi	a5,a5,-470 # 7e18 <__DATA_BEGIN__>
     ff6:	6390                	ld	a2,0(a5)
     ff8:	6794                	ld	a3,8(a5)
     ffa:	6b98                	ld	a4,16(a5)
     ffc:	6f9c                	ld	a5,24(a5)
     ffe:	eac43823          	sd	a2,-336(s0)
    1002:	ead43c23          	sd	a3,-328(s0)
    1006:	ece43023          	sd	a4,-320(s0)
    100a:	ecf43423          	sd	a5,-312(s0)
    ret = exec("echo", args2);
    100e:	eb040593          	addi	a1,s0,-336
    1012:	00004517          	auipc	a0,0x4
    1016:	f5650513          	addi	a0,a0,-170 # 4f68 <malloc+0x176>
    101a:	00004097          	auipc	ra,0x4
    101e:	9a8080e7          	jalr	-1624(ra) # 49c2 <exec>
    if(ret != -1){
    1022:	57fd                	li	a5,-1
    1024:	08f50d63          	beq	a0,a5,10be <copyinstr2+0x176>
      printf("exec(echo, BIG) returned %d, not -1\n", fd);
    1028:	55fd                	li	a1,-1
    102a:	00004517          	auipc	a0,0x4
    102e:	57650513          	addi	a0,a0,1398 # 55a0 <malloc+0x7ae>
    1032:	00004097          	auipc	ra,0x4
    1036:	d08080e7          	jalr	-760(ra) # 4d3a <printf>
      exit(1);
    103a:	4505                	li	a0,1
    103c:	00004097          	auipc	ra,0x4
    1040:	94a080e7          	jalr	-1718(ra) # 4986 <exit>
    printf("remove(%s) returned %d, not -1\n", b, ret);
    1044:	862a                	mv	a2,a0
    1046:	ee840593          	addi	a1,s0,-280
    104a:	00004517          	auipc	a0,0x4
    104e:	4f650513          	addi	a0,a0,1270 # 5540 <malloc+0x74e>
    1052:	00004097          	auipc	ra,0x4
    1056:	ce8080e7          	jalr	-792(ra) # 4d3a <printf>
    exit(1);
    105a:	4505                	li	a0,1
    105c:	00004097          	auipc	ra,0x4
    1060:	92a080e7          	jalr	-1750(ra) # 4986 <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    1064:	862a                	mv	a2,a0
    1066:	ee840593          	addi	a1,s0,-280
    106a:	00004517          	auipc	a0,0x4
    106e:	4f650513          	addi	a0,a0,1270 # 5560 <malloc+0x76e>
    1072:	00004097          	auipc	ra,0x4
    1076:	cc8080e7          	jalr	-824(ra) # 4d3a <printf>
    exit(1);
    107a:	4505                	li	a0,1
    107c:	00004097          	auipc	ra,0x4
    1080:	90a080e7          	jalr	-1782(ra) # 4986 <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    1084:	567d                	li	a2,-1
    1086:	ee840593          	addi	a1,s0,-280
    108a:	00004517          	auipc	a0,0x4
    108e:	4f650513          	addi	a0,a0,1270 # 5580 <malloc+0x78e>
    1092:	00004097          	auipc	ra,0x4
    1096:	ca8080e7          	jalr	-856(ra) # 4d3a <printf>
    exit(1);
    109a:	4505                	li	a0,1
    109c:	00004097          	auipc	ra,0x4
    10a0:	8ea080e7          	jalr	-1814(ra) # 4986 <exit>
    printf("fork failed\n");
    10a4:	00005517          	auipc	a0,0x5
    10a8:	8d450513          	addi	a0,a0,-1836 # 5978 <malloc+0xb86>
    10ac:	00004097          	auipc	ra,0x4
    10b0:	c8e080e7          	jalr	-882(ra) # 4d3a <printf>
    exit(1);
    10b4:	4505                	li	a0,1
    10b6:	00004097          	auipc	ra,0x4
    10ba:	8d0080e7          	jalr	-1840(ra) # 4986 <exit>
    exit(747); // OK
    10be:	2eb00513          	li	a0,747
    10c2:	00004097          	auipc	ra,0x4
    10c6:	8c4080e7          	jalr	-1852(ra) # 4986 <exit>
  int st = 0;
    10ca:	ec042a23          	sw	zero,-300(s0)
  wait(&st);
    10ce:	ed440513          	addi	a0,s0,-300
    10d2:	00004097          	auipc	ra,0x4
    10d6:	8be080e7          	jalr	-1858(ra) # 4990 <wait>
  if(st != 747){
    10da:	ed442703          	lw	a4,-300(s0)
    10de:	2eb00793          	li	a5,747
    10e2:	00f71663          	bne	a4,a5,10ee <copyinstr2+0x1a6>
}
    10e6:	60b6                	ld	ra,328(sp)
    10e8:	6416                	ld	s0,320(sp)
    10ea:	6171                	addi	sp,sp,336
    10ec:	8082                	ret
    printf("exec(echo, BIG) succeeded, should have failed\n");
    10ee:	00004517          	auipc	a0,0x4
    10f2:	4da50513          	addi	a0,a0,1242 # 55c8 <malloc+0x7d6>
    10f6:	00004097          	auipc	ra,0x4
    10fa:	c44080e7          	jalr	-956(ra) # 4d3a <printf>
    exit(1);
    10fe:	4505                	li	a0,1
    1100:	00004097          	auipc	ra,0x4
    1104:	886080e7          	jalr	-1914(ra) # 4986 <exit>

0000000000001108 <truncate3>:
{
    1108:	7159                	addi	sp,sp,-112
    110a:	f486                	sd	ra,104(sp)
    110c:	f0a2                	sd	s0,96(sp)
    110e:	e8ca                	sd	s2,80(sp)
    1110:	1880                	addi	s0,sp,112
    1112:	892a                	mv	s2,a0
  close(open("truncfile", O_CREATE|O_TRUNC|O_WRONLY));
    1114:	60100593          	li	a1,1537
    1118:	00004517          	auipc	a0,0x4
    111c:	ea850513          	addi	a0,a0,-344 # 4fc0 <malloc+0x1ce>
    1120:	00004097          	auipc	ra,0x4
    1124:	8aa080e7          	jalr	-1878(ra) # 49ca <open>
    1128:	00004097          	auipc	ra,0x4
    112c:	88a080e7          	jalr	-1910(ra) # 49b2 <close>
  pid = fork();
    1130:	00004097          	auipc	ra,0x4
    1134:	84e080e7          	jalr	-1970(ra) # 497e <fork>
  if(pid < 0){
    1138:	08054663          	bltz	a0,11c4 <truncate3+0xbc>
  if(pid == 0){
    113c:	e565                	bnez	a0,1224 <truncate3+0x11c>
    113e:	eca6                	sd	s1,88(sp)
    1140:	e4ce                	sd	s3,72(sp)
    1142:	e0d2                	sd	s4,64(sp)
    1144:	fc56                	sd	s5,56(sp)
    1146:	f85a                	sd	s6,48(sp)
    1148:	06400993          	li	s3,100
      int fd = open("truncfile", O_WRONLY);
    114c:	00004a17          	auipc	s4,0x4
    1150:	e74a0a13          	addi	s4,s4,-396 # 4fc0 <malloc+0x1ce>
      int n = write(fd, "1234567890", 10);
    1154:	00004a97          	auipc	s5,0x4
    1158:	4d4a8a93          	addi	s5,s5,1236 # 5628 <malloc+0x836>
      read(fd, buf, sizeof(buf));
    115c:	f9840b13          	addi	s6,s0,-104
      int fd = open("truncfile", O_WRONLY);
    1160:	4585                	li	a1,1
    1162:	8552                	mv	a0,s4
    1164:	00004097          	auipc	ra,0x4
    1168:	866080e7          	jalr	-1946(ra) # 49ca <open>
    116c:	84aa                	mv	s1,a0
      if(fd < 0){
    116e:	06054e63          	bltz	a0,11ea <truncate3+0xe2>
      int n = write(fd, "1234567890", 10);
    1172:	4629                	li	a2,10
    1174:	85d6                	mv	a1,s5
    1176:	00004097          	auipc	ra,0x4
    117a:	832080e7          	jalr	-1998(ra) # 49a8 <write>
      if(n != 10){
    117e:	47a9                	li	a5,10
    1180:	08f51363          	bne	a0,a5,1206 <truncate3+0xfe>
      close(fd);
    1184:	8526                	mv	a0,s1
    1186:	00004097          	auipc	ra,0x4
    118a:	82c080e7          	jalr	-2004(ra) # 49b2 <close>
      fd = open("truncfile", O_RDONLY);
    118e:	4581                	li	a1,0
    1190:	8552                	mv	a0,s4
    1192:	00004097          	auipc	ra,0x4
    1196:	838080e7          	jalr	-1992(ra) # 49ca <open>
    119a:	84aa                	mv	s1,a0
      read(fd, buf, sizeof(buf));
    119c:	02000613          	li	a2,32
    11a0:	85da                	mv	a1,s6
    11a2:	00003097          	auipc	ra,0x3
    11a6:	7fe080e7          	jalr	2046(ra) # 49a0 <read>
      close(fd);
    11aa:	8526                	mv	a0,s1
    11ac:	00004097          	auipc	ra,0x4
    11b0:	806080e7          	jalr	-2042(ra) # 49b2 <close>
    for(int i = 0; i < 100; i++){
    11b4:	39fd                	addiw	s3,s3,-1
    11b6:	fa0995e3          	bnez	s3,1160 <truncate3+0x58>
    exit(0);
    11ba:	4501                	li	a0,0
    11bc:	00003097          	auipc	ra,0x3
    11c0:	7ca080e7          	jalr	1994(ra) # 4986 <exit>
    11c4:	eca6                	sd	s1,88(sp)
    11c6:	e4ce                	sd	s3,72(sp)
    11c8:	e0d2                	sd	s4,64(sp)
    11ca:	fc56                	sd	s5,56(sp)
    11cc:	f85a                	sd	s6,48(sp)
    printf("%s: fork failed\n", s);
    11ce:	85ca                	mv	a1,s2
    11d0:	00004517          	auipc	a0,0x4
    11d4:	42850513          	addi	a0,a0,1064 # 55f8 <malloc+0x806>
    11d8:	00004097          	auipc	ra,0x4
    11dc:	b62080e7          	jalr	-1182(ra) # 4d3a <printf>
    exit(1);
    11e0:	4505                	li	a0,1
    11e2:	00003097          	auipc	ra,0x3
    11e6:	7a4080e7          	jalr	1956(ra) # 4986 <exit>
        printf("%s: open failed\n", s);
    11ea:	85ca                	mv	a1,s2
    11ec:	00004517          	auipc	a0,0x4
    11f0:	42450513          	addi	a0,a0,1060 # 5610 <malloc+0x81e>
    11f4:	00004097          	auipc	ra,0x4
    11f8:	b46080e7          	jalr	-1210(ra) # 4d3a <printf>
        exit(1);
    11fc:	4505                	li	a0,1
    11fe:	00003097          	auipc	ra,0x3
    1202:	788080e7          	jalr	1928(ra) # 4986 <exit>
        printf("%s: write got %d, expected 10\n", s, n);
    1206:	862a                	mv	a2,a0
    1208:	85ca                	mv	a1,s2
    120a:	00004517          	auipc	a0,0x4
    120e:	42e50513          	addi	a0,a0,1070 # 5638 <malloc+0x846>
    1212:	00004097          	auipc	ra,0x4
    1216:	b28080e7          	jalr	-1240(ra) # 4d3a <printf>
        exit(1);
    121a:	4505                	li	a0,1
    121c:	00003097          	auipc	ra,0x3
    1220:	76a080e7          	jalr	1898(ra) # 4986 <exit>
    1224:	eca6                	sd	s1,88(sp)
    1226:	e4ce                	sd	s3,72(sp)
    1228:	e0d2                	sd	s4,64(sp)
    122a:	fc56                	sd	s5,56(sp)
    122c:	f85a                	sd	s6,48(sp)
    122e:	09600993          	li	s3,150
    int fd = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
    1232:	00004a17          	auipc	s4,0x4
    1236:	d8ea0a13          	addi	s4,s4,-626 # 4fc0 <malloc+0x1ce>
    int n = write(fd, "xxx", 3);
    123a:	00004a97          	auipc	s5,0x4
    123e:	41ea8a93          	addi	s5,s5,1054 # 5658 <malloc+0x866>
    int fd = open("truncfile", O_CREATE|O_WRONLY|O_TRUNC);
    1242:	60100593          	li	a1,1537
    1246:	8552                	mv	a0,s4
    1248:	00003097          	auipc	ra,0x3
    124c:	782080e7          	jalr	1922(ra) # 49ca <open>
    1250:	84aa                	mv	s1,a0
    if(fd < 0){
    1252:	04054763          	bltz	a0,12a0 <truncate3+0x198>
    int n = write(fd, "xxx", 3);
    1256:	460d                	li	a2,3
    1258:	85d6                	mv	a1,s5
    125a:	00003097          	auipc	ra,0x3
    125e:	74e080e7          	jalr	1870(ra) # 49a8 <write>
    if(n != 3){
    1262:	478d                	li	a5,3
    1264:	04f51c63          	bne	a0,a5,12bc <truncate3+0x1b4>
    close(fd);
    1268:	8526                	mv	a0,s1
    126a:	00003097          	auipc	ra,0x3
    126e:	748080e7          	jalr	1864(ra) # 49b2 <close>
  for(int i = 0; i < 150; i++){
    1272:	39fd                	addiw	s3,s3,-1
    1274:	fc0997e3          	bnez	s3,1242 <truncate3+0x13a>
  wait(&xstatus);
    1278:	fbc40513          	addi	a0,s0,-68
    127c:	00003097          	auipc	ra,0x3
    1280:	714080e7          	jalr	1812(ra) # 4990 <wait>
  remove("truncfile");
    1284:	00004517          	auipc	a0,0x4
    1288:	d3c50513          	addi	a0,a0,-708 # 4fc0 <malloc+0x1ce>
    128c:	00003097          	auipc	ra,0x3
    1290:	7a8080e7          	jalr	1960(ra) # 4a34 <remove>
  exit(xstatus);
    1294:	fbc42503          	lw	a0,-68(s0)
    1298:	00003097          	auipc	ra,0x3
    129c:	6ee080e7          	jalr	1774(ra) # 4986 <exit>
      printf("%s: open failed\n", s);
    12a0:	85ca                	mv	a1,s2
    12a2:	00004517          	auipc	a0,0x4
    12a6:	36e50513          	addi	a0,a0,878 # 5610 <malloc+0x81e>
    12aa:	00004097          	auipc	ra,0x4
    12ae:	a90080e7          	jalr	-1392(ra) # 4d3a <printf>
      exit(1);
    12b2:	4505                	li	a0,1
    12b4:	00003097          	auipc	ra,0x3
    12b8:	6d2080e7          	jalr	1746(ra) # 4986 <exit>
      printf("%s: write got %d, expected 3\n", s, n);
    12bc:	862a                	mv	a2,a0
    12be:	85ca                	mv	a1,s2
    12c0:	00004517          	auipc	a0,0x4
    12c4:	3a050513          	addi	a0,a0,928 # 5660 <malloc+0x86e>
    12c8:	00004097          	auipc	ra,0x4
    12cc:	a72080e7          	jalr	-1422(ra) # 4d3a <printf>
      exit(1);
    12d0:	4505                	li	a0,1
    12d2:	00003097          	auipc	ra,0x3
    12d6:	6b4080e7          	jalr	1716(ra) # 4986 <exit>

00000000000012da <exectest>:
{
    12da:	715d                	addi	sp,sp,-80
    12dc:	e486                	sd	ra,72(sp)
    12de:	e0a2                	sd	s0,64(sp)
    12e0:	f84a                	sd	s2,48(sp)
    12e2:	0880                	addi	s0,sp,80
    12e4:	892a                	mv	s2,a0
  char *echoargv[] = { "echo", "OK", 0 };
    12e6:	00004797          	auipc	a5,0x4
    12ea:	c8278793          	addi	a5,a5,-894 # 4f68 <malloc+0x176>
    12ee:	fcf43023          	sd	a5,-64(s0)
    12f2:	00004797          	auipc	a5,0x4
    12f6:	38e78793          	addi	a5,a5,910 # 5680 <malloc+0x88e>
    12fa:	fcf43423          	sd	a5,-56(s0)
    12fe:	fc043823          	sd	zero,-48(s0)
  remove("echo-ok");
    1302:	00004517          	auipc	a0,0x4
    1306:	38650513          	addi	a0,a0,902 # 5688 <malloc+0x896>
    130a:	00003097          	auipc	ra,0x3
    130e:	72a080e7          	jalr	1834(ra) # 4a34 <remove>
  pid = fork();
    1312:	00003097          	auipc	ra,0x3
    1316:	66c080e7          	jalr	1644(ra) # 497e <fork>
  if(pid < 0) {
    131a:	04054763          	bltz	a0,1368 <exectest+0x8e>
    131e:	fc26                	sd	s1,56(sp)
    1320:	84aa                	mv	s1,a0
  if(pid == 0) {
    1322:	ed41                	bnez	a0,13ba <exectest+0xe0>
    close(1);
    1324:	4505                	li	a0,1
    1326:	00003097          	auipc	ra,0x3
    132a:	68c080e7          	jalr	1676(ra) # 49b2 <close>
    fd = open("echo-ok", O_CREATE|O_WRONLY);
    132e:	20100593          	li	a1,513
    1332:	00004517          	auipc	a0,0x4
    1336:	35650513          	addi	a0,a0,854 # 5688 <malloc+0x896>
    133a:	00003097          	auipc	ra,0x3
    133e:	690080e7          	jalr	1680(ra) # 49ca <open>
    if(fd < 0) {
    1342:	04054263          	bltz	a0,1386 <exectest+0xac>
    if(fd != 1) {
    1346:	4785                	li	a5,1
    1348:	04f50d63          	beq	a0,a5,13a2 <exectest+0xc8>
      printf("%s: wrong fd\n", s);
    134c:	85ca                	mv	a1,s2
    134e:	00004517          	auipc	a0,0x4
    1352:	35a50513          	addi	a0,a0,858 # 56a8 <malloc+0x8b6>
    1356:	00004097          	auipc	ra,0x4
    135a:	9e4080e7          	jalr	-1564(ra) # 4d3a <printf>
      exit(1);
    135e:	4505                	li	a0,1
    1360:	00003097          	auipc	ra,0x3
    1364:	626080e7          	jalr	1574(ra) # 4986 <exit>
    1368:	fc26                	sd	s1,56(sp)
     printf("%s: fork failed\n", s);
    136a:	85ca                	mv	a1,s2
    136c:	00004517          	auipc	a0,0x4
    1370:	28c50513          	addi	a0,a0,652 # 55f8 <malloc+0x806>
    1374:	00004097          	auipc	ra,0x4
    1378:	9c6080e7          	jalr	-1594(ra) # 4d3a <printf>
     exit(1);
    137c:	4505                	li	a0,1
    137e:	00003097          	auipc	ra,0x3
    1382:	608080e7          	jalr	1544(ra) # 4986 <exit>
      printf("%s: create failed\n", s);
    1386:	85ca                	mv	a1,s2
    1388:	00004517          	auipc	a0,0x4
    138c:	30850513          	addi	a0,a0,776 # 5690 <malloc+0x89e>
    1390:	00004097          	auipc	ra,0x4
    1394:	9aa080e7          	jalr	-1622(ra) # 4d3a <printf>
      exit(1);
    1398:	4505                	li	a0,1
    139a:	00003097          	auipc	ra,0x3
    139e:	5ec080e7          	jalr	1516(ra) # 4986 <exit>
    if(exec("echo", echoargv) < 0){
    13a2:	fc040593          	addi	a1,s0,-64
    13a6:	00004517          	auipc	a0,0x4
    13aa:	bc250513          	addi	a0,a0,-1086 # 4f68 <malloc+0x176>
    13ae:	00003097          	auipc	ra,0x3
    13b2:	614080e7          	jalr	1556(ra) # 49c2 <exec>
    13b6:	02054163          	bltz	a0,13d8 <exectest+0xfe>
  if (wait(&xstatus) != pid) {
    13ba:	fdc40513          	addi	a0,s0,-36
    13be:	00003097          	auipc	ra,0x3
    13c2:	5d2080e7          	jalr	1490(ra) # 4990 <wait>
    13c6:	02951763          	bne	a0,s1,13f4 <exectest+0x11a>
  if(xstatus != 0)
    13ca:	fdc42503          	lw	a0,-36(s0)
    13ce:	cd0d                	beqz	a0,1408 <exectest+0x12e>
    exit(xstatus);
    13d0:	00003097          	auipc	ra,0x3
    13d4:	5b6080e7          	jalr	1462(ra) # 4986 <exit>
      printf("%s: exec echo failed\n", s);
    13d8:	85ca                	mv	a1,s2
    13da:	00004517          	auipc	a0,0x4
    13de:	2de50513          	addi	a0,a0,734 # 56b8 <malloc+0x8c6>
    13e2:	00004097          	auipc	ra,0x4
    13e6:	958080e7          	jalr	-1704(ra) # 4d3a <printf>
      exit(1);
    13ea:	4505                	li	a0,1
    13ec:	00003097          	auipc	ra,0x3
    13f0:	59a080e7          	jalr	1434(ra) # 4986 <exit>
    printf("%s: wait failed!\n", s);
    13f4:	85ca                	mv	a1,s2
    13f6:	00004517          	auipc	a0,0x4
    13fa:	2da50513          	addi	a0,a0,730 # 56d0 <malloc+0x8de>
    13fe:	00004097          	auipc	ra,0x4
    1402:	93c080e7          	jalr	-1732(ra) # 4d3a <printf>
    1406:	b7d1                	j	13ca <exectest+0xf0>
  fd = open("echo-ok", O_RDONLY);
    1408:	4581                	li	a1,0
    140a:	00004517          	auipc	a0,0x4
    140e:	27e50513          	addi	a0,a0,638 # 5688 <malloc+0x896>
    1412:	00003097          	auipc	ra,0x3
    1416:	5b8080e7          	jalr	1464(ra) # 49ca <open>
  if(fd < 0) {
    141a:	02054a63          	bltz	a0,144e <exectest+0x174>
  if (read(fd, buf, 2) != 2) {
    141e:	4609                	li	a2,2
    1420:	fb840593          	addi	a1,s0,-72
    1424:	00003097          	auipc	ra,0x3
    1428:	57c080e7          	jalr	1404(ra) # 49a0 <read>
    142c:	4789                	li	a5,2
    142e:	02f50e63          	beq	a0,a5,146a <exectest+0x190>
    printf("%s: read failed\n", s);
    1432:	85ca                	mv	a1,s2
    1434:	00004517          	auipc	a0,0x4
    1438:	f0450513          	addi	a0,a0,-252 # 5338 <malloc+0x546>
    143c:	00004097          	auipc	ra,0x4
    1440:	8fe080e7          	jalr	-1794(ra) # 4d3a <printf>
    exit(1);
    1444:	4505                	li	a0,1
    1446:	00003097          	auipc	ra,0x3
    144a:	540080e7          	jalr	1344(ra) # 4986 <exit>
    printf("%s: open failed\n", s);
    144e:	85ca                	mv	a1,s2
    1450:	00004517          	auipc	a0,0x4
    1454:	1c050513          	addi	a0,a0,448 # 5610 <malloc+0x81e>
    1458:	00004097          	auipc	ra,0x4
    145c:	8e2080e7          	jalr	-1822(ra) # 4d3a <printf>
    exit(1);
    1460:	4505                	li	a0,1
    1462:	00003097          	auipc	ra,0x3
    1466:	524080e7          	jalr	1316(ra) # 4986 <exit>
  remove("echo-ok");
    146a:	00004517          	auipc	a0,0x4
    146e:	21e50513          	addi	a0,a0,542 # 5688 <malloc+0x896>
    1472:	00003097          	auipc	ra,0x3
    1476:	5c2080e7          	jalr	1474(ra) # 4a34 <remove>
  if(buf[0] == 'O' && buf[1] == 'K')
    147a:	fb844703          	lbu	a4,-72(s0)
    147e:	04f00793          	li	a5,79
    1482:	00f71863          	bne	a4,a5,1492 <exectest+0x1b8>
    1486:	fb944703          	lbu	a4,-71(s0)
    148a:	04b00793          	li	a5,75
    148e:	02f70063          	beq	a4,a5,14ae <exectest+0x1d4>
    printf("%s: wrong output\n", s);
    1492:	85ca                	mv	a1,s2
    1494:	00004517          	auipc	a0,0x4
    1498:	25450513          	addi	a0,a0,596 # 56e8 <malloc+0x8f6>
    149c:	00004097          	auipc	ra,0x4
    14a0:	89e080e7          	jalr	-1890(ra) # 4d3a <printf>
    exit(1);
    14a4:	4505                	li	a0,1
    14a6:	00003097          	auipc	ra,0x3
    14aa:	4e0080e7          	jalr	1248(ra) # 4986 <exit>
    exit(0);
    14ae:	4501                	li	a0,0
    14b0:	00003097          	auipc	ra,0x3
    14b4:	4d6080e7          	jalr	1238(ra) # 4986 <exit>

00000000000014b8 <pipe1>:
{
    14b8:	711d                	addi	sp,sp,-96
    14ba:	ec86                	sd	ra,88(sp)
    14bc:	e8a2                	sd	s0,80(sp)
    14be:	fc4e                	sd	s3,56(sp)
    14c0:	1080                	addi	s0,sp,96
    14c2:	89aa                	mv	s3,a0
  if(pipe(fds) != 0){
    14c4:	fa840513          	addi	a0,s0,-88
    14c8:	00003097          	auipc	ra,0x3
    14cc:	4d0080e7          	jalr	1232(ra) # 4998 <pipe>
    14d0:	e149                	bnez	a0,1552 <pipe1+0x9a>
    14d2:	e4a6                	sd	s1,72(sp)
    14d4:	f852                	sd	s4,48(sp)
    14d6:	84aa                	mv	s1,a0
  pid = fork();
    14d8:	00003097          	auipc	ra,0x3
    14dc:	4a6080e7          	jalr	1190(ra) # 497e <fork>
    14e0:	8a2a                	mv	s4,a0
  if(pid == 0){
    14e2:	cd41                	beqz	a0,157a <pipe1+0xc2>
  } else if(pid > 0){
    14e4:	18a05d63          	blez	a0,167e <pipe1+0x1c6>
    14e8:	e0ca                	sd	s2,64(sp)
    14ea:	f456                	sd	s5,40(sp)
    close(fds[1]);
    14ec:	fac42503          	lw	a0,-84(s0)
    14f0:	00003097          	auipc	ra,0x3
    14f4:	4c2080e7          	jalr	1218(ra) # 49b2 <close>
    total = 0;
    14f8:	8a26                	mv	s4,s1
    cc = 1;
    14fa:	4905                	li	s2,1
    while((n = read(fds[0], buf, cc)) > 0){
    14fc:	0000aa97          	auipc	s5,0xa
    1500:	4a4a8a93          	addi	s5,s5,1188 # b9a0 <buf>
    1504:	864a                	mv	a2,s2
    1506:	85d6                	mv	a1,s5
    1508:	fa842503          	lw	a0,-88(s0)
    150c:	00003097          	auipc	ra,0x3
    1510:	494080e7          	jalr	1172(ra) # 49a0 <read>
    1514:	10a05c63          	blez	a0,162c <pipe1+0x174>
      for(i = 0; i < n; i++){
    1518:	0000a717          	auipc	a4,0xa
    151c:	48870713          	addi	a4,a4,1160 # b9a0 <buf>
    1520:	00a4863b          	addw	a2,s1,a0
        if((buf[i] & 0xff) != (seq++ & 0xff)){
    1524:	00074683          	lbu	a3,0(a4)
    1528:	0ff4f793          	zext.b	a5,s1
    152c:	2485                	addiw	s1,s1,1
    152e:	0cf69d63          	bne	a3,a5,1608 <pipe1+0x150>
      for(i = 0; i < n; i++){
    1532:	0705                	addi	a4,a4,1
    1534:	fec498e3          	bne	s1,a2,1524 <pipe1+0x6c>
      total += n;
    1538:	00aa0a3b          	addw	s4,s4,a0
      cc = cc * 2;
    153c:	0019179b          	slliw	a5,s2,0x1
    1540:	0007891b          	sext.w	s2,a5
      if(cc > sizeof(buf))
    1544:	6709                	lui	a4,0x2
    1546:	80070713          	addi	a4,a4,-2048 # 1800 <forkfork+0xa>
    154a:	fb277de3          	bgeu	a4,s2,1504 <pipe1+0x4c>
        cc = sizeof(buf);
    154e:	893a                	mv	s2,a4
    1550:	bf55                	j	1504 <pipe1+0x4c>
    1552:	e4a6                	sd	s1,72(sp)
    1554:	e0ca                	sd	s2,64(sp)
    1556:	f852                	sd	s4,48(sp)
    1558:	f456                	sd	s5,40(sp)
    155a:	f05a                	sd	s6,32(sp)
    155c:	ec5e                	sd	s7,24(sp)
    printf("%s: pipe() failed\n", s);
    155e:	85ce                	mv	a1,s3
    1560:	00004517          	auipc	a0,0x4
    1564:	1a050513          	addi	a0,a0,416 # 5700 <malloc+0x90e>
    1568:	00003097          	auipc	ra,0x3
    156c:	7d2080e7          	jalr	2002(ra) # 4d3a <printf>
    exit(1);
    1570:	4505                	li	a0,1
    1572:	00003097          	auipc	ra,0x3
    1576:	414080e7          	jalr	1044(ra) # 4986 <exit>
    157a:	e0ca                	sd	s2,64(sp)
    157c:	f456                	sd	s5,40(sp)
    157e:	f05a                	sd	s6,32(sp)
    1580:	ec5e                	sd	s7,24(sp)
    close(fds[0]);
    1582:	fa842503          	lw	a0,-88(s0)
    1586:	00003097          	auipc	ra,0x3
    158a:	42c080e7          	jalr	1068(ra) # 49b2 <close>
    for(n = 0; n < N; n++){
    158e:	0000ab17          	auipc	s6,0xa
    1592:	412b0b13          	addi	s6,s6,1042 # b9a0 <buf>
    1596:	416004bb          	negw	s1,s6
    159a:	0ff4f493          	zext.b	s1,s1
    159e:	409b0913          	addi	s2,s6,1033
      if(write(fds[1], buf, SZ) != SZ){
    15a2:	8bda                	mv	s7,s6
    for(n = 0; n < N; n++){
    15a4:	6a85                	lui	s5,0x1
    15a6:	42da8a93          	addi	s5,s5,1069 # 142d <exectest+0x153>
{
    15aa:	87da                	mv	a5,s6
        buf[i] = seq++;
    15ac:	0097873b          	addw	a4,a5,s1
    15b0:	00e78023          	sb	a4,0(a5)
      for(i = 0; i < SZ; i++)
    15b4:	0785                	addi	a5,a5,1
    15b6:	ff279be3          	bne	a5,s2,15ac <pipe1+0xf4>
    15ba:	409a0a1b          	addiw	s4,s4,1033
      if(write(fds[1], buf, SZ) != SZ){
    15be:	40900613          	li	a2,1033
    15c2:	85de                	mv	a1,s7
    15c4:	fac42503          	lw	a0,-84(s0)
    15c8:	00003097          	auipc	ra,0x3
    15cc:	3e0080e7          	jalr	992(ra) # 49a8 <write>
    15d0:	40900793          	li	a5,1033
    15d4:	00f51c63          	bne	a0,a5,15ec <pipe1+0x134>
    for(n = 0; n < N; n++){
    15d8:	24a5                	addiw	s1,s1,9
    15da:	0ff4f493          	zext.b	s1,s1
    15de:	fd5a16e3          	bne	s4,s5,15aa <pipe1+0xf2>
    exit(0);
    15e2:	4501                	li	a0,0
    15e4:	00003097          	auipc	ra,0x3
    15e8:	3a2080e7          	jalr	930(ra) # 4986 <exit>
        printf("%s: pipe1 oops 1\n", s);
    15ec:	85ce                	mv	a1,s3
    15ee:	00004517          	auipc	a0,0x4
    15f2:	12a50513          	addi	a0,a0,298 # 5718 <malloc+0x926>
    15f6:	00003097          	auipc	ra,0x3
    15fa:	744080e7          	jalr	1860(ra) # 4d3a <printf>
        exit(1);
    15fe:	4505                	li	a0,1
    1600:	00003097          	auipc	ra,0x3
    1604:	386080e7          	jalr	902(ra) # 4986 <exit>
          printf("%s: pipe1 oops 2\n", s);
    1608:	85ce                	mv	a1,s3
    160a:	00004517          	auipc	a0,0x4
    160e:	12650513          	addi	a0,a0,294 # 5730 <malloc+0x93e>
    1612:	00003097          	auipc	ra,0x3
    1616:	728080e7          	jalr	1832(ra) # 4d3a <printf>
          return;
    161a:	64a6                	ld	s1,72(sp)
    161c:	6906                	ld	s2,64(sp)
    161e:	7a42                	ld	s4,48(sp)
    1620:	7aa2                	ld	s5,40(sp)
}
    1622:	60e6                	ld	ra,88(sp)
    1624:	6446                	ld	s0,80(sp)
    1626:	79e2                	ld	s3,56(sp)
    1628:	6125                	addi	sp,sp,96
    162a:	8082                	ret
    if(total != N * SZ){
    162c:	6785                	lui	a5,0x1
    162e:	42d78793          	addi	a5,a5,1069 # 142d <exectest+0x153>
    1632:	02fa0263          	beq	s4,a5,1656 <pipe1+0x19e>
    1636:	f05a                	sd	s6,32(sp)
    1638:	ec5e                	sd	s7,24(sp)
      printf("%s: pipe1 oops 3 total %d\n", total);
    163a:	85d2                	mv	a1,s4
    163c:	00004517          	auipc	a0,0x4
    1640:	10c50513          	addi	a0,a0,268 # 5748 <malloc+0x956>
    1644:	00003097          	auipc	ra,0x3
    1648:	6f6080e7          	jalr	1782(ra) # 4d3a <printf>
      exit(1);
    164c:	4505                	li	a0,1
    164e:	00003097          	auipc	ra,0x3
    1652:	338080e7          	jalr	824(ra) # 4986 <exit>
    1656:	f05a                	sd	s6,32(sp)
    1658:	ec5e                	sd	s7,24(sp)
    close(fds[0]);
    165a:	fa842503          	lw	a0,-88(s0)
    165e:	00003097          	auipc	ra,0x3
    1662:	354080e7          	jalr	852(ra) # 49b2 <close>
    wait(&xstatus);
    1666:	fa440513          	addi	a0,s0,-92
    166a:	00003097          	auipc	ra,0x3
    166e:	326080e7          	jalr	806(ra) # 4990 <wait>
    exit(xstatus);
    1672:	fa442503          	lw	a0,-92(s0)
    1676:	00003097          	auipc	ra,0x3
    167a:	310080e7          	jalr	784(ra) # 4986 <exit>
    167e:	e0ca                	sd	s2,64(sp)
    1680:	f456                	sd	s5,40(sp)
    1682:	f05a                	sd	s6,32(sp)
    1684:	ec5e                	sd	s7,24(sp)
    printf("%s: fork() failed\n", s);
    1686:	85ce                	mv	a1,s3
    1688:	00004517          	auipc	a0,0x4
    168c:	0e050513          	addi	a0,a0,224 # 5768 <malloc+0x976>
    1690:	00003097          	auipc	ra,0x3
    1694:	6aa080e7          	jalr	1706(ra) # 4d3a <printf>
    exit(1);
    1698:	4505                	li	a0,1
    169a:	00003097          	auipc	ra,0x3
    169e:	2ec080e7          	jalr	748(ra) # 4986 <exit>

00000000000016a2 <exitwait>:
{
    16a2:	715d                	addi	sp,sp,-80
    16a4:	e486                	sd	ra,72(sp)
    16a6:	e0a2                	sd	s0,64(sp)
    16a8:	fc26                	sd	s1,56(sp)
    16aa:	f84a                	sd	s2,48(sp)
    16ac:	f44e                	sd	s3,40(sp)
    16ae:	f052                	sd	s4,32(sp)
    16b0:	ec56                	sd	s5,24(sp)
    16b2:	0880                	addi	s0,sp,80
    16b4:	8aaa                	mv	s5,a0
  for(i = 0; i < 100; i++){
    16b6:	4901                	li	s2,0
      if(wait(&xstate) != pid){
    16b8:	fbc40993          	addi	s3,s0,-68
  for(i = 0; i < 100; i++){
    16bc:	06400a13          	li	s4,100
    pid = fork();
    16c0:	00003097          	auipc	ra,0x3
    16c4:	2be080e7          	jalr	702(ra) # 497e <fork>
    16c8:	84aa                	mv	s1,a0
    if(pid < 0){
    16ca:	02054a63          	bltz	a0,16fe <exitwait+0x5c>
    if(pid){
    16ce:	c151                	beqz	a0,1752 <exitwait+0xb0>
      if(wait(&xstate) != pid){
    16d0:	854e                	mv	a0,s3
    16d2:	00003097          	auipc	ra,0x3
    16d6:	2be080e7          	jalr	702(ra) # 4990 <wait>
    16da:	04951063          	bne	a0,s1,171a <exitwait+0x78>
      if(i != xstate) {
    16de:	fbc42783          	lw	a5,-68(s0)
    16e2:	05279a63          	bne	a5,s2,1736 <exitwait+0x94>
  for(i = 0; i < 100; i++){
    16e6:	2905                	addiw	s2,s2,1
    16e8:	fd491ce3          	bne	s2,s4,16c0 <exitwait+0x1e>
}
    16ec:	60a6                	ld	ra,72(sp)
    16ee:	6406                	ld	s0,64(sp)
    16f0:	74e2                	ld	s1,56(sp)
    16f2:	7942                	ld	s2,48(sp)
    16f4:	79a2                	ld	s3,40(sp)
    16f6:	7a02                	ld	s4,32(sp)
    16f8:	6ae2                	ld	s5,24(sp)
    16fa:	6161                	addi	sp,sp,80
    16fc:	8082                	ret
      printf("%s: fork failed\n", s);
    16fe:	85d6                	mv	a1,s5
    1700:	00004517          	auipc	a0,0x4
    1704:	ef850513          	addi	a0,a0,-264 # 55f8 <malloc+0x806>
    1708:	00003097          	auipc	ra,0x3
    170c:	632080e7          	jalr	1586(ra) # 4d3a <printf>
      exit(1);
    1710:	4505                	li	a0,1
    1712:	00003097          	auipc	ra,0x3
    1716:	274080e7          	jalr	628(ra) # 4986 <exit>
        printf("%s: wait wrong pid\n", s);
    171a:	85d6                	mv	a1,s5
    171c:	00004517          	auipc	a0,0x4
    1720:	06450513          	addi	a0,a0,100 # 5780 <malloc+0x98e>
    1724:	00003097          	auipc	ra,0x3
    1728:	616080e7          	jalr	1558(ra) # 4d3a <printf>
        exit(1);
    172c:	4505                	li	a0,1
    172e:	00003097          	auipc	ra,0x3
    1732:	258080e7          	jalr	600(ra) # 4986 <exit>
        printf("%s: wait wrong exit status\n", s);
    1736:	85d6                	mv	a1,s5
    1738:	00004517          	auipc	a0,0x4
    173c:	06050513          	addi	a0,a0,96 # 5798 <malloc+0x9a6>
    1740:	00003097          	auipc	ra,0x3
    1744:	5fa080e7          	jalr	1530(ra) # 4d3a <printf>
        exit(1);
    1748:	4505                	li	a0,1
    174a:	00003097          	auipc	ra,0x3
    174e:	23c080e7          	jalr	572(ra) # 4986 <exit>
      exit(i);
    1752:	854a                	mv	a0,s2
    1754:	00003097          	auipc	ra,0x3
    1758:	232080e7          	jalr	562(ra) # 4986 <exit>

000000000000175c <twochildren>:
{
    175c:	1101                	addi	sp,sp,-32
    175e:	ec06                	sd	ra,24(sp)
    1760:	e822                	sd	s0,16(sp)
    1762:	e426                	sd	s1,8(sp)
    1764:	e04a                	sd	s2,0(sp)
    1766:	1000                	addi	s0,sp,32
    1768:	892a                	mv	s2,a0
    176a:	3e800493          	li	s1,1000
    int pid1 = fork();
    176e:	00003097          	auipc	ra,0x3
    1772:	210080e7          	jalr	528(ra) # 497e <fork>
    if(pid1 < 0){
    1776:	02054c63          	bltz	a0,17ae <twochildren+0x52>
    if(pid1 == 0){
    177a:	c921                	beqz	a0,17ca <twochildren+0x6e>
      int pid2 = fork();
    177c:	00003097          	auipc	ra,0x3
    1780:	202080e7          	jalr	514(ra) # 497e <fork>
      if(pid2 < 0){
    1784:	04054763          	bltz	a0,17d2 <twochildren+0x76>
      if(pid2 == 0){
    1788:	c13d                	beqz	a0,17ee <twochildren+0x92>
        wait(0);
    178a:	4501                	li	a0,0
    178c:	00003097          	auipc	ra,0x3
    1790:	204080e7          	jalr	516(ra) # 4990 <wait>
        wait(0);
    1794:	4501                	li	a0,0
    1796:	00003097          	auipc	ra,0x3
    179a:	1fa080e7          	jalr	506(ra) # 4990 <wait>
  for(int i = 0; i < 1000; i++){
    179e:	34fd                	addiw	s1,s1,-1
    17a0:	f4f9                	bnez	s1,176e <twochildren+0x12>
}
    17a2:	60e2                	ld	ra,24(sp)
    17a4:	6442                	ld	s0,16(sp)
    17a6:	64a2                	ld	s1,8(sp)
    17a8:	6902                	ld	s2,0(sp)
    17aa:	6105                	addi	sp,sp,32
    17ac:	8082                	ret
      printf("%s: fork failed\n", s);
    17ae:	85ca                	mv	a1,s2
    17b0:	00004517          	auipc	a0,0x4
    17b4:	e4850513          	addi	a0,a0,-440 # 55f8 <malloc+0x806>
    17b8:	00003097          	auipc	ra,0x3
    17bc:	582080e7          	jalr	1410(ra) # 4d3a <printf>
      exit(1);
    17c0:	4505                	li	a0,1
    17c2:	00003097          	auipc	ra,0x3
    17c6:	1c4080e7          	jalr	452(ra) # 4986 <exit>
      exit(0);
    17ca:	00003097          	auipc	ra,0x3
    17ce:	1bc080e7          	jalr	444(ra) # 4986 <exit>
        printf("%s: fork failed\n", s);
    17d2:	85ca                	mv	a1,s2
    17d4:	00004517          	auipc	a0,0x4
    17d8:	e2450513          	addi	a0,a0,-476 # 55f8 <malloc+0x806>
    17dc:	00003097          	auipc	ra,0x3
    17e0:	55e080e7          	jalr	1374(ra) # 4d3a <printf>
        exit(1);
    17e4:	4505                	li	a0,1
    17e6:	00003097          	auipc	ra,0x3
    17ea:	1a0080e7          	jalr	416(ra) # 4986 <exit>
        exit(0);
    17ee:	00003097          	auipc	ra,0x3
    17f2:	198080e7          	jalr	408(ra) # 4986 <exit>

00000000000017f6 <forkfork>:
{
    17f6:	7179                	addi	sp,sp,-48
    17f8:	f406                	sd	ra,40(sp)
    17fa:	f022                	sd	s0,32(sp)
    17fc:	ec26                	sd	s1,24(sp)
    17fe:	1800                	addi	s0,sp,48
    1800:	84aa                	mv	s1,a0
    int pid = fork();
    1802:	00003097          	auipc	ra,0x3
    1806:	17c080e7          	jalr	380(ra) # 497e <fork>
    if(pid < 0){
    180a:	04054163          	bltz	a0,184c <forkfork+0x56>
    if(pid == 0){
    180e:	cd29                	beqz	a0,1868 <forkfork+0x72>
    int pid = fork();
    1810:	00003097          	auipc	ra,0x3
    1814:	16e080e7          	jalr	366(ra) # 497e <fork>
    if(pid < 0){
    1818:	02054a63          	bltz	a0,184c <forkfork+0x56>
    if(pid == 0){
    181c:	c531                	beqz	a0,1868 <forkfork+0x72>
    wait(&xstatus);
    181e:	fdc40513          	addi	a0,s0,-36
    1822:	00003097          	auipc	ra,0x3
    1826:	16e080e7          	jalr	366(ra) # 4990 <wait>
    if(xstatus != 0) {
    182a:	fdc42783          	lw	a5,-36(s0)
    182e:	ebbd                	bnez	a5,18a4 <forkfork+0xae>
    wait(&xstatus);
    1830:	fdc40513          	addi	a0,s0,-36
    1834:	00003097          	auipc	ra,0x3
    1838:	15c080e7          	jalr	348(ra) # 4990 <wait>
    if(xstatus != 0) {
    183c:	fdc42783          	lw	a5,-36(s0)
    1840:	e3b5                	bnez	a5,18a4 <forkfork+0xae>
}
    1842:	70a2                	ld	ra,40(sp)
    1844:	7402                	ld	s0,32(sp)
    1846:	64e2                	ld	s1,24(sp)
    1848:	6145                	addi	sp,sp,48
    184a:	8082                	ret
      printf("%s: fork failed", s);
    184c:	85a6                	mv	a1,s1
    184e:	00004517          	auipc	a0,0x4
    1852:	f6a50513          	addi	a0,a0,-150 # 57b8 <malloc+0x9c6>
    1856:	00003097          	auipc	ra,0x3
    185a:	4e4080e7          	jalr	1252(ra) # 4d3a <printf>
      exit(1);
    185e:	4505                	li	a0,1
    1860:	00003097          	auipc	ra,0x3
    1864:	126080e7          	jalr	294(ra) # 4986 <exit>
{
    1868:	0c800493          	li	s1,200
        int pid1 = fork();
    186c:	00003097          	auipc	ra,0x3
    1870:	112080e7          	jalr	274(ra) # 497e <fork>
        if(pid1 < 0){
    1874:	00054f63          	bltz	a0,1892 <forkfork+0x9c>
        if(pid1 == 0){
    1878:	c115                	beqz	a0,189c <forkfork+0xa6>
        wait(0);
    187a:	4501                	li	a0,0
    187c:	00003097          	auipc	ra,0x3
    1880:	114080e7          	jalr	276(ra) # 4990 <wait>
      for(int j = 0; j < 200; j++){
    1884:	34fd                	addiw	s1,s1,-1
    1886:	f0fd                	bnez	s1,186c <forkfork+0x76>
      exit(0);
    1888:	4501                	li	a0,0
    188a:	00003097          	auipc	ra,0x3
    188e:	0fc080e7          	jalr	252(ra) # 4986 <exit>
          exit(1);
    1892:	4505                	li	a0,1
    1894:	00003097          	auipc	ra,0x3
    1898:	0f2080e7          	jalr	242(ra) # 4986 <exit>
          exit(0);
    189c:	00003097          	auipc	ra,0x3
    18a0:	0ea080e7          	jalr	234(ra) # 4986 <exit>
      printf("%s: fork in child failed", s);
    18a4:	85a6                	mv	a1,s1
    18a6:	00004517          	auipc	a0,0x4
    18aa:	f2250513          	addi	a0,a0,-222 # 57c8 <malloc+0x9d6>
    18ae:	00003097          	auipc	ra,0x3
    18b2:	48c080e7          	jalr	1164(ra) # 4d3a <printf>
      exit(1);
    18b6:	4505                	li	a0,1
    18b8:	00003097          	auipc	ra,0x3
    18bc:	0ce080e7          	jalr	206(ra) # 4986 <exit>

00000000000018c0 <reparent2>:
{
    18c0:	1101                	addi	sp,sp,-32
    18c2:	ec06                	sd	ra,24(sp)
    18c4:	e822                	sd	s0,16(sp)
    18c6:	e426                	sd	s1,8(sp)
    18c8:	1000                	addi	s0,sp,32
    18ca:	32000493          	li	s1,800
    int pid1 = fork();
    18ce:	00003097          	auipc	ra,0x3
    18d2:	0b0080e7          	jalr	176(ra) # 497e <fork>
    if(pid1 < 0){
    18d6:	00054f63          	bltz	a0,18f4 <reparent2+0x34>
    if(pid1 == 0){
    18da:	c915                	beqz	a0,190e <reparent2+0x4e>
    wait(0);
    18dc:	4501                	li	a0,0
    18de:	00003097          	auipc	ra,0x3
    18e2:	0b2080e7          	jalr	178(ra) # 4990 <wait>
  for(int i = 0; i < 800; i++){
    18e6:	34fd                	addiw	s1,s1,-1
    18e8:	f0fd                	bnez	s1,18ce <reparent2+0xe>
  exit(0);
    18ea:	4501                	li	a0,0
    18ec:	00003097          	auipc	ra,0x3
    18f0:	09a080e7          	jalr	154(ra) # 4986 <exit>
      printf("fork failed\n");
    18f4:	00004517          	auipc	a0,0x4
    18f8:	08450513          	addi	a0,a0,132 # 5978 <malloc+0xb86>
    18fc:	00003097          	auipc	ra,0x3
    1900:	43e080e7          	jalr	1086(ra) # 4d3a <printf>
      exit(1);
    1904:	4505                	li	a0,1
    1906:	00003097          	auipc	ra,0x3
    190a:	080080e7          	jalr	128(ra) # 4986 <exit>
      fork();
    190e:	00003097          	auipc	ra,0x3
    1912:	070080e7          	jalr	112(ra) # 497e <fork>
      fork();
    1916:	00003097          	auipc	ra,0x3
    191a:	068080e7          	jalr	104(ra) # 497e <fork>
      exit(0);
    191e:	4501                	li	a0,0
    1920:	00003097          	auipc	ra,0x3
    1924:	066080e7          	jalr	102(ra) # 4986 <exit>

0000000000001928 <forktest>:
{
    1928:	7179                	addi	sp,sp,-48
    192a:	f406                	sd	ra,40(sp)
    192c:	f022                	sd	s0,32(sp)
    192e:	ec26                	sd	s1,24(sp)
    1930:	e84a                	sd	s2,16(sp)
    1932:	e44e                	sd	s3,8(sp)
    1934:	1800                	addi	s0,sp,48
    1936:	89aa                	mv	s3,a0
  for(n=0; n<N; n++){
    1938:	4481                	li	s1,0
    193a:	3e800913          	li	s2,1000
    pid = fork();
    193e:	00003097          	auipc	ra,0x3
    1942:	040080e7          	jalr	64(ra) # 497e <fork>
    if(pid < 0)
    1946:	08054263          	bltz	a0,19ca <forktest+0xa2>
    if(pid == 0)
    194a:	c115                	beqz	a0,196e <forktest+0x46>
  for(n=0; n<N; n++){
    194c:	2485                	addiw	s1,s1,1
    194e:	ff2498e3          	bne	s1,s2,193e <forktest+0x16>
    printf("%s: fork claimed to work 1000 times!\n", s);
    1952:	85ce                	mv	a1,s3
    1954:	00004517          	auipc	a0,0x4
    1958:	edc50513          	addi	a0,a0,-292 # 5830 <malloc+0xa3e>
    195c:	00003097          	auipc	ra,0x3
    1960:	3de080e7          	jalr	990(ra) # 4d3a <printf>
    exit(1);
    1964:	4505                	li	a0,1
    1966:	00003097          	auipc	ra,0x3
    196a:	020080e7          	jalr	32(ra) # 4986 <exit>
      exit(0);
    196e:	00003097          	auipc	ra,0x3
    1972:	018080e7          	jalr	24(ra) # 4986 <exit>
    printf("%s: no fork at all!\n", s);
    1976:	85ce                	mv	a1,s3
    1978:	00004517          	auipc	a0,0x4
    197c:	e7050513          	addi	a0,a0,-400 # 57e8 <malloc+0x9f6>
    1980:	00003097          	auipc	ra,0x3
    1984:	3ba080e7          	jalr	954(ra) # 4d3a <printf>
    exit(1);
    1988:	4505                	li	a0,1
    198a:	00003097          	auipc	ra,0x3
    198e:	ffc080e7          	jalr	-4(ra) # 4986 <exit>
      printf("%s: wait stopped early\n", s);
    1992:	85ce                	mv	a1,s3
    1994:	00004517          	auipc	a0,0x4
    1998:	e6c50513          	addi	a0,a0,-404 # 5800 <malloc+0xa0e>
    199c:	00003097          	auipc	ra,0x3
    19a0:	39e080e7          	jalr	926(ra) # 4d3a <printf>
      exit(1);
    19a4:	4505                	li	a0,1
    19a6:	00003097          	auipc	ra,0x3
    19aa:	fe0080e7          	jalr	-32(ra) # 4986 <exit>
    printf("%s: wait got too many\n", s);
    19ae:	85ce                	mv	a1,s3
    19b0:	00004517          	auipc	a0,0x4
    19b4:	e6850513          	addi	a0,a0,-408 # 5818 <malloc+0xa26>
    19b8:	00003097          	auipc	ra,0x3
    19bc:	382080e7          	jalr	898(ra) # 4d3a <printf>
    exit(1);
    19c0:	4505                	li	a0,1
    19c2:	00003097          	auipc	ra,0x3
    19c6:	fc4080e7          	jalr	-60(ra) # 4986 <exit>
  if (n == 0) {
    19ca:	d4d5                	beqz	s1,1976 <forktest+0x4e>
  for(; n > 0; n--){
    19cc:	00905b63          	blez	s1,19e2 <forktest+0xba>
    if(wait(0) < 0){
    19d0:	4501                	li	a0,0
    19d2:	00003097          	auipc	ra,0x3
    19d6:	fbe080e7          	jalr	-66(ra) # 4990 <wait>
    19da:	fa054ce3          	bltz	a0,1992 <forktest+0x6a>
  for(; n > 0; n--){
    19de:	34fd                	addiw	s1,s1,-1
    19e0:	f8e5                	bnez	s1,19d0 <forktest+0xa8>
  if(wait(0) != -1){
    19e2:	4501                	li	a0,0
    19e4:	00003097          	auipc	ra,0x3
    19e8:	fac080e7          	jalr	-84(ra) # 4990 <wait>
    19ec:	57fd                	li	a5,-1
    19ee:	fcf510e3          	bne	a0,a5,19ae <forktest+0x86>
}
    19f2:	70a2                	ld	ra,40(sp)
    19f4:	7402                	ld	s0,32(sp)
    19f6:	64e2                	ld	s1,24(sp)
    19f8:	6942                	ld	s2,16(sp)
    19fa:	69a2                	ld	s3,8(sp)
    19fc:	6145                	addi	sp,sp,48
    19fe:	8082                	ret

0000000000001a00 <kernmem>:
{
    1a00:	715d                	addi	sp,sp,-80
    1a02:	e486                	sd	ra,72(sp)
    1a04:	e0a2                	sd	s0,64(sp)
    1a06:	fc26                	sd	s1,56(sp)
    1a08:	f84a                	sd	s2,48(sp)
    1a0a:	f44e                	sd	s3,40(sp)
    1a0c:	f052                	sd	s4,32(sp)
    1a0e:	ec56                	sd	s5,24(sp)
    1a10:	e85a                	sd	s6,16(sp)
    1a12:	0880                	addi	s0,sp,80
    1a14:	8b2a                	mv	s6,a0
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1a16:	40100493          	li	s1,1025
    1a1a:	04d6                	slli	s1,s1,0x15
    wait(&xstatus);
    1a1c:	fbc40a93          	addi	s5,s0,-68
    if(xstatus != -1)  // did kernel kill child?
    1a20:	5a7d                	li	s4,-1
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1a22:	69b1                	lui	s3,0xc
    1a24:	35098993          	addi	s3,s3,848 # c350 <buf+0x9b0>
    1a28:	1007d937          	lui	s2,0x1007d
    1a2c:	090e                	slli	s2,s2,0x3
    1a2e:	48090913          	addi	s2,s2,1152 # 1007d480 <__BSS_END__+0x100702c8>
    pid = fork();
    1a32:	00003097          	auipc	ra,0x3
    1a36:	f4c080e7          	jalr	-180(ra) # 497e <fork>
    if(pid < 0){
    1a3a:	02054963          	bltz	a0,1a6c <kernmem+0x6c>
    if(pid == 0){
    1a3e:	c529                	beqz	a0,1a88 <kernmem+0x88>
    wait(&xstatus);
    1a40:	8556                	mv	a0,s5
    1a42:	00003097          	auipc	ra,0x3
    1a46:	f4e080e7          	jalr	-178(ra) # 4990 <wait>
    if(xstatus != -1)  // did kernel kill child?
    1a4a:	fbc42783          	lw	a5,-68(s0)
    1a4e:	05479d63          	bne	a5,s4,1aa8 <kernmem+0xa8>
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    1a52:	94ce                	add	s1,s1,s3
    1a54:	fd249fe3          	bne	s1,s2,1a32 <kernmem+0x32>
}
    1a58:	60a6                	ld	ra,72(sp)
    1a5a:	6406                	ld	s0,64(sp)
    1a5c:	74e2                	ld	s1,56(sp)
    1a5e:	7942                	ld	s2,48(sp)
    1a60:	79a2                	ld	s3,40(sp)
    1a62:	7a02                	ld	s4,32(sp)
    1a64:	6ae2                	ld	s5,24(sp)
    1a66:	6b42                	ld	s6,16(sp)
    1a68:	6161                	addi	sp,sp,80
    1a6a:	8082                	ret
      printf("%s: fork failed\n", s);
    1a6c:	85da                	mv	a1,s6
    1a6e:	00004517          	auipc	a0,0x4
    1a72:	b8a50513          	addi	a0,a0,-1142 # 55f8 <malloc+0x806>
    1a76:	00003097          	auipc	ra,0x3
    1a7a:	2c4080e7          	jalr	708(ra) # 4d3a <printf>
      exit(1);
    1a7e:	4505                	li	a0,1
    1a80:	00003097          	auipc	ra,0x3
    1a84:	f06080e7          	jalr	-250(ra) # 4986 <exit>
      printf("%s: oops could read %x = %x\n", a, *a);
    1a88:	0004c603          	lbu	a2,0(s1)
    1a8c:	85a6                	mv	a1,s1
    1a8e:	00004517          	auipc	a0,0x4
    1a92:	dca50513          	addi	a0,a0,-566 # 5858 <malloc+0xa66>
    1a96:	00003097          	auipc	ra,0x3
    1a9a:	2a4080e7          	jalr	676(ra) # 4d3a <printf>
      exit(1);
    1a9e:	4505                	li	a0,1
    1aa0:	00003097          	auipc	ra,0x3
    1aa4:	ee6080e7          	jalr	-282(ra) # 4986 <exit>
      exit(1);
    1aa8:	4505                	li	a0,1
    1aaa:	00003097          	auipc	ra,0x3
    1aae:	edc080e7          	jalr	-292(ra) # 4986 <exit>

0000000000001ab2 <bigargtest>:
{
    1ab2:	7179                	addi	sp,sp,-48
    1ab4:	f406                	sd	ra,40(sp)
    1ab6:	f022                	sd	s0,32(sp)
    1ab8:	ec26                	sd	s1,24(sp)
    1aba:	1800                	addi	s0,sp,48
    1abc:	84aa                	mv	s1,a0
  remove("bigarg-ok");
    1abe:	00004517          	auipc	a0,0x4
    1ac2:	dba50513          	addi	a0,a0,-582 # 5878 <malloc+0xa86>
    1ac6:	00003097          	auipc	ra,0x3
    1aca:	f6e080e7          	jalr	-146(ra) # 4a34 <remove>
  pid = fork();
    1ace:	00003097          	auipc	ra,0x3
    1ad2:	eb0080e7          	jalr	-336(ra) # 497e <fork>
  if(pid == 0){
    1ad6:	c921                	beqz	a0,1b26 <bigargtest+0x74>
  } else if(pid < 0){
    1ad8:	0a054a63          	bltz	a0,1b8c <bigargtest+0xda>
  wait(&xstatus);
    1adc:	fdc40513          	addi	a0,s0,-36
    1ae0:	00003097          	auipc	ra,0x3
    1ae4:	eb0080e7          	jalr	-336(ra) # 4990 <wait>
  if(xstatus != 0)
    1ae8:	fdc42503          	lw	a0,-36(s0)
    1aec:	ed55                	bnez	a0,1ba8 <bigargtest+0xf6>
  fd = open("bigarg-ok", 0);
    1aee:	4581                	li	a1,0
    1af0:	00004517          	auipc	a0,0x4
    1af4:	d8850513          	addi	a0,a0,-632 # 5878 <malloc+0xa86>
    1af8:	00003097          	auipc	ra,0x3
    1afc:	ed2080e7          	jalr	-302(ra) # 49ca <open>
  if(fd < 0){
    1b00:	0a054863          	bltz	a0,1bb0 <bigargtest+0xfe>
  close(fd);
    1b04:	00003097          	auipc	ra,0x3
    1b08:	eae080e7          	jalr	-338(ra) # 49b2 <close>
  remove("bigarg-ok");
    1b0c:	00004517          	auipc	a0,0x4
    1b10:	d6c50513          	addi	a0,a0,-660 # 5878 <malloc+0xa86>
    1b14:	00003097          	auipc	ra,0x3
    1b18:	f20080e7          	jalr	-224(ra) # 4a34 <remove>
}
    1b1c:	70a2                	ld	ra,40(sp)
    1b1e:	7402                	ld	s0,32(sp)
    1b20:	64e2                	ld	s1,24(sp)
    1b22:	6145                	addi	sp,sp,48
    1b24:	8082                	ret
    1b26:	00006797          	auipc	a5,0x6
    1b2a:	66278793          	addi	a5,a5,1634 # 8188 <args.1>
    1b2e:	00006697          	auipc	a3,0x6
    1b32:	75268693          	addi	a3,a3,1874 # 8280 <args.1+0xf8>
      args[i] = "bigargs test: failed\n                                                                                                                                                                                                       ";
    1b36:	00004717          	auipc	a4,0x4
    1b3a:	d5270713          	addi	a4,a4,-686 # 5888 <malloc+0xa96>
    1b3e:	e398                	sd	a4,0(a5)
    for(i = 0; i < MAXARG-1; i++)
    1b40:	07a1                	addi	a5,a5,8
    1b42:	fed79ee3          	bne	a5,a3,1b3e <bigargtest+0x8c>
    args[MAXARG-1] = 0;
    1b46:	00006797          	auipc	a5,0x6
    1b4a:	7207bd23          	sd	zero,1850(a5) # 8280 <args.1+0xf8>
    exec("echo", args);
    1b4e:	00006597          	auipc	a1,0x6
    1b52:	63a58593          	addi	a1,a1,1594 # 8188 <args.1>
    1b56:	00003517          	auipc	a0,0x3
    1b5a:	41250513          	addi	a0,a0,1042 # 4f68 <malloc+0x176>
    1b5e:	00003097          	auipc	ra,0x3
    1b62:	e64080e7          	jalr	-412(ra) # 49c2 <exec>
    fd = open("bigarg-ok", O_CREATE);
    1b66:	20000593          	li	a1,512
    1b6a:	00004517          	auipc	a0,0x4
    1b6e:	d0e50513          	addi	a0,a0,-754 # 5878 <malloc+0xa86>
    1b72:	00003097          	auipc	ra,0x3
    1b76:	e58080e7          	jalr	-424(ra) # 49ca <open>
    close(fd);
    1b7a:	00003097          	auipc	ra,0x3
    1b7e:	e38080e7          	jalr	-456(ra) # 49b2 <close>
    exit(0);
    1b82:	4501                	li	a0,0
    1b84:	00003097          	auipc	ra,0x3
    1b88:	e02080e7          	jalr	-510(ra) # 4986 <exit>
    printf("%s: bigargtest: fork failed\n", s);
    1b8c:	85a6                	mv	a1,s1
    1b8e:	00004517          	auipc	a0,0x4
    1b92:	dda50513          	addi	a0,a0,-550 # 5968 <malloc+0xb76>
    1b96:	00003097          	auipc	ra,0x3
    1b9a:	1a4080e7          	jalr	420(ra) # 4d3a <printf>
    exit(1);
    1b9e:	4505                	li	a0,1
    1ba0:	00003097          	auipc	ra,0x3
    1ba4:	de6080e7          	jalr	-538(ra) # 4986 <exit>
    exit(xstatus);
    1ba8:	00003097          	auipc	ra,0x3
    1bac:	dde080e7          	jalr	-546(ra) # 4986 <exit>
    printf("%s: bigarg test failed!\n", s);
    1bb0:	85a6                	mv	a1,s1
    1bb2:	00004517          	auipc	a0,0x4
    1bb6:	dd650513          	addi	a0,a0,-554 # 5988 <malloc+0xb96>
    1bba:	00003097          	auipc	ra,0x3
    1bbe:	180080e7          	jalr	384(ra) # 4d3a <printf>
    exit(1);
    1bc2:	4505                	li	a0,1
    1bc4:	00003097          	auipc	ra,0x3
    1bc8:	dc2080e7          	jalr	-574(ra) # 4986 <exit>

0000000000001bcc <stacktest>:
{
    1bcc:	7179                	addi	sp,sp,-48
    1bce:	f406                	sd	ra,40(sp)
    1bd0:	f022                	sd	s0,32(sp)
    1bd2:	ec26                	sd	s1,24(sp)
    1bd4:	1800                	addi	s0,sp,48
    1bd6:	84aa                	mv	s1,a0
  pid = fork();
    1bd8:	00003097          	auipc	ra,0x3
    1bdc:	da6080e7          	jalr	-602(ra) # 497e <fork>
  if(pid == 0) {
    1be0:	c115                	beqz	a0,1c04 <stacktest+0x38>
  } else if(pid < 0){
    1be2:	04054363          	bltz	a0,1c28 <stacktest+0x5c>
  wait(&xstatus);
    1be6:	fdc40513          	addi	a0,s0,-36
    1bea:	00003097          	auipc	ra,0x3
    1bee:	da6080e7          	jalr	-602(ra) # 4990 <wait>
  if(xstatus == -1)  // kernel killed child?
    1bf2:	fdc42503          	lw	a0,-36(s0)
    1bf6:	57fd                	li	a5,-1
    1bf8:	04f50663          	beq	a0,a5,1c44 <stacktest+0x78>
    exit(xstatus);
    1bfc:	00003097          	auipc	ra,0x3
    1c00:	d8a080e7          	jalr	-630(ra) # 4986 <exit>

static inline uint64
r_sp()
{
  uint64 x;
  asm volatile("mv %0, sp" : "=r" (x) );
    1c04:	870a                	mv	a4,sp
    printf("%s: stacktest: read below stack %p\n", *sp);
    1c06:	77fd                	lui	a5,0xfffff
    1c08:	97ba                	add	a5,a5,a4
    1c0a:	0007c583          	lbu	a1,0(a5) # fffffffffffff000 <__BSS_END__+0xffffffffffff1e48>
    1c0e:	00004517          	auipc	a0,0x4
    1c12:	d9a50513          	addi	a0,a0,-614 # 59a8 <malloc+0xbb6>
    1c16:	00003097          	auipc	ra,0x3
    1c1a:	124080e7          	jalr	292(ra) # 4d3a <printf>
    exit(1);
    1c1e:	4505                	li	a0,1
    1c20:	00003097          	auipc	ra,0x3
    1c24:	d66080e7          	jalr	-666(ra) # 4986 <exit>
    printf("%s: fork failed\n", s);
    1c28:	85a6                	mv	a1,s1
    1c2a:	00004517          	auipc	a0,0x4
    1c2e:	9ce50513          	addi	a0,a0,-1586 # 55f8 <malloc+0x806>
    1c32:	00003097          	auipc	ra,0x3
    1c36:	108080e7          	jalr	264(ra) # 4d3a <printf>
    exit(1);
    1c3a:	4505                	li	a0,1
    1c3c:	00003097          	auipc	ra,0x3
    1c40:	d4a080e7          	jalr	-694(ra) # 4986 <exit>
    exit(0);
    1c44:	4501                	li	a0,0
    1c46:	00003097          	auipc	ra,0x3
    1c4a:	d40080e7          	jalr	-704(ra) # 4986 <exit>

0000000000001c4e <copyinstr3>:
{
    1c4e:	7179                	addi	sp,sp,-48
    1c50:	f406                	sd	ra,40(sp)
    1c52:	f022                	sd	s0,32(sp)
    1c54:	ec26                	sd	s1,24(sp)
    1c56:	1800                	addi	s0,sp,48
  sbrk(8192);
    1c58:	6509                	lui	a0,0x2
    1c5a:	00003097          	auipc	ra,0x3
    1c5e:	da2080e7          	jalr	-606(ra) # 49fc <sbrk>
  uint64 top = (uint64) sbrk(0);
    1c62:	4501                	li	a0,0
    1c64:	00003097          	auipc	ra,0x3
    1c68:	d98080e7          	jalr	-616(ra) # 49fc <sbrk>
  if((top % PGSIZE) != 0){
    1c6c:	03451793          	slli	a5,a0,0x34
    1c70:	eba5                	bnez	a5,1ce0 <copyinstr3+0x92>
  top = (uint64) sbrk(0);
    1c72:	4501                	li	a0,0
    1c74:	00003097          	auipc	ra,0x3
    1c78:	d88080e7          	jalr	-632(ra) # 49fc <sbrk>
  if(top % PGSIZE){
    1c7c:	03451793          	slli	a5,a0,0x34
    1c80:	ebb5                	bnez	a5,1cf4 <copyinstr3+0xa6>
  char *b = (char *) (top - 1);
    1c82:	fff50493          	addi	s1,a0,-1 # 1fff <sbrkmuch+0xfb>
  *b = 'x';
    1c86:	07800793          	li	a5,120
    1c8a:	fef50fa3          	sb	a5,-1(a0)
  int ret = remove(b);
    1c8e:	8526                	mv	a0,s1
    1c90:	00003097          	auipc	ra,0x3
    1c94:	da4080e7          	jalr	-604(ra) # 4a34 <remove>
  if(ret != -1){
    1c98:	57fd                	li	a5,-1
    1c9a:	06f51a63          	bne	a0,a5,1d0e <copyinstr3+0xc0>
  int fd = open(b, O_CREATE | O_WRONLY);
    1c9e:	20100593          	li	a1,513
    1ca2:	8526                	mv	a0,s1
    1ca4:	00003097          	auipc	ra,0x3
    1ca8:	d26080e7          	jalr	-730(ra) # 49ca <open>
  if(fd != -1){
    1cac:	57fd                	li	a5,-1
    1cae:	06f51f63          	bne	a0,a5,1d2c <copyinstr3+0xde>
  char *args[] = { "xx", 0 };
    1cb2:	00004797          	auipc	a5,0x4
    1cb6:	4a678793          	addi	a5,a5,1190 # 6158 <malloc+0x1366>
    1cba:	fcf43823          	sd	a5,-48(s0)
    1cbe:	fc043c23          	sd	zero,-40(s0)
  ret = exec(b, args);
    1cc2:	fd040593          	addi	a1,s0,-48
    1cc6:	8526                	mv	a0,s1
    1cc8:	00003097          	auipc	ra,0x3
    1ccc:	cfa080e7          	jalr	-774(ra) # 49c2 <exec>
  if(ret != -1){
    1cd0:	57fd                	li	a5,-1
    1cd2:	06f51c63          	bne	a0,a5,1d4a <copyinstr3+0xfc>
}
    1cd6:	70a2                	ld	ra,40(sp)
    1cd8:	7402                	ld	s0,32(sp)
    1cda:	64e2                	ld	s1,24(sp)
    1cdc:	6145                	addi	sp,sp,48
    1cde:	8082                	ret
    sbrk(PGSIZE - (top % PGSIZE));
    1ce0:	0347d513          	srli	a0,a5,0x34
    1ce4:	6785                	lui	a5,0x1
    1ce6:	40a7853b          	subw	a0,a5,a0
    1cea:	00003097          	auipc	ra,0x3
    1cee:	d12080e7          	jalr	-750(ra) # 49fc <sbrk>
    1cf2:	b741                	j	1c72 <copyinstr3+0x24>
    printf("oops\n");
    1cf4:	00004517          	auipc	a0,0x4
    1cf8:	cdc50513          	addi	a0,a0,-804 # 59d0 <malloc+0xbde>
    1cfc:	00003097          	auipc	ra,0x3
    1d00:	03e080e7          	jalr	62(ra) # 4d3a <printf>
    exit(1);
    1d04:	4505                	li	a0,1
    1d06:	00003097          	auipc	ra,0x3
    1d0a:	c80080e7          	jalr	-896(ra) # 4986 <exit>
    printf("remove(%s) returned %d, not -1\n", b, ret);
    1d0e:	862a                	mv	a2,a0
    1d10:	85a6                	mv	a1,s1
    1d12:	00004517          	auipc	a0,0x4
    1d16:	82e50513          	addi	a0,a0,-2002 # 5540 <malloc+0x74e>
    1d1a:	00003097          	auipc	ra,0x3
    1d1e:	020080e7          	jalr	32(ra) # 4d3a <printf>
    exit(1);
    1d22:	4505                	li	a0,1
    1d24:	00003097          	auipc	ra,0x3
    1d28:	c62080e7          	jalr	-926(ra) # 4986 <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    1d2c:	862a                	mv	a2,a0
    1d2e:	85a6                	mv	a1,s1
    1d30:	00004517          	auipc	a0,0x4
    1d34:	83050513          	addi	a0,a0,-2000 # 5560 <malloc+0x76e>
    1d38:	00003097          	auipc	ra,0x3
    1d3c:	002080e7          	jalr	2(ra) # 4d3a <printf>
    exit(1);
    1d40:	4505                	li	a0,1
    1d42:	00003097          	auipc	ra,0x3
    1d46:	c44080e7          	jalr	-956(ra) # 4986 <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    1d4a:	567d                	li	a2,-1
    1d4c:	85a6                	mv	a1,s1
    1d4e:	00004517          	auipc	a0,0x4
    1d52:	83250513          	addi	a0,a0,-1998 # 5580 <malloc+0x78e>
    1d56:	00003097          	auipc	ra,0x3
    1d5a:	fe4080e7          	jalr	-28(ra) # 4d3a <printf>
    exit(1);
    1d5e:	4505                	li	a0,1
    1d60:	00003097          	auipc	ra,0x3
    1d64:	c26080e7          	jalr	-986(ra) # 4986 <exit>

0000000000001d68 <sbrkbasic>:
{
    1d68:	7139                	addi	sp,sp,-64
    1d6a:	fc06                	sd	ra,56(sp)
    1d6c:	f822                	sd	s0,48(sp)
    1d6e:	ec4e                	sd	s3,24(sp)
    1d70:	0080                	addi	s0,sp,64
    1d72:	89aa                	mv	s3,a0
  pid = fork();
    1d74:	00003097          	auipc	ra,0x3
    1d78:	c0a080e7          	jalr	-1014(ra) # 497e <fork>
  if(pid < 0){
    1d7c:	02054f63          	bltz	a0,1dba <sbrkbasic+0x52>
  if(pid == 0){
    1d80:	e52d                	bnez	a0,1dea <sbrkbasic+0x82>
    a = sbrk(TOOMUCH);
    1d82:	40000537          	lui	a0,0x40000
    1d86:	00003097          	auipc	ra,0x3
    1d8a:	c76080e7          	jalr	-906(ra) # 49fc <sbrk>
    if(a == (char*)0xffffffffffffffffL){
    1d8e:	57fd                	li	a5,-1
    1d90:	04f50563          	beq	a0,a5,1dda <sbrkbasic+0x72>
    1d94:	f426                	sd	s1,40(sp)
    1d96:	f04a                	sd	s2,32(sp)
    1d98:	e852                	sd	s4,16(sp)
    for(b = a; b < a+TOOMUCH; b += 4096){
    1d9a:	400007b7          	lui	a5,0x40000
    1d9e:	97aa                	add	a5,a5,a0
      *b = 99;
    1da0:	06300693          	li	a3,99
    for(b = a; b < a+TOOMUCH; b += 4096){
    1da4:	6705                	lui	a4,0x1
      *b = 99;
    1da6:	00d50023          	sb	a3,0(a0) # 40000000 <__BSS_END__+0x3fff2e48>
    for(b = a; b < a+TOOMUCH; b += 4096){
    1daa:	953a                	add	a0,a0,a4
    1dac:	fef51de3          	bne	a0,a5,1da6 <sbrkbasic+0x3e>
    exit(1);
    1db0:	4505                	li	a0,1
    1db2:	00003097          	auipc	ra,0x3
    1db6:	bd4080e7          	jalr	-1068(ra) # 4986 <exit>
    1dba:	f426                	sd	s1,40(sp)
    1dbc:	f04a                	sd	s2,32(sp)
    1dbe:	e852                	sd	s4,16(sp)
    printf("fork failed in sbrkbasic\n");
    1dc0:	00004517          	auipc	a0,0x4
    1dc4:	c1850513          	addi	a0,a0,-1000 # 59d8 <malloc+0xbe6>
    1dc8:	00003097          	auipc	ra,0x3
    1dcc:	f72080e7          	jalr	-142(ra) # 4d3a <printf>
    exit(1);
    1dd0:	4505                	li	a0,1
    1dd2:	00003097          	auipc	ra,0x3
    1dd6:	bb4080e7          	jalr	-1100(ra) # 4986 <exit>
    1dda:	f426                	sd	s1,40(sp)
    1ddc:	f04a                	sd	s2,32(sp)
    1dde:	e852                	sd	s4,16(sp)
      exit(0);
    1de0:	4501                	li	a0,0
    1de2:	00003097          	auipc	ra,0x3
    1de6:	ba4080e7          	jalr	-1116(ra) # 4986 <exit>
  wait(&xstatus);
    1dea:	fcc40513          	addi	a0,s0,-52
    1dee:	00003097          	auipc	ra,0x3
    1df2:	ba2080e7          	jalr	-1118(ra) # 4990 <wait>
  if(xstatus == 1){
    1df6:	fcc42703          	lw	a4,-52(s0)
    1dfa:	4785                	li	a5,1
    1dfc:	02f70063          	beq	a4,a5,1e1c <sbrkbasic+0xb4>
    1e00:	f426                	sd	s1,40(sp)
    1e02:	f04a                	sd	s2,32(sp)
    1e04:	e852                	sd	s4,16(sp)
  a = sbrk(0);
    1e06:	4501                	li	a0,0
    1e08:	00003097          	auipc	ra,0x3
    1e0c:	bf4080e7          	jalr	-1036(ra) # 49fc <sbrk>
    1e10:	84aa                	mv	s1,a0
  for(i = 0; i < 5000; i++){
    1e12:	4901                	li	s2,0
    1e14:	6a05                	lui	s4,0x1
    1e16:	388a0a13          	addi	s4,s4,904 # 1388 <exectest+0xae>
    1e1a:	a01d                	j	1e40 <sbrkbasic+0xd8>
    1e1c:	f426                	sd	s1,40(sp)
    1e1e:	f04a                	sd	s2,32(sp)
    1e20:	e852                	sd	s4,16(sp)
    printf("%s: too much memory allocated!\n", s);
    1e22:	85ce                	mv	a1,s3
    1e24:	00004517          	auipc	a0,0x4
    1e28:	bd450513          	addi	a0,a0,-1068 # 59f8 <malloc+0xc06>
    1e2c:	00003097          	auipc	ra,0x3
    1e30:	f0e080e7          	jalr	-242(ra) # 4d3a <printf>
    exit(1);
    1e34:	4505                	li	a0,1
    1e36:	00003097          	auipc	ra,0x3
    1e3a:	b50080e7          	jalr	-1200(ra) # 4986 <exit>
    1e3e:	84be                	mv	s1,a5
    b = sbrk(1);
    1e40:	4505                	li	a0,1
    1e42:	00003097          	auipc	ra,0x3
    1e46:	bba080e7          	jalr	-1094(ra) # 49fc <sbrk>
    if(b != a){
    1e4a:	04951c63          	bne	a0,s1,1ea2 <sbrkbasic+0x13a>
    *b = 1;
    1e4e:	4785                	li	a5,1
    1e50:	00f48023          	sb	a5,0(s1)
    a = b + 1;
    1e54:	00148793          	addi	a5,s1,1
  for(i = 0; i < 5000; i++){
    1e58:	2905                	addiw	s2,s2,1
    1e5a:	ff4912e3          	bne	s2,s4,1e3e <sbrkbasic+0xd6>
  pid = fork();
    1e5e:	00003097          	auipc	ra,0x3
    1e62:	b20080e7          	jalr	-1248(ra) # 497e <fork>
    1e66:	892a                	mv	s2,a0
  if(pid < 0){
    1e68:	04054d63          	bltz	a0,1ec2 <sbrkbasic+0x15a>
  c = sbrk(1);
    1e6c:	4505                	li	a0,1
    1e6e:	00003097          	auipc	ra,0x3
    1e72:	b8e080e7          	jalr	-1138(ra) # 49fc <sbrk>
  c = sbrk(1);
    1e76:	4505                	li	a0,1
    1e78:	00003097          	auipc	ra,0x3
    1e7c:	b84080e7          	jalr	-1148(ra) # 49fc <sbrk>
  if(c != a + 1){
    1e80:	0489                	addi	s1,s1,2
    1e82:	04a48e63          	beq	s1,a0,1ede <sbrkbasic+0x176>
    printf("%s: sbrk test failed post-fork\n", s);
    1e86:	85ce                	mv	a1,s3
    1e88:	00004517          	auipc	a0,0x4
    1e8c:	bd050513          	addi	a0,a0,-1072 # 5a58 <malloc+0xc66>
    1e90:	00003097          	auipc	ra,0x3
    1e94:	eaa080e7          	jalr	-342(ra) # 4d3a <printf>
    exit(1);
    1e98:	4505                	li	a0,1
    1e9a:	00003097          	auipc	ra,0x3
    1e9e:	aec080e7          	jalr	-1300(ra) # 4986 <exit>
      printf("%s: sbrk test failed %d %x %x\n", i, a, b);
    1ea2:	86aa                	mv	a3,a0
    1ea4:	8626                	mv	a2,s1
    1ea6:	85ca                	mv	a1,s2
    1ea8:	00004517          	auipc	a0,0x4
    1eac:	b7050513          	addi	a0,a0,-1168 # 5a18 <malloc+0xc26>
    1eb0:	00003097          	auipc	ra,0x3
    1eb4:	e8a080e7          	jalr	-374(ra) # 4d3a <printf>
      exit(1);
    1eb8:	4505                	li	a0,1
    1eba:	00003097          	auipc	ra,0x3
    1ebe:	acc080e7          	jalr	-1332(ra) # 4986 <exit>
    printf("%s: sbrk test fork failed\n", s);
    1ec2:	85ce                	mv	a1,s3
    1ec4:	00004517          	auipc	a0,0x4
    1ec8:	b7450513          	addi	a0,a0,-1164 # 5a38 <malloc+0xc46>
    1ecc:	00003097          	auipc	ra,0x3
    1ed0:	e6e080e7          	jalr	-402(ra) # 4d3a <printf>
    exit(1);
    1ed4:	4505                	li	a0,1
    1ed6:	00003097          	auipc	ra,0x3
    1eda:	ab0080e7          	jalr	-1360(ra) # 4986 <exit>
  if(pid == 0)
    1ede:	00091763          	bnez	s2,1eec <sbrkbasic+0x184>
    exit(0);
    1ee2:	4501                	li	a0,0
    1ee4:	00003097          	auipc	ra,0x3
    1ee8:	aa2080e7          	jalr	-1374(ra) # 4986 <exit>
  wait(&xstatus);
    1eec:	fcc40513          	addi	a0,s0,-52
    1ef0:	00003097          	auipc	ra,0x3
    1ef4:	aa0080e7          	jalr	-1376(ra) # 4990 <wait>
  exit(xstatus);
    1ef8:	fcc42503          	lw	a0,-52(s0)
    1efc:	00003097          	auipc	ra,0x3
    1f00:	a8a080e7          	jalr	-1398(ra) # 4986 <exit>

0000000000001f04 <sbrkmuch>:
{
    1f04:	7179                	addi	sp,sp,-48
    1f06:	f406                	sd	ra,40(sp)
    1f08:	f022                	sd	s0,32(sp)
    1f0a:	ec26                	sd	s1,24(sp)
    1f0c:	e84a                	sd	s2,16(sp)
    1f0e:	e44e                	sd	s3,8(sp)
    1f10:	e052                	sd	s4,0(sp)
    1f12:	1800                	addi	s0,sp,48
    1f14:	89aa                	mv	s3,a0
  oldbrk = sbrk(0);
    1f16:	4501                	li	a0,0
    1f18:	00003097          	auipc	ra,0x3
    1f1c:	ae4080e7          	jalr	-1308(ra) # 49fc <sbrk>
    1f20:	892a                	mv	s2,a0
  a = sbrk(0);
    1f22:	4501                	li	a0,0
    1f24:	00003097          	auipc	ra,0x3
    1f28:	ad8080e7          	jalr	-1320(ra) # 49fc <sbrk>
    1f2c:	84aa                	mv	s1,a0
  p = sbrk(amt);
    1f2e:	00300537          	lui	a0,0x300
    1f32:	9d05                	subw	a0,a0,s1
    1f34:	00003097          	auipc	ra,0x3
    1f38:	ac8080e7          	jalr	-1336(ra) # 49fc <sbrk>
  if (p != a) {
    1f3c:	0ca49863          	bne	s1,a0,200c <sbrkmuch+0x108>
  char *eee = sbrk(0);
    1f40:	4501                	li	a0,0
    1f42:	00003097          	auipc	ra,0x3
    1f46:	aba080e7          	jalr	-1350(ra) # 49fc <sbrk>
    1f4a:	87aa                	mv	a5,a0
  for(char *pp = a; pp < eee; pp += 4096)
    1f4c:	00a4f963          	bgeu	s1,a0,1f5e <sbrkmuch+0x5a>
    *pp = 1;
    1f50:	4685                	li	a3,1
  for(char *pp = a; pp < eee; pp += 4096)
    1f52:	6705                	lui	a4,0x1
    *pp = 1;
    1f54:	00d48023          	sb	a3,0(s1)
  for(char *pp = a; pp < eee; pp += 4096)
    1f58:	94ba                	add	s1,s1,a4
    1f5a:	fef4ede3          	bltu	s1,a5,1f54 <sbrkmuch+0x50>
  *lastaddr = 99;
    1f5e:	003007b7          	lui	a5,0x300
    1f62:	06300713          	li	a4,99
    1f66:	fee78fa3          	sb	a4,-1(a5) # 2fffff <__BSS_END__+0x2f2e47>
  a = sbrk(0);
    1f6a:	4501                	li	a0,0
    1f6c:	00003097          	auipc	ra,0x3
    1f70:	a90080e7          	jalr	-1392(ra) # 49fc <sbrk>
    1f74:	84aa                	mv	s1,a0
  c = sbrk(-PGSIZE);
    1f76:	757d                	lui	a0,0xfffff
    1f78:	00003097          	auipc	ra,0x3
    1f7c:	a84080e7          	jalr	-1404(ra) # 49fc <sbrk>
  if(c == (char*)0xffffffffffffffffL){
    1f80:	57fd                	li	a5,-1
    1f82:	0af50363          	beq	a0,a5,2028 <sbrkmuch+0x124>
  c = sbrk(0);
    1f86:	4501                	li	a0,0
    1f88:	00003097          	auipc	ra,0x3
    1f8c:	a74080e7          	jalr	-1420(ra) # 49fc <sbrk>
  if(c != a - PGSIZE){
    1f90:	77fd                	lui	a5,0xfffff
    1f92:	97a6                	add	a5,a5,s1
    1f94:	0af51863          	bne	a0,a5,2044 <sbrkmuch+0x140>
  a = sbrk(0);
    1f98:	4501                	li	a0,0
    1f9a:	00003097          	auipc	ra,0x3
    1f9e:	a62080e7          	jalr	-1438(ra) # 49fc <sbrk>
    1fa2:	84aa                	mv	s1,a0
  c = sbrk(PGSIZE);
    1fa4:	6505                	lui	a0,0x1
    1fa6:	00003097          	auipc	ra,0x3
    1faa:	a56080e7          	jalr	-1450(ra) # 49fc <sbrk>
    1fae:	8a2a                	mv	s4,a0
  if(c != a || sbrk(0) != a + PGSIZE){
    1fb0:	0aa49963          	bne	s1,a0,2062 <sbrkmuch+0x15e>
    1fb4:	4501                	li	a0,0
    1fb6:	00003097          	auipc	ra,0x3
    1fba:	a46080e7          	jalr	-1466(ra) # 49fc <sbrk>
    1fbe:	6785                	lui	a5,0x1
    1fc0:	97a6                	add	a5,a5,s1
    1fc2:	0af51063          	bne	a0,a5,2062 <sbrkmuch+0x15e>
  if(*lastaddr == 99){
    1fc6:	003007b7          	lui	a5,0x300
    1fca:	fff7c703          	lbu	a4,-1(a5) # 2fffff <__BSS_END__+0x2f2e47>
    1fce:	06300793          	li	a5,99
    1fd2:	0af70763          	beq	a4,a5,2080 <sbrkmuch+0x17c>
  a = sbrk(0);
    1fd6:	4501                	li	a0,0
    1fd8:	00003097          	auipc	ra,0x3
    1fdc:	a24080e7          	jalr	-1500(ra) # 49fc <sbrk>
    1fe0:	84aa                	mv	s1,a0
  c = sbrk(-(sbrk(0) - oldbrk));
    1fe2:	4501                	li	a0,0
    1fe4:	00003097          	auipc	ra,0x3
    1fe8:	a18080e7          	jalr	-1512(ra) # 49fc <sbrk>
    1fec:	40a9053b          	subw	a0,s2,a0
    1ff0:	00003097          	auipc	ra,0x3
    1ff4:	a0c080e7          	jalr	-1524(ra) # 49fc <sbrk>
  if(c != a){
    1ff8:	0aa49263          	bne	s1,a0,209c <sbrkmuch+0x198>
}
    1ffc:	70a2                	ld	ra,40(sp)
    1ffe:	7402                	ld	s0,32(sp)
    2000:	64e2                	ld	s1,24(sp)
    2002:	6942                	ld	s2,16(sp)
    2004:	69a2                	ld	s3,8(sp)
    2006:	6a02                	ld	s4,0(sp)
    2008:	6145                	addi	sp,sp,48
    200a:	8082                	ret
    printf("%s: sbrk test failed to grow big address space; enough phys mem?\n", s);
    200c:	85ce                	mv	a1,s3
    200e:	00004517          	auipc	a0,0x4
    2012:	a6a50513          	addi	a0,a0,-1430 # 5a78 <malloc+0xc86>
    2016:	00003097          	auipc	ra,0x3
    201a:	d24080e7          	jalr	-732(ra) # 4d3a <printf>
    exit(1);
    201e:	4505                	li	a0,1
    2020:	00003097          	auipc	ra,0x3
    2024:	966080e7          	jalr	-1690(ra) # 4986 <exit>
    printf("%s: sbrk could not deallocate\n", s);
    2028:	85ce                	mv	a1,s3
    202a:	00004517          	auipc	a0,0x4
    202e:	a9650513          	addi	a0,a0,-1386 # 5ac0 <malloc+0xcce>
    2032:	00003097          	auipc	ra,0x3
    2036:	d08080e7          	jalr	-760(ra) # 4d3a <printf>
    exit(1);
    203a:	4505                	li	a0,1
    203c:	00003097          	auipc	ra,0x3
    2040:	94a080e7          	jalr	-1718(ra) # 4986 <exit>
    printf("%s: sbrk deallocation produced wrong address, a %x c %x\n", a, c);
    2044:	862a                	mv	a2,a0
    2046:	85a6                	mv	a1,s1
    2048:	00004517          	auipc	a0,0x4
    204c:	a9850513          	addi	a0,a0,-1384 # 5ae0 <malloc+0xcee>
    2050:	00003097          	auipc	ra,0x3
    2054:	cea080e7          	jalr	-790(ra) # 4d3a <printf>
    exit(1);
    2058:	4505                	li	a0,1
    205a:	00003097          	auipc	ra,0x3
    205e:	92c080e7          	jalr	-1748(ra) # 4986 <exit>
    printf("%s: sbrk re-allocation failed, a %x c %x\n", a, c);
    2062:	8652                	mv	a2,s4
    2064:	85a6                	mv	a1,s1
    2066:	00004517          	auipc	a0,0x4
    206a:	aba50513          	addi	a0,a0,-1350 # 5b20 <malloc+0xd2e>
    206e:	00003097          	auipc	ra,0x3
    2072:	ccc080e7          	jalr	-820(ra) # 4d3a <printf>
    exit(1);
    2076:	4505                	li	a0,1
    2078:	00003097          	auipc	ra,0x3
    207c:	90e080e7          	jalr	-1778(ra) # 4986 <exit>
    printf("%s: sbrk de-allocation didn't really deallocate\n", s);
    2080:	85ce                	mv	a1,s3
    2082:	00004517          	auipc	a0,0x4
    2086:	ace50513          	addi	a0,a0,-1330 # 5b50 <malloc+0xd5e>
    208a:	00003097          	auipc	ra,0x3
    208e:	cb0080e7          	jalr	-848(ra) # 4d3a <printf>
    exit(1);
    2092:	4505                	li	a0,1
    2094:	00003097          	auipc	ra,0x3
    2098:	8f2080e7          	jalr	-1806(ra) # 4986 <exit>
    printf("%s: sbrk downsize failed, a %x c %x\n", a, c);
    209c:	862a                	mv	a2,a0
    209e:	85a6                	mv	a1,s1
    20a0:	00004517          	auipc	a0,0x4
    20a4:	ae850513          	addi	a0,a0,-1304 # 5b88 <malloc+0xd96>
    20a8:	00003097          	auipc	ra,0x3
    20ac:	c92080e7          	jalr	-878(ra) # 4d3a <printf>
    exit(1);
    20b0:	4505                	li	a0,1
    20b2:	00003097          	auipc	ra,0x3
    20b6:	8d4080e7          	jalr	-1836(ra) # 4986 <exit>

00000000000020ba <sbrkarg>:
{
    20ba:	7179                	addi	sp,sp,-48
    20bc:	f406                	sd	ra,40(sp)
    20be:	f022                	sd	s0,32(sp)
    20c0:	ec26                	sd	s1,24(sp)
    20c2:	e84a                	sd	s2,16(sp)
    20c4:	e44e                	sd	s3,8(sp)
    20c6:	1800                	addi	s0,sp,48
    20c8:	89aa                	mv	s3,a0
  a = sbrk(PGSIZE);
    20ca:	6505                	lui	a0,0x1
    20cc:	00003097          	auipc	ra,0x3
    20d0:	930080e7          	jalr	-1744(ra) # 49fc <sbrk>
    20d4:	892a                	mv	s2,a0
  fd = open("sbrk", O_CREATE|O_WRONLY);
    20d6:	20100593          	li	a1,513
    20da:	00004517          	auipc	a0,0x4
    20de:	ad650513          	addi	a0,a0,-1322 # 5bb0 <malloc+0xdbe>
    20e2:	00003097          	auipc	ra,0x3
    20e6:	8e8080e7          	jalr	-1816(ra) # 49ca <open>
    20ea:	84aa                	mv	s1,a0
  remove("sbrk");
    20ec:	00004517          	auipc	a0,0x4
    20f0:	ac450513          	addi	a0,a0,-1340 # 5bb0 <malloc+0xdbe>
    20f4:	00003097          	auipc	ra,0x3
    20f8:	940080e7          	jalr	-1728(ra) # 4a34 <remove>
  if(fd < 0)  {
    20fc:	0404c163          	bltz	s1,213e <sbrkarg+0x84>
  if ((n = write(fd, a, PGSIZE)) < 0) {
    2100:	6605                	lui	a2,0x1
    2102:	85ca                	mv	a1,s2
    2104:	8526                	mv	a0,s1
    2106:	00003097          	auipc	ra,0x3
    210a:	8a2080e7          	jalr	-1886(ra) # 49a8 <write>
    210e:	04054663          	bltz	a0,215a <sbrkarg+0xa0>
  close(fd);
    2112:	8526                	mv	a0,s1
    2114:	00003097          	auipc	ra,0x3
    2118:	89e080e7          	jalr	-1890(ra) # 49b2 <close>
  a = sbrk(PGSIZE);
    211c:	6505                	lui	a0,0x1
    211e:	00003097          	auipc	ra,0x3
    2122:	8de080e7          	jalr	-1826(ra) # 49fc <sbrk>
  if(pipe((int *) a) != 0){
    2126:	00003097          	auipc	ra,0x3
    212a:	872080e7          	jalr	-1934(ra) # 4998 <pipe>
    212e:	e521                	bnez	a0,2176 <sbrkarg+0xbc>
}
    2130:	70a2                	ld	ra,40(sp)
    2132:	7402                	ld	s0,32(sp)
    2134:	64e2                	ld	s1,24(sp)
    2136:	6942                	ld	s2,16(sp)
    2138:	69a2                	ld	s3,8(sp)
    213a:	6145                	addi	sp,sp,48
    213c:	8082                	ret
    printf("%s: open sbrk failed\n", s);
    213e:	85ce                	mv	a1,s3
    2140:	00004517          	auipc	a0,0x4
    2144:	a7850513          	addi	a0,a0,-1416 # 5bb8 <malloc+0xdc6>
    2148:	00003097          	auipc	ra,0x3
    214c:	bf2080e7          	jalr	-1038(ra) # 4d3a <printf>
    exit(1);
    2150:	4505                	li	a0,1
    2152:	00003097          	auipc	ra,0x3
    2156:	834080e7          	jalr	-1996(ra) # 4986 <exit>
    printf("%s: write sbrk failed\n", s);
    215a:	85ce                	mv	a1,s3
    215c:	00004517          	auipc	a0,0x4
    2160:	a7450513          	addi	a0,a0,-1420 # 5bd0 <malloc+0xdde>
    2164:	00003097          	auipc	ra,0x3
    2168:	bd6080e7          	jalr	-1066(ra) # 4d3a <printf>
    exit(1);
    216c:	4505                	li	a0,1
    216e:	00003097          	auipc	ra,0x3
    2172:	818080e7          	jalr	-2024(ra) # 4986 <exit>
    printf("%s: pipe() failed\n", s);
    2176:	85ce                	mv	a1,s3
    2178:	00003517          	auipc	a0,0x3
    217c:	58850513          	addi	a0,a0,1416 # 5700 <malloc+0x90e>
    2180:	00003097          	auipc	ra,0x3
    2184:	bba080e7          	jalr	-1094(ra) # 4d3a <printf>
    exit(1);
    2188:	4505                	li	a0,1
    218a:	00002097          	auipc	ra,0x2
    218e:	7fc080e7          	jalr	2044(ra) # 4986 <exit>

0000000000002192 <argptest>:
{
    2192:	1101                	addi	sp,sp,-32
    2194:	ec06                	sd	ra,24(sp)
    2196:	e822                	sd	s0,16(sp)
    2198:	e426                	sd	s1,8(sp)
    219a:	e04a                	sd	s2,0(sp)
    219c:	1000                	addi	s0,sp,32
    219e:	892a                	mv	s2,a0
  fd = open("init", O_RDONLY);
    21a0:	4581                	li	a1,0
    21a2:	00004517          	auipc	a0,0x4
    21a6:	a4650513          	addi	a0,a0,-1466 # 5be8 <malloc+0xdf6>
    21aa:	00003097          	auipc	ra,0x3
    21ae:	820080e7          	jalr	-2016(ra) # 49ca <open>
  if (fd < 0) {
    21b2:	02054b63          	bltz	a0,21e8 <argptest+0x56>
    21b6:	84aa                	mv	s1,a0
  read(fd, sbrk(0) - 1, -1);
    21b8:	4501                	li	a0,0
    21ba:	00003097          	auipc	ra,0x3
    21be:	842080e7          	jalr	-1982(ra) # 49fc <sbrk>
    21c2:	567d                	li	a2,-1
    21c4:	fff50593          	addi	a1,a0,-1
    21c8:	8526                	mv	a0,s1
    21ca:	00002097          	auipc	ra,0x2
    21ce:	7d6080e7          	jalr	2006(ra) # 49a0 <read>
  close(fd);
    21d2:	8526                	mv	a0,s1
    21d4:	00002097          	auipc	ra,0x2
    21d8:	7de080e7          	jalr	2014(ra) # 49b2 <close>
}
    21dc:	60e2                	ld	ra,24(sp)
    21de:	6442                	ld	s0,16(sp)
    21e0:	64a2                	ld	s1,8(sp)
    21e2:	6902                	ld	s2,0(sp)
    21e4:	6105                	addi	sp,sp,32
    21e6:	8082                	ret
    printf("%s: open failed\n", s);
    21e8:	85ca                	mv	a1,s2
    21ea:	00003517          	auipc	a0,0x3
    21ee:	42650513          	addi	a0,a0,1062 # 5610 <malloc+0x81e>
    21f2:	00003097          	auipc	ra,0x3
    21f6:	b48080e7          	jalr	-1208(ra) # 4d3a <printf>
    exit(1);
    21fa:	4505                	li	a0,1
    21fc:	00002097          	auipc	ra,0x2
    2200:	78a080e7          	jalr	1930(ra) # 4986 <exit>

0000000000002204 <sbrkbugs>:
{
    2204:	1141                	addi	sp,sp,-16
    2206:	e406                	sd	ra,8(sp)
    2208:	e022                	sd	s0,0(sp)
    220a:	0800                	addi	s0,sp,16
  int pid = fork();
    220c:	00002097          	auipc	ra,0x2
    2210:	772080e7          	jalr	1906(ra) # 497e <fork>
  if(pid < 0){
    2214:	02054263          	bltz	a0,2238 <sbrkbugs+0x34>
  if(pid == 0){
    2218:	ed0d                	bnez	a0,2252 <sbrkbugs+0x4e>
    int sz = (uint64) sbrk(0);
    221a:	00002097          	auipc	ra,0x2
    221e:	7e2080e7          	jalr	2018(ra) # 49fc <sbrk>
    sbrk(-sz);
    2222:	40a0053b          	negw	a0,a0
    2226:	00002097          	auipc	ra,0x2
    222a:	7d6080e7          	jalr	2006(ra) # 49fc <sbrk>
    exit(0);
    222e:	4501                	li	a0,0
    2230:	00002097          	auipc	ra,0x2
    2234:	756080e7          	jalr	1878(ra) # 4986 <exit>
    printf("fork failed\n");
    2238:	00003517          	auipc	a0,0x3
    223c:	74050513          	addi	a0,a0,1856 # 5978 <malloc+0xb86>
    2240:	00003097          	auipc	ra,0x3
    2244:	afa080e7          	jalr	-1286(ra) # 4d3a <printf>
    exit(1);
    2248:	4505                	li	a0,1
    224a:	00002097          	auipc	ra,0x2
    224e:	73c080e7          	jalr	1852(ra) # 4986 <exit>
  wait(0);
    2252:	4501                	li	a0,0
    2254:	00002097          	auipc	ra,0x2
    2258:	73c080e7          	jalr	1852(ra) # 4990 <wait>
  pid = fork();
    225c:	00002097          	auipc	ra,0x2
    2260:	722080e7          	jalr	1826(ra) # 497e <fork>
  if(pid < 0){
    2264:	02054563          	bltz	a0,228e <sbrkbugs+0x8a>
  if(pid == 0){
    2268:	e121                	bnez	a0,22a8 <sbrkbugs+0xa4>
    int sz = (uint64) sbrk(0);
    226a:	00002097          	auipc	ra,0x2
    226e:	792080e7          	jalr	1938(ra) # 49fc <sbrk>
    sbrk(-(sz - 3500));
    2272:	6785                	lui	a5,0x1
    2274:	dac7879b          	addiw	a5,a5,-596 # dac <removeread+0xaa>
    2278:	40a7853b          	subw	a0,a5,a0
    227c:	00002097          	auipc	ra,0x2
    2280:	780080e7          	jalr	1920(ra) # 49fc <sbrk>
    exit(0);
    2284:	4501                	li	a0,0
    2286:	00002097          	auipc	ra,0x2
    228a:	700080e7          	jalr	1792(ra) # 4986 <exit>
    printf("fork failed\n");
    228e:	00003517          	auipc	a0,0x3
    2292:	6ea50513          	addi	a0,a0,1770 # 5978 <malloc+0xb86>
    2296:	00003097          	auipc	ra,0x3
    229a:	aa4080e7          	jalr	-1372(ra) # 4d3a <printf>
    exit(1);
    229e:	4505                	li	a0,1
    22a0:	00002097          	auipc	ra,0x2
    22a4:	6e6080e7          	jalr	1766(ra) # 4986 <exit>
  wait(0);
    22a8:	4501                	li	a0,0
    22aa:	00002097          	auipc	ra,0x2
    22ae:	6e6080e7          	jalr	1766(ra) # 4990 <wait>
  pid = fork();
    22b2:	00002097          	auipc	ra,0x2
    22b6:	6cc080e7          	jalr	1740(ra) # 497e <fork>
  if(pid < 0){
    22ba:	02054a63          	bltz	a0,22ee <sbrkbugs+0xea>
  if(pid == 0){
    22be:	e529                	bnez	a0,2308 <sbrkbugs+0x104>
    sbrk((10*4096 + 2048) - (uint64)sbrk(0));
    22c0:	00002097          	auipc	ra,0x2
    22c4:	73c080e7          	jalr	1852(ra) # 49fc <sbrk>
    22c8:	67ad                	lui	a5,0xb
    22ca:	8007879b          	addiw	a5,a5,-2048 # a800 <uninit+0x1570>
    22ce:	40a7853b          	subw	a0,a5,a0
    22d2:	00002097          	auipc	ra,0x2
    22d6:	72a080e7          	jalr	1834(ra) # 49fc <sbrk>
    sbrk(-10);
    22da:	5559                	li	a0,-10
    22dc:	00002097          	auipc	ra,0x2
    22e0:	720080e7          	jalr	1824(ra) # 49fc <sbrk>
    exit(0);
    22e4:	4501                	li	a0,0
    22e6:	00002097          	auipc	ra,0x2
    22ea:	6a0080e7          	jalr	1696(ra) # 4986 <exit>
    printf("fork failed\n");
    22ee:	00003517          	auipc	a0,0x3
    22f2:	68a50513          	addi	a0,a0,1674 # 5978 <malloc+0xb86>
    22f6:	00003097          	auipc	ra,0x3
    22fa:	a44080e7          	jalr	-1468(ra) # 4d3a <printf>
    exit(1);
    22fe:	4505                	li	a0,1
    2300:	00002097          	auipc	ra,0x2
    2304:	686080e7          	jalr	1670(ra) # 4986 <exit>
  wait(0);
    2308:	4501                	li	a0,0
    230a:	00002097          	auipc	ra,0x2
    230e:	686080e7          	jalr	1670(ra) # 4990 <wait>
  exit(0);
    2312:	4501                	li	a0,0
    2314:	00002097          	auipc	ra,0x2
    2318:	672080e7          	jalr	1650(ra) # 4986 <exit>

000000000000231c <execout>:
// test the exec() code that cleans up if it runs out
// of memory. it's really a test that such a condition
// doesn't cause a panic.
void
execout(char *s)
{
    231c:	715d                	addi	sp,sp,-80
    231e:	e486                	sd	ra,72(sp)
    2320:	e0a2                	sd	s0,64(sp)
    2322:	fc26                	sd	s1,56(sp)
    2324:	f84a                	sd	s2,48(sp)
    2326:	f44e                	sd	s3,40(sp)
    2328:	f052                	sd	s4,32(sp)
    232a:	0880                	addi	s0,sp,80
  for(int avail = 0; avail < 15; avail++){
    232c:	4901                	li	s2,0
    232e:	49bd                	li	s3,15
    int pid = fork();
    2330:	00002097          	auipc	ra,0x2
    2334:	64e080e7          	jalr	1614(ra) # 497e <fork>
    2338:	84aa                	mv	s1,a0
    if(pid < 0){
    233a:	02054063          	bltz	a0,235a <execout+0x3e>
      printf("fork failed\n");
      exit(1);
    } else if(pid == 0){
    233e:	c91d                	beqz	a0,2374 <execout+0x58>
      close(1);
      char *args[] = { "echo", "x", 0 };
      exec("echo", args);
      exit(0);
    } else {
      wait((int*)0);
    2340:	4501                	li	a0,0
    2342:	00002097          	auipc	ra,0x2
    2346:	64e080e7          	jalr	1614(ra) # 4990 <wait>
  for(int avail = 0; avail < 15; avail++){
    234a:	2905                	addiw	s2,s2,1
    234c:	ff3912e3          	bne	s2,s3,2330 <execout+0x14>
    }
  }

  exit(0);
    2350:	4501                	li	a0,0
    2352:	00002097          	auipc	ra,0x2
    2356:	634080e7          	jalr	1588(ra) # 4986 <exit>
      printf("fork failed\n");
    235a:	00003517          	auipc	a0,0x3
    235e:	61e50513          	addi	a0,a0,1566 # 5978 <malloc+0xb86>
    2362:	00003097          	auipc	ra,0x3
    2366:	9d8080e7          	jalr	-1576(ra) # 4d3a <printf>
      exit(1);
    236a:	4505                	li	a0,1
    236c:	00002097          	auipc	ra,0x2
    2370:	61a080e7          	jalr	1562(ra) # 4986 <exit>
        if(a == 0xffffffffffffffffLL)
    2374:	59fd                	li	s3,-1
        *(char*)(a + 4096 - 1) = 1;
    2376:	4a05                	li	s4,1
        uint64 a = (uint64) sbrk(4096);
    2378:	6505                	lui	a0,0x1
    237a:	00002097          	auipc	ra,0x2
    237e:	682080e7          	jalr	1666(ra) # 49fc <sbrk>
        if(a == 0xffffffffffffffffLL)
    2382:	01350763          	beq	a0,s3,2390 <execout+0x74>
        *(char*)(a + 4096 - 1) = 1;
    2386:	6785                	lui	a5,0x1
    2388:	97aa                	add	a5,a5,a0
    238a:	ff478fa3          	sb	s4,-1(a5) # fff <copyinstr2+0xb7>
      while(1){
    238e:	b7ed                	j	2378 <execout+0x5c>
      for(int i = 0; i < avail; i++)
    2390:	01205a63          	blez	s2,23a4 <execout+0x88>
        sbrk(-4096);
    2394:	757d                	lui	a0,0xfffff
    2396:	00002097          	auipc	ra,0x2
    239a:	666080e7          	jalr	1638(ra) # 49fc <sbrk>
      for(int i = 0; i < avail; i++)
    239e:	2485                	addiw	s1,s1,1
    23a0:	ff249ae3          	bne	s1,s2,2394 <execout+0x78>
      close(1);
    23a4:	4505                	li	a0,1
    23a6:	00002097          	auipc	ra,0x2
    23aa:	60c080e7          	jalr	1548(ra) # 49b2 <close>
      char *args[] = { "echo", "x", 0 };
    23ae:	00003517          	auipc	a0,0x3
    23b2:	bba50513          	addi	a0,a0,-1094 # 4f68 <malloc+0x176>
    23b6:	faa43c23          	sd	a0,-72(s0)
    23ba:	00003797          	auipc	a5,0x3
    23be:	c1e78793          	addi	a5,a5,-994 # 4fd8 <malloc+0x1e6>
    23c2:	fcf43023          	sd	a5,-64(s0)
    23c6:	fc043423          	sd	zero,-56(s0)
      exec("echo", args);
    23ca:	fb840593          	addi	a1,s0,-72
    23ce:	00002097          	auipc	ra,0x2
    23d2:	5f4080e7          	jalr	1524(ra) # 49c2 <exec>
      exit(0);
    23d6:	4501                	li	a0,0
    23d8:	00002097          	auipc	ra,0x2
    23dc:	5ae080e7          	jalr	1454(ra) # 4986 <exit>

00000000000023e0 <iputtest>:
{
    23e0:	1101                	addi	sp,sp,-32
    23e2:	ec06                	sd	ra,24(sp)
    23e4:	e822                	sd	s0,16(sp)
    23e6:	e426                	sd	s1,8(sp)
    23e8:	1000                	addi	s0,sp,32
    23ea:	84aa                	mv	s1,a0
  if(mkdir("iputdir") < 0){
    23ec:	00004517          	auipc	a0,0x4
    23f0:	80450513          	addi	a0,a0,-2044 # 5bf0 <malloc+0xdfe>
    23f4:	00002097          	auipc	ra,0x2
    23f8:	5e6080e7          	jalr	1510(ra) # 49da <mkdir>
    23fc:	04054563          	bltz	a0,2446 <iputtest+0x66>
  if(chdir("iputdir") < 0){
    2400:	00003517          	auipc	a0,0x3
    2404:	7f050513          	addi	a0,a0,2032 # 5bf0 <malloc+0xdfe>
    2408:	00002097          	auipc	ra,0x2
    240c:	5da080e7          	jalr	1498(ra) # 49e2 <chdir>
    2410:	04054963          	bltz	a0,2462 <iputtest+0x82>
  if(remove("../iputdir") < 0){
    2414:	00004517          	auipc	a0,0x4
    2418:	81c50513          	addi	a0,a0,-2020 # 5c30 <malloc+0xe3e>
    241c:	00002097          	auipc	ra,0x2
    2420:	618080e7          	jalr	1560(ra) # 4a34 <remove>
    2424:	04054d63          	bltz	a0,247e <iputtest+0x9e>
  if(chdir("/") < 0){
    2428:	00004517          	auipc	a0,0x4
    242c:	83850513          	addi	a0,a0,-1992 # 5c60 <malloc+0xe6e>
    2430:	00002097          	auipc	ra,0x2
    2434:	5b2080e7          	jalr	1458(ra) # 49e2 <chdir>
    2438:	06054163          	bltz	a0,249a <iputtest+0xba>
}
    243c:	60e2                	ld	ra,24(sp)
    243e:	6442                	ld	s0,16(sp)
    2440:	64a2                	ld	s1,8(sp)
    2442:	6105                	addi	sp,sp,32
    2444:	8082                	ret
    printf("%s: mkdir failed\n", s);
    2446:	85a6                	mv	a1,s1
    2448:	00003517          	auipc	a0,0x3
    244c:	7b050513          	addi	a0,a0,1968 # 5bf8 <malloc+0xe06>
    2450:	00003097          	auipc	ra,0x3
    2454:	8ea080e7          	jalr	-1814(ra) # 4d3a <printf>
    exit(1);
    2458:	4505                	li	a0,1
    245a:	00002097          	auipc	ra,0x2
    245e:	52c080e7          	jalr	1324(ra) # 4986 <exit>
    printf("%s: chdir iputdir failed\n", s);
    2462:	85a6                	mv	a1,s1
    2464:	00003517          	auipc	a0,0x3
    2468:	7ac50513          	addi	a0,a0,1964 # 5c10 <malloc+0xe1e>
    246c:	00003097          	auipc	ra,0x3
    2470:	8ce080e7          	jalr	-1842(ra) # 4d3a <printf>
    exit(1);
    2474:	4505                	li	a0,1
    2476:	00002097          	auipc	ra,0x2
    247a:	510080e7          	jalr	1296(ra) # 4986 <exit>
    printf("%s: remove ../iputdir failed\n", s);
    247e:	85a6                	mv	a1,s1
    2480:	00003517          	auipc	a0,0x3
    2484:	7c050513          	addi	a0,a0,1984 # 5c40 <malloc+0xe4e>
    2488:	00003097          	auipc	ra,0x3
    248c:	8b2080e7          	jalr	-1870(ra) # 4d3a <printf>
    exit(1);
    2490:	4505                	li	a0,1
    2492:	00002097          	auipc	ra,0x2
    2496:	4f4080e7          	jalr	1268(ra) # 4986 <exit>
    printf("%s: chdir / failed\n", s);
    249a:	85a6                	mv	a1,s1
    249c:	00003517          	auipc	a0,0x3
    24a0:	7cc50513          	addi	a0,a0,1996 # 5c68 <malloc+0xe76>
    24a4:	00003097          	auipc	ra,0x3
    24a8:	896080e7          	jalr	-1898(ra) # 4d3a <printf>
    exit(1);
    24ac:	4505                	li	a0,1
    24ae:	00002097          	auipc	ra,0x2
    24b2:	4d8080e7          	jalr	1240(ra) # 4986 <exit>

00000000000024b6 <exitiputtest>:
{
    24b6:	7179                	addi	sp,sp,-48
    24b8:	f406                	sd	ra,40(sp)
    24ba:	f022                	sd	s0,32(sp)
    24bc:	ec26                	sd	s1,24(sp)
    24be:	1800                	addi	s0,sp,48
    24c0:	84aa                	mv	s1,a0
  pid = fork();
    24c2:	00002097          	auipc	ra,0x2
    24c6:	4bc080e7          	jalr	1212(ra) # 497e <fork>
  if(pid < 0){
    24ca:	04054663          	bltz	a0,2516 <exitiputtest+0x60>
  if(pid == 0){
    24ce:	ed45                	bnez	a0,2586 <exitiputtest+0xd0>
    if(mkdir("iputdir") < 0){
    24d0:	00003517          	auipc	a0,0x3
    24d4:	72050513          	addi	a0,a0,1824 # 5bf0 <malloc+0xdfe>
    24d8:	00002097          	auipc	ra,0x2
    24dc:	502080e7          	jalr	1282(ra) # 49da <mkdir>
    24e0:	04054963          	bltz	a0,2532 <exitiputtest+0x7c>
    if(chdir("iputdir") < 0){
    24e4:	00003517          	auipc	a0,0x3
    24e8:	70c50513          	addi	a0,a0,1804 # 5bf0 <malloc+0xdfe>
    24ec:	00002097          	auipc	ra,0x2
    24f0:	4f6080e7          	jalr	1270(ra) # 49e2 <chdir>
    24f4:	04054d63          	bltz	a0,254e <exitiputtest+0x98>
    if(remove("../iputdir") < 0){
    24f8:	00003517          	auipc	a0,0x3
    24fc:	73850513          	addi	a0,a0,1848 # 5c30 <malloc+0xe3e>
    2500:	00002097          	auipc	ra,0x2
    2504:	534080e7          	jalr	1332(ra) # 4a34 <remove>
    2508:	06054163          	bltz	a0,256a <exitiputtest+0xb4>
    exit(0);
    250c:	4501                	li	a0,0
    250e:	00002097          	auipc	ra,0x2
    2512:	478080e7          	jalr	1144(ra) # 4986 <exit>
    printf("%s: fork failed\n", s);
    2516:	85a6                	mv	a1,s1
    2518:	00003517          	auipc	a0,0x3
    251c:	0e050513          	addi	a0,a0,224 # 55f8 <malloc+0x806>
    2520:	00003097          	auipc	ra,0x3
    2524:	81a080e7          	jalr	-2022(ra) # 4d3a <printf>
    exit(1);
    2528:	4505                	li	a0,1
    252a:	00002097          	auipc	ra,0x2
    252e:	45c080e7          	jalr	1116(ra) # 4986 <exit>
      printf("%s: mkdir failed\n", s);
    2532:	85a6                	mv	a1,s1
    2534:	00003517          	auipc	a0,0x3
    2538:	6c450513          	addi	a0,a0,1732 # 5bf8 <malloc+0xe06>
    253c:	00002097          	auipc	ra,0x2
    2540:	7fe080e7          	jalr	2046(ra) # 4d3a <printf>
      exit(1);
    2544:	4505                	li	a0,1
    2546:	00002097          	auipc	ra,0x2
    254a:	440080e7          	jalr	1088(ra) # 4986 <exit>
      printf("%s: child chdir failed\n", s);
    254e:	85a6                	mv	a1,s1
    2550:	00003517          	auipc	a0,0x3
    2554:	73050513          	addi	a0,a0,1840 # 5c80 <malloc+0xe8e>
    2558:	00002097          	auipc	ra,0x2
    255c:	7e2080e7          	jalr	2018(ra) # 4d3a <printf>
      exit(1);
    2560:	4505                	li	a0,1
    2562:	00002097          	auipc	ra,0x2
    2566:	424080e7          	jalr	1060(ra) # 4986 <exit>
      printf("%s: remove ../iputdir failed\n", s);
    256a:	85a6                	mv	a1,s1
    256c:	00003517          	auipc	a0,0x3
    2570:	6d450513          	addi	a0,a0,1748 # 5c40 <malloc+0xe4e>
    2574:	00002097          	auipc	ra,0x2
    2578:	7c6080e7          	jalr	1990(ra) # 4d3a <printf>
      exit(1);
    257c:	4505                	li	a0,1
    257e:	00002097          	auipc	ra,0x2
    2582:	408080e7          	jalr	1032(ra) # 4986 <exit>
  wait(&xstatus);
    2586:	fdc40513          	addi	a0,s0,-36
    258a:	00002097          	auipc	ra,0x2
    258e:	406080e7          	jalr	1030(ra) # 4990 <wait>
  exit(xstatus);
    2592:	fdc42503          	lw	a0,-36(s0)
    2596:	00002097          	auipc	ra,0x2
    259a:	3f0080e7          	jalr	1008(ra) # 4986 <exit>

000000000000259e <subdir>:
{
    259e:	1101                	addi	sp,sp,-32
    25a0:	ec06                	sd	ra,24(sp)
    25a2:	e822                	sd	s0,16(sp)
    25a4:	e426                	sd	s1,8(sp)
    25a6:	e04a                	sd	s2,0(sp)
    25a8:	1000                	addi	s0,sp,32
    25aa:	892a                	mv	s2,a0
  remove("ff");
    25ac:	00003517          	auipc	a0,0x3
    25b0:	6ec50513          	addi	a0,a0,1772 # 5c98 <malloc+0xea6>
    25b4:	00002097          	auipc	ra,0x2
    25b8:	480080e7          	jalr	1152(ra) # 4a34 <remove>
  if(mkdir("dd") != 0){
    25bc:	00003517          	auipc	a0,0x3
    25c0:	6e450513          	addi	a0,a0,1764 # 5ca0 <malloc+0xeae>
    25c4:	00002097          	auipc	ra,0x2
    25c8:	416080e7          	jalr	1046(ra) # 49da <mkdir>
    25cc:	24051363          	bnez	a0,2812 <subdir+0x274>
  fd = open("dd/ff", O_CREATE | O_RDWR);
    25d0:	20200593          	li	a1,514
    25d4:	00003517          	auipc	a0,0x3
    25d8:	6ec50513          	addi	a0,a0,1772 # 5cc0 <malloc+0xece>
    25dc:	00002097          	auipc	ra,0x2
    25e0:	3ee080e7          	jalr	1006(ra) # 49ca <open>
    25e4:	84aa                	mv	s1,a0
  if(fd < 0){
    25e6:	24054463          	bltz	a0,282e <subdir+0x290>
  write(fd, "ff", 2);
    25ea:	4609                	li	a2,2
    25ec:	00003597          	auipc	a1,0x3
    25f0:	6ac58593          	addi	a1,a1,1708 # 5c98 <malloc+0xea6>
    25f4:	00002097          	auipc	ra,0x2
    25f8:	3b4080e7          	jalr	948(ra) # 49a8 <write>
  close(fd);
    25fc:	8526                	mv	a0,s1
    25fe:	00002097          	auipc	ra,0x2
    2602:	3b4080e7          	jalr	948(ra) # 49b2 <close>
  if(remove("dd") >= 0){
    2606:	00003517          	auipc	a0,0x3
    260a:	69a50513          	addi	a0,a0,1690 # 5ca0 <malloc+0xeae>
    260e:	00002097          	auipc	ra,0x2
    2612:	426080e7          	jalr	1062(ra) # 4a34 <remove>
    2616:	22055a63          	bgez	a0,284a <subdir+0x2ac>
  if(mkdir("/dd/dd") != 0){
    261a:	00003517          	auipc	a0,0x3
    261e:	6fe50513          	addi	a0,a0,1790 # 5d18 <malloc+0xf26>
    2622:	00002097          	auipc	ra,0x2
    2626:	3b8080e7          	jalr	952(ra) # 49da <mkdir>
    262a:	22051e63          	bnez	a0,2866 <subdir+0x2c8>
  fd = open("dd/dd/ff", O_CREATE | O_RDWR);
    262e:	20200593          	li	a1,514
    2632:	00003517          	auipc	a0,0x3
    2636:	70e50513          	addi	a0,a0,1806 # 5d40 <malloc+0xf4e>
    263a:	00002097          	auipc	ra,0x2
    263e:	390080e7          	jalr	912(ra) # 49ca <open>
    2642:	84aa                	mv	s1,a0
  if(fd < 0){
    2644:	22054f63          	bltz	a0,2882 <subdir+0x2e4>
  write(fd, "FF", 2);
    2648:	4609                	li	a2,2
    264a:	00003597          	auipc	a1,0x3
    264e:	72658593          	addi	a1,a1,1830 # 5d70 <malloc+0xf7e>
    2652:	00002097          	auipc	ra,0x2
    2656:	356080e7          	jalr	854(ra) # 49a8 <write>
  close(fd);
    265a:	8526                	mv	a0,s1
    265c:	00002097          	auipc	ra,0x2
    2660:	356080e7          	jalr	854(ra) # 49b2 <close>
  fd = open("dd/dd/../ff", 0);
    2664:	4581                	li	a1,0
    2666:	00003517          	auipc	a0,0x3
    266a:	71250513          	addi	a0,a0,1810 # 5d78 <malloc+0xf86>
    266e:	00002097          	auipc	ra,0x2
    2672:	35c080e7          	jalr	860(ra) # 49ca <open>
    2676:	84aa                	mv	s1,a0
  if(fd < 0){
    2678:	22054363          	bltz	a0,289e <subdir+0x300>
  cc = read(fd, buf, sizeof(buf));
    267c:	6609                	lui	a2,0x2
    267e:	80060613          	addi	a2,a2,-2048 # 1800 <forkfork+0xa>
    2682:	00009597          	auipc	a1,0x9
    2686:	31e58593          	addi	a1,a1,798 # b9a0 <buf>
    268a:	00002097          	auipc	ra,0x2
    268e:	316080e7          	jalr	790(ra) # 49a0 <read>
  if(cc != 2 || buf[0] != 'f'){
    2692:	4789                	li	a5,2
    2694:	22f51363          	bne	a0,a5,28ba <subdir+0x31c>
    2698:	00009717          	auipc	a4,0x9
    269c:	30874703          	lbu	a4,776(a4) # b9a0 <buf>
    26a0:	06600793          	li	a5,102
    26a4:	20f71b63          	bne	a4,a5,28ba <subdir+0x31c>
  close(fd);
    26a8:	8526                	mv	a0,s1
    26aa:	00002097          	auipc	ra,0x2
    26ae:	308080e7          	jalr	776(ra) # 49b2 <close>
  if(remove("dd/dd/ff") != 0){
    26b2:	00003517          	auipc	a0,0x3
    26b6:	68e50513          	addi	a0,a0,1678 # 5d40 <malloc+0xf4e>
    26ba:	00002097          	auipc	ra,0x2
    26be:	37a080e7          	jalr	890(ra) # 4a34 <remove>
    26c2:	20051a63          	bnez	a0,28d6 <subdir+0x338>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    26c6:	4581                	li	a1,0
    26c8:	00003517          	auipc	a0,0x3
    26cc:	67850513          	addi	a0,a0,1656 # 5d40 <malloc+0xf4e>
    26d0:	00002097          	auipc	ra,0x2
    26d4:	2fa080e7          	jalr	762(ra) # 49ca <open>
    26d8:	20055d63          	bgez	a0,28f2 <subdir+0x354>
  if(chdir("dd") != 0){
    26dc:	00003517          	auipc	a0,0x3
    26e0:	5c450513          	addi	a0,a0,1476 # 5ca0 <malloc+0xeae>
    26e4:	00002097          	auipc	ra,0x2
    26e8:	2fe080e7          	jalr	766(ra) # 49e2 <chdir>
    26ec:	22051163          	bnez	a0,290e <subdir+0x370>
  if(chdir("dd/../../dd") != 0){
    26f0:	00003517          	auipc	a0,0x3
    26f4:	73850513          	addi	a0,a0,1848 # 5e28 <malloc+0x1036>
    26f8:	00002097          	auipc	ra,0x2
    26fc:	2ea080e7          	jalr	746(ra) # 49e2 <chdir>
    2700:	22051563          	bnez	a0,292a <subdir+0x38c>
  if(chdir("dd/../../../dd") != 0){
    2704:	00003517          	auipc	a0,0x3
    2708:	75450513          	addi	a0,a0,1876 # 5e58 <malloc+0x1066>
    270c:	00002097          	auipc	ra,0x2
    2710:	2d6080e7          	jalr	726(ra) # 49e2 <chdir>
    2714:	22051963          	bnez	a0,2946 <subdir+0x3a8>
  if(chdir("./..") != 0){
    2718:	00003517          	auipc	a0,0x3
    271c:	77050513          	addi	a0,a0,1904 # 5e88 <malloc+0x1096>
    2720:	00002097          	auipc	ra,0x2
    2724:	2c2080e7          	jalr	706(ra) # 49e2 <chdir>
    2728:	22051d63          	bnez	a0,2962 <subdir+0x3c4>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    272c:	4581                	li	a1,0
    272e:	00003517          	auipc	a0,0x3
    2732:	61250513          	addi	a0,a0,1554 # 5d40 <malloc+0xf4e>
    2736:	00002097          	auipc	ra,0x2
    273a:	294080e7          	jalr	660(ra) # 49ca <open>
    273e:	24055063          	bgez	a0,297e <subdir+0x3e0>
  if(open("dd/ff/ff", O_CREATE|O_RDWR) >= 0){
    2742:	20200593          	li	a1,514
    2746:	00003517          	auipc	a0,0x3
    274a:	79250513          	addi	a0,a0,1938 # 5ed8 <malloc+0x10e6>
    274e:	00002097          	auipc	ra,0x2
    2752:	27c080e7          	jalr	636(ra) # 49ca <open>
    2756:	24055263          	bgez	a0,299a <subdir+0x3fc>
  if(open("dd/xx/ff", O_CREATE|O_RDWR) >= 0){
    275a:	20200593          	li	a1,514
    275e:	00003517          	auipc	a0,0x3
    2762:	7aa50513          	addi	a0,a0,1962 # 5f08 <malloc+0x1116>
    2766:	00002097          	auipc	ra,0x2
    276a:	264080e7          	jalr	612(ra) # 49ca <open>
    276e:	24055463          	bgez	a0,29b6 <subdir+0x418>
  if(open("dd", O_CREATE) >= 0){
    2772:	20000593          	li	a1,512
    2776:	00003517          	auipc	a0,0x3
    277a:	52a50513          	addi	a0,a0,1322 # 5ca0 <malloc+0xeae>
    277e:	00002097          	auipc	ra,0x2
    2782:	24c080e7          	jalr	588(ra) # 49ca <open>
    2786:	24055663          	bgez	a0,29d2 <subdir+0x434>
  if(open("dd", O_RDWR) >= 0){
    278a:	4589                	li	a1,2
    278c:	00003517          	auipc	a0,0x3
    2790:	51450513          	addi	a0,a0,1300 # 5ca0 <malloc+0xeae>
    2794:	00002097          	auipc	ra,0x2
    2798:	236080e7          	jalr	566(ra) # 49ca <open>
    279c:	24055963          	bgez	a0,29ee <subdir+0x450>
  if(open("dd", O_WRONLY) >= 0){
    27a0:	4585                	li	a1,1
    27a2:	00003517          	auipc	a0,0x3
    27a6:	4fe50513          	addi	a0,a0,1278 # 5ca0 <malloc+0xeae>
    27aa:	00002097          	auipc	ra,0x2
    27ae:	220080e7          	jalr	544(ra) # 49ca <open>
    27b2:	24055c63          	bgez	a0,2a0a <subdir+0x46c>
  if(remove("dd/ff") != 0){
    27b6:	00003517          	auipc	a0,0x3
    27ba:	50a50513          	addi	a0,a0,1290 # 5cc0 <malloc+0xece>
    27be:	00002097          	auipc	ra,0x2
    27c2:	276080e7          	jalr	630(ra) # 4a34 <remove>
    27c6:	26051063          	bnez	a0,2a26 <subdir+0x488>
  if(remove("dd") == 0){
    27ca:	00003517          	auipc	a0,0x3
    27ce:	4d650513          	addi	a0,a0,1238 # 5ca0 <malloc+0xeae>
    27d2:	00002097          	auipc	ra,0x2
    27d6:	262080e7          	jalr	610(ra) # 4a34 <remove>
    27da:	26050463          	beqz	a0,2a42 <subdir+0x4a4>
  if(remove("dd/dd") < 0){
    27de:	00004517          	auipc	a0,0x4
    27e2:	80250513          	addi	a0,a0,-2046 # 5fe0 <malloc+0x11ee>
    27e6:	00002097          	auipc	ra,0x2
    27ea:	24e080e7          	jalr	590(ra) # 4a34 <remove>
    27ee:	26054863          	bltz	a0,2a5e <subdir+0x4c0>
  if(remove("dd") < 0){
    27f2:	00003517          	auipc	a0,0x3
    27f6:	4ae50513          	addi	a0,a0,1198 # 5ca0 <malloc+0xeae>
    27fa:	00002097          	auipc	ra,0x2
    27fe:	23a080e7          	jalr	570(ra) # 4a34 <remove>
    2802:	26054c63          	bltz	a0,2a7a <subdir+0x4dc>
}
    2806:	60e2                	ld	ra,24(sp)
    2808:	6442                	ld	s0,16(sp)
    280a:	64a2                	ld	s1,8(sp)
    280c:	6902                	ld	s2,0(sp)
    280e:	6105                	addi	sp,sp,32
    2810:	8082                	ret
    printf("%s: mkdir dd failed\n", s);
    2812:	85ca                	mv	a1,s2
    2814:	00003517          	auipc	a0,0x3
    2818:	49450513          	addi	a0,a0,1172 # 5ca8 <malloc+0xeb6>
    281c:	00002097          	auipc	ra,0x2
    2820:	51e080e7          	jalr	1310(ra) # 4d3a <printf>
    exit(1);
    2824:	4505                	li	a0,1
    2826:	00002097          	auipc	ra,0x2
    282a:	160080e7          	jalr	352(ra) # 4986 <exit>
    printf("%s: create dd/ff failed\n", s);
    282e:	85ca                	mv	a1,s2
    2830:	00003517          	auipc	a0,0x3
    2834:	49850513          	addi	a0,a0,1176 # 5cc8 <malloc+0xed6>
    2838:	00002097          	auipc	ra,0x2
    283c:	502080e7          	jalr	1282(ra) # 4d3a <printf>
    exit(1);
    2840:	4505                	li	a0,1
    2842:	00002097          	auipc	ra,0x2
    2846:	144080e7          	jalr	324(ra) # 4986 <exit>
    printf("%s: remove dd (non-empty dir) succeeded!\n", s);
    284a:	85ca                	mv	a1,s2
    284c:	00003517          	auipc	a0,0x3
    2850:	49c50513          	addi	a0,a0,1180 # 5ce8 <malloc+0xef6>
    2854:	00002097          	auipc	ra,0x2
    2858:	4e6080e7          	jalr	1254(ra) # 4d3a <printf>
    exit(1);
    285c:	4505                	li	a0,1
    285e:	00002097          	auipc	ra,0x2
    2862:	128080e7          	jalr	296(ra) # 4986 <exit>
    printf("subdir mkdir dd/dd failed\n", s);
    2866:	85ca                	mv	a1,s2
    2868:	00003517          	auipc	a0,0x3
    286c:	4b850513          	addi	a0,a0,1208 # 5d20 <malloc+0xf2e>
    2870:	00002097          	auipc	ra,0x2
    2874:	4ca080e7          	jalr	1226(ra) # 4d3a <printf>
    exit(1);
    2878:	4505                	li	a0,1
    287a:	00002097          	auipc	ra,0x2
    287e:	10c080e7          	jalr	268(ra) # 4986 <exit>
    printf("%s: create dd/dd/ff failed\n", s);
    2882:	85ca                	mv	a1,s2
    2884:	00003517          	auipc	a0,0x3
    2888:	4cc50513          	addi	a0,a0,1228 # 5d50 <malloc+0xf5e>
    288c:	00002097          	auipc	ra,0x2
    2890:	4ae080e7          	jalr	1198(ra) # 4d3a <printf>
    exit(1);
    2894:	4505                	li	a0,1
    2896:	00002097          	auipc	ra,0x2
    289a:	0f0080e7          	jalr	240(ra) # 4986 <exit>
    printf("%s: open dd/dd/../ff failed\n", s);
    289e:	85ca                	mv	a1,s2
    28a0:	00003517          	auipc	a0,0x3
    28a4:	4e850513          	addi	a0,a0,1256 # 5d88 <malloc+0xf96>
    28a8:	00002097          	auipc	ra,0x2
    28ac:	492080e7          	jalr	1170(ra) # 4d3a <printf>
    exit(1);
    28b0:	4505                	li	a0,1
    28b2:	00002097          	auipc	ra,0x2
    28b6:	0d4080e7          	jalr	212(ra) # 4986 <exit>
    printf("%s: dd/dd/../ff wrong content\n", s);
    28ba:	85ca                	mv	a1,s2
    28bc:	00003517          	auipc	a0,0x3
    28c0:	4ec50513          	addi	a0,a0,1260 # 5da8 <malloc+0xfb6>
    28c4:	00002097          	auipc	ra,0x2
    28c8:	476080e7          	jalr	1142(ra) # 4d3a <printf>
    exit(1);
    28cc:	4505                	li	a0,1
    28ce:	00002097          	auipc	ra,0x2
    28d2:	0b8080e7          	jalr	184(ra) # 4986 <exit>
    printf("%s: remove dd/dd/ff failed\n", s);
    28d6:	85ca                	mv	a1,s2
    28d8:	00003517          	auipc	a0,0x3
    28dc:	4f050513          	addi	a0,a0,1264 # 5dc8 <malloc+0xfd6>
    28e0:	00002097          	auipc	ra,0x2
    28e4:	45a080e7          	jalr	1114(ra) # 4d3a <printf>
    exit(1);
    28e8:	4505                	li	a0,1
    28ea:	00002097          	auipc	ra,0x2
    28ee:	09c080e7          	jalr	156(ra) # 4986 <exit>
    printf("%s: open (removeed) dd/dd/ff succeeded\n", s);
    28f2:	85ca                	mv	a1,s2
    28f4:	00003517          	auipc	a0,0x3
    28f8:	4f450513          	addi	a0,a0,1268 # 5de8 <malloc+0xff6>
    28fc:	00002097          	auipc	ra,0x2
    2900:	43e080e7          	jalr	1086(ra) # 4d3a <printf>
    exit(1);
    2904:	4505                	li	a0,1
    2906:	00002097          	auipc	ra,0x2
    290a:	080080e7          	jalr	128(ra) # 4986 <exit>
    printf("%s: chdir dd failed\n", s);
    290e:	85ca                	mv	a1,s2
    2910:	00003517          	auipc	a0,0x3
    2914:	50050513          	addi	a0,a0,1280 # 5e10 <malloc+0x101e>
    2918:	00002097          	auipc	ra,0x2
    291c:	422080e7          	jalr	1058(ra) # 4d3a <printf>
    exit(1);
    2920:	4505                	li	a0,1
    2922:	00002097          	auipc	ra,0x2
    2926:	064080e7          	jalr	100(ra) # 4986 <exit>
    printf("%s: chdir dd/../../dd failed\n", s);
    292a:	85ca                	mv	a1,s2
    292c:	00003517          	auipc	a0,0x3
    2930:	50c50513          	addi	a0,a0,1292 # 5e38 <malloc+0x1046>
    2934:	00002097          	auipc	ra,0x2
    2938:	406080e7          	jalr	1030(ra) # 4d3a <printf>
    exit(1);
    293c:	4505                	li	a0,1
    293e:	00002097          	auipc	ra,0x2
    2942:	048080e7          	jalr	72(ra) # 4986 <exit>
    printf("chdir dd/../../dd failed\n", s);
    2946:	85ca                	mv	a1,s2
    2948:	00003517          	auipc	a0,0x3
    294c:	52050513          	addi	a0,a0,1312 # 5e68 <malloc+0x1076>
    2950:	00002097          	auipc	ra,0x2
    2954:	3ea080e7          	jalr	1002(ra) # 4d3a <printf>
    exit(1);
    2958:	4505                	li	a0,1
    295a:	00002097          	auipc	ra,0x2
    295e:	02c080e7          	jalr	44(ra) # 4986 <exit>
    printf("%s: chdir ./.. failed\n", s);
    2962:	85ca                	mv	a1,s2
    2964:	00003517          	auipc	a0,0x3
    2968:	52c50513          	addi	a0,a0,1324 # 5e90 <malloc+0x109e>
    296c:	00002097          	auipc	ra,0x2
    2970:	3ce080e7          	jalr	974(ra) # 4d3a <printf>
    exit(1);
    2974:	4505                	li	a0,1
    2976:	00002097          	auipc	ra,0x2
    297a:	010080e7          	jalr	16(ra) # 4986 <exit>
    printf("%s: open (removeed) dd/dd/ff succeeded!\n", s);
    297e:	85ca                	mv	a1,s2
    2980:	00003517          	auipc	a0,0x3
    2984:	52850513          	addi	a0,a0,1320 # 5ea8 <malloc+0x10b6>
    2988:	00002097          	auipc	ra,0x2
    298c:	3b2080e7          	jalr	946(ra) # 4d3a <printf>
    exit(1);
    2990:	4505                	li	a0,1
    2992:	00002097          	auipc	ra,0x2
    2996:	ff4080e7          	jalr	-12(ra) # 4986 <exit>
    printf("%s: create dd/ff/ff succeeded!\n", s);
    299a:	85ca                	mv	a1,s2
    299c:	00003517          	auipc	a0,0x3
    29a0:	54c50513          	addi	a0,a0,1356 # 5ee8 <malloc+0x10f6>
    29a4:	00002097          	auipc	ra,0x2
    29a8:	396080e7          	jalr	918(ra) # 4d3a <printf>
    exit(1);
    29ac:	4505                	li	a0,1
    29ae:	00002097          	auipc	ra,0x2
    29b2:	fd8080e7          	jalr	-40(ra) # 4986 <exit>
    printf("%s: create dd/xx/ff succeeded!\n", s);
    29b6:	85ca                	mv	a1,s2
    29b8:	00003517          	auipc	a0,0x3
    29bc:	56050513          	addi	a0,a0,1376 # 5f18 <malloc+0x1126>
    29c0:	00002097          	auipc	ra,0x2
    29c4:	37a080e7          	jalr	890(ra) # 4d3a <printf>
    exit(1);
    29c8:	4505                	li	a0,1
    29ca:	00002097          	auipc	ra,0x2
    29ce:	fbc080e7          	jalr	-68(ra) # 4986 <exit>
    printf("%s: create dd succeeded!\n", s);
    29d2:	85ca                	mv	a1,s2
    29d4:	00003517          	auipc	a0,0x3
    29d8:	56450513          	addi	a0,a0,1380 # 5f38 <malloc+0x1146>
    29dc:	00002097          	auipc	ra,0x2
    29e0:	35e080e7          	jalr	862(ra) # 4d3a <printf>
    exit(1);
    29e4:	4505                	li	a0,1
    29e6:	00002097          	auipc	ra,0x2
    29ea:	fa0080e7          	jalr	-96(ra) # 4986 <exit>
    printf("%s: open dd rdwr succeeded!\n", s);
    29ee:	85ca                	mv	a1,s2
    29f0:	00003517          	auipc	a0,0x3
    29f4:	56850513          	addi	a0,a0,1384 # 5f58 <malloc+0x1166>
    29f8:	00002097          	auipc	ra,0x2
    29fc:	342080e7          	jalr	834(ra) # 4d3a <printf>
    exit(1);
    2a00:	4505                	li	a0,1
    2a02:	00002097          	auipc	ra,0x2
    2a06:	f84080e7          	jalr	-124(ra) # 4986 <exit>
    printf("%s: open dd wronly succeeded!\n", s);
    2a0a:	85ca                	mv	a1,s2
    2a0c:	00003517          	auipc	a0,0x3
    2a10:	56c50513          	addi	a0,a0,1388 # 5f78 <malloc+0x1186>
    2a14:	00002097          	auipc	ra,0x2
    2a18:	326080e7          	jalr	806(ra) # 4d3a <printf>
    exit(1);
    2a1c:	4505                	li	a0,1
    2a1e:	00002097          	auipc	ra,0x2
    2a22:	f68080e7          	jalr	-152(ra) # 4986 <exit>
    printf("%s: remove dd/ff failed\n", s);
    2a26:	85ca                	mv	a1,s2
    2a28:	00003517          	auipc	a0,0x3
    2a2c:	57050513          	addi	a0,a0,1392 # 5f98 <malloc+0x11a6>
    2a30:	00002097          	auipc	ra,0x2
    2a34:	30a080e7          	jalr	778(ra) # 4d3a <printf>
    exit(1);
    2a38:	4505                	li	a0,1
    2a3a:	00002097          	auipc	ra,0x2
    2a3e:	f4c080e7          	jalr	-180(ra) # 4986 <exit>
    printf("%s: remove non-empty dd succeeded!\n", s);
    2a42:	85ca                	mv	a1,s2
    2a44:	00003517          	auipc	a0,0x3
    2a48:	57450513          	addi	a0,a0,1396 # 5fb8 <malloc+0x11c6>
    2a4c:	00002097          	auipc	ra,0x2
    2a50:	2ee080e7          	jalr	750(ra) # 4d3a <printf>
    exit(1);
    2a54:	4505                	li	a0,1
    2a56:	00002097          	auipc	ra,0x2
    2a5a:	f30080e7          	jalr	-208(ra) # 4986 <exit>
    printf("%s: remove dd/dd failed\n", s);
    2a5e:	85ca                	mv	a1,s2
    2a60:	00003517          	auipc	a0,0x3
    2a64:	58850513          	addi	a0,a0,1416 # 5fe8 <malloc+0x11f6>
    2a68:	00002097          	auipc	ra,0x2
    2a6c:	2d2080e7          	jalr	722(ra) # 4d3a <printf>
    exit(1);
    2a70:	4505                	li	a0,1
    2a72:	00002097          	auipc	ra,0x2
    2a76:	f14080e7          	jalr	-236(ra) # 4986 <exit>
    printf("%s: remove dd failed\n", s);
    2a7a:	85ca                	mv	a1,s2
    2a7c:	00003517          	auipc	a0,0x3
    2a80:	58c50513          	addi	a0,a0,1420 # 6008 <malloc+0x1216>
    2a84:	00002097          	auipc	ra,0x2
    2a88:	2b6080e7          	jalr	694(ra) # 4d3a <printf>
    exit(1);
    2a8c:	4505                	li	a0,1
    2a8e:	00002097          	auipc	ra,0x2
    2a92:	ef8080e7          	jalr	-264(ra) # 4986 <exit>

0000000000002a96 <rmdot>:
{
    2a96:	1101                	addi	sp,sp,-32
    2a98:	ec06                	sd	ra,24(sp)
    2a9a:	e822                	sd	s0,16(sp)
    2a9c:	e426                	sd	s1,8(sp)
    2a9e:	1000                	addi	s0,sp,32
    2aa0:	84aa                	mv	s1,a0
  if(mkdir("dots") != 0){
    2aa2:	00003517          	auipc	a0,0x3
    2aa6:	57e50513          	addi	a0,a0,1406 # 6020 <malloc+0x122e>
    2aaa:	00002097          	auipc	ra,0x2
    2aae:	f30080e7          	jalr	-208(ra) # 49da <mkdir>
    2ab2:	e549                	bnez	a0,2b3c <rmdot+0xa6>
  if(chdir("dots") != 0){
    2ab4:	00003517          	auipc	a0,0x3
    2ab8:	56c50513          	addi	a0,a0,1388 # 6020 <malloc+0x122e>
    2abc:	00002097          	auipc	ra,0x2
    2ac0:	f26080e7          	jalr	-218(ra) # 49e2 <chdir>
    2ac4:	e951                	bnez	a0,2b58 <rmdot+0xc2>
  if(remove(".") == 0){
    2ac6:	00003517          	auipc	a0,0x3
    2aca:	59250513          	addi	a0,a0,1426 # 6058 <malloc+0x1266>
    2ace:	00002097          	auipc	ra,0x2
    2ad2:	f66080e7          	jalr	-154(ra) # 4a34 <remove>
    2ad6:	cd59                	beqz	a0,2b74 <rmdot+0xde>
  if(remove("..") == 0){
    2ad8:	00003517          	auipc	a0,0x3
    2adc:	5a050513          	addi	a0,a0,1440 # 6078 <malloc+0x1286>
    2ae0:	00002097          	auipc	ra,0x2
    2ae4:	f54080e7          	jalr	-172(ra) # 4a34 <remove>
    2ae8:	c545                	beqz	a0,2b90 <rmdot+0xfa>
  if(chdir("/") != 0){
    2aea:	00003517          	auipc	a0,0x3
    2aee:	17650513          	addi	a0,a0,374 # 5c60 <malloc+0xe6e>
    2af2:	00002097          	auipc	ra,0x2
    2af6:	ef0080e7          	jalr	-272(ra) # 49e2 <chdir>
    2afa:	e94d                	bnez	a0,2bac <rmdot+0x116>
  if(remove("dots/.") == 0){
    2afc:	00003517          	auipc	a0,0x3
    2b00:	59c50513          	addi	a0,a0,1436 # 6098 <malloc+0x12a6>
    2b04:	00002097          	auipc	ra,0x2
    2b08:	f30080e7          	jalr	-208(ra) # 4a34 <remove>
    2b0c:	cd55                	beqz	a0,2bc8 <rmdot+0x132>
  if(remove("dots/..") == 0){
    2b0e:	00003517          	auipc	a0,0x3
    2b12:	5b250513          	addi	a0,a0,1458 # 60c0 <malloc+0x12ce>
    2b16:	00002097          	auipc	ra,0x2
    2b1a:	f1e080e7          	jalr	-226(ra) # 4a34 <remove>
    2b1e:	c179                	beqz	a0,2be4 <rmdot+0x14e>
  if(remove("dots") != 0){
    2b20:	00003517          	auipc	a0,0x3
    2b24:	50050513          	addi	a0,a0,1280 # 6020 <malloc+0x122e>
    2b28:	00002097          	auipc	ra,0x2
    2b2c:	f0c080e7          	jalr	-244(ra) # 4a34 <remove>
    2b30:	e961                	bnez	a0,2c00 <rmdot+0x16a>
}
    2b32:	60e2                	ld	ra,24(sp)
    2b34:	6442                	ld	s0,16(sp)
    2b36:	64a2                	ld	s1,8(sp)
    2b38:	6105                	addi	sp,sp,32
    2b3a:	8082                	ret
    printf("%s: mkdir dots failed\n", s);
    2b3c:	85a6                	mv	a1,s1
    2b3e:	00003517          	auipc	a0,0x3
    2b42:	4ea50513          	addi	a0,a0,1258 # 6028 <malloc+0x1236>
    2b46:	00002097          	auipc	ra,0x2
    2b4a:	1f4080e7          	jalr	500(ra) # 4d3a <printf>
    exit(1);
    2b4e:	4505                	li	a0,1
    2b50:	00002097          	auipc	ra,0x2
    2b54:	e36080e7          	jalr	-458(ra) # 4986 <exit>
    printf("%s: chdir dots failed\n", s);
    2b58:	85a6                	mv	a1,s1
    2b5a:	00003517          	auipc	a0,0x3
    2b5e:	4e650513          	addi	a0,a0,1254 # 6040 <malloc+0x124e>
    2b62:	00002097          	auipc	ra,0x2
    2b66:	1d8080e7          	jalr	472(ra) # 4d3a <printf>
    exit(1);
    2b6a:	4505                	li	a0,1
    2b6c:	00002097          	auipc	ra,0x2
    2b70:	e1a080e7          	jalr	-486(ra) # 4986 <exit>
    printf("%s: rm . worked!\n", s);
    2b74:	85a6                	mv	a1,s1
    2b76:	00003517          	auipc	a0,0x3
    2b7a:	4ea50513          	addi	a0,a0,1258 # 6060 <malloc+0x126e>
    2b7e:	00002097          	auipc	ra,0x2
    2b82:	1bc080e7          	jalr	444(ra) # 4d3a <printf>
    exit(1);
    2b86:	4505                	li	a0,1
    2b88:	00002097          	auipc	ra,0x2
    2b8c:	dfe080e7          	jalr	-514(ra) # 4986 <exit>
    printf("%s: rm .. worked!\n", s);
    2b90:	85a6                	mv	a1,s1
    2b92:	00003517          	auipc	a0,0x3
    2b96:	4ee50513          	addi	a0,a0,1262 # 6080 <malloc+0x128e>
    2b9a:	00002097          	auipc	ra,0x2
    2b9e:	1a0080e7          	jalr	416(ra) # 4d3a <printf>
    exit(1);
    2ba2:	4505                	li	a0,1
    2ba4:	00002097          	auipc	ra,0x2
    2ba8:	de2080e7          	jalr	-542(ra) # 4986 <exit>
    printf("%s: chdir / failed\n", s);
    2bac:	85a6                	mv	a1,s1
    2bae:	00003517          	auipc	a0,0x3
    2bb2:	0ba50513          	addi	a0,a0,186 # 5c68 <malloc+0xe76>
    2bb6:	00002097          	auipc	ra,0x2
    2bba:	184080e7          	jalr	388(ra) # 4d3a <printf>
    exit(1);
    2bbe:	4505                	li	a0,1
    2bc0:	00002097          	auipc	ra,0x2
    2bc4:	dc6080e7          	jalr	-570(ra) # 4986 <exit>
    printf("%s: remove dots/. worked!\n", s);
    2bc8:	85a6                	mv	a1,s1
    2bca:	00003517          	auipc	a0,0x3
    2bce:	4d650513          	addi	a0,a0,1238 # 60a0 <malloc+0x12ae>
    2bd2:	00002097          	auipc	ra,0x2
    2bd6:	168080e7          	jalr	360(ra) # 4d3a <printf>
    exit(1);
    2bda:	4505                	li	a0,1
    2bdc:	00002097          	auipc	ra,0x2
    2be0:	daa080e7          	jalr	-598(ra) # 4986 <exit>
    printf("%s: remove dots/.. worked!\n", s);
    2be4:	85a6                	mv	a1,s1
    2be6:	00003517          	auipc	a0,0x3
    2bea:	4e250513          	addi	a0,a0,1250 # 60c8 <malloc+0x12d6>
    2bee:	00002097          	auipc	ra,0x2
    2bf2:	14c080e7          	jalr	332(ra) # 4d3a <printf>
    exit(1);
    2bf6:	4505                	li	a0,1
    2bf8:	00002097          	auipc	ra,0x2
    2bfc:	d8e080e7          	jalr	-626(ra) # 4986 <exit>
    printf("%s: remove dots failed!\n", s);
    2c00:	85a6                	mv	a1,s1
    2c02:	00003517          	auipc	a0,0x3
    2c06:	4e650513          	addi	a0,a0,1254 # 60e8 <malloc+0x12f6>
    2c0a:	00002097          	auipc	ra,0x2
    2c0e:	130080e7          	jalr	304(ra) # 4d3a <printf>
    exit(1);
    2c12:	4505                	li	a0,1
    2c14:	00002097          	auipc	ra,0x2
    2c18:	d72080e7          	jalr	-654(ra) # 4986 <exit>

0000000000002c1c <dirfile>:
{
    2c1c:	1101                	addi	sp,sp,-32
    2c1e:	ec06                	sd	ra,24(sp)
    2c20:	e822                	sd	s0,16(sp)
    2c22:	e426                	sd	s1,8(sp)
    2c24:	e04a                	sd	s2,0(sp)
    2c26:	1000                	addi	s0,sp,32
    2c28:	892a                	mv	s2,a0
  fd = open("dirfile", O_CREATE);
    2c2a:	20000593          	li	a1,512
    2c2e:	00003517          	auipc	a0,0x3
    2c32:	4da50513          	addi	a0,a0,1242 # 6108 <malloc+0x1316>
    2c36:	00002097          	auipc	ra,0x2
    2c3a:	d94080e7          	jalr	-620(ra) # 49ca <open>
  if(fd < 0){
    2c3e:	0c054d63          	bltz	a0,2d18 <dirfile+0xfc>
  close(fd);
    2c42:	00002097          	auipc	ra,0x2
    2c46:	d70080e7          	jalr	-656(ra) # 49b2 <close>
  if(chdir("dirfile") == 0){
    2c4a:	00003517          	auipc	a0,0x3
    2c4e:	4be50513          	addi	a0,a0,1214 # 6108 <malloc+0x1316>
    2c52:	00002097          	auipc	ra,0x2
    2c56:	d90080e7          	jalr	-624(ra) # 49e2 <chdir>
    2c5a:	cd69                	beqz	a0,2d34 <dirfile+0x118>
  fd = open("dirfile/xx", 0);
    2c5c:	4581                	li	a1,0
    2c5e:	00003517          	auipc	a0,0x3
    2c62:	4f250513          	addi	a0,a0,1266 # 6150 <malloc+0x135e>
    2c66:	00002097          	auipc	ra,0x2
    2c6a:	d64080e7          	jalr	-668(ra) # 49ca <open>
  if(fd >= 0){
    2c6e:	0e055163          	bgez	a0,2d50 <dirfile+0x134>
  fd = open("dirfile/xx", O_CREATE);
    2c72:	20000593          	li	a1,512
    2c76:	00003517          	auipc	a0,0x3
    2c7a:	4da50513          	addi	a0,a0,1242 # 6150 <malloc+0x135e>
    2c7e:	00002097          	auipc	ra,0x2
    2c82:	d4c080e7          	jalr	-692(ra) # 49ca <open>
  if(fd >= 0){
    2c86:	0e055363          	bgez	a0,2d6c <dirfile+0x150>
  if(mkdir("dirfile/xx") == 0){
    2c8a:	00003517          	auipc	a0,0x3
    2c8e:	4c650513          	addi	a0,a0,1222 # 6150 <malloc+0x135e>
    2c92:	00002097          	auipc	ra,0x2
    2c96:	d48080e7          	jalr	-696(ra) # 49da <mkdir>
    2c9a:	c57d                	beqz	a0,2d88 <dirfile+0x16c>
  if(remove("dirfile/xx") == 0){
    2c9c:	00003517          	auipc	a0,0x3
    2ca0:	4b450513          	addi	a0,a0,1204 # 6150 <malloc+0x135e>
    2ca4:	00002097          	auipc	ra,0x2
    2ca8:	d90080e7          	jalr	-624(ra) # 4a34 <remove>
    2cac:	cd65                	beqz	a0,2da4 <dirfile+0x188>
  if(remove("dirfile") != 0){
    2cae:	00003517          	auipc	a0,0x3
    2cb2:	45a50513          	addi	a0,a0,1114 # 6108 <malloc+0x1316>
    2cb6:	00002097          	auipc	ra,0x2
    2cba:	d7e080e7          	jalr	-642(ra) # 4a34 <remove>
    2cbe:	10051163          	bnez	a0,2dc0 <dirfile+0x1a4>
  fd = open(".", O_RDWR);
    2cc2:	4589                	li	a1,2
    2cc4:	00003517          	auipc	a0,0x3
    2cc8:	39450513          	addi	a0,a0,916 # 6058 <malloc+0x1266>
    2ccc:	00002097          	auipc	ra,0x2
    2cd0:	cfe080e7          	jalr	-770(ra) # 49ca <open>
  if(fd >= 0){
    2cd4:	10055463          	bgez	a0,2ddc <dirfile+0x1c0>
  fd = open(".", 0);
    2cd8:	4581                	li	a1,0
    2cda:	00003517          	auipc	a0,0x3
    2cde:	37e50513          	addi	a0,a0,894 # 6058 <malloc+0x1266>
    2ce2:	00002097          	auipc	ra,0x2
    2ce6:	ce8080e7          	jalr	-792(ra) # 49ca <open>
    2cea:	84aa                	mv	s1,a0
  if(write(fd, "x", 1) > 0){
    2cec:	4605                	li	a2,1
    2cee:	00002597          	auipc	a1,0x2
    2cf2:	2ea58593          	addi	a1,a1,746 # 4fd8 <malloc+0x1e6>
    2cf6:	00002097          	auipc	ra,0x2
    2cfa:	cb2080e7          	jalr	-846(ra) # 49a8 <write>
    2cfe:	0ea04d63          	bgtz	a0,2df8 <dirfile+0x1dc>
  close(fd);
    2d02:	8526                	mv	a0,s1
    2d04:	00002097          	auipc	ra,0x2
    2d08:	cae080e7          	jalr	-850(ra) # 49b2 <close>
}
    2d0c:	60e2                	ld	ra,24(sp)
    2d0e:	6442                	ld	s0,16(sp)
    2d10:	64a2                	ld	s1,8(sp)
    2d12:	6902                	ld	s2,0(sp)
    2d14:	6105                	addi	sp,sp,32
    2d16:	8082                	ret
    printf("%s: create dirfile failed\n", s);
    2d18:	85ca                	mv	a1,s2
    2d1a:	00003517          	auipc	a0,0x3
    2d1e:	3f650513          	addi	a0,a0,1014 # 6110 <malloc+0x131e>
    2d22:	00002097          	auipc	ra,0x2
    2d26:	018080e7          	jalr	24(ra) # 4d3a <printf>
    exit(1);
    2d2a:	4505                	li	a0,1
    2d2c:	00002097          	auipc	ra,0x2
    2d30:	c5a080e7          	jalr	-934(ra) # 4986 <exit>
    printf("%s: chdir dirfile succeeded!\n", s);
    2d34:	85ca                	mv	a1,s2
    2d36:	00003517          	auipc	a0,0x3
    2d3a:	3fa50513          	addi	a0,a0,1018 # 6130 <malloc+0x133e>
    2d3e:	00002097          	auipc	ra,0x2
    2d42:	ffc080e7          	jalr	-4(ra) # 4d3a <printf>
    exit(1);
    2d46:	4505                	li	a0,1
    2d48:	00002097          	auipc	ra,0x2
    2d4c:	c3e080e7          	jalr	-962(ra) # 4986 <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    2d50:	85ca                	mv	a1,s2
    2d52:	00003517          	auipc	a0,0x3
    2d56:	40e50513          	addi	a0,a0,1038 # 6160 <malloc+0x136e>
    2d5a:	00002097          	auipc	ra,0x2
    2d5e:	fe0080e7          	jalr	-32(ra) # 4d3a <printf>
    exit(1);
    2d62:	4505                	li	a0,1
    2d64:	00002097          	auipc	ra,0x2
    2d68:	c22080e7          	jalr	-990(ra) # 4986 <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    2d6c:	85ca                	mv	a1,s2
    2d6e:	00003517          	auipc	a0,0x3
    2d72:	3f250513          	addi	a0,a0,1010 # 6160 <malloc+0x136e>
    2d76:	00002097          	auipc	ra,0x2
    2d7a:	fc4080e7          	jalr	-60(ra) # 4d3a <printf>
    exit(1);
    2d7e:	4505                	li	a0,1
    2d80:	00002097          	auipc	ra,0x2
    2d84:	c06080e7          	jalr	-1018(ra) # 4986 <exit>
    printf("%s: mkdir dirfile/xx succeeded!\n", s);
    2d88:	85ca                	mv	a1,s2
    2d8a:	00003517          	auipc	a0,0x3
    2d8e:	3fe50513          	addi	a0,a0,1022 # 6188 <malloc+0x1396>
    2d92:	00002097          	auipc	ra,0x2
    2d96:	fa8080e7          	jalr	-88(ra) # 4d3a <printf>
    exit(1);
    2d9a:	4505                	li	a0,1
    2d9c:	00002097          	auipc	ra,0x2
    2da0:	bea080e7          	jalr	-1046(ra) # 4986 <exit>
    printf("%s: remove dirfile/xx succeeded!\n", s);
    2da4:	85ca                	mv	a1,s2
    2da6:	00003517          	auipc	a0,0x3
    2daa:	40a50513          	addi	a0,a0,1034 # 61b0 <malloc+0x13be>
    2dae:	00002097          	auipc	ra,0x2
    2db2:	f8c080e7          	jalr	-116(ra) # 4d3a <printf>
    exit(1);
    2db6:	4505                	li	a0,1
    2db8:	00002097          	auipc	ra,0x2
    2dbc:	bce080e7          	jalr	-1074(ra) # 4986 <exit>
    printf("%s: remove dirfile failed!\n", s);
    2dc0:	85ca                	mv	a1,s2
    2dc2:	00003517          	auipc	a0,0x3
    2dc6:	41650513          	addi	a0,a0,1046 # 61d8 <malloc+0x13e6>
    2dca:	00002097          	auipc	ra,0x2
    2dce:	f70080e7          	jalr	-144(ra) # 4d3a <printf>
    exit(1);
    2dd2:	4505                	li	a0,1
    2dd4:	00002097          	auipc	ra,0x2
    2dd8:	bb2080e7          	jalr	-1102(ra) # 4986 <exit>
    printf("%s: open . for writing succeeded!\n", s);
    2ddc:	85ca                	mv	a1,s2
    2dde:	00003517          	auipc	a0,0x3
    2de2:	41a50513          	addi	a0,a0,1050 # 61f8 <malloc+0x1406>
    2de6:	00002097          	auipc	ra,0x2
    2dea:	f54080e7          	jalr	-172(ra) # 4d3a <printf>
    exit(1);
    2dee:	4505                	li	a0,1
    2df0:	00002097          	auipc	ra,0x2
    2df4:	b96080e7          	jalr	-1130(ra) # 4986 <exit>
    printf("%s: write . succeeded!\n", s);
    2df8:	85ca                	mv	a1,s2
    2dfa:	00003517          	auipc	a0,0x3
    2dfe:	42650513          	addi	a0,a0,1062 # 6220 <malloc+0x142e>
    2e02:	00002097          	auipc	ra,0x2
    2e06:	f38080e7          	jalr	-200(ra) # 4d3a <printf>
    exit(1);
    2e0a:	4505                	li	a0,1
    2e0c:	00002097          	auipc	ra,0x2
    2e10:	b7a080e7          	jalr	-1158(ra) # 4986 <exit>

0000000000002e14 <iref>:
{
    2e14:	7139                	addi	sp,sp,-64
    2e16:	fc06                	sd	ra,56(sp)
    2e18:	f822                	sd	s0,48(sp)
    2e1a:	f426                	sd	s1,40(sp)
    2e1c:	f04a                	sd	s2,32(sp)
    2e1e:	ec4e                	sd	s3,24(sp)
    2e20:	e852                	sd	s4,16(sp)
    2e22:	e456                	sd	s5,8(sp)
    2e24:	0080                	addi	s0,sp,64
    2e26:	8aaa                	mv	s5,a0
    2e28:	02e00493          	li	s1,46
    if(mkdir("irefd") != 0){
    2e2c:	00003917          	auipc	s2,0x3
    2e30:	40c90913          	addi	s2,s2,1036 # 6238 <malloc+0x1446>
    mkdir("");
    2e34:	00003a17          	auipc	s4,0x3
    2e38:	09ca0a13          	addi	s4,s4,156 # 5ed0 <malloc+0x10de>
    fd = open("xx", O_CREATE);
    2e3c:	00003997          	auipc	s3,0x3
    2e40:	31c98993          	addi	s3,s3,796 # 6158 <malloc+0x1366>
    2e44:	a889                	j	2e96 <iref+0x82>
      printf("%s: mkdir irefd failed\n", s);
    2e46:	85d6                	mv	a1,s5
    2e48:	00003517          	auipc	a0,0x3
    2e4c:	3f850513          	addi	a0,a0,1016 # 6240 <malloc+0x144e>
    2e50:	00002097          	auipc	ra,0x2
    2e54:	eea080e7          	jalr	-278(ra) # 4d3a <printf>
      exit(1);
    2e58:	4505                	li	a0,1
    2e5a:	00002097          	auipc	ra,0x2
    2e5e:	b2c080e7          	jalr	-1236(ra) # 4986 <exit>
      printf("%s: chdir irefd failed\n", s);
    2e62:	85d6                	mv	a1,s5
    2e64:	00003517          	auipc	a0,0x3
    2e68:	3f450513          	addi	a0,a0,1012 # 6258 <malloc+0x1466>
    2e6c:	00002097          	auipc	ra,0x2
    2e70:	ece080e7          	jalr	-306(ra) # 4d3a <printf>
      exit(1);
    2e74:	4505                	li	a0,1
    2e76:	00002097          	auipc	ra,0x2
    2e7a:	b10080e7          	jalr	-1264(ra) # 4986 <exit>
      close(fd);
    2e7e:	00002097          	auipc	ra,0x2
    2e82:	b34080e7          	jalr	-1228(ra) # 49b2 <close>
    2e86:	a091                	j	2eca <iref+0xb6>
    remove("xx");
    2e88:	854e                	mv	a0,s3
    2e8a:	00002097          	auipc	ra,0x2
    2e8e:	baa080e7          	jalr	-1110(ra) # 4a34 <remove>
  for(i = 0; i < NINODE - 4; i++){
    2e92:	34fd                	addiw	s1,s1,-1
    2e94:	c8a9                	beqz	s1,2ee6 <iref+0xd2>
    if(mkdir("irefd") != 0){
    2e96:	854a                	mv	a0,s2
    2e98:	00002097          	auipc	ra,0x2
    2e9c:	b42080e7          	jalr	-1214(ra) # 49da <mkdir>
    2ea0:	f15d                	bnez	a0,2e46 <iref+0x32>
    if(chdir("irefd") != 0){
    2ea2:	854a                	mv	a0,s2
    2ea4:	00002097          	auipc	ra,0x2
    2ea8:	b3e080e7          	jalr	-1218(ra) # 49e2 <chdir>
    2eac:	f95d                	bnez	a0,2e62 <iref+0x4e>
    mkdir("");
    2eae:	8552                	mv	a0,s4
    2eb0:	00002097          	auipc	ra,0x2
    2eb4:	b2a080e7          	jalr	-1238(ra) # 49da <mkdir>
    fd = open("", O_CREATE);
    2eb8:	20000593          	li	a1,512
    2ebc:	8552                	mv	a0,s4
    2ebe:	00002097          	auipc	ra,0x2
    2ec2:	b0c080e7          	jalr	-1268(ra) # 49ca <open>
    if(fd >= 0)
    2ec6:	fa055ce3          	bgez	a0,2e7e <iref+0x6a>
    fd = open("xx", O_CREATE);
    2eca:	20000593          	li	a1,512
    2ece:	854e                	mv	a0,s3
    2ed0:	00002097          	auipc	ra,0x2
    2ed4:	afa080e7          	jalr	-1286(ra) # 49ca <open>
    if(fd >= 0)
    2ed8:	fa0548e3          	bltz	a0,2e88 <iref+0x74>
      close(fd);
    2edc:	00002097          	auipc	ra,0x2
    2ee0:	ad6080e7          	jalr	-1322(ra) # 49b2 <close>
    2ee4:	b755                	j	2e88 <iref+0x74>
    2ee6:	03300493          	li	s1,51
    chdir("..");
    2eea:	00003997          	auipc	s3,0x3
    2eee:	18e98993          	addi	s3,s3,398 # 6078 <malloc+0x1286>
    remove("irefd");
    2ef2:	00003917          	auipc	s2,0x3
    2ef6:	34690913          	addi	s2,s2,838 # 6238 <malloc+0x1446>
    chdir("..");
    2efa:	854e                	mv	a0,s3
    2efc:	00002097          	auipc	ra,0x2
    2f00:	ae6080e7          	jalr	-1306(ra) # 49e2 <chdir>
    remove("irefd");
    2f04:	854a                	mv	a0,s2
    2f06:	00002097          	auipc	ra,0x2
    2f0a:	b2e080e7          	jalr	-1234(ra) # 4a34 <remove>
  for(i = 0; i < NINODE + 1; i++){
    2f0e:	34fd                	addiw	s1,s1,-1
    2f10:	f4ed                	bnez	s1,2efa <iref+0xe6>
  chdir("/");
    2f12:	00003517          	auipc	a0,0x3
    2f16:	d4e50513          	addi	a0,a0,-690 # 5c60 <malloc+0xe6e>
    2f1a:	00002097          	auipc	ra,0x2
    2f1e:	ac8080e7          	jalr	-1336(ra) # 49e2 <chdir>
}
    2f22:	70e2                	ld	ra,56(sp)
    2f24:	7442                	ld	s0,48(sp)
    2f26:	74a2                	ld	s1,40(sp)
    2f28:	7902                	ld	s2,32(sp)
    2f2a:	69e2                	ld	s3,24(sp)
    2f2c:	6a42                	ld	s4,16(sp)
    2f2e:	6aa2                	ld	s5,8(sp)
    2f30:	6121                	addi	sp,sp,64
    2f32:	8082                	ret

0000000000002f34 <openiputtest>:
{
    2f34:	7179                	addi	sp,sp,-48
    2f36:	f406                	sd	ra,40(sp)
    2f38:	f022                	sd	s0,32(sp)
    2f3a:	ec26                	sd	s1,24(sp)
    2f3c:	1800                	addi	s0,sp,48
    2f3e:	84aa                	mv	s1,a0
  if(mkdir("oidir") < 0){
    2f40:	00003517          	auipc	a0,0x3
    2f44:	33050513          	addi	a0,a0,816 # 6270 <malloc+0x147e>
    2f48:	00002097          	auipc	ra,0x2
    2f4c:	a92080e7          	jalr	-1390(ra) # 49da <mkdir>
    2f50:	04054263          	bltz	a0,2f94 <openiputtest+0x60>
  pid = fork();
    2f54:	00002097          	auipc	ra,0x2
    2f58:	a2a080e7          	jalr	-1494(ra) # 497e <fork>
  if(pid < 0){
    2f5c:	04054a63          	bltz	a0,2fb0 <openiputtest+0x7c>
  if(pid == 0){
    2f60:	e93d                	bnez	a0,2fd6 <openiputtest+0xa2>
    int fd = open("oidir", O_RDWR);
    2f62:	4589                	li	a1,2
    2f64:	00003517          	auipc	a0,0x3
    2f68:	30c50513          	addi	a0,a0,780 # 6270 <malloc+0x147e>
    2f6c:	00002097          	auipc	ra,0x2
    2f70:	a5e080e7          	jalr	-1442(ra) # 49ca <open>
    if(fd >= 0){
    2f74:	04054c63          	bltz	a0,2fcc <openiputtest+0x98>
      printf("%s: open directory for write succeeded\n", s);
    2f78:	85a6                	mv	a1,s1
    2f7a:	00003517          	auipc	a0,0x3
    2f7e:	31650513          	addi	a0,a0,790 # 6290 <malloc+0x149e>
    2f82:	00002097          	auipc	ra,0x2
    2f86:	db8080e7          	jalr	-584(ra) # 4d3a <printf>
      exit(1);
    2f8a:	4505                	li	a0,1
    2f8c:	00002097          	auipc	ra,0x2
    2f90:	9fa080e7          	jalr	-1542(ra) # 4986 <exit>
    printf("%s: mkdir oidir failed\n", s);
    2f94:	85a6                	mv	a1,s1
    2f96:	00003517          	auipc	a0,0x3
    2f9a:	2e250513          	addi	a0,a0,738 # 6278 <malloc+0x1486>
    2f9e:	00002097          	auipc	ra,0x2
    2fa2:	d9c080e7          	jalr	-612(ra) # 4d3a <printf>
    exit(1);
    2fa6:	4505                	li	a0,1
    2fa8:	00002097          	auipc	ra,0x2
    2fac:	9de080e7          	jalr	-1570(ra) # 4986 <exit>
    printf("%s: fork failed\n", s);
    2fb0:	85a6                	mv	a1,s1
    2fb2:	00002517          	auipc	a0,0x2
    2fb6:	64650513          	addi	a0,a0,1606 # 55f8 <malloc+0x806>
    2fba:	00002097          	auipc	ra,0x2
    2fbe:	d80080e7          	jalr	-640(ra) # 4d3a <printf>
    exit(1);
    2fc2:	4505                	li	a0,1
    2fc4:	00002097          	auipc	ra,0x2
    2fc8:	9c2080e7          	jalr	-1598(ra) # 4986 <exit>
    exit(0);
    2fcc:	4501                	li	a0,0
    2fce:	00002097          	auipc	ra,0x2
    2fd2:	9b8080e7          	jalr	-1608(ra) # 4986 <exit>
  sleep(1);
    2fd6:	4505                	li	a0,1
    2fd8:	00002097          	auipc	ra,0x2
    2fdc:	a2c080e7          	jalr	-1492(ra) # 4a04 <sleep>
  if(remove("oidir") != 0){
    2fe0:	00003517          	auipc	a0,0x3
    2fe4:	29050513          	addi	a0,a0,656 # 6270 <malloc+0x147e>
    2fe8:	00002097          	auipc	ra,0x2
    2fec:	a4c080e7          	jalr	-1460(ra) # 4a34 <remove>
    2ff0:	cd19                	beqz	a0,300e <openiputtest+0xda>
    printf("%s: remove failed\n", s);
    2ff2:	85a6                	mv	a1,s1
    2ff4:	00003517          	auipc	a0,0x3
    2ff8:	2c450513          	addi	a0,a0,708 # 62b8 <malloc+0x14c6>
    2ffc:	00002097          	auipc	ra,0x2
    3000:	d3e080e7          	jalr	-706(ra) # 4d3a <printf>
    exit(1);
    3004:	4505                	li	a0,1
    3006:	00002097          	auipc	ra,0x2
    300a:	980080e7          	jalr	-1664(ra) # 4986 <exit>
  wait(&xstatus);
    300e:	fdc40513          	addi	a0,s0,-36
    3012:	00002097          	auipc	ra,0x2
    3016:	97e080e7          	jalr	-1666(ra) # 4990 <wait>
  exit(xstatus);
    301a:	fdc42503          	lw	a0,-36(s0)
    301e:	00002097          	auipc	ra,0x2
    3022:	968080e7          	jalr	-1688(ra) # 4986 <exit>

0000000000003026 <forkforkfork>:
{
    3026:	1101                	addi	sp,sp,-32
    3028:	ec06                	sd	ra,24(sp)
    302a:	e822                	sd	s0,16(sp)
    302c:	e426                	sd	s1,8(sp)
    302e:	1000                	addi	s0,sp,32
    3030:	84aa                	mv	s1,a0
  remove("stopforking");
    3032:	00003517          	auipc	a0,0x3
    3036:	29e50513          	addi	a0,a0,670 # 62d0 <malloc+0x14de>
    303a:	00002097          	auipc	ra,0x2
    303e:	9fa080e7          	jalr	-1542(ra) # 4a34 <remove>
  int pid = fork();
    3042:	00002097          	auipc	ra,0x2
    3046:	93c080e7          	jalr	-1732(ra) # 497e <fork>
  if(pid < 0){
    304a:	04054d63          	bltz	a0,30a4 <forkforkfork+0x7e>
  if(pid == 0){
    304e:	c92d                	beqz	a0,30c0 <forkforkfork+0x9a>
  sleep(20); // two seconds
    3050:	4551                	li	a0,20
    3052:	00002097          	auipc	ra,0x2
    3056:	9b2080e7          	jalr	-1614(ra) # 4a04 <sleep>
  close(open("stopforking", O_CREATE|O_RDWR));
    305a:	20200593          	li	a1,514
    305e:	00003517          	auipc	a0,0x3
    3062:	27250513          	addi	a0,a0,626 # 62d0 <malloc+0x14de>
    3066:	00002097          	auipc	ra,0x2
    306a:	964080e7          	jalr	-1692(ra) # 49ca <open>
    306e:	00002097          	auipc	ra,0x2
    3072:	944080e7          	jalr	-1724(ra) # 49b2 <close>
  wait(0);
    3076:	4501                	li	a0,0
    3078:	00002097          	auipc	ra,0x2
    307c:	918080e7          	jalr	-1768(ra) # 4990 <wait>
  sleep(10); // one second
    3080:	4529                	li	a0,10
    3082:	00002097          	auipc	ra,0x2
    3086:	982080e7          	jalr	-1662(ra) # 4a04 <sleep>
  remove("stopforking");
    308a:	00003517          	auipc	a0,0x3
    308e:	24650513          	addi	a0,a0,582 # 62d0 <malloc+0x14de>
    3092:	00002097          	auipc	ra,0x2
    3096:	9a2080e7          	jalr	-1630(ra) # 4a34 <remove>
}
    309a:	60e2                	ld	ra,24(sp)
    309c:	6442                	ld	s0,16(sp)
    309e:	64a2                	ld	s1,8(sp)
    30a0:	6105                	addi	sp,sp,32
    30a2:	8082                	ret
    printf("%s: fork failed", s);
    30a4:	85a6                	mv	a1,s1
    30a6:	00002517          	auipc	a0,0x2
    30aa:	71250513          	addi	a0,a0,1810 # 57b8 <malloc+0x9c6>
    30ae:	00002097          	auipc	ra,0x2
    30b2:	c8c080e7          	jalr	-884(ra) # 4d3a <printf>
    exit(1);
    30b6:	4505                	li	a0,1
    30b8:	00002097          	auipc	ra,0x2
    30bc:	8ce080e7          	jalr	-1842(ra) # 4986 <exit>
      int fd = open("stopforking", 0);
    30c0:	00003497          	auipc	s1,0x3
    30c4:	21048493          	addi	s1,s1,528 # 62d0 <malloc+0x14de>
    30c8:	4581                	li	a1,0
    30ca:	8526                	mv	a0,s1
    30cc:	00002097          	auipc	ra,0x2
    30d0:	8fe080e7          	jalr	-1794(ra) # 49ca <open>
      if(fd >= 0){
    30d4:	02055763          	bgez	a0,3102 <forkforkfork+0xdc>
      if(fork() < 0){
    30d8:	00002097          	auipc	ra,0x2
    30dc:	8a6080e7          	jalr	-1882(ra) # 497e <fork>
    30e0:	fe0554e3          	bgez	a0,30c8 <forkforkfork+0xa2>
        close(open("stopforking", O_CREATE|O_RDWR));
    30e4:	20200593          	li	a1,514
    30e8:	00003517          	auipc	a0,0x3
    30ec:	1e850513          	addi	a0,a0,488 # 62d0 <malloc+0x14de>
    30f0:	00002097          	auipc	ra,0x2
    30f4:	8da080e7          	jalr	-1830(ra) # 49ca <open>
    30f8:	00002097          	auipc	ra,0x2
    30fc:	8ba080e7          	jalr	-1862(ra) # 49b2 <close>
    3100:	b7e1                	j	30c8 <forkforkfork+0xa2>
        exit(0);
    3102:	4501                	li	a0,0
    3104:	00002097          	auipc	ra,0x2
    3108:	882080e7          	jalr	-1918(ra) # 4986 <exit>

000000000000310c <preempt>:
{
    310c:	7139                	addi	sp,sp,-64
    310e:	fc06                	sd	ra,56(sp)
    3110:	f822                	sd	s0,48(sp)
    3112:	f426                	sd	s1,40(sp)
    3114:	f04a                	sd	s2,32(sp)
    3116:	ec4e                	sd	s3,24(sp)
    3118:	e852                	sd	s4,16(sp)
    311a:	0080                	addi	s0,sp,64
    311c:	892a                	mv	s2,a0
  pid1 = fork();
    311e:	00002097          	auipc	ra,0x2
    3122:	860080e7          	jalr	-1952(ra) # 497e <fork>
  if(pid1 < 0) {
    3126:	00054563          	bltz	a0,3130 <preempt+0x24>
    312a:	84aa                	mv	s1,a0
  if(pid1 == 0)
    312c:	ed19                	bnez	a0,314a <preempt+0x3e>
    for(;;)
    312e:	a001                	j	312e <preempt+0x22>
    printf("%s: fork failed");
    3130:	00002517          	auipc	a0,0x2
    3134:	68850513          	addi	a0,a0,1672 # 57b8 <malloc+0x9c6>
    3138:	00002097          	auipc	ra,0x2
    313c:	c02080e7          	jalr	-1022(ra) # 4d3a <printf>
    exit(1);
    3140:	4505                	li	a0,1
    3142:	00002097          	auipc	ra,0x2
    3146:	844080e7          	jalr	-1980(ra) # 4986 <exit>
  pid2 = fork();
    314a:	00002097          	auipc	ra,0x2
    314e:	834080e7          	jalr	-1996(ra) # 497e <fork>
    3152:	89aa                	mv	s3,a0
  if(pid2 < 0) {
    3154:	00054463          	bltz	a0,315c <preempt+0x50>
  if(pid2 == 0)
    3158:	e105                	bnez	a0,3178 <preempt+0x6c>
    for(;;)
    315a:	a001                	j	315a <preempt+0x4e>
    printf("%s: fork failed\n", s);
    315c:	85ca                	mv	a1,s2
    315e:	00002517          	auipc	a0,0x2
    3162:	49a50513          	addi	a0,a0,1178 # 55f8 <malloc+0x806>
    3166:	00002097          	auipc	ra,0x2
    316a:	bd4080e7          	jalr	-1068(ra) # 4d3a <printf>
    exit(1);
    316e:	4505                	li	a0,1
    3170:	00002097          	auipc	ra,0x2
    3174:	816080e7          	jalr	-2026(ra) # 4986 <exit>
  pipe(pfds);
    3178:	fc840513          	addi	a0,s0,-56
    317c:	00002097          	auipc	ra,0x2
    3180:	81c080e7          	jalr	-2020(ra) # 4998 <pipe>
  pid3 = fork();
    3184:	00001097          	auipc	ra,0x1
    3188:	7fa080e7          	jalr	2042(ra) # 497e <fork>
    318c:	8a2a                	mv	s4,a0
  if(pid3 < 0) {
    318e:	02054e63          	bltz	a0,31ca <preempt+0xbe>
  if(pid3 == 0){
    3192:	e13d                	bnez	a0,31f8 <preempt+0xec>
    close(pfds[0]);
    3194:	fc842503          	lw	a0,-56(s0)
    3198:	00002097          	auipc	ra,0x2
    319c:	81a080e7          	jalr	-2022(ra) # 49b2 <close>
    if(write(pfds[1], "x", 1) != 1)
    31a0:	4605                	li	a2,1
    31a2:	00002597          	auipc	a1,0x2
    31a6:	e3658593          	addi	a1,a1,-458 # 4fd8 <malloc+0x1e6>
    31aa:	fcc42503          	lw	a0,-52(s0)
    31ae:	00001097          	auipc	ra,0x1
    31b2:	7fa080e7          	jalr	2042(ra) # 49a8 <write>
    31b6:	4785                	li	a5,1
    31b8:	02f51763          	bne	a0,a5,31e6 <preempt+0xda>
    close(pfds[1]);
    31bc:	fcc42503          	lw	a0,-52(s0)
    31c0:	00001097          	auipc	ra,0x1
    31c4:	7f2080e7          	jalr	2034(ra) # 49b2 <close>
    for(;;)
    31c8:	a001                	j	31c8 <preempt+0xbc>
     printf("%s: fork failed\n", s);
    31ca:	85ca                	mv	a1,s2
    31cc:	00002517          	auipc	a0,0x2
    31d0:	42c50513          	addi	a0,a0,1068 # 55f8 <malloc+0x806>
    31d4:	00002097          	auipc	ra,0x2
    31d8:	b66080e7          	jalr	-1178(ra) # 4d3a <printf>
     exit(1);
    31dc:	4505                	li	a0,1
    31de:	00001097          	auipc	ra,0x1
    31e2:	7a8080e7          	jalr	1960(ra) # 4986 <exit>
      printf("%s: preempt write error");
    31e6:	00003517          	auipc	a0,0x3
    31ea:	0fa50513          	addi	a0,a0,250 # 62e0 <malloc+0x14ee>
    31ee:	00002097          	auipc	ra,0x2
    31f2:	b4c080e7          	jalr	-1204(ra) # 4d3a <printf>
    31f6:	b7d9                	j	31bc <preempt+0xb0>
  close(pfds[1]);
    31f8:	fcc42503          	lw	a0,-52(s0)
    31fc:	00001097          	auipc	ra,0x1
    3200:	7b6080e7          	jalr	1974(ra) # 49b2 <close>
  if(read(pfds[0], buf, sizeof(buf)) != 1){
    3204:	6609                	lui	a2,0x2
    3206:	80060613          	addi	a2,a2,-2048 # 1800 <forkfork+0xa>
    320a:	00008597          	auipc	a1,0x8
    320e:	79658593          	addi	a1,a1,1942 # b9a0 <buf>
    3212:	fc842503          	lw	a0,-56(s0)
    3216:	00001097          	auipc	ra,0x1
    321a:	78a080e7          	jalr	1930(ra) # 49a0 <read>
    321e:	4785                	li	a5,1
    3220:	02f50263          	beq	a0,a5,3244 <preempt+0x138>
    printf("%s: preempt read error");
    3224:	00003517          	auipc	a0,0x3
    3228:	0d450513          	addi	a0,a0,212 # 62f8 <malloc+0x1506>
    322c:	00002097          	auipc	ra,0x2
    3230:	b0e080e7          	jalr	-1266(ra) # 4d3a <printf>
}
    3234:	70e2                	ld	ra,56(sp)
    3236:	7442                	ld	s0,48(sp)
    3238:	74a2                	ld	s1,40(sp)
    323a:	7902                	ld	s2,32(sp)
    323c:	69e2                	ld	s3,24(sp)
    323e:	6a42                	ld	s4,16(sp)
    3240:	6121                	addi	sp,sp,64
    3242:	8082                	ret
  close(pfds[0]);
    3244:	fc842503          	lw	a0,-56(s0)
    3248:	00001097          	auipc	ra,0x1
    324c:	76a080e7          	jalr	1898(ra) # 49b2 <close>
  printf("kill... ");
    3250:	00003517          	auipc	a0,0x3
    3254:	0c050513          	addi	a0,a0,192 # 6310 <malloc+0x151e>
    3258:	00002097          	auipc	ra,0x2
    325c:	ae2080e7          	jalr	-1310(ra) # 4d3a <printf>
  kill(pid1);
    3260:	8526                	mv	a0,s1
    3262:	00001097          	auipc	ra,0x1
    3266:	758080e7          	jalr	1880(ra) # 49ba <kill>
  kill(pid2);
    326a:	854e                	mv	a0,s3
    326c:	00001097          	auipc	ra,0x1
    3270:	74e080e7          	jalr	1870(ra) # 49ba <kill>
  kill(pid3);
    3274:	8552                	mv	a0,s4
    3276:	00001097          	auipc	ra,0x1
    327a:	744080e7          	jalr	1860(ra) # 49ba <kill>
  printf("wait... ");
    327e:	00003517          	auipc	a0,0x3
    3282:	0a250513          	addi	a0,a0,162 # 6320 <malloc+0x152e>
    3286:	00002097          	auipc	ra,0x2
    328a:	ab4080e7          	jalr	-1356(ra) # 4d3a <printf>
  wait(0);
    328e:	4501                	li	a0,0
    3290:	00001097          	auipc	ra,0x1
    3294:	700080e7          	jalr	1792(ra) # 4990 <wait>
  wait(0);
    3298:	4501                	li	a0,0
    329a:	00001097          	auipc	ra,0x1
    329e:	6f6080e7          	jalr	1782(ra) # 4990 <wait>
  wait(0);
    32a2:	4501                	li	a0,0
    32a4:	00001097          	auipc	ra,0x1
    32a8:	6ec080e7          	jalr	1772(ra) # 4990 <wait>
    32ac:	b761                	j	3234 <preempt+0x128>

00000000000032ae <sbrkfail>:
{
    32ae:	7119                	addi	sp,sp,-128
    32b0:	fc86                	sd	ra,120(sp)
    32b2:	f8a2                	sd	s0,112(sp)
    32b4:	f4a6                	sd	s1,104(sp)
    32b6:	f0ca                	sd	s2,96(sp)
    32b8:	ecce                	sd	s3,88(sp)
    32ba:	e8d2                	sd	s4,80(sp)
    32bc:	e4d6                	sd	s5,72(sp)
    32be:	e0da                	sd	s6,64(sp)
    32c0:	0100                	addi	s0,sp,128
    32c2:	8b2a                	mv	s6,a0
  if(pipe(fds) != 0){
    32c4:	fb040513          	addi	a0,s0,-80
    32c8:	00001097          	auipc	ra,0x1
    32cc:	6d0080e7          	jalr	1744(ra) # 4998 <pipe>
    32d0:	e911                	bnez	a0,32e4 <sbrkfail+0x36>
    32d2:	f8040493          	addi	s1,s0,-128
    32d6:	fa840993          	addi	s3,s0,-88
    32da:	8926                	mv	s2,s1
    if(pids[i] != -1)
    32dc:	5a7d                	li	s4,-1
      read(fds[0], &scratch, 1);
    32de:	faf40a93          	addi	s5,s0,-81
    32e2:	a085                	j	3342 <sbrkfail+0x94>
    printf("%s: pipe() failed\n", s);
    32e4:	85da                	mv	a1,s6
    32e6:	00002517          	auipc	a0,0x2
    32ea:	41a50513          	addi	a0,a0,1050 # 5700 <malloc+0x90e>
    32ee:	00002097          	auipc	ra,0x2
    32f2:	a4c080e7          	jalr	-1460(ra) # 4d3a <printf>
    exit(1);
    32f6:	4505                	li	a0,1
    32f8:	00001097          	auipc	ra,0x1
    32fc:	68e080e7          	jalr	1678(ra) # 4986 <exit>
      sbrk(BIG - (uint64)sbrk(0));
    3300:	00001097          	auipc	ra,0x1
    3304:	6fc080e7          	jalr	1788(ra) # 49fc <sbrk>
    3308:	064007b7          	lui	a5,0x6400
    330c:	40a7853b          	subw	a0,a5,a0
    3310:	00001097          	auipc	ra,0x1
    3314:	6ec080e7          	jalr	1772(ra) # 49fc <sbrk>
      write(fds[1], "x", 1);
    3318:	4605                	li	a2,1
    331a:	00002597          	auipc	a1,0x2
    331e:	cbe58593          	addi	a1,a1,-834 # 4fd8 <malloc+0x1e6>
    3322:	fb442503          	lw	a0,-76(s0)
    3326:	00001097          	auipc	ra,0x1
    332a:	682080e7          	jalr	1666(ra) # 49a8 <write>
      for(;;) sleep(1000);
    332e:	3e800513          	li	a0,1000
    3332:	00001097          	auipc	ra,0x1
    3336:	6d2080e7          	jalr	1746(ra) # 4a04 <sleep>
    333a:	bfd5                	j	332e <sbrkfail+0x80>
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    333c:	0911                	addi	s2,s2,4
    333e:	03390463          	beq	s2,s3,3366 <sbrkfail+0xb8>
    if((pids[i] = fork()) == 0){
    3342:	00001097          	auipc	ra,0x1
    3346:	63c080e7          	jalr	1596(ra) # 497e <fork>
    334a:	00a92023          	sw	a0,0(s2)
    334e:	d94d                	beqz	a0,3300 <sbrkfail+0x52>
    if(pids[i] != -1)
    3350:	ff4506e3          	beq	a0,s4,333c <sbrkfail+0x8e>
      read(fds[0], &scratch, 1);
    3354:	4605                	li	a2,1
    3356:	85d6                	mv	a1,s5
    3358:	fb042503          	lw	a0,-80(s0)
    335c:	00001097          	auipc	ra,0x1
    3360:	644080e7          	jalr	1604(ra) # 49a0 <read>
    3364:	bfe1                	j	333c <sbrkfail+0x8e>
  c = sbrk(PGSIZE);
    3366:	6505                	lui	a0,0x1
    3368:	00001097          	auipc	ra,0x1
    336c:	694080e7          	jalr	1684(ra) # 49fc <sbrk>
    3370:	8a2a                	mv	s4,a0
    if(pids[i] == -1)
    3372:	597d                	li	s2,-1
    3374:	a021                	j	337c <sbrkfail+0xce>
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    3376:	0491                	addi	s1,s1,4
    3378:	01348f63          	beq	s1,s3,3396 <sbrkfail+0xe8>
    if(pids[i] == -1)
    337c:	4088                	lw	a0,0(s1)
    337e:	ff250ce3          	beq	a0,s2,3376 <sbrkfail+0xc8>
    kill(pids[i]);
    3382:	00001097          	auipc	ra,0x1
    3386:	638080e7          	jalr	1592(ra) # 49ba <kill>
    wait(0);
    338a:	4501                	li	a0,0
    338c:	00001097          	auipc	ra,0x1
    3390:	604080e7          	jalr	1540(ra) # 4990 <wait>
    3394:	b7cd                	j	3376 <sbrkfail+0xc8>
  if(c == (char*)0xffffffffffffffffL){
    3396:	57fd                	li	a5,-1
    3398:	04fa0263          	beq	s4,a5,33dc <sbrkfail+0x12e>
  pid = fork();
    339c:	00001097          	auipc	ra,0x1
    33a0:	5e2080e7          	jalr	1506(ra) # 497e <fork>
    33a4:	84aa                	mv	s1,a0
  if(pid < 0){
    33a6:	04054963          	bltz	a0,33f8 <sbrkfail+0x14a>
  if(pid == 0){
    33aa:	c52d                	beqz	a0,3414 <sbrkfail+0x166>
  wait(&xstatus);
    33ac:	fbc40513          	addi	a0,s0,-68
    33b0:	00001097          	auipc	ra,0x1
    33b4:	5e0080e7          	jalr	1504(ra) # 4990 <wait>
  if(xstatus != -1 && xstatus != 2)
    33b8:	fbc42783          	lw	a5,-68(s0)
    33bc:	577d                	li	a4,-1
    33be:	00e78563          	beq	a5,a4,33c8 <sbrkfail+0x11a>
    33c2:	4709                	li	a4,2
    33c4:	08e79d63          	bne	a5,a4,345e <sbrkfail+0x1b0>
}
    33c8:	70e6                	ld	ra,120(sp)
    33ca:	7446                	ld	s0,112(sp)
    33cc:	74a6                	ld	s1,104(sp)
    33ce:	7906                	ld	s2,96(sp)
    33d0:	69e6                	ld	s3,88(sp)
    33d2:	6a46                	ld	s4,80(sp)
    33d4:	6aa6                	ld	s5,72(sp)
    33d6:	6b06                	ld	s6,64(sp)
    33d8:	6109                	addi	sp,sp,128
    33da:	8082                	ret
    printf("%s: failed sbrk leaked memory\n", s);
    33dc:	85da                	mv	a1,s6
    33de:	00003517          	auipc	a0,0x3
    33e2:	f5250513          	addi	a0,a0,-174 # 6330 <malloc+0x153e>
    33e6:	00002097          	auipc	ra,0x2
    33ea:	954080e7          	jalr	-1708(ra) # 4d3a <printf>
    exit(1);
    33ee:	4505                	li	a0,1
    33f0:	00001097          	auipc	ra,0x1
    33f4:	596080e7          	jalr	1430(ra) # 4986 <exit>
    printf("%s: fork failed\n", s);
    33f8:	85da                	mv	a1,s6
    33fa:	00002517          	auipc	a0,0x2
    33fe:	1fe50513          	addi	a0,a0,510 # 55f8 <malloc+0x806>
    3402:	00002097          	auipc	ra,0x2
    3406:	938080e7          	jalr	-1736(ra) # 4d3a <printf>
    exit(1);
    340a:	4505                	li	a0,1
    340c:	00001097          	auipc	ra,0x1
    3410:	57a080e7          	jalr	1402(ra) # 4986 <exit>
    a = sbrk(0);
    3414:	4501                	li	a0,0
    3416:	00001097          	auipc	ra,0x1
    341a:	5e6080e7          	jalr	1510(ra) # 49fc <sbrk>
    341e:	892a                	mv	s2,a0
    sbrk(10*BIG);
    3420:	3e800537          	lui	a0,0x3e800
    3424:	00001097          	auipc	ra,0x1
    3428:	5d8080e7          	jalr	1496(ra) # 49fc <sbrk>
    for (i = 0; i < 10*BIG; i += PGSIZE) {
    342c:	87ca                	mv	a5,s2
    342e:	3e800737          	lui	a4,0x3e800
    3432:	993a                	add	s2,s2,a4
    3434:	6705                	lui	a4,0x1
      n += *(a+i);
    3436:	0007c683          	lbu	a3,0(a5) # 6400000 <__BSS_END__+0x63f2e48>
    343a:	9cb5                	addw	s1,s1,a3
    for (i = 0; i < 10*BIG; i += PGSIZE) {
    343c:	97ba                	add	a5,a5,a4
    343e:	fef91ce3          	bne	s2,a5,3436 <sbrkfail+0x188>
    printf("%s: allocate a lot of memory succeeded %d\n", n);
    3442:	85a6                	mv	a1,s1
    3444:	00003517          	auipc	a0,0x3
    3448:	f0c50513          	addi	a0,a0,-244 # 6350 <malloc+0x155e>
    344c:	00002097          	auipc	ra,0x2
    3450:	8ee080e7          	jalr	-1810(ra) # 4d3a <printf>
    exit(1);
    3454:	4505                	li	a0,1
    3456:	00001097          	auipc	ra,0x1
    345a:	530080e7          	jalr	1328(ra) # 4986 <exit>
    exit(1);
    345e:	4505                	li	a0,1
    3460:	00001097          	auipc	ra,0x1
    3464:	526080e7          	jalr	1318(ra) # 4986 <exit>

0000000000003468 <reparent>:
{
    3468:	7179                	addi	sp,sp,-48
    346a:	f406                	sd	ra,40(sp)
    346c:	f022                	sd	s0,32(sp)
    346e:	ec26                	sd	s1,24(sp)
    3470:	e84a                	sd	s2,16(sp)
    3472:	e44e                	sd	s3,8(sp)
    3474:	e052                	sd	s4,0(sp)
    3476:	1800                	addi	s0,sp,48
    3478:	89aa                	mv	s3,a0
  int master_pid = getpid();
    347a:	00001097          	auipc	ra,0x1
    347e:	578080e7          	jalr	1400(ra) # 49f2 <getpid>
    3482:	8a2a                	mv	s4,a0
    3484:	0c800913          	li	s2,200
    int pid = fork();
    3488:	00001097          	auipc	ra,0x1
    348c:	4f6080e7          	jalr	1270(ra) # 497e <fork>
    3490:	84aa                	mv	s1,a0
    if(pid < 0){
    3492:	02054263          	bltz	a0,34b6 <reparent+0x4e>
    if(pid){
    3496:	cd21                	beqz	a0,34ee <reparent+0x86>
      if(wait(0) != pid){
    3498:	4501                	li	a0,0
    349a:	00001097          	auipc	ra,0x1
    349e:	4f6080e7          	jalr	1270(ra) # 4990 <wait>
    34a2:	02951863          	bne	a0,s1,34d2 <reparent+0x6a>
  for(int i = 0; i < 200; i++){
    34a6:	397d                	addiw	s2,s2,-1
    34a8:	fe0910e3          	bnez	s2,3488 <reparent+0x20>
  exit(0);
    34ac:	4501                	li	a0,0
    34ae:	00001097          	auipc	ra,0x1
    34b2:	4d8080e7          	jalr	1240(ra) # 4986 <exit>
      printf("%s: fork failed\n", s);
    34b6:	85ce                	mv	a1,s3
    34b8:	00002517          	auipc	a0,0x2
    34bc:	14050513          	addi	a0,a0,320 # 55f8 <malloc+0x806>
    34c0:	00002097          	auipc	ra,0x2
    34c4:	87a080e7          	jalr	-1926(ra) # 4d3a <printf>
      exit(1);
    34c8:	4505                	li	a0,1
    34ca:	00001097          	auipc	ra,0x1
    34ce:	4bc080e7          	jalr	1212(ra) # 4986 <exit>
        printf("%s: wait wrong pid\n", s);
    34d2:	85ce                	mv	a1,s3
    34d4:	00002517          	auipc	a0,0x2
    34d8:	2ac50513          	addi	a0,a0,684 # 5780 <malloc+0x98e>
    34dc:	00002097          	auipc	ra,0x2
    34e0:	85e080e7          	jalr	-1954(ra) # 4d3a <printf>
        exit(1);
    34e4:	4505                	li	a0,1
    34e6:	00001097          	auipc	ra,0x1
    34ea:	4a0080e7          	jalr	1184(ra) # 4986 <exit>
      int pid2 = fork();
    34ee:	00001097          	auipc	ra,0x1
    34f2:	490080e7          	jalr	1168(ra) # 497e <fork>
      if(pid2 < 0){
    34f6:	00054763          	bltz	a0,3504 <reparent+0x9c>
      exit(0);
    34fa:	4501                	li	a0,0
    34fc:	00001097          	auipc	ra,0x1
    3500:	48a080e7          	jalr	1162(ra) # 4986 <exit>
        kill(master_pid);
    3504:	8552                	mv	a0,s4
    3506:	00001097          	auipc	ra,0x1
    350a:	4b4080e7          	jalr	1204(ra) # 49ba <kill>
        exit(1);
    350e:	4505                	li	a0,1
    3510:	00001097          	auipc	ra,0x1
    3514:	476080e7          	jalr	1142(ra) # 4986 <exit>

0000000000003518 <mem>:
{
    3518:	7139                	addi	sp,sp,-64
    351a:	fc06                	sd	ra,56(sp)
    351c:	f822                	sd	s0,48(sp)
    351e:	f426                	sd	s1,40(sp)
    3520:	f04a                	sd	s2,32(sp)
    3522:	ec4e                	sd	s3,24(sp)
    3524:	0080                	addi	s0,sp,64
    3526:	89aa                	mv	s3,a0
  if((pid = fork()) == 0){
    3528:	00001097          	auipc	ra,0x1
    352c:	456080e7          	jalr	1110(ra) # 497e <fork>
    m1 = 0;
    3530:	4481                	li	s1,0
    while((m2 = malloc(10001)) != 0){
    3532:	6909                	lui	s2,0x2
    3534:	71190913          	addi	s2,s2,1809 # 2711 <subdir+0x173>
  if((pid = fork()) == 0){
    3538:	c115                	beqz	a0,355c <mem+0x44>
    wait(&xstatus);
    353a:	fcc40513          	addi	a0,s0,-52
    353e:	00001097          	auipc	ra,0x1
    3542:	452080e7          	jalr	1106(ra) # 4990 <wait>
    if(xstatus == -1){
    3546:	fcc42503          	lw	a0,-52(s0)
    354a:	57fd                	li	a5,-1
    354c:	06f50363          	beq	a0,a5,35b2 <mem+0x9a>
    exit(xstatus);
    3550:	00001097          	auipc	ra,0x1
    3554:	436080e7          	jalr	1078(ra) # 4986 <exit>
      *(char**)m2 = m1;
    3558:	e104                	sd	s1,0(a0)
      m1 = m2;
    355a:	84aa                	mv	s1,a0
    while((m2 = malloc(10001)) != 0){
    355c:	854a                	mv	a0,s2
    355e:	00002097          	auipc	ra,0x2
    3562:	894080e7          	jalr	-1900(ra) # 4df2 <malloc>
    3566:	f96d                	bnez	a0,3558 <mem+0x40>
    while(m1){
    3568:	c881                	beqz	s1,3578 <mem+0x60>
      m2 = *(char**)m1;
    356a:	8526                	mv	a0,s1
    356c:	6084                	ld	s1,0(s1)
      free(m1);
    356e:	00002097          	auipc	ra,0x2
    3572:	802080e7          	jalr	-2046(ra) # 4d70 <free>
    while(m1){
    3576:	f8f5                	bnez	s1,356a <mem+0x52>
    m1 = malloc(1024*20);
    3578:	6515                	lui	a0,0x5
    357a:	00002097          	auipc	ra,0x2
    357e:	878080e7          	jalr	-1928(ra) # 4df2 <malloc>
    if(m1 == 0){
    3582:	c911                	beqz	a0,3596 <mem+0x7e>
    free(m1);
    3584:	00001097          	auipc	ra,0x1
    3588:	7ec080e7          	jalr	2028(ra) # 4d70 <free>
    exit(0);
    358c:	4501                	li	a0,0
    358e:	00001097          	auipc	ra,0x1
    3592:	3f8080e7          	jalr	1016(ra) # 4986 <exit>
      printf("couldn't allocate mem?!!\n", s);
    3596:	85ce                	mv	a1,s3
    3598:	00003517          	auipc	a0,0x3
    359c:	de850513          	addi	a0,a0,-536 # 6380 <malloc+0x158e>
    35a0:	00001097          	auipc	ra,0x1
    35a4:	79a080e7          	jalr	1946(ra) # 4d3a <printf>
      exit(1);
    35a8:	4505                	li	a0,1
    35aa:	00001097          	auipc	ra,0x1
    35ae:	3dc080e7          	jalr	988(ra) # 4986 <exit>
      exit(0);
    35b2:	4501                	li	a0,0
    35b4:	00001097          	auipc	ra,0x1
    35b8:	3d2080e7          	jalr	978(ra) # 4986 <exit>

00000000000035bc <sharedfd>:
{
    35bc:	7159                	addi	sp,sp,-112
    35be:	f486                	sd	ra,104(sp)
    35c0:	f0a2                	sd	s0,96(sp)
    35c2:	fc56                	sd	s5,56(sp)
    35c4:	1880                	addi	s0,sp,112
    35c6:	8aaa                	mv	s5,a0
  remove("sharedfd");
    35c8:	00003517          	auipc	a0,0x3
    35cc:	dd850513          	addi	a0,a0,-552 # 63a0 <malloc+0x15ae>
    35d0:	00001097          	auipc	ra,0x1
    35d4:	464080e7          	jalr	1124(ra) # 4a34 <remove>
  fd = open("sharedfd", O_CREATE|O_RDWR);
    35d8:	20200593          	li	a1,514
    35dc:	00003517          	auipc	a0,0x3
    35e0:	dc450513          	addi	a0,a0,-572 # 63a0 <malloc+0x15ae>
    35e4:	00001097          	auipc	ra,0x1
    35e8:	3e6080e7          	jalr	998(ra) # 49ca <open>
  if(fd < 0){
    35ec:	06054263          	bltz	a0,3650 <sharedfd+0x94>
    35f0:	eca6                	sd	s1,88(sp)
    35f2:	e8ca                	sd	s2,80(sp)
    35f4:	e4ce                	sd	s3,72(sp)
    35f6:	e0d2                	sd	s4,64(sp)
    35f8:	f85a                	sd	s6,48(sp)
    35fa:	f45e                	sd	s7,40(sp)
    35fc:	f062                	sd	s8,32(sp)
    35fe:	892a                	mv	s2,a0
  pid = fork();
    3600:	00001097          	auipc	ra,0x1
    3604:	37e080e7          	jalr	894(ra) # 497e <fork>
    3608:	8a2a                	mv	s4,a0
  memset(buf, pid==0?'c':'p', sizeof(buf));
    360a:	07000593          	li	a1,112
    360e:	e119                	bnez	a0,3614 <sharedfd+0x58>
    3610:	06300593          	li	a1,99
    3614:	4629                	li	a2,10
    3616:	fa040513          	addi	a0,s0,-96
    361a:	00001097          	auipc	ra,0x1
    361e:	154080e7          	jalr	340(ra) # 476e <memset>
    3622:	3e800493          	li	s1,1000
    if(write(fd, buf, sizeof(buf)) != sizeof(buf)){
    3626:	fa040993          	addi	s3,s0,-96
    362a:	4629                	li	a2,10
    362c:	85ce                	mv	a1,s3
    362e:	854a                	mv	a0,s2
    3630:	00001097          	auipc	ra,0x1
    3634:	378080e7          	jalr	888(ra) # 49a8 <write>
    3638:	47a9                	li	a5,10
    363a:	04f51063          	bne	a0,a5,367a <sharedfd+0xbe>
  for(i = 0; i < N; i++){
    363e:	34fd                	addiw	s1,s1,-1
    3640:	f4ed                	bnez	s1,362a <sharedfd+0x6e>
  if(pid == 0) {
    3642:	040a1a63          	bnez	s4,3696 <sharedfd+0xda>
    exit(0);
    3646:	4501                	li	a0,0
    3648:	00001097          	auipc	ra,0x1
    364c:	33e080e7          	jalr	830(ra) # 4986 <exit>
    3650:	eca6                	sd	s1,88(sp)
    3652:	e8ca                	sd	s2,80(sp)
    3654:	e4ce                	sd	s3,72(sp)
    3656:	e0d2                	sd	s4,64(sp)
    3658:	f85a                	sd	s6,48(sp)
    365a:	f45e                	sd	s7,40(sp)
    365c:	f062                	sd	s8,32(sp)
    printf("%s: cannot open sharedfd for writing", s);
    365e:	85d6                	mv	a1,s5
    3660:	00003517          	auipc	a0,0x3
    3664:	d5050513          	addi	a0,a0,-688 # 63b0 <malloc+0x15be>
    3668:	00001097          	auipc	ra,0x1
    366c:	6d2080e7          	jalr	1746(ra) # 4d3a <printf>
    exit(1);
    3670:	4505                	li	a0,1
    3672:	00001097          	auipc	ra,0x1
    3676:	314080e7          	jalr	788(ra) # 4986 <exit>
      printf("%s: write sharedfd failed\n", s);
    367a:	85d6                	mv	a1,s5
    367c:	00003517          	auipc	a0,0x3
    3680:	d5c50513          	addi	a0,a0,-676 # 63d8 <malloc+0x15e6>
    3684:	00001097          	auipc	ra,0x1
    3688:	6b6080e7          	jalr	1718(ra) # 4d3a <printf>
      exit(1);
    368c:	4505                	li	a0,1
    368e:	00001097          	auipc	ra,0x1
    3692:	2f8080e7          	jalr	760(ra) # 4986 <exit>
    wait(&xstatus);
    3696:	f9c40513          	addi	a0,s0,-100
    369a:	00001097          	auipc	ra,0x1
    369e:	2f6080e7          	jalr	758(ra) # 4990 <wait>
    if(xstatus != 0)
    36a2:	f9c42983          	lw	s3,-100(s0)
    36a6:	00098763          	beqz	s3,36b4 <sharedfd+0xf8>
      exit(xstatus);
    36aa:	854e                	mv	a0,s3
    36ac:	00001097          	auipc	ra,0x1
    36b0:	2da080e7          	jalr	730(ra) # 4986 <exit>
  close(fd);
    36b4:	854a                	mv	a0,s2
    36b6:	00001097          	auipc	ra,0x1
    36ba:	2fc080e7          	jalr	764(ra) # 49b2 <close>
  fd = open("sharedfd", 0);
    36be:	4581                	li	a1,0
    36c0:	00003517          	auipc	a0,0x3
    36c4:	ce050513          	addi	a0,a0,-800 # 63a0 <malloc+0x15ae>
    36c8:	00001097          	auipc	ra,0x1
    36cc:	302080e7          	jalr	770(ra) # 49ca <open>
    36d0:	8baa                	mv	s7,a0
  nc = np = 0;
    36d2:	8a4e                	mv	s4,s3
  if(fd < 0){
    36d4:	02054663          	bltz	a0,3700 <sharedfd+0x144>
  while((n = read(fd, buf, sizeof(buf))) > 0){
    36d8:	fa040c13          	addi	s8,s0,-96
    36dc:	faa40913          	addi	s2,s0,-86
      if(buf[i] == 'c')
    36e0:	06300493          	li	s1,99
      if(buf[i] == 'p')
    36e4:	07000b13          	li	s6,112
  while((n = read(fd, buf, sizeof(buf))) > 0){
    36e8:	4629                	li	a2,10
    36ea:	85e2                	mv	a1,s8
    36ec:	855e                	mv	a0,s7
    36ee:	00001097          	auipc	ra,0x1
    36f2:	2b2080e7          	jalr	690(ra) # 49a0 <read>
    36f6:	02a05f63          	blez	a0,3734 <sharedfd+0x178>
    36fa:	fa040793          	addi	a5,s0,-96
    36fe:	a01d                	j	3724 <sharedfd+0x168>
    printf("%s: cannot open sharedfd for reading\n", s);
    3700:	85d6                	mv	a1,s5
    3702:	00003517          	auipc	a0,0x3
    3706:	cf650513          	addi	a0,a0,-778 # 63f8 <malloc+0x1606>
    370a:	00001097          	auipc	ra,0x1
    370e:	630080e7          	jalr	1584(ra) # 4d3a <printf>
    exit(1);
    3712:	4505                	li	a0,1
    3714:	00001097          	auipc	ra,0x1
    3718:	272080e7          	jalr	626(ra) # 4986 <exit>
        nc++;
    371c:	2985                	addiw	s3,s3,1
    for(i = 0; i < sizeof(buf); i++){
    371e:	0785                	addi	a5,a5,1
    3720:	fd2784e3          	beq	a5,s2,36e8 <sharedfd+0x12c>
      if(buf[i] == 'c')
    3724:	0007c703          	lbu	a4,0(a5)
    3728:	fe970ae3          	beq	a4,s1,371c <sharedfd+0x160>
      if(buf[i] == 'p')
    372c:	ff6719e3          	bne	a4,s6,371e <sharedfd+0x162>
        np++;
    3730:	2a05                	addiw	s4,s4,1
    3732:	b7f5                	j	371e <sharedfd+0x162>
  close(fd);
    3734:	855e                	mv	a0,s7
    3736:	00001097          	auipc	ra,0x1
    373a:	27c080e7          	jalr	636(ra) # 49b2 <close>
  remove("sharedfd");
    373e:	00003517          	auipc	a0,0x3
    3742:	c6250513          	addi	a0,a0,-926 # 63a0 <malloc+0x15ae>
    3746:	00001097          	auipc	ra,0x1
    374a:	2ee080e7          	jalr	750(ra) # 4a34 <remove>
  if(nc == N*SZ && np == N*SZ){
    374e:	6789                	lui	a5,0x2
    3750:	71078793          	addi	a5,a5,1808 # 2710 <subdir+0x172>
    3754:	00f99763          	bne	s3,a5,3762 <sharedfd+0x1a6>
    3758:	6789                	lui	a5,0x2
    375a:	71078793          	addi	a5,a5,1808 # 2710 <subdir+0x172>
    375e:	02fa0063          	beq	s4,a5,377e <sharedfd+0x1c2>
    printf("%s: nc/np test fails\n", s);
    3762:	85d6                	mv	a1,s5
    3764:	00003517          	auipc	a0,0x3
    3768:	cbc50513          	addi	a0,a0,-836 # 6420 <malloc+0x162e>
    376c:	00001097          	auipc	ra,0x1
    3770:	5ce080e7          	jalr	1486(ra) # 4d3a <printf>
    exit(1);
    3774:	4505                	li	a0,1
    3776:	00001097          	auipc	ra,0x1
    377a:	210080e7          	jalr	528(ra) # 4986 <exit>
    exit(0);
    377e:	4501                	li	a0,0
    3780:	00001097          	auipc	ra,0x1
    3784:	206080e7          	jalr	518(ra) # 4986 <exit>

0000000000003788 <fourfiles>:
{
    3788:	7171                	addi	sp,sp,-176
    378a:	f506                	sd	ra,168(sp)
    378c:	f122                	sd	s0,160(sp)
    378e:	ed26                	sd	s1,152(sp)
    3790:	e94a                	sd	s2,144(sp)
    3792:	e54e                	sd	s3,136(sp)
    3794:	e152                	sd	s4,128(sp)
    3796:	fcd6                	sd	s5,120(sp)
    3798:	f8da                	sd	s6,112(sp)
    379a:	f4de                	sd	s7,104(sp)
    379c:	f0e2                	sd	s8,96(sp)
    379e:	ece6                	sd	s9,88(sp)
    37a0:	e8ea                	sd	s10,80(sp)
    37a2:	e4ee                	sd	s11,72(sp)
    37a4:	1900                	addi	s0,sp,176
    37a6:	f4a43c23          	sd	a0,-168(s0)
  char *names[] = { "f0", "f1", "f2", "f3" };
    37aa:	00003797          	auipc	a5,0x3
    37ae:	c8e78793          	addi	a5,a5,-882 # 6438 <malloc+0x1646>
    37b2:	f6f43823          	sd	a5,-144(s0)
    37b6:	00003797          	auipc	a5,0x3
    37ba:	c8a78793          	addi	a5,a5,-886 # 6440 <malloc+0x164e>
    37be:	f6f43c23          	sd	a5,-136(s0)
    37c2:	00003797          	auipc	a5,0x3
    37c6:	c8678793          	addi	a5,a5,-890 # 6448 <malloc+0x1656>
    37ca:	f8f43023          	sd	a5,-128(s0)
    37ce:	00003797          	auipc	a5,0x3
    37d2:	c8278793          	addi	a5,a5,-894 # 6450 <malloc+0x165e>
    37d6:	f8f43423          	sd	a5,-120(s0)
  for(pi = 0; pi < NCHILD; pi++){
    37da:	f7040c13          	addi	s8,s0,-144
  char *names[] = { "f0", "f1", "f2", "f3" };
    37de:	8962                	mv	s2,s8
  for(pi = 0; pi < NCHILD; pi++){
    37e0:	4481                	li	s1,0
    37e2:	4a11                	li	s4,4
    fname = names[pi];
    37e4:	00093983          	ld	s3,0(s2)
    remove(fname);
    37e8:	854e                	mv	a0,s3
    37ea:	00001097          	auipc	ra,0x1
    37ee:	24a080e7          	jalr	586(ra) # 4a34 <remove>
    pid = fork();
    37f2:	00001097          	auipc	ra,0x1
    37f6:	18c080e7          	jalr	396(ra) # 497e <fork>
    if(pid < 0){
    37fa:	04054463          	bltz	a0,3842 <fourfiles+0xba>
    if(pid == 0){
    37fe:	c12d                	beqz	a0,3860 <fourfiles+0xd8>
  for(pi = 0; pi < NCHILD; pi++){
    3800:	2485                	addiw	s1,s1,1
    3802:	0921                	addi	s2,s2,8
    3804:	ff4490e3          	bne	s1,s4,37e4 <fourfiles+0x5c>
    3808:	4491                	li	s1,4
    wait(&xstatus);
    380a:	f6c40913          	addi	s2,s0,-148
    380e:	854a                	mv	a0,s2
    3810:	00001097          	auipc	ra,0x1
    3814:	180080e7          	jalr	384(ra) # 4990 <wait>
    if(xstatus != 0)
    3818:	f6c42b03          	lw	s6,-148(s0)
    381c:	0c0b1d63          	bnez	s6,38f6 <fourfiles+0x16e>
  for(pi = 0; pi < NCHILD; pi++){
    3820:	34fd                	addiw	s1,s1,-1
    3822:	f4f5                	bnez	s1,380e <fourfiles+0x86>
    3824:	03000b93          	li	s7,48
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3828:	6a09                	lui	s4,0x2
    382a:	800a0a13          	addi	s4,s4,-2048 # 1800 <forkfork+0xa>
    382e:	00008a97          	auipc	s5,0x8
    3832:	172a8a93          	addi	s5,s5,370 # b9a0 <buf>
    if(total != N*SZ){
    3836:	6d85                	lui	s11,0x1
    3838:	770d8d93          	addi	s11,s11,1904 # 1770 <twochildren+0x14>
  for(i = 0; i < NCHILD; i++){
    383c:	03400d13          	li	s10,52
    3840:	aa05                	j	3970 <fourfiles+0x1e8>
      printf("fork failed\n", s);
    3842:	f5843583          	ld	a1,-168(s0)
    3846:	00002517          	auipc	a0,0x2
    384a:	13250513          	addi	a0,a0,306 # 5978 <malloc+0xb86>
    384e:	00001097          	auipc	ra,0x1
    3852:	4ec080e7          	jalr	1260(ra) # 4d3a <printf>
      exit(1);
    3856:	4505                	li	a0,1
    3858:	00001097          	auipc	ra,0x1
    385c:	12e080e7          	jalr	302(ra) # 4986 <exit>
      fd = open(fname, O_CREATE | O_RDWR);
    3860:	20200593          	li	a1,514
    3864:	854e                	mv	a0,s3
    3866:	00001097          	auipc	ra,0x1
    386a:	164080e7          	jalr	356(ra) # 49ca <open>
    386e:	892a                	mv	s2,a0
      if(fd < 0){
    3870:	04054763          	bltz	a0,38be <fourfiles+0x136>
      memset(buf, '0'+pi, SZ);
    3874:	1f400613          	li	a2,500
    3878:	0304859b          	addiw	a1,s1,48
    387c:	00008517          	auipc	a0,0x8
    3880:	12450513          	addi	a0,a0,292 # b9a0 <buf>
    3884:	00001097          	auipc	ra,0x1
    3888:	eea080e7          	jalr	-278(ra) # 476e <memset>
    388c:	44b1                	li	s1,12
        if((n = write(fd, buf, SZ)) != SZ){
    388e:	00008997          	auipc	s3,0x8
    3892:	11298993          	addi	s3,s3,274 # b9a0 <buf>
    3896:	1f400613          	li	a2,500
    389a:	85ce                	mv	a1,s3
    389c:	854a                	mv	a0,s2
    389e:	00001097          	auipc	ra,0x1
    38a2:	10a080e7          	jalr	266(ra) # 49a8 <write>
    38a6:	85aa                	mv	a1,a0
    38a8:	1f400793          	li	a5,500
    38ac:	02f51863          	bne	a0,a5,38dc <fourfiles+0x154>
      for(i = 0; i < N; i++){
    38b0:	34fd                	addiw	s1,s1,-1
    38b2:	f0f5                	bnez	s1,3896 <fourfiles+0x10e>
      exit(0);
    38b4:	4501                	li	a0,0
    38b6:	00001097          	auipc	ra,0x1
    38ba:	0d0080e7          	jalr	208(ra) # 4986 <exit>
        printf("create failed\n", s);
    38be:	f5843583          	ld	a1,-168(s0)
    38c2:	00003517          	auipc	a0,0x3
    38c6:	b9650513          	addi	a0,a0,-1130 # 6458 <malloc+0x1666>
    38ca:	00001097          	auipc	ra,0x1
    38ce:	470080e7          	jalr	1136(ra) # 4d3a <printf>
        exit(1);
    38d2:	4505                	li	a0,1
    38d4:	00001097          	auipc	ra,0x1
    38d8:	0b2080e7          	jalr	178(ra) # 4986 <exit>
          printf("write failed %d\n", n);
    38dc:	00003517          	auipc	a0,0x3
    38e0:	b8c50513          	addi	a0,a0,-1140 # 6468 <malloc+0x1676>
    38e4:	00001097          	auipc	ra,0x1
    38e8:	456080e7          	jalr	1110(ra) # 4d3a <printf>
          exit(1);
    38ec:	4505                	li	a0,1
    38ee:	00001097          	auipc	ra,0x1
    38f2:	098080e7          	jalr	152(ra) # 4986 <exit>
      exit(xstatus);
    38f6:	855a                	mv	a0,s6
    38f8:	00001097          	auipc	ra,0x1
    38fc:	08e080e7          	jalr	142(ra) # 4986 <exit>
          printf("wrong char\n", s);
    3900:	f5843583          	ld	a1,-168(s0)
    3904:	00003517          	auipc	a0,0x3
    3908:	b7c50513          	addi	a0,a0,-1156 # 6480 <malloc+0x168e>
    390c:	00001097          	auipc	ra,0x1
    3910:	42e080e7          	jalr	1070(ra) # 4d3a <printf>
          exit(1);
    3914:	4505                	li	a0,1
    3916:	00001097          	auipc	ra,0x1
    391a:	070080e7          	jalr	112(ra) # 4986 <exit>
      total += n;
    391e:	00a9093b          	addw	s2,s2,a0
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3922:	8652                	mv	a2,s4
    3924:	85d6                	mv	a1,s5
    3926:	854e                	mv	a0,s3
    3928:	00001097          	auipc	ra,0x1
    392c:	078080e7          	jalr	120(ra) # 49a0 <read>
    3930:	02a05063          	blez	a0,3950 <fourfiles+0x1c8>
    3934:	00008797          	auipc	a5,0x8
    3938:	06c78793          	addi	a5,a5,108 # b9a0 <buf>
    393c:	00f506b3          	add	a3,a0,a5
        if(buf[j] != '0'+i){
    3940:	0007c703          	lbu	a4,0(a5)
    3944:	fa971ee3          	bne	a4,s1,3900 <fourfiles+0x178>
      for(j = 0; j < n; j++){
    3948:	0785                	addi	a5,a5,1
    394a:	fed79be3          	bne	a5,a3,3940 <fourfiles+0x1b8>
    394e:	bfc1                	j	391e <fourfiles+0x196>
    close(fd);
    3950:	854e                	mv	a0,s3
    3952:	00001097          	auipc	ra,0x1
    3956:	060080e7          	jalr	96(ra) # 49b2 <close>
    if(total != N*SZ){
    395a:	03b91863          	bne	s2,s11,398a <fourfiles+0x202>
    remove(fname);
    395e:	8566                	mv	a0,s9
    3960:	00001097          	auipc	ra,0x1
    3964:	0d4080e7          	jalr	212(ra) # 4a34 <remove>
  for(i = 0; i < NCHILD; i++){
    3968:	0c21                	addi	s8,s8,8
    396a:	2b85                	addiw	s7,s7,1
    396c:	03ab8d63          	beq	s7,s10,39a6 <fourfiles+0x21e>
    fname = names[i];
    3970:	000c3c83          	ld	s9,0(s8)
    fd = open(fname, 0);
    3974:	4581                	li	a1,0
    3976:	8566                	mv	a0,s9
    3978:	00001097          	auipc	ra,0x1
    397c:	052080e7          	jalr	82(ra) # 49ca <open>
    3980:	89aa                	mv	s3,a0
    total = 0;
    3982:	895a                	mv	s2,s6
        if(buf[j] != '0'+i){
    3984:	000b849b          	sext.w	s1,s7
    while((n = read(fd, buf, sizeof(buf))) > 0){
    3988:	bf69                	j	3922 <fourfiles+0x19a>
      printf("wrong length %d\n", total);
    398a:	85ca                	mv	a1,s2
    398c:	00003517          	auipc	a0,0x3
    3990:	b0450513          	addi	a0,a0,-1276 # 6490 <malloc+0x169e>
    3994:	00001097          	auipc	ra,0x1
    3998:	3a6080e7          	jalr	934(ra) # 4d3a <printf>
      exit(1);
    399c:	4505                	li	a0,1
    399e:	00001097          	auipc	ra,0x1
    39a2:	fe8080e7          	jalr	-24(ra) # 4986 <exit>
}
    39a6:	70aa                	ld	ra,168(sp)
    39a8:	740a                	ld	s0,160(sp)
    39aa:	64ea                	ld	s1,152(sp)
    39ac:	694a                	ld	s2,144(sp)
    39ae:	69aa                	ld	s3,136(sp)
    39b0:	6a0a                	ld	s4,128(sp)
    39b2:	7ae6                	ld	s5,120(sp)
    39b4:	7b46                	ld	s6,112(sp)
    39b6:	7ba6                	ld	s7,104(sp)
    39b8:	7c06                	ld	s8,96(sp)
    39ba:	6ce6                	ld	s9,88(sp)
    39bc:	6d46                	ld	s10,80(sp)
    39be:	6da6                	ld	s11,72(sp)
    39c0:	614d                	addi	sp,sp,176
    39c2:	8082                	ret

00000000000039c4 <bigfile>:
{
    39c4:	7139                	addi	sp,sp,-64
    39c6:	fc06                	sd	ra,56(sp)
    39c8:	f822                	sd	s0,48(sp)
    39ca:	f426                	sd	s1,40(sp)
    39cc:	f04a                	sd	s2,32(sp)
    39ce:	ec4e                	sd	s3,24(sp)
    39d0:	e852                	sd	s4,16(sp)
    39d2:	e456                	sd	s5,8(sp)
    39d4:	0080                	addi	s0,sp,64
    39d6:	8aaa                	mv	s5,a0
  remove("bigfile.dat");
    39d8:	00003517          	auipc	a0,0x3
    39dc:	ad050513          	addi	a0,a0,-1328 # 64a8 <malloc+0x16b6>
    39e0:	00001097          	auipc	ra,0x1
    39e4:	054080e7          	jalr	84(ra) # 4a34 <remove>
  fd = open("bigfile.dat", O_CREATE | O_RDWR);
    39e8:	20200593          	li	a1,514
    39ec:	00003517          	auipc	a0,0x3
    39f0:	abc50513          	addi	a0,a0,-1348 # 64a8 <malloc+0x16b6>
    39f4:	00001097          	auipc	ra,0x1
    39f8:	fd6080e7          	jalr	-42(ra) # 49ca <open>
    39fc:	89aa                	mv	s3,a0
  for(i = 0; i < N; i++){
    39fe:	4481                	li	s1,0
    memset(buf, i, SZ);
    3a00:	00008917          	auipc	s2,0x8
    3a04:	fa090913          	addi	s2,s2,-96 # b9a0 <buf>
  for(i = 0; i < N; i++){
    3a08:	4a51                	li	s4,20
  if(fd < 0){
    3a0a:	0a054063          	bltz	a0,3aaa <bigfile+0xe6>
    memset(buf, i, SZ);
    3a0e:	25800613          	li	a2,600
    3a12:	85a6                	mv	a1,s1
    3a14:	854a                	mv	a0,s2
    3a16:	00001097          	auipc	ra,0x1
    3a1a:	d58080e7          	jalr	-680(ra) # 476e <memset>
    if(write(fd, buf, SZ) != SZ){
    3a1e:	25800613          	li	a2,600
    3a22:	85ca                	mv	a1,s2
    3a24:	854e                	mv	a0,s3
    3a26:	00001097          	auipc	ra,0x1
    3a2a:	f82080e7          	jalr	-126(ra) # 49a8 <write>
    3a2e:	25800793          	li	a5,600
    3a32:	08f51a63          	bne	a0,a5,3ac6 <bigfile+0x102>
  for(i = 0; i < N; i++){
    3a36:	2485                	addiw	s1,s1,1
    3a38:	fd449be3          	bne	s1,s4,3a0e <bigfile+0x4a>
  close(fd);
    3a3c:	854e                	mv	a0,s3
    3a3e:	00001097          	auipc	ra,0x1
    3a42:	f74080e7          	jalr	-140(ra) # 49b2 <close>
  fd = open("bigfile.dat", 0);
    3a46:	4581                	li	a1,0
    3a48:	00003517          	auipc	a0,0x3
    3a4c:	a6050513          	addi	a0,a0,-1440 # 64a8 <malloc+0x16b6>
    3a50:	00001097          	auipc	ra,0x1
    3a54:	f7a080e7          	jalr	-134(ra) # 49ca <open>
    3a58:	8a2a                	mv	s4,a0
  total = 0;
    3a5a:	4981                	li	s3,0
  for(i = 0; ; i++){
    3a5c:	4481                	li	s1,0
    cc = read(fd, buf, SZ/2);
    3a5e:	00008917          	auipc	s2,0x8
    3a62:	f4290913          	addi	s2,s2,-190 # b9a0 <buf>
  if(fd < 0){
    3a66:	06054e63          	bltz	a0,3ae2 <bigfile+0x11e>
    cc = read(fd, buf, SZ/2);
    3a6a:	12c00613          	li	a2,300
    3a6e:	85ca                	mv	a1,s2
    3a70:	8552                	mv	a0,s4
    3a72:	00001097          	auipc	ra,0x1
    3a76:	f2e080e7          	jalr	-210(ra) # 49a0 <read>
    if(cc < 0){
    3a7a:	08054263          	bltz	a0,3afe <bigfile+0x13a>
    if(cc == 0)
    3a7e:	c971                	beqz	a0,3b52 <bigfile+0x18e>
    if(cc != SZ/2){
    3a80:	12c00793          	li	a5,300
    3a84:	08f51b63          	bne	a0,a5,3b1a <bigfile+0x156>
    if(buf[0] != i/2 || buf[SZ/2-1] != i/2){
    3a88:	01f4d79b          	srliw	a5,s1,0x1f
    3a8c:	9fa5                	addw	a5,a5,s1
    3a8e:	4017d79b          	sraiw	a5,a5,0x1
    3a92:	00094703          	lbu	a4,0(s2)
    3a96:	0af71063          	bne	a4,a5,3b36 <bigfile+0x172>
    3a9a:	12b94703          	lbu	a4,299(s2)
    3a9e:	08f71c63          	bne	a4,a5,3b36 <bigfile+0x172>
    total += cc;
    3aa2:	12c9899b          	addiw	s3,s3,300
  for(i = 0; ; i++){
    3aa6:	2485                	addiw	s1,s1,1
    cc = read(fd, buf, SZ/2);
    3aa8:	b7c9                	j	3a6a <bigfile+0xa6>
    printf("%s: cannot create bigfile", s);
    3aaa:	85d6                	mv	a1,s5
    3aac:	00003517          	auipc	a0,0x3
    3ab0:	a0c50513          	addi	a0,a0,-1524 # 64b8 <malloc+0x16c6>
    3ab4:	00001097          	auipc	ra,0x1
    3ab8:	286080e7          	jalr	646(ra) # 4d3a <printf>
    exit(1);
    3abc:	4505                	li	a0,1
    3abe:	00001097          	auipc	ra,0x1
    3ac2:	ec8080e7          	jalr	-312(ra) # 4986 <exit>
      printf("%s: write bigfile failed\n", s);
    3ac6:	85d6                	mv	a1,s5
    3ac8:	00003517          	auipc	a0,0x3
    3acc:	a1050513          	addi	a0,a0,-1520 # 64d8 <malloc+0x16e6>
    3ad0:	00001097          	auipc	ra,0x1
    3ad4:	26a080e7          	jalr	618(ra) # 4d3a <printf>
      exit(1);
    3ad8:	4505                	li	a0,1
    3ada:	00001097          	auipc	ra,0x1
    3ade:	eac080e7          	jalr	-340(ra) # 4986 <exit>
    printf("%s: cannot open bigfile\n", s);
    3ae2:	85d6                	mv	a1,s5
    3ae4:	00003517          	auipc	a0,0x3
    3ae8:	a1450513          	addi	a0,a0,-1516 # 64f8 <malloc+0x1706>
    3aec:	00001097          	auipc	ra,0x1
    3af0:	24e080e7          	jalr	590(ra) # 4d3a <printf>
    exit(1);
    3af4:	4505                	li	a0,1
    3af6:	00001097          	auipc	ra,0x1
    3afa:	e90080e7          	jalr	-368(ra) # 4986 <exit>
      printf("%s: read bigfile failed\n", s);
    3afe:	85d6                	mv	a1,s5
    3b00:	00003517          	auipc	a0,0x3
    3b04:	a1850513          	addi	a0,a0,-1512 # 6518 <malloc+0x1726>
    3b08:	00001097          	auipc	ra,0x1
    3b0c:	232080e7          	jalr	562(ra) # 4d3a <printf>
      exit(1);
    3b10:	4505                	li	a0,1
    3b12:	00001097          	auipc	ra,0x1
    3b16:	e74080e7          	jalr	-396(ra) # 4986 <exit>
      printf("%s: short read bigfile\n", s);
    3b1a:	85d6                	mv	a1,s5
    3b1c:	00003517          	auipc	a0,0x3
    3b20:	a1c50513          	addi	a0,a0,-1508 # 6538 <malloc+0x1746>
    3b24:	00001097          	auipc	ra,0x1
    3b28:	216080e7          	jalr	534(ra) # 4d3a <printf>
      exit(1);
    3b2c:	4505                	li	a0,1
    3b2e:	00001097          	auipc	ra,0x1
    3b32:	e58080e7          	jalr	-424(ra) # 4986 <exit>
      printf("%s: read bigfile wrong data\n", s);
    3b36:	85d6                	mv	a1,s5
    3b38:	00003517          	auipc	a0,0x3
    3b3c:	a1850513          	addi	a0,a0,-1512 # 6550 <malloc+0x175e>
    3b40:	00001097          	auipc	ra,0x1
    3b44:	1fa080e7          	jalr	506(ra) # 4d3a <printf>
      exit(1);
    3b48:	4505                	li	a0,1
    3b4a:	00001097          	auipc	ra,0x1
    3b4e:	e3c080e7          	jalr	-452(ra) # 4986 <exit>
  close(fd);
    3b52:	8552                	mv	a0,s4
    3b54:	00001097          	auipc	ra,0x1
    3b58:	e5e080e7          	jalr	-418(ra) # 49b2 <close>
  if(total != N*SZ){
    3b5c:	678d                	lui	a5,0x3
    3b5e:	ee078793          	addi	a5,a5,-288 # 2ee0 <iref+0xcc>
    3b62:	02f99363          	bne	s3,a5,3b88 <bigfile+0x1c4>
  remove("bigfile.dat");
    3b66:	00003517          	auipc	a0,0x3
    3b6a:	94250513          	addi	a0,a0,-1726 # 64a8 <malloc+0x16b6>
    3b6e:	00001097          	auipc	ra,0x1
    3b72:	ec6080e7          	jalr	-314(ra) # 4a34 <remove>
}
    3b76:	70e2                	ld	ra,56(sp)
    3b78:	7442                	ld	s0,48(sp)
    3b7a:	74a2                	ld	s1,40(sp)
    3b7c:	7902                	ld	s2,32(sp)
    3b7e:	69e2                	ld	s3,24(sp)
    3b80:	6a42                	ld	s4,16(sp)
    3b82:	6aa2                	ld	s5,8(sp)
    3b84:	6121                	addi	sp,sp,64
    3b86:	8082                	ret
    printf("%s: read bigfile wrong total\n", s);
    3b88:	85d6                	mv	a1,s5
    3b8a:	00003517          	auipc	a0,0x3
    3b8e:	9e650513          	addi	a0,a0,-1562 # 6570 <malloc+0x177e>
    3b92:	00001097          	auipc	ra,0x1
    3b96:	1a8080e7          	jalr	424(ra) # 4d3a <printf>
    exit(1);
    3b9a:	4505                	li	a0,1
    3b9c:	00001097          	auipc	ra,0x1
    3ba0:	dea080e7          	jalr	-534(ra) # 4986 <exit>

0000000000003ba4 <createdelete>:
{
    3ba4:	7135                	addi	sp,sp,-160
    3ba6:	ed06                	sd	ra,152(sp)
    3ba8:	e922                	sd	s0,144(sp)
    3baa:	e526                	sd	s1,136(sp)
    3bac:	e14a                	sd	s2,128(sp)
    3bae:	fcce                	sd	s3,120(sp)
    3bb0:	f8d2                	sd	s4,112(sp)
    3bb2:	f4d6                	sd	s5,104(sp)
    3bb4:	f0da                	sd	s6,96(sp)
    3bb6:	ecde                	sd	s7,88(sp)
    3bb8:	e8e2                	sd	s8,80(sp)
    3bba:	e4e6                	sd	s9,72(sp)
    3bbc:	e0ea                	sd	s10,64(sp)
    3bbe:	1100                	addi	s0,sp,160
    3bc0:	8d2a                	mv	s10,a0
  char illegal[] = { '\"', '*', '/', ':', '<', '>', '?', '\\', '|', 0 };
    3bc2:	00003797          	auipc	a5,0x3
    3bc6:	a3678793          	addi	a5,a5,-1482 # 65f8 <malloc+0x1806>
    3bca:	6398                	ld	a4,0(a5)
    3bcc:	f6e43823          	sd	a4,-144(s0)
    3bd0:	0087d783          	lhu	a5,8(a5)
    3bd4:	f6f41c23          	sh	a5,-136(s0)
  for(pi = 0; pi < NCHILD; pi++){
    3bd8:	4901                	li	s2,0
    3bda:	4991                	li	s3,4
    pid = fork();
    3bdc:	00001097          	auipc	ra,0x1
    3be0:	da2080e7          	jalr	-606(ra) # 497e <fork>
    3be4:	84aa                	mv	s1,a0
    if(pid < 0){
    3be6:	04054363          	bltz	a0,3c2c <createdelete+0x88>
    if(pid == 0){
    3bea:	cd39                	beqz	a0,3c48 <createdelete+0xa4>
  for(pi = 0; pi < NCHILD; pi++){
    3bec:	2905                	addiw	s2,s2,1
    3bee:	ff3917e3          	bne	s2,s3,3bdc <createdelete+0x38>
    3bf2:	4491                	li	s1,4
    wait(&xstatus);
    3bf4:	f6c40913          	addi	s2,s0,-148
    3bf8:	854a                	mv	a0,s2
    3bfa:	00001097          	auipc	ra,0x1
    3bfe:	d96080e7          	jalr	-618(ra) # 4990 <wait>
    if(xstatus != 0)
    3c02:	f6c42983          	lw	s3,-148(s0)
    3c06:	10099a63          	bnez	s3,3d1a <createdelete+0x176>
  for(pi = 0; pi < NCHILD; pi++){
    3c0a:	34fd                	addiw	s1,s1,-1
    3c0c:	f4f5                	bnez	s1,3bf8 <createdelete+0x54>
  name[0] = name[1] = name[2] = 0;
    3c0e:	f8040123          	sb	zero,-126(s0)
    3c12:	03000913          	li	s2,48
    3c16:	07000b93          	li	s7,112
      if (strchr(illegal, name[1]) != 0) { continue; }
    3c1a:	f7040a93          	addi	s5,s0,-144
      fd = open(name, 0);
    3c1e:	f8040b13          	addi	s6,s0,-128
    for(pi = 0; pi < NCHILD; pi++){
    3c22:	07400a13          	li	s4,116
      if((i == 0 || i >= N/2) && fd < 0){
    3c26:	4c25                	li	s8,9
      } else if((i >= 1 && i < N/2) && fd >= 0){
    3c28:	4ca1                	li	s9,8
    3c2a:	aa69                	j	3dc4 <createdelete+0x220>
      printf("fork failed\n", s);
    3c2c:	85ea                	mv	a1,s10
    3c2e:	00002517          	auipc	a0,0x2
    3c32:	d4a50513          	addi	a0,a0,-694 # 5978 <malloc+0xb86>
    3c36:	00001097          	auipc	ra,0x1
    3c3a:	104080e7          	jalr	260(ra) # 4d3a <printf>
      exit(1);
    3c3e:	4505                	li	a0,1
    3c40:	00001097          	auipc	ra,0x1
    3c44:	d46080e7          	jalr	-698(ra) # 4986 <exit>
      name[0] = 'p' + pi;
    3c48:	0709091b          	addiw	s2,s2,112
    3c4c:	f9240023          	sb	s2,-128(s0)
      name[2] = '\0';
    3c50:	f8040123          	sb	zero,-126(s0)
        if (strchr(illegal, name[1]) == 0) {
    3c54:	f7040913          	addi	s2,s0,-144
          fd = open(name, O_CREATE | O_RDWR);
    3c58:	f8040a13          	addi	s4,s0,-128
      for(i = 0; i < N; i++){
    3c5c:	49d1                	li	s3,20
    3c5e:	a091                	j	3ca2 <createdelete+0xfe>
          fd = open(name, O_CREATE | O_RDWR);
    3c60:	20200593          	li	a1,514
    3c64:	8552                	mv	a0,s4
    3c66:	00001097          	auipc	ra,0x1
    3c6a:	d64080e7          	jalr	-668(ra) # 49ca <open>
          if(fd < 0){
    3c6e:	00054763          	bltz	a0,3c7c <createdelete+0xd8>
          close(fd);
    3c72:	00001097          	auipc	ra,0x1
    3c76:	d40080e7          	jalr	-704(ra) # 49b2 <close>
    3c7a:	a081                	j	3cba <createdelete+0x116>
            printf("%s: create %s failed\n", s, name);
    3c7c:	f8040613          	addi	a2,s0,-128
    3c80:	85ea                	mv	a1,s10
    3c82:	00003517          	auipc	a0,0x3
    3c86:	90e50513          	addi	a0,a0,-1778 # 6590 <malloc+0x179e>
    3c8a:	00001097          	auipc	ra,0x1
    3c8e:	0b0080e7          	jalr	176(ra) # 4d3a <printf>
            exit(1);
    3c92:	4505                	li	a0,1
    3c94:	00001097          	auipc	ra,0x1
    3c98:	cf2080e7          	jalr	-782(ra) # 4986 <exit>
      for(i = 0; i < N; i++){
    3c9c:	2485                	addiw	s1,s1,1
    3c9e:	07348963          	beq	s1,s3,3d10 <createdelete+0x16c>
        name[1] = '0' + i;
    3ca2:	0304859b          	addiw	a1,s1,48
    3ca6:	0ff5f593          	zext.b	a1,a1
    3caa:	f8b400a3          	sb	a1,-127(s0)
        if (strchr(illegal, name[1]) == 0) {
    3cae:	854a                	mv	a0,s2
    3cb0:	00001097          	auipc	ra,0x1
    3cb4:	ae0080e7          	jalr	-1312(ra) # 4790 <strchr>
    3cb8:	d545                	beqz	a0,3c60 <createdelete+0xbc>
        if(i > 0 && (i % 2 ) == 0){
    3cba:	14905763          	blez	s1,3e08 <createdelete+0x264>
    3cbe:	0014f793          	andi	a5,s1,1
    3cc2:	ffe9                	bnez	a5,3c9c <createdelete+0xf8>
          name[1] = '0' + (i / 2);
    3cc4:	01f4d59b          	srliw	a1,s1,0x1f
    3cc8:	9da5                	addw	a1,a1,s1
    3cca:	4015d59b          	sraiw	a1,a1,0x1
    3cce:	0305859b          	addiw	a1,a1,48
    3cd2:	0ff5f593          	zext.b	a1,a1
    3cd6:	f8b400a3          	sb	a1,-127(s0)
          if (strchr(illegal, name[1]) == 0) {
    3cda:	854a                	mv	a0,s2
    3cdc:	00001097          	auipc	ra,0x1
    3ce0:	ab4080e7          	jalr	-1356(ra) # 4790 <strchr>
    3ce4:	fd45                	bnez	a0,3c9c <createdelete+0xf8>
            if(remove(name) < 0){
    3ce6:	8552                	mv	a0,s4
    3ce8:	00001097          	auipc	ra,0x1
    3cec:	d4c080e7          	jalr	-692(ra) # 4a34 <remove>
    3cf0:	fa0556e3          	bgez	a0,3c9c <createdelete+0xf8>
              printf("%s: remove failed\n", s);
    3cf4:	85ea                	mv	a1,s10
    3cf6:	00002517          	auipc	a0,0x2
    3cfa:	5c250513          	addi	a0,a0,1474 # 62b8 <malloc+0x14c6>
    3cfe:	00001097          	auipc	ra,0x1
    3d02:	03c080e7          	jalr	60(ra) # 4d3a <printf>
              exit(1);
    3d06:	4505                	li	a0,1
    3d08:	00001097          	auipc	ra,0x1
    3d0c:	c7e080e7          	jalr	-898(ra) # 4986 <exit>
      exit(0);
    3d10:	4501                	li	a0,0
    3d12:	00001097          	auipc	ra,0x1
    3d16:	c74080e7          	jalr	-908(ra) # 4986 <exit>
      exit(1);
    3d1a:	4505                	li	a0,1
    3d1c:	00001097          	auipc	ra,0x1
    3d20:	c6a080e7          	jalr	-918(ra) # 4986 <exit>
        printf("%s: oops createdelete %s didn't exist\n", s, name);
    3d24:	f8040613          	addi	a2,s0,-128
    3d28:	85ea                	mv	a1,s10
    3d2a:	00003517          	auipc	a0,0x3
    3d2e:	87e50513          	addi	a0,a0,-1922 # 65a8 <malloc+0x17b6>
    3d32:	00001097          	auipc	ra,0x1
    3d36:	008080e7          	jalr	8(ra) # 4d3a <printf>
        exit(1);
    3d3a:	4505                	li	a0,1
    3d3c:	00001097          	auipc	ra,0x1
    3d40:	c4a080e7          	jalr	-950(ra) # 4986 <exit>
      } else if((i >= 1 && i < N/2) && fd >= 0){
    3d44:	fff9879b          	addiw	a5,s3,-1
    3d48:	04fcf563          	bgeu	s9,a5,3d92 <createdelete+0x1ee>
      if(fd >= 0)
    3d4c:	02055e63          	bgez	a0,3d88 <createdelete+0x1e4>
    for(pi = 0; pi < NCHILD; pi++){
    3d50:	2485                	addiw	s1,s1,1
    3d52:	0ff4f493          	zext.b	s1,s1
    3d56:	07448063          	beq	s1,s4,3db6 <createdelete+0x212>
      name[0] = 'p' + pi;
    3d5a:	f8940023          	sb	s1,-128(s0)
      name[1] = '0' + i;
    3d5e:	f92400a3          	sb	s2,-127(s0)
      if (strchr(illegal, name[1]) != 0) { continue; }
    3d62:	85ca                	mv	a1,s2
    3d64:	8556                	mv	a0,s5
    3d66:	00001097          	auipc	ra,0x1
    3d6a:	a2a080e7          	jalr	-1494(ra) # 4790 <strchr>
    3d6e:	f16d                	bnez	a0,3d50 <createdelete+0x1ac>
      fd = open(name, 0);
    3d70:	4581                	li	a1,0
    3d72:	855a                	mv	a0,s6
    3d74:	00001097          	auipc	ra,0x1
    3d78:	c56080e7          	jalr	-938(ra) # 49ca <open>
      if((i == 0 || i >= N/2) && fd < 0){
    3d7c:	00098463          	beqz	s3,3d84 <createdelete+0x1e0>
    3d80:	fd3c52e3          	bge	s8,s3,3d44 <createdelete+0x1a0>
    3d84:	fa0540e3          	bltz	a0,3d24 <createdelete+0x180>
        close(fd);
    3d88:	00001097          	auipc	ra,0x1
    3d8c:	c2a080e7          	jalr	-982(ra) # 49b2 <close>
    3d90:	b7c1                	j	3d50 <createdelete+0x1ac>
      } else if((i >= 1 && i < N/2) && fd >= 0){
    3d92:	fa054fe3          	bltz	a0,3d50 <createdelete+0x1ac>
        printf("%s: oops createdelete %s did exist\n", s, name);
    3d96:	f8040613          	addi	a2,s0,-128
    3d9a:	85ea                	mv	a1,s10
    3d9c:	00003517          	auipc	a0,0x3
    3da0:	83450513          	addi	a0,a0,-1996 # 65d0 <malloc+0x17de>
    3da4:	00001097          	auipc	ra,0x1
    3da8:	f96080e7          	jalr	-106(ra) # 4d3a <printf>
        exit(1);
    3dac:	4505                	li	a0,1
    3dae:	00001097          	auipc	ra,0x1
    3db2:	bd8080e7          	jalr	-1064(ra) # 4986 <exit>
  for(i = 0; i < N; i++){
    3db6:	2985                	addiw	s3,s3,1
    3db8:	2905                	addiw	s2,s2,1
    3dba:	0ff97913          	zext.b	s2,s2
    3dbe:	47d1                	li	a5,20
    3dc0:	02f98963          	beq	s3,a5,3df2 <createdelete+0x24e>
    for(pi = 0; pi < NCHILD; pi++){
    3dc4:	84de                	mv	s1,s7
    3dc6:	bf51                	j	3d5a <createdelete+0x1b6>
  for(i = 0; i < N; i++){
    3dc8:	2905                	addiw	s2,s2,1
    3dca:	0ff97913          	zext.b	s2,s2
    3dce:	03590f63          	beq	s2,s5,3e0c <createdelete+0x268>
  name[0] = name[1] = name[2] = 0;
    3dd2:	84da                	mv	s1,s6
      name[0] = 'p' + pi;
    3dd4:	f8940023          	sb	s1,-128(s0)
      name[1] = '0' + i;
    3dd8:	f92400a3          	sb	s2,-127(s0)
      remove(name);
    3ddc:	8552                	mv	a0,s4
    3dde:	00001097          	auipc	ra,0x1
    3de2:	c56080e7          	jalr	-938(ra) # 4a34 <remove>
    for(pi = 0; pi < NCHILD; pi++){
    3de6:	2485                	addiw	s1,s1,1
    3de8:	0ff4f493          	zext.b	s1,s1
    3dec:	ff3494e3          	bne	s1,s3,3dd4 <createdelete+0x230>
    3df0:	bfe1                	j	3dc8 <createdelete+0x224>
    3df2:	03000913          	li	s2,48
  name[0] = name[1] = name[2] = 0;
    3df6:	07000b13          	li	s6,112
      remove(name);
    3dfa:	f8040a13          	addi	s4,s0,-128
    for(pi = 0; pi < NCHILD; pi++){
    3dfe:	07400993          	li	s3,116
  for(i = 0; i < N; i++){
    3e02:	04400a93          	li	s5,68
    3e06:	b7f1                	j	3dd2 <createdelete+0x22e>
      for(i = 0; i < N; i++){
    3e08:	2485                	addiw	s1,s1,1
    3e0a:	bd61                	j	3ca2 <createdelete+0xfe>
}
    3e0c:	60ea                	ld	ra,152(sp)
    3e0e:	644a                	ld	s0,144(sp)
    3e10:	64aa                	ld	s1,136(sp)
    3e12:	690a                	ld	s2,128(sp)
    3e14:	79e6                	ld	s3,120(sp)
    3e16:	7a46                	ld	s4,112(sp)
    3e18:	7aa6                	ld	s5,104(sp)
    3e1a:	7b06                	ld	s6,96(sp)
    3e1c:	6be6                	ld	s7,88(sp)
    3e1e:	6c46                	ld	s8,80(sp)
    3e20:	6ca6                	ld	s9,72(sp)
    3e22:	6d06                	ld	s10,64(sp)
    3e24:	610d                	addi	sp,sp,160
    3e26:	8082                	ret

0000000000003e28 <dirtest>:
{
    3e28:	1101                	addi	sp,sp,-32
    3e2a:	ec06                	sd	ra,24(sp)
    3e2c:	e822                	sd	s0,16(sp)
    3e2e:	e426                	sd	s1,8(sp)
    3e30:	1000                	addi	s0,sp,32
    3e32:	84aa                	mv	s1,a0
  printf("mkdir test\n");
    3e34:	00002517          	auipc	a0,0x2
    3e38:	7d450513          	addi	a0,a0,2004 # 6608 <malloc+0x1816>
    3e3c:	00001097          	auipc	ra,0x1
    3e40:	efe080e7          	jalr	-258(ra) # 4d3a <printf>
  if(mkdir("dir0") < 0){
    3e44:	00002517          	auipc	a0,0x2
    3e48:	7d450513          	addi	a0,a0,2004 # 6618 <malloc+0x1826>
    3e4c:	00001097          	auipc	ra,0x1
    3e50:	b8e080e7          	jalr	-1138(ra) # 49da <mkdir>
    3e54:	04054d63          	bltz	a0,3eae <dirtest+0x86>
  if(chdir("dir0") < 0){
    3e58:	00002517          	auipc	a0,0x2
    3e5c:	7c050513          	addi	a0,a0,1984 # 6618 <malloc+0x1826>
    3e60:	00001097          	auipc	ra,0x1
    3e64:	b82080e7          	jalr	-1150(ra) # 49e2 <chdir>
    3e68:	06054163          	bltz	a0,3eca <dirtest+0xa2>
  if(chdir("..") < 0){
    3e6c:	00002517          	auipc	a0,0x2
    3e70:	20c50513          	addi	a0,a0,524 # 6078 <malloc+0x1286>
    3e74:	00001097          	auipc	ra,0x1
    3e78:	b6e080e7          	jalr	-1170(ra) # 49e2 <chdir>
    3e7c:	06054563          	bltz	a0,3ee6 <dirtest+0xbe>
  if(remove("dir0") < 0){
    3e80:	00002517          	auipc	a0,0x2
    3e84:	79850513          	addi	a0,a0,1944 # 6618 <malloc+0x1826>
    3e88:	00001097          	auipc	ra,0x1
    3e8c:	bac080e7          	jalr	-1108(ra) # 4a34 <remove>
    3e90:	06054963          	bltz	a0,3f02 <dirtest+0xda>
  printf("%s: mkdir test ok\n");
    3e94:	00002517          	auipc	a0,0x2
    3e98:	7d450513          	addi	a0,a0,2004 # 6668 <malloc+0x1876>
    3e9c:	00001097          	auipc	ra,0x1
    3ea0:	e9e080e7          	jalr	-354(ra) # 4d3a <printf>
}
    3ea4:	60e2                	ld	ra,24(sp)
    3ea6:	6442                	ld	s0,16(sp)
    3ea8:	64a2                	ld	s1,8(sp)
    3eaa:	6105                	addi	sp,sp,32
    3eac:	8082                	ret
    printf("%s: mkdir failed\n", s);
    3eae:	85a6                	mv	a1,s1
    3eb0:	00002517          	auipc	a0,0x2
    3eb4:	d4850513          	addi	a0,a0,-696 # 5bf8 <malloc+0xe06>
    3eb8:	00001097          	auipc	ra,0x1
    3ebc:	e82080e7          	jalr	-382(ra) # 4d3a <printf>
    exit(1);
    3ec0:	4505                	li	a0,1
    3ec2:	00001097          	auipc	ra,0x1
    3ec6:	ac4080e7          	jalr	-1340(ra) # 4986 <exit>
    printf("%s: chdir dir0 failed\n", s);
    3eca:	85a6                	mv	a1,s1
    3ecc:	00002517          	auipc	a0,0x2
    3ed0:	75450513          	addi	a0,a0,1876 # 6620 <malloc+0x182e>
    3ed4:	00001097          	auipc	ra,0x1
    3ed8:	e66080e7          	jalr	-410(ra) # 4d3a <printf>
    exit(1);
    3edc:	4505                	li	a0,1
    3ede:	00001097          	auipc	ra,0x1
    3ee2:	aa8080e7          	jalr	-1368(ra) # 4986 <exit>
    printf("%s: chdir .. failed\n", s);
    3ee6:	85a6                	mv	a1,s1
    3ee8:	00002517          	auipc	a0,0x2
    3eec:	75050513          	addi	a0,a0,1872 # 6638 <malloc+0x1846>
    3ef0:	00001097          	auipc	ra,0x1
    3ef4:	e4a080e7          	jalr	-438(ra) # 4d3a <printf>
    exit(1);
    3ef8:	4505                	li	a0,1
    3efa:	00001097          	auipc	ra,0x1
    3efe:	a8c080e7          	jalr	-1396(ra) # 4986 <exit>
    printf("%s: remove dir0 failed\n", s);
    3f02:	85a6                	mv	a1,s1
    3f04:	00002517          	auipc	a0,0x2
    3f08:	74c50513          	addi	a0,a0,1868 # 6650 <malloc+0x185e>
    3f0c:	00001097          	auipc	ra,0x1
    3f10:	e2e080e7          	jalr	-466(ra) # 4d3a <printf>
    exit(1);
    3f14:	4505                	li	a0,1
    3f16:	00001097          	auipc	ra,0x1
    3f1a:	a70080e7          	jalr	-1424(ra) # 4986 <exit>

0000000000003f1e <fourteen>:
{
    3f1e:	1101                	addi	sp,sp,-32
    3f20:	ec06                	sd	ra,24(sp)
    3f22:	e822                	sd	s0,16(sp)
    3f24:	e426                	sd	s1,8(sp)
    3f26:	1000                	addi	s0,sp,32
    3f28:	84aa                	mv	s1,a0
  if(mkdir("12345678901234") != 0){
    3f2a:	00003517          	auipc	a0,0x3
    3f2e:	92650513          	addi	a0,a0,-1754 # 6850 <malloc+0x1a5e>
    3f32:	00001097          	auipc	ra,0x1
    3f36:	aa8080e7          	jalr	-1368(ra) # 49da <mkdir>
    3f3a:	e165                	bnez	a0,401a <fourteen+0xfc>
  if(mkdir("12345678901234/123456789012345") != 0){
    3f3c:	00002517          	auipc	a0,0x2
    3f40:	76c50513          	addi	a0,a0,1900 # 66a8 <malloc+0x18b6>
    3f44:	00001097          	auipc	ra,0x1
    3f48:	a96080e7          	jalr	-1386(ra) # 49da <mkdir>
    3f4c:	e56d                	bnez	a0,4036 <fourteen+0x118>
  fd = open("123456789012345/123456789012345/123456789012345", O_CREATE);
    3f4e:	20000593          	li	a1,512
    3f52:	00002517          	auipc	a0,0x2
    3f56:	7ae50513          	addi	a0,a0,1966 # 6700 <malloc+0x190e>
    3f5a:	00001097          	auipc	ra,0x1
    3f5e:	a70080e7          	jalr	-1424(ra) # 49ca <open>
  if(fd < 0){
    3f62:	0e054863          	bltz	a0,4052 <fourteen+0x134>
  close(fd);
    3f66:	00001097          	auipc	ra,0x1
    3f6a:	a4c080e7          	jalr	-1460(ra) # 49b2 <close>
  fd = open("12345678901234/12345678901234/12345678901234", 0);
    3f6e:	4581                	li	a1,0
    3f70:	00003517          	auipc	a0,0x3
    3f74:	80850513          	addi	a0,a0,-2040 # 6778 <malloc+0x1986>
    3f78:	00001097          	auipc	ra,0x1
    3f7c:	a52080e7          	jalr	-1454(ra) # 49ca <open>
  if(fd < 0){
    3f80:	0e054763          	bltz	a0,406e <fourteen+0x150>
  close(fd);
    3f84:	00001097          	auipc	ra,0x1
    3f88:	a2e080e7          	jalr	-1490(ra) # 49b2 <close>
  if(mkdir("12345678901234/12345678901234") == 0){
    3f8c:	00003517          	auipc	a0,0x3
    3f90:	85c50513          	addi	a0,a0,-1956 # 67e8 <malloc+0x19f6>
    3f94:	00001097          	auipc	ra,0x1
    3f98:	a46080e7          	jalr	-1466(ra) # 49da <mkdir>
    3f9c:	c57d                	beqz	a0,408a <fourteen+0x16c>
  if(mkdir("123456789012345/12345678901234") == 0){
    3f9e:	00003517          	auipc	a0,0x3
    3fa2:	8a250513          	addi	a0,a0,-1886 # 6840 <malloc+0x1a4e>
    3fa6:	00001097          	auipc	ra,0x1
    3faa:	a34080e7          	jalr	-1484(ra) # 49da <mkdir>
    3fae:	cd65                	beqz	a0,40a6 <fourteen+0x188>
  remove("123456789012345/12345678901234");
    3fb0:	00003517          	auipc	a0,0x3
    3fb4:	89050513          	addi	a0,a0,-1904 # 6840 <malloc+0x1a4e>
    3fb8:	00001097          	auipc	ra,0x1
    3fbc:	a7c080e7          	jalr	-1412(ra) # 4a34 <remove>
  remove("12345678901234/12345678901234");
    3fc0:	00003517          	auipc	a0,0x3
    3fc4:	82850513          	addi	a0,a0,-2008 # 67e8 <malloc+0x19f6>
    3fc8:	00001097          	auipc	ra,0x1
    3fcc:	a6c080e7          	jalr	-1428(ra) # 4a34 <remove>
  remove("12345678901234/12345678901234/12345678901234");
    3fd0:	00002517          	auipc	a0,0x2
    3fd4:	7a850513          	addi	a0,a0,1960 # 6778 <malloc+0x1986>
    3fd8:	00001097          	auipc	ra,0x1
    3fdc:	a5c080e7          	jalr	-1444(ra) # 4a34 <remove>
  remove("123456789012345/123456789012345/123456789012345");
    3fe0:	00002517          	auipc	a0,0x2
    3fe4:	72050513          	addi	a0,a0,1824 # 6700 <malloc+0x190e>
    3fe8:	00001097          	auipc	ra,0x1
    3fec:	a4c080e7          	jalr	-1460(ra) # 4a34 <remove>
  remove("12345678901234/123456789012345");
    3ff0:	00002517          	auipc	a0,0x2
    3ff4:	6b850513          	addi	a0,a0,1720 # 66a8 <malloc+0x18b6>
    3ff8:	00001097          	auipc	ra,0x1
    3ffc:	a3c080e7          	jalr	-1476(ra) # 4a34 <remove>
  remove("12345678901234");
    4000:	00003517          	auipc	a0,0x3
    4004:	85050513          	addi	a0,a0,-1968 # 6850 <malloc+0x1a5e>
    4008:	00001097          	auipc	ra,0x1
    400c:	a2c080e7          	jalr	-1492(ra) # 4a34 <remove>
}
    4010:	60e2                	ld	ra,24(sp)
    4012:	6442                	ld	s0,16(sp)
    4014:	64a2                	ld	s1,8(sp)
    4016:	6105                	addi	sp,sp,32
    4018:	8082                	ret
    printf("%s: mkdir 12345678901234 failed\n", s);
    401a:	85a6                	mv	a1,s1
    401c:	00002517          	auipc	a0,0x2
    4020:	66450513          	addi	a0,a0,1636 # 6680 <malloc+0x188e>
    4024:	00001097          	auipc	ra,0x1
    4028:	d16080e7          	jalr	-746(ra) # 4d3a <printf>
    exit(1);
    402c:	4505                	li	a0,1
    402e:	00001097          	auipc	ra,0x1
    4032:	958080e7          	jalr	-1704(ra) # 4986 <exit>
    printf("%s: mkdir 12345678901234/123456789012345 failed\n", s);
    4036:	85a6                	mv	a1,s1
    4038:	00002517          	auipc	a0,0x2
    403c:	69050513          	addi	a0,a0,1680 # 66c8 <malloc+0x18d6>
    4040:	00001097          	auipc	ra,0x1
    4044:	cfa080e7          	jalr	-774(ra) # 4d3a <printf>
    exit(1);
    4048:	4505                	li	a0,1
    404a:	00001097          	auipc	ra,0x1
    404e:	93c080e7          	jalr	-1732(ra) # 4986 <exit>
    printf("%s: create 123456789012345/123456789012345/123456789012345 failed\n", s);
    4052:	85a6                	mv	a1,s1
    4054:	00002517          	auipc	a0,0x2
    4058:	6dc50513          	addi	a0,a0,1756 # 6730 <malloc+0x193e>
    405c:	00001097          	auipc	ra,0x1
    4060:	cde080e7          	jalr	-802(ra) # 4d3a <printf>
    exit(1);
    4064:	4505                	li	a0,1
    4066:	00001097          	auipc	ra,0x1
    406a:	920080e7          	jalr	-1760(ra) # 4986 <exit>
    printf("%s: open 12345678901234/12345678901234/12345678901234 failed\n", s);
    406e:	85a6                	mv	a1,s1
    4070:	00002517          	auipc	a0,0x2
    4074:	73850513          	addi	a0,a0,1848 # 67a8 <malloc+0x19b6>
    4078:	00001097          	auipc	ra,0x1
    407c:	cc2080e7          	jalr	-830(ra) # 4d3a <printf>
    exit(1);
    4080:	4505                	li	a0,1
    4082:	00001097          	auipc	ra,0x1
    4086:	904080e7          	jalr	-1788(ra) # 4986 <exit>
    printf("%s: mkdir 12345678901234/12345678901234 succeeded!\n", s);
    408a:	85a6                	mv	a1,s1
    408c:	00002517          	auipc	a0,0x2
    4090:	77c50513          	addi	a0,a0,1916 # 6808 <malloc+0x1a16>
    4094:	00001097          	auipc	ra,0x1
    4098:	ca6080e7          	jalr	-858(ra) # 4d3a <printf>
    exit(1);
    409c:	4505                	li	a0,1
    409e:	00001097          	auipc	ra,0x1
    40a2:	8e8080e7          	jalr	-1816(ra) # 4986 <exit>
    printf("%s: mkdir 12345678901234/123456789012345 succeeded!\n", s);
    40a6:	85a6                	mv	a1,s1
    40a8:	00002517          	auipc	a0,0x2
    40ac:	7b850513          	addi	a0,a0,1976 # 6860 <malloc+0x1a6e>
    40b0:	00001097          	auipc	ra,0x1
    40b4:	c8a080e7          	jalr	-886(ra) # 4d3a <printf>
    exit(1);
    40b8:	4505                	li	a0,1
    40ba:	00001097          	auipc	ra,0x1
    40be:	8cc080e7          	jalr	-1844(ra) # 4986 <exit>

00000000000040c2 <fsfull>:
{
    40c2:	7171                	addi	sp,sp,-176
    40c4:	f506                	sd	ra,168(sp)
    40c6:	f122                	sd	s0,160(sp)
    40c8:	ed26                	sd	s1,152(sp)
    40ca:	e94a                	sd	s2,144(sp)
    40cc:	e54e                	sd	s3,136(sp)
    40ce:	e152                	sd	s4,128(sp)
    40d0:	fcd6                	sd	s5,120(sp)
    40d2:	f8da                	sd	s6,112(sp)
    40d4:	f4de                	sd	s7,104(sp)
    40d6:	f0e2                	sd	s8,96(sp)
    40d8:	ece6                	sd	s9,88(sp)
    40da:	e8ea                	sd	s10,80(sp)
    40dc:	e4ee                	sd	s11,72(sp)
    40de:	1900                	addi	s0,sp,176
  printf("fsfull test\n");
    40e0:	00002517          	auipc	a0,0x2
    40e4:	7b850513          	addi	a0,a0,1976 # 6898 <malloc+0x1aa6>
    40e8:	00001097          	auipc	ra,0x1
    40ec:	c52080e7          	jalr	-942(ra) # 4d3a <printf>
  for(nfiles = 0; ; nfiles++){
    40f0:	4481                	li	s1,0
    name[0] = 'f';
    40f2:	06600d93          	li	s11,102
    name[1] = '0' + nfiles / 1000;
    40f6:	3e800c93          	li	s9,1000
    name[2] = '0' + (nfiles % 1000) / 100;
    40fa:	06400c13          	li	s8,100
    name[3] = '0' + (nfiles % 100) / 10;
    40fe:	4ba9                	li	s7,10
    printf("%s: writing %s\n", name);
    4100:	f5040b13          	addi	s6,s0,-176
    4104:	00002d17          	auipc	s10,0x2
    4108:	7a4d0d13          	addi	s10,s10,1956 # 68a8 <malloc+0x1ab6>
    name[0] = 'f';
    410c:	f5b40823          	sb	s11,-176(s0)
    name[1] = '0' + nfiles / 1000;
    4110:	0394c7bb          	divw	a5,s1,s9
    4114:	0307879b          	addiw	a5,a5,48
    4118:	f4f408a3          	sb	a5,-175(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    411c:	0394e7bb          	remw	a5,s1,s9
    4120:	0387c7bb          	divw	a5,a5,s8
    4124:	0307879b          	addiw	a5,a5,48
    4128:	f4f40923          	sb	a5,-174(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    412c:	0384e7bb          	remw	a5,s1,s8
    4130:	0377c7bb          	divw	a5,a5,s7
    4134:	0307879b          	addiw	a5,a5,48
    4138:	f4f409a3          	sb	a5,-173(s0)
    name[4] = '0' + (nfiles % 10);
    413c:	0374e7bb          	remw	a5,s1,s7
    4140:	0307879b          	addiw	a5,a5,48
    4144:	f4f40a23          	sb	a5,-172(s0)
    name[5] = '\0';
    4148:	f4040aa3          	sb	zero,-171(s0)
    printf("%s: writing %s\n", name);
    414c:	85da                	mv	a1,s6
    414e:	856a                	mv	a0,s10
    4150:	00001097          	auipc	ra,0x1
    4154:	bea080e7          	jalr	-1046(ra) # 4d3a <printf>
    int fd = open(name, O_CREATE|O_RDWR);
    4158:	20200593          	li	a1,514
    415c:	855a                	mv	a0,s6
    415e:	00001097          	auipc	ra,0x1
    4162:	86c080e7          	jalr	-1940(ra) # 49ca <open>
    4166:	892a                	mv	s2,a0
    if(fd < 0){
    4168:	0a055763          	bgez	a0,4216 <fsfull+0x154>
      printf("%s: open %s failed\n", name);
    416c:	f5040593          	addi	a1,s0,-176
    4170:	00002517          	auipc	a0,0x2
    4174:	74850513          	addi	a0,a0,1864 # 68b8 <malloc+0x1ac6>
    4178:	00001097          	auipc	ra,0x1
    417c:	bc2080e7          	jalr	-1086(ra) # 4d3a <printf>
  while(nfiles >= 0){
    4180:	0604c463          	bltz	s1,41e8 <fsfull+0x126>
    name[0] = 'f';
    4184:	06600b93          	li	s7,102
    name[1] = '0' + nfiles / 1000;
    4188:	3e800a13          	li	s4,1000
    name[2] = '0' + (nfiles % 1000) / 100;
    418c:	06400993          	li	s3,100
    name[3] = '0' + (nfiles % 100) / 10;
    4190:	4929                	li	s2,10
    remove(name);
    4192:	f5040b13          	addi	s6,s0,-176
  while(nfiles >= 0){
    4196:	5afd                	li	s5,-1
    name[0] = 'f';
    4198:	f5740823          	sb	s7,-176(s0)
    name[1] = '0' + nfiles / 1000;
    419c:	0344c7bb          	divw	a5,s1,s4
    41a0:	0307879b          	addiw	a5,a5,48
    41a4:	f4f408a3          	sb	a5,-175(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    41a8:	0344e7bb          	remw	a5,s1,s4
    41ac:	0337c7bb          	divw	a5,a5,s3
    41b0:	0307879b          	addiw	a5,a5,48
    41b4:	f4f40923          	sb	a5,-174(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    41b8:	0334e7bb          	remw	a5,s1,s3
    41bc:	0327c7bb          	divw	a5,a5,s2
    41c0:	0307879b          	addiw	a5,a5,48
    41c4:	f4f409a3          	sb	a5,-173(s0)
    name[4] = '0' + (nfiles % 10);
    41c8:	0324e7bb          	remw	a5,s1,s2
    41cc:	0307879b          	addiw	a5,a5,48
    41d0:	f4f40a23          	sb	a5,-172(s0)
    name[5] = '\0';
    41d4:	f4040aa3          	sb	zero,-171(s0)
    remove(name);
    41d8:	855a                	mv	a0,s6
    41da:	00001097          	auipc	ra,0x1
    41de:	85a080e7          	jalr	-1958(ra) # 4a34 <remove>
    nfiles--;
    41e2:	34fd                	addiw	s1,s1,-1
  while(nfiles >= 0){
    41e4:	fb549ae3          	bne	s1,s5,4198 <fsfull+0xd6>
  printf("fsfull test finished\n");
    41e8:	00002517          	auipc	a0,0x2
    41ec:	70050513          	addi	a0,a0,1792 # 68e8 <malloc+0x1af6>
    41f0:	00001097          	auipc	ra,0x1
    41f4:	b4a080e7          	jalr	-1206(ra) # 4d3a <printf>
}
    41f8:	70aa                	ld	ra,168(sp)
    41fa:	740a                	ld	s0,160(sp)
    41fc:	64ea                	ld	s1,152(sp)
    41fe:	694a                	ld	s2,144(sp)
    4200:	69aa                	ld	s3,136(sp)
    4202:	6a0a                	ld	s4,128(sp)
    4204:	7ae6                	ld	s5,120(sp)
    4206:	7b46                	ld	s6,112(sp)
    4208:	7ba6                	ld	s7,104(sp)
    420a:	7c06                	ld	s8,96(sp)
    420c:	6ce6                	ld	s9,88(sp)
    420e:	6d46                	ld	s10,80(sp)
    4210:	6da6                	ld	s11,72(sp)
    4212:	614d                	addi	sp,sp,176
    4214:	8082                	ret
    int total = 0;
    4216:	4981                	li	s3,0
      int cc = write(fd, buf, BSIZE);
    4218:	00007a97          	auipc	s5,0x7
    421c:	788a8a93          	addi	s5,s5,1928 # b9a0 <buf>
      if(cc < BSIZE)
    4220:	1ff00a13          	li	s4,511
      int cc = write(fd, buf, BSIZE);
    4224:	20000613          	li	a2,512
    4228:	85d6                	mv	a1,s5
    422a:	854a                	mv	a0,s2
    422c:	00000097          	auipc	ra,0x0
    4230:	77c080e7          	jalr	1916(ra) # 49a8 <write>
      if(cc < BSIZE)
    4234:	00aa5563          	bge	s4,a0,423e <fsfull+0x17c>
      total += cc;
    4238:	00a989bb          	addw	s3,s3,a0
    while(1){
    423c:	b7e5                	j	4224 <fsfull+0x162>
    printf("%s: wrote %d bytes\n", total);
    423e:	85ce                	mv	a1,s3
    4240:	00002517          	auipc	a0,0x2
    4244:	69050513          	addi	a0,a0,1680 # 68d0 <malloc+0x1ade>
    4248:	00001097          	auipc	ra,0x1
    424c:	af2080e7          	jalr	-1294(ra) # 4d3a <printf>
    close(fd);
    4250:	854a                	mv	a0,s2
    4252:	00000097          	auipc	ra,0x0
    4256:	760080e7          	jalr	1888(ra) # 49b2 <close>
    if(total == 0)
    425a:	f20983e3          	beqz	s3,4180 <fsfull+0xbe>
  for(nfiles = 0; ; nfiles++){
    425e:	2485                	addiw	s1,s1,1
    4260:	b575                	j	410c <fsfull+0x4a>

0000000000004262 <rand>:
{
    4262:	1141                	addi	sp,sp,-16
    4264:	e422                	sd	s0,8(sp)
    4266:	0800                	addi	s0,sp,16
  randstate = randstate * 1664525 + 1013904223;
    4268:	00004717          	auipc	a4,0x4
    426c:	bb070713          	addi	a4,a4,-1104 # 7e18 <__DATA_BEGIN__>
    4270:	7308                	ld	a0,32(a4)
    4272:	001967b7          	lui	a5,0x196
    4276:	60d78793          	addi	a5,a5,1549 # 19660d <__BSS_END__+0x189455>
    427a:	02f50533          	mul	a0,a0,a5
    427e:	3c6ef7b7          	lui	a5,0x3c6ef
    4282:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__BSS_END__+0x3c6e21a7>
    4286:	953e                	add	a0,a0,a5
    4288:	f308                	sd	a0,32(a4)
}
    428a:	2501                	sext.w	a0,a0
    428c:	6422                	ld	s0,8(sp)
    428e:	0141                	addi	sp,sp,16
    4290:	8082                	ret

0000000000004292 <countfree>:
// because out of memory with lazy allocation results in the process
// taking a fault and being killed, fork and report back.
//
int
countfree()
{
    4292:	7139                	addi	sp,sp,-64
    4294:	fc06                	sd	ra,56(sp)
    4296:	f822                	sd	s0,48(sp)
    4298:	0080                	addi	s0,sp,64
  int fds[2];

  if(pipe(fds) < 0){
    429a:	fc840513          	addi	a0,s0,-56
    429e:	00000097          	auipc	ra,0x0
    42a2:	6fa080e7          	jalr	1786(ra) # 4998 <pipe>
    42a6:	06054a63          	bltz	a0,431a <countfree+0x88>
    printf("pipe() failed in countfree()\n");
    exit(1);
  }
  
  int pid = fork();
    42aa:	00000097          	auipc	ra,0x0
    42ae:	6d4080e7          	jalr	1748(ra) # 497e <fork>

  if(pid < 0){
    42b2:	08054463          	bltz	a0,433a <countfree+0xa8>
    printf("fork failed in countfree()\n");
    exit(1);
  }

  if(pid == 0){
    42b6:	e55d                	bnez	a0,4364 <countfree+0xd2>
    42b8:	f426                	sd	s1,40(sp)
    42ba:	f04a                	sd	s2,32(sp)
    42bc:	ec4e                	sd	s3,24(sp)
    close(fds[0]);
    42be:	fc842503          	lw	a0,-56(s0)
    42c2:	00000097          	auipc	ra,0x0
    42c6:	6f0080e7          	jalr	1776(ra) # 49b2 <close>
    
    while(1){
      uint64 a = (uint64) sbrk(4096);
      if(a == 0xffffffffffffffff){
    42ca:	597d                	li	s2,-1
        break;
      }

      // modify the memory to make sure it's really allocated.
      *(char *)(a + 4096 - 1) = 1;
    42cc:	4485                	li	s1,1

      // report back one more page.
      if(write(fds[1], "x", 1) != 1){
    42ce:	00001997          	auipc	s3,0x1
    42d2:	d0a98993          	addi	s3,s3,-758 # 4fd8 <malloc+0x1e6>
      uint64 a = (uint64) sbrk(4096);
    42d6:	6505                	lui	a0,0x1
    42d8:	00000097          	auipc	ra,0x0
    42dc:	724080e7          	jalr	1828(ra) # 49fc <sbrk>
      if(a == 0xffffffffffffffff){
    42e0:	07250d63          	beq	a0,s2,435a <countfree+0xc8>
      *(char *)(a + 4096 - 1) = 1;
    42e4:	6785                	lui	a5,0x1
    42e6:	97aa                	add	a5,a5,a0
    42e8:	fe978fa3          	sb	s1,-1(a5) # fff <copyinstr2+0xb7>
      if(write(fds[1], "x", 1) != 1){
    42ec:	8626                	mv	a2,s1
    42ee:	85ce                	mv	a1,s3
    42f0:	fcc42503          	lw	a0,-52(s0)
    42f4:	00000097          	auipc	ra,0x0
    42f8:	6b4080e7          	jalr	1716(ra) # 49a8 <write>
    42fc:	fc950de3          	beq	a0,s1,42d6 <countfree+0x44>
        printf("write() failed in countfree()\n");
    4300:	00002517          	auipc	a0,0x2
    4304:	64050513          	addi	a0,a0,1600 # 6940 <malloc+0x1b4e>
    4308:	00001097          	auipc	ra,0x1
    430c:	a32080e7          	jalr	-1486(ra) # 4d3a <printf>
        exit(1);
    4310:	4505                	li	a0,1
    4312:	00000097          	auipc	ra,0x0
    4316:	674080e7          	jalr	1652(ra) # 4986 <exit>
    431a:	f426                	sd	s1,40(sp)
    431c:	f04a                	sd	s2,32(sp)
    431e:	ec4e                	sd	s3,24(sp)
    printf("pipe() failed in countfree()\n");
    4320:	00002517          	auipc	a0,0x2
    4324:	5e050513          	addi	a0,a0,1504 # 6900 <malloc+0x1b0e>
    4328:	00001097          	auipc	ra,0x1
    432c:	a12080e7          	jalr	-1518(ra) # 4d3a <printf>
    exit(1);
    4330:	4505                	li	a0,1
    4332:	00000097          	auipc	ra,0x0
    4336:	654080e7          	jalr	1620(ra) # 4986 <exit>
    433a:	f426                	sd	s1,40(sp)
    433c:	f04a                	sd	s2,32(sp)
    433e:	ec4e                	sd	s3,24(sp)
    printf("fork failed in countfree()\n");
    4340:	00002517          	auipc	a0,0x2
    4344:	5e050513          	addi	a0,a0,1504 # 6920 <malloc+0x1b2e>
    4348:	00001097          	auipc	ra,0x1
    434c:	9f2080e7          	jalr	-1550(ra) # 4d3a <printf>
    exit(1);
    4350:	4505                	li	a0,1
    4352:	00000097          	auipc	ra,0x0
    4356:	634080e7          	jalr	1588(ra) # 4986 <exit>
      }
    }

    exit(0);
    435a:	4501                	li	a0,0
    435c:	00000097          	auipc	ra,0x0
    4360:	62a080e7          	jalr	1578(ra) # 4986 <exit>
    4364:	f426                	sd	s1,40(sp)
    4366:	f04a                	sd	s2,32(sp)
  }

  close(fds[1]);
    4368:	fcc42503          	lw	a0,-52(s0)
    436c:	00000097          	auipc	ra,0x0
    4370:	646080e7          	jalr	1606(ra) # 49b2 <close>

  int n = 0;
    4374:	4481                	li	s1,0
  while(1){
    char c;
    int cc = read(fds[0], &c, 1);
    4376:	fc740913          	addi	s2,s0,-57
    437a:	4605                	li	a2,1
    437c:	85ca                	mv	a1,s2
    437e:	fc842503          	lw	a0,-56(s0)
    4382:	00000097          	auipc	ra,0x0
    4386:	61e080e7          	jalr	1566(ra) # 49a0 <read>
    if(cc < 0){
    438a:	00054563          	bltz	a0,4394 <countfree+0x102>
      printf("read() failed in countfree()\n");
      exit(1);
    }
    if(cc == 0)
    438e:	c10d                	beqz	a0,43b0 <countfree+0x11e>
      break;
    n += 1;
    4390:	2485                	addiw	s1,s1,1
  while(1){
    4392:	b7e5                	j	437a <countfree+0xe8>
    4394:	ec4e                	sd	s3,24(sp)
      printf("read() failed in countfree()\n");
    4396:	00002517          	auipc	a0,0x2
    439a:	5ca50513          	addi	a0,a0,1482 # 6960 <malloc+0x1b6e>
    439e:	00001097          	auipc	ra,0x1
    43a2:	99c080e7          	jalr	-1636(ra) # 4d3a <printf>
      exit(1);
    43a6:	4505                	li	a0,1
    43a8:	00000097          	auipc	ra,0x0
    43ac:	5de080e7          	jalr	1502(ra) # 4986 <exit>
  }

  close(fds[0]);
    43b0:	fc842503          	lw	a0,-56(s0)
    43b4:	00000097          	auipc	ra,0x0
    43b8:	5fe080e7          	jalr	1534(ra) # 49b2 <close>
  wait((int*)0);
    43bc:	4501                	li	a0,0
    43be:	00000097          	auipc	ra,0x0
    43c2:	5d2080e7          	jalr	1490(ra) # 4990 <wait>
  
  return n;
}
    43c6:	8526                	mv	a0,s1
    43c8:	74a2                	ld	s1,40(sp)
    43ca:	7902                	ld	s2,32(sp)
    43cc:	70e2                	ld	ra,56(sp)
    43ce:	7442                	ld	s0,48(sp)
    43d0:	6121                	addi	sp,sp,64
    43d2:	8082                	ret

00000000000043d4 <run>:

// run each test in its own process. run returns 1 if child's exit()
// indicates success.
int
run(void f(char *), char *s) {
    43d4:	7179                	addi	sp,sp,-48
    43d6:	f406                	sd	ra,40(sp)
    43d8:	f022                	sd	s0,32(sp)
    43da:	ec26                	sd	s1,24(sp)
    43dc:	e84a                	sd	s2,16(sp)
    43de:	1800                	addi	s0,sp,48
    43e0:	84aa                	mv	s1,a0
    43e2:	892e                	mv	s2,a1
  int pid;
  int xstatus;

  printf("test %s: ", s);
    43e4:	00002517          	auipc	a0,0x2
    43e8:	59c50513          	addi	a0,a0,1436 # 6980 <malloc+0x1b8e>
    43ec:	00001097          	auipc	ra,0x1
    43f0:	94e080e7          	jalr	-1714(ra) # 4d3a <printf>
  if((pid = fork()) < 0) {
    43f4:	00000097          	auipc	ra,0x0
    43f8:	58a080e7          	jalr	1418(ra) # 497e <fork>
    43fc:	02054e63          	bltz	a0,4438 <run+0x64>
    printf("runtest: fork error\n");
    exit(1);
  }
  if(pid == 0) {
    4400:	c929                	beqz	a0,4452 <run+0x7e>
    f(s);
    exit(0);
  } else {
    wait(&xstatus);
    4402:	fdc40513          	addi	a0,s0,-36
    4406:	00000097          	auipc	ra,0x0
    440a:	58a080e7          	jalr	1418(ra) # 4990 <wait>
    if(xstatus != 0) 
    440e:	fdc42783          	lw	a5,-36(s0)
    4412:	c7b9                	beqz	a5,4460 <run+0x8c>
      printf("FAILED\n");
    4414:	00002517          	auipc	a0,0x2
    4418:	59450513          	addi	a0,a0,1428 # 69a8 <malloc+0x1bb6>
    441c:	00001097          	auipc	ra,0x1
    4420:	91e080e7          	jalr	-1762(ra) # 4d3a <printf>
    else
      printf("OK\n");
    return xstatus == 0;
    4424:	fdc42503          	lw	a0,-36(s0)
  }
}
    4428:	00153513          	seqz	a0,a0
    442c:	70a2                	ld	ra,40(sp)
    442e:	7402                	ld	s0,32(sp)
    4430:	64e2                	ld	s1,24(sp)
    4432:	6942                	ld	s2,16(sp)
    4434:	6145                	addi	sp,sp,48
    4436:	8082                	ret
    printf("runtest: fork error\n");
    4438:	00002517          	auipc	a0,0x2
    443c:	55850513          	addi	a0,a0,1368 # 6990 <malloc+0x1b9e>
    4440:	00001097          	auipc	ra,0x1
    4444:	8fa080e7          	jalr	-1798(ra) # 4d3a <printf>
    exit(1);
    4448:	4505                	li	a0,1
    444a:	00000097          	auipc	ra,0x0
    444e:	53c080e7          	jalr	1340(ra) # 4986 <exit>
    f(s);
    4452:	854a                	mv	a0,s2
    4454:	9482                	jalr	s1
    exit(0);
    4456:	4501                	li	a0,0
    4458:	00000097          	auipc	ra,0x0
    445c:	52e080e7          	jalr	1326(ra) # 4986 <exit>
      printf("OK\n");
    4460:	00002517          	auipc	a0,0x2
    4464:	55050513          	addi	a0,a0,1360 # 69b0 <malloc+0x1bbe>
    4468:	00001097          	auipc	ra,0x1
    446c:	8d2080e7          	jalr	-1838(ra) # 4d3a <printf>
    4470:	bf55                	j	4424 <run+0x50>

0000000000004472 <main>:

int
main(int argc, char *argv[])
{
    4472:	c8010113          	addi	sp,sp,-896
    4476:	36113c23          	sd	ra,888(sp)
    447a:	36813823          	sd	s0,880(sp)
    447e:	35313c23          	sd	s3,856(sp)
    4482:	0700                	addi	s0,sp,896
    4484:	89aa                	mv	s3,a0
  int continuous = 0;
  char *justone = 0;

  if(argc == 2 && strcmp(argv[1], "-c") == 0){
    4486:	4789                	li	a5,2
    4488:	0af50263          	beq	a0,a5,452c <main+0xba>
    continuous = 1;
  } else if(argc == 2 && strcmp(argv[1], "-C") == 0){
    continuous = 2;
  } else if(argc == 2 && argv[1][0] != '-'){
    justone = argv[1];
  } else if(argc > 1){
    448c:	4785                	li	a5,1
    448e:	14a7c263          	blt	a5,a0,45d2 <main+0x160>
  char *justone = 0;
    4492:	4981                	li	s3,0
    4494:	36913423          	sd	s1,872(sp)
    4498:	37213023          	sd	s2,864(sp)
    449c:	35413823          	sd	s4,848(sp)
    44a0:	35513423          	sd	s5,840(sp)
    44a4:	35613023          	sd	s6,832(sp)
  }
  
  struct test {
    void (*f)(char *);
    char *s;
  } tests[] = {
    44a8:	00004797          	auipc	a5,0x4
    44ac:	99878793          	addi	a5,a5,-1640 # 7e40 <randstate+0x8>
    44b0:	c8040713          	addi	a4,s0,-896
    44b4:	00004817          	auipc	a6,0x4
    44b8:	ccc80813          	addi	a6,a6,-820 # 8180 <name>
    44bc:	6388                	ld	a0,0(a5)
    44be:	678c                	ld	a1,8(a5)
    44c0:	6b90                	ld	a2,16(a5)
    44c2:	6f94                	ld	a3,24(a5)
    44c4:	e308                	sd	a0,0(a4)
    44c6:	e70c                	sd	a1,8(a4)
    44c8:	eb10                	sd	a2,16(a4)
    44ca:	ef14                	sd	a3,24(a4)
    44cc:	02078793          	addi	a5,a5,32
    44d0:	02070713          	addi	a4,a4,32
    44d4:	ff0794e3          	bne	a5,a6,44bc <main+0x4a>
          exit(1);
      }
    }
  }

  printf("usertests starting\n");
    44d8:	00002517          	auipc	a0,0x2
    44dc:	59850513          	addi	a0,a0,1432 # 6a70 <malloc+0x1c7e>
    44e0:	00001097          	auipc	ra,0x1
    44e4:	85a080e7          	jalr	-1958(ra) # 4d3a <printf>
  int free0 = countfree();
    44e8:	00000097          	auipc	ra,0x0
    44ec:	daa080e7          	jalr	-598(ra) # 4292 <countfree>
    44f0:	8aaa                	mv	s5,a0
  int free1 = 0;
  int fail = 0;
  for (struct test *t = tests; t->s != 0; t++) {
    44f2:	c8843903          	ld	s2,-888(s0)
    44f6:	c8040493          	addi	s1,s0,-896
  int fail = 0;
    44fa:	4a01                	li	s4,0
    if((justone == 0) || strcmp(t->s, justone) == 0) {
      if(!run(t->f, t->s))
        fail = 1;
    44fc:	4b05                	li	s6,1
  for (struct test *t = tests; t->s != 0; t++) {
    44fe:	12091963          	bnez	s2,4630 <main+0x1be>
  }

  if(fail){
    printf("SOME TESTS FAILED\n");
    exit(1);
  } else if((free1 = countfree()) < free0){
    4502:	00000097          	auipc	ra,0x0
    4506:	d90080e7          	jalr	-624(ra) # 4292 <countfree>
    450a:	85aa                	mv	a1,a0
    450c:	17555363          	bge	a0,s5,4672 <main+0x200>
    printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
    4510:	8656                	mv	a2,s5
    4512:	00002517          	auipc	a0,0x2
    4516:	51650513          	addi	a0,a0,1302 # 6a28 <malloc+0x1c36>
    451a:	00001097          	auipc	ra,0x1
    451e:	820080e7          	jalr	-2016(ra) # 4d3a <printf>
    exit(1);
    4522:	4505                	li	a0,1
    4524:	00000097          	auipc	ra,0x0
    4528:	462080e7          	jalr	1122(ra) # 4986 <exit>
    452c:	36913423          	sd	s1,872(sp)
    4530:	37213023          	sd	s2,864(sp)
    4534:	35413823          	sd	s4,848(sp)
    4538:	35513423          	sd	s5,840(sp)
    453c:	35613023          	sd	s6,832(sp)
    4540:	84ae                	mv	s1,a1
  if(argc == 2 && strcmp(argv[1], "-c") == 0){
    4542:	00002597          	auipc	a1,0x2
    4546:	47658593          	addi	a1,a1,1142 # 69b8 <malloc+0x1bc6>
    454a:	6488                	ld	a0,8(s1)
    454c:	00000097          	auipc	ra,0x0
    4550:	1cc080e7          	jalr	460(ra) # 4718 <strcmp>
    4554:	ed21                	bnez	a0,45ac <main+0x13a>
    continuous = 1;
    4556:	4985                	li	s3,1
  } tests[] = {
    4558:	00004797          	auipc	a5,0x4
    455c:	8e878793          	addi	a5,a5,-1816 # 7e40 <randstate+0x8>
    4560:	c8040713          	addi	a4,s0,-896
    4564:	00004817          	auipc	a6,0x4
    4568:	c1c80813          	addi	a6,a6,-996 # 8180 <name>
    456c:	6388                	ld	a0,0(a5)
    456e:	678c                	ld	a1,8(a5)
    4570:	6b90                	ld	a2,16(a5)
    4572:	6f94                	ld	a3,24(a5)
    4574:	e308                	sd	a0,0(a4)
    4576:	e70c                	sd	a1,8(a4)
    4578:	eb10                	sd	a2,16(a4)
    457a:	ef14                	sd	a3,24(a4)
    457c:	02078793          	addi	a5,a5,32
    4580:	02070713          	addi	a4,a4,32
    4584:	ff0794e3          	bne	a5,a6,456c <main+0xfa>
    printf("continuous usertests starting\n");
    4588:	00002517          	auipc	a0,0x2
    458c:	50050513          	addi	a0,a0,1280 # 6a88 <malloc+0x1c96>
    4590:	00000097          	auipc	ra,0x0
    4594:	7aa080e7          	jalr	1962(ra) # 4d3a <printf>
        printf("SOME TESTS FAILED\n");
    4598:	00002a97          	auipc	s5,0x2
    459c:	478a8a93          	addi	s5,s5,1144 # 6a10 <malloc+0x1c1e>
        if(continuous != 2)
    45a0:	4a09                	li	s4,2
        printf("FAILED -- lost %d free pages\n", free0 - free1);
    45a2:	00002b17          	auipc	s6,0x2
    45a6:	44eb0b13          	addi	s6,s6,1102 # 69f0 <malloc+0x1bfe>
    45aa:	a8f5                	j	46a6 <main+0x234>
  } else if(argc == 2 && strcmp(argv[1], "-C") == 0){
    45ac:	00002597          	auipc	a1,0x2
    45b0:	41458593          	addi	a1,a1,1044 # 69c0 <malloc+0x1bce>
    45b4:	6488                	ld	a0,8(s1)
    45b6:	00000097          	auipc	ra,0x0
    45ba:	162080e7          	jalr	354(ra) # 4718 <strcmp>
    45be:	dd49                	beqz	a0,4558 <main+0xe6>
  } else if(argc == 2 && argv[1][0] != '-'){
    45c0:	0084b983          	ld	s3,8(s1)
    45c4:	0009c703          	lbu	a4,0(s3)
    45c8:	02d00793          	li	a5,45
    45cc:	ecf71ee3          	bne	a4,a5,44a8 <main+0x36>
    45d0:	a819                	j	45e6 <main+0x174>
    45d2:	36913423          	sd	s1,872(sp)
    45d6:	37213023          	sd	s2,864(sp)
    45da:	35413823          	sd	s4,848(sp)
    45de:	35513423          	sd	s5,840(sp)
    45e2:	35613023          	sd	s6,832(sp)
    printf("Usage: usertests [-c] [testname]\n");
    45e6:	00002517          	auipc	a0,0x2
    45ea:	3e250513          	addi	a0,a0,994 # 69c8 <malloc+0x1bd6>
    45ee:	00000097          	auipc	ra,0x0
    45f2:	74c080e7          	jalr	1868(ra) # 4d3a <printf>
    exit(1);
    45f6:	4505                	li	a0,1
    45f8:	00000097          	auipc	ra,0x0
    45fc:	38e080e7          	jalr	910(ra) # 4986 <exit>
          exit(1);
    4600:	4505                	li	a0,1
    4602:	00000097          	auipc	ra,0x0
    4606:	384080e7          	jalr	900(ra) # 4986 <exit>
        printf("FAILED -- lost %d free pages\n", free0 - free1);
    460a:	40a905bb          	subw	a1,s2,a0
    460e:	855a                	mv	a0,s6
    4610:	00000097          	auipc	ra,0x0
    4614:	72a080e7          	jalr	1834(ra) # 4d3a <printf>
        if(continuous != 2)
    4618:	09498763          	beq	s3,s4,46a6 <main+0x234>
          exit(1);
    461c:	4505                	li	a0,1
    461e:	00000097          	auipc	ra,0x0
    4622:	368080e7          	jalr	872(ra) # 4986 <exit>
  for (struct test *t = tests; t->s != 0; t++) {
    4626:	04c1                	addi	s1,s1,16
    4628:	0084b903          	ld	s2,8(s1)
    462c:	02090463          	beqz	s2,4654 <main+0x1e2>
    if((justone == 0) || strcmp(t->s, justone) == 0) {
    4630:	00098963          	beqz	s3,4642 <main+0x1d0>
    4634:	85ce                	mv	a1,s3
    4636:	854a                	mv	a0,s2
    4638:	00000097          	auipc	ra,0x0
    463c:	0e0080e7          	jalr	224(ra) # 4718 <strcmp>
    4640:	f17d                	bnez	a0,4626 <main+0x1b4>
      if(!run(t->f, t->s))
    4642:	85ca                	mv	a1,s2
    4644:	6088                	ld	a0,0(s1)
    4646:	00000097          	auipc	ra,0x0
    464a:	d8e080e7          	jalr	-626(ra) # 43d4 <run>
    464e:	fd61                	bnez	a0,4626 <main+0x1b4>
        fail = 1;
    4650:	8a5a                	mv	s4,s6
    4652:	bfd1                	j	4626 <main+0x1b4>
  if(fail){
    4654:	ea0a07e3          	beqz	s4,4502 <main+0x90>
    printf("SOME TESTS FAILED\n");
    4658:	00002517          	auipc	a0,0x2
    465c:	3b850513          	addi	a0,a0,952 # 6a10 <malloc+0x1c1e>
    4660:	00000097          	auipc	ra,0x0
    4664:	6da080e7          	jalr	1754(ra) # 4d3a <printf>
    exit(1);
    4668:	4505                	li	a0,1
    466a:	00000097          	auipc	ra,0x0
    466e:	31c080e7          	jalr	796(ra) # 4986 <exit>
  } else {
    printf("ALL TESTS PASSED\n");
    4672:	00002517          	auipc	a0,0x2
    4676:	3e650513          	addi	a0,a0,998 # 6a58 <malloc+0x1c66>
    467a:	00000097          	auipc	ra,0x0
    467e:	6c0080e7          	jalr	1728(ra) # 4d3a <printf>
    exit(0);
    4682:	4501                	li	a0,0
    4684:	00000097          	auipc	ra,0x0
    4688:	302080e7          	jalr	770(ra) # 4986 <exit>
        printf("SOME TESTS FAILED\n");
    468c:	8556                	mv	a0,s5
    468e:	00000097          	auipc	ra,0x0
    4692:	6ac080e7          	jalr	1708(ra) # 4d3a <printf>
        if(continuous != 2)
    4696:	f74995e3          	bne	s3,s4,4600 <main+0x18e>
      int free1 = countfree();
    469a:	00000097          	auipc	ra,0x0
    469e:	bf8080e7          	jalr	-1032(ra) # 4292 <countfree>
      if(free1 < free0){
    46a2:	f72544e3          	blt	a0,s2,460a <main+0x198>
      int free0 = countfree();
    46a6:	00000097          	auipc	ra,0x0
    46aa:	bec080e7          	jalr	-1044(ra) # 4292 <countfree>
    46ae:	892a                	mv	s2,a0
      for (struct test *t = tests; t->s != 0; t++) {
    46b0:	c8843583          	ld	a1,-888(s0)
    46b4:	d1fd                	beqz	a1,469a <main+0x228>
    46b6:	c8040493          	addi	s1,s0,-896
        if(!run(t->f, t->s)){
    46ba:	6088                	ld	a0,0(s1)
    46bc:	00000097          	auipc	ra,0x0
    46c0:	d18080e7          	jalr	-744(ra) # 43d4 <run>
    46c4:	d561                	beqz	a0,468c <main+0x21a>
      for (struct test *t = tests; t->s != 0; t++) {
    46c6:	04c1                	addi	s1,s1,16
    46c8:	648c                	ld	a1,8(s1)
    46ca:	f9e5                	bnez	a1,46ba <main+0x248>
    46cc:	b7f9                	j	469a <main+0x228>

00000000000046ce <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
    46ce:	1141                	addi	sp,sp,-16
    46d0:	e422                	sd	s0,8(sp)
    46d2:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
    46d4:	87aa                	mv	a5,a0
    46d6:	0585                	addi	a1,a1,1
    46d8:	0785                	addi	a5,a5,1
    46da:	fff5c703          	lbu	a4,-1(a1)
    46de:	fee78fa3          	sb	a4,-1(a5)
    46e2:	fb75                	bnez	a4,46d6 <strcpy+0x8>
    ;
  return os;
}
    46e4:	6422                	ld	s0,8(sp)
    46e6:	0141                	addi	sp,sp,16
    46e8:	8082                	ret

00000000000046ea <strcat>:

char*
strcat(char *s, const char *t)
{
    46ea:	1141                	addi	sp,sp,-16
    46ec:	e422                	sd	s0,8(sp)
    46ee:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
    46f0:	00054783          	lbu	a5,0(a0)
    46f4:	c385                	beqz	a5,4714 <strcat+0x2a>
    46f6:	87aa                	mv	a5,a0
    s++;
    46f8:	0785                	addi	a5,a5,1
  while(*s)
    46fa:	0007c703          	lbu	a4,0(a5)
    46fe:	ff6d                	bnez	a4,46f8 <strcat+0xe>
  while((*s++ = *t++))
    4700:	0585                	addi	a1,a1,1
    4702:	0785                	addi	a5,a5,1
    4704:	fff5c703          	lbu	a4,-1(a1)
    4708:	fee78fa3          	sb	a4,-1(a5)
    470c:	fb75                	bnez	a4,4700 <strcat+0x16>
    ;
  return os;
}
    470e:	6422                	ld	s0,8(sp)
    4710:	0141                	addi	sp,sp,16
    4712:	8082                	ret
  while(*s)
    4714:	87aa                	mv	a5,a0
    4716:	b7ed                	j	4700 <strcat+0x16>

0000000000004718 <strcmp>:


int
strcmp(const char *p, const char *q)
{
    4718:	1141                	addi	sp,sp,-16
    471a:	e422                	sd	s0,8(sp)
    471c:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
    471e:	00054783          	lbu	a5,0(a0)
    4722:	cb91                	beqz	a5,4736 <strcmp+0x1e>
    4724:	0005c703          	lbu	a4,0(a1)
    4728:	00f71763          	bne	a4,a5,4736 <strcmp+0x1e>
    p++, q++;
    472c:	0505                	addi	a0,a0,1
    472e:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
    4730:	00054783          	lbu	a5,0(a0)
    4734:	fbe5                	bnez	a5,4724 <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
    4736:	0005c503          	lbu	a0,0(a1)
}
    473a:	40a7853b          	subw	a0,a5,a0
    473e:	6422                	ld	s0,8(sp)
    4740:	0141                	addi	sp,sp,16
    4742:	8082                	ret

0000000000004744 <strlen>:

uint
strlen(const char *s)
{
    4744:	1141                	addi	sp,sp,-16
    4746:	e422                	sd	s0,8(sp)
    4748:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    474a:	00054783          	lbu	a5,0(a0)
    474e:	cf91                	beqz	a5,476a <strlen+0x26>
    4750:	0505                	addi	a0,a0,1
    4752:	87aa                	mv	a5,a0
    4754:	86be                	mv	a3,a5
    4756:	0785                	addi	a5,a5,1
    4758:	fff7c703          	lbu	a4,-1(a5)
    475c:	ff65                	bnez	a4,4754 <strlen+0x10>
    475e:	40a6853b          	subw	a0,a3,a0
    4762:	2505                	addiw	a0,a0,1
    ;
  return n;
}
    4764:	6422                	ld	s0,8(sp)
    4766:	0141                	addi	sp,sp,16
    4768:	8082                	ret
  for(n = 0; s[n]; n++)
    476a:	4501                	li	a0,0
    476c:	bfe5                	j	4764 <strlen+0x20>

000000000000476e <memset>:

void*
memset(void *dst, int c, uint n)
{
    476e:	1141                	addi	sp,sp,-16
    4770:	e422                	sd	s0,8(sp)
    4772:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    4774:	ca19                	beqz	a2,478a <memset+0x1c>
    4776:	87aa                	mv	a5,a0
    4778:	1602                	slli	a2,a2,0x20
    477a:	9201                	srli	a2,a2,0x20
    477c:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    4780:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    4784:	0785                	addi	a5,a5,1
    4786:	fee79de3          	bne	a5,a4,4780 <memset+0x12>
  }
  return dst;
}
    478a:	6422                	ld	s0,8(sp)
    478c:	0141                	addi	sp,sp,16
    478e:	8082                	ret

0000000000004790 <strchr>:

char*
strchr(const char *s, char c)
{
    4790:	1141                	addi	sp,sp,-16
    4792:	e422                	sd	s0,8(sp)
    4794:	0800                	addi	s0,sp,16
  for(; *s; s++)
    4796:	00054783          	lbu	a5,0(a0)
    479a:	cb99                	beqz	a5,47b0 <strchr+0x20>
    if(*s == c)
    479c:	00f58763          	beq	a1,a5,47aa <strchr+0x1a>
  for(; *s; s++)
    47a0:	0505                	addi	a0,a0,1
    47a2:	00054783          	lbu	a5,0(a0)
    47a6:	fbfd                	bnez	a5,479c <strchr+0xc>
      return (char*)s;
  return 0;
    47a8:	4501                	li	a0,0
}
    47aa:	6422                	ld	s0,8(sp)
    47ac:	0141                	addi	sp,sp,16
    47ae:	8082                	ret
  return 0;
    47b0:	4501                	li	a0,0
    47b2:	bfe5                	j	47aa <strchr+0x1a>

00000000000047b4 <gets>:

char*
gets(char *buf, int max)
{
    47b4:	711d                	addi	sp,sp,-96
    47b6:	ec86                	sd	ra,88(sp)
    47b8:	e8a2                	sd	s0,80(sp)
    47ba:	e4a6                	sd	s1,72(sp)
    47bc:	e0ca                	sd	s2,64(sp)
    47be:	fc4e                	sd	s3,56(sp)
    47c0:	f852                	sd	s4,48(sp)
    47c2:	f456                	sd	s5,40(sp)
    47c4:	f05a                	sd	s6,32(sp)
    47c6:	ec5e                	sd	s7,24(sp)
    47c8:	e862                	sd	s8,16(sp)
    47ca:	1080                	addi	s0,sp,96
    47cc:	8baa                	mv	s7,a0
    47ce:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    47d0:	892a                	mv	s2,a0
    47d2:	4481                	li	s1,0
    cc = read(0, &c, 1);
    47d4:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
    47d8:	4b29                	li	s6,10
    47da:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
    47dc:	89a6                	mv	s3,s1
    47de:	2485                	addiw	s1,s1,1
    47e0:	0344d763          	bge	s1,s4,480e <gets+0x5a>
    cc = read(0, &c, 1);
    47e4:	4605                	li	a2,1
    47e6:	85d6                	mv	a1,s5
    47e8:	4501                	li	a0,0
    47ea:	00000097          	auipc	ra,0x0
    47ee:	1b6080e7          	jalr	438(ra) # 49a0 <read>
    if(cc < 1)
    47f2:	00a05e63          	blez	a0,480e <gets+0x5a>
    buf[i++] = c;
    47f6:	faf44783          	lbu	a5,-81(s0)
    47fa:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
    47fe:	01678763          	beq	a5,s6,480c <gets+0x58>
    4802:	0905                	addi	s2,s2,1
    4804:	fd879ce3          	bne	a5,s8,47dc <gets+0x28>
    buf[i++] = c;
    4808:	89a6                	mv	s3,s1
    480a:	a011                	j	480e <gets+0x5a>
    480c:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
    480e:	99de                	add	s3,s3,s7
    4810:	00098023          	sb	zero,0(s3)
  return buf;
}
    4814:	855e                	mv	a0,s7
    4816:	60e6                	ld	ra,88(sp)
    4818:	6446                	ld	s0,80(sp)
    481a:	64a6                	ld	s1,72(sp)
    481c:	6906                	ld	s2,64(sp)
    481e:	79e2                	ld	s3,56(sp)
    4820:	7a42                	ld	s4,48(sp)
    4822:	7aa2                	ld	s5,40(sp)
    4824:	7b02                	ld	s6,32(sp)
    4826:	6be2                	ld	s7,24(sp)
    4828:	6c42                	ld	s8,16(sp)
    482a:	6125                	addi	sp,sp,96
    482c:	8082                	ret

000000000000482e <stat>:

int
stat(const char *n, struct stat *st)
{
    482e:	1101                	addi	sp,sp,-32
    4830:	ec06                	sd	ra,24(sp)
    4832:	e822                	sd	s0,16(sp)
    4834:	e04a                	sd	s2,0(sp)
    4836:	1000                	addi	s0,sp,32
    4838:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
    483a:	4581                	li	a1,0
    483c:	00000097          	auipc	ra,0x0
    4840:	18e080e7          	jalr	398(ra) # 49ca <open>
  if(fd < 0)
    4844:	02054663          	bltz	a0,4870 <stat+0x42>
    4848:	e426                	sd	s1,8(sp)
    484a:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
    484c:	85ca                	mv	a1,s2
    484e:	00000097          	auipc	ra,0x0
    4852:	184080e7          	jalr	388(ra) # 49d2 <fstat>
    4856:	892a                	mv	s2,a0
  close(fd);
    4858:	8526                	mv	a0,s1
    485a:	00000097          	auipc	ra,0x0
    485e:	158080e7          	jalr	344(ra) # 49b2 <close>
  return r;
    4862:	64a2                	ld	s1,8(sp)
}
    4864:	854a                	mv	a0,s2
    4866:	60e2                	ld	ra,24(sp)
    4868:	6442                	ld	s0,16(sp)
    486a:	6902                	ld	s2,0(sp)
    486c:	6105                	addi	sp,sp,32
    486e:	8082                	ret
    return -1;
    4870:	597d                	li	s2,-1
    4872:	bfcd                	j	4864 <stat+0x36>

0000000000004874 <atoi>:

int
atoi(const char *s)
{
    4874:	1141                	addi	sp,sp,-16
    4876:	e422                	sd	s0,8(sp)
    4878:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
    487a:	00054703          	lbu	a4,0(a0)
    487e:	02d00793          	li	a5,45
  int neg = 1;
    4882:	4585                	li	a1,1
  if (*s == '-') {
    4884:	04f70363          	beq	a4,a5,48ca <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
    4888:	00054703          	lbu	a4,0(a0)
    488c:	fd07079b          	addiw	a5,a4,-48
    4890:	0ff7f793          	zext.b	a5,a5
    4894:	46a5                	li	a3,9
    4896:	02f6ed63          	bltu	a3,a5,48d0 <atoi+0x5c>
  n = 0;
    489a:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
    489c:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
    489e:	0505                	addi	a0,a0,1
    48a0:	0026979b          	slliw	a5,a3,0x2
    48a4:	9fb5                	addw	a5,a5,a3
    48a6:	0017979b          	slliw	a5,a5,0x1
    48aa:	9fb9                	addw	a5,a5,a4
    48ac:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
    48b0:	00054703          	lbu	a4,0(a0)
    48b4:	fd07079b          	addiw	a5,a4,-48
    48b8:	0ff7f793          	zext.b	a5,a5
    48bc:	fef671e3          	bgeu	a2,a5,489e <atoi+0x2a>
  return n * neg;
}
    48c0:	02d5853b          	mulw	a0,a1,a3
    48c4:	6422                	ld	s0,8(sp)
    48c6:	0141                	addi	sp,sp,16
    48c8:	8082                	ret
    s++;
    48ca:	0505                	addi	a0,a0,1
    neg = -1;
    48cc:	55fd                	li	a1,-1
    48ce:	bf6d                	j	4888 <atoi+0x14>
  n = 0;
    48d0:	4681                	li	a3,0
    48d2:	b7fd                	j	48c0 <atoi+0x4c>

00000000000048d4 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
    48d4:	1141                	addi	sp,sp,-16
    48d6:	e422                	sd	s0,8(sp)
    48d8:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
    48da:	02b57463          	bgeu	a0,a1,4902 <memmove+0x2e>
    while(n-- > 0)
    48de:	00c05f63          	blez	a2,48fc <memmove+0x28>
    48e2:	1602                	slli	a2,a2,0x20
    48e4:	9201                	srli	a2,a2,0x20
    48e6:	00c507b3          	add	a5,a0,a2
  dst = vdst;
    48ea:	872a                	mv	a4,a0
      *dst++ = *src++;
    48ec:	0585                	addi	a1,a1,1
    48ee:	0705                	addi	a4,a4,1
    48f0:	fff5c683          	lbu	a3,-1(a1)
    48f4:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
    48f8:	fef71ae3          	bne	a4,a5,48ec <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
    48fc:	6422                	ld	s0,8(sp)
    48fe:	0141                	addi	sp,sp,16
    4900:	8082                	ret
    dst += n;
    4902:	00c50733          	add	a4,a0,a2
    src += n;
    4906:	95b2                	add	a1,a1,a2
    while(n-- > 0)
    4908:	fec05ae3          	blez	a2,48fc <memmove+0x28>
    490c:	fff6079b          	addiw	a5,a2,-1
    4910:	1782                	slli	a5,a5,0x20
    4912:	9381                	srli	a5,a5,0x20
    4914:	fff7c793          	not	a5,a5
    4918:	97ba                	add	a5,a5,a4
      *--dst = *--src;
    491a:	15fd                	addi	a1,a1,-1
    491c:	177d                	addi	a4,a4,-1
    491e:	0005c683          	lbu	a3,0(a1)
    4922:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
    4926:	fee79ae3          	bne	a5,a4,491a <memmove+0x46>
    492a:	bfc9                	j	48fc <memmove+0x28>

000000000000492c <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
    492c:	1141                	addi	sp,sp,-16
    492e:	e422                	sd	s0,8(sp)
    4930:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
    4932:	ca05                	beqz	a2,4962 <memcmp+0x36>
    4934:	fff6069b          	addiw	a3,a2,-1
    4938:	1682                	slli	a3,a3,0x20
    493a:	9281                	srli	a3,a3,0x20
    493c:	0685                	addi	a3,a3,1
    493e:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
    4940:	00054783          	lbu	a5,0(a0)
    4944:	0005c703          	lbu	a4,0(a1)
    4948:	00e79863          	bne	a5,a4,4958 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
    494c:	0505                	addi	a0,a0,1
    p2++;
    494e:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    4950:	fed518e3          	bne	a0,a3,4940 <memcmp+0x14>
  }
  return 0;
    4954:	4501                	li	a0,0
    4956:	a019                	j	495c <memcmp+0x30>
      return *p1 - *p2;
    4958:	40e7853b          	subw	a0,a5,a4
}
    495c:	6422                	ld	s0,8(sp)
    495e:	0141                	addi	sp,sp,16
    4960:	8082                	ret
  return 0;
    4962:	4501                	li	a0,0
    4964:	bfe5                	j	495c <memcmp+0x30>

0000000000004966 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
    4966:	1141                	addi	sp,sp,-16
    4968:	e406                	sd	ra,8(sp)
    496a:	e022                	sd	s0,0(sp)
    496c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    496e:	00000097          	auipc	ra,0x0
    4972:	f66080e7          	jalr	-154(ra) # 48d4 <memmove>
}
    4976:	60a2                	ld	ra,8(sp)
    4978:	6402                	ld	s0,0(sp)
    497a:	0141                	addi	sp,sp,16
    497c:	8082                	ret

000000000000497e <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
    497e:	4885                	li	a7,1
 ecall
    4980:	00000073          	ecall
 ret
    4984:	8082                	ret

0000000000004986 <exit>:
.global exit
exit:
 li a7, SYS_exit
    4986:	05d00893          	li	a7,93
 ecall
    498a:	00000073          	ecall
 ret
    498e:	8082                	ret

0000000000004990 <wait>:
.global wait
wait:
 li a7, SYS_wait
    4990:	488d                	li	a7,3
 ecall
    4992:	00000073          	ecall
 ret
    4996:	8082                	ret

0000000000004998 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
    4998:	4891                	li	a7,4
 ecall
    499a:	00000073          	ecall
 ret
    499e:	8082                	ret

00000000000049a0 <read>:
.global read
read:
 li a7, SYS_read
    49a0:	4895                	li	a7,5
 ecall
    49a2:	00000073          	ecall
 ret
    49a6:	8082                	ret

00000000000049a8 <write>:
.global write
write:
 li a7, SYS_write
    49a8:	04000893          	li	a7,64
 ecall
    49ac:	00000073          	ecall
 ret
    49b0:	8082                	ret

00000000000049b2 <close>:
.global close
close:
 li a7, SYS_close
    49b2:	48d5                	li	a7,21
 ecall
    49b4:	00000073          	ecall
 ret
    49b8:	8082                	ret

00000000000049ba <kill>:
.global kill
kill:
 li a7, SYS_kill
    49ba:	4899                	li	a7,6
 ecall
    49bc:	00000073          	ecall
 ret
    49c0:	8082                	ret

00000000000049c2 <exec>:
.global exec
exec:
 li a7, SYS_exec
    49c2:	489d                	li	a7,7
 ecall
    49c4:	00000073          	ecall
 ret
    49c8:	8082                	ret

00000000000049ca <open>:
.global open
open:
 li a7, SYS_open
    49ca:	48bd                	li	a7,15
 ecall
    49cc:	00000073          	ecall
 ret
    49d0:	8082                	ret

00000000000049d2 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
    49d2:	48a1                	li	a7,8
 ecall
    49d4:	00000073          	ecall
 ret
    49d8:	8082                	ret

00000000000049da <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
    49da:	48d1                	li	a7,20
 ecall
    49dc:	00000073          	ecall
 ret
    49e0:	8082                	ret

00000000000049e2 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
    49e2:	48a5                	li	a7,9
 ecall
    49e4:	00000073          	ecall
 ret
    49e8:	8082                	ret

00000000000049ea <dup>:
.global dup
dup:
 li a7, SYS_dup
    49ea:	48a9                	li	a7,10
 ecall
    49ec:	00000073          	ecall
 ret
    49f0:	8082                	ret

00000000000049f2 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
    49f2:	0ac00893          	li	a7,172
 ecall
    49f6:	00000073          	ecall
 ret
    49fa:	8082                	ret

00000000000049fc <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
    49fc:	48b1                	li	a7,12
 ecall
    49fe:	00000073          	ecall
 ret
    4a02:	8082                	ret

0000000000004a04 <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
    4a04:	48b5                	li	a7,13
 ecall
    4a06:	00000073          	ecall
 ret
    4a0a:	8082                	ret

0000000000004a0c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
    4a0c:	48b9                	li	a7,14
 ecall
    4a0e:	00000073          	ecall
 ret
    4a12:	8082                	ret

0000000000004a14 <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
    4a14:	48d9                	li	a7,22
 ecall
    4a16:	00000073          	ecall
 ret
    4a1a:	8082                	ret

0000000000004a1c <dev>:
.global dev
dev:
 li a7, SYS_dev
    4a1c:	48dd                	li	a7,23
 ecall
    4a1e:	00000073          	ecall
 ret
    4a22:	8082                	ret

0000000000004a24 <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
    4a24:	48e1                	li	a7,24
 ecall
    4a26:	00000073          	ecall
 ret
    4a2a:	8082                	ret

0000000000004a2c <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
    4a2c:	48c5                	li	a7,17
 ecall
    4a2e:	00000073          	ecall
 ret
    4a32:	8082                	ret

0000000000004a34 <remove>:
.global remove
remove:
 li a7, SYS_remove
    4a34:	02300893          	li	a7,35
 ecall
    4a38:	00000073          	ecall
 ret
    4a3c:	8082                	ret

0000000000004a3e <trace>:
.global trace
trace:
 li a7, SYS_trace
    4a3e:	48c9                	li	a7,18
 ecall
    4a40:	00000073          	ecall
 ret
    4a44:	8082                	ret

0000000000004a46 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
    4a46:	48cd                	li	a7,19
 ecall
    4a48:	00000073          	ecall
 ret
    4a4c:	8082                	ret

0000000000004a4e <rename>:
.global rename
rename:
 li a7, SYS_rename
    4a4e:	48e9                	li	a7,26
 ecall
    4a50:	00000073          	ecall
 ret
    4a54:	8082                	ret

0000000000004a56 <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
    4a56:	0d200893          	li	a7,210
 ecall
    4a5a:	00000073          	ecall
 ret
    4a5e:	8082                	ret

0000000000004a60 <times>:
.global times
times:
 li a7, SYS_times
    4a60:	09900893          	li	a7,153
 ecall
    4a64:	00000073          	ecall
 ret
    4a68:	8082                	ret

0000000000004a6a <uname>:
.global uname
uname:
 li a7, SYS_uname
    4a6a:	0a000893          	li	a7,160
 ecall
    4a6e:	00000073          	ecall
 ret
    4a72:	8082                	ret

0000000000004a74 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
    4a74:	1101                	addi	sp,sp,-32
    4a76:	ec06                	sd	ra,24(sp)
    4a78:	e822                	sd	s0,16(sp)
    4a7a:	1000                	addi	s0,sp,32
    4a7c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
    4a80:	4605                	li	a2,1
    4a82:	fef40593          	addi	a1,s0,-17
    4a86:	00000097          	auipc	ra,0x0
    4a8a:	f22080e7          	jalr	-222(ra) # 49a8 <write>
}
    4a8e:	60e2                	ld	ra,24(sp)
    4a90:	6442                	ld	s0,16(sp)
    4a92:	6105                	addi	sp,sp,32
    4a94:	8082                	ret

0000000000004a96 <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
    4a96:	7139                	addi	sp,sp,-64
    4a98:	fc06                	sd	ra,56(sp)
    4a9a:	f822                	sd	s0,48(sp)
    4a9c:	f426                	sd	s1,40(sp)
    4a9e:	ec4e                	sd	s3,24(sp)
    4aa0:	0080                	addi	s0,sp,64
    4aa2:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    4aa4:	c299                	beqz	a3,4aaa <printint+0x14>
    4aa6:	0805c963          	bltz	a1,4b38 <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
    4aaa:	2581                	sext.w	a1,a1
  neg = 0;
    4aac:	4881                	li	a7,0
  }

  i = 0;
    4aae:	fc040993          	addi	s3,s0,-64
  neg = 0;
    4ab2:	86ce                	mv	a3,s3
  i = 0;
    4ab4:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
    4ab6:	2601                	sext.w	a2,a2
    4ab8:	00002517          	auipc	a0,0x2
    4abc:	2c050513          	addi	a0,a0,704 # 6d78 <digits>
    4ac0:	883a                	mv	a6,a4
    4ac2:	2705                	addiw	a4,a4,1
    4ac4:	02c5f7bb          	remuw	a5,a1,a2
    4ac8:	1782                	slli	a5,a5,0x20
    4aca:	9381                	srli	a5,a5,0x20
    4acc:	97aa                	add	a5,a5,a0
    4ace:	0007c783          	lbu	a5,0(a5)
    4ad2:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
    4ad6:	0005879b          	sext.w	a5,a1
    4ada:	02c5d5bb          	divuw	a1,a1,a2
    4ade:	0685                	addi	a3,a3,1
    4ae0:	fec7f0e3          	bgeu	a5,a2,4ac0 <printint+0x2a>
  if(neg)
    4ae4:	00088c63          	beqz	a7,4afc <printint+0x66>
    buf[i++] = '-';
    4ae8:	fd070793          	addi	a5,a4,-48
    4aec:	00878733          	add	a4,a5,s0
    4af0:	02d00793          	li	a5,45
    4af4:	fef70823          	sb	a5,-16(a4)
    4af8:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
    4afc:	02e05863          	blez	a4,4b2c <printint+0x96>
    4b00:	f04a                	sd	s2,32(sp)
    4b02:	fc040913          	addi	s2,s0,-64
    4b06:	993a                	add	s2,s2,a4
    4b08:	19fd                	addi	s3,s3,-1
    4b0a:	99ba                	add	s3,s3,a4
    4b0c:	377d                	addiw	a4,a4,-1
    4b0e:	1702                	slli	a4,a4,0x20
    4b10:	9301                	srli	a4,a4,0x20
    4b12:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
    4b16:	fff94583          	lbu	a1,-1(s2)
    4b1a:	8526                	mv	a0,s1
    4b1c:	00000097          	auipc	ra,0x0
    4b20:	f58080e7          	jalr	-168(ra) # 4a74 <putc>
  while(--i >= 0)
    4b24:	197d                	addi	s2,s2,-1
    4b26:	ff3918e3          	bne	s2,s3,4b16 <printint+0x80>
    4b2a:	7902                	ld	s2,32(sp)
}
    4b2c:	70e2                	ld	ra,56(sp)
    4b2e:	7442                	ld	s0,48(sp)
    4b30:	74a2                	ld	s1,40(sp)
    4b32:	69e2                	ld	s3,24(sp)
    4b34:	6121                	addi	sp,sp,64
    4b36:	8082                	ret
    x = -xx;
    4b38:	40b005bb          	negw	a1,a1
    neg = 1;
    4b3c:	4885                	li	a7,1
    x = -xx;
    4b3e:	bf85                	j	4aae <printint+0x18>

0000000000004b40 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    4b40:	715d                	addi	sp,sp,-80
    4b42:	e486                	sd	ra,72(sp)
    4b44:	e0a2                	sd	s0,64(sp)
    4b46:	f84a                	sd	s2,48(sp)
    4b48:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
    4b4a:	0005c903          	lbu	s2,0(a1)
    4b4e:	1a090a63          	beqz	s2,4d02 <vprintf+0x1c2>
    4b52:	fc26                	sd	s1,56(sp)
    4b54:	f44e                	sd	s3,40(sp)
    4b56:	f052                	sd	s4,32(sp)
    4b58:	ec56                	sd	s5,24(sp)
    4b5a:	e85a                	sd	s6,16(sp)
    4b5c:	e45e                	sd	s7,8(sp)
    4b5e:	8aaa                	mv	s5,a0
    4b60:	8bb2                	mv	s7,a2
    4b62:	00158493          	addi	s1,a1,1
  state = 0;
    4b66:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
    4b68:	02500a13          	li	s4,37
    4b6c:	4b55                	li	s6,21
    4b6e:	a839                	j	4b8c <vprintf+0x4c>
        putc(fd, c);
    4b70:	85ca                	mv	a1,s2
    4b72:	8556                	mv	a0,s5
    4b74:	00000097          	auipc	ra,0x0
    4b78:	f00080e7          	jalr	-256(ra) # 4a74 <putc>
    4b7c:	a019                	j	4b82 <vprintf+0x42>
    } else if(state == '%'){
    4b7e:	01498d63          	beq	s3,s4,4b98 <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
    4b82:	0485                	addi	s1,s1,1
    4b84:	fff4c903          	lbu	s2,-1(s1)
    4b88:	16090763          	beqz	s2,4cf6 <vprintf+0x1b6>
    if(state == 0){
    4b8c:	fe0999e3          	bnez	s3,4b7e <vprintf+0x3e>
      if(c == '%'){
    4b90:	ff4910e3          	bne	s2,s4,4b70 <vprintf+0x30>
        state = '%';
    4b94:	89d2                	mv	s3,s4
    4b96:	b7f5                	j	4b82 <vprintf+0x42>
      if(c == 'd'){
    4b98:	13490463          	beq	s2,s4,4cc0 <vprintf+0x180>
    4b9c:	f9d9079b          	addiw	a5,s2,-99
    4ba0:	0ff7f793          	zext.b	a5,a5
    4ba4:	12fb6763          	bltu	s6,a5,4cd2 <vprintf+0x192>
    4ba8:	f9d9079b          	addiw	a5,s2,-99
    4bac:	0ff7f713          	zext.b	a4,a5
    4bb0:	12eb6163          	bltu	s6,a4,4cd2 <vprintf+0x192>
    4bb4:	00271793          	slli	a5,a4,0x2
    4bb8:	00002717          	auipc	a4,0x2
    4bbc:	16870713          	addi	a4,a4,360 # 6d20 <malloc+0x1f2e>
    4bc0:	97ba                	add	a5,a5,a4
    4bc2:	439c                	lw	a5,0(a5)
    4bc4:	97ba                	add	a5,a5,a4
    4bc6:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
    4bc8:	008b8913          	addi	s2,s7,8
    4bcc:	4685                	li	a3,1
    4bce:	4629                	li	a2,10
    4bd0:	000ba583          	lw	a1,0(s7)
    4bd4:	8556                	mv	a0,s5
    4bd6:	00000097          	auipc	ra,0x0
    4bda:	ec0080e7          	jalr	-320(ra) # 4a96 <printint>
    4bde:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
    4be0:	4981                	li	s3,0
    4be2:	b745                	j	4b82 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
    4be4:	008b8913          	addi	s2,s7,8
    4be8:	4681                	li	a3,0
    4bea:	4629                	li	a2,10
    4bec:	000ba583          	lw	a1,0(s7)
    4bf0:	8556                	mv	a0,s5
    4bf2:	00000097          	auipc	ra,0x0
    4bf6:	ea4080e7          	jalr	-348(ra) # 4a96 <printint>
    4bfa:	8bca                	mv	s7,s2
      state = 0;
    4bfc:	4981                	li	s3,0
    4bfe:	b751                	j	4b82 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
    4c00:	008b8913          	addi	s2,s7,8
    4c04:	4681                	li	a3,0
    4c06:	4641                	li	a2,16
    4c08:	000ba583          	lw	a1,0(s7)
    4c0c:	8556                	mv	a0,s5
    4c0e:	00000097          	auipc	ra,0x0
    4c12:	e88080e7          	jalr	-376(ra) # 4a96 <printint>
    4c16:	8bca                	mv	s7,s2
      state = 0;
    4c18:	4981                	li	s3,0
    4c1a:	b7a5                	j	4b82 <vprintf+0x42>
    4c1c:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
    4c1e:	008b8c13          	addi	s8,s7,8
    4c22:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    4c26:	03000593          	li	a1,48
    4c2a:	8556                	mv	a0,s5
    4c2c:	00000097          	auipc	ra,0x0
    4c30:	e48080e7          	jalr	-440(ra) # 4a74 <putc>
  putc(fd, 'x');
    4c34:	07800593          	li	a1,120
    4c38:	8556                	mv	a0,s5
    4c3a:	00000097          	auipc	ra,0x0
    4c3e:	e3a080e7          	jalr	-454(ra) # 4a74 <putc>
    4c42:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    4c44:	00002b97          	auipc	s7,0x2
    4c48:	134b8b93          	addi	s7,s7,308 # 6d78 <digits>
    4c4c:	03c9d793          	srli	a5,s3,0x3c
    4c50:	97de                	add	a5,a5,s7
    4c52:	0007c583          	lbu	a1,0(a5)
    4c56:	8556                	mv	a0,s5
    4c58:	00000097          	auipc	ra,0x0
    4c5c:	e1c080e7          	jalr	-484(ra) # 4a74 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    4c60:	0992                	slli	s3,s3,0x4
    4c62:	397d                	addiw	s2,s2,-1
    4c64:	fe0914e3          	bnez	s2,4c4c <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
    4c68:	8be2                	mv	s7,s8
      state = 0;
    4c6a:	4981                	li	s3,0
    4c6c:	6c02                	ld	s8,0(sp)
    4c6e:	bf11                	j	4b82 <vprintf+0x42>
        s = va_arg(ap, char*);
    4c70:	008b8993          	addi	s3,s7,8
    4c74:	000bb903          	ld	s2,0(s7)
        if(s == 0)
    4c78:	02090163          	beqz	s2,4c9a <vprintf+0x15a>
        while(*s != 0){
    4c7c:	00094583          	lbu	a1,0(s2)
    4c80:	c9a5                	beqz	a1,4cf0 <vprintf+0x1b0>
          putc(fd, *s);
    4c82:	8556                	mv	a0,s5
    4c84:	00000097          	auipc	ra,0x0
    4c88:	df0080e7          	jalr	-528(ra) # 4a74 <putc>
          s++;
    4c8c:	0905                	addi	s2,s2,1
        while(*s != 0){
    4c8e:	00094583          	lbu	a1,0(s2)
    4c92:	f9e5                	bnez	a1,4c82 <vprintf+0x142>
        s = va_arg(ap, char*);
    4c94:	8bce                	mv	s7,s3
      state = 0;
    4c96:	4981                	li	s3,0
    4c98:	b5ed                	j	4b82 <vprintf+0x42>
          s = "(null)";
    4c9a:	00002917          	auipc	s2,0x2
    4c9e:	07e90913          	addi	s2,s2,126 # 6d18 <malloc+0x1f26>
        while(*s != 0){
    4ca2:	02800593          	li	a1,40
    4ca6:	bff1                	j	4c82 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
    4ca8:	008b8913          	addi	s2,s7,8
    4cac:	000bc583          	lbu	a1,0(s7)
    4cb0:	8556                	mv	a0,s5
    4cb2:	00000097          	auipc	ra,0x0
    4cb6:	dc2080e7          	jalr	-574(ra) # 4a74 <putc>
    4cba:	8bca                	mv	s7,s2
      state = 0;
    4cbc:	4981                	li	s3,0
    4cbe:	b5d1                	j	4b82 <vprintf+0x42>
        putc(fd, c);
    4cc0:	02500593          	li	a1,37
    4cc4:	8556                	mv	a0,s5
    4cc6:	00000097          	auipc	ra,0x0
    4cca:	dae080e7          	jalr	-594(ra) # 4a74 <putc>
      state = 0;
    4cce:	4981                	li	s3,0
    4cd0:	bd4d                	j	4b82 <vprintf+0x42>
        putc(fd, '%');
    4cd2:	02500593          	li	a1,37
    4cd6:	8556                	mv	a0,s5
    4cd8:	00000097          	auipc	ra,0x0
    4cdc:	d9c080e7          	jalr	-612(ra) # 4a74 <putc>
        putc(fd, c);
    4ce0:	85ca                	mv	a1,s2
    4ce2:	8556                	mv	a0,s5
    4ce4:	00000097          	auipc	ra,0x0
    4ce8:	d90080e7          	jalr	-624(ra) # 4a74 <putc>
      state = 0;
    4cec:	4981                	li	s3,0
    4cee:	bd51                	j	4b82 <vprintf+0x42>
        s = va_arg(ap, char*);
    4cf0:	8bce                	mv	s7,s3
      state = 0;
    4cf2:	4981                	li	s3,0
    4cf4:	b579                	j	4b82 <vprintf+0x42>
    4cf6:	74e2                	ld	s1,56(sp)
    4cf8:	79a2                	ld	s3,40(sp)
    4cfa:	7a02                	ld	s4,32(sp)
    4cfc:	6ae2                	ld	s5,24(sp)
    4cfe:	6b42                	ld	s6,16(sp)
    4d00:	6ba2                	ld	s7,8(sp)
    }
  }
}
    4d02:	60a6                	ld	ra,72(sp)
    4d04:	6406                	ld	s0,64(sp)
    4d06:	7942                	ld	s2,48(sp)
    4d08:	6161                	addi	sp,sp,80
    4d0a:	8082                	ret

0000000000004d0c <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    4d0c:	715d                	addi	sp,sp,-80
    4d0e:	ec06                	sd	ra,24(sp)
    4d10:	e822                	sd	s0,16(sp)
    4d12:	1000                	addi	s0,sp,32
    4d14:	e010                	sd	a2,0(s0)
    4d16:	e414                	sd	a3,8(s0)
    4d18:	e818                	sd	a4,16(s0)
    4d1a:	ec1c                	sd	a5,24(s0)
    4d1c:	03043023          	sd	a6,32(s0)
    4d20:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    4d24:	8622                	mv	a2,s0
    4d26:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    4d2a:	00000097          	auipc	ra,0x0
    4d2e:	e16080e7          	jalr	-490(ra) # 4b40 <vprintf>
}
    4d32:	60e2                	ld	ra,24(sp)
    4d34:	6442                	ld	s0,16(sp)
    4d36:	6161                	addi	sp,sp,80
    4d38:	8082                	ret

0000000000004d3a <printf>:

void
printf(const char *fmt, ...)
{
    4d3a:	711d                	addi	sp,sp,-96
    4d3c:	ec06                	sd	ra,24(sp)
    4d3e:	e822                	sd	s0,16(sp)
    4d40:	1000                	addi	s0,sp,32
    4d42:	e40c                	sd	a1,8(s0)
    4d44:	e810                	sd	a2,16(s0)
    4d46:	ec14                	sd	a3,24(s0)
    4d48:	f018                	sd	a4,32(s0)
    4d4a:	f41c                	sd	a5,40(s0)
    4d4c:	03043823          	sd	a6,48(s0)
    4d50:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    4d54:	00840613          	addi	a2,s0,8
    4d58:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    4d5c:	85aa                	mv	a1,a0
    4d5e:	4505                	li	a0,1
    4d60:	00000097          	auipc	ra,0x0
    4d64:	de0080e7          	jalr	-544(ra) # 4b40 <vprintf>
}
    4d68:	60e2                	ld	ra,24(sp)
    4d6a:	6442                	ld	s0,16(sp)
    4d6c:	6125                	addi	sp,sp,96
    4d6e:	8082                	ret

0000000000004d70 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    4d70:	1141                	addi	sp,sp,-16
    4d72:	e422                	sd	s0,8(sp)
    4d74:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
    4d76:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    4d7a:	00008797          	auipc	a5,0x8
    4d7e:	4267b783          	ld	a5,1062(a5) # d1a0 <freep>
    4d82:	a02d                	j	4dac <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
    4d84:	4618                	lw	a4,8(a2)
    4d86:	9f2d                	addw	a4,a4,a1
    4d88:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    4d8c:	6398                	ld	a4,0(a5)
    4d8e:	6310                	ld	a2,0(a4)
    4d90:	a83d                	j	4dce <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
    4d92:	ff852703          	lw	a4,-8(a0)
    4d96:	9f31                	addw	a4,a4,a2
    4d98:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    4d9a:	ff053683          	ld	a3,-16(a0)
    4d9e:	a091                	j	4de2 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    4da0:	6398                	ld	a4,0(a5)
    4da2:	00e7e463          	bltu	a5,a4,4daa <free+0x3a>
    4da6:	00e6ea63          	bltu	a3,a4,4dba <free+0x4a>
{
    4daa:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    4dac:	fed7fae3          	bgeu	a5,a3,4da0 <free+0x30>
    4db0:	6398                	ld	a4,0(a5)
    4db2:	00e6e463          	bltu	a3,a4,4dba <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    4db6:	fee7eae3          	bltu	a5,a4,4daa <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
    4dba:	ff852583          	lw	a1,-8(a0)
    4dbe:	6390                	ld	a2,0(a5)
    4dc0:	02059813          	slli	a6,a1,0x20
    4dc4:	01c85713          	srli	a4,a6,0x1c
    4dc8:	9736                	add	a4,a4,a3
    4dca:	fae60de3          	beq	a2,a4,4d84 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    4dce:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
    4dd2:	4790                	lw	a2,8(a5)
    4dd4:	02061593          	slli	a1,a2,0x20
    4dd8:	01c5d713          	srli	a4,a1,0x1c
    4ddc:	973e                	add	a4,a4,a5
    4dde:	fae68ae3          	beq	a3,a4,4d92 <free+0x22>
    p->s.ptr = bp->s.ptr;
    4de2:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    4de4:	00008717          	auipc	a4,0x8
    4de8:	3af73e23          	sd	a5,956(a4) # d1a0 <freep>
}
    4dec:	6422                	ld	s0,8(sp)
    4dee:	0141                	addi	sp,sp,16
    4df0:	8082                	ret

0000000000004df2 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    4df2:	7139                	addi	sp,sp,-64
    4df4:	fc06                	sd	ra,56(sp)
    4df6:	f822                	sd	s0,48(sp)
    4df8:	f426                	sd	s1,40(sp)
    4dfa:	ec4e                	sd	s3,24(sp)
    4dfc:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    4dfe:	02051493          	slli	s1,a0,0x20
    4e02:	9081                	srli	s1,s1,0x20
    4e04:	04bd                	addi	s1,s1,15
    4e06:	8091                	srli	s1,s1,0x4
    4e08:	0014899b          	addiw	s3,s1,1
    4e0c:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
    4e0e:	00008517          	auipc	a0,0x8
    4e12:	39253503          	ld	a0,914(a0) # d1a0 <freep>
    4e16:	c915                	beqz	a0,4e4a <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    4e18:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    4e1a:	4798                	lw	a4,8(a5)
    4e1c:	08977f63          	bgeu	a4,s1,4eba <malloc+0xc8>
    4e20:	f04a                	sd	s2,32(sp)
    4e22:	e852                	sd	s4,16(sp)
    4e24:	e456                	sd	s5,8(sp)
    4e26:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
    4e28:	8a4e                	mv	s4,s3
    4e2a:	0009871b          	sext.w	a4,s3
    4e2e:	6685                	lui	a3,0x1
    4e30:	00d77363          	bgeu	a4,a3,4e36 <malloc+0x44>
    4e34:	6a05                	lui	s4,0x1
    4e36:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    4e3a:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    4e3e:	00008917          	auipc	s2,0x8
    4e42:	36290913          	addi	s2,s2,866 # d1a0 <freep>
  if(p == (char*)-1)
    4e46:	5afd                	li	s5,-1
    4e48:	a099                	j	4e8e <malloc+0x9c>
    4e4a:	f04a                	sd	s2,32(sp)
    4e4c:	e852                	sd	s4,16(sp)
    4e4e:	e456                	sd	s5,8(sp)
    4e50:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    4e52:	00008717          	auipc	a4,0x8
    4e56:	34e70713          	addi	a4,a4,846 # d1a0 <freep>
    4e5a:	00008797          	auipc	a5,0x8
    4e5e:	34e78793          	addi	a5,a5,846 # d1a8 <base>
    4e62:	e31c                	sd	a5,0(a4)
    4e64:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
    4e66:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
    4e6a:	bf7d                	j	4e28 <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
    4e6c:	6398                	ld	a4,0(a5)
    4e6e:	e118                	sd	a4,0(a0)
    4e70:	a08d                	j	4ed2 <malloc+0xe0>
  hp->s.size = nu;
    4e72:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    4e76:	0541                	addi	a0,a0,16
    4e78:	00000097          	auipc	ra,0x0
    4e7c:	ef8080e7          	jalr	-264(ra) # 4d70 <free>
  return freep;
    4e80:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
    4e84:	c13d                	beqz	a0,4eea <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    4e86:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    4e88:	4798                	lw	a4,8(a5)
    4e8a:	02977463          	bgeu	a4,s1,4eb2 <malloc+0xc0>
    if(p == freep)
    4e8e:	00093703          	ld	a4,0(s2)
    4e92:	853e                	mv	a0,a5
    4e94:	fef719e3          	bne	a4,a5,4e86 <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
    4e98:	8552                	mv	a0,s4
    4e9a:	00000097          	auipc	ra,0x0
    4e9e:	b62080e7          	jalr	-1182(ra) # 49fc <sbrk>
  if(p == (char*)-1)
    4ea2:	fd5518e3          	bne	a0,s5,4e72 <malloc+0x80>
        return 0;
    4ea6:	4501                	li	a0,0
    4ea8:	7902                	ld	s2,32(sp)
    4eaa:	6a42                	ld	s4,16(sp)
    4eac:	6aa2                	ld	s5,8(sp)
    4eae:	6b02                	ld	s6,0(sp)
    4eb0:	a03d                	j	4ede <malloc+0xec>
    4eb2:	7902                	ld	s2,32(sp)
    4eb4:	6a42                	ld	s4,16(sp)
    4eb6:	6aa2                	ld	s5,8(sp)
    4eb8:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
    4eba:	fae489e3          	beq	s1,a4,4e6c <malloc+0x7a>
        p->s.size -= nunits;
    4ebe:	4137073b          	subw	a4,a4,s3
    4ec2:	c798                	sw	a4,8(a5)
        p += p->s.size;
    4ec4:	02071693          	slli	a3,a4,0x20
    4ec8:	01c6d713          	srli	a4,a3,0x1c
    4ecc:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    4ece:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    4ed2:	00008717          	auipc	a4,0x8
    4ed6:	2ca73723          	sd	a0,718(a4) # d1a0 <freep>
      return (void*)(p + 1);
    4eda:	01078513          	addi	a0,a5,16
  }
}
    4ede:	70e2                	ld	ra,56(sp)
    4ee0:	7442                	ld	s0,48(sp)
    4ee2:	74a2                	ld	s1,40(sp)
    4ee4:	69e2                	ld	s3,24(sp)
    4ee6:	6121                	addi	sp,sp,64
    4ee8:	8082                	ret
    4eea:	7902                	ld	s2,32(sp)
    4eec:	6a42                	ld	s4,16(sp)
    4eee:	6aa2                	ld	s5,8(sp)
    4ef0:	6b02                	ld	s6,0(sp)
    4ef2:	b7f5                	j	4ede <malloc+0xec>
