
xv6-user/_sh:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <checkenvname>:

char mycwd[128];

int
checkenvname(char* s)
{
       0:	1141                	addi	sp,sp,-16
       2:	e422                	sd	s0,8(sp)
       4:	0800                	addi	s0,sp,16
  if((*s >= 'A' && *s <= 'Z') ||
       6:	00054703          	lbu	a4,0(a0)
       a:	fbf7071b          	addiw	a4,a4,-65
       e:	0ff77713          	zext.b	a4,a4
      12:	03900793          	li	a5,57
      16:	04e7ed63          	bltu	a5,a4,70 <checkenvname+0x70>
      1a:	fd100793          	li	a5,-47
      1e:	1782                	slli	a5,a5,0x20
      20:	17fd                	addi	a5,a5,-1
      22:	8399                	srli	a5,a5,0x6
      24:	00e7d7b3          	srl	a5,a5,a4
      28:	8b85                	andi	a5,a5,1
      2a:	c7a9                	beqz	a5,74 <checkenvname+0x74>
     (*s >= 'a' && *s <= 'z') ||
      *s == '_')
    ;
  else
    return 0;
  char *tmp = s + 1;
      2c:	00150713          	addi	a4,a0,1
  while((*tmp >= 'A' && *tmp <= 'Z') ||
      30:	03900693          	li	a3,57
      34:	fd100613          	li	a2,-47
      38:	1602                	slli	a2,a2,0x20
      3a:	167d                	addi	a2,a2,-1
      3c:	8219                	srli	a2,a2,0x6
      3e:	02f00593          	li	a1,47
      42:	a021                	j	4a <checkenvname+0x4a>
      44:	02f5f163          	bgeu	a1,a5,66 <checkenvname+0x66>
        (*tmp >= 'a' && *tmp <= 'z') ||
        (*tmp >= '0' && *tmp <= '9') ||
         *tmp == '_')
    tmp++;
      48:	0705                	addi	a4,a4,1
  while((*tmp >= 'A' && *tmp <= 'Z') ||
      4a:	00074783          	lbu	a5,0(a4)
      4e:	fef6fbe3          	bgeu	a3,a5,44 <checkenvname+0x44>
      52:	fbf7879b          	addiw	a5,a5,-65
      56:	0ff7f793          	zext.b	a5,a5
      5a:	00f6e663          	bltu	a3,a5,66 <checkenvname+0x66>
      5e:	00f657b3          	srl	a5,a2,a5
      62:	8b85                	andi	a5,a5,1
      64:	f3f5                	bnez	a5,48 <checkenvname+0x48>
  return (int)(tmp - s);
      66:	40a7053b          	subw	a0,a4,a0
}
      6a:	6422                	ld	s0,8(sp)
      6c:	0141                	addi	sp,sp,16
      6e:	8082                	ret
  if((*s >= 'A' && *s <= 'Z') ||
      70:	4501                	li	a0,0
      72:	bfe5                	j	6a <checkenvname+0x6a>
      74:	4501                	li	a0,0
      76:	bfd5                	j	6a <checkenvname+0x6a>

0000000000000078 <export>:

int
export(char *argv[])
{
      78:	7131                	addi	sp,sp,-192
      7a:	fd06                	sd	ra,184(sp)
      7c:	f922                	sd	s0,176(sp)
      7e:	f526                	sd	s1,168(sp)
      80:	ed4e                	sd	s3,152(sp)
      82:	0180                	addi	s0,sp,192
      84:	84aa                	mv	s1,a0
  if(!strcmp(argv[1], "-p"))
      86:	00002597          	auipc	a1,0x2
      8a:	83258593          	addi	a1,a1,-1998 # 18b8 <malloc+0x102>
      8e:	6508                	ld	a0,8(a0)
      90:	00001097          	auipc	ra,0x1
      94:	052080e7          	jalr	82(ra) # 10e2 <strcmp>
      98:	ed3d                	bnez	a0,116 <export+0x9e>
      9a:	e15a                	sd	s6,128(sp)
      9c:	89aa                	mv	s3,a0
  { // print all the env vars
    if(!nenv)
      9e:	00002b17          	auipc	s6,0x2
      a2:	36ab2b03          	lw	s6,874(s6) # 2408 <nenv>
      a6:	040b0d63          	beqz	s6,100 <export+0x88>
      aa:	f14a                	sd	s2,160(sp)
      ac:	e952                	sd	s4,144(sp)
      ae:	e556                	sd	s5,136(sp)
    {
      printf("NO env var exported\n");
      return 0;
    }
    for(int i=0; i<nenv; i++)
      b0:	00002497          	auipc	s1,0x2
      b4:	44848493          	addi	s1,s1,1096 # 24f8 <envs>
      b8:	892a                	mv	s2,a0
      printf("export %s=%s\n", envs[i].name, envs[i].value);
      ba:	00002a97          	auipc	s5,0x2
      be:	81ea8a93          	addi	s5,s5,-2018 # 18d8 <malloc+0x122>
    for(int i=0; i<nenv; i++)
      c2:	00002a17          	auipc	s4,0x2
      c6:	346a0a13          	addi	s4,s4,838 # 2408 <nenv>
      ca:	03605663          	blez	s6,f6 <export+0x7e>
      printf("export %s=%s\n", envs[i].name, envs[i].value);
      ce:	02048613          	addi	a2,s1,32
      d2:	85a6                	mv	a1,s1
      d4:	8556                	mv	a0,s5
      d6:	00001097          	auipc	ra,0x1
      da:	628080e7          	jalr	1576(ra) # 16fe <printf>
    for(int i=0; i<nenv; i++)
      de:	2905                	addiw	s2,s2,1
      e0:	08048493          	addi	s1,s1,128
      e4:	000a2783          	lw	a5,0(s4)
      e8:	fef943e3          	blt	s2,a5,ce <export+0x56>
      ec:	790a                	ld	s2,160(sp)
      ee:	6a4a                	ld	s4,144(sp)
      f0:	6aaa                	ld	s5,136(sp)
      f2:	6b0a                	ld	s6,128(sp)
      f4:	a0dd                	j	1da <export+0x162>
      f6:	790a                	ld	s2,160(sp)
      f8:	6a4a                	ld	s4,144(sp)
      fa:	6aaa                	ld	s5,136(sp)
      fc:	6b0a                	ld	s6,128(sp)
      fe:	a8f1                	j	1da <export+0x162>
      printf("NO env var exported\n");
     100:	00001517          	auipc	a0,0x1
     104:	7c050513          	addi	a0,a0,1984 # 18c0 <malloc+0x10a>
     108:	00001097          	auipc	ra,0x1
     10c:	5f6080e7          	jalr	1526(ra) # 16fe <printf>
      return 0;
     110:	89da                	mv	s3,s6
     112:	6b0a                	ld	s6,128(sp)
     114:	a0d9                	j	1da <export+0x162>
    return 0;
  }
  else if(nenv == NENVS)
     116:	00002997          	auipc	s3,0x2
     11a:	2f29a983          	lw	s3,754(s3) # 2408 <nenv>
     11e:	47c1                	li	a5,16
     120:	0cf98463          	beq	s3,a5,1e8 <export+0x170>
     124:	f14a                	sd	s2,160(sp)
    return -1;
  }
  char name[32], value[96];
  char *s = argv[1], *t = name;

  for(s=argv[1], t=name; (*t=*s++)!='='; t++)
     126:	0084b903          	ld	s2,8(s1)
     12a:	00190493          	addi	s1,s2,1
     12e:	00094783          	lbu	a5,0(s2)
     132:	faf40023          	sb	a5,-96(s0)
     136:	03d00713          	li	a4,61
     13a:	0ce78263          	beq	a5,a4,1fe <export+0x186>
     13e:	fa040793          	addi	a5,s0,-96
     142:	03d00693          	li	a3,61
     146:	0785                	addi	a5,a5,1
     148:	0485                	addi	s1,s1,1
     14a:	fff4c703          	lbu	a4,-1(s1)
     14e:	00e78023          	sb	a4,0(a5)
     152:	fed71ae3          	bne	a4,a3,146 <export+0xce>
    ;
  *t = 0;
     156:	00078023          	sb	zero,0(a5)

  if(checkenvname(name) != ((s - argv[1]) - 1))
     15a:	fa040513          	addi	a0,s0,-96
     15e:	00000097          	auipc	ra,0x0
     162:	ea2080e7          	jalr	-350(ra) # 0 <checkenvname>
     166:	41248933          	sub	s2,s1,s2
     16a:	197d                	addi	s2,s2,-1
     16c:	09251c63          	bne	a0,s2,204 <export+0x18c>
  {
    fprintf(2, "Invalid NAME!\n");
    return -1;
  }
  for(t=value; (*t=*s); s++, t++)
     170:	0004c703          	lbu	a4,0(s1)
     174:	f4e40023          	sb	a4,-192(s0)
     178:	f4040793          	addi	a5,s0,-192
     17c:	cb01                	beqz	a4,18c <export+0x114>
     17e:	0485                	addi	s1,s1,1
     180:	0785                	addi	a5,a5,1
     182:	0004c703          	lbu	a4,0(s1)
     186:	00e78023          	sb	a4,0(a5)
     18a:	fb75                	bnez	a4,17e <export+0x106>
    ;
  if(*--t == '/')
     18c:	fff7c683          	lbu	a3,-1(a5)
     190:	02f00713          	li	a4,47
     194:	08e68463          	beq	a3,a4,21c <export+0x1a4>
    *t = 0;
  
  strcpy(envs[nenv].name, name);
     198:	00799513          	slli	a0,s3,0x7
     19c:	00002917          	auipc	s2,0x2
     1a0:	35c90913          	addi	s2,s2,860 # 24f8 <envs>
     1a4:	fa040593          	addi	a1,s0,-96
     1a8:	954a                	add	a0,a0,s2
     1aa:	00001097          	auipc	ra,0x1
     1ae:	eee080e7          	jalr	-274(ra) # 1098 <strcpy>
  strcpy(envs[nenv].value, value);
     1b2:	00002497          	auipc	s1,0x2
     1b6:	25648493          	addi	s1,s1,598 # 2408 <nenv>
     1ba:	4088                	lw	a0,0(s1)
     1bc:	051e                	slli	a0,a0,0x7
     1be:	02050513          	addi	a0,a0,32
     1c2:	f4040593          	addi	a1,s0,-192
     1c6:	954a                	add	a0,a0,s2
     1c8:	00001097          	auipc	ra,0x1
     1cc:	ed0080e7          	jalr	-304(ra) # 1098 <strcpy>
  nenv++;
     1d0:	409c                	lw	a5,0(s1)
     1d2:	2785                	addiw	a5,a5,1
     1d4:	c09c                	sw	a5,0(s1)
  return 0;
     1d6:	4981                	li	s3,0
     1d8:	790a                	ld	s2,160(sp)
}
     1da:	854e                	mv	a0,s3
     1dc:	70ea                	ld	ra,184(sp)
     1de:	744a                	ld	s0,176(sp)
     1e0:	74aa                	ld	s1,168(sp)
     1e2:	69ea                	ld	s3,152(sp)
     1e4:	6129                	addi	sp,sp,192
     1e6:	8082                	ret
    fprintf(2, "too many env vars\n");
     1e8:	00001597          	auipc	a1,0x1
     1ec:	70058593          	addi	a1,a1,1792 # 18e8 <malloc+0x132>
     1f0:	4509                	li	a0,2
     1f2:	00001097          	auipc	ra,0x1
     1f6:	4de080e7          	jalr	1246(ra) # 16d0 <fprintf>
    return -1;
     1fa:	59fd                	li	s3,-1
     1fc:	bff9                	j	1da <export+0x162>
  for(s=argv[1], t=name; (*t=*s++)!='='; t++)
     1fe:	fa040793          	addi	a5,s0,-96
     202:	bf91                	j	156 <export+0xde>
    fprintf(2, "Invalid NAME!\n");
     204:	00001597          	auipc	a1,0x1
     208:	6fc58593          	addi	a1,a1,1788 # 1900 <malloc+0x14a>
     20c:	4509                	li	a0,2
     20e:	00001097          	auipc	ra,0x1
     212:	4c2080e7          	jalr	1218(ra) # 16d0 <fprintf>
    return -1;
     216:	59fd                	li	s3,-1
     218:	790a                	ld	s2,160(sp)
     21a:	b7c1                	j	1da <export+0x162>
    *t = 0;
     21c:	fe078fa3          	sb	zero,-1(a5)
     220:	bfa5                	j	198 <export+0x120>

0000000000000222 <replace>:

int
replace(char *buf)
{
     222:	7151                	addi	sp,sp,-240
     224:	f586                	sd	ra,232(sp)
     226:	f1a2                	sd	s0,224(sp)
     228:	eda6                	sd	s1,216(sp)
     22a:	fd56                	sd	s5,184(sp)
     22c:	1980                	addi	s0,sp,240
     22e:	84aa                	mv	s1,a0
  char raw[100], name[32], *s, *t, *tmp;
  int n = 0;
  strcpy(raw, buf);
     230:	85aa                	mv	a1,a0
     232:	f3840513          	addi	a0,s0,-200
     236:	00001097          	auipc	ra,0x1
     23a:	e62080e7          	jalr	-414(ra) # 1098 <strcpy>
  for(s=raw, t=buf; (*t=*s); t++)
     23e:	f3844783          	lbu	a5,-200(s0)
     242:	00f48023          	sb	a5,0(s1)
     246:	12078b63          	beqz	a5,37c <replace+0x15a>
     24a:	e9ca                	sd	s2,208(sp)
     24c:	e5ce                	sd	s3,200(sp)
     24e:	e1d2                	sd	s4,192(sp)
     250:	f95a                	sd	s6,176(sp)
  int n = 0;
     252:	4a81                	li	s5,0
  for(s=raw, t=buf; (*t=*s); t++)
     254:	f3840713          	addi	a4,s0,-200
  {
    if(*s++ == '$'){
     258:	02400993          	li	s3,36
     25c:	03900b13          	li	s6,57
     260:	fd100a13          	li	s4,-47
     264:	1a02                	slli	s4,s4,0x20
     266:	1a7d                	addi	s4,s4,-1
     268:	006a5a13          	srli	s4,s4,0x6
     26c:	a03d                	j	29a <replace+0x78>
      tmp = name;
      if((*s >= 'A' && *s <= 'Z') || (*s >= 'a' && *s <= 'z') || *s == '_')
     26e:	00174683          	lbu	a3,1(a4)
     272:	fbf6879b          	addiw	a5,a3,-65
     276:	0ff7f793          	zext.b	a5,a5
     27a:	00fb6663          	bltu	s6,a5,286 <replace+0x64>
     27e:	00fa57b3          	srl	a5,s4,a5
     282:	8b85                	andi	a5,a5,1
     284:	e395                	bnez	a5,2a8 <replace+0x86>
          if(!strcmp(name, envs[i].name))
            for(tmp=envs[i].value; (*t=*tmp); t++, tmp++)
              ;
        t--;
      }
      n++;
     286:	2a85                	addiw	s5,s5,1
     288:	86a6                	mv	a3,s1
     28a:	874a                	mv	a4,s2
  for(s=raw, t=buf; (*t=*s); t++)
     28c:	00168493          	addi	s1,a3,1
     290:	00074783          	lbu	a5,0(a4)
     294:	00f680a3          	sb	a5,1(a3)
     298:	c7f9                	beqz	a5,366 <replace+0x144>
    if(*s++ == '$'){
     29a:	00170913          	addi	s2,a4,1
     29e:	fd3788e3          	beq	a5,s3,26e <replace+0x4c>
     2a2:	86a6                	mv	a3,s1
     2a4:	874a                	mv	a4,s2
     2a6:	b7dd                	j	28c <replace+0x6a>
        *tmp++ = *s++;
     2a8:	00270913          	addi	s2,a4,2
     2ac:	f0d40c23          	sb	a3,-232(s0)
     2b0:	f1940693          	addi	a3,s0,-231
     2b4:	03900613          	li	a2,57
     2b8:	fd100593          	li	a1,-47
     2bc:	1582                	slli	a1,a1,0x20
     2be:	15fd                	addi	a1,a1,-1
     2c0:	8199                	srli	a1,a1,0x6
     2c2:	02f00513          	li	a0,47
        while((*s >= 'A' && *s <= 'Z') || (*s >= 'a' && *s <= 'z') || (*s >= '0' && *s <= '9') || *s == '_')
     2c6:	a039                	j	2d4 <replace+0xb2>
     2c8:	02e57463          	bgeu	a0,a4,2f0 <replace+0xce>
          *tmp++ = *s++;
     2cc:	0905                	addi	s2,s2,1
     2ce:	0685                	addi	a3,a3,1
     2d0:	fee68fa3          	sb	a4,-1(a3)
        while((*s >= 'A' && *s <= 'Z') || (*s >= 'a' && *s <= 'z') || (*s >= '0' && *s <= '9') || *s == '_')
     2d4:	00094703          	lbu	a4,0(s2)
     2d8:	fee678e3          	bgeu	a2,a4,2c8 <replace+0xa6>
     2dc:	fbf7079b          	addiw	a5,a4,-65
     2e0:	0ff7f793          	zext.b	a5,a5
     2e4:	00f66663          	bltu	a2,a5,2f0 <replace+0xce>
     2e8:	00f5d7b3          	srl	a5,a1,a5
     2ec:	8b85                	andi	a5,a5,1
     2ee:	fff9                	bnez	a5,2cc <replace+0xaa>
        *tmp = 0;
     2f0:	00068023          	sb	zero,0(a3)
        for(int i=0; i<nenv; i++)
     2f4:	00002797          	auipc	a5,0x2
     2f8:	1147a783          	lw	a5,276(a5) # 2408 <nenv>
     2fc:	06f05363          	blez	a5,362 <replace+0x140>
     300:	f55e                	sd	s7,168(sp)
     302:	f162                	sd	s8,160(sp)
     304:	ed66                	sd	s9,152(sp)
     306:	e96a                	sd	s10,144(sp)
     308:	00002b97          	auipc	s7,0x2
     30c:	210b8b93          	addi	s7,s7,528 # 2518 <envs+0x20>
     310:	4c01                	li	s8,0
          if(!strcmp(name, envs[i].name))
     312:	f1840d13          	addi	s10,s0,-232
        for(int i=0; i<nenv; i++)
     316:	00002c97          	auipc	s9,0x2
     31a:	0f2c8c93          	addi	s9,s9,242 # 2408 <nenv>
     31e:	a801                	j	32e <replace+0x10c>
     320:	2c05                	addiw	s8,s8,1
     322:	080b8b93          	addi	s7,s7,128
     326:	000ca783          	lw	a5,0(s9)
     32a:	02fc5863          	bge	s8,a5,35a <replace+0x138>
          if(!strcmp(name, envs[i].name))
     32e:	fe0b8593          	addi	a1,s7,-32
     332:	856a                	mv	a0,s10
     334:	00001097          	auipc	ra,0x1
     338:	dae080e7          	jalr	-594(ra) # 10e2 <strcmp>
     33c:	f175                	bnez	a0,320 <replace+0xfe>
            for(tmp=envs[i].value; (*t=*tmp); t++, tmp++)
     33e:	87de                	mv	a5,s7
     340:	000bc703          	lbu	a4,0(s7)
     344:	00e48023          	sb	a4,0(s1)
     348:	df61                	beqz	a4,320 <replace+0xfe>
     34a:	0485                	addi	s1,s1,1
     34c:	0785                	addi	a5,a5,1
     34e:	0007c703          	lbu	a4,0(a5)
     352:	00e48023          	sb	a4,0(s1)
     356:	fb75                	bnez	a4,34a <replace+0x128>
     358:	b7e1                	j	320 <replace+0xfe>
     35a:	7baa                	ld	s7,168(sp)
     35c:	7c0a                	ld	s8,160(sp)
     35e:	6cea                	ld	s9,152(sp)
     360:	6d4a                	ld	s10,144(sp)
        t--;
     362:	14fd                	addi	s1,s1,-1
     364:	b70d                	j	286 <replace+0x64>
     366:	694e                	ld	s2,208(sp)
     368:	69ae                	ld	s3,200(sp)
     36a:	6a0e                	ld	s4,192(sp)
     36c:	7b4a                	ld	s6,176(sp)
    }
  }
  return n;
}
     36e:	8556                	mv	a0,s5
     370:	70ae                	ld	ra,232(sp)
     372:	740e                	ld	s0,224(sp)
     374:	64ee                	ld	s1,216(sp)
     376:	7aea                	ld	s5,184(sp)
     378:	616d                	addi	sp,sp,240
     37a:	8082                	ret
  int n = 0;
     37c:	4a81                	li	s5,0
     37e:	bfc5                	j	36e <replace+0x14c>

0000000000000380 <getcmd>:
  exit(0);
}

int
getcmd(char *buf, int nbuf)
{
     380:	1101                	addi	sp,sp,-32
     382:	ec06                	sd	ra,24(sp)
     384:	e822                	sd	s0,16(sp)
     386:	e426                	sd	s1,8(sp)
     388:	e04a                	sd	s2,0(sp)
     38a:	1000                	addi	s0,sp,32
     38c:	84aa                	mv	s1,a0
     38e:	892e                	mv	s2,a1
  fprintf(2, "-> %s $ ", mycwd);
     390:	00002617          	auipc	a2,0x2
     394:	08060613          	addi	a2,a2,128 # 2410 <mycwd>
     398:	00001597          	auipc	a1,0x1
     39c:	57858593          	addi	a1,a1,1400 # 1910 <malloc+0x15a>
     3a0:	4509                	li	a0,2
     3a2:	00001097          	auipc	ra,0x1
     3a6:	32e080e7          	jalr	814(ra) # 16d0 <fprintf>
  memset(buf, 0, nbuf);
     3aa:	864a                	mv	a2,s2
     3ac:	4581                	li	a1,0
     3ae:	8526                	mv	a0,s1
     3b0:	00001097          	auipc	ra,0x1
     3b4:	d88080e7          	jalr	-632(ra) # 1138 <memset>
  gets(buf, nbuf);
     3b8:	85ca                	mv	a1,s2
     3ba:	8526                	mv	a0,s1
     3bc:	00001097          	auipc	ra,0x1
     3c0:	dc2080e7          	jalr	-574(ra) # 117e <gets>
  if(buf[0] == 0) // EOF
     3c4:	0004c503          	lbu	a0,0(s1)
     3c8:	00153513          	seqz	a0,a0
    return -1;
  return 0;
}
     3cc:	40a00533          	neg	a0,a0
     3d0:	60e2                	ld	ra,24(sp)
     3d2:	6442                	ld	s0,16(sp)
     3d4:	64a2                	ld	s1,8(sp)
     3d6:	6902                	ld	s2,0(sp)
     3d8:	6105                	addi	sp,sp,32
     3da:	8082                	ret

00000000000003dc <panic>:
  exit(0);
}

void
panic(char *s)
{
     3dc:	1141                	addi	sp,sp,-16
     3de:	e406                	sd	ra,8(sp)
     3e0:	e022                	sd	s0,0(sp)
     3e2:	0800                	addi	s0,sp,16
     3e4:	862a                	mv	a2,a0
  fprintf(2, "%s\n", s);
     3e6:	00001597          	auipc	a1,0x1
     3ea:	53a58593          	addi	a1,a1,1338 # 1920 <malloc+0x16a>
     3ee:	4509                	li	a0,2
     3f0:	00001097          	auipc	ra,0x1
     3f4:	2e0080e7          	jalr	736(ra) # 16d0 <fprintf>
  exit(1);
     3f8:	4505                	li	a0,1
     3fa:	00001097          	auipc	ra,0x1
     3fe:	f56080e7          	jalr	-170(ra) # 1350 <exit>

0000000000000402 <fork1>:
}

int
fork1(void)
{
     402:	1141                	addi	sp,sp,-16
     404:	e406                	sd	ra,8(sp)
     406:	e022                	sd	s0,0(sp)
     408:	0800                	addi	s0,sp,16
  int pid;

  pid = fork();
     40a:	00001097          	auipc	ra,0x1
     40e:	f3e080e7          	jalr	-194(ra) # 1348 <fork>
  if(pid == -1)
     412:	57fd                	li	a5,-1
     414:	00f50663          	beq	a0,a5,420 <fork1+0x1e>
    panic("fork");
  return pid;
}
     418:	60a2                	ld	ra,8(sp)
     41a:	6402                	ld	s0,0(sp)
     41c:	0141                	addi	sp,sp,16
     41e:	8082                	ret
    panic("fork");
     420:	00001517          	auipc	a0,0x1
     424:	50850513          	addi	a0,a0,1288 # 1928 <malloc+0x172>
     428:	00000097          	auipc	ra,0x0
     42c:	fb4080e7          	jalr	-76(ra) # 3dc <panic>

0000000000000430 <runcmd>:
{
     430:	7135                	addi	sp,sp,-160
     432:	ed06                	sd	ra,152(sp)
     434:	e922                	sd	s0,144(sp)
     436:	1100                	addi	s0,sp,160
  if(cmd == 0)
     438:	c905                	beqz	a0,468 <runcmd+0x38>
     43a:	e526                	sd	s1,136(sp)
     43c:	e14a                	sd	s2,128(sp)
     43e:	fcce                	sd	s3,120(sp)
     440:	f8d2                	sd	s4,112(sp)
     442:	f4d6                	sd	s5,104(sp)
     444:	f0da                	sd	s6,96(sp)
     446:	ecde                	sd	s7,88(sp)
     448:	84aa                	mv	s1,a0
  switch(cmd->type){
     44a:	4118                	lw	a4,0(a0)
     44c:	4795                	li	a5,5
     44e:	02e7e963          	bltu	a5,a4,480 <runcmd+0x50>
     452:	00056783          	lwu	a5,0(a0)
     456:	078a                	slli	a5,a5,0x2
     458:	00001717          	auipc	a4,0x1
     45c:	61870713          	addi	a4,a4,1560 # 1a70 <malloc+0x2ba>
     460:	97ba                	add	a5,a5,a4
     462:	439c                	lw	a5,0(a5)
     464:	97ba                	add	a5,a5,a4
     466:	8782                	jr	a5
     468:	e526                	sd	s1,136(sp)
     46a:	e14a                	sd	s2,128(sp)
     46c:	fcce                	sd	s3,120(sp)
     46e:	f8d2                	sd	s4,112(sp)
     470:	f4d6                	sd	s5,104(sp)
     472:	f0da                	sd	s6,96(sp)
     474:	ecde                	sd	s7,88(sp)
    exit(1);
     476:	4505                	li	a0,1
     478:	00001097          	auipc	ra,0x1
     47c:	ed8080e7          	jalr	-296(ra) # 1350 <exit>
    panic("runcmd");
     480:	00001517          	auipc	a0,0x1
     484:	4b050513          	addi	a0,a0,1200 # 1930 <malloc+0x17a>
     488:	00000097          	auipc	ra,0x0
     48c:	f54080e7          	jalr	-172(ra) # 3dc <panic>
    if(ecmd->argv[0] == 0)
     490:	6508                	ld	a0,8(a0)
     492:	c155                	beqz	a0,536 <runcmd+0x106>
    exec(ecmd->argv[0], ecmd->argv);
     494:	00848a13          	addi	s4,s1,8
     498:	85d2                	mv	a1,s4
     49a:	00001097          	auipc	ra,0x1
     49e:	ef0080e7          	jalr	-272(ra) # 138a <exec>
    for(i=0; i<nenv; i++)
     4a2:	00002797          	auipc	a5,0x2
     4a6:	f667a783          	lw	a5,-154(a5) # 2408 <nenv>
     4aa:	06f05763          	blez	a5,518 <runcmd+0xe8>
     4ae:	00002917          	auipc	s2,0x2
     4b2:	06b90913          	addi	s2,s2,107 # 2519 <envs+0x21>
     4b6:	4981                	li	s3,0
      *s_tmp++ = '/';
     4b8:	02f00b93          	li	s7,47
      exec(env_cmd, ecmd->argv);
     4bc:	f6840b13          	addi	s6,s0,-152
    for(i=0; i<nenv; i++)
     4c0:	00002a97          	auipc	s5,0x2
     4c4:	f48a8a93          	addi	s5,s5,-184 # 2408 <nenv>
      while((*s_tmp = *d_tmp++))
     4c8:	874a                	mv	a4,s2
     4ca:	fff94783          	lbu	a5,-1(s2)
     4ce:	f6f40423          	sb	a5,-152(s0)
     4d2:	c7bd                	beqz	a5,540 <runcmd+0x110>
      char *s_tmp = env_cmd;
     4d4:	f6840793          	addi	a5,s0,-152
        s_tmp++;
     4d8:	0785                	addi	a5,a5,1
      while((*s_tmp = *d_tmp++))
     4da:	0705                	addi	a4,a4,1
     4dc:	fff74683          	lbu	a3,-1(a4)
     4e0:	00d78023          	sb	a3,0(a5)
     4e4:	faf5                	bnez	a3,4d8 <runcmd+0xa8>
      *s_tmp++ = '/';
     4e6:	00178713          	addi	a4,a5,1
     4ea:	01778023          	sb	s7,0(a5)
      d_tmp = ecmd->argv[0];
     4ee:	649c                	ld	a5,8(s1)
      while((*s_tmp++ = *d_tmp++))
     4f0:	0785                	addi	a5,a5,1
     4f2:	0705                	addi	a4,a4,1
     4f4:	fff7c683          	lbu	a3,-1(a5)
     4f8:	fed70fa3          	sb	a3,-1(a4)
     4fc:	faf5                	bnez	a3,4f0 <runcmd+0xc0>
      exec(env_cmd, ecmd->argv);
     4fe:	85d2                	mv	a1,s4
     500:	855a                	mv	a0,s6
     502:	00001097          	auipc	ra,0x1
     506:	e88080e7          	jalr	-376(ra) # 138a <exec>
    for(i=0; i<nenv; i++)
     50a:	2985                	addiw	s3,s3,1
     50c:	08090913          	addi	s2,s2,128
     510:	000aa783          	lw	a5,0(s5)
     514:	faf9cae3          	blt	s3,a5,4c8 <runcmd+0x98>
    fprintf(2, "exec %s failed\n", ecmd->argv[0]);
     518:	6490                	ld	a2,8(s1)
     51a:	00001597          	auipc	a1,0x1
     51e:	41e58593          	addi	a1,a1,1054 # 1938 <malloc+0x182>
     522:	4509                	li	a0,2
     524:	00001097          	auipc	ra,0x1
     528:	1ac080e7          	jalr	428(ra) # 16d0 <fprintf>
  exit(0);
     52c:	4501                	li	a0,0
     52e:	00001097          	auipc	ra,0x1
     532:	e22080e7          	jalr	-478(ra) # 1350 <exit>
      exit(1);
     536:	4505                	li	a0,1
     538:	00001097          	auipc	ra,0x1
     53c:	e18080e7          	jalr	-488(ra) # 1350 <exit>
      char *s_tmp = env_cmd;
     540:	f6840793          	addi	a5,s0,-152
     544:	b74d                	j	4e6 <runcmd+0xb6>
    close(rcmd->fd);
     546:	5148                	lw	a0,36(a0)
     548:	00001097          	auipc	ra,0x1
     54c:	e32080e7          	jalr	-462(ra) # 137a <close>
    if(open(rcmd->file, rcmd->mode) < 0){
     550:	508c                	lw	a1,32(s1)
     552:	6888                	ld	a0,16(s1)
     554:	00001097          	auipc	ra,0x1
     558:	e3e080e7          	jalr	-450(ra) # 1392 <open>
     55c:	00054763          	bltz	a0,56a <runcmd+0x13a>
    runcmd(rcmd->cmd);
     560:	6488                	ld	a0,8(s1)
     562:	00000097          	auipc	ra,0x0
     566:	ece080e7          	jalr	-306(ra) # 430 <runcmd>
      fprintf(2, "open %s failed\n", rcmd->file);
     56a:	6890                	ld	a2,16(s1)
     56c:	00001597          	auipc	a1,0x1
     570:	3dc58593          	addi	a1,a1,988 # 1948 <malloc+0x192>
     574:	4509                	li	a0,2
     576:	00001097          	auipc	ra,0x1
     57a:	15a080e7          	jalr	346(ra) # 16d0 <fprintf>
      exit(1);
     57e:	4505                	li	a0,1
     580:	00001097          	auipc	ra,0x1
     584:	dd0080e7          	jalr	-560(ra) # 1350 <exit>
    if(fork1() == 0)
     588:	00000097          	auipc	ra,0x0
     58c:	e7a080e7          	jalr	-390(ra) # 402 <fork1>
     590:	c919                	beqz	a0,5a6 <runcmd+0x176>
    wait(0);
     592:	4501                	li	a0,0
     594:	00001097          	auipc	ra,0x1
     598:	dc4080e7          	jalr	-572(ra) # 1358 <wait>
    runcmd(lcmd->right);
     59c:	6888                	ld	a0,16(s1)
     59e:	00000097          	auipc	ra,0x0
     5a2:	e92080e7          	jalr	-366(ra) # 430 <runcmd>
      runcmd(lcmd->left);
     5a6:	6488                	ld	a0,8(s1)
     5a8:	00000097          	auipc	ra,0x0
     5ac:	e88080e7          	jalr	-376(ra) # 430 <runcmd>
    if(pipe(p) < 0)
     5b0:	fa840513          	addi	a0,s0,-88
     5b4:	00001097          	auipc	ra,0x1
     5b8:	dac080e7          	jalr	-596(ra) # 1360 <pipe>
     5bc:	04054363          	bltz	a0,602 <runcmd+0x1d2>
    if(fork1() == 0){
     5c0:	00000097          	auipc	ra,0x0
     5c4:	e42080e7          	jalr	-446(ra) # 402 <fork1>
     5c8:	c529                	beqz	a0,612 <runcmd+0x1e2>
    if(fork1() == 0){
     5ca:	00000097          	auipc	ra,0x0
     5ce:	e38080e7          	jalr	-456(ra) # 402 <fork1>
     5d2:	cd25                	beqz	a0,64a <runcmd+0x21a>
    close(p[0]);
     5d4:	fa842503          	lw	a0,-88(s0)
     5d8:	00001097          	auipc	ra,0x1
     5dc:	da2080e7          	jalr	-606(ra) # 137a <close>
    close(p[1]);
     5e0:	fac42503          	lw	a0,-84(s0)
     5e4:	00001097          	auipc	ra,0x1
     5e8:	d96080e7          	jalr	-618(ra) # 137a <close>
    wait(0);
     5ec:	4501                	li	a0,0
     5ee:	00001097          	auipc	ra,0x1
     5f2:	d6a080e7          	jalr	-662(ra) # 1358 <wait>
    wait(0);
     5f6:	4501                	li	a0,0
     5f8:	00001097          	auipc	ra,0x1
     5fc:	d60080e7          	jalr	-672(ra) # 1358 <wait>
    break;
     600:	b735                	j	52c <runcmd+0xfc>
      panic("pipe");
     602:	00001517          	auipc	a0,0x1
     606:	35650513          	addi	a0,a0,854 # 1958 <malloc+0x1a2>
     60a:	00000097          	auipc	ra,0x0
     60e:	dd2080e7          	jalr	-558(ra) # 3dc <panic>
      close(1);
     612:	4505                	li	a0,1
     614:	00001097          	auipc	ra,0x1
     618:	d66080e7          	jalr	-666(ra) # 137a <close>
      dup(p[1]);
     61c:	fac42503          	lw	a0,-84(s0)
     620:	00001097          	auipc	ra,0x1
     624:	d92080e7          	jalr	-622(ra) # 13b2 <dup>
      close(p[0]);
     628:	fa842503          	lw	a0,-88(s0)
     62c:	00001097          	auipc	ra,0x1
     630:	d4e080e7          	jalr	-690(ra) # 137a <close>
      close(p[1]);
     634:	fac42503          	lw	a0,-84(s0)
     638:	00001097          	auipc	ra,0x1
     63c:	d42080e7          	jalr	-702(ra) # 137a <close>
      runcmd(pcmd->left);
     640:	6488                	ld	a0,8(s1)
     642:	00000097          	auipc	ra,0x0
     646:	dee080e7          	jalr	-530(ra) # 430 <runcmd>
      close(0);
     64a:	00001097          	auipc	ra,0x1
     64e:	d30080e7          	jalr	-720(ra) # 137a <close>
      dup(p[0]);
     652:	fa842503          	lw	a0,-88(s0)
     656:	00001097          	auipc	ra,0x1
     65a:	d5c080e7          	jalr	-676(ra) # 13b2 <dup>
      close(p[0]);
     65e:	fa842503          	lw	a0,-88(s0)
     662:	00001097          	auipc	ra,0x1
     666:	d18080e7          	jalr	-744(ra) # 137a <close>
      close(p[1]);
     66a:	fac42503          	lw	a0,-84(s0)
     66e:	00001097          	auipc	ra,0x1
     672:	d0c080e7          	jalr	-756(ra) # 137a <close>
      runcmd(pcmd->right);
     676:	6888                	ld	a0,16(s1)
     678:	00000097          	auipc	ra,0x0
     67c:	db8080e7          	jalr	-584(ra) # 430 <runcmd>
    if(fork1() == 0)
     680:	00000097          	auipc	ra,0x0
     684:	d82080e7          	jalr	-638(ra) # 402 <fork1>
     688:	ea0512e3          	bnez	a0,52c <runcmd+0xfc>
      runcmd(bcmd->cmd);
     68c:	6488                	ld	a0,8(s1)
     68e:	00000097          	auipc	ra,0x0
     692:	da2080e7          	jalr	-606(ra) # 430 <runcmd>

0000000000000696 <execcmd>:
//PAGEBREAK!
// Constructors

struct cmd*
execcmd(void)
{
     696:	1101                	addi	sp,sp,-32
     698:	ec06                	sd	ra,24(sp)
     69a:	e822                	sd	s0,16(sp)
     69c:	e426                	sd	s1,8(sp)
     69e:	1000                	addi	s0,sp,32
  struct execcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     6a0:	0a800513          	li	a0,168
     6a4:	00001097          	auipc	ra,0x1
     6a8:	112080e7          	jalr	274(ra) # 17b6 <malloc>
     6ac:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     6ae:	0a800613          	li	a2,168
     6b2:	4581                	li	a1,0
     6b4:	00001097          	auipc	ra,0x1
     6b8:	a84080e7          	jalr	-1404(ra) # 1138 <memset>
  cmd->type = EXEC;
     6bc:	4785                	li	a5,1
     6be:	c09c                	sw	a5,0(s1)
  return (struct cmd*)cmd;
}
     6c0:	8526                	mv	a0,s1
     6c2:	60e2                	ld	ra,24(sp)
     6c4:	6442                	ld	s0,16(sp)
     6c6:	64a2                	ld	s1,8(sp)
     6c8:	6105                	addi	sp,sp,32
     6ca:	8082                	ret

00000000000006cc <redircmd>:

struct cmd*
redircmd(struct cmd *subcmd, char *file, char *efile, int mode, int fd)
{
     6cc:	7139                	addi	sp,sp,-64
     6ce:	fc06                	sd	ra,56(sp)
     6d0:	f822                	sd	s0,48(sp)
     6d2:	f426                	sd	s1,40(sp)
     6d4:	f04a                	sd	s2,32(sp)
     6d6:	ec4e                	sd	s3,24(sp)
     6d8:	e852                	sd	s4,16(sp)
     6da:	e456                	sd	s5,8(sp)
     6dc:	e05a                	sd	s6,0(sp)
     6de:	0080                	addi	s0,sp,64
     6e0:	8b2a                	mv	s6,a0
     6e2:	8aae                	mv	s5,a1
     6e4:	8a32                	mv	s4,a2
     6e6:	89b6                	mv	s3,a3
     6e8:	893a                	mv	s2,a4
  struct redircmd *cmd;

  cmd = malloc(sizeof(*cmd));
     6ea:	02800513          	li	a0,40
     6ee:	00001097          	auipc	ra,0x1
     6f2:	0c8080e7          	jalr	200(ra) # 17b6 <malloc>
     6f6:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     6f8:	02800613          	li	a2,40
     6fc:	4581                	li	a1,0
     6fe:	00001097          	auipc	ra,0x1
     702:	a3a080e7          	jalr	-1478(ra) # 1138 <memset>
  cmd->type = REDIR;
     706:	4789                	li	a5,2
     708:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     70a:	0164b423          	sd	s6,8(s1)
  cmd->file = file;
     70e:	0154b823          	sd	s5,16(s1)
  cmd->efile = efile;
     712:	0144bc23          	sd	s4,24(s1)
  cmd->mode = mode;
     716:	0334a023          	sw	s3,32(s1)
  cmd->fd = fd;
     71a:	0324a223          	sw	s2,36(s1)
  return (struct cmd*)cmd;
}
     71e:	8526                	mv	a0,s1
     720:	70e2                	ld	ra,56(sp)
     722:	7442                	ld	s0,48(sp)
     724:	74a2                	ld	s1,40(sp)
     726:	7902                	ld	s2,32(sp)
     728:	69e2                	ld	s3,24(sp)
     72a:	6a42                	ld	s4,16(sp)
     72c:	6aa2                	ld	s5,8(sp)
     72e:	6b02                	ld	s6,0(sp)
     730:	6121                	addi	sp,sp,64
     732:	8082                	ret

0000000000000734 <pipecmd>:

struct cmd*
pipecmd(struct cmd *left, struct cmd *right)
{
     734:	7179                	addi	sp,sp,-48
     736:	f406                	sd	ra,40(sp)
     738:	f022                	sd	s0,32(sp)
     73a:	ec26                	sd	s1,24(sp)
     73c:	e84a                	sd	s2,16(sp)
     73e:	e44e                	sd	s3,8(sp)
     740:	1800                	addi	s0,sp,48
     742:	89aa                	mv	s3,a0
     744:	892e                	mv	s2,a1
  struct pipecmd *cmd;

  cmd = malloc(sizeof(*cmd));
     746:	4561                	li	a0,24
     748:	00001097          	auipc	ra,0x1
     74c:	06e080e7          	jalr	110(ra) # 17b6 <malloc>
     750:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     752:	4661                	li	a2,24
     754:	4581                	li	a1,0
     756:	00001097          	auipc	ra,0x1
     75a:	9e2080e7          	jalr	-1566(ra) # 1138 <memset>
  cmd->type = PIPE;
     75e:	478d                	li	a5,3
     760:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     762:	0134b423          	sd	s3,8(s1)
  cmd->right = right;
     766:	0124b823          	sd	s2,16(s1)
  return (struct cmd*)cmd;
}
     76a:	8526                	mv	a0,s1
     76c:	70a2                	ld	ra,40(sp)
     76e:	7402                	ld	s0,32(sp)
     770:	64e2                	ld	s1,24(sp)
     772:	6942                	ld	s2,16(sp)
     774:	69a2                	ld	s3,8(sp)
     776:	6145                	addi	sp,sp,48
     778:	8082                	ret

000000000000077a <listcmd>:

struct cmd*
listcmd(struct cmd *left, struct cmd *right)
{
     77a:	7179                	addi	sp,sp,-48
     77c:	f406                	sd	ra,40(sp)
     77e:	f022                	sd	s0,32(sp)
     780:	ec26                	sd	s1,24(sp)
     782:	e84a                	sd	s2,16(sp)
     784:	e44e                	sd	s3,8(sp)
     786:	1800                	addi	s0,sp,48
     788:	89aa                	mv	s3,a0
     78a:	892e                	mv	s2,a1
  struct listcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     78c:	4561                	li	a0,24
     78e:	00001097          	auipc	ra,0x1
     792:	028080e7          	jalr	40(ra) # 17b6 <malloc>
     796:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     798:	4661                	li	a2,24
     79a:	4581                	li	a1,0
     79c:	00001097          	auipc	ra,0x1
     7a0:	99c080e7          	jalr	-1636(ra) # 1138 <memset>
  cmd->type = LIST;
     7a4:	4791                	li	a5,4
     7a6:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     7a8:	0134b423          	sd	s3,8(s1)
  cmd->right = right;
     7ac:	0124b823          	sd	s2,16(s1)
  return (struct cmd*)cmd;
}
     7b0:	8526                	mv	a0,s1
     7b2:	70a2                	ld	ra,40(sp)
     7b4:	7402                	ld	s0,32(sp)
     7b6:	64e2                	ld	s1,24(sp)
     7b8:	6942                	ld	s2,16(sp)
     7ba:	69a2                	ld	s3,8(sp)
     7bc:	6145                	addi	sp,sp,48
     7be:	8082                	ret

00000000000007c0 <backcmd>:

struct cmd*
backcmd(struct cmd *subcmd)
{
     7c0:	1101                	addi	sp,sp,-32
     7c2:	ec06                	sd	ra,24(sp)
     7c4:	e822                	sd	s0,16(sp)
     7c6:	e426                	sd	s1,8(sp)
     7c8:	e04a                	sd	s2,0(sp)
     7ca:	1000                	addi	s0,sp,32
     7cc:	892a                	mv	s2,a0
  struct backcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     7ce:	4541                	li	a0,16
     7d0:	00001097          	auipc	ra,0x1
     7d4:	fe6080e7          	jalr	-26(ra) # 17b6 <malloc>
     7d8:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     7da:	4641                	li	a2,16
     7dc:	4581                	li	a1,0
     7de:	00001097          	auipc	ra,0x1
     7e2:	95a080e7          	jalr	-1702(ra) # 1138 <memset>
  cmd->type = BACK;
     7e6:	4795                	li	a5,5
     7e8:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     7ea:	0124b423          	sd	s2,8(s1)
  return (struct cmd*)cmd;
}
     7ee:	8526                	mv	a0,s1
     7f0:	60e2                	ld	ra,24(sp)
     7f2:	6442                	ld	s0,16(sp)
     7f4:	64a2                	ld	s1,8(sp)
     7f6:	6902                	ld	s2,0(sp)
     7f8:	6105                	addi	sp,sp,32
     7fa:	8082                	ret

00000000000007fc <gettoken>:
char whitespace[] = " \t\r\n\v";
char symbols[] = "<|>&;()";

int
gettoken(char **ps, char *es, char **q, char **eq)
{
     7fc:	7139                	addi	sp,sp,-64
     7fe:	fc06                	sd	ra,56(sp)
     800:	f822                	sd	s0,48(sp)
     802:	f426                	sd	s1,40(sp)
     804:	f04a                	sd	s2,32(sp)
     806:	ec4e                	sd	s3,24(sp)
     808:	e852                	sd	s4,16(sp)
     80a:	e456                	sd	s5,8(sp)
     80c:	e05a                	sd	s6,0(sp)
     80e:	0080                	addi	s0,sp,64
     810:	8a2a                	mv	s4,a0
     812:	892e                	mv	s2,a1
     814:	8ab2                	mv	s5,a2
     816:	8b36                	mv	s6,a3
  char *s;
  int ret;

  s = *ps;
     818:	6104                	ld	s1,0(a0)
  while(s < es && strchr(whitespace, *s))
     81a:	00002997          	auipc	s3,0x2
     81e:	bde98993          	addi	s3,s3,-1058 # 23f8 <whitespace>
     822:	00b4fe63          	bgeu	s1,a1,83e <gettoken+0x42>
     826:	0004c583          	lbu	a1,0(s1)
     82a:	854e                	mv	a0,s3
     82c:	00001097          	auipc	ra,0x1
     830:	92e080e7          	jalr	-1746(ra) # 115a <strchr>
     834:	c509                	beqz	a0,83e <gettoken+0x42>
    s++;
     836:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     838:	fe9917e3          	bne	s2,s1,826 <gettoken+0x2a>
     83c:	84ca                	mv	s1,s2
  if(q)
     83e:	000a8463          	beqz	s5,846 <gettoken+0x4a>
    *q = s;
     842:	009ab023          	sd	s1,0(s5)
  ret = *s;
     846:	0004c783          	lbu	a5,0(s1)
     84a:	00078a9b          	sext.w	s5,a5
  switch(*s){
     84e:	03c00713          	li	a4,60
     852:	06f76663          	bltu	a4,a5,8be <gettoken+0xc2>
     856:	03a00713          	li	a4,58
     85a:	00f76e63          	bltu	a4,a5,876 <gettoken+0x7a>
     85e:	cf89                	beqz	a5,878 <gettoken+0x7c>
     860:	02600713          	li	a4,38
     864:	00e78963          	beq	a5,a4,876 <gettoken+0x7a>
     868:	fd87879b          	addiw	a5,a5,-40
     86c:	0ff7f793          	zext.b	a5,a5
     870:	4705                	li	a4,1
     872:	06f76d63          	bltu	a4,a5,8ec <gettoken+0xf0>
  case '(':
  case ')':
  case ';':
  case '&':
  case '<':
    s++;
     876:	0485                	addi	s1,s1,1
    ret = 'a';
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
      s++;
    break;
  }
  if(eq)
     878:	000b0463          	beqz	s6,880 <gettoken+0x84>
    *eq = s;
     87c:	009b3023          	sd	s1,0(s6)

  while(s < es && strchr(whitespace, *s))
     880:	00002997          	auipc	s3,0x2
     884:	b7898993          	addi	s3,s3,-1160 # 23f8 <whitespace>
     888:	0124fe63          	bgeu	s1,s2,8a4 <gettoken+0xa8>
     88c:	0004c583          	lbu	a1,0(s1)
     890:	854e                	mv	a0,s3
     892:	00001097          	auipc	ra,0x1
     896:	8c8080e7          	jalr	-1848(ra) # 115a <strchr>
     89a:	c509                	beqz	a0,8a4 <gettoken+0xa8>
    s++;
     89c:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     89e:	fe9917e3          	bne	s2,s1,88c <gettoken+0x90>
     8a2:	84ca                	mv	s1,s2
  *ps = s;
     8a4:	009a3023          	sd	s1,0(s4)
  return ret;
}
     8a8:	8556                	mv	a0,s5
     8aa:	70e2                	ld	ra,56(sp)
     8ac:	7442                	ld	s0,48(sp)
     8ae:	74a2                	ld	s1,40(sp)
     8b0:	7902                	ld	s2,32(sp)
     8b2:	69e2                	ld	s3,24(sp)
     8b4:	6a42                	ld	s4,16(sp)
     8b6:	6aa2                	ld	s5,8(sp)
     8b8:	6b02                	ld	s6,0(sp)
     8ba:	6121                	addi	sp,sp,64
     8bc:	8082                	ret
  switch(*s){
     8be:	03e00713          	li	a4,62
     8c2:	02e79163          	bne	a5,a4,8e4 <gettoken+0xe8>
    s++;
     8c6:	00148693          	addi	a3,s1,1
    if(*s == '>'){
     8ca:	0014c703          	lbu	a4,1(s1)
     8ce:	03e00793          	li	a5,62
      s++;
     8d2:	0489                	addi	s1,s1,2
      ret = '+';
     8d4:	02b00a93          	li	s5,43
    if(*s == '>'){
     8d8:	faf700e3          	beq	a4,a5,878 <gettoken+0x7c>
    s++;
     8dc:	84b6                	mv	s1,a3
  ret = *s;
     8de:	03e00a93          	li	s5,62
     8e2:	bf59                	j	878 <gettoken+0x7c>
  switch(*s){
     8e4:	07c00713          	li	a4,124
     8e8:	f8e787e3          	beq	a5,a4,876 <gettoken+0x7a>
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     8ec:	00002997          	auipc	s3,0x2
     8f0:	b0c98993          	addi	s3,s3,-1268 # 23f8 <whitespace>
     8f4:	00002a97          	auipc	s5,0x2
     8f8:	b0ca8a93          	addi	s5,s5,-1268 # 2400 <symbols>
     8fc:	0524f163          	bgeu	s1,s2,93e <gettoken+0x142>
     900:	0004c583          	lbu	a1,0(s1)
     904:	854e                	mv	a0,s3
     906:	00001097          	auipc	ra,0x1
     90a:	854080e7          	jalr	-1964(ra) # 115a <strchr>
     90e:	e50d                	bnez	a0,938 <gettoken+0x13c>
     910:	0004c583          	lbu	a1,0(s1)
     914:	8556                	mv	a0,s5
     916:	00001097          	auipc	ra,0x1
     91a:	844080e7          	jalr	-1980(ra) # 115a <strchr>
     91e:	e911                	bnez	a0,932 <gettoken+0x136>
      s++;
     920:	0485                	addi	s1,s1,1
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     922:	fc991fe3          	bne	s2,s1,900 <gettoken+0x104>
  if(eq)
     926:	84ca                	mv	s1,s2
    ret = 'a';
     928:	06100a93          	li	s5,97
  if(eq)
     92c:	f40b18e3          	bnez	s6,87c <gettoken+0x80>
     930:	bf95                	j	8a4 <gettoken+0xa8>
    ret = 'a';
     932:	06100a93          	li	s5,97
     936:	b789                	j	878 <gettoken+0x7c>
     938:	06100a93          	li	s5,97
     93c:	bf35                	j	878 <gettoken+0x7c>
     93e:	06100a93          	li	s5,97
  if(eq)
     942:	f20b1de3          	bnez	s6,87c <gettoken+0x80>
     946:	bfb9                	j	8a4 <gettoken+0xa8>

0000000000000948 <peek>:

int
peek(char **ps, char *es, char *toks)
{
     948:	7139                	addi	sp,sp,-64
     94a:	fc06                	sd	ra,56(sp)
     94c:	f822                	sd	s0,48(sp)
     94e:	f426                	sd	s1,40(sp)
     950:	f04a                	sd	s2,32(sp)
     952:	ec4e                	sd	s3,24(sp)
     954:	e852                	sd	s4,16(sp)
     956:	e456                	sd	s5,8(sp)
     958:	0080                	addi	s0,sp,64
     95a:	8a2a                	mv	s4,a0
     95c:	892e                	mv	s2,a1
     95e:	8ab2                	mv	s5,a2
  char *s;

  s = *ps;
     960:	6104                	ld	s1,0(a0)
  while(s < es && strchr(whitespace, *s))
     962:	00002997          	auipc	s3,0x2
     966:	a9698993          	addi	s3,s3,-1386 # 23f8 <whitespace>
     96a:	00b4fe63          	bgeu	s1,a1,986 <peek+0x3e>
     96e:	0004c583          	lbu	a1,0(s1)
     972:	854e                	mv	a0,s3
     974:	00000097          	auipc	ra,0x0
     978:	7e6080e7          	jalr	2022(ra) # 115a <strchr>
     97c:	c509                	beqz	a0,986 <peek+0x3e>
    s++;
     97e:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     980:	fe9917e3          	bne	s2,s1,96e <peek+0x26>
     984:	84ca                	mv	s1,s2
  *ps = s;
     986:	009a3023          	sd	s1,0(s4)
  return *s && strchr(toks, *s);
     98a:	0004c583          	lbu	a1,0(s1)
     98e:	4501                	li	a0,0
     990:	e991                	bnez	a1,9a4 <peek+0x5c>
}
     992:	70e2                	ld	ra,56(sp)
     994:	7442                	ld	s0,48(sp)
     996:	74a2                	ld	s1,40(sp)
     998:	7902                	ld	s2,32(sp)
     99a:	69e2                	ld	s3,24(sp)
     99c:	6a42                	ld	s4,16(sp)
     99e:	6aa2                	ld	s5,8(sp)
     9a0:	6121                	addi	sp,sp,64
     9a2:	8082                	ret
  return *s && strchr(toks, *s);
     9a4:	8556                	mv	a0,s5
     9a6:	00000097          	auipc	ra,0x0
     9aa:	7b4080e7          	jalr	1972(ra) # 115a <strchr>
     9ae:	00a03533          	snez	a0,a0
     9b2:	b7c5                	j	992 <peek+0x4a>

00000000000009b4 <parseredirs>:
  return cmd;
}

struct cmd*
parseredirs(struct cmd *cmd, char **ps, char *es)
{
     9b4:	7159                	addi	sp,sp,-112
     9b6:	f486                	sd	ra,104(sp)
     9b8:	f0a2                	sd	s0,96(sp)
     9ba:	eca6                	sd	s1,88(sp)
     9bc:	e8ca                	sd	s2,80(sp)
     9be:	e4ce                	sd	s3,72(sp)
     9c0:	e0d2                	sd	s4,64(sp)
     9c2:	fc56                	sd	s5,56(sp)
     9c4:	f85a                	sd	s6,48(sp)
     9c6:	f45e                	sd	s7,40(sp)
     9c8:	f062                	sd	s8,32(sp)
     9ca:	ec66                	sd	s9,24(sp)
     9cc:	1880                	addi	s0,sp,112
     9ce:	8a2a                	mv	s4,a0
     9d0:	89ae                	mv	s3,a1
     9d2:	8932                	mv	s2,a2
  int tok;
  char *q, *eq;

  while(peek(ps, es, "<>")){
     9d4:	00001a97          	auipc	s5,0x1
     9d8:	faca8a93          	addi	s5,s5,-84 # 1980 <malloc+0x1ca>
    tok = gettoken(ps, es, 0, 0);
    if(gettoken(ps, es, &q, &eq) != 'a')
     9dc:	f9040c13          	addi	s8,s0,-112
     9e0:	f9840b93          	addi	s7,s0,-104
     9e4:	06100b13          	li	s6,97
      panic("missing file for redirection");
    switch(tok){
     9e8:	03c00c93          	li	s9,60
  while(peek(ps, es, "<>")){
     9ec:	a02d                	j	a16 <parseredirs+0x62>
      panic("missing file for redirection");
     9ee:	00001517          	auipc	a0,0x1
     9f2:	f7250513          	addi	a0,a0,-142 # 1960 <malloc+0x1aa>
     9f6:	00000097          	auipc	ra,0x0
     9fa:	9e6080e7          	jalr	-1562(ra) # 3dc <panic>
    case '<':
      cmd = redircmd(cmd, q, eq, O_RDONLY, 0);
     9fe:	4701                	li	a4,0
     a00:	4681                	li	a3,0
     a02:	f9043603          	ld	a2,-112(s0)
     a06:	f9843583          	ld	a1,-104(s0)
     a0a:	8552                	mv	a0,s4
     a0c:	00000097          	auipc	ra,0x0
     a10:	cc0080e7          	jalr	-832(ra) # 6cc <redircmd>
     a14:	8a2a                	mv	s4,a0
  while(peek(ps, es, "<>")){
     a16:	8656                	mv	a2,s5
     a18:	85ca                	mv	a1,s2
     a1a:	854e                	mv	a0,s3
     a1c:	00000097          	auipc	ra,0x0
     a20:	f2c080e7          	jalr	-212(ra) # 948 <peek>
     a24:	c935                	beqz	a0,a98 <parseredirs+0xe4>
    tok = gettoken(ps, es, 0, 0);
     a26:	4681                	li	a3,0
     a28:	4601                	li	a2,0
     a2a:	85ca                	mv	a1,s2
     a2c:	854e                	mv	a0,s3
     a2e:	00000097          	auipc	ra,0x0
     a32:	dce080e7          	jalr	-562(ra) # 7fc <gettoken>
     a36:	84aa                	mv	s1,a0
    if(gettoken(ps, es, &q, &eq) != 'a')
     a38:	86e2                	mv	a3,s8
     a3a:	865e                	mv	a2,s7
     a3c:	85ca                	mv	a1,s2
     a3e:	854e                	mv	a0,s3
     a40:	00000097          	auipc	ra,0x0
     a44:	dbc080e7          	jalr	-580(ra) # 7fc <gettoken>
     a48:	fb6513e3          	bne	a0,s6,9ee <parseredirs+0x3a>
    switch(tok){
     a4c:	fb9489e3          	beq	s1,s9,9fe <parseredirs+0x4a>
     a50:	03e00793          	li	a5,62
     a54:	02f48463          	beq	s1,a5,a7c <parseredirs+0xc8>
     a58:	02b00793          	li	a5,43
     a5c:	faf49de3          	bne	s1,a5,a16 <parseredirs+0x62>
      break;
    case '>':
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE|O_TRUNC, 1);
      break;
    case '+':  // >>
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE|O_APPEND, 1);
     a60:	4705                	li	a4,1
     a62:	20500693          	li	a3,517
     a66:	f9043603          	ld	a2,-112(s0)
     a6a:	f9843583          	ld	a1,-104(s0)
     a6e:	8552                	mv	a0,s4
     a70:	00000097          	auipc	ra,0x0
     a74:	c5c080e7          	jalr	-932(ra) # 6cc <redircmd>
     a78:	8a2a                	mv	s4,a0
      break;
     a7a:	bf71                	j	a16 <parseredirs+0x62>
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE|O_TRUNC, 1);
     a7c:	4705                	li	a4,1
     a7e:	60100693          	li	a3,1537
     a82:	f9043603          	ld	a2,-112(s0)
     a86:	f9843583          	ld	a1,-104(s0)
     a8a:	8552                	mv	a0,s4
     a8c:	00000097          	auipc	ra,0x0
     a90:	c40080e7          	jalr	-960(ra) # 6cc <redircmd>
     a94:	8a2a                	mv	s4,a0
      break;
     a96:	b741                	j	a16 <parseredirs+0x62>
    }
  }
  return cmd;
}
     a98:	8552                	mv	a0,s4
     a9a:	70a6                	ld	ra,104(sp)
     a9c:	7406                	ld	s0,96(sp)
     a9e:	64e6                	ld	s1,88(sp)
     aa0:	6946                	ld	s2,80(sp)
     aa2:	69a6                	ld	s3,72(sp)
     aa4:	6a06                	ld	s4,64(sp)
     aa6:	7ae2                	ld	s5,56(sp)
     aa8:	7b42                	ld	s6,48(sp)
     aaa:	7ba2                	ld	s7,40(sp)
     aac:	7c02                	ld	s8,32(sp)
     aae:	6ce2                	ld	s9,24(sp)
     ab0:	6165                	addi	sp,sp,112
     ab2:	8082                	ret

0000000000000ab4 <parseexec>:
  return cmd;
}

struct cmd*
parseexec(char **ps, char *es)
{
     ab4:	7119                	addi	sp,sp,-128
     ab6:	fc86                	sd	ra,120(sp)
     ab8:	f8a2                	sd	s0,112(sp)
     aba:	f4a6                	sd	s1,104(sp)
     abc:	e8d2                	sd	s4,80(sp)
     abe:	e4d6                	sd	s5,72(sp)
     ac0:	0100                	addi	s0,sp,128
     ac2:	8a2a                	mv	s4,a0
     ac4:	8aae                	mv	s5,a1
  char *q, *eq;
  int tok, argc;
  struct execcmd *cmd;
  struct cmd *ret;

  if(peek(ps, es, "("))
     ac6:	00001617          	auipc	a2,0x1
     aca:	ec260613          	addi	a2,a2,-318 # 1988 <malloc+0x1d2>
     ace:	00000097          	auipc	ra,0x0
     ad2:	e7a080e7          	jalr	-390(ra) # 948 <peek>
     ad6:	e521                	bnez	a0,b1e <parseexec+0x6a>
     ad8:	f0ca                	sd	s2,96(sp)
     ada:	ecce                	sd	s3,88(sp)
     adc:	e0da                	sd	s6,64(sp)
     ade:	fc5e                	sd	s7,56(sp)
     ae0:	f862                	sd	s8,48(sp)
     ae2:	f466                	sd	s9,40(sp)
     ae4:	f06a                	sd	s10,32(sp)
     ae6:	ec6e                	sd	s11,24(sp)
     ae8:	89aa                	mv	s3,a0
    return parseblock(ps, es);

  ret = execcmd();
     aea:	00000097          	auipc	ra,0x0
     aee:	bac080e7          	jalr	-1108(ra) # 696 <execcmd>
     af2:	8daa                	mv	s11,a0
  cmd = (struct execcmd*)ret;

  argc = 0;
  ret = parseredirs(ret, ps, es);
     af4:	8656                	mv	a2,s5
     af6:	85d2                	mv	a1,s4
     af8:	00000097          	auipc	ra,0x0
     afc:	ebc080e7          	jalr	-324(ra) # 9b4 <parseredirs>
     b00:	84aa                	mv	s1,a0
  while(!peek(ps, es, "|)&;")){
     b02:	008d8913          	addi	s2,s11,8
     b06:	00001b17          	auipc	s6,0x1
     b0a:	ea2b0b13          	addi	s6,s6,-350 # 19a8 <malloc+0x1f2>
    if((tok=gettoken(ps, es, &q, &eq)) == 0)
     b0e:	f8040c13          	addi	s8,s0,-128
     b12:	f8840b93          	addi	s7,s0,-120
      break;
    if(tok != 'a')
     b16:	06100d13          	li	s10,97
      panic("syntax");
    cmd->argv[argc] = q;
    cmd->eargv[argc] = eq;
    argc++;
    if(argc >= MAXARGS)
     b1a:	4ca9                	li	s9,10
  while(!peek(ps, es, "|)&;")){
     b1c:	a081                	j	b5c <parseexec+0xa8>
    return parseblock(ps, es);
     b1e:	85d6                	mv	a1,s5
     b20:	8552                	mv	a0,s4
     b22:	00000097          	auipc	ra,0x0
     b26:	1bc080e7          	jalr	444(ra) # cde <parseblock>
     b2a:	84aa                	mv	s1,a0
    ret = parseredirs(ret, ps, es);
  }
  cmd->argv[argc] = 0;
  cmd->eargv[argc] = 0;
  return ret;
}
     b2c:	8526                	mv	a0,s1
     b2e:	70e6                	ld	ra,120(sp)
     b30:	7446                	ld	s0,112(sp)
     b32:	74a6                	ld	s1,104(sp)
     b34:	6a46                	ld	s4,80(sp)
     b36:	6aa6                	ld	s5,72(sp)
     b38:	6109                	addi	sp,sp,128
     b3a:	8082                	ret
      panic("syntax");
     b3c:	00001517          	auipc	a0,0x1
     b40:	e5450513          	addi	a0,a0,-428 # 1990 <malloc+0x1da>
     b44:	00000097          	auipc	ra,0x0
     b48:	898080e7          	jalr	-1896(ra) # 3dc <panic>
    ret = parseredirs(ret, ps, es);
     b4c:	8656                	mv	a2,s5
     b4e:	85d2                	mv	a1,s4
     b50:	8526                	mv	a0,s1
     b52:	00000097          	auipc	ra,0x0
     b56:	e62080e7          	jalr	-414(ra) # 9b4 <parseredirs>
     b5a:	84aa                	mv	s1,a0
  while(!peek(ps, es, "|)&;")){
     b5c:	865a                	mv	a2,s6
     b5e:	85d6                	mv	a1,s5
     b60:	8552                	mv	a0,s4
     b62:	00000097          	auipc	ra,0x0
     b66:	de6080e7          	jalr	-538(ra) # 948 <peek>
     b6a:	e121                	bnez	a0,baa <parseexec+0xf6>
    if((tok=gettoken(ps, es, &q, &eq)) == 0)
     b6c:	86e2                	mv	a3,s8
     b6e:	865e                	mv	a2,s7
     b70:	85d6                	mv	a1,s5
     b72:	8552                	mv	a0,s4
     b74:	00000097          	auipc	ra,0x0
     b78:	c88080e7          	jalr	-888(ra) # 7fc <gettoken>
     b7c:	c51d                	beqz	a0,baa <parseexec+0xf6>
    if(tok != 'a')
     b7e:	fba51fe3          	bne	a0,s10,b3c <parseexec+0x88>
    cmd->argv[argc] = q;
     b82:	f8843783          	ld	a5,-120(s0)
     b86:	00f93023          	sd	a5,0(s2)
    cmd->eargv[argc] = eq;
     b8a:	f8043783          	ld	a5,-128(s0)
     b8e:	04f93823          	sd	a5,80(s2)
    argc++;
     b92:	2985                	addiw	s3,s3,1
    if(argc >= MAXARGS)
     b94:	0921                	addi	s2,s2,8
     b96:	fb999be3          	bne	s3,s9,b4c <parseexec+0x98>
      panic("too many args");
     b9a:	00001517          	auipc	a0,0x1
     b9e:	dfe50513          	addi	a0,a0,-514 # 1998 <malloc+0x1e2>
     ba2:	00000097          	auipc	ra,0x0
     ba6:	83a080e7          	jalr	-1990(ra) # 3dc <panic>
  cmd->argv[argc] = 0;
     baa:	098e                	slli	s3,s3,0x3
     bac:	9dce                	add	s11,s11,s3
     bae:	000db423          	sd	zero,8(s11)
  cmd->eargv[argc] = 0;
     bb2:	040dbc23          	sd	zero,88(s11)
     bb6:	7906                	ld	s2,96(sp)
     bb8:	69e6                	ld	s3,88(sp)
     bba:	6b06                	ld	s6,64(sp)
     bbc:	7be2                	ld	s7,56(sp)
     bbe:	7c42                	ld	s8,48(sp)
     bc0:	7ca2                	ld	s9,40(sp)
     bc2:	7d02                	ld	s10,32(sp)
     bc4:	6de2                	ld	s11,24(sp)
  return ret;
     bc6:	b79d                	j	b2c <parseexec+0x78>

0000000000000bc8 <parsepipe>:
{
     bc8:	7179                	addi	sp,sp,-48
     bca:	f406                	sd	ra,40(sp)
     bcc:	f022                	sd	s0,32(sp)
     bce:	ec26                	sd	s1,24(sp)
     bd0:	e84a                	sd	s2,16(sp)
     bd2:	e44e                	sd	s3,8(sp)
     bd4:	1800                	addi	s0,sp,48
     bd6:	892a                	mv	s2,a0
     bd8:	89ae                	mv	s3,a1
  cmd = parseexec(ps, es);
     bda:	00000097          	auipc	ra,0x0
     bde:	eda080e7          	jalr	-294(ra) # ab4 <parseexec>
     be2:	84aa                	mv	s1,a0
  if(peek(ps, es, "|")){
     be4:	00001617          	auipc	a2,0x1
     be8:	dcc60613          	addi	a2,a2,-564 # 19b0 <malloc+0x1fa>
     bec:	85ce                	mv	a1,s3
     bee:	854a                	mv	a0,s2
     bf0:	00000097          	auipc	ra,0x0
     bf4:	d58080e7          	jalr	-680(ra) # 948 <peek>
     bf8:	e909                	bnez	a0,c0a <parsepipe+0x42>
}
     bfa:	8526                	mv	a0,s1
     bfc:	70a2                	ld	ra,40(sp)
     bfe:	7402                	ld	s0,32(sp)
     c00:	64e2                	ld	s1,24(sp)
     c02:	6942                	ld	s2,16(sp)
     c04:	69a2                	ld	s3,8(sp)
     c06:	6145                	addi	sp,sp,48
     c08:	8082                	ret
    gettoken(ps, es, 0, 0);
     c0a:	4681                	li	a3,0
     c0c:	4601                	li	a2,0
     c0e:	85ce                	mv	a1,s3
     c10:	854a                	mv	a0,s2
     c12:	00000097          	auipc	ra,0x0
     c16:	bea080e7          	jalr	-1046(ra) # 7fc <gettoken>
    cmd = pipecmd(cmd, parsepipe(ps, es));
     c1a:	85ce                	mv	a1,s3
     c1c:	854a                	mv	a0,s2
     c1e:	00000097          	auipc	ra,0x0
     c22:	faa080e7          	jalr	-86(ra) # bc8 <parsepipe>
     c26:	85aa                	mv	a1,a0
     c28:	8526                	mv	a0,s1
     c2a:	00000097          	auipc	ra,0x0
     c2e:	b0a080e7          	jalr	-1270(ra) # 734 <pipecmd>
     c32:	84aa                	mv	s1,a0
  return cmd;
     c34:	b7d9                	j	bfa <parsepipe+0x32>

0000000000000c36 <parseline>:
{
     c36:	7179                	addi	sp,sp,-48
     c38:	f406                	sd	ra,40(sp)
     c3a:	f022                	sd	s0,32(sp)
     c3c:	ec26                	sd	s1,24(sp)
     c3e:	e84a                	sd	s2,16(sp)
     c40:	e44e                	sd	s3,8(sp)
     c42:	e052                	sd	s4,0(sp)
     c44:	1800                	addi	s0,sp,48
     c46:	892a                	mv	s2,a0
     c48:	89ae                	mv	s3,a1
  cmd = parsepipe(ps, es);
     c4a:	00000097          	auipc	ra,0x0
     c4e:	f7e080e7          	jalr	-130(ra) # bc8 <parsepipe>
     c52:	84aa                	mv	s1,a0
  while(peek(ps, es, "&")){
     c54:	00001a17          	auipc	s4,0x1
     c58:	d64a0a13          	addi	s4,s4,-668 # 19b8 <malloc+0x202>
     c5c:	a839                	j	c7a <parseline+0x44>
    gettoken(ps, es, 0, 0);
     c5e:	4681                	li	a3,0
     c60:	4601                	li	a2,0
     c62:	85ce                	mv	a1,s3
     c64:	854a                	mv	a0,s2
     c66:	00000097          	auipc	ra,0x0
     c6a:	b96080e7          	jalr	-1130(ra) # 7fc <gettoken>
    cmd = backcmd(cmd);
     c6e:	8526                	mv	a0,s1
     c70:	00000097          	auipc	ra,0x0
     c74:	b50080e7          	jalr	-1200(ra) # 7c0 <backcmd>
     c78:	84aa                	mv	s1,a0
  while(peek(ps, es, "&")){
     c7a:	8652                	mv	a2,s4
     c7c:	85ce                	mv	a1,s3
     c7e:	854a                	mv	a0,s2
     c80:	00000097          	auipc	ra,0x0
     c84:	cc8080e7          	jalr	-824(ra) # 948 <peek>
     c88:	f979                	bnez	a0,c5e <parseline+0x28>
  if(peek(ps, es, ";")){
     c8a:	00001617          	auipc	a2,0x1
     c8e:	d3660613          	addi	a2,a2,-714 # 19c0 <malloc+0x20a>
     c92:	85ce                	mv	a1,s3
     c94:	854a                	mv	a0,s2
     c96:	00000097          	auipc	ra,0x0
     c9a:	cb2080e7          	jalr	-846(ra) # 948 <peek>
     c9e:	e911                	bnez	a0,cb2 <parseline+0x7c>
}
     ca0:	8526                	mv	a0,s1
     ca2:	70a2                	ld	ra,40(sp)
     ca4:	7402                	ld	s0,32(sp)
     ca6:	64e2                	ld	s1,24(sp)
     ca8:	6942                	ld	s2,16(sp)
     caa:	69a2                	ld	s3,8(sp)
     cac:	6a02                	ld	s4,0(sp)
     cae:	6145                	addi	sp,sp,48
     cb0:	8082                	ret
    gettoken(ps, es, 0, 0);
     cb2:	4681                	li	a3,0
     cb4:	4601                	li	a2,0
     cb6:	85ce                	mv	a1,s3
     cb8:	854a                	mv	a0,s2
     cba:	00000097          	auipc	ra,0x0
     cbe:	b42080e7          	jalr	-1214(ra) # 7fc <gettoken>
    cmd = listcmd(cmd, parseline(ps, es));
     cc2:	85ce                	mv	a1,s3
     cc4:	854a                	mv	a0,s2
     cc6:	00000097          	auipc	ra,0x0
     cca:	f70080e7          	jalr	-144(ra) # c36 <parseline>
     cce:	85aa                	mv	a1,a0
     cd0:	8526                	mv	a0,s1
     cd2:	00000097          	auipc	ra,0x0
     cd6:	aa8080e7          	jalr	-1368(ra) # 77a <listcmd>
     cda:	84aa                	mv	s1,a0
  return cmd;
     cdc:	b7d1                	j	ca0 <parseline+0x6a>

0000000000000cde <parseblock>:
{
     cde:	7179                	addi	sp,sp,-48
     ce0:	f406                	sd	ra,40(sp)
     ce2:	f022                	sd	s0,32(sp)
     ce4:	ec26                	sd	s1,24(sp)
     ce6:	e84a                	sd	s2,16(sp)
     ce8:	e44e                	sd	s3,8(sp)
     cea:	1800                	addi	s0,sp,48
     cec:	84aa                	mv	s1,a0
     cee:	892e                	mv	s2,a1
  if(!peek(ps, es, "("))
     cf0:	00001617          	auipc	a2,0x1
     cf4:	c9860613          	addi	a2,a2,-872 # 1988 <malloc+0x1d2>
     cf8:	00000097          	auipc	ra,0x0
     cfc:	c50080e7          	jalr	-944(ra) # 948 <peek>
     d00:	c12d                	beqz	a0,d62 <parseblock+0x84>
  gettoken(ps, es, 0, 0);
     d02:	4681                	li	a3,0
     d04:	4601                	li	a2,0
     d06:	85ca                	mv	a1,s2
     d08:	8526                	mv	a0,s1
     d0a:	00000097          	auipc	ra,0x0
     d0e:	af2080e7          	jalr	-1294(ra) # 7fc <gettoken>
  cmd = parseline(ps, es);
     d12:	85ca                	mv	a1,s2
     d14:	8526                	mv	a0,s1
     d16:	00000097          	auipc	ra,0x0
     d1a:	f20080e7          	jalr	-224(ra) # c36 <parseline>
     d1e:	89aa                	mv	s3,a0
  if(!peek(ps, es, ")"))
     d20:	00001617          	auipc	a2,0x1
     d24:	cb860613          	addi	a2,a2,-840 # 19d8 <malloc+0x222>
     d28:	85ca                	mv	a1,s2
     d2a:	8526                	mv	a0,s1
     d2c:	00000097          	auipc	ra,0x0
     d30:	c1c080e7          	jalr	-996(ra) # 948 <peek>
     d34:	cd1d                	beqz	a0,d72 <parseblock+0x94>
  gettoken(ps, es, 0, 0);
     d36:	4681                	li	a3,0
     d38:	4601                	li	a2,0
     d3a:	85ca                	mv	a1,s2
     d3c:	8526                	mv	a0,s1
     d3e:	00000097          	auipc	ra,0x0
     d42:	abe080e7          	jalr	-1346(ra) # 7fc <gettoken>
  cmd = parseredirs(cmd, ps, es);
     d46:	864a                	mv	a2,s2
     d48:	85a6                	mv	a1,s1
     d4a:	854e                	mv	a0,s3
     d4c:	00000097          	auipc	ra,0x0
     d50:	c68080e7          	jalr	-920(ra) # 9b4 <parseredirs>
}
     d54:	70a2                	ld	ra,40(sp)
     d56:	7402                	ld	s0,32(sp)
     d58:	64e2                	ld	s1,24(sp)
     d5a:	6942                	ld	s2,16(sp)
     d5c:	69a2                	ld	s3,8(sp)
     d5e:	6145                	addi	sp,sp,48
     d60:	8082                	ret
    panic("parseblock");
     d62:	00001517          	auipc	a0,0x1
     d66:	c6650513          	addi	a0,a0,-922 # 19c8 <malloc+0x212>
     d6a:	fffff097          	auipc	ra,0xfffff
     d6e:	672080e7          	jalr	1650(ra) # 3dc <panic>
    panic("syntax - missing )");
     d72:	00001517          	auipc	a0,0x1
     d76:	c6e50513          	addi	a0,a0,-914 # 19e0 <malloc+0x22a>
     d7a:	fffff097          	auipc	ra,0xfffff
     d7e:	662080e7          	jalr	1634(ra) # 3dc <panic>

0000000000000d82 <nulterminate>:

// NUL-terminate all the counted strings.
struct cmd*
nulterminate(struct cmd *cmd)
{
     d82:	1101                	addi	sp,sp,-32
     d84:	ec06                	sd	ra,24(sp)
     d86:	e822                	sd	s0,16(sp)
     d88:	e426                	sd	s1,8(sp)
     d8a:	1000                	addi	s0,sp,32
     d8c:	84aa                	mv	s1,a0
  struct execcmd *ecmd;
  struct listcmd *lcmd;
  struct pipecmd *pcmd;
  struct redircmd *rcmd;

  if(cmd == 0)
     d8e:	c521                	beqz	a0,dd6 <nulterminate+0x54>
    return 0;

  switch(cmd->type){
     d90:	4118                	lw	a4,0(a0)
     d92:	4795                	li	a5,5
     d94:	04e7e163          	bltu	a5,a4,dd6 <nulterminate+0x54>
     d98:	00056783          	lwu	a5,0(a0)
     d9c:	078a                	slli	a5,a5,0x2
     d9e:	00001717          	auipc	a4,0x1
     da2:	cea70713          	addi	a4,a4,-790 # 1a88 <malloc+0x2d2>
     da6:	97ba                	add	a5,a5,a4
     da8:	439c                	lw	a5,0(a5)
     daa:	97ba                	add	a5,a5,a4
     dac:	8782                	jr	a5
  case EXEC:
    ecmd = (struct execcmd*)cmd;
    for(i=0; ecmd->argv[i]; i++)
     dae:	651c                	ld	a5,8(a0)
     db0:	c39d                	beqz	a5,dd6 <nulterminate+0x54>
     db2:	01050793          	addi	a5,a0,16
      *ecmd->eargv[i] = 0;
     db6:	67b8                	ld	a4,72(a5)
     db8:	00070023          	sb	zero,0(a4)
    for(i=0; ecmd->argv[i]; i++)
     dbc:	07a1                	addi	a5,a5,8
     dbe:	ff87b703          	ld	a4,-8(a5)
     dc2:	fb75                	bnez	a4,db6 <nulterminate+0x34>
     dc4:	a809                	j	dd6 <nulterminate+0x54>
    break;

  case REDIR:
    rcmd = (struct redircmd*)cmd;
    nulterminate(rcmd->cmd);
     dc6:	6508                	ld	a0,8(a0)
     dc8:	00000097          	auipc	ra,0x0
     dcc:	fba080e7          	jalr	-70(ra) # d82 <nulterminate>
    *rcmd->efile = 0;
     dd0:	6c9c                	ld	a5,24(s1)
     dd2:	00078023          	sb	zero,0(a5)
    bcmd = (struct backcmd*)cmd;
    nulterminate(bcmd->cmd);
    break;
  }
  return cmd;
     dd6:	8526                	mv	a0,s1
     dd8:	60e2                	ld	ra,24(sp)
     dda:	6442                	ld	s0,16(sp)
     ddc:	64a2                	ld	s1,8(sp)
     dde:	6105                	addi	sp,sp,32
     de0:	8082                	ret
    nulterminate(pcmd->left);
     de2:	6508                	ld	a0,8(a0)
     de4:	00000097          	auipc	ra,0x0
     de8:	f9e080e7          	jalr	-98(ra) # d82 <nulterminate>
    nulterminate(pcmd->right);
     dec:	6888                	ld	a0,16(s1)
     dee:	00000097          	auipc	ra,0x0
     df2:	f94080e7          	jalr	-108(ra) # d82 <nulterminate>
    break;
     df6:	b7c5                	j	dd6 <nulterminate+0x54>
    nulterminate(lcmd->left);
     df8:	6508                	ld	a0,8(a0)
     dfa:	00000097          	auipc	ra,0x0
     dfe:	f88080e7          	jalr	-120(ra) # d82 <nulterminate>
    nulterminate(lcmd->right);
     e02:	6888                	ld	a0,16(s1)
     e04:	00000097          	auipc	ra,0x0
     e08:	f7e080e7          	jalr	-130(ra) # d82 <nulterminate>
    break;
     e0c:	b7e9                	j	dd6 <nulterminate+0x54>
    nulterminate(bcmd->cmd);
     e0e:	6508                	ld	a0,8(a0)
     e10:	00000097          	auipc	ra,0x0
     e14:	f72080e7          	jalr	-142(ra) # d82 <nulterminate>
    break;
     e18:	bf7d                	j	dd6 <nulterminate+0x54>

0000000000000e1a <parsecmd>:
{
     e1a:	7139                	addi	sp,sp,-64
     e1c:	fc06                	sd	ra,56(sp)
     e1e:	f822                	sd	s0,48(sp)
     e20:	f426                	sd	s1,40(sp)
     e22:	f04a                	sd	s2,32(sp)
     e24:	ec4e                	sd	s3,24(sp)
     e26:	0080                	addi	s0,sp,64
     e28:	fca43423          	sd	a0,-56(s0)
  es = s + strlen(s);
     e2c:	84aa                	mv	s1,a0
     e2e:	00000097          	auipc	ra,0x0
     e32:	2e0080e7          	jalr	736(ra) # 110e <strlen>
     e36:	1502                	slli	a0,a0,0x20
     e38:	9101                	srli	a0,a0,0x20
     e3a:	94aa                	add	s1,s1,a0
  cmd = parseline(&s, es);
     e3c:	85a6                	mv	a1,s1
     e3e:	fc840913          	addi	s2,s0,-56
     e42:	854a                	mv	a0,s2
     e44:	00000097          	auipc	ra,0x0
     e48:	df2080e7          	jalr	-526(ra) # c36 <parseline>
     e4c:	89aa                	mv	s3,a0
  peek(&s, es, "");
     e4e:	00001617          	auipc	a2,0x1
     e52:	c0260613          	addi	a2,a2,-1022 # 1a50 <malloc+0x29a>
     e56:	85a6                	mv	a1,s1
     e58:	854a                	mv	a0,s2
     e5a:	00000097          	auipc	ra,0x0
     e5e:	aee080e7          	jalr	-1298(ra) # 948 <peek>
  if(s != es){
     e62:	fc843603          	ld	a2,-56(s0)
     e66:	00961f63          	bne	a2,s1,e84 <parsecmd+0x6a>
  nulterminate(cmd);
     e6a:	854e                	mv	a0,s3
     e6c:	00000097          	auipc	ra,0x0
     e70:	f16080e7          	jalr	-234(ra) # d82 <nulterminate>
}
     e74:	854e                	mv	a0,s3
     e76:	70e2                	ld	ra,56(sp)
     e78:	7442                	ld	s0,48(sp)
     e7a:	74a2                	ld	s1,40(sp)
     e7c:	7902                	ld	s2,32(sp)
     e7e:	69e2                	ld	s3,24(sp)
     e80:	6121                	addi	sp,sp,64
     e82:	8082                	ret
    fprintf(2, "leftovers: %s\n", s);
     e84:	00001597          	auipc	a1,0x1
     e88:	b7458593          	addi	a1,a1,-1164 # 19f8 <malloc+0x242>
     e8c:	4509                	li	a0,2
     e8e:	00001097          	auipc	ra,0x1
     e92:	842080e7          	jalr	-1982(ra) # 16d0 <fprintf>
    panic("syntax");
     e96:	00001517          	auipc	a0,0x1
     e9a:	afa50513          	addi	a0,a0,-1286 # 1990 <malloc+0x1da>
     e9e:	fffff097          	auipc	ra,0xfffff
     ea2:	53e080e7          	jalr	1342(ra) # 3dc <panic>

0000000000000ea6 <main>:
{
     ea6:	715d                	addi	sp,sp,-80
     ea8:	e486                	sd	ra,72(sp)
     eaa:	e0a2                	sd	s0,64(sp)
     eac:	fc26                	sd	s1,56(sp)
     eae:	f84a                	sd	s2,48(sp)
     eb0:	f44e                	sd	s3,40(sp)
     eb2:	f052                	sd	s4,32(sp)
     eb4:	ec56                	sd	s5,24(sp)
     eb6:	e85a                	sd	s6,16(sp)
     eb8:	e45e                	sd	s7,8(sp)
     eba:	0880                	addi	s0,sp,80
  while((fd = dev(O_RDWR, 1, 0)) >= 0){
     ebc:	4601                	li	a2,0
     ebe:	4585                	li	a1,1
     ec0:	4509                	li	a0,2
     ec2:	00000097          	auipc	ra,0x0
     ec6:	522080e7          	jalr	1314(ra) # 13e4 <dev>
     eca:	00054963          	bltz	a0,edc <main+0x36>
    if(fd >= 3){
     ece:	4789                	li	a5,2
     ed0:	fea7d6e3          	bge	a5,a0,ebc <main+0x16>
      close(fd);
     ed4:	00000097          	auipc	ra,0x0
     ed8:	4a6080e7          	jalr	1190(ra) # 137a <close>
  strcpy(envs[nenv].name, "SHELL");
     edc:	00001497          	auipc	s1,0x1
     ee0:	52c48493          	addi	s1,s1,1324 # 2408 <nenv>
     ee4:	4088                	lw	a0,0(s1)
     ee6:	051e                	slli	a0,a0,0x7
     ee8:	00001917          	auipc	s2,0x1
     eec:	61090913          	addi	s2,s2,1552 # 24f8 <envs>
     ef0:	00001597          	auipc	a1,0x1
     ef4:	b1858593          	addi	a1,a1,-1256 # 1a08 <malloc+0x252>
     ef8:	954a                	add	a0,a0,s2
     efa:	00000097          	auipc	ra,0x0
     efe:	19e080e7          	jalr	414(ra) # 1098 <strcpy>
  strcpy(envs[nenv].value, "/bin");
     f02:	4088                	lw	a0,0(s1)
     f04:	051e                	slli	a0,a0,0x7
     f06:	02050513          	addi	a0,a0,32
     f0a:	00001597          	auipc	a1,0x1
     f0e:	b0658593          	addi	a1,a1,-1274 # 1a10 <malloc+0x25a>
     f12:	954a                	add	a0,a0,s2
     f14:	00000097          	auipc	ra,0x0
     f18:	184080e7          	jalr	388(ra) # 1098 <strcpy>
  nenv++;
     f1c:	409c                	lw	a5,0(s1)
     f1e:	2785                	addiw	a5,a5,1
     f20:	c09c                	sw	a5,0(s1)
  getcwd(mycwd,sizeof(mycwd));
     f22:	08000593          	li	a1,128
     f26:	00001517          	auipc	a0,0x1
     f2a:	4ea50513          	addi	a0,a0,1258 # 2410 <mycwd>
     f2e:	00000097          	auipc	ra,0x0
     f32:	4c6080e7          	jalr	1222(ra) # 13f4 <getcwd>
  while(getcmd(buf, sizeof(buf)) >= 0){
     f36:	00001917          	auipc	s2,0x1
     f3a:	55a90913          	addi	s2,s2,1370 # 2490 <buf.0>
    replace(buf);
     f3e:	89a6                	mv	s3,s1
    if(buf[0] == 'c' && buf[1] == 'd' && buf[2] == ' '){
     f40:	06300a13          	li	s4,99
      else if(!strcmp(ecmd->argv[0], "export"))
     f44:	00001a97          	auipc	s5,0x1
     f48:	ae4a8a93          	addi	s5,s5,-1308 # 1a28 <malloc+0x272>
          fprintf(2, "Usage: export [-p] [NAME=VALUE]\n");
     f4c:	00001b97          	auipc	s7,0x1
     f50:	ae4b8b93          	addi	s7,s7,-1308 # 1a30 <malloc+0x27a>
    if(buf[0] == 'c' && buf[1] == 'd' && buf[2] == ' '){
     f54:	02000b13          	li	s6,32
  while(getcmd(buf, sizeof(buf)) >= 0){
     f58:	a861                	j	ff0 <main+0x14a>
    if(buf[0] == 'c' && buf[1] == 'd' && buf[2] == ' '){
     f5a:	08a9c783          	lbu	a5,138(s3)
     f5e:	0d679163          	bne	a5,s6,1020 <main+0x17a>
      buf[strlen(buf)-1] = 0;  // chop \n
     f62:	00001517          	auipc	a0,0x1
     f66:	52e50513          	addi	a0,a0,1326 # 2490 <buf.0>
     f6a:	00000097          	auipc	ra,0x0
     f6e:	1a4080e7          	jalr	420(ra) # 110e <strlen>
     f72:	fff5079b          	addiw	a5,a0,-1
     f76:	1782                	slli	a5,a5,0x20
     f78:	9381                	srli	a5,a5,0x20
     f7a:	00001717          	auipc	a4,0x1
     f7e:	48e70713          	addi	a4,a4,1166 # 2408 <nenv>
     f82:	97ba                	add	a5,a5,a4
     f84:	08078423          	sb	zero,136(a5)
      if(chdir(buf+3) < 0)
     f88:	00001517          	auipc	a0,0x1
     f8c:	50b50513          	addi	a0,a0,1291 # 2493 <buf.0+0x3>
     f90:	00000097          	auipc	ra,0x0
     f94:	41a080e7          	jalr	1050(ra) # 13aa <chdir>
     f98:	00054d63          	bltz	a0,fb2 <main+0x10c>
      getcwd(mycwd,sizeof(mycwd));
     f9c:	08000593          	li	a1,128
     fa0:	00001517          	auipc	a0,0x1
     fa4:	47050513          	addi	a0,a0,1136 # 2410 <mycwd>
     fa8:	00000097          	auipc	ra,0x0
     fac:	44c080e7          	jalr	1100(ra) # 13f4 <getcwd>
     fb0:	a081                	j	ff0 <main+0x14a>
        fprintf(2, "cannot cd %s\n", buf+3);
     fb2:	00001617          	auipc	a2,0x1
     fb6:	4e160613          	addi	a2,a2,1249 # 2493 <buf.0+0x3>
     fba:	00001597          	auipc	a1,0x1
     fbe:	a5e58593          	addi	a1,a1,-1442 # 1a18 <malloc+0x262>
     fc2:	4509                	li	a0,2
     fc4:	00000097          	auipc	ra,0x0
     fc8:	70c080e7          	jalr	1804(ra) # 16d0 <fprintf>
     fcc:	bfc1                	j	f9c <main+0xf6>
        free(cmd);
     fce:	8526                	mv	a0,s1
     fd0:	00000097          	auipc	ra,0x0
     fd4:	764080e7          	jalr	1892(ra) # 1734 <free>
        continue;
     fd8:	a821                	j	ff0 <main+0x14a>
          fprintf(2, "Usage: export [-p] [NAME=VALUE]\n");
     fda:	85de                	mv	a1,s7
     fdc:	4509                	li	a0,2
     fde:	00000097          	auipc	ra,0x0
     fe2:	6f2080e7          	jalr	1778(ra) # 16d0 <fprintf>
        free(cmd);
     fe6:	8526                	mv	a0,s1
     fe8:	00000097          	auipc	ra,0x0
     fec:	74c080e7          	jalr	1868(ra) # 1734 <free>
  while(getcmd(buf, sizeof(buf)) >= 0){
     ff0:	06400593          	li	a1,100
     ff4:	854a                	mv	a0,s2
     ff6:	fffff097          	auipc	ra,0xfffff
     ffa:	38a080e7          	jalr	906(ra) # 380 <getcmd>
     ffe:	08054863          	bltz	a0,108e <main+0x1e8>
    replace(buf);
    1002:	854a                	mv	a0,s2
    1004:	fffff097          	auipc	ra,0xfffff
    1008:	21e080e7          	jalr	542(ra) # 222 <replace>
    if(buf[0] == 'c' && buf[1] == 'd' && buf[2] == ' '){
    100c:	0889c783          	lbu	a5,136(s3)
    1010:	01479863          	bne	a5,s4,1020 <main+0x17a>
    1014:	0899c703          	lbu	a4,137(s3)
    1018:	06400793          	li	a5,100
    101c:	f2f70fe3          	beq	a4,a5,f5a <main+0xb4>
      struct cmd *cmd = parsecmd(buf);
    1020:	854a                	mv	a0,s2
    1022:	00000097          	auipc	ra,0x0
    1026:	df8080e7          	jalr	-520(ra) # e1a <parsecmd>
    102a:	84aa                	mv	s1,a0
      if(ecmd->argv[0] == 0) {
    102c:	6508                	ld	a0,8(a0)
    102e:	d145                	beqz	a0,fce <main+0x128>
      else if(!strcmp(ecmd->argv[0], "export"))
    1030:	85d6                	mv	a1,s5
    1032:	00000097          	auipc	ra,0x0
    1036:	0b0080e7          	jalr	176(ra) # 10e2 <strcmp>
    103a:	e50d                	bnez	a0,1064 <main+0x1be>
        if(ecmd->argv[1] == NULL)
    103c:	689c                	ld	a5,16(s1)
    103e:	dfd1                	beqz	a5,fda <main+0x134>
        else if(export(ecmd->argv) < 0)
    1040:	00848513          	addi	a0,s1,8
    1044:	fffff097          	auipc	ra,0xfffff
    1048:	034080e7          	jalr	52(ra) # 78 <export>
    104c:	f8055de3          	bgez	a0,fe6 <main+0x140>
          fprintf(2, "export failed\n");
    1050:	00001597          	auipc	a1,0x1
    1054:	a0858593          	addi	a1,a1,-1528 # 1a58 <malloc+0x2a2>
    1058:	4509                	li	a0,2
    105a:	00000097          	auipc	ra,0x0
    105e:	676080e7          	jalr	1654(ra) # 16d0 <fprintf>
    1062:	b751                	j	fe6 <main+0x140>
      else if(fork1() == 0) 
    1064:	fffff097          	auipc	ra,0xfffff
    1068:	39e080e7          	jalr	926(ra) # 402 <fork1>
    106c:	cd01                	beqz	a0,1084 <main+0x1de>
      wait(0);
    106e:	4501                	li	a0,0
    1070:	00000097          	auipc	ra,0x0
    1074:	2e8080e7          	jalr	744(ra) # 1358 <wait>
      free(cmd);
    1078:	8526                	mv	a0,s1
    107a:	00000097          	auipc	ra,0x0
    107e:	6ba080e7          	jalr	1722(ra) # 1734 <free>
    1082:	b7bd                	j	ff0 <main+0x14a>
        runcmd(cmd);
    1084:	8526                	mv	a0,s1
    1086:	fffff097          	auipc	ra,0xfffff
    108a:	3aa080e7          	jalr	938(ra) # 430 <runcmd>
  exit(0);
    108e:	4501                	li	a0,0
    1090:	00000097          	auipc	ra,0x0
    1094:	2c0080e7          	jalr	704(ra) # 1350 <exit>

0000000000001098 <strcpy>:
#include "kernel/include/fcntl.h"
#include "xv6-user/user.h"

char*
strcpy(char *s, const char *t)
{
    1098:	1141                	addi	sp,sp,-16
    109a:	e422                	sd	s0,8(sp)
    109c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
    109e:	87aa                	mv	a5,a0
    10a0:	0585                	addi	a1,a1,1
    10a2:	0785                	addi	a5,a5,1
    10a4:	fff5c703          	lbu	a4,-1(a1)
    10a8:	fee78fa3          	sb	a4,-1(a5)
    10ac:	fb75                	bnez	a4,10a0 <strcpy+0x8>
    ;
  return os;
}
    10ae:	6422                	ld	s0,8(sp)
    10b0:	0141                	addi	sp,sp,16
    10b2:	8082                	ret

00000000000010b4 <strcat>:

char*
strcat(char *s, const char *t)
{
    10b4:	1141                	addi	sp,sp,-16
    10b6:	e422                	sd	s0,8(sp)
    10b8:	0800                	addi	s0,sp,16
  char *os = s;
  while(*s)
    10ba:	00054783          	lbu	a5,0(a0)
    10be:	c385                	beqz	a5,10de <strcat+0x2a>
    10c0:	87aa                	mv	a5,a0
    s++;
    10c2:	0785                	addi	a5,a5,1
  while(*s)
    10c4:	0007c703          	lbu	a4,0(a5)
    10c8:	ff6d                	bnez	a4,10c2 <strcat+0xe>
  while((*s++ = *t++))
    10ca:	0585                	addi	a1,a1,1
    10cc:	0785                	addi	a5,a5,1
    10ce:	fff5c703          	lbu	a4,-1(a1)
    10d2:	fee78fa3          	sb	a4,-1(a5)
    10d6:	fb75                	bnez	a4,10ca <strcat+0x16>
    ;
  return os;
}
    10d8:	6422                	ld	s0,8(sp)
    10da:	0141                	addi	sp,sp,16
    10dc:	8082                	ret
  while(*s)
    10de:	87aa                	mv	a5,a0
    10e0:	b7ed                	j	10ca <strcat+0x16>

00000000000010e2 <strcmp>:


int
strcmp(const char *p, const char *q)
{
    10e2:	1141                	addi	sp,sp,-16
    10e4:	e422                	sd	s0,8(sp)
    10e6:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
    10e8:	00054783          	lbu	a5,0(a0)
    10ec:	cb91                	beqz	a5,1100 <strcmp+0x1e>
    10ee:	0005c703          	lbu	a4,0(a1)
    10f2:	00f71763          	bne	a4,a5,1100 <strcmp+0x1e>
    p++, q++;
    10f6:	0505                	addi	a0,a0,1
    10f8:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
    10fa:	00054783          	lbu	a5,0(a0)
    10fe:	fbe5                	bnez	a5,10ee <strcmp+0xc>
  return (uchar)*p - (uchar)*q;
    1100:	0005c503          	lbu	a0,0(a1)
}
    1104:	40a7853b          	subw	a0,a5,a0
    1108:	6422                	ld	s0,8(sp)
    110a:	0141                	addi	sp,sp,16
    110c:	8082                	ret

000000000000110e <strlen>:

uint
strlen(const char *s)
{
    110e:	1141                	addi	sp,sp,-16
    1110:	e422                	sd	s0,8(sp)
    1112:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    1114:	00054783          	lbu	a5,0(a0)
    1118:	cf91                	beqz	a5,1134 <strlen+0x26>
    111a:	0505                	addi	a0,a0,1
    111c:	87aa                	mv	a5,a0
    111e:	86be                	mv	a3,a5
    1120:	0785                	addi	a5,a5,1
    1122:	fff7c703          	lbu	a4,-1(a5)
    1126:	ff65                	bnez	a4,111e <strlen+0x10>
    1128:	40a6853b          	subw	a0,a3,a0
    112c:	2505                	addiw	a0,a0,1
    ;
  return n;
}
    112e:	6422                	ld	s0,8(sp)
    1130:	0141                	addi	sp,sp,16
    1132:	8082                	ret
  for(n = 0; s[n]; n++)
    1134:	4501                	li	a0,0
    1136:	bfe5                	j	112e <strlen+0x20>

0000000000001138 <memset>:

void*
memset(void *dst, int c, uint n)
{
    1138:	1141                	addi	sp,sp,-16
    113a:	e422                	sd	s0,8(sp)
    113c:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    113e:	ca19                	beqz	a2,1154 <memset+0x1c>
    1140:	87aa                	mv	a5,a0
    1142:	1602                	slli	a2,a2,0x20
    1144:	9201                	srli	a2,a2,0x20
    1146:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    114a:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    114e:	0785                	addi	a5,a5,1
    1150:	fee79de3          	bne	a5,a4,114a <memset+0x12>
  }
  return dst;
}
    1154:	6422                	ld	s0,8(sp)
    1156:	0141                	addi	sp,sp,16
    1158:	8082                	ret

000000000000115a <strchr>:

char*
strchr(const char *s, char c)
{
    115a:	1141                	addi	sp,sp,-16
    115c:	e422                	sd	s0,8(sp)
    115e:	0800                	addi	s0,sp,16
  for(; *s; s++)
    1160:	00054783          	lbu	a5,0(a0)
    1164:	cb99                	beqz	a5,117a <strchr+0x20>
    if(*s == c)
    1166:	00f58763          	beq	a1,a5,1174 <strchr+0x1a>
  for(; *s; s++)
    116a:	0505                	addi	a0,a0,1
    116c:	00054783          	lbu	a5,0(a0)
    1170:	fbfd                	bnez	a5,1166 <strchr+0xc>
      return (char*)s;
  return 0;
    1172:	4501                	li	a0,0
}
    1174:	6422                	ld	s0,8(sp)
    1176:	0141                	addi	sp,sp,16
    1178:	8082                	ret
  return 0;
    117a:	4501                	li	a0,0
    117c:	bfe5                	j	1174 <strchr+0x1a>

000000000000117e <gets>:

char*
gets(char *buf, int max)
{
    117e:	711d                	addi	sp,sp,-96
    1180:	ec86                	sd	ra,88(sp)
    1182:	e8a2                	sd	s0,80(sp)
    1184:	e4a6                	sd	s1,72(sp)
    1186:	e0ca                	sd	s2,64(sp)
    1188:	fc4e                	sd	s3,56(sp)
    118a:	f852                	sd	s4,48(sp)
    118c:	f456                	sd	s5,40(sp)
    118e:	f05a                	sd	s6,32(sp)
    1190:	ec5e                	sd	s7,24(sp)
    1192:	e862                	sd	s8,16(sp)
    1194:	1080                	addi	s0,sp,96
    1196:	8baa                	mv	s7,a0
    1198:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    119a:	892a                	mv	s2,a0
    119c:	4481                	li	s1,0
    cc = read(0, &c, 1);
    119e:	faf40a93          	addi	s5,s0,-81
    if(cc < 1)
      break;
    buf[i++] = c;
    if(c == '\n' || c == '\r')
    11a2:	4b29                	li	s6,10
    11a4:	4c35                	li	s8,13
  for(i=0; i+1 < max; ){
    11a6:	89a6                	mv	s3,s1
    11a8:	2485                	addiw	s1,s1,1
    11aa:	0344d763          	bge	s1,s4,11d8 <gets+0x5a>
    cc = read(0, &c, 1);
    11ae:	4605                	li	a2,1
    11b0:	85d6                	mv	a1,s5
    11b2:	4501                	li	a0,0
    11b4:	00000097          	auipc	ra,0x0
    11b8:	1b4080e7          	jalr	436(ra) # 1368 <read>
    if(cc < 1)
    11bc:	00a05e63          	blez	a0,11d8 <gets+0x5a>
    buf[i++] = c;
    11c0:	faf44783          	lbu	a5,-81(s0)
    11c4:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
    11c8:	01678763          	beq	a5,s6,11d6 <gets+0x58>
    11cc:	0905                	addi	s2,s2,1
    11ce:	fd879ce3          	bne	a5,s8,11a6 <gets+0x28>
    buf[i++] = c;
    11d2:	89a6                	mv	s3,s1
    11d4:	a011                	j	11d8 <gets+0x5a>
    11d6:	89a6                	mv	s3,s1
      break;
  }
  buf[i] = '\0';
    11d8:	99de                	add	s3,s3,s7
    11da:	00098023          	sb	zero,0(s3)
  return buf;
}
    11de:	855e                	mv	a0,s7
    11e0:	60e6                	ld	ra,88(sp)
    11e2:	6446                	ld	s0,80(sp)
    11e4:	64a6                	ld	s1,72(sp)
    11e6:	6906                	ld	s2,64(sp)
    11e8:	79e2                	ld	s3,56(sp)
    11ea:	7a42                	ld	s4,48(sp)
    11ec:	7aa2                	ld	s5,40(sp)
    11ee:	7b02                	ld	s6,32(sp)
    11f0:	6be2                	ld	s7,24(sp)
    11f2:	6c42                	ld	s8,16(sp)
    11f4:	6125                	addi	sp,sp,96
    11f6:	8082                	ret

00000000000011f8 <stat>:

int
stat(const char *n, struct stat *st)
{
    11f8:	1101                	addi	sp,sp,-32
    11fa:	ec06                	sd	ra,24(sp)
    11fc:	e822                	sd	s0,16(sp)
    11fe:	e04a                	sd	s2,0(sp)
    1200:	1000                	addi	s0,sp,32
    1202:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
    1204:	4581                	li	a1,0
    1206:	00000097          	auipc	ra,0x0
    120a:	18c080e7          	jalr	396(ra) # 1392 <open>
  if(fd < 0)
    120e:	02054663          	bltz	a0,123a <stat+0x42>
    1212:	e426                	sd	s1,8(sp)
    1214:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
    1216:	85ca                	mv	a1,s2
    1218:	00000097          	auipc	ra,0x0
    121c:	182080e7          	jalr	386(ra) # 139a <fstat>
    1220:	892a                	mv	s2,a0
  close(fd);
    1222:	8526                	mv	a0,s1
    1224:	00000097          	auipc	ra,0x0
    1228:	156080e7          	jalr	342(ra) # 137a <close>
  return r;
    122c:	64a2                	ld	s1,8(sp)
}
    122e:	854a                	mv	a0,s2
    1230:	60e2                	ld	ra,24(sp)
    1232:	6442                	ld	s0,16(sp)
    1234:	6902                	ld	s2,0(sp)
    1236:	6105                	addi	sp,sp,32
    1238:	8082                	ret
    return -1;
    123a:	597d                	li	s2,-1
    123c:	bfcd                	j	122e <stat+0x36>

000000000000123e <atoi>:

int
atoi(const char *s)
{
    123e:	1141                	addi	sp,sp,-16
    1240:	e422                	sd	s0,8(sp)
    1242:	0800                	addi	s0,sp,16
  int n;
  int neg = 1;
  if (*s == '-') {
    1244:	00054703          	lbu	a4,0(a0)
    1248:	02d00793          	li	a5,45
  int neg = 1;
    124c:	4585                	li	a1,1
  if (*s == '-') {
    124e:	04f70363          	beq	a4,a5,1294 <atoi+0x56>
    s++;
    neg = -1;
  }
  n = 0;
  while('0' <= *s && *s <= '9')
    1252:	00054703          	lbu	a4,0(a0)
    1256:	fd07079b          	addiw	a5,a4,-48
    125a:	0ff7f793          	zext.b	a5,a5
    125e:	46a5                	li	a3,9
    1260:	02f6ed63          	bltu	a3,a5,129a <atoi+0x5c>
  n = 0;
    1264:	4681                	li	a3,0
  while('0' <= *s && *s <= '9')
    1266:	4625                	li	a2,9
    n = n*10 + *s++ - '0';
    1268:	0505                	addi	a0,a0,1
    126a:	0026979b          	slliw	a5,a3,0x2
    126e:	9fb5                	addw	a5,a5,a3
    1270:	0017979b          	slliw	a5,a5,0x1
    1274:	9fb9                	addw	a5,a5,a4
    1276:	fd07869b          	addiw	a3,a5,-48
  while('0' <= *s && *s <= '9')
    127a:	00054703          	lbu	a4,0(a0)
    127e:	fd07079b          	addiw	a5,a4,-48
    1282:	0ff7f793          	zext.b	a5,a5
    1286:	fef671e3          	bgeu	a2,a5,1268 <atoi+0x2a>
  return n * neg;
}
    128a:	02d5853b          	mulw	a0,a1,a3
    128e:	6422                	ld	s0,8(sp)
    1290:	0141                	addi	sp,sp,16
    1292:	8082                	ret
    s++;
    1294:	0505                	addi	a0,a0,1
    neg = -1;
    1296:	55fd                	li	a1,-1
    1298:	bf6d                	j	1252 <atoi+0x14>
  n = 0;
    129a:	4681                	li	a3,0
    129c:	b7fd                	j	128a <atoi+0x4c>

000000000000129e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
    129e:	1141                	addi	sp,sp,-16
    12a0:	e422                	sd	s0,8(sp)
    12a2:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
    12a4:	02b57463          	bgeu	a0,a1,12cc <memmove+0x2e>
    while(n-- > 0)
    12a8:	00c05f63          	blez	a2,12c6 <memmove+0x28>
    12ac:	1602                	slli	a2,a2,0x20
    12ae:	9201                	srli	a2,a2,0x20
    12b0:	00c507b3          	add	a5,a0,a2
  dst = vdst;
    12b4:	872a                	mv	a4,a0
      *dst++ = *src++;
    12b6:	0585                	addi	a1,a1,1
    12b8:	0705                	addi	a4,a4,1
    12ba:	fff5c683          	lbu	a3,-1(a1)
    12be:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
    12c2:	fef71ae3          	bne	a4,a5,12b6 <memmove+0x18>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
    12c6:	6422                	ld	s0,8(sp)
    12c8:	0141                	addi	sp,sp,16
    12ca:	8082                	ret
    dst += n;
    12cc:	00c50733          	add	a4,a0,a2
    src += n;
    12d0:	95b2                	add	a1,a1,a2
    while(n-- > 0)
    12d2:	fec05ae3          	blez	a2,12c6 <memmove+0x28>
    12d6:	fff6079b          	addiw	a5,a2,-1
    12da:	1782                	slli	a5,a5,0x20
    12dc:	9381                	srli	a5,a5,0x20
    12de:	fff7c793          	not	a5,a5
    12e2:	97ba                	add	a5,a5,a4
      *--dst = *--src;
    12e4:	15fd                	addi	a1,a1,-1
    12e6:	177d                	addi	a4,a4,-1
    12e8:	0005c683          	lbu	a3,0(a1)
    12ec:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
    12f0:	fee79ae3          	bne	a5,a4,12e4 <memmove+0x46>
    12f4:	bfc9                	j	12c6 <memmove+0x28>

00000000000012f6 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
    12f6:	1141                	addi	sp,sp,-16
    12f8:	e422                	sd	s0,8(sp)
    12fa:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
    12fc:	ca05                	beqz	a2,132c <memcmp+0x36>
    12fe:	fff6069b          	addiw	a3,a2,-1
    1302:	1682                	slli	a3,a3,0x20
    1304:	9281                	srli	a3,a3,0x20
    1306:	0685                	addi	a3,a3,1
    1308:	96aa                	add	a3,a3,a0
    if (*p1 != *p2) {
    130a:	00054783          	lbu	a5,0(a0)
    130e:	0005c703          	lbu	a4,0(a1)
    1312:	00e79863          	bne	a5,a4,1322 <memcmp+0x2c>
      return *p1 - *p2;
    }
    p1++;
    1316:	0505                	addi	a0,a0,1
    p2++;
    1318:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    131a:	fed518e3          	bne	a0,a3,130a <memcmp+0x14>
  }
  return 0;
    131e:	4501                	li	a0,0
    1320:	a019                	j	1326 <memcmp+0x30>
      return *p1 - *p2;
    1322:	40e7853b          	subw	a0,a5,a4
}
    1326:	6422                	ld	s0,8(sp)
    1328:	0141                	addi	sp,sp,16
    132a:	8082                	ret
  return 0;
    132c:	4501                	li	a0,0
    132e:	bfe5                	j	1326 <memcmp+0x30>

0000000000001330 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
    1330:	1141                	addi	sp,sp,-16
    1332:	e406                	sd	ra,8(sp)
    1334:	e022                	sd	s0,0(sp)
    1336:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    1338:	00000097          	auipc	ra,0x0
    133c:	f66080e7          	jalr	-154(ra) # 129e <memmove>
}
    1340:	60a2                	ld	ra,8(sp)
    1342:	6402                	ld	s0,0(sp)
    1344:	0141                	addi	sp,sp,16
    1346:	8082                	ret

0000000000001348 <fork>:
# generated by usys.pl - do not edit
#include "kernel/include/sysnum.h"
.global fork
fork:
 li a7, SYS_fork
    1348:	4885                	li	a7,1
 ecall
    134a:	00000073          	ecall
 ret
    134e:	8082                	ret

0000000000001350 <exit>:
.global exit
exit:
 li a7, SYS_exit
    1350:	4889                	li	a7,2
 ecall
    1352:	00000073          	ecall
 ret
    1356:	8082                	ret

0000000000001358 <wait>:
.global wait
wait:
 li a7, SYS_wait
    1358:	488d                	li	a7,3
 ecall
    135a:	00000073          	ecall
 ret
    135e:	8082                	ret

0000000000001360 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
    1360:	4891                	li	a7,4
 ecall
    1362:	00000073          	ecall
 ret
    1366:	8082                	ret

0000000000001368 <read>:
.global read
read:
 li a7, SYS_read
    1368:	4895                	li	a7,5
 ecall
    136a:	00000073          	ecall
 ret
    136e:	8082                	ret

0000000000001370 <write>:
.global write
write:
 li a7, SYS_write
    1370:	04000893          	li	a7,64
 ecall
    1374:	00000073          	ecall
 ret
    1378:	8082                	ret

000000000000137a <close>:
.global close
close:
 li a7, SYS_close
    137a:	48d5                	li	a7,21
 ecall
    137c:	00000073          	ecall
 ret
    1380:	8082                	ret

0000000000001382 <kill>:
.global kill
kill:
 li a7, SYS_kill
    1382:	4899                	li	a7,6
 ecall
    1384:	00000073          	ecall
 ret
    1388:	8082                	ret

000000000000138a <exec>:
.global exec
exec:
 li a7, SYS_exec
    138a:	489d                	li	a7,7
 ecall
    138c:	00000073          	ecall
 ret
    1390:	8082                	ret

0000000000001392 <open>:
.global open
open:
 li a7, SYS_open
    1392:	48bd                	li	a7,15
 ecall
    1394:	00000073          	ecall
 ret
    1398:	8082                	ret

000000000000139a <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
    139a:	48a1                	li	a7,8
 ecall
    139c:	00000073          	ecall
 ret
    13a0:	8082                	ret

00000000000013a2 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
    13a2:	48d1                	li	a7,20
 ecall
    13a4:	00000073          	ecall
 ret
    13a8:	8082                	ret

00000000000013aa <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
    13aa:	48a5                	li	a7,9
 ecall
    13ac:	00000073          	ecall
 ret
    13b0:	8082                	ret

00000000000013b2 <dup>:
.global dup
dup:
 li a7, SYS_dup
    13b2:	48a9                	li	a7,10
 ecall
    13b4:	00000073          	ecall
 ret
    13b8:	8082                	ret

00000000000013ba <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
    13ba:	0ac00893          	li	a7,172
 ecall
    13be:	00000073          	ecall
 ret
    13c2:	8082                	ret

00000000000013c4 <sbrk>:
.global sbrk
sbrk:
 li a7, SYS_sbrk
    13c4:	48b1                	li	a7,12
 ecall
    13c6:	00000073          	ecall
 ret
    13ca:	8082                	ret

00000000000013cc <sleep>:
.global sleep
sleep:
 li a7, SYS_sleep
    13cc:	48b5                	li	a7,13
 ecall
    13ce:	00000073          	ecall
 ret
    13d2:	8082                	ret

00000000000013d4 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
    13d4:	48b9                	li	a7,14
 ecall
    13d6:	00000073          	ecall
 ret
    13da:	8082                	ret

00000000000013dc <test_proc>:
.global test_proc
test_proc:
 li a7, SYS_test_proc
    13dc:	48d9                	li	a7,22
 ecall
    13de:	00000073          	ecall
 ret
    13e2:	8082                	ret

00000000000013e4 <dev>:
.global dev
dev:
 li a7, SYS_dev
    13e4:	48dd                	li	a7,23
 ecall
    13e6:	00000073          	ecall
 ret
    13ea:	8082                	ret

00000000000013ec <readdir>:
.global readdir
readdir:
 li a7, SYS_readdir
    13ec:	48e1                	li	a7,24
 ecall
    13ee:	00000073          	ecall
 ret
    13f2:	8082                	ret

00000000000013f4 <getcwd>:
.global getcwd
getcwd:
 li a7, SYS_getcwd
    13f4:	48c5                	li	a7,17
 ecall
    13f6:	00000073          	ecall
 ret
    13fa:	8082                	ret

00000000000013fc <remove>:
.global remove
remove:
 li a7, SYS_remove
    13fc:	48c5                	li	a7,17
 ecall
    13fe:	00000073          	ecall
 ret
    1402:	8082                	ret

0000000000001404 <trace>:
.global trace
trace:
 li a7, SYS_trace
    1404:	48c9                	li	a7,18
 ecall
    1406:	00000073          	ecall
 ret
    140a:	8082                	ret

000000000000140c <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
    140c:	48cd                	li	a7,19
 ecall
    140e:	00000073          	ecall
 ret
    1412:	8082                	ret

0000000000001414 <rename>:
.global rename
rename:
 li a7, SYS_rename
    1414:	48e9                	li	a7,26
 ecall
    1416:	00000073          	ecall
 ret
    141a:	8082                	ret

000000000000141c <shutdown>:
.global shutdown
shutdown:
 li a7, SYS_shutdown
    141c:	48ed                	li	a7,27
 ecall
    141e:	00000073          	ecall
 ret
    1422:	8082                	ret

0000000000001424 <times>:
.global times
times:
 li a7, SYS_times
    1424:	09900893          	li	a7,153
 ecall
    1428:	00000073          	ecall
 ret
    142c:	8082                	ret

000000000000142e <uname>:
.global uname
uname:
 li a7, SYS_uname
    142e:	0a000893          	li	a7,160
 ecall
    1432:	00000073          	ecall
 ret
    1436:	8082                	ret

0000000000001438 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
    1438:	1101                	addi	sp,sp,-32
    143a:	ec06                	sd	ra,24(sp)
    143c:	e822                	sd	s0,16(sp)
    143e:	1000                	addi	s0,sp,32
    1440:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
    1444:	4605                	li	a2,1
    1446:	fef40593          	addi	a1,s0,-17
    144a:	00000097          	auipc	ra,0x0
    144e:	f26080e7          	jalr	-218(ra) # 1370 <write>
}
    1452:	60e2                	ld	ra,24(sp)
    1454:	6442                	ld	s0,16(sp)
    1456:	6105                	addi	sp,sp,32
    1458:	8082                	ret

000000000000145a <printint>:

static void
printint(int fd, int xx, int base, int sgn)
{
    145a:	7139                	addi	sp,sp,-64
    145c:	fc06                	sd	ra,56(sp)
    145e:	f822                	sd	s0,48(sp)
    1460:	f426                	sd	s1,40(sp)
    1462:	ec4e                	sd	s3,24(sp)
    1464:	0080                	addi	s0,sp,64
    1466:	84aa                	mv	s1,a0
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    1468:	c299                	beqz	a3,146e <printint+0x14>
    146a:	0805c963          	bltz	a1,14fc <printint+0xa2>
    neg = 1;
    x = -xx;
  } else {
    x = xx;
    146e:	2581                	sext.w	a1,a1
  neg = 0;
    1470:	4881                	li	a7,0
  }

  i = 0;
    1472:	fc040993          	addi	s3,s0,-64
  neg = 0;
    1476:	86ce                	mv	a3,s3
  i = 0;
    1478:	4701                	li	a4,0
  do{
    buf[i++] = digits[x % base];
    147a:	2601                	sext.w	a2,a2
    147c:	00000517          	auipc	a0,0x0
    1480:	67c50513          	addi	a0,a0,1660 # 1af8 <digits>
    1484:	883a                	mv	a6,a4
    1486:	2705                	addiw	a4,a4,1
    1488:	02c5f7bb          	remuw	a5,a1,a2
    148c:	1782                	slli	a5,a5,0x20
    148e:	9381                	srli	a5,a5,0x20
    1490:	97aa                	add	a5,a5,a0
    1492:	0007c783          	lbu	a5,0(a5)
    1496:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
    149a:	0005879b          	sext.w	a5,a1
    149e:	02c5d5bb          	divuw	a1,a1,a2
    14a2:	0685                	addi	a3,a3,1
    14a4:	fec7f0e3          	bgeu	a5,a2,1484 <printint+0x2a>
  if(neg)
    14a8:	00088c63          	beqz	a7,14c0 <printint+0x66>
    buf[i++] = '-';
    14ac:	fd070793          	addi	a5,a4,-48
    14b0:	00878733          	add	a4,a5,s0
    14b4:	02d00793          	li	a5,45
    14b8:	fef70823          	sb	a5,-16(a4)
    14bc:	0028071b          	addiw	a4,a6,2

  while(--i >= 0)
    14c0:	02e05863          	blez	a4,14f0 <printint+0x96>
    14c4:	f04a                	sd	s2,32(sp)
    14c6:	fc040913          	addi	s2,s0,-64
    14ca:	993a                	add	s2,s2,a4
    14cc:	19fd                	addi	s3,s3,-1
    14ce:	99ba                	add	s3,s3,a4
    14d0:	377d                	addiw	a4,a4,-1
    14d2:	1702                	slli	a4,a4,0x20
    14d4:	9301                	srli	a4,a4,0x20
    14d6:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
    14da:	fff94583          	lbu	a1,-1(s2)
    14de:	8526                	mv	a0,s1
    14e0:	00000097          	auipc	ra,0x0
    14e4:	f58080e7          	jalr	-168(ra) # 1438 <putc>
  while(--i >= 0)
    14e8:	197d                	addi	s2,s2,-1
    14ea:	ff3918e3          	bne	s2,s3,14da <printint+0x80>
    14ee:	7902                	ld	s2,32(sp)
}
    14f0:	70e2                	ld	ra,56(sp)
    14f2:	7442                	ld	s0,48(sp)
    14f4:	74a2                	ld	s1,40(sp)
    14f6:	69e2                	ld	s3,24(sp)
    14f8:	6121                	addi	sp,sp,64
    14fa:	8082                	ret
    x = -xx;
    14fc:	40b005bb          	negw	a1,a1
    neg = 1;
    1500:	4885                	li	a7,1
    x = -xx;
    1502:	bf85                	j	1472 <printint+0x18>

0000000000001504 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    1504:	715d                	addi	sp,sp,-80
    1506:	e486                	sd	ra,72(sp)
    1508:	e0a2                	sd	s0,64(sp)
    150a:	f84a                	sd	s2,48(sp)
    150c:	0880                	addi	s0,sp,80
  char *s;
  int c, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
    150e:	0005c903          	lbu	s2,0(a1)
    1512:	1a090a63          	beqz	s2,16c6 <vprintf+0x1c2>
    1516:	fc26                	sd	s1,56(sp)
    1518:	f44e                	sd	s3,40(sp)
    151a:	f052                	sd	s4,32(sp)
    151c:	ec56                	sd	s5,24(sp)
    151e:	e85a                	sd	s6,16(sp)
    1520:	e45e                	sd	s7,8(sp)
    1522:	8aaa                	mv	s5,a0
    1524:	8bb2                	mv	s7,a2
    1526:	00158493          	addi	s1,a1,1
  state = 0;
    152a:	4981                	li	s3,0
      if(c == '%'){
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
    152c:	02500a13          	li	s4,37
    1530:	4b55                	li	s6,21
    1532:	a839                	j	1550 <vprintf+0x4c>
        putc(fd, c);
    1534:	85ca                	mv	a1,s2
    1536:	8556                	mv	a0,s5
    1538:	00000097          	auipc	ra,0x0
    153c:	f00080e7          	jalr	-256(ra) # 1438 <putc>
    1540:	a019                	j	1546 <vprintf+0x42>
    } else if(state == '%'){
    1542:	01498d63          	beq	s3,s4,155c <vprintf+0x58>
  for(i = 0; fmt[i]; i++){
    1546:	0485                	addi	s1,s1,1
    1548:	fff4c903          	lbu	s2,-1(s1)
    154c:	16090763          	beqz	s2,16ba <vprintf+0x1b6>
    if(state == 0){
    1550:	fe0999e3          	bnez	s3,1542 <vprintf+0x3e>
      if(c == '%'){
    1554:	ff4910e3          	bne	s2,s4,1534 <vprintf+0x30>
        state = '%';
    1558:	89d2                	mv	s3,s4
    155a:	b7f5                	j	1546 <vprintf+0x42>
      if(c == 'd'){
    155c:	13490463          	beq	s2,s4,1684 <vprintf+0x180>
    1560:	f9d9079b          	addiw	a5,s2,-99
    1564:	0ff7f793          	zext.b	a5,a5
    1568:	12fb6763          	bltu	s6,a5,1696 <vprintf+0x192>
    156c:	f9d9079b          	addiw	a5,s2,-99
    1570:	0ff7f713          	zext.b	a4,a5
    1574:	12eb6163          	bltu	s6,a4,1696 <vprintf+0x192>
    1578:	00271793          	slli	a5,a4,0x2
    157c:	00000717          	auipc	a4,0x0
    1580:	52470713          	addi	a4,a4,1316 # 1aa0 <malloc+0x2ea>
    1584:	97ba                	add	a5,a5,a4
    1586:	439c                	lw	a5,0(a5)
    1588:	97ba                	add	a5,a5,a4
    158a:	8782                	jr	a5
        printint(fd, va_arg(ap, int), 10, 1);
    158c:	008b8913          	addi	s2,s7,8
    1590:	4685                	li	a3,1
    1592:	4629                	li	a2,10
    1594:	000ba583          	lw	a1,0(s7)
    1598:	8556                	mv	a0,s5
    159a:	00000097          	auipc	ra,0x0
    159e:	ec0080e7          	jalr	-320(ra) # 145a <printint>
    15a2:	8bca                	mv	s7,s2
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c);
      }
      state = 0;
    15a4:	4981                	li	s3,0
    15a6:	b745                	j	1546 <vprintf+0x42>
        printint(fd, va_arg(ap, uint64), 10, 0);
    15a8:	008b8913          	addi	s2,s7,8
    15ac:	4681                	li	a3,0
    15ae:	4629                	li	a2,10
    15b0:	000ba583          	lw	a1,0(s7)
    15b4:	8556                	mv	a0,s5
    15b6:	00000097          	auipc	ra,0x0
    15ba:	ea4080e7          	jalr	-348(ra) # 145a <printint>
    15be:	8bca                	mv	s7,s2
      state = 0;
    15c0:	4981                	li	s3,0
    15c2:	b751                	j	1546 <vprintf+0x42>
        printint(fd, va_arg(ap, int), 16, 0);
    15c4:	008b8913          	addi	s2,s7,8
    15c8:	4681                	li	a3,0
    15ca:	4641                	li	a2,16
    15cc:	000ba583          	lw	a1,0(s7)
    15d0:	8556                	mv	a0,s5
    15d2:	00000097          	auipc	ra,0x0
    15d6:	e88080e7          	jalr	-376(ra) # 145a <printint>
    15da:	8bca                	mv	s7,s2
      state = 0;
    15dc:	4981                	li	s3,0
    15de:	b7a5                	j	1546 <vprintf+0x42>
    15e0:	e062                	sd	s8,0(sp)
        printptr(fd, va_arg(ap, uint64));
    15e2:	008b8c13          	addi	s8,s7,8
    15e6:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    15ea:	03000593          	li	a1,48
    15ee:	8556                	mv	a0,s5
    15f0:	00000097          	auipc	ra,0x0
    15f4:	e48080e7          	jalr	-440(ra) # 1438 <putc>
  putc(fd, 'x');
    15f8:	07800593          	li	a1,120
    15fc:	8556                	mv	a0,s5
    15fe:	00000097          	auipc	ra,0x0
    1602:	e3a080e7          	jalr	-454(ra) # 1438 <putc>
    1606:	4941                	li	s2,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    1608:	00000b97          	auipc	s7,0x0
    160c:	4f0b8b93          	addi	s7,s7,1264 # 1af8 <digits>
    1610:	03c9d793          	srli	a5,s3,0x3c
    1614:	97de                	add	a5,a5,s7
    1616:	0007c583          	lbu	a1,0(a5)
    161a:	8556                	mv	a0,s5
    161c:	00000097          	auipc	ra,0x0
    1620:	e1c080e7          	jalr	-484(ra) # 1438 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    1624:	0992                	slli	s3,s3,0x4
    1626:	397d                	addiw	s2,s2,-1
    1628:	fe0914e3          	bnez	s2,1610 <vprintf+0x10c>
        printptr(fd, va_arg(ap, uint64));
    162c:	8be2                	mv	s7,s8
      state = 0;
    162e:	4981                	li	s3,0
    1630:	6c02                	ld	s8,0(sp)
    1632:	bf11                	j	1546 <vprintf+0x42>
        s = va_arg(ap, char*);
    1634:	008b8993          	addi	s3,s7,8
    1638:	000bb903          	ld	s2,0(s7)
        if(s == 0)
    163c:	02090163          	beqz	s2,165e <vprintf+0x15a>
        while(*s != 0){
    1640:	00094583          	lbu	a1,0(s2)
    1644:	c9a5                	beqz	a1,16b4 <vprintf+0x1b0>
          putc(fd, *s);
    1646:	8556                	mv	a0,s5
    1648:	00000097          	auipc	ra,0x0
    164c:	df0080e7          	jalr	-528(ra) # 1438 <putc>
          s++;
    1650:	0905                	addi	s2,s2,1
        while(*s != 0){
    1652:	00094583          	lbu	a1,0(s2)
    1656:	f9e5                	bnez	a1,1646 <vprintf+0x142>
        s = va_arg(ap, char*);
    1658:	8bce                	mv	s7,s3
      state = 0;
    165a:	4981                	li	s3,0
    165c:	b5ed                	j	1546 <vprintf+0x42>
          s = "(null)";
    165e:	00000917          	auipc	s2,0x0
    1662:	40a90913          	addi	s2,s2,1034 # 1a68 <malloc+0x2b2>
        while(*s != 0){
    1666:	02800593          	li	a1,40
    166a:	bff1                	j	1646 <vprintf+0x142>
        putc(fd, va_arg(ap, uint));
    166c:	008b8913          	addi	s2,s7,8
    1670:	000bc583          	lbu	a1,0(s7)
    1674:	8556                	mv	a0,s5
    1676:	00000097          	auipc	ra,0x0
    167a:	dc2080e7          	jalr	-574(ra) # 1438 <putc>
    167e:	8bca                	mv	s7,s2
      state = 0;
    1680:	4981                	li	s3,0
    1682:	b5d1                	j	1546 <vprintf+0x42>
        putc(fd, c);
    1684:	02500593          	li	a1,37
    1688:	8556                	mv	a0,s5
    168a:	00000097          	auipc	ra,0x0
    168e:	dae080e7          	jalr	-594(ra) # 1438 <putc>
      state = 0;
    1692:	4981                	li	s3,0
    1694:	bd4d                	j	1546 <vprintf+0x42>
        putc(fd, '%');
    1696:	02500593          	li	a1,37
    169a:	8556                	mv	a0,s5
    169c:	00000097          	auipc	ra,0x0
    16a0:	d9c080e7          	jalr	-612(ra) # 1438 <putc>
        putc(fd, c);
    16a4:	85ca                	mv	a1,s2
    16a6:	8556                	mv	a0,s5
    16a8:	00000097          	auipc	ra,0x0
    16ac:	d90080e7          	jalr	-624(ra) # 1438 <putc>
      state = 0;
    16b0:	4981                	li	s3,0
    16b2:	bd51                	j	1546 <vprintf+0x42>
        s = va_arg(ap, char*);
    16b4:	8bce                	mv	s7,s3
      state = 0;
    16b6:	4981                	li	s3,0
    16b8:	b579                	j	1546 <vprintf+0x42>
    16ba:	74e2                	ld	s1,56(sp)
    16bc:	79a2                	ld	s3,40(sp)
    16be:	7a02                	ld	s4,32(sp)
    16c0:	6ae2                	ld	s5,24(sp)
    16c2:	6b42                	ld	s6,16(sp)
    16c4:	6ba2                	ld	s7,8(sp)
    }
  }
}
    16c6:	60a6                	ld	ra,72(sp)
    16c8:	6406                	ld	s0,64(sp)
    16ca:	7942                	ld	s2,48(sp)
    16cc:	6161                	addi	sp,sp,80
    16ce:	8082                	ret

00000000000016d0 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    16d0:	715d                	addi	sp,sp,-80
    16d2:	ec06                	sd	ra,24(sp)
    16d4:	e822                	sd	s0,16(sp)
    16d6:	1000                	addi	s0,sp,32
    16d8:	e010                	sd	a2,0(s0)
    16da:	e414                	sd	a3,8(s0)
    16dc:	e818                	sd	a4,16(s0)
    16de:	ec1c                	sd	a5,24(s0)
    16e0:	03043023          	sd	a6,32(s0)
    16e4:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    16e8:	8622                	mv	a2,s0
    16ea:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    16ee:	00000097          	auipc	ra,0x0
    16f2:	e16080e7          	jalr	-490(ra) # 1504 <vprintf>
}
    16f6:	60e2                	ld	ra,24(sp)
    16f8:	6442                	ld	s0,16(sp)
    16fa:	6161                	addi	sp,sp,80
    16fc:	8082                	ret

00000000000016fe <printf>:

void
printf(const char *fmt, ...)
{
    16fe:	711d                	addi	sp,sp,-96
    1700:	ec06                	sd	ra,24(sp)
    1702:	e822                	sd	s0,16(sp)
    1704:	1000                	addi	s0,sp,32
    1706:	e40c                	sd	a1,8(s0)
    1708:	e810                	sd	a2,16(s0)
    170a:	ec14                	sd	a3,24(s0)
    170c:	f018                	sd	a4,32(s0)
    170e:	f41c                	sd	a5,40(s0)
    1710:	03043823          	sd	a6,48(s0)
    1714:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    1718:	00840613          	addi	a2,s0,8
    171c:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    1720:	85aa                	mv	a1,a0
    1722:	4505                	li	a0,1
    1724:	00000097          	auipc	ra,0x0
    1728:	de0080e7          	jalr	-544(ra) # 1504 <vprintf>
}
    172c:	60e2                	ld	ra,24(sp)
    172e:	6442                	ld	s0,16(sp)
    1730:	6125                	addi	sp,sp,96
    1732:	8082                	ret

0000000000001734 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    1734:	1141                	addi	sp,sp,-16
    1736:	e422                	sd	s0,8(sp)
    1738:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
    173a:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    173e:	00001797          	auipc	a5,0x1
    1742:	5ba7b783          	ld	a5,1466(a5) # 2cf8 <freep>
    1746:	a02d                	j	1770 <free+0x3c>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if(bp + bp->s.size == p->s.ptr){
    bp->s.size += p->s.ptr->s.size;
    1748:	4618                	lw	a4,8(a2)
    174a:	9f2d                	addw	a4,a4,a1
    174c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    1750:	6398                	ld	a4,0(a5)
    1752:	6310                	ld	a2,0(a4)
    1754:	a83d                	j	1792 <free+0x5e>
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    p->s.size += bp->s.size;
    1756:	ff852703          	lw	a4,-8(a0)
    175a:	9f31                	addw	a4,a4,a2
    175c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    175e:	ff053683          	ld	a3,-16(a0)
    1762:	a091                	j	17a6 <free+0x72>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    1764:	6398                	ld	a4,0(a5)
    1766:	00e7e463          	bltu	a5,a4,176e <free+0x3a>
    176a:	00e6ea63          	bltu	a3,a4,177e <free+0x4a>
{
    176e:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    1770:	fed7fae3          	bgeu	a5,a3,1764 <free+0x30>
    1774:	6398                	ld	a4,0(a5)
    1776:	00e6e463          	bltu	a3,a4,177e <free+0x4a>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    177a:	fee7eae3          	bltu	a5,a4,176e <free+0x3a>
  if(bp + bp->s.size == p->s.ptr){
    177e:	ff852583          	lw	a1,-8(a0)
    1782:	6390                	ld	a2,0(a5)
    1784:	02059813          	slli	a6,a1,0x20
    1788:	01c85713          	srli	a4,a6,0x1c
    178c:	9736                	add	a4,a4,a3
    178e:	fae60de3          	beq	a2,a4,1748 <free+0x14>
    bp->s.ptr = p->s.ptr->s.ptr;
    1792:	fec53823          	sd	a2,-16(a0)
  if(p + p->s.size == bp){
    1796:	4790                	lw	a2,8(a5)
    1798:	02061593          	slli	a1,a2,0x20
    179c:	01c5d713          	srli	a4,a1,0x1c
    17a0:	973e                	add	a4,a4,a5
    17a2:	fae68ae3          	beq	a3,a4,1756 <free+0x22>
    p->s.ptr = bp->s.ptr;
    17a6:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    17a8:	00001717          	auipc	a4,0x1
    17ac:	54f73823          	sd	a5,1360(a4) # 2cf8 <freep>
}
    17b0:	6422                	ld	s0,8(sp)
    17b2:	0141                	addi	sp,sp,16
    17b4:	8082                	ret

00000000000017b6 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    17b6:	7139                	addi	sp,sp,-64
    17b8:	fc06                	sd	ra,56(sp)
    17ba:	f822                	sd	s0,48(sp)
    17bc:	f426                	sd	s1,40(sp)
    17be:	ec4e                	sd	s3,24(sp)
    17c0:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    17c2:	02051493          	slli	s1,a0,0x20
    17c6:	9081                	srli	s1,s1,0x20
    17c8:	04bd                	addi	s1,s1,15
    17ca:	8091                	srli	s1,s1,0x4
    17cc:	0014899b          	addiw	s3,s1,1
    17d0:	0485                	addi	s1,s1,1
  if((prevp = freep) == 0){
    17d2:	00001517          	auipc	a0,0x1
    17d6:	52653503          	ld	a0,1318(a0) # 2cf8 <freep>
    17da:	c915                	beqz	a0,180e <malloc+0x58>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    17dc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    17de:	4798                	lw	a4,8(a5)
    17e0:	08977f63          	bgeu	a4,s1,187e <malloc+0xc8>
    17e4:	f04a                	sd	s2,32(sp)
    17e6:	e852                	sd	s4,16(sp)
    17e8:	e456                	sd	s5,8(sp)
    17ea:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
    17ec:	8a4e                	mv	s4,s3
    17ee:	0009871b          	sext.w	a4,s3
    17f2:	6685                	lui	a3,0x1
    17f4:	00d77363          	bgeu	a4,a3,17fa <malloc+0x44>
    17f8:	6a05                	lui	s4,0x1
    17fa:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    17fe:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    1802:	00001917          	auipc	s2,0x1
    1806:	4f690913          	addi	s2,s2,1270 # 2cf8 <freep>
  if(p == (char*)-1)
    180a:	5afd                	li	s5,-1
    180c:	a099                	j	1852 <malloc+0x9c>
    180e:	f04a                	sd	s2,32(sp)
    1810:	e852                	sd	s4,16(sp)
    1812:	e456                	sd	s5,8(sp)
    1814:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    1816:	00001717          	auipc	a4,0x1
    181a:	4e270713          	addi	a4,a4,1250 # 2cf8 <freep>
    181e:	00001797          	auipc	a5,0x1
    1822:	4e278793          	addi	a5,a5,1250 # 2d00 <base>
    1826:	e31c                	sd	a5,0(a4)
    1828:	e71c                	sd	a5,8(a4)
    base.s.size = 0;
    182a:	00072823          	sw	zero,16(a4)
    if(p->s.size >= nunits){
    182e:	bf7d                	j	17ec <malloc+0x36>
        prevp->s.ptr = p->s.ptr;
    1830:	6398                	ld	a4,0(a5)
    1832:	e118                	sd	a4,0(a0)
    1834:	a08d                	j	1896 <malloc+0xe0>
  hp->s.size = nu;
    1836:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    183a:	0541                	addi	a0,a0,16
    183c:	00000097          	auipc	ra,0x0
    1840:	ef8080e7          	jalr	-264(ra) # 1734 <free>
  return freep;
    1844:	00093503          	ld	a0,0(s2)
      if((p = morecore(nunits)) == 0)
    1848:	c13d                	beqz	a0,18ae <malloc+0xf8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    184a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    184c:	4798                	lw	a4,8(a5)
    184e:	02977463          	bgeu	a4,s1,1876 <malloc+0xc0>
    if(p == freep)
    1852:	00093703          	ld	a4,0(s2)
    1856:	853e                	mv	a0,a5
    1858:	fef719e3          	bne	a4,a5,184a <malloc+0x94>
  p = sbrk(nu * sizeof(Header));
    185c:	8552                	mv	a0,s4
    185e:	00000097          	auipc	ra,0x0
    1862:	b66080e7          	jalr	-1178(ra) # 13c4 <sbrk>
  if(p == (char*)-1)
    1866:	fd5518e3          	bne	a0,s5,1836 <malloc+0x80>
        return 0;
    186a:	4501                	li	a0,0
    186c:	7902                	ld	s2,32(sp)
    186e:	6a42                	ld	s4,16(sp)
    1870:	6aa2                	ld	s5,8(sp)
    1872:	6b02                	ld	s6,0(sp)
    1874:	a03d                	j	18a2 <malloc+0xec>
    1876:	7902                	ld	s2,32(sp)
    1878:	6a42                	ld	s4,16(sp)
    187a:	6aa2                	ld	s5,8(sp)
    187c:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
    187e:	fae489e3          	beq	s1,a4,1830 <malloc+0x7a>
        p->s.size -= nunits;
    1882:	4137073b          	subw	a4,a4,s3
    1886:	c798                	sw	a4,8(a5)
        p += p->s.size;
    1888:	02071693          	slli	a3,a4,0x20
    188c:	01c6d713          	srli	a4,a3,0x1c
    1890:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    1892:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    1896:	00001717          	auipc	a4,0x1
    189a:	46a73123          	sd	a0,1122(a4) # 2cf8 <freep>
      return (void*)(p + 1);
    189e:	01078513          	addi	a0,a5,16
  }
}
    18a2:	70e2                	ld	ra,56(sp)
    18a4:	7442                	ld	s0,48(sp)
    18a6:	74a2                	ld	s1,40(sp)
    18a8:	69e2                	ld	s3,24(sp)
    18aa:	6121                	addi	sp,sp,64
    18ac:	8082                	ret
    18ae:	7902                	ld	s2,32(sp)
    18b0:	6a42                	ld	s4,16(sp)
    18b2:	6aa2                	ld	s5,8(sp)
    18b4:	6b02                	ld	s6,0(sp)
    18b6:	b7f5                	j	18a2 <malloc+0xec>
