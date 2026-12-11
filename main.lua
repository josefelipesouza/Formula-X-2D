
function love.load()
  px_ , py_ = 0,0
  pm1x , pm1y = 0,0
  pm2x , pm2y = 0,0
  pm3x , pm3y = 0,0
  pm4x , pm4y = 0,0
  
  seta_ativo_x = 450
  seta_ativo_y = 500
  seta_inativo_x = 110
  seta_inativo_y = 500

  ativa_primeira_pista = false -- exibição da primeira pista
  speed_time = love.graphics.newFont("fontes/Numeric.ttf",30) -- fonte usada no jogo

  timer = {}
  timer.credito = 0
  timer.missil = 0
  timer.escudo = 0
  timer.armadilha = 0
  timer.armadilha_ = 0
  timer.mina = 0
  timer.mina_ = 0
  timer.resultado_f = 0 --tempo que resultado final fica na tela
  timer.final = 0 -- tela final do jogo
  timer.proxima_pista = 0 -- moonstra dados da proxima pista
  timer.pause = false -- booleano para pause
  timer.p = 0 --tempo para acionar a pausa
  aux_tempo = false -- trava recebimento de tempo
  timer.bandeira  = 0--tempo seletor das bandeiras(idioma)
  timer.explosao = 0 -- temporizador do efeito de explosao
  timer.itens = 0

  timer.largada = 0
  timer.frame_carro = 0
  timer.selecao_car = 0 
  timer.aceleracao = 0--verifica quanto tempo o botão de acelerar fica pressionado
  timer.freio = 0 -- verifica quanto tempo o botão de freiar fica pressionado 
  timer.impulso = 0

  timer.limitador = 0
  timer.colisao = 0
  timer.trap_car1 = 0
  timer.trap_car2 = 0
  timer.trap_car3 = 0
  timer.trap_car4 = 0
  timer.trap_player = 0
  timer.escudo = 0
  timer.item_1 = 0
  timer.item_2 = 0
  timer.item_3 = 0
  timer.item_4 = 0
  aux_g = true
  colisor = false
 
  fase = 1 -- variavel responsavel por liberar estagios
  premix = false -- premio 
  direita_m1 = false -- bandeiras para rotas da IA
  esquerda_m1 = false
  acima_m1 = false
  abaixo_m1 = false
  
  direita_m2 = false -- bandeiras para rotas da IA
  esquerda_m2 = false
  acima_m2 = false
  abaixo_m2 = false
  
  direita_m3 = false -- bandeiras para rotas da IA
  esquerda_m3 = false
  acima_m3 = false
  abaixo_m3 = false
  
  direita_m4 = false -- bandeiras para rotas da IA
  esquerda_m4 = false
  acima_m4 = false
  abaixo_m4 = false
  
  --indentificadores do progresso do circuito
  identificadores = {id_m1 = 0,id_m2 = 0,id_m3 = 0,id_m4 = 0, id_player = 0, volta = 0, volta_m1 = 0,volta_m2 = 0,volta_m3 = 0, volta_m4 = 0}
    
  identificadores.x1 = 0
  identificadores.y1 = 0
  
  identificadores.x2 = 0
  identificadores.y2 = 0
  
  identificadores.x3 = 0
  identificadores.y3 = 0
  
  identificadores.x4 = 0
  identificadores.y4 = 0
  
  identificadores.x5 = 0
  identificadores.y5 = 0
 
  pista = {percurso = {3,3.5,3.3,3.7,4.5,3.9,4.7}, curvas = {4,6,8,8,8,12,12}, progresso = 1} -- pista de circuito
  for init = 1 , 7 , 1 do 
  pista[init] = love.graphics.newImage("track/pista"..init..".jpg")
  end
    for init = 8 , 14 , 1 do 
  pista[init] = love.graphics.newImage("track/fundo"..init..".png")
  end

  tracado = {}
  for init = 1 , 7 , 1 do 
  tracado[init] = love.graphics.newImage("track/tracado"..init..".png")
  end
  pista.x = - 1151
  pista.y = - 2950

  -- seta
   seta = {}
  
   seta.x1 = - 460
   seta.y1 = 354.856
   seta.r1 = 1 
  
   seta.x2 = - 660
   seta.y2 = - 2355.144
   seta.r2 = 0
  
   seta.x3 = 6510
   seta.y3 = - 2535.144
   seta.r3 = 1.56
  
   seta.x4 = 6700
   seta.y4 = 174.855
   seta.r4 = 3.14 
     
   -- pista 2  
   seta.r5 =  - 1.57
   seta.x5 =  - 220
   seta.y5 = 524.856

   seta.r6=  - 1.57
   seta.x6 =  - 740
   seta.y6 = 524.856

   seta.r7=  0
   seta.x7=  - 610
   seta.y7 = -2375.144

   seta.r8=  1.57 
   seta.x8=  3080
   seta.y8 = -2515.144

   seta.r9 = - 3.13 
   seta.x9 =  3290
   seta.y9 = - 1565.144

   seta.r10 = - 4.6999
   seta.x10 = 6630
   seta.y10 = - 1445.144

   seta.r11 = - 3.14
   seta.x11 = 6780
   seta.y11 = 354.856

--fase 3
   seta.r12 = - 1.57
   seta.x12 = - 740
   seta.y12 = 584.856

   seta.r13 = 0 
   seta.x13 = - 840
   seta.y13 = - 1595.144

   seta.r14 = 1.56
   seta.x14 = 1600
   seta.y14 = - 1805.144

   seta.r15 = 0
   seta.x15 = 1670
   seta.y15 = - 2545.144

   seta.r16 = 1.56
   seta.x16 = 6580
   seta.y16 = - 2675.144

   seta.r17 = 3.14
   seta.x17 = 6720
   seta.y17 = - 485.144

   seta.r18 = 4.699
   seta.x18 = 4150
   seta.y18 = - 275.144

   seta.r19 = 3.14
   seta.x19 = 4180
   seta.y19 = 454.855

  --fase 4
   seta.r20 = -1.57
   seta.x20 = -690
   seta.y20 = 514.856

   seta.r21 = 0
   seta.x21 = -850
   seta.y21 = -1705.144

   seta.r22 = 1.56
   seta.x22 = 1510
   seta.y22 = -1915.144

   seta.r23 = 0
   seta.x23 = 1610
   seta.y23 = -2565.144

   seta.r24 = 1.56
   seta.x24 = 2690
   seta.y24 = - 2700.144 

   seta.r25 = 3.16
   seta.x25 = 2840
   seta.y25 = -705.144

   seta.r26 = 1.56
   seta.x26 = 6770
   seta.y26 = -565.144

   seta.r27 = 3.15
   seta.x27 = 6880
   seta.y27 = 344.855
  
  -- fase 5
   seta.r28 =  - 1.57
   seta.x28 = - 690
   seta.y28 = 374.856

   seta.r29 = 0
   seta.x29 = - 820
   seta.y29 = - 2325.144

   seta.r30 = 1.58
   seta.x30 = 1910
   seta.y30 = - 2475.144

   seta.r31 = 3.15
   seta.x31 = 2260
   seta.y31 = - 325.144

   seta.r32 = 1.58
   seta.x32 = 3780
   seta.y32 =  -385.144

   seta.r33 = 0
   seta.x33 = 3880
   seta.y33 = - 2325.144

   seta.r34 = 1.57
   seta.x34 = 6639.999
   seta.y34 =  - 2465.144

   seta.r35 = 3.14
   seta.x35 = 6799.999
   seta.y35 = 204.855
    --fase 6
   seta.r36 = - 1.57
   seta.x36 = 490
   seta.y36 = 604.856

   seta.r37 = 0 
   seta.x37 = 320
   seta.y37 = - 225.144

   seta.r38 = - 1.57
   seta.x38 = - 700
   seta.y38 = - 355.144

   seta.r39 = 0 
   seta.x39 = - 860
   seta.y39 = - 1565.144

   seta.r40 = 1.57
   seta.x40 = 1470
   seta.y40 =  - 1775.144

   seta.r41 = 0
   seta.x41 = 1560
   seta.y41 =  - 2505.144

   seta.r42 = 1.58
   seta.x42 = 4360
   seta.y42 =  - 2655.144

   seta.r43 = 3.15
   seta.x43 = 4520
   seta.y43 =  - 1855.144

   seta.r44 = 1.58
   seta.x44 = 6750
   seta.y44 =  - 1735.144

   seta.r45 = 3.14
   seta.x45 = 6920
   seta.y45 =  - 495.143

   seta.r46 = 4.709
   seta.x46 = 4530
   seta.y46 =  - 285.143

   seta.r47 = 3.14
   seta.x47 = 4500
   seta.y47 = 434.856

  -- fase 7
   seta.r48 = - 1.57
   seta.x48 = - 810
   seta.y48 = 624.856

   seta.r49 = 0
   seta.x49 = - 940
   seta.y49 = - 2515.144

   seta.r50 = 1.56
   seta.x50 = 1580
   seta.y50 = - 2635.144

   seta.r51 = 3.14
   seta.x51 = 1740
   seta.y51 = - 1775.144

   seta.r52 = 1.57
   seta.x52 = 2800
   seta.y52 = - 1695.144

   seta.r53 = 3.14
   seta.x53 = 2990
   seta.y53 = - 685.143

   seta.r54 = 1.56
   seta.x54 = 5400
   seta.y54 = - 655.143

   seta.r55 = 0
   seta.x55 = 5490
   seta.y55 = - 2575.144

   seta.r56 = 1.57
   seta.x56 = 6770
   seta.y56 = - 2695.144

   seta.r57 = 3.15
   seta.x57 = 6920
   seta.y57 = - 155.143

   seta.r58 = 4.71
   seta.x58 = 4120
   seta.y58 = 4.856

   seta.r59 = 3.14
   seta.x59 = 4050
   seta.y59 = 524.856

  -- objetos[grade]
  limitador1 = {} -- fase 1
  limitador1[1] = love.graphics.newImage("sprite/pneu1.png")
  limitador1.x = - 280   -- posição da mureta de pneus 1 horizontal
  limitador1.y = - 2190
  limitador1.tx = 6660 -- tamaho
  limitador1.ty = 2200
  
  limitador2 = {} -- fase 2
  limitador2[2] = love.graphics.newImage("sprite/pneu2.png")
  limitador2.x = - 460 -- posição da mureta de pneus 1 horizontal
  limitador2.y = -2100
  limitador2.tx = 2150 -- tamaho
  limitador2.ty = 2100
  
  limitador3 = {} -- fase 2
  limitador3[3] = love.graphics.newImage("sprite/pneu2.png")
  limitador3.x =  4275 -- posição da mureta de pneus 1 horizontal
  limitador3.y = -2100
  limitador3.tx = 2150 -- tamaho
  limitador3.ty = 2100
  
  limitador4 = {} -- fase 2
  limitador4[4] = love.graphics.newImage("sprite/pneu3.png")
  limitador4.x =  2410 -- posição da mureta de pneus 1 horizontal
  limitador4.y = - 2950
  limitador4.tx = 1165 -- tamaho
  limitador4.ty = 2300
  
  limitador5 = {} -- fase 2
  limitador5[5] = love.graphics.newImage("sprite/pneu4.png")
  limitador5.x =  1710 -- posição da mureta de pneus 1 horizontal
  limitador5.y =  - 100
  limitador5.tx = 2640 -- tamaho
  limitador5.ty = 100
  
  limitador6 = {} -- fase 3
  limitador6[6] = love.graphics.newImage("sprite/pneu5.png")
  limitador6.x =  25 -- posição da mureta de pneus 1 horizontal
  limitador6.y =  - 2150
  limitador6.tx = 2950 -- tamaho
  limitador6.ty = 2299
  
  limitador7 = {} -- fase 3
  limitador7[7] = love.graphics.newImage("sprite/pneu6.png")
  limitador7.x =  3000 -- posição da mureta de pneus 1 horizontal
  limitador7.y =  - 1100
  limitador7.tx = 3450 -- tamaho
  limitador7.ty = 1250
  
  limitador16 = {} -- fase 5
  limitador16[16] = love.graphics.newImage("sprite/pneu15.png")
  limitador16.x =   3600 -- posição da mureta de pneus 1 horizontal
  limitador16.y =  - 2800
  limitador16.tx = 3659 -- tamaho
  limitador16.ty = 1100
  
  limitador8 = {} -- fase 4
  limitador8[8] = love.graphics.newImage("sprite/pneu7.png")
  limitador8.x =   - 600 -- posição da mureta de pneus 1 horizontal
  limitador8.y =  - 2350
  limitador8.tx = 2000 -- tamaho
  limitador8.ty = 900
  
  limitador9 = {} -- fase 4
  limitador9[9] = love.graphics.newImage("sprite/pneu8.png")
  limitador9.x =   - 600 -- posição da mureta de pneus 1 horizontal
  limitador9.y =  - 1400
  limitador9.tx = 3200 -- tamaho
  limitador9.ty = 1050
  
  limitador10 = {} -- fase 4
  limitador10[10] = love.graphics.newImage("sprite/pneu9.png")
  limitador10.x =   -600 -- posição da mureta de pneus 1 horizontal
  limitador10.y =  - 300
  limitador10.tx = 4350 -- tamaho
  limitador10.ty = 650
  
  limitador11 = {} -- fase 4
  limitador11[11] = love.graphics.newImage("sprite/pneu10.png")
  limitador11.x =   5790 -- posição da mureta de pneus 1 horizontal
  limitador11.y =  - 2400
  limitador11.tx = 850 -- tamaho
  limitador11.ty = 2075
  
  limitador12 = {} -- fase 4
  limitador12[12] = love.graphics.newImage("sprite/pneu11.png")
  limitador12.x =   4300 -- posição da mureta de pneus 1 horizontal
  limitador12.y =  200
  limitador12.tx = 3050 -- tamaho
  limitador12.ty = 650
  
  limitador13 = {} -- fase 4
  limitador13[13] = love.graphics.newImage("sprite/pneu12.png")
  limitador13.x =   1950 -- posição da mureta de pneus 1 horizontal
  limitador13.y =  - 2900
  limitador13.tx = 3300 -- tamaho
  limitador13.ty = 1000
  
  limitador14 = {} -- fase 4
  limitador14[14] = love.graphics.newImage("sprite/pneu13.png")
  limitador14.x =   3225 -- posição da mureta de pneus 1 horizontal
  limitador14.y =  - 1850
  limitador14.tx = 2025 -- tamaho
  limitador14.ty = 1000
  
  limitador15 = {} -- fase 4
  limitador15[15] = love.graphics.newImage("sprite/pneu14.png")
  limitador15.x =   3800 -- posição da mureta de pneus 1 horizontal
  limitador15.y =  - 390
  limitador15.tx = 1950 -- tamaho
  limitador15.ty = 150
  
  -- circuito novo
  limitador16 = {} -- fase 3
  limitador16[16] = love.graphics.newImage("sprite/pneu16.png")
  limitador16.x = - 500 -- posição da mureta de pneus 1 horizontal
  limitador16.y =  - 1465
  limitador16.tx = 4390 -- tamaho
  limitador16.ty = 1750
  
  limitador17 = {} -- fase 3
  limitador17[17] = love.graphics.newImage("sprite/pneu16.png")
  limitador17.x =  2050 -- posição da mureta de pneus 1 horizontal
  limitador17.y =  - 2375
  limitador17.tx = 4390 -- tamaho
  limitador17.ty = 1750
  
  limitador18 = {} -- fase 3 -- lamaçal abaixo
  limitador18[18] = love.graphics.newImage("sprite/pneu17.png")
  limitador18.x =  4475 -- posição da mureta de pneus 1 horizontal
  limitador18.y =  - 75
  limitador18.tx = 2800 -- tamaho
  limitador18.ty = 1000
  
  limitador19 = {} -- fase 3 -- lamaçal acima
  limitador19[19] = love.graphics.newImage("sprite/pneu17.png")
  limitador19.x =  - 1370 -- posição da mureta de pneus 1 horizontal
  limitador19.y =  - 3050
  limitador19.tx = 2800 -- tamaho
  limitador19.ty = 1000
  
  limitador20 = {} -- fase 4 -- 
  limitador20[20] = love.graphics.newImage("sprite/pneu18.png")
  limitador20.x =  - 500 -- posição da mureta de pneus 1 horizontal
  limitador20.y =  - 200
  limitador20.tx = 7100 -- tamaho
  limitador20.ty = 400
  
  limitador21 = {} -- fase 4 -- 
  limitador21[21] = love.graphics.newImage("sprite/pneu19.png")
  limitador21.x =  - 500 -- posição da mureta de pneus 1 horizontal
  limitador21.y =  - 1575
  limitador21.tx = 3000 -- tamaho
  limitador21.ty = 1600
  
  limitador22 = {} -- fase 4 
  limitador22[22] = love.graphics.newImage("sprite/pneu20.png")
  limitador22.x =  1910 -- posição da mureta de pneus 1 horizontal
  limitador22.y =  - 2400
  limitador22.tx = 600 -- tamaho
  limitador22.ty = 800
  
  limitador23 = {} -- fase 4 -- lamaçal acima
  limitador23[23] = love.graphics.newImage("sprite/pneu17.png")
  limitador23.x =  - 1450 -- posição da mureta de pneus 1 horizontal
  limitador23.y =  - 3125
  limitador23.tx = 2800 -- tamaho
  limitador23.ty = 1000
  
  limitador24 = {} -- fase 4 -- lamaçal abaixo
  limitador24[24] = love.graphics.newImage("sprite/pneu21.png")
  limitador24.x =   3100 -- posição da mureta de pneus 1 horizontal
  limitador24.y =  - 2970
  limitador24.tx = 4200 -- tamaho
  limitador24.ty = 2100
  
  limitador25 = {} -- fase 8 -- 
  limitador25[25] = love.graphics.newImage("sprite/pneu22.png")
  limitador25.x =  - 525 -- posição da mureta de pneus 1 horizontal
  limitador25.y =  - 1400
  limitador25.tx = 7100 -- tamaho
  limitador25.ty = 735
  
  limitador26 = {} -- fase 8 -- 
  limitador26[26] = love.graphics.newImage("sprite/pneu23.png")
  limitador26.x =  1900 -- posição da mureta de pneus 1 horizontal
  limitador26.y =  - 2350
  limitador26.tx = 2300 -- tamaho
  limitador26.ty = 2625
  
  limitador27 = {} -- fase 8 -- acima esq
  limitador27[27] = love.graphics.newImage("sprite/pneu24.png")
  limitador27.x =  - 1170 -- posição da mureta de pneus 1 horizontal
  limitador27.y =  - 3000
  limitador27.tx = 2500 -- tamaho
  limitador27.ty = 1000
  
  limitador28 = {} -- fase 8 -- acima direita
  limitador28[28] = love.graphics.newImage("sprite/pneu24.png")
  limitador28.x =  4760 -- posição da mureta de pneus 1 horizontal
  limitador28.y =  - 3000
  limitador28.tx = 2500 -- tamaho
  limitador28.ty = 1000
  
  limitador29 = {} -- fase 8 -- abaixo esq
  limitador29[29] = love.graphics.newImage("sprite/pneu24.png")
  limitador29.x =  - 2380 -- posição da mureta de pneus 1 horizontal
  limitador29.y =  - 50
  limitador29.tx = 2500 -- tamaho
  limitador29.ty = 1000
  
  limitador30 = {} -- fase 8 -- abaixo direita
  limitador30[30] = love.graphics.newImage("sprite/pneu24.png")
  limitador30.x =  4760 -- posição da mureta de pneus 1 horizontal
  limitador30.y =  - 50
  limitador30.tx = 2500 -- tamaho
  limitador30.ty = 1000
  
  limitador31 = {} -- fase 8 -- abaixo direita
  limitador31[31] = love.graphics.newImage("sprite/pneu25.png")
  limitador31.x =  700 -- posição da mureta de pneus 1 horizontal
  limitador31.y =  - 622
  limitador31.tx = 1150 -- tamaho
  limitador31.ty = 900

  --maquina 1
  maquina_1 = {right, left, top, down, motor = {velocidade = 1000,constante_aceleração_MT = 250}, premiacao = 0}--690
  maquina_1.x = 550  -- posição inicial x
  maquina_1.y = 475 -- posição inicial y

 for init = 1 , 10, 3 do 
  maquina_1[init] = love.graphics.newImage("carros/carro1_r_"..init..".png")
  end
  maquina_1.tamx = 100
  maquina_1.tamy = 100

  maquina_1.frame = 10

  maquina_1.chegada = false
  maquina_1.explosao = false
  maquina_1.armadilha = false
  
  --maquina 2
  maquina_2 = {right, left, top, down, motor = {velocidade = 1000, constante_aceleração_MT = 250}, premiacao = 0}--700
  maquina_2.x = 850  -- posição inicial x
  maquina_2.y = 375 -- posição inicial y

  for init = 1 , 10, 3 do 
  maquina_2[init] = love.graphics.newImage("carros/carro2_r_"..init..".png")
    end
  maquina_2.tamx = 100
  maquina_2.tamy = 100
  maquina_2.frame = 10

  maquina_2.chegada = false
  maquina_2.explosao = false
  maquina_2.armadilha = false
  
  --maquina 3
  maquina_3 = {right, left, top, down, motor = {velocidade = 1000, constante_aceleração_MT = 250}, premiacao = 0}--680
  maquina_3.x = 1050  -- posição inicial x
  maquina_3.y = 475 -- posição inicial y
 
  for init = 1 , 10, 3 do 
  maquina_3[init] = love.graphics.newImage("carros/carro3_r_"..init..".png")--carro de teste
    end
 
  maquina_3.tamx = 100
  maquina_3.tamy = 100
  maquina_3.frame = 10

  maquina_3.chegada = false
  maquina_3.explosao = false
  maquina_3.armadilha = false
 
 --maquina 4
  maquina_4 = {right, left, top, down, motor = {velocidade = 1000, constante_aceleração_MT = 150},premiacao = 0}--710
  maquina_4.x = 1250  -- posição inicial x
  maquina_4.y = 375 -- posição inicial y
  
  for init = 1 , 10, 3 do 
  maquina_4[init] = love.graphics.newImage("carros/carro4_r_"..init..".png")--carro de teste
    end
  
  maquina_4.tamx = 100
  maquina_4.tamy = 100
  maquina_4.frame = 10

  maquina_4.chegada = false
  maquina_4.explosao = false
  maquina_4.armadilha = false

  maquina_5 = {} -- apenas para desenho

  for init = 1 , 10, 3 do 
  maquina_5[init] = love.graphics.newImage("carros/carro5_r_"..init..".png")
    end

  mina = {}
  for init = 1, 2 , 1 do
  mina[init] = love.graphics.newImage("sprite/mina"..init..".png")
    end
  

  mina.tx = 50
  mina.ty = 50
  
  mina.xp1 = 0-- 600--azul (player ou maquina pode usar)
  mina.yp1 = 0
  
  mina.xp1_ = 0--vermelho (player ou maquina esplodem)
  mina.yp1_ = 0
  
  mina.xm1_ = - 1000 -- posição inicial do escudo da maquina
  mina.ym1_ = - 1000 -- posição inicial do escudo da maquina
  
  mina.ativo = true
  mina.ativo_player = true
  mina.ativo_maquina = true-- maquina começa recebendo o item mina 
  mina.explosao = false
  cord_inst = true-- variavel que trava coordenada(instatanea)
  aux_mx = 0 -- varial que recebe nova coordenada do item
  aux_my = 0

  missil = {}
  for init = 0 , 5 , 1 do
  missil[init] = love.graphics.newImage("sprite/missil"..init..".png")
    end

  missil.ativo = true--desenho na tela
  missil.ativo_player = true
  missil.aceleracao = 300
  missil.aceleracao_m = 300
  missil.esplosao = false-- explosão da maquina
  missil.esplosao_m = false -- explosão da maquina
  missil.gatilho_m = true-- controlador da maquina
  missil.disparo_m = false -- trava condição de gatilho
  missil.vetor_m = 2 --  posição do desenho
  condicao = 0 -- direção do disparo da maquina
  missil.gatilho = false
  missil.cord = false
  missil.visivel = true

  missil.xp1 = 0-- 600 -- recebe sobroposição da cordenada ramdomica
  missil.yp1 = 0 -- recebe sobroposição da cordenada ramdomica
  missil.xp1_ = 0-- colisão do missil lançado pelo playr
  missil.yp1_ = 0
  missil.xm1_ = maquina_1.x -- missil da maquina
  missil.ym1_ = maquina_1.y 
  missil.tx = 50 --itens coleta  
  missil.ty = 50
   
  escudo = {}
  for init = 0 , 2, 1 do 
  escudo[init] = love.graphics.newImage("sprite/escudo"..init..".png")
    end

  escudo.timer = 10 -- tempo em segundos

  escudo.ativo = true
  escudo.ativo_player = true

  escudo.xp1 = 0-- 600
  escudo.yp1 = 0
  escudo.xp1_ = 0
  escudo.yp1_ = 0
  escudo.xm1_ = - 1000 -- posição inicial do escudo da maquina
  escudo.ym1_ = - 1000 -- posição inicial do escudo da maquina
  escudo.tx = 50
  escudo.ty = 50
  escudo.ativo_maquina = true
 
 armadilha = {}
  for init = 1, 3, 1 do
  armadilha[init] = love.graphics.newImage("sprite/armadilha"..init..".png")
    end

  armadilha.timer = 5 -- tempo em segundos
  armadilha.p = false -- player caiu na armadilha
  armadilha.ativo = true
  armadilha.ativo_player = true -- ajuda aregular efeito de som
  armadilha.aux_som_m = true -- ajuda aregular efeito de som

  armadilha.xp1 = 0
  armadilha.yp1 = 0
  armadilha.xp1_ = 0
  armadilha.yp1_ = 0
  armadilha.xm1_ = - 1000 -- posição inicial da armadilha da maquina
  armadilha.ym1_ = - 1000

  armadilha.tx = 50
  armadilha.ty = 50
  armadilha.ativo_maquina = true-- maquina começa recebendo o item mina 
  armadilha.aux_som = true
  cord_inst_arm = true-- variavel que trava coordenada
  aux_cx = 0--rand de coordenada (armadilha da maquina)
  aux_cy = 0
  
  muro1 = {}
  muro1[1] = love.graphics.newImage("sprite/muro_abaixo.png")--abaixo
  muro1.x = - 1151
  muro1.y =  879
  muro1.tx = 8400
  muro1.ty = 20
  
  muro2 = {}
  muro2[2] = love.graphics.newImage("sprite/muro_acima.png")--acima
  muro2.x = - 1151
  muro2.y =  - 2970
  muro2.tx = 8400
  muro2.ty = 20
  
  muro3 = {}
  muro3[3] = love.graphics.newImage("sprite/muro_esquerda.png")--esquerda
  muro3.x = - 1171
  muro3.y =  - 2950
  muro3.tx = 20
  muro3.ty = 3829

  muro4 = {}
  muro4[4] = love.graphics.newImage("sprite/muro_direita.png")--direita
  muro4.x = 7249
  muro4.y =  - 2950
  muro4.tx = 20
  muro4.ty = 3829
  
  modos_game = {} --modo de jogo
  modos_game.mod = 1

  estagios = {}
  estagios.mod = 1
  estagios.x = 150
  estagios.y = 500

  atributo = {estagio,posicao = 0, dinheiro, tempo, }-- status game
  itens_compra = {preco1 = 220, preco2 = 420, preco3 = 520,indice = 1, motor = {pot_1 = false,pot_2 = false, pot_3 = false, m = 0} }

  status = {} -- obtem vetor direcional atual
  status.vetor = nil
  
  aceleracao = {}
  aceleracao.maquina_1 = 0-- aceleração da maquina 1
  aceleracao.maquina_2 = 0-- aceleração da maquina 2
  aceleracao.maquina_3 = 0-- aceleração da maquina 3
  aceleracao.maquina_4 = 0-- aceleração da maquina 4
  aceleracao.carro1 = 0 --variavel de aceleração do player

  carros = {premiacao = 0, validar_premiacao = false, drecremento_premiacao = 0 }--player -motor = {velocidade = nil}
  carros_2 = { }
  carros_3 = { }
  carros_4 = { }
  carros_5 = { }

-- carregando sprites dos carros
for init = 1 , 12 , 1 do
  
  carros[init] = love.graphics.newImage("carros/carro1_r_"..init..".png")
  
  end
  
for init = 1 , 12 , 1 do
  
  carros_2[init] = love.graphics.newImage("carros/carro2_r_"..init..".png")
  
  end


for init = 1 , 12 , 1 do
  
  carros_3[init] = love.graphics.newImage("carros/carro3_r_"..init..".png")
  
  end

for init = 1 , 12 , 1 do
  
  carros_4[init] = love.graphics.newImage("carros/carro4_r_"..init..".png")
  
  end


for init = 1 , 12 , 1 do
  
  carros_5[init] = love.graphics.newImage("carros/carro5_r_"..init..".png")
  
  end

  --carro generico
  carros.x = 650
  carros.y = 350-- posição padrão do jogador
  carros.frame = 10
  carros.frame_colisao = 0
  carros.tamx = 206 -- tamanho errado
  carros.tamy = 135

  carros.colisao_abaixo = false
  carros.colisao_acima = false
  carros.colisao_esquerda = false
  carros.colisao_direita = false
  carros.selecao = 1 -- indice que indica o carro a ser selecionado
  
  colisao_acima = false
  colisao_abaixo = false
  colisao_direita = false
  colisao_esquerda = false

  carros.constante_aceleração1 = 300
  
  --efeito explosao
  explosao = {indice = 0}
  for init = 0, 10 , 1 do
    explosao[init] = love.graphics.newImage("explosao/f"..init..".png")
    
    end
  
  --OBJETOS DE TELAS E MENUS
  objetos = {}
  for init = 1, 112, 1 do

    if init ~= 97 and init ~= 86 and init ~= 10 then
    objetos[init] = love.graphics.newImage("objetos/objeto"..init..".png")
      end
    
    end
  
  botoes = {  
              
              libera_super_carro = false, -- carro bunus
              anima_carros = 1, -- animação dos carros na tela de seleção
              b_idioma_indice = 1, -- indice referente aos idiomas
              b_idioma = false,
              b_inicial = false, 
              b_modo_h = false, -- modo estória
              b_modo_l = false, -- modo livre
              b_selecao_c = false, -- selecao carro
              b_selecao_c_v = false, -- voltar
              b_selecao_pista = false,
              b_resultado = false, -- tela de resultado
              b_loja = false, --condição da loja 
              b_loja_cp = false, -- comprar
              b_loja_ct = false, -- ir p/ corrida
              b_selecao_p = false, -- seleção de pista
              b_selecao_p_v = false, -- voltar
              b_circuito = true,
              b_trecho = true,
              controle = false,
              trava = false
               
            }
            
  ----------------------------variavel de progresão do game(sistema de arquivo) 
  for line in io.lines ("fontes/save_game_f.txt") do  
    if tonumber(line) > 1  then
      pista.progresso = tonumber(line);
      
      end
  
    end  

    if pista.progresso == 9 then
      
             botoes.libera_super_carro = true
          for line in io.lines ("fontes/save_fase_f.txt") do  
              if tonumber(line) > 1 then
              fase = tonumber(line);
 
                end
            
          end
          
      elseif pista.progresso ~= 9 then
             fase =   pista.progresso
      end

  -- premio      
    for line in io.lines ("fontes/premio_f.txt") do  
        if tonumber(line) >= 1 then
            carros.premiacao = tonumber(line);
          end
  
      end       
      
  aux_velocidade_player = 1100 -- auxiliar de velocidade     
  
   -- motor
    for line in io.lines ("fontes/motor_f.txt") do  
        if tonumber(line) > 0 then
            itens_compra.motor.m = tonumber(line);
   
            if itens_compra.motor.m == 1 then
      
                aux_velocidade_player =  1300
                carros.constante_aceleração1 = 310
              end
  
        if itens_compra.motor.m == 2 then
      
            aux_velocidade_player =  1400
            carros.constante_aceleração1 = 330
          end
    
        if itens_compra.motor.m == 3 then
      
            aux_velocidade_player =  1500
            carros.constante_aceleração1 = 350
          end
  
      end
  
    end 
          
 -- temas e efeitos sonoros
 tema = {}
 
 for init = 1 , 9 , 1 do
   
   tema[init] = love.audio.newSource("som/fase"..init..".mp3")
   
   end
 som = {}
 for init = 1 , 17, 1 do
      som[init] = love.audio.newSource("som/som"..init..".wav")
  end
  
  engine = 1 -- indice de efeito sonoro de aceleração
  motor = {}
   
   for init = 1 , 3, 1 do
        motor[init] = love.audio.newSource("som/engine"..init..".wav")
    end
  
-- posição e radianos do missil
     missil.radianos  = 0
     pos_m_x = 0
     pos_m_y = 0

end

function love.update(dt)
  
   
   timer.credito = timer.credito + dt
  --sistema de pausa do jogo
   if (love.keyboard.isDown("p") and (botoes.b_loja_ct == true)) or(love.keyboard.isDown("p") and botoes.b_selecao_c == true and (timer.resultado_f <= 0)) then
     
      timer.p = timer.p + dt
     
     if timer.pause == false and timer.p >= 0.2 then
        timer.p = 0
        timer.pause = true
        play_som(som[15], 1, 1, false)
        love.audio.stop(tema[fase])
        elseif timer.pause == true and timer.p >= 0.2 then
               timer.p = 0
               timer.pause = false
               play_som(som[15], 1, 1, false)
      end
     
    end

  if  timer.pause == true and love.keyboard.isDown("s") then -- abandonar jogo
                            
      reset()
      timer.pause = false
      botoes.b_modo_h = false -- modo estória
      botoes.b_modo_l = false -- modo livre
      botoes.b_selecao_c = false -- selecao carro
      botoes.b_selecao_c_v = false -- voltar
      botoes.b_selecao_pista = false
      botoes.b_resultado = false -- tela de resultado
      botoes.b_loja = false --condição da loja 
      botoes.b_loja_cp = false -- comprar
      botoes.b_loja_ct = false -- ir p/ corrida
      botoes.b_selecao_p = false -- seleção de pista
      botoes.b_selecao_p_v = false -- voltar
      play_som(som[11], 1, 1, false)
    
    end

 if love.keyboard.isDown("escape") then
   
    love.event.quit()
    
  end-- sair do game
 
if timer.pause == false then   

  function Controle_telas()
          
          if  botoes.b_idioma == false then
            
              if love.keyboard.isDown("right")  then
              
                 timer.bandeira = timer.bandeira + dt 
                 if timer.bandeira >= 0.15 and botoes.b_idioma_indice == 1 then
                    seletor_x = 510
                    botoes.b_idioma_indice = 2
                    timer.bandeira = 0
                    play_som(som[17],0.6,1,false)--tema
                   end
              
                end
            
              if love.keyboard.isDown("left") then
              
                  timer.bandeira = timer.bandeira + dt 
                  if timer.bandeira >= 0.15 and botoes.b_idioma_indice == 2 then 
                     seletor_x = 310
                     botoes.b_idioma_indice = 1
                     timer.bandeira = 0 
                     play_som(som[17],0.6,1,false)--tema
                    end
                
                end
            
              if botoes.b_inicial == false and love.keyboard.isDown("a") then
              
                 function love.keyreleased(key)
                          if key == "a" then
                              botoes.b_idioma = true -- confirma idioma
                              play_som(som[12], 1, 1, false)
                             
                            end
                    end     
           
                end
            
            end
          
              if botoes.b_inicial == false and botoes.b_idioma == true  then
         
                  if love.keyboard.isDown("a")  then
               
                     function love.keyreleased(key)
                              if key == "a" then
                                 botoes.b_inicial = true
                                 play_som(som[12], 1, 1, false)
                                
                                end
                         end   
                     end
    
                 end
          
          -- modos de jogo
          if botoes.b_inicial == true then
  
              if love.keyboard.isDown("down") then
                        
                  timer.selecao_car = timer.selecao_car + dt
                  if timer.selecao_car > 0.2 then
                        
                      if modos_game.mod <= 2 then
                            
                         modos_game.mod = modos_game.mod + 1
                         if botoes.b_modo_h == false and botoes.b_modo_l == false then
                         play_som(som[17],0.6,1,false)--tema    
                         end
                         timer.selecao_car = 0 --zerando timer 
                          
                        end
                          
                     end
                      
                end
                    
                    
              if love.keyboard.isDown("up") then
                      
                  timer.selecao_car = timer.selecao_car + dt
                  if timer.selecao_car > 0.2 then
                        
                      if modos_game.mod >= 2 then
                            
                         modos_game.mod = modos_game.mod - 1
                         if botoes.b_modo_h == false and botoes.b_modo_l == false then
                         play_som(som[17],0.6,1,false)--tema
                         end
                         timer.selecao_car = 0 --zerando timer 
                          
                         end
                    end
      
                 end 
                                    
                    if (love.keyboard.isDown("a") and botoes.b_modo_h == false  and botoes.b_selecao_c == false) and modos_game.mod == 1 then -- modos de jogo
                        function love.keyreleased(key)
                                  if key == "a" and modos_game.mod ~= 2 and modos_game.mod ~= 3 then
                                     botoes.b_modo_h = true
                                     botoes.b_modo_l = false
                                     play_som(som[12], 1, 1, false)
                                   
                                    end 
                          end        
                      
                      end
                                     
                    if (love.keyboard.isDown("a") and botoes.b_modo_l == false and botoes.b_selecao_c == false) and modos_game.mod == 2 then 
                        function love.keyreleased(key)
                                  if key == "a" and modos_game.mod ~= 1 and modos_game.mod ~= 3 then
                                     botoes.b_modo_h = false
                                     botoes.b_modo_l = true
                                     play_som(som[12], 1, 1, false)
                                     
                                     end 
                          end
                  
                      end      

                      end
            
              --fim modo
              -- selecção de pista 
                if botoes.b_modo_l == true  and botoes.b_selecao_c == false then 
                  
                  if love.keyboard.isDown("right")  then
                        
                      timer.selecao_car = timer.selecao_car + dt
                      if timer.selecao_car > 0.2 and botoes.b_selecao_pista == false then
                          estagios.mod =  estagios.mod + 1 
                          timer.selecao_car = 0 --zerando timer 
                          
                        end
                        
                        
                      if estagios.mod > 7  then
                          
                          estagios.mod = 7
                          
                        end
                        
                       
                    end
                    
                    if love.keyboard.isDown("left") then
                      
                        timer.selecao_car = timer.selecao_car + dt
                        if timer.selecao_car > 0.2 and botoes.b_selecao_pista == false then
                           estagios.mod =  estagios.mod - 1
                           timer.selecao_car = 0 --zerando timer
                          end
                        
                        if estagios.mod < 1 then
                          
                          estagios.mod = 1
                          
                          end
    
                      
                      end
                  
                  
                    if love.keyboard.isDown("a") and botoes.b_selecao_pista == false and (estagios.mod <= pista.progresso) then -- confirmação da pista 
                        
                       function love.keyreleased(key)
                                if key == "a" then
                                   botoes.b_selecao_pista = true 
                                   botoes.b_selecao_c = false
                                   play_som(som[12], 1, 1, false)
                                   
                                  end
                        end  
                        Aciona_itens()
                      end
                  
                    if love.keyboard.isDown("s") then -- retrocedendo
                  
                      for line in io.lines ("fontes/save_fase_f.txt") do  
                       
                           aux_f = tonumber(line);
             
                        end
                        
                       if aux_f == 1 then 
                          estagios.mod = 1 
                       
                          elseif aux_f ~= 1 then
                       
                                 estagios.mod = aux_f
                       
                         end
                        botoes.b_selecao_c_v = true -- voltar
                        botoes.b_selecao_c = false
                        botoes.b_modo_l = false -- retrocede estado da variavel
                        botoes.b_modo_h = false -- retrocede estado da variavel
                        play_som(som[11], 1, 1, false)
                        
                      end
                      
                      if botoes.b_modo_h == false then
                         fase = estagios.mod
                       
                        end
                  
                  end
                
               -- fim seleção de pista
                -- seleção de carros
                if (botoes.b_modo_h == true or  botoes.b_selecao_pista == true) and (botoes.b_selecao_c == false) then 
                    
                    if love.keyboard.isDown("right")  then
                        
                        timer.selecao_car = timer.selecao_car + dt
                        if timer.selecao_car > 0.2 then
                           carros.selecao =  carros.selecao + 1 
                           timer.selecao_car = 0 --zerando timer
                   
                          end
                        
                        if carros.selecao > 5 then
                          
                           carros.selecao = 5
                          
                          end
                        
                      end
                    
                    if love.keyboard.isDown("left") then
                      
                        timer.selecao_car = timer.selecao_car + dt
                        if timer.selecao_car > 0.2 then
                           carros.selecao =  carros.selecao - 1
                           timer.selecao_car = 0 --zerando timer

                          end
                        
                        if carros.selecao < 1 then
                          
                           carros.selecao = 1
                          
                          end
                        
                      end
                  
                    if love.keyboard.isDown("a") and botoes.b_resultado == false and carros.selecao <= 4 then -- confirmação do carro 
                       
                       function love.keyreleased(key)
                                if key == "a" and modos_game.mod ~= 3 and botoes.b_selecao_c == false then
                                  if  botoes.b_selecao_c == false then
                                      ativa_primeira_pista = true
                                    end
                                  botoes.b_selecao_c = true
                                  botoes.b_selecao_c_v = false
                                  play_som(som[12], 1, 1, false)
                                
                                  end
                        end

                    elseif love.keyboard.isDown("a") and botoes.b_resultado == false and carros.selecao <= 5 and  botoes.libera_super_carro == true then-- carro liberado
                             
                             function love.keyreleased(key)
                                      if key == "a" and modos_game.mod ~= 3 and botoes.b_selecao_c == false then
                                         if  botoes.b_selecao_c == false then
                                             ativa_primeira_pista = true
                                          end
                                         botoes.b_selecao_c = true
                                         botoes.b_selecao_c_v = false
                                         play_som(som[12], 1, 1, false)                                    
                                         
                                        end
                               end

                      end
                      
                    if love.keyboard.isDown("s") then -- retrocedendo
                  
                       function love.keyreleased(key)
                                if key == "s" then
                                   botoes.b_selecao_c_v = true -- voltar
                                   botoes.b_selecao_c = false
                                   botoes.b_modo_l = false -- retrocede estado da variavel
                                   botoes.b_modo_h = false -- retrocede estado da variavel
                                   botoes.b_selecao_pista = false
                                   play_som(som[11], 1, 1, false)
                       
                                  end
                        end
                      end  
                  
                 --atributos
                    if  carros.selecao == 1 then
                            
                        missil.esplosao = false
                        missil.ativo = true
                        missil.ativo_player = true
                        missil.aceleracao = 300
                        aux_g = true
                          
                        mina.ativo = true
                        mina.ativo_player = true
                          
                        escudo.ativo = false
                        escudo.ativo_player = false
                             
                        armadilha.ativo = false
                        armadilha.ativo_player = false
                          
                          elseif  carros.selecao == 2 then
                                  
                                  mina.ativo = true
                                  mina.ativo_player = true
                                  
                                  escudo.ativo = true
                                  escudo.ativo_player = true
   
                                  missil.esplosao = false
                                  missil.ativo = false
                                  missil.ativo_player = false
                                  missil.aceleracao = 300
                                  aux_g = false
                            
                                  armadilha.ativo = false
                                  armadilha.ativo_player = false
                            
                          elseif carros.selecao == 3 then
                                
                                  armadilha.ativo = true
                                  armadilha.ativo_player = true
                                  
                                  missil.esplosao = false
                                  missil.ativo = true
                                  missil.ativo_player = true
                                  missil.aceleracao = 300
                                  aux_g = true

                                  escudo.ativo = false
                                  escudo.ativo_player = false
                                  
                                  mina.ativo = false
                                  mina.ativo_player = false
                            
                          elseif carros.selecao == 4 then
                            
                                  missil.esplosao = false
                                  missil.ativo = true
                                  missil.ativo_player = true
                                  missil.aceleracao = 300
                                  aux_g = true
                                  
                                  escudo.ativo = true
                                  escudo.ativo_player = true
                                  
                                  mina.ativo = false
                                  mina.ativo_player = false
                                  
                                  armadilha.ativo = false
                                  armadilha.ativo_player = false
                            
                          elseif carros.selecao  == 5 and botoes.libera_super_carro == true  then
                                  
                                 escudo.ativo = true
                                 escudo.ativo_player = true
                                 
                                 armadilha.ativo = true
                                 armadilha.ativo_player = true
                                 
                                 mina.ativo = false
                                 mina.ativo_player = false
                                 
                                  missil.esplosao = false
                                  missil.ativo = false
                                  missil.ativo_player = false
                                  missil.aceleracao = 300
                                  aux_g = false
                          
                      end 
                  
                  end
               -- tela de resultado
               if fase == nil then
                  fase = 1
                 end
                if (fase <= 6 and botoes.b_resultado == true and maquina_1.chegada == true and maquina_2.chegada == true and maquina_3.chegada == true 
                    and maquina_4.chegada == true) or (botoes.b_modo_l == true) then
                    
                    botoes.trava = false
                  
                  if love.keyboard.isDown("a") and botoes.b_loja == false and botoes.b_modo_l == false and botoes.b_circuito == true  then -- tecla de avançar para loja
                          
                      if (fase == 1 and atributo.posicao == 1) or (fase == 2 and atributo.posicao == 1) or (fase == 3 and atributo.posicao <= 2) 
                          or (fase == 4 and atributo.posicao <= 2) or (fase == 5 and atributo.posicao == 1) or (fase == 6 and atributo.posicao <= 2) or
                          (fase == 7 and atributo.posicao == 1) then
                            
                          carros.validar_premiacao = true -- validar premio
                          function love.keyreleased(key)
                                   if key == "a" then
                                       botoes.b_resultado = false
                                       if botoes.trava == false and botoes.b_loja == false then
                                           botoes.b_loja = true -- avança p/loja
                                           play_som(som[12], 1, 1, false)
                                         
                                        end
                                      end
                            end
                        elseif ((fase == 1 and atributo.posicao > 1) or (fase == 2 and atributo.posicao > 1) or (fase == 3 and atributo.posicao > 2) --tentar novamente
                               or (fase == 4 and atributo.posicao > 2) or (fase == 5 and atributo.posicao > 1) or (fase == 6 and atributo.posicao > 2) or
                                  (fase == 7 and atributo.posicao > 1)) and botoes.b_resultado == true and botoes.b_loja == false then  
                                     
                                  carros.validar_premiacao = false
                                  botoes.trava = true
                                  play_som(som[12], 1, 1, false)
                                  reset()
                                    
                        end  
                      
                     end
                  
                  if ((fase == 1 and atributo.posicao > 1) or (fase == 2 and atributo.posicao > 1) or (fase == 3 and atributo.posicao > 2) -- voltar ao inicio 
                      or (fase == 4 and atributo.posicao > 2) or (fase == 5 and atributo.posicao > 1) or (fase == 6 and atributo.posicao > 2) or
                      (fase == 7 and atributo.posicao > 1)) and (botoes.b_resultado == true) and love.keyboard.isDown("s") 
                      and (botoes.b_modo_l == true or botoes.b_modo_h == true) then 
                                  
                      fase = 1
                      reset()
                      botoes.b_modo_h = false -- modo estória
                      botoes.b_modo_l = false -- modo livre
                      botoes.b_selecao_c = false -- selecao carro
                      botoes.b_selecao_c_v = false -- voltar
                      botoes.b_selecao_pista = false
                      botoes.b_loja_cp = false -- comprar
                      botoes.b_loja_ct = false -- ir p/ corrida
                      botoes.b_selecao_p = false -- seleção de pista
                      botoes.b_selecao_p_v = false -- voltar
                      play_som(som[11], 1, 1, false)
                    
                    elseif ((fase <= 6 and botoes.b_resultado == true and maquina_1.chegada == true and maquina_2.chegada == true 
                           and maquina_3.chegada == true and maquina_4.chegada == true) or (fase >= 7 and botoes.b_resultado == true and maquina_1.chegada == true)) and                           botoes.b_modo_l == true and love.keyboard.isDown("s") then
                                  
                      fase = 1
                      reset()
                      botoes.b_modo_h = false -- modo estória
                      botoes.b_modo_l = false -- modo livre
                      botoes.b_selecao_c = false -- selecao carro
                      botoes.b_selecao_c_v = false -- voltar
                      botoes.b_selecao_pista = false
                      botoes.b_loja_cp = false -- comprar
                      botoes.b_loja_ct = false -- ir p/ corrida
                      botoes.b_selecao_p = false -- seleção de pista
                      botoes.b_selecao_p_v = false -- voltar
                      play_som(som[11], 1, 1, false)
                      
                      end 
                  
                  end
                
                if botoes.b_selecao_c == true and botoes.b_loja == true and botoes.b_resultado == false then -- loja
                  
                  --seleção de iten
                  if love.keyboard.isDown("right") and itens_compra.indice <= 2 then
                     timer.itens = timer.itens + dt 
                     
                     if timer.itens >= 0.2 then
                        itens_compra.indice = itens_compra.indice + 1
                        timer.itens = 0 
                        play_som(som[17],0.6,1,false)--tema
                      end
                    
                    end
                  
                  if love.keyboard.isDown("left") and itens_compra.indice >= 2 then 
                     timer.itens = timer.itens + dt 
                     
                     if timer.itens >= 0.2 then
                        itens_compra.indice = itens_compra.indice - 1
                        timer.itens = 0
                        play_som(som[17],0.6,1,false)--tema
                      end
                    
                    end
                  
                  --motores
                  if (love.keyboard.isDown("a") and botoes.b_loja_cp  == false and itens_compra.indice == 1) and (carros.premiacao >= itens_compra.preco1) 
                     and (itens_compra.motor.pot_1 == false and itens_compra.motor.pot_2 == false 
                     and itens_compra.motor.pot_3 == false and aux_velocidade_player < 1300) then
                    
                     itens_compra.motor.pot_1 = true
                     itens_compra.motor.m = 1 
                     arquivo = io.open ("fontes/motor_f.txt", "w")
                     arquivo:write(itens_compra.motor.m)
                  
                     carros.drecremento_premiacao = carros.premiacao - itens_compra.preco1
             
                     botoes.b_loja_cp = false
                     play_som(som[13], 1, 1, false)
                     botoes.b_loja_cp = true -- comprou
                    
                     end
                  
                  if (love.keyboard.isDown("a") and botoes.b_loja_cp  == false and itens_compra.indice == 2) 
                     and (carros.premiacao >= itens_compra.preco2)
                     and (itens_compra.motor.pot_3 == false and itens_compra.motor.pot_2 == false  and aux_velocidade_player < 1400)  then
                    
                     itens_compra.motor.pot_2 = true
                     itens_compra.motor.m = 2
                     arquivo = io.open ("fontes/motor_f.txt", "w")
                     arquivo:write(itens_compra.motor.m)
                     carros.drecremento_premiacao = carros.premiacao - itens_compra.preco2
                 
                     botoes.b_loja_cp = false
                     play_som(som[13], 1, 1, false)
                     botoes.b_loja_cp = true -- comprou
                    
                    end
                  
                  if (love.keyboard.isDown("a") and botoes.b_loja_cp  == false) and (carros.premiacao >= itens_compra.preco3)
                     and (itens_compra.indice == 3 ) and itens_compra.motor.pot_3 == false  and aux_velocidade_player < 1500 then
                    
                     itens_compra.motor.pot_3 = true
                     itens_compra.motor.m  = 3
                     arquivo = io.open ("fontes/motor_f.txt", "w")
                     arquivo:write(itens_compra.motor.m)
                     carros.drecremento_premiacao = carros.premiacao - itens_compra.preco3
                   
                     botoes.b_loja_cp = false
                     play_som(som[13], 1, 1, false)
                     botoes.b_loja_cp = true -- comprou
                    
                    end
                   
                  if love.keyboard.isDown("s") and botoes.b_modo_l  == false then -- proxina fase
                      
                     if itens_compra.motor.pot_1 == false and itens_compra.motor.pot_2 == false and itens_compra.motor.pot_3 == false then
                        carros.drecremento_premiacao = carros.premiacao - 0
                        arquivo = io.open ("fontes/premio_f.txt", "w")
                        arquivo:write(carros.drecremento_premiacao)
                  
                        elseif itens_compra.motor.pot_1 == true then
                               carros.drecremento_premiacao = carros.premiacao - itens_compra.preco1
                               arquivo = io.open ("fontes/premio_f.txt", "w")
                               arquivo:write(carros.drecremento_premiacao)
                        elseif itens_compra.motor.pot_2 == true then
                               carros.drecremento_premiacao = carros.premiacao - itens_compra.preco2
                               arquivo = io.open ("fontes/premio_f.txt", "w")
                               arquivo:write(carros.drecremento_premiacao)
                   
                        elseif itens_compra.motor.pot_3 == true then
                               carros.drecremento_premiacao = carros.premiacao - itens_compra.preco3
                               arquivo = io.open ("fontes/premio_f.txt", "w")
                               arquivo:write(carros.drecremento_premiacao)
                  
                       end 

                  botoes.b_loja_ct = true -- proxima corrida
                  botoes.b_modo_h = true
                  botoes.b_loja = false
                  botoes.trava = true -- trava
                  play_som(som[12], 1, 1, false)
                             
                if fase == 1 and  botoes.b_loja_ct == true then
                          
                    reset()
                    fase = 2 
                    botoes.b_loja_ct = false

                   end
                   
                if fase == 2 and  botoes.b_loja_ct == true then
                 
                   reset()
                   fase = 3
                   botoes.b_loja_ct = false
                   
                   
                  
                  end  
                    
                if fase == 3 and  botoes.b_loja_ct == true then
                         
                   reset()
                   fase = 4
                   botoes.b_loja_ct = false
                        
                  end 
                    
                if fase == 4 and  botoes.b_loja_ct == true then
                      
                   reset()
                   fase = 5
                   botoes.b_loja_ct = false
                      
                   end 
                  
                if fase == 5 and  botoes.b_loja_ct == true then
                      
                   reset()
                   fase = 6
                   botoes.b_loja_ct = false
                      
                  end 
                  
                if fase == 6 and  botoes.b_loja_ct == true then
                         
                   reset()
                   fase = 7
                   botoes.b_loja_ct = false
                          
                  end 
                      
                      
                if  botoes.b_modo_h == true and  botoes.b_modo_l == false and (fase >  pista.progresso)  then  
                    pista.progresso = fase -- variavel a ser gravado no arquivo
                    arquivo = io.open ("fontes/save_game_f.txt", "w")
                    arquivo:write (pista.progresso)
                   
                    elseif  botoes.b_modo_h == true and  botoes.b_modo_l == false and (pista.progresso == 9)  then  
                      
                            arquivo = io.open ("fontes/save_fase_f.txt", "w")
                            arquivo:write (fase)
                   
                  end 
                    
                    reset()
              
              end         
                      
          end

         if (fase == 7 and  botoes.b_resultado == true and  maquina_1.chegada == true and botoes.b_modo_l == true) then
                   
            fase = 8 -- condição de reset da fase 7 modo livre

          end  


          if (fase == 7 and  botoes.b_resultado == true and  maquina_1.chegada == true and botoes.b_modo_l == false) then-- termino do jogo
                   
              fase = 8 -- fim do jogo
              botoes.b_loja_ct = false
                        
               
            end           
          
          if fase == 8 and botoes.b_resultado == true and  maquina_1.chegada == true and atributo.posicao >= 2 and botoes.b_modo_l == false then
                       
             timer.resultado_f = timer.resultado_f + dt
            if timer.resultado_f >= 5  then
               fase = 7
              end
            
            if love.keyboard.isDown("a") then -- repitir corrida
               reset()
               play_som(som[12], 1, 1, false)
              end
              
            end
                    
          if fase == 8 and maquina_1.chegada == true and atributo.posicao == 1 and botoes.b_modo_l == false  then     
                         
             timer.resultado_f = timer.resultado_f + dt
             if timer.resultado_f >= 5  then
                            
                fase = 9 -- fim de jogo
                itens_compra.motor.m = 0 --voltando configuração do motor 
                carros.premiacao = 0 -- voltando premiação
                pista.progresso = fase
                arquivo = io.open ("fontes/save_game_f.txt", "w")
                arquivo:write (pista.progresso)
                          
                arquivo = io.open ("fontes/premio_f.txt", "w")
                arquivo:write (carros.premiacao)
                          
                arquivo = io.open ("fontes/motor_f.txt", "w")
                arquivo:write (itens_compra.motor.m)
                  
                arquivo = io.open ("fontes/save_fase_f.txt", "w")
                arquivo:write (1)

                end
                         
            end       
                  
          if fase == 8 and botoes.b_resultado == true and  maquina_1.chegada == true and atributo.posicao >= 2 
             and botoes.b_modo_l == false and love.keyboard.isDown("s") then  --abandona   
                         
             function love.keyreleased(key)
                      if key == "s" then
                      -- abandonar
                         fase = 1
                         botoes.b_modo_h = false -- modo estória
                         botoes.b_modo_l = false -- modo livre
                         botoes.b_selecao_c = false -- selecao carro
                         botoes.b_selecao_c_v = false -- voltar
                         botoes.b_selecao_pista = false
                         botoes.b_loja = false --condição da loja 
                         botoes.b_loja_cp = false -- comprar
                         botoes.b_loja_ct = false -- ir p/ corrida
                         botoes.b_selecao_p = false -- seleção de pista
                         botoes.b_selecao_p_v = false -- voltar
                         reset()
                         play_som(som[11], 1, 1, false)
                        
                         end
               end
              
            end

          if fase == 9 then
                
             timer.final = timer.final + dt
             if timer.final >= 10 then
                            
                botoes.libera_super_carro = true -- carro especial
                fase = 1
                botoes.b_modo_h = false -- modo estória
                botoes.b_modo_l = false -- modo livre
                botoes.b_selecao_c = false -- selecao carro
                botoes.b_selecao_c_v = false -- voltar
                botoes.b_selecao_pista = false
                botoes.b_loja = false --condição da loja 
                botoes.b_loja_cp = false -- comprar
                botoes.b_loja_ct = false -- ir p/ corrida
                botoes.b_selecao_p = false -- seleção de pista
                botoes.b_selecao_p_v = false -- voltar
                reset() 
                          
              end
                
            end

          if (botoes.b_loja == false and botoes.b_circuito == false) or ativa_primeira_pista == true then
            
            timer.proxima_pista = timer.proxima_pista + dt
                   
            if timer.proxima_pista >= 7 then
                ativa_primeira_pista = false      
                botoes.b_circuito = true
                timer.proxima_pista = 0
                
              end
   
            end
                    
  end
 
 --som da largada
   if math.floor(timer.largada) == 12 then
      if not som[10]:isPlaying()  then
         play_som(som[10], 1, 1.3, false)
        end    
      end
   Controle_telas()

  if (botoes.b_modo_h == true or botoes.b_modo_l == true) and botoes.b_selecao_c == true then
    
     timer.largada = timer.largada + dt 
      
     fases()
     Chegada()
     
     if math.floor(timer.largada) > 11 and fase ~= 8 and fase ~= 9 then -- modificar
   
        fases()
        Colisao()
        Controle()
        I_A_rota()
        Explosao()
        Geracao_Itens()
        Aciona_itens()
        I_A_Itens()
        Tema_Musical()
       end
   

  end

  
 
   function Chegada()  
  
           -- player chegando   mudar     
          if  identificadores.volta < 5  then-- player 
    
               carros.t = timer.largada
               aux_p = ((250/ carros.t) * 50)
     
            end         
         
         --maquina chegando 
          if   identificadores.volta_m1 >= 5 and maquina_1.chegada == false  then              
                      
               maquina_1.t = timer.largada   
               maquina_1.chegada = true       
            
            end
         
         if  identificadores.volta_m2 >= 5 and maquina_2.chegada == false  then              
                      
               maquina_2.t = timer.largada       
               maquina_2.chegada = true       
                  
            end
         
         if  identificadores.volta_m3 >= 5 and maquina_3.chegada == false    then              
                      
               maquina_3.t = timer.largada
               maquina_3.chegada = true       
                  
            end
    
         if  identificadores.volta_m4 >= 5 and maquina_4.chegada == false   then              
                      
               maquina_4.t = timer.largada
               maquina_4.chegada = true       
                  
            end
        
        if (identificadores.volta >= 5 and identificadores.volta_m1 >= 5 and identificadores.volta_m2 >= 5 
           and identificadores.volta_m3 >= 5 and identificadores.volta_m4 >= 5) or ((fase == 8 and identificadores.volta >= 5 and identificadores.volta_m1 >= 5))  then
        
        --posição do player 
          if (fase <= 6 and (carros.t < maquina_1.t) and (carros.t < maquina_2.t) and (carros.t < maquina_3.t) and (carros.t < maquina_4.t)) 
          or ( fase == 8 and (carros.t < maquina_1.t))  then-- primeiro
          
          px_ , py_ = 800, 110
          atributo.posicao = 1
        elseif (fase <= 6 and ((carros.t > maquina_1.t) and (carros.t < maquina_2.t) and (carros.t < maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t > maquina_2.t) and (carros.t < maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t < maquina_2.t) and (carros.t > maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t < maquina_2.t) and (carros.t < maquina_3.t) and (carros.t > maquina_4.t)))
               or (fase == 8 and (carros.t > maquina_1.t))then --segundo
          px_ , py_ = 800, 210
         atributo.posicao = 2
        elseif ((carros.t > maquina_1.t) and (carros.t > maquina_2.t) and (carros.t < maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t > maquina_1.t) and (carros.t < maquina_2.t) and (carros.t > maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t > maquina_1.t) and (carros.t < maquina_2.t) and (carros.t < maquina_3.t) and (carros.t > maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t > maquina_2.t) and (carros.t > maquina_3.t) and (carros.t < maquina_4.t)) or 
               ((carros.t < maquina_1.t) and (carros.t > maquina_2.t) and (carros.t < maquina_3.t) and (carros.t > maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t < maquina_2.t) and (carros.t > maquina_3.t) and (carros.t > maquina_4.t)) then --terceiro
          px_ , py_ = 800, 310
          atributo.posicao = 3
        elseif ((carros.t > maquina_1.t) and (carros.t > maquina_2.t) and (carros.t > maquina_3.t) and (carros.t < maquina_4.t)) or
               ((carros.t > maquina_1.t) and (carros.t < maquina_2.t) and (carros.t > maquina_3.t) and (carros.t > maquina_4.t)) or
               ((carros.t > maquina_1.t) and (carros.t > maquina_2.t) and (carros.t < maquina_3.t) and (carros.t > maquina_4.t)) or
               ((carros.t < maquina_1.t) and (carros.t > maquina_2.t) and (carros.t > maquina_3.t) and (carros.t > maquina_4.t)) then --quarto
          px_ , py_ = 800, 410
          atributo.posicao = 4
        elseif ((carros.t > maquina_1.t) and (carros.t > maquina_2.t) and (carros.t > maquina_3.t) and (carros.t > maquina_4.t)) then --quinto
           px_ , py_ = 800, 510
           atributo.posicao = 5 
          
          end
           
      --posição da maquina1 
          if (fase <= 6 and (maquina_1.t < carros.t ) and (maquina_1.t < maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t < maquina_4.t))
              or (fase == 8 and maquina_1.t < carros.t)then-- primeiro
          
          pm1x , pm1y = 800, 110
          
        elseif ( fase <= 6 and ((maquina_1.t > carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t< maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t < maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t < maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t > maquina_4.t))) or
                (fase == 8 and maquina_1.t > carros.t)  then --segundo
          pm1x , pm1y = 800, 210
          
        elseif ((maquina_1.t > carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t < maquina_4.t)) or
               ((maquina_1.t > carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t < maquina_4.t)) or
               ((maquina_1.t > carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t > maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t < maquina_4.t)) or 
               ((maquina_1.t < carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t > maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t > maquina_4.t)) then --terceiro
          pm1x , pm1y = 800, 310
          
        elseif ((maquina_1.t > carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t < maquina_4.t)) or
               ((maquina_1.t > carros.t) and (maquina_1.t < maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t > maquina_4.t)) or
               ((maquina_1.t > carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t < maquina_3.t) and (maquina_1.t > maquina_4.t)) or
               ((maquina_1.t < carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t > maquina_4.t)) then --quarto
          pm1x , pm1y = 800, 410
          
        elseif ((maquina_1.t > carros.t) and (maquina_1.t > maquina_2.t) and (maquina_1.t > maquina_3.t) and (maquina_1.t > maquina_4.t)) then --quinto
           pm1x , pm1y = 800, 510
        
          end
      
        --posição da maquina2 
        if fase <= 6 then
        if (maquina_2.t < carros.t ) and (maquina_2.t < maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t < maquina_4.t) then-- primeiro
          
          pm2x , pm2y = 800, 110
          
        elseif ((maquina_2.t > carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t< maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t < maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t < maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t > maquina_4.t)) then --segundo
          pm2x , pm2y = 800, 210
          
        elseif ((maquina_2.t > carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t < maquina_4.t)) or
               ((maquina_2.t > carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t < maquina_4.t)) or
               ((maquina_2.t > carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t > maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t < maquina_4.t)) or 
               ((maquina_2.t < carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t > maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t > maquina_4.t)) then --terceiro
          pm2x , pm2y = 800, 310
          
        elseif ((maquina_2.t > carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t < maquina_4.t)) or
               ((maquina_2.t > carros.t) and (maquina_2.t < maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t > maquina_4.t)) or
               ((maquina_2.t > carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t < maquina_3.t) and (maquina_2.t > maquina_4.t)) or
               ((maquina_2.t < carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t > maquina_4.t)) then --quarto
          pm2x , pm2y = 800, 410
          
        elseif ((maquina_2.t > carros.t) and (maquina_2.t > maquina_1.t) and (maquina_2.t > maquina_3.t) and (maquina_2.t > maquina_4.t)) then --quinto
           pm2x , pm2y = 800, 510
        
          end
      --posição da maquina3 
        if (maquina_3.t < carros.t ) and (maquina_3.t < maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t < maquina_4.t) then-- primeiro
          
          pm3x , pm3y = 800, 110
          
        elseif ((maquina_3.t > carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t< maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t < maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t < maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t > maquina_4.t)) then --segundo
          pm3x , pm3y = 800, 210
          
        elseif ((maquina_3.t > carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t < maquina_4.t)) or
               ((maquina_3.t > carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t < maquina_4.t)) or
               ((maquina_3.t > carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t > maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t < maquina_4.t)) or 
               ((maquina_3.t < carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t > maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t > maquina_4.t)) then --terceiro
          pm3x , pm3y = 800, 310
          
        elseif ((maquina_3.t > carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t < maquina_4.t)) or
               ((maquina_3.t > carros.t) and (maquina_3.t < maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t > maquina_4.t)) or
               ((maquina_3.t > carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t < maquina_2.t) and (maquina_3.t > maquina_4.t)) or
               ((maquina_3.t < carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t > maquina_4.t)) then --quarto
          pm3x , pm3y = 800, 410
          
        elseif ((maquina_3.t > carros.t) and (maquina_3.t > maquina_1.t) and (maquina_3.t > maquina_2.t) and (maquina_3.t > maquina_4.t)) then --quinto
           pm3x , pm3y = 800, 510
        
          end
      --posição da maquina4 
        if (maquina_4.t < carros.t ) and (maquina_4.t < maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t < maquina_3.t) then-- primeiro
          
          pm4x , pm4y = 800, 110
          
        elseif ((maquina_4.t > carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t > maquina_3.t)) then --segundo
          pm4x , pm4y = 800, 210
          
        elseif ((maquina_4.t > carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t > carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t > carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t > maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t < maquina_3.t)) or 
               ((maquina_4.t < carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t > maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t > maquina_3.t)) then --terceiro
          pm4x , pm4y = 800, 310
          
        elseif ((maquina_4.t > carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t < maquina_3.t)) or
               ((maquina_4.t > carros.t) and (maquina_4.t < maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t > maquina_3.t)) or
               ((maquina_4.t > carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t < maquina_2.t) and (maquina_4.t > maquina_3.t)) or
               ((maquina_4.t < carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t > maquina_3.t)) then --quarto
          pm4x , pm4y = 800, 410
          
        elseif ((maquina_4.t > carros.t) and (maquina_4.t > maquina_1.t) and (maquina_4.t > maquina_2.t) and (maquina_4.t > maquina_3.t)) then --quinto
           pm4x , pm4y = 800, 510
        
          end
        
        end
        
        --premiação
        
      if premix == false then
          
        if carros.validar_premiacao == true then
           carros.premiacao = carros.premiacao + ((250/ carros.t) * 50)
              
           premix = true 
           
          end
              
        end 
        
        maquina_1.premiacao = ((250/maquina_1.t) * 50)
        
        if fase <= 6 then
           maquina_2.premiacao = ((250/maquina_2.t) * 50)
           maquina_3.premiacao = ((250/maquina_3.t) * 50)
           maquina_4.premiacao = ((250/maquina_4.t) * 50)
          end
      
      end
    
  end
  
   function fases()
     
            if itens_compra.motor.pot_1 == true and fase <= 5 and carros.selecao <= 4 then -- motor 1
       
              aux_velocidade_player =  1300
              carros.constante_aceleração1 = 310
                
               end
       
            if itens_compra.motor.pot_2 == true and carros.selecao <= 4 then -- motor 2
        
                aux_velocidade_player = 1400
                carros.constante_aceleração1 = 330

              end 
        
            if itens_compra.motor.pot_3 == true and carros.selecao <= 4 then -- motor 3
        
              aux_velocidade_player = 1500
              carros.constante_aceleração1 = 350
                    
              end 
      
            if carros.selecao == 5 then
     
               aux_velocidade_player = 1550
               carros.constante_aceleração1 = 300
     
              end
     
            if fase == 1 then--primeira fase(circuito)

              identificadores.x1 = pista.x + 860
              identificadores.y1 = pista.y + 2900
      
              identificadores.x2 = pista.x + 860
              identificadores.y2 = pista.y + 1
      
              identificadores.x3 = pista.x + 7520
              identificadores.y3 = pista.y + 1
      
              identificadores.x4 = pista.x + 7520
              identificadores.y4 = pista.y + 2920
  
              identificadores.x5 = pista.x + 1560
              identificadores.y5 = pista.y + 2900
      
                if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                
                    maquina_1.y = pista.y + 3400
                    missil.xm1_ = maquina_1.x  -- missil recebendo posição
                    missil.ym1_ = maquina_1.y
       
                  end
      
                if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                    maquina_2.y = pista.y + 3200
                  end
                if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                    maquina_3.y = pista.y + 3400
                  end
                if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                    maquina_4.y = pista.y + 3200
                  end
      
               end
  
            if fase == 2 then--primeira fase(circuito)

               identificadores.x1 = pista.x + 1180
               identificadores.y1 = pista.y + 2950
      
               identificadores.x2 = pista.x + 1180
               identificadores.y2 = pista.y + 1
      
               identificadores.x4 = pista.x + 7600
               identificadores.y4 = pista.y + 2950
      
               identificadores.x3 = pista.x + 7600
               identificadores.y3 = pista.y + 1000
      
               identificadores.x5 = pista.x + 1560
               identificadores.y5 = pista.y + 2900
      
               limitador16.x = pista.x + 4710
               limitador16.y = pista.y - 550

                if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                  
                    maquina_1.y = pista.y + 3500
                    missil.xm1_ = maquina_1.x  -- missil recebendo posição
                    missil.ym1_ = maquina_1.y
   
                  end
      
                if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                    maquina_2.y = pista.y + 3300
                  end
                if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                    maquina_3.y = pista.y + 3500
                  end
                if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                    maquina_4.y = pista.y + 3300
                  end
 
                if aux_velocidade_player < 1150 then
                   aux_velocidade_player = 1150 
                  end
      
                  maquina_1.motor.velocidade = 1050
                  maquina_2.motor.velocidade = 1000
                  maquina_3.motor.velocidade = 1050
                  maquina_4.motor.velocidade = 1000

               end
  
            if fase == 3 then--primeira fase(circuito)

                if aux_velocidade_player < 1200  then
                   aux_velocidade_player = 1200 -- auxiliar de velocidade
                  end
      
                  maquina_1.motor.velocidade = 1190
                  maquina_2.motor.velocidade = 1180
                  maquina_3.motor.velocidade = 1100
                  maquina_4.motor.velocidade = 1150
            
                  identificadores.x1 = pista.x + 650
                  identificadores.y1 = pista.y + 2950
      
                  identificadores.x2 = pista.x + 3500
                  identificadores.y2 = pista.y + 1
      
                  identificadores.x3 = pista.x + 7590
                  identificadores.y3 = pista.y + 1
      
                  identificadores.x4 = pista.x + 5030
                  identificadores.y4 = pista.y + 3000
      
                  identificadores.x5 = pista.x + 1560
                  identificadores.y5 = pista.y + 2900
      
                  limitador16.x = pista.x + 651 -- posição da mureta de pneus 1 horizontal
                  limitador16.y = pista.y + 1485  
                  
                  carros.y = 550
              
              if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
      
                  maquina_1.y = pista.y + 3600
                  missil.xm1_ = maquina_1.x  -- missil recebendo posição
                  missil.ym1_ = maquina_1.y
  
                end
      
              if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                  maquina_2.y = pista.y + 3400
                end
      
              if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                  maquina_3.y = pista.y + 3600
                end
              
              if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                  maquina_4.y = pista.y + 3400
                end
    
              end
  
            if fase == 4 then--primeira fase(circuito)

              if aux_velocidade_player < 1250 then
                 aux_velocidade_player = 1250 -- auxiliar de velocidade
                end
      
              maquina_1.motor.velocidade = 1200
              maquina_2.motor.velocidade = 1250
              maquina_3.motor.velocidade = 1190
              maquina_4.motor.velocidade = 1180
      
              identificadores.x1 = pista.x + 650
              identificadores.y1 = pista.y + 2950
      
              identificadores.x2 = pista.x + 3500
              identificadores.y2 = pista.y + 1
      
              identificadores.x3 = pista.x + 7590
              identificadores.y3 = pista.y + 2000
      
              identificadores.x4 = pista.x + 5030
              identificadores.y4 = pista.y + 3000
      
              identificadores.x5 = pista.x + 1560
              identificadores.y5 = pista.y + 2900
      
      
            if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                
                maquina_1.y = pista.y + 3500

              end
      
              missil.xm1_ = maquina_1.x  -- missil recebendo posição
              missil.ym1_ = maquina_1.y
  
            if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                maquina_2.y = pista.y + 3300
              end
      
            if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                maquina_3.y = pista.y + 3500
              end
            if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                maquina_4.y = pista.y + 3300
              end
    
    end
  
            if fase == 5 then--primeira fase(circuito)

              if aux_velocidade_player < 1300 then
                 aux_velocidade_player = 1300 -- auxiliar de velocidade
                end
      
                maquina_1.motor.velocidade = 1250
                maquina_2.motor.velocidade = 1200
                maquina_3.motor.velocidade = 1240
                maquina_4.motor.velocidade = 1230
      
                identificadores.x1 = pista.x + 700
                identificadores.y1 = pista.y + 2950
      
                identificadores.x2 = pista.x + 700
                identificadores.y2 = pista.y + 1
      
                identificadores.x3 = pista.x + 7550
                identificadores.y3 = pista.y + 1
      
                identificadores.x4 = pista.x + 7550
                identificadores.y4 = pista.y + 2950
      
                identificadores.x5 = pista.x + 1560
                identificadores.y5 = pista.y + 2900
      
            if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                maquina_1.y = pista.y + 3425   -- posição inicial x
              end

              missil.xm1_ = maquina_1.x  -- missil recebendo posição
              missil.ym1_ = maquina_1.y

            if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                maquina_2.y = pista.y + 3200
              end
      
            if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                maquina_3.y = pista.y + 3425 -- posição inicial y
              end
      
            if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                maquina_4.y = pista.y + 3200
              end
          end
  
            if fase == 6 then--primeira fase(circuito)

              if aux_velocidade_player < 1350 then
                 aux_velocidade_player = 1350 -- auxiliar de velocidade
                end
      
                maquina_1.motor.velocidade = 1300
                maquina_2.motor.velocidade = 1325
                maquina_3.motor.velocidade = 1290
                maquina_4.motor.velocidade = 1280
      
                identificadores.x1 = pista.x + 600
                identificadores.y1 = pista.y + 2200
      
                identificadores.x2 = pista.x + 3500
                identificadores.y2 = pista.y + 1
      
                identificadores.x3 = pista.x + 7590
                identificadores.y3 = pista.y + 800
      
                identificadores.x4 = pista.x + 5330
                identificadores.y4 = pista.y + 3000
      
                identificadores.x5 = pista.x + 1740
                identificadores.y5 = pista.y + 2900
                
                 carros.y = 550
                 carros.x = 950
                  
              if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                  maquina_1.y = pista.y + 3600
                  maquina_1.x = 750
                end
     
                  missil.xm1_ = maquina_1.x  -- missil recebendo posição
                  missil.ym1_ = maquina_1.y
  
              if  acima_m2 == false and abaixo_m2 == false and direita_m2 == false and esquerda_m2 == false then
                  maquina_2.y = pista.y + 3400

                end
      
              if  acima_m3 == false and abaixo_m3 == false and direita_m3 == false and esquerda_m3 == false then
                  maquina_3.y = pista.y + 3600
                  maquina_3.x = 1150 
      
                end
      
              if  acima_m4 == false and abaixo_m4 == false and direita_m4 == false and esquerda_m4 == false then
                  maquina_4.y = pista.y + 3400
      
                end
   
            end
    
  
  
  
            if fase == 7 then--primeira fase(circuito)

              carros.y = 690
              carros.x = 550

              if  acima_m1 == false and abaixo_m1 == false and direita_m1 == false and esquerda_m1 == false then
                  maquina_1.y = pista.y + 3425   -- posição inicial y
                  maquina_1.x = pista.x + 1701   -- posição inicial x
                end

                  missil.xm1_ = maquina_1.x  -- missil recebendo posição
                  missil.ym1_ = maquina_1.y
  
              if aux_velocidade_player < 1400 then
                 aux_velocidade_player = 1400 -- auxiliar de velocidade
                end
      
                maquina_1.motor.velocidade = 1350      
                identificadores.x1 = pista.x + 550
                identificadores.y1 = pista.y + 2950
      
                identificadores.x2 = pista.x + 6940
                identificadores.y2 = pista.y + 1
      
                identificadores.x3 = pista.x + 7790
                identificadores.y3 = pista.y + 1
      
                identificadores.x4 = pista.x + 4900
                identificadores.y4 = pista.y + 2950

                identificadores.x5 = pista.x + 1560
                identificadores.y5 = pista.y + 2900
  
            end
     
  end

  if pista.progresso == 9 then
             
             botoes.libera_super_carro = true
          for line in io.lines ("fontes/save_fase_f.txt") do  
              if tonumber(line) > 1 then
              fase = tonumber(line);
 
                end
            
          end
          
      elseif pista.progresso ~= 9 then
             fase = pista.progresso
      end


 function reset()

  love.audio.stop(tema[fase])
  carros.frame = 10
  timer.resultado_f = 0
  botoes.b_circuito = false
  timer.largada = 0
  botoes.b_loja_cp  = false
  aux_tempo = false
  maquina_1.chegada = false
  maquina_2.chegada = false
  maquina_3.chegada = false
  maquina_4.chegada = false
  premix = false
    
  carros.x = 650
  carros.y = 350-- posição padrão do jogador
    
  maquina_1.x = 550  -- posição inicial x
  maquina_1.y = 475 -- posição inicial y
  
  maquina_2.x = 850  -- posição inicial x
  maquina_2.y = 375 -- posição inicial y

  maquina_3.x = 1050  -- posição inicial x
  maquina_3.y = 475 -- posição inicial y

  maquina_4.x = 1250  -- posição inicial x
  maquina_4.y = 375 -- posição inicial y
    
  pista.x = - 1151
  pista.y = - 2950
    
  muro1.x = - 1151
  muro1.y =  879
  muro2.x = - 1151
  muro2.y =  - 2970
  muro3.x = - 1171
  muro3.y =  - 2950
  muro4.x = 7249
  muro4.y =  - 2950
    
  limitador1.x = - 280   -- posição da mureta de pneus 1 horizontal
  limitador1.y = - 2190

  limitador2.x = - 460 -- posição da mureta de pneus 1 horizontal
  limitador2.y = -2100

  limitador3.x =  4275 -- posição da mureta de pneus 1 horizontal
  limitador3.y = -2100

  limitador4.x =  2410 -- posição da mureta de pneus 1 horizontal
  limitador4.y = - 2950
  
  limitador5.x =  1710 -- posição da mureta de pneus 1 horizontal
  limitador5.y =  - 100
  
  limitador6.x =  25 -- posição da mureta de pneus 1 horizontal
  limitador6.y =  - 2150
 
  limitador7.x =  3000 -- posição da mureta de pneus 1 horizontal
  limitador7.y =  - 1100

  limitador16.x =   3600 -- posição da mureta de pneus 1 horizontal
  limitador16.y =  - 2850
  
  limitador8.x =   - 600 -- posição da mureta de pneus 1 horizontal
  limitador8.y =  - 2350

  limitador9.x =   - 600 -- posição da mureta de pneus 1 horizontal
  limitador9.y =  - 1400
  
  limitador10.x =   -600 -- posição da mureta de pneus 1 horizontal
  limitador10.y =  - 300
  
  limitador11.x =   5790 -- posição da mureta de pneus 1 horizontal
  limitador11.y =  - 2400
  
  limitador12.x =   4300 -- posição da mureta de pneus 1 horizontal
  limitador12.y =  200
  
  limitador13.x =   1950 -- posição da mureta de pneus 1 horizontal
  limitador13.y =  - 2900
  
  limitador14.x =   3225 -- posição da mureta de pneus 1 horizontal
  limitador14.y =  - 1850
  
  limitador15.x =   3800 -- posição da mureta de pneus 1 horizontal
  limitador15.y =  - 390
 
  limitador16.x = - 500 -- posição da mureta de pneus 1 horizontal
  limitador16.y =  - 1465

  limitador17.x =  2050 -- posição da mureta de pneus 1 horizontal
  limitador17.y =  - 2375
 
  limitador18.x =  4475 -- posição da mureta de pneus 1 horizontal
  limitador18.y =  - 75
 
  limitador19.x =  - 1370 -- posição da mureta de pneus 1 horizontal
  limitador19.y =  - 3050

  limitador20.x =  - 500 -- posição da mureta de pneus 1 horizontal
  limitador20.y =  - 200
 
  limitador21.x =  - 500 -- posição da mureta de pneus 1 horizontal
  limitador21.y =  - 1575
  
  limitador22.x =  1910 -- posição da mureta de pneus 1 horizontal
  limitador22.y =  - 2400
  
  limitador23.x =  - 1450 -- posição da mureta de pneus 1 horizontal
  limitador23.y =  - 3125
  
  limitador24.x =   3100 -- posição da mureta de pneus 1 horizontal
  limitador24.y =  - 2970
  
  limitador25.x =  - 525 -- posição da mureta de pneus 1 horizontal
  limitador25.y =  - 1400
  
  limitador26.x =  1900 -- posição da mureta de pneus 1 horizontal
  limitador26.y =  - 2350
  
  limitador27.x =  - 1170 -- posição da mureta de pneus 1 horizontal
  limitador27.y =  - 3000
  
  limitador28.x =  4760 -- posição da mureta de pneus 1 horizontal
  limitador28.y =  - 3000
  
  limitador29.x =  - 2380 -- posição da mureta de pneus 1 horizontal
  limitador29.y =  - 50
  
  limitador30.x =  4760 -- posição da mureta de pneus 1 horizontal
  limitador30.y =  - 50
  
  limitador31.x =  700 -- posição da mureta de pneus 1 horizontal
  limitador31.y =  - 600
  
   seta.x1 = - 460
   seta.y1 = 354.856
   seta.r1 = - 1.57 
  
   seta.x2 = - 660
   seta.y2 = - 2355.144
   seta.r2 = 0
  
   seta.x3 = 6510
   seta.y3 = - 2535.144
   seta.r3 = 1.56
  
   seta.x4 = 6700
   seta.y4 = 174.855
   seta.r4 = 3.14 
     
   -- pista 2  
   seta.r5 =  - 1.57
   seta.x5 =  - 220
   seta.y5 = 524.856

   seta.r6=  - 1.57
   seta.x6 =  - 740
   seta.y6 = 524.856

   seta.r7=  0
   seta.x7=  - 610
   seta.y7 = -2375.144

   seta.r8=  1.57 
   seta.x8=  3080
   seta.y8 = -2515.144

   seta.r9 = - 3.13 
   seta.x9 =  3290
   seta.y9 = - 1565.144

   seta.r10 = - 4.6999
   seta.x10 = 6630
   seta.y10 = - 1445.144

   seta.r11 = - 3.14
   seta.x11 = 6780
   seta.y11 = 354.856

--fase 3
   seta.r12 = - 1.57
   seta.x12 = - 740
   seta.y12 = 584.856

   seta.r13 = 0 
   seta.x13 = - 840
   seta.y13 = - 1595.144

   seta.r14 = 1.56
   seta.x14 = 1600
   seta.y14 = - 1805.144

   seta.r15 = 0
   seta.x15 = 1670
   seta.y15 = - 2545.144

   seta.r16 = 1.56
   seta.x16 = 6580
   seta.y16 = - 2675.144

   seta.r17 = 3.14
   seta.x17 = 6720
   seta.y17 = - 485.144

   seta.r18 = 4.699
   seta.x18 = 4150
   seta.y18 = - 275.144

   seta.r19 = 3.14
   seta.x19 = 4180
   seta.y19 = 454.855

  --fase 4
   seta.r20 = -1.57
   seta.x20 = -690
   seta.y20 = 514.856

   seta.r21 = 0
   seta.x21 = -850
   seta.y21 = -1705.144

   seta.r22 = 1.56
   seta.x22 = 1510
   seta.y22 = -1915.144

   seta.r23 = 0
   seta.x23 = 1610
   seta.y23 = -2565.144

   seta.r24 = 1.56
   seta.x24 = 2690
   seta.y24 = - 2700.144 

   seta.r25 = 3.16
   seta.x25 = 2840
   seta.y25 = -705.144

   seta.r26 = 1.56
   seta.x26 = 6770
   seta.y26 = -565.144

   seta.r27 = 3.15
   seta.x27 = 6880
   seta.y27 = 344.855
  
  -- fase 6
   seta.r28 =  - 1.57
   seta.x28 = - 690
   seta.y28 = 374.856

   seta.r29 = 0
   seta.x29 = - 820
   seta.y29 = - 2325.144

   seta.r30 = 1.58
   seta.x30 = 1910
   seta.y30 = - 2475.144

   seta.r31 = 3.15
   seta.x31 = 2260
   seta.y31 = - 325.144

   seta.r32 = 1.58
   seta.x32 = 3780
   seta.y32 =  -385.144

   seta.r33 = 0
   seta.x33 = 3880
   seta.y33 = - 2325.144

   seta.r34 = 1.57
   seta.x34 = 6639.999
   seta.y34 =  - 2465.144

   seta.r35 = 3.14
   seta.x35 = 6799.999
   seta.y35 = 204.855
    --fase 8
   seta.r36 = - 1.57
   seta.x36 = 490
   seta.y36 = 604.856

   seta.r37 = 0 
   seta.x37 = 320
   seta.y37 = - 225.144

   seta.r38 = - 1.57
   seta.x38 = - 700
   seta.y38 = - 355.144

   seta.r39 = 0 
   seta.x39 = - 860
   seta.y39 = - 1565.144

   seta.r40 = 1.57
   seta.x40 = 1470
   seta.y40 =  - 1775.144

   seta.r41 = 0
   seta.x41 = 1560
   seta.y41 =  - 2505.144

   seta.r42 = 1.58
   seta.x42 = 4360
   seta.y42 =  - 2655.144

   seta.r43 = 3.15
   seta.x43 = 4520
   seta.y43 =  - 1855.144

   seta.r44 = 1.58
   seta.x44 = 6750
   seta.y44 =  - 1735.144

   seta.r45 = 3.14
   seta.x45 = 6920
   seta.y45 =  - 495.143

   seta.r46 = 4.709
   seta.x46 = 4530
   seta.y46 =  - 285.143

   seta.r47 = 3.14
   seta.x47 = 4500
   seta.y47 = 434.856

  -- fase 10
   seta.r48 = - 1.57
   seta.x48 = - 810
   seta.y48 = 624.856

   seta.r49 = 0
   seta.x49 = - 940
   seta.y49 = - 2515.144

   seta.r50 = 1.56
   seta.x50 = 1580
   seta.y50 = - 2635.144

   seta.r51 = 3.14
   seta.x51 = 1740
   seta.y51 = - 1775.144

   seta.r52 = 1.57
   seta.x52 = 2800
   seta.y52 = - 1695.144

   seta.r53 = 3.14
   seta.x53 = 2990
   seta.y53 = - 685.143

   seta.r54 = 1.56
   seta.x54 = 5400
   seta.y54 = - 655.143

   seta.r55 = 0
   seta.x55 = 5490
   seta.y55 = - 2575.144

   seta.r56 = 1.57
   seta.x56 = 6770
   seta.y56 = - 2695.144

   seta.r57 = 3.15
   seta.x57 = 6920
   seta.y57 = - 155.143

   seta.r58 = 4.71
   seta.x58 = 4120
   seta.y58 = 4.856

   seta.r59 = 3.14
   seta.x59 = 4050
   seta.y59 = 524.856

   timer.largada = 0
   identificadores.volta = 0
   identificadores.id_player = 0
   identificadores.id_m1 = 0
   identificadores.id_m2 = 0
   identificadores.id_m3 = 0
   identificadores.id_m4 = 0
   identificadores.volta_m1 = 0
   identificadores.volta_m2 = 0
   identificadores.volta_m3 = 0
   identificadores.volta_m4 = 0
   aceleracao.carro1 = 0
   aceleracao.maquina_1 = 0
   aceleracao.maquina_2 = 0
   aceleracao.maquina_3 = 0
   aceleracao.maquina_4 = 0
    
   direita_m1 = false -- bandeiras para rotas da IA
   esquerda_m1 = false
   acima_m1 = false
   abaixo_m1 = false
  
   direita_m2 = false -- bandeiras para rotas da IA
   esquerda_m2 = false
   acima_m2 = false
   abaixo_m2 = false
  
   direita_m3 = false -- bandeiras para rotas da IA
   esquerda_m3 = false
   acima_m3 = false
   abaixo_m3 = false
  
   direita_m4 = false -- bandeiras para rotas da IA
   esquerda_m4 = false
   acima_m4 = false
   abaixo_m4 = false
    
   maquina_1.frame = 10
   maquina_2.colisao = 0
   maquina_2.frame = 10
   maquina_3.colisao = 0
   maquina_3.frame = 10
   maquina_4.colisao = 0
   maquina_4.frame = 10
  
    --condição itens da maquina e player
   armadilha.aux_som = true 
   maquina_1.explosao = false
   missil.esplosao = false
   maquina_1.explosao = false
   maquina_1.armadilha = false
   maquina_2.armadilha = false
   maquina_3.armadilha = false
   maquina_4.armadilha = false
    
   missil.gatilho = false
   mina.gatilho = false
   armadilha.gatilho = false
   escudo.gatilho = false
    
   modos_game.mod = 1 
   timer.largada = 0
   timer.frame_carro = 0
   timer.selecao_car = 0 
   timer.aceleracao = 0--verifica quanto tempo o botão de acelerar fica pressionado
   timer.freio = 0 -- verifica quanto tempo o botão de freiar fica pressionado 
   timer.impulso = 0
   timer.limitador = 0
   timer.colisao = 0
   timer.trap_car1 = 0
   timer.trap_car2 = 0
   timer.trap_car3 = 0
   timer.trap_car4 = 0
   timer.trap_player = 0
   timer.escudo = 0
   timer.item_1 = 0
   timer.item_2 = 0
   timer.item_3 = 0
   timer.item_4 = 0
   fases()
 
  botoes.b_resultado = false
  
  --itens player - atributos
                        if  carros.selecao == 1 then
                            
                            missil.esplosao = false
                            missil.ativo = true
                            missil.ativo_player = true
                            missil.aceleracao = 300
                            aux_g = true
                          
                            mina.ativo = true
                            mina.ativo_player = true
                          
                            escudo.ativo = false
                            escudo.ativo_player = false
                             
                            armadilha.ativo = false
                            armadilha.ativo_player = false
                          
                          elseif  carros.selecao == 2 then
                                  
                                  mina.ativo = true
                                  mina.ativo_player = true
                                  
                                  escudo.ativo = true
                                  escudo.ativo_player = true
   
                                  missil.esplosao = false
                                  missil.ativo = false
                                  missil.ativo_player = false
                                  missil.aceleracao = 300
                                  aux_g = false
                            
                                  armadilha.ativo = false
                                  armadilha.ativo_player = false
                            
                          elseif carros.selecao == 3 then
                                
                                  armadilha.ativo = true
                                  armadilha.ativo_player = true
                                  
                                  missil.esplosao = false
                                  missil.ativo = true
                                  missil.ativo_player = true
                                  missil.aceleracao = 300
                                  aux_g = true

                                  escudo.ativo = false
                                  escudo.ativo_player = false
                                  
                                  mina.ativo = false
                                  mina.ativo_player = false
                            
                          elseif carros.selecao == 4 then
                            
                                  missil.esplosao = false
                                  missil.ativo = true
                                  missil.ativo_player = true
                                  missil.aceleracao = 300
                                  aux_g = true
                                  
                                  escudo.ativo = true
                                  escudo.ativo_player = true
                                  
                                  mina.ativo = false
                                  mina.ativo_player = false
                                  
                                  armadilha.ativo = false
                                  armadilha.ativo_player = false
                            
                          elseif carros.selecao  == 5 and botoes.libera_super_carro == true  then
                                  
                                 escudo.ativo = true
                                 escudo.ativo_player = true
                                 
                                 armadilha.ativo = true
                                 armadilha.ativo_player = true
                                 
                                 mina.ativo = false
                                 mina.ativo_player = false
                                 
                                  missil.esplosao = false
                                  missil.ativo = false
                                  missil.ativo_player = false
                                  missil.aceleracao = 300
                                  aux_g = false
                          
                            end 
                 
    
    
    
end
  
  
 function Controle()
  
    --aceleração  
    if love.keyboard.isDown("up") and (timer.explosao == 0) and botoes.b_resultado == false then-- botão de aceleração
       
        timer.aceleracao = timer.aceleracao + dt
      
        if timer.aceleracao  >= 0.3 then
      
            if  aceleracao.carro1 < aux_velocidade_player then
        
                aceleracao.carro1 = aceleracao.carro1 + (dt * carros.constante_aceleração1)
      
              end
      
            if aceleracao.carro1 >= aux_velocidade_player then
        
                aceleracao.carro1 = aux_velocidade_player
      
              end
        
            timer.impulso = 0
        
          end
      end

    if not love.keyboard.isDown("up") then -- situação de perca gradativa de velocidade
      
       timer.impulso = timer.impulso + dt
      
        if timer.impulso  >= 0.3 then
      
            if  aceleracao.carro1 > 1  then --and carros.colisao == false
              
                aceleracao.carro1 = aceleracao.carro1 - (dt * carros.constante_aceleração1)
      
              end
      
            if aceleracao.carro1 <= 0 then
        
              aceleracao.carro1 = 0
      
              end
        
            timer.aceleracao = 0
        
          end
      
      end
        --efeito do motor
        engine = 1
      if aceleracao.carro1 > 0 and aceleracao.carro1 <= 250 then
         
         engine = 1
    
         elseif aceleracao.carro1 >= 251 and aceleracao.carro1 <= 500 then
         
                engine = 2  
 
        elseif aceleracao.carro1 >= 501 then
         
                engine = 3    
        
          end
        
        if  (aceleracao.carro1 > 0 and timer.trap_player == 0) then
          
            play_som(motor[engine],0.1, aceleracao.carro1/700,false)-- motor
  
          end  
      
    if carros.colisao_abaixo == false and carros.colisao_acima == false and carros.colisao_esquerda == false and carros.colisao_direita == false then
      
      if (carros.frame == 1)then -- acima
          if missil.ativo == true then
             missil.radianos = 0  
             pos_m_x  =  17
             pos_m_y  =  - 2  
            end
          pista.y = pista.y + (dt * aceleracao.carro1)
          --sinalização
          seta.y1 = seta.y1 + (dt * aceleracao.carro1)
          seta.y2 = seta.y2 + (dt * aceleracao.carro1)
          seta.y3 = seta.y3 + (dt * aceleracao.carro1)
          seta.y4 = seta.y4 + (dt * aceleracao.carro1)
          seta.y5 = seta.y5 + (dt * aceleracao.carro1)
          seta.y6 = seta.y6 + (dt * aceleracao.carro1)
          seta.y7 = seta.y7 + (dt * aceleracao.carro1)
          seta.y8 = seta.y8 + (dt * aceleracao.carro1)
          seta.y9 = seta.y9 + (dt * aceleracao.carro1)
          seta.y10 = seta.y10 + (dt * aceleracao.carro1)
          seta.y11 = seta.y11 + (dt * aceleracao.carro1)
          seta.y12 = seta.y12 + (dt * aceleracao.carro1)
          seta.y13 = seta.y13 + (dt * aceleracao.carro1)
          seta.y14 = seta.y14 + (dt * aceleracao.carro1)
          seta.y15 = seta.y15 + (dt * aceleracao.carro1)
          seta.y16 = seta.y16 + (dt * aceleracao.carro1)
          seta.y17 = seta.y17 + (dt * aceleracao.carro1)
          seta.y18 = seta.y18 + (dt * aceleracao.carro1)
          seta.y19 = seta.y19 + (dt * aceleracao.carro1)
          seta.y20 = seta.y20 + (dt * aceleracao.carro1)
          seta.y21 = seta.y21 + (dt * aceleracao.carro1)
          seta.y22 = seta.y22 + (dt * aceleracao.carro1)
          seta.y23 = seta.y23 + (dt * aceleracao.carro1)
          seta.y24 = seta.y24 + (dt * aceleracao.carro1)
          seta.y25 = seta.y25 + (dt * aceleracao.carro1)
          seta.y26 = seta.y26 + (dt * aceleracao.carro1)
          seta.y27 = seta.y27 + (dt * aceleracao.carro1)
          seta.y28 = seta.y28 + (dt * aceleracao.carro1)
          seta.y29 = seta.y29 + (dt * aceleracao.carro1)
          seta.y30 = seta.y30 + (dt * aceleracao.carro1)
          seta.y31 = seta.y31 + (dt * aceleracao.carro1)
          seta.y32 = seta.y32 + (dt * aceleracao.carro1)
          seta.y33 = seta.y33 + (dt * aceleracao.carro1)
          seta.y34 = seta.y34 + (dt * aceleracao.carro1)
          seta.y35 = seta.y35 + (dt * aceleracao.carro1)
          seta.y36 = seta.y36 + (dt * aceleracao.carro1)
          seta.y37 = seta.y37 + (dt * aceleracao.carro1)
          seta.y38 = seta.y38 + (dt * aceleracao.carro1)
          seta.y39 = seta.y39 + (dt * aceleracao.carro1)
          seta.y40 = seta.y40 + (dt * aceleracao.carro1)
          seta.y41 = seta.y41 + (dt * aceleracao.carro1)
          seta.y42 = seta.y42 + (dt * aceleracao.carro1)
          seta.y43 = seta.y43 + (dt * aceleracao.carro1)
          seta.y44 = seta.y44 + (dt * aceleracao.carro1)
          seta.y45 = seta.y45 + (dt * aceleracao.carro1)
          seta.y46 = seta.y46 + (dt * aceleracao.carro1)
          seta.y47 = seta.y47 + (dt * aceleracao.carro1)
          seta.y48 = seta.y48 + (dt * aceleracao.carro1)
          seta.y49 = seta.y49 + (dt * aceleracao.carro1)
          seta.y50 = seta.y50 + (dt * aceleracao.carro1)
          seta.y51 = seta.y51 + (dt * aceleracao.carro1)
          seta.y52 = seta.y52 + (dt * aceleracao.carro1)
          seta.y53 = seta.y53 + (dt * aceleracao.carro1)
          seta.y54 = seta.y54 + (dt * aceleracao.carro1)
          seta.y55 = seta.y55 + (dt * aceleracao.carro1)
          seta.y56 = seta.y56 + (dt * aceleracao.carro1)
          seta.y57 = seta.y57 + (dt * aceleracao.carro1)
          seta.y58 = seta.y58 + (dt * aceleracao.carro1)
          seta.y59 = seta.y59 + (dt * aceleracao.carro1)
          
          identificadores.y1 = identificadores.y1 + (dt * aceleracao.carro1)-- identificador posição (cord(x,y) relativa)
          identificadores.y2 = identificadores.y2 + (dt * aceleracao.carro1)
          identificadores.y3 = identificadores.y3 + (dt * aceleracao.carro1)
          identificadores.y4 = identificadores.y4 + (dt * aceleracao.carro1)
          identificadores.y5 = identificadores.y5 + (dt * aceleracao.carro1)
          maquina_1.y = maquina_1.y + (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_2.y = maquina_2.y + (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_3.y = maquina_3.y + (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_4.y = maquina_4.y + (dt * aceleracao.carro1)-- posição relativa maquina
          limitador1.y = limitador1.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.y = limitador3.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.y = limitador4.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.y = limitador5.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.y = limitador6.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.y = limitador7.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.y = limitador8.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.y = limitador9.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.y = limitador10.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.y = limitador11.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.y = limitador12.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.y = limitador13.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.y = limitador14.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.y = limitador15.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.y = limitador16.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.y = limitador17.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.y = limitador18.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.y = limitador19.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.y = limitador20.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.y = limitador21.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.y = limitador22.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.y = limitador23.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.y = limitador24.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.y = limitador25.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.y = limitador26.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.y = limitador27.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.y = limitador28.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.y = limitador29.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.y = limitador30.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.y = limitador31.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          muro1.y = muro1.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.y = muro2.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.y = muro3.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.y = muro4.y + (dt * aceleracao.carro1)-- posição relativa do muro
          escudo.yp1 = escudo.yp1 + (dt * aceleracao.carro1)
          escudo.ym1_ = escudo.ym1_ + (dt * aceleracao.carro1)--maquina
          missil.yp1 = missil.yp1 + (dt * aceleracao.carro1)
          missil.yp1_ = missil.yp1_ + (dt * aceleracao.carro1)--player
          missil.ym1_ = missil.ym1_ + (dt * aceleracao.carro1)--maquina
          armadilha.yp1 = armadilha.yp1 + (dt * aceleracao.carro1)
          armadilha.yp1_ = armadilha.yp1_ + (dt * aceleracao.carro1)--deixada pelo player
          armadilha.ym1_ = armadilha.ym1_ + (dt * aceleracao.carro1)--deixada pela maquina
          mina.yp1 = mina.yp1 + (dt * aceleracao.carro1)
          mina.yp1_ = mina.yp1_ + (dt * aceleracao.carro1)--player
          mina.ym1_ = mina.ym1_ + (dt * aceleracao.carro1)--maquina
          
        end
    
      if (carros.frame == 7) then -- abaixo
         if missil.ativo == true then
            missil.radianos = 3.15 
            pos_m_x =  43
            pos_m_y  =  36 
          end  
          
          pista.y = pista.y - (dt * aceleracao.carro1)
          --sinalização
          seta.y1 = seta.y1 - (dt * aceleracao.carro1)
          seta.y2 = seta.y2 - (dt * aceleracao.carro1)
          seta.y3 = seta.y3 - (dt * aceleracao.carro1)
          seta.y4 = seta.y4 - (dt * aceleracao.carro1)
          seta.y5 = seta.y5 - (dt * aceleracao.carro1)
          seta.y6 = seta.y6 - (dt * aceleracao.carro1)
          seta.y7 = seta.y7 - (dt * aceleracao.carro1)
          seta.y8 = seta.y8 - (dt * aceleracao.carro1)
          seta.y9 = seta.y9 - (dt * aceleracao.carro1)
          seta.y10 = seta.y10 - (dt * aceleracao.carro1)
          seta.y11 = seta.y11 - (dt * aceleracao.carro1)
          seta.y12 = seta.y12 - (dt * aceleracao.carro1)
          seta.y13 = seta.y13 - (dt * aceleracao.carro1)
          seta.y14 = seta.y14 - (dt * aceleracao.carro1)
          seta.y15 = seta.y15 - (dt * aceleracao.carro1)
          seta.y16 = seta.y16 - (dt * aceleracao.carro1)
          seta.y17 = seta.y17 - (dt * aceleracao.carro1)
          seta.y18 = seta.y18 - (dt * aceleracao.carro1)
          seta.y19 = seta.y19 - (dt * aceleracao.carro1)
          seta.y20 = seta.y20 - (dt * aceleracao.carro1)
          seta.y21 = seta.y21 - (dt * aceleracao.carro1)
          seta.y22 = seta.y22 - (dt * aceleracao.carro1)
          seta.y23 = seta.y23 - (dt * aceleracao.carro1)
          seta.y24 = seta.y24 - (dt * aceleracao.carro1)
          seta.y25 = seta.y25 - (dt * aceleracao.carro1)
          seta.y26 = seta.y26 - (dt * aceleracao.carro1)
          seta.y27 = seta.y27 - (dt * aceleracao.carro1)   
          seta.y28 = seta.y28 - (dt * aceleracao.carro1)
          seta.y29 = seta.y29 - (dt * aceleracao.carro1)
          seta.y30 = seta.y30 - (dt * aceleracao.carro1)
          seta.y31 = seta.y31 - (dt * aceleracao.carro1)
          seta.y32 = seta.y32 - (dt * aceleracao.carro1)
          seta.y33 = seta.y33 - (dt * aceleracao.carro1)
          seta.y34 = seta.y34 - (dt * aceleracao.carro1)
          seta.y35 = seta.y35 - (dt * aceleracao.carro1)
          seta.y36 = seta.y36 - (dt * aceleracao.carro1)
          seta.y37 = seta.y37 - (dt * aceleracao.carro1)
          seta.y38 = seta.y38 - (dt * aceleracao.carro1)
          seta.y39 = seta.y39 - (dt * aceleracao.carro1)
          seta.y40 = seta.y40 - (dt * aceleracao.carro1)
          seta.y41 = seta.y41 - (dt * aceleracao.carro1)
          seta.y42 = seta.y42 - (dt * aceleracao.carro1)
          seta.y43 = seta.y43 - (dt * aceleracao.carro1)
          seta.y44 = seta.y44 - (dt * aceleracao.carro1)
          seta.y45 = seta.y45 - (dt * aceleracao.carro1)
          seta.y46 = seta.y46 - (dt * aceleracao.carro1)
          seta.y47 = seta.y47 - (dt * aceleracao.carro1)
          seta.y48 = seta.y48 - (dt * aceleracao.carro1)
          seta.y49 = seta.y49 - (dt * aceleracao.carro1)
          seta.y50 = seta.y50 - (dt * aceleracao.carro1)
          seta.y51 = seta.y51 - (dt * aceleracao.carro1)
          seta.y52 = seta.y52 - (dt * aceleracao.carro1)
          seta.y53 = seta.y53 - (dt * aceleracao.carro1)
          seta.y54 = seta.y54 - (dt * aceleracao.carro1)
          seta.y55 = seta.y55 - (dt * aceleracao.carro1)
          seta.y56 = seta.y56 - (dt * aceleracao.carro1)
          seta.y57 = seta.y57 - (dt * aceleracao.carro1)
          seta.y58 = seta.y58 - (dt * aceleracao.carro1)
          seta.y59 = seta.y59 - (dt * aceleracao.carro1)
          
          identificadores.y1 = identificadores.y1 - (dt * aceleracao.carro1)-- identificador posição (cord(x,y) relativa)
          identificadores.y2 = identificadores.y2 - (dt * aceleracao.carro1)
          identificadores.y3 = identificadores.y3 - (dt * aceleracao.carro1)
          identificadores.y4 = identificadores.y4 - (dt * aceleracao.carro1)
          identificadores.y5 = identificadores.y5 - (dt * aceleracao.carro1)
          maquina_1.y = maquina_1.y - (dt * aceleracao.carro1)
          maquina_2.y = maquina_2.y - (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_3.y = maquina_3.y - (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_4.y = maquina_4.y - (dt * aceleracao.carro1)-- posição relativa maquina
          limitador1.y = limitador1.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.y = limitador3.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.y = limitador4.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.y = limitador5.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.y = limitador6.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.y = limitador7.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.y = limitador8.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.y = limitador9.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.y = limitador10.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.y = limitador11.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.y = limitador12.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.y = limitador13.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.y = limitador14.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.y = limitador15.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.y = limitador16.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.y = limitador17.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.y = limitador18.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.y = limitador19.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.y = limitador20.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.y = limitador21.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.y = limitador22.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.y = limitador23.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.y = limitador24.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.y = limitador25.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.y = limitador26.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.y = limitador27.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.y = limitador28.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.y = limitador29.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.y = limitador30.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.y = limitador31.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          muro1.y = muro1.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.y = muro2.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.y = muro3.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.y = muro4.y - (dt * aceleracao.carro1)-- posição relativa do muro
          --itens
          escudo.yp1 = escudo.yp1 - (dt * aceleracao.carro1)
          escudo.ym1_ = escudo.ym1_ - (dt * aceleracao.carro1)--maquina
          missil.yp1_ = missil.yp1_ - (dt * aceleracao.carro1)--player
          missil.yp1 = missil.yp1 - (dt * aceleracao.carro1)
          missil.ym1_ = missil.ym1_ - (dt * aceleracao.carro1)--maquina
          armadilha.yp1 = armadilha.yp1 - (dt * aceleracao.carro1)
          armadilha.yp1_ = armadilha.yp1_ - (dt * aceleracao.carro1)--deixada pelo player
          armadilha.ym1_ = armadilha.ym1_ - (dt * aceleracao.carro1)--deixada pela maquina
          mina.yp1 = mina.yp1 - (dt * aceleracao.carro1)
          mina.yp1_ = mina.yp1_ - (dt * aceleracao.carro1)--player
          mina.ym1_ = mina.ym1_ - (dt * aceleracao.carro1)--maquina
        
        end
    
      if (carros.frame == 4) then -- direita
          if missil.ativo == true then
             missil.radianos = 1.57
             pos_m_x =  61
             pos_m_y  = 16
            end
          
          pista.x = pista.x - (dt * aceleracao.carro1)
           --sinalização
          seta.x1 = seta.x1 - (dt * aceleracao.carro1)
          seta.x2 = seta.x2 - (dt * aceleracao.carro1)
          seta.x3 = seta.x3 - (dt * aceleracao.carro1)
          seta.x4 = seta.x4 - (dt * aceleracao.carro1)
          seta.x5 = seta.x5 - (dt * aceleracao.carro1)
          seta.x6 = seta.x6 - (dt * aceleracao.carro1)
          seta.x7 = seta.x7 - (dt * aceleracao.carro1)
          seta.x8 = seta.x8 - (dt * aceleracao.carro1)
          seta.x9 = seta.x9 - (dt * aceleracao.carro1)
          seta.x10 = seta.x10 - (dt * aceleracao.carro1)
          seta.x11 = seta.x11 - (dt * aceleracao.carro1)
          seta.x12 = seta.x12 - (dt * aceleracao.carro1)
          seta.x13 = seta.x13 - (dt * aceleracao.carro1)
          seta.x14 = seta.x14 - (dt * aceleracao.carro1)
          seta.x15 = seta.x15 - (dt * aceleracao.carro1)
          seta.x16 = seta.x16 - (dt * aceleracao.carro1)
          seta.x17 = seta.x17 - (dt * aceleracao.carro1)
          seta.x18 = seta.x18 - (dt * aceleracao.carro1)
          seta.x19 = seta.x19 - (dt * aceleracao.carro1)
          seta.x20 = seta.x20 - (dt * aceleracao.carro1)
          seta.x21 = seta.x21 - (dt * aceleracao.carro1)
          seta.x22 = seta.x22 - (dt * aceleracao.carro1)
          seta.x23 = seta.x23 - (dt * aceleracao.carro1)
          seta.x24 = seta.x24 - (dt * aceleracao.carro1)
          seta.x25 = seta.x25 - (dt * aceleracao.carro1)
          seta.x26 = seta.x26 - (dt * aceleracao.carro1)
          seta.x27 = seta.x27 - (dt * aceleracao.carro1)
          seta.x28 = seta.x28 - (dt * aceleracao.carro1)
          seta.x29 = seta.x29 - (dt * aceleracao.carro1)
          seta.x30 = seta.x30 - (dt * aceleracao.carro1)
          seta.x31 = seta.x31 - (dt * aceleracao.carro1)
          seta.x32 = seta.x32 - (dt * aceleracao.carro1)
          seta.x33 = seta.x33 - (dt * aceleracao.carro1)
          seta.x34 = seta.x34 - (dt * aceleracao.carro1)
          seta.x35 = seta.x35 - (dt * aceleracao.carro1)
          seta.x36 = seta.x36 - (dt * aceleracao.carro1)
          seta.x37 = seta.x37 - (dt * aceleracao.carro1)
          seta.x38 = seta.x38 - (dt * aceleracao.carro1)
          seta.x39 = seta.x39 - (dt * aceleracao.carro1)
          seta.x40 = seta.x40 - (dt * aceleracao.carro1)
          seta.x41 = seta.x41 - (dt * aceleracao.carro1)
          seta.x42 = seta.x42 - (dt * aceleracao.carro1)
          seta.x43 = seta.x43 - (dt * aceleracao.carro1)
          seta.x44 = seta.x44 - (dt * aceleracao.carro1)
          seta.x45 = seta.x45 - (dt * aceleracao.carro1)
          seta.x46 = seta.x46 - (dt * aceleracao.carro1)
          seta.x47 = seta.x47 - (dt * aceleracao.carro1)
          seta.x48 = seta.x48 - (dt * aceleracao.carro1)
          seta.x49 = seta.x49 - (dt * aceleracao.carro1)
          seta.x50 = seta.x50 - (dt * aceleracao.carro1)
          seta.x51 = seta.x51 - (dt * aceleracao.carro1)
          seta.x52 = seta.x52 - (dt * aceleracao.carro1)
          seta.x53 = seta.x53 - (dt * aceleracao.carro1)
          seta.x54 = seta.x54 - (dt * aceleracao.carro1)
          seta.x55 = seta.x55 - (dt * aceleracao.carro1)
          seta.x56 = seta.x56 - (dt * aceleracao.carro1)
          seta.x57 = seta.x57 - (dt * aceleracao.carro1)
          seta.x58 = seta.x58 - (dt * aceleracao.carro1)
          seta.x59 = seta.x59 - (dt * aceleracao.carro1)
          
          identificadores.x1 = identificadores.x1 - (dt * aceleracao.carro1)-- identificador posição (cord(x,y) relativa)
          identificadores.x2 = identificadores.x2 - (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 - (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 - (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 - (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x - (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x - (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_3.x = maquina_3.x - (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_4.x = maquina_4.x - (dt * aceleracao.carro1)-- posição relativa maquina
          limitador1.x = limitador1.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          muro1.x = muro1.x - (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x - (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x - (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x - (dt * aceleracao.carro1)-- posição relativa do muro
          --itens
          escudo.xp1 = escudo.xp1 - (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ - (dt * aceleracao.carro1)--maquina
          missil.xp1 = missil.xp1 - (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ - (dt * aceleracao.carro1)--player
          missil.xm1_ = missil.xm1_ - (dt * aceleracao.carro1)--maquina
          armadilha.xp1 = armadilha.xp1 - (dt * aceleracao.carro1)
          armadilha.xp1_ = armadilha.xp1_ - (dt * aceleracao.carro1)--deixada pelo player
          armadilha.xm1_ = armadilha.xm1_ - (dt * aceleracao.carro1)--deixada pelo maquina
          mina.xp1 = mina.xp1 - (dt * aceleracao.carro1)
          mina.xp1_ = mina.xp1_ - (dt * aceleracao.carro1)--player
          mina.xm1_ = mina.xm1_ - (dt * aceleracao.carro1)--maquina
          
        end
    
      if (carros.frame == 10) then -- esquerda
        
        if missil.ativo == true then
           missil.radianos = -1.57
           pos_m_x =  0
           pos_m_y = 45 
          end  
          pista.x = pista.x + (dt * aceleracao.carro1)
           --sinalização
          seta.x1 = seta.x1 + (dt * aceleracao.carro1)
          seta.x2 = seta.x2 + (dt * aceleracao.carro1)
          seta.x3 = seta.x3 + (dt * aceleracao.carro1)
          seta.x4 = seta.x4 + (dt * aceleracao.carro1)
          seta.x5 = seta.x5 + (dt * aceleracao.carro1)
          seta.x6 = seta.x6 + (dt * aceleracao.carro1)
          seta.x7 = seta.x7 + (dt * aceleracao.carro1)
          seta.x8 = seta.x8 + (dt * aceleracao.carro1)
          seta.x9 = seta.x9 + (dt * aceleracao.carro1)
          seta.x10 = seta.x10 + (dt * aceleracao.carro1)
          seta.x11 = seta.x11 + (dt * aceleracao.carro1)
          seta.x12 = seta.x12 + (dt * aceleracao.carro1)
          seta.x13 = seta.x13 + (dt * aceleracao.carro1)
          seta.x14 = seta.x14 + (dt * aceleracao.carro1)
          seta.x15 = seta.x15 + (dt * aceleracao.carro1)
          seta.x16 = seta.x16 + (dt * aceleracao.carro1)
          seta.x17 = seta.x17 + (dt * aceleracao.carro1)
          seta.x18 = seta.x18 + (dt * aceleracao.carro1)
          seta.x19 = seta.x19 + (dt * aceleracao.carro1)
          seta.x20 = seta.x20 + (dt * aceleracao.carro1)
          seta.x21 = seta.x21 + (dt * aceleracao.carro1)
          seta.x22 = seta.x22 + (dt * aceleracao.carro1)
          seta.x23 = seta.x23 + (dt * aceleracao.carro1)
          seta.x24 = seta.x24 + (dt * aceleracao.carro1)
          seta.x25 = seta.x25 + (dt * aceleracao.carro1)
          seta.x26 = seta.x26 + (dt * aceleracao.carro1)
          seta.x27 = seta.x27 + (dt * aceleracao.carro1)
          seta.x28 = seta.x28 + (dt * aceleracao.carro1)
          seta.x29 = seta.x29 + (dt * aceleracao.carro1)
          seta.x30 = seta.x30 + (dt * aceleracao.carro1)
          seta.x31 = seta.x31 + (dt * aceleracao.carro1)
          seta.x32 = seta.x32 + (dt * aceleracao.carro1)
          seta.x33 = seta.x33 + (dt * aceleracao.carro1)
          seta.x34 = seta.x34 + (dt * aceleracao.carro1)
          seta.x35 = seta.x35 + (dt * aceleracao.carro1)
          seta.x36 = seta.x36 + (dt * aceleracao.carro1)
          seta.x37 = seta.x37 + (dt * aceleracao.carro1)
          seta.x38 = seta.x38 + (dt * aceleracao.carro1)
          seta.x39 = seta.x39 + (dt * aceleracao.carro1)
          seta.x40 = seta.x40 + (dt * aceleracao.carro1)
          seta.x41 = seta.x41 + (dt * aceleracao.carro1)
          seta.x42 = seta.x42 + (dt * aceleracao.carro1)
          seta.x43 = seta.x43 + (dt * aceleracao.carro1)
          seta.x44 = seta.x44 + (dt * aceleracao.carro1)
          seta.x45 = seta.x45 + (dt * aceleracao.carro1)
          seta.x46 = seta.x46 + (dt * aceleracao.carro1)
          seta.x47 = seta.x47 + (dt * aceleracao.carro1)
          seta.x48 = seta.x48 + (dt * aceleracao.carro1)
          seta.x49 = seta.x49 + (dt * aceleracao.carro1)
          seta.x50 = seta.x50 + (dt * aceleracao.carro1)
          seta.x51 = seta.x51 + (dt * aceleracao.carro1)
          seta.x52 = seta.x52 + (dt * aceleracao.carro1)
          seta.x53 = seta.x53 + (dt * aceleracao.carro1)
          seta.x54 = seta.x54 + (dt * aceleracao.carro1)
          seta.x55 = seta.x55 + (dt * aceleracao.carro1)
          seta.x56 = seta.x56 + (dt * aceleracao.carro1)
          seta.x57 = seta.x57 + (dt * aceleracao.carro1)
          seta.x58 = seta.x58 + (dt * aceleracao.carro1)
          seta.x59 = seta.x59 + (dt * aceleracao.carro1)
          
          identificadores.x1 = identificadores.x1 + (dt * aceleracao.carro1)-- identificador posição (cord(x,y) relativa)
          identificadores.x2 = identificadores.x2 + (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 + (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 + (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 + (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x + (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x + (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_3.x = maquina_3.x + (dt * aceleracao.carro1)-- posição relativa maquina
          maquina_4.x = maquina_4.x + (dt * aceleracao.carro1)-- posição relativa maquina
          limitador1.x = limitador1.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          muro1.x = muro1.x + (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x + (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x + (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x + (dt * aceleracao.carro1)-- posição relativa do muro
          --itens
          escudo.xp1 = escudo.xp1 + (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ + (dt * aceleracao.carro1) --maquina
          missil.xp1 = missil.xp1 + (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ + (dt * aceleracao.carro1)--player
          missil.xm1_ = missil.xm1_ + (dt * aceleracao.carro1)--maquina
          armadilha.xp1 = armadilha.xp1 + (dt * aceleracao.carro1)
          armadilha.xp1_ = armadilha.xp1_ + (dt * aceleracao.carro1)--deixada pelo player
          armadilha.xm1_ = armadilha.xm1_ + (dt * aceleracao.carro1)--deixada pela maquina
          mina.xp1 = mina.xp1 + (dt * aceleracao.carro1)
          mina.xp1_ = mina.xp1_ + (dt * aceleracao.carro1)--deixada pelo player
          mina.xm1_ = mina.xm1_ + (dt * aceleracao.carro1)--deixada pela maquina
        
      end
      
      
      if (carros.frame == 2 or carros.frame == 3)then -- acima e direita
       
      if missil.ativo == true then
        if carros.frame == 2 then
           missil.radianos = 0.58
           pos_m_x =  34
           pos_m_y  = - 2  
          end
        if carros.frame == 3 then
           missil.radianos = 1
           pos_m_x = 54
           pos_m_y  = 0 
          end
        end
          
          pista.y = pista.y + (dt * aceleracao.carro1)
          pista.x = pista.x - (dt * aceleracao.carro1)
           --sinalização
          seta.y1 = seta.y1 + (dt * aceleracao.carro1)
          seta.x1 = seta.x1 - (dt * aceleracao.carro1)
          
          seta.y2 = seta.y2 + (dt * aceleracao.carro1)
          seta.x2 = seta.x2 - (dt * aceleracao.carro1)
          
          seta.y3 = seta.y3 + (dt * aceleracao.carro1)
          seta.x3 = seta.x3 - (dt * aceleracao.carro1)
          
          seta.y4 = seta.y4 + (dt * aceleracao.carro1)
          seta.x4 = seta.x4 - (dt * aceleracao.carro1)
          
          seta.y5 = seta.y5 + (dt * aceleracao.carro1)
          seta.x5 = seta.x5 - (dt * aceleracao.carro1)
          
          seta.y6 = seta.y6 + (dt * aceleracao.carro1)
          seta.x6 = seta.x6 - (dt * aceleracao.carro1)
          
          seta.y7 = seta.y7 + (dt * aceleracao.carro1)
          seta.x7 = seta.x7 - (dt * aceleracao.carro1)
          
          seta.y8 = seta.y8 + (dt * aceleracao.carro1)
          seta.x8 = seta.x8 - (dt * aceleracao.carro1)
          
          seta.y9 = seta.y9 + (dt * aceleracao.carro1)
          seta.x9 = seta.x9 - (dt * aceleracao.carro1)
          
          seta.y10 = seta.y10 + (dt * aceleracao.carro1)
          seta.x10 = seta.x10 - (dt * aceleracao.carro1)
          
          seta.y11 = seta.y11 + (dt * aceleracao.carro1)
          seta.x11 = seta.x11 - (dt * aceleracao.carro1)
          
          seta.y12 = seta.y12 + (dt * aceleracao.carro1)
          seta.x12 = seta.x12 - (dt * aceleracao.carro1)
          
          seta.y13 = seta.y13 + (dt * aceleracao.carro1)
          seta.x13 = seta.x13 - (dt * aceleracao.carro1)
          
          seta.y14 = seta.y14 + (dt * aceleracao.carro1)
          seta.x14 = seta.x14 - (dt * aceleracao.carro1)
          
          seta.y15 = seta.y15 + (dt * aceleracao.carro1)
          seta.x15 = seta.x15 - (dt * aceleracao.carro1)
          
          seta.y16 = seta.y16 + (dt * aceleracao.carro1)
          seta.x16 = seta.x16 - (dt * aceleracao.carro1)
          
          seta.y17 = seta.y17 + (dt * aceleracao.carro1)
          seta.x17 = seta.x17 - (dt * aceleracao.carro1)
          
          seta.y18 = seta.y18 + (dt * aceleracao.carro1)
          seta.x18 = seta.x18 - (dt * aceleracao.carro1)
          
          seta.y19 = seta.y19 + (dt * aceleracao.carro1)
          seta.x19 = seta.x19 - (dt * aceleracao.carro1)
          
          seta.y20 = seta.y20 + (dt * aceleracao.carro1)
          seta.x20 = seta.x20 - (dt * aceleracao.carro1)
          
          seta.y21 = seta.y21 + (dt * aceleracao.carro1)
          seta.x21 = seta.x21 - (dt * aceleracao.carro1)
          
          seta.y22 = seta.y22 + (dt * aceleracao.carro1)
          seta.x22 = seta.x22 - (dt * aceleracao.carro1)
          
          seta.y23 = seta.y23 + (dt * aceleracao.carro1)
          seta.x23 = seta.x23 - (dt * aceleracao.carro1)
          
          seta.y24 = seta.y24 + (dt * aceleracao.carro1)
          seta.x24 = seta.x24 - (dt * aceleracao.carro1)
          
          seta.y25 = seta.y25 + (dt * aceleracao.carro1)
          seta.x25 = seta.x25 - (dt * aceleracao.carro1)
          
          seta.y26 = seta.y26 + (dt * aceleracao.carro1)
          seta.x26 = seta.x26 - (dt * aceleracao.carro1)
          
          seta.y27 = seta.y27 + (dt * aceleracao.carro1)
          seta.x27 = seta.x27 - (dt * aceleracao.carro1)
          
          seta.y28 = seta.y28 + (dt * aceleracao.carro1)
          seta.x28 = seta.x28 - (dt * aceleracao.carro1)
          
          seta.y29 = seta.y29 + (dt * aceleracao.carro1)
          seta.x29 = seta.x29 - (dt * aceleracao.carro1)
          
          seta.y30 = seta.y30 + (dt * aceleracao.carro1)
          seta.x30 = seta.x30 - (dt * aceleracao.carro1)
          
          seta.y31 = seta.y31 + (dt * aceleracao.carro1)
          seta.x31 = seta.x31 - (dt * aceleracao.carro1)
          
          seta.y32 = seta.y32 + (dt * aceleracao.carro1)
          seta.x32 = seta.x32 - (dt * aceleracao.carro1)
          
          seta.y33 = seta.y33 + (dt * aceleracao.carro1)
          seta.x33 = seta.x33 - (dt * aceleracao.carro1)
          
          seta.y34 = seta.y34 + (dt * aceleracao.carro1)
          seta.x34 = seta.x34 - (dt * aceleracao.carro1)
          
          seta.y35 = seta.y35 + (dt * aceleracao.carro1)
          seta.x35 = seta.x35 - (dt * aceleracao.carro1)
          
          seta.y36 = seta.y36 + (dt * aceleracao.carro1)
          seta.x36 = seta.x36 - (dt * aceleracao.carro1)
          
          seta.y37 = seta.y37 + (dt * aceleracao.carro1)
          seta.x37 = seta.x37 - (dt * aceleracao.carro1)
          
          seta.y38 = seta.y38 + (dt * aceleracao.carro1)
          seta.x38 = seta.x38 - (dt * aceleracao.carro1)
          
          seta.y39 = seta.y39 + (dt * aceleracao.carro1)
          seta.x39 = seta.x39 - (dt * aceleracao.carro1)
          
          seta.y40 = seta.y40 + (dt * aceleracao.carro1)
          seta.x40 = seta.x40 - (dt * aceleracao.carro1)
          
          seta.y41 = seta.y41 + (dt * aceleracao.carro1)
          seta.x41 = seta.x41 - (dt * aceleracao.carro1)
          
          seta.y42 = seta.y42 + (dt * aceleracao.carro1)
          seta.x42 = seta.x42 - (dt * aceleracao.carro1)
          
          seta.y43 = seta.y43 + (dt * aceleracao.carro1)
          seta.x43 = seta.x43 - (dt * aceleracao.carro1)
          
          seta.y44 = seta.y44 + (dt * aceleracao.carro1)
          seta.x44 = seta.x44 - (dt * aceleracao.carro1)
          
          seta.y45 = seta.y45 + (dt * aceleracao.carro1)
          seta.x45 = seta.x45 - (dt * aceleracao.carro1)
          
          seta.y46 = seta.y46 + (dt * aceleracao.carro1)
          seta.x46 = seta.x46 - (dt * aceleracao.carro1)
          
          seta.y47 = seta.y47 + (dt * aceleracao.carro1)
          seta.x47 = seta.x47 - (dt * aceleracao.carro1)
        
          seta.y48 = seta.y48 + (dt * aceleracao.carro1)
          seta.x48 = seta.x48 - (dt * aceleracao.carro1)
          
          seta.y49 = seta.y49 + (dt * aceleracao.carro1)
          seta.x49 = seta.x49 - (dt * aceleracao.carro1)
          
          seta.y50 = seta.y50 + (dt * aceleracao.carro1)
          seta.x50 = seta.x50 - (dt * aceleracao.carro1)
          
          seta.y51 = seta.y51 + (dt * aceleracao.carro1)
          seta.x51 = seta.x51 - (dt * aceleracao.carro1)
          
          seta.y52 = seta.y52 + (dt * aceleracao.carro1)
          seta.x52 = seta.x52 - (dt * aceleracao.carro1)
          
          seta.y53 = seta.y53 + (dt * aceleracao.carro1)
          seta.x53 = seta.x53 - (dt * aceleracao.carro1)
          
          seta.y54 = seta.y54 + (dt * aceleracao.carro1)
          seta.x54 = seta.x54 - (dt * aceleracao.carro1)
          
          seta.y55 = seta.y55 + (dt * aceleracao.carro1)
          seta.x55 = seta.x55 - (dt * aceleracao.carro1)
          
          seta.y56 = seta.y56 + (dt * aceleracao.carro1)
          seta.x56 = seta.x56 - (dt * aceleracao.carro1)
          
          seta.y57 = seta.y57 + (dt * aceleracao.carro1)
          seta.x57 = seta.x57 - (dt * aceleracao.carro1)
          
          seta.y58 = seta.y58 + (dt * aceleracao.carro1)
          seta.x58 = seta.x58 - (dt * aceleracao.carro1)
          
          seta.y59 = seta.y59 + (dt * aceleracao.carro1)
          seta.x59 = seta.x59 - (dt * aceleracao.carro1)
          
          
          
          identificadores.y1 = identificadores.y1 + (dt * aceleracao.carro1)
          identificadores.x1 = identificadores.x1 - (dt * aceleracao.carro1)
          
          identificadores.y2 = identificadores.y2 + (dt * aceleracao.carro1)
          identificadores.x2 = identificadores.x2 - (dt * aceleracao.carro1)
          
          identificadores.y3 = identificadores.y3 + (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 - (dt * aceleracao.carro1)
          
          identificadores.y4 = identificadores.y4 + (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 - (dt * aceleracao.carro1)
          
          identificadores.y5 = identificadores.y5 + (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 - (dt * aceleracao.carro1)
          
          maquina_1.y = maquina_1.y + (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x - (dt * aceleracao.carro1)
          
          maquina_2.y = maquina_2.y + (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x - (dt * aceleracao.carro1)
          
          maquina_3.y = maquina_3.y + (dt * aceleracao.carro1)
          maquina_3.x = maquina_3.x - (dt * aceleracao.carro1)
          
          maquina_4.y = maquina_4.y + (dt * aceleracao.carro1)
          maquina_4.x = maquina_4.x - (dt * aceleracao.carro1)
          
          limitador1.y = limitador1.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador1.x = limitador1.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador3.y = limitador3.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador4.y = limitador4.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador5.y = limitador5.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador6.y = limitador6.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador7.y = limitador7.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador8.y = limitador8.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador9.y = limitador9.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador10.y = limitador10.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador11.y = limitador11.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador12.y = limitador12.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador13.y = limitador13.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador14.y = limitador14.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador15.y = limitador15.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x - (dt * aceleracao.carro1)-- posição relativa do limitador
        
          limitador16.y = limitador16.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador17.y = limitador17.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador18.y = limitador18.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador19.y = limitador19.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador20.y = limitador20.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador21.y = limitador21.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador22.y = limitador22.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador23.y = limitador23.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador24.y = limitador24.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador25.y = limitador25.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador26.y = limitador26.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador27.y = limitador27.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador28.y = limitador28.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador29.y = limitador29.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador30.y = limitador30.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador31.y = limitador31.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          muro1.y = muro1.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro1.x = muro1.x - (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro2.y = muro2.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x - (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro3.y = muro3.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x - (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro4.y = muro4.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x - (dt * aceleracao.carro1)-- posição relativa do muro
          --itens
          armadilha.yp1 = armadilha.yp1 + (dt * aceleracao.carro1)
          armadilha.xp1 = armadilha.xp1 - (dt * aceleracao.carro1)
          
          armadilha.yp1_ = armadilha.yp1_ + (dt * aceleracao.carro1)--deixada pelo player
          armadilha.xp1_ = armadilha.xp1_ - (dt * aceleracao.carro1)
          
          armadilha.ym1_ = armadilha.ym1_ + (dt * aceleracao.carro1)--deixada pela maquina
          armadilha.xm1_ = armadilha.xm1_ - (dt * aceleracao.carro1)
          
          escudo.yp1 = escudo.yp1 + (dt * aceleracao.carro1)
          escudo.xp1 = escudo.xp1 - (dt * aceleracao.carro1)
          
          escudo.ym1_ = escudo.ym1_ + (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ - (dt * aceleracao.carro1)--maquina
          
          missil.yp1 = missil.yp1 + (dt * aceleracao.carro1)
          missil.xp1 = missil.xp1 - (dt * aceleracao.carro1)
          
          missil.yp1_ = missil.yp1_ + (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ - (dt * aceleracao.carro1)--player
          
          missil.ym1_ = missil.ym1_ + (dt * aceleracao.carro1)
          missil.xm1_ = missil.xm1_ - (dt * aceleracao.carro1)--maquina
          
          mina.yp1 = mina.yp1 + (dt * aceleracao.carro1)
          mina.xp1 = mina.xp1 - (dt * aceleracao.carro1)
          
          mina.yp1_ = mina.yp1_ + (dt * aceleracao.carro1)--deixada pelo player
          mina.xp1_ = mina.xp1_ - (dt * aceleracao.carro1)
          
          mina.ym1_ = mina.ym1_ + (dt * aceleracao.carro1)--deixada pelo player
          mina.xm1_ = mina.xm1_ - (dt * aceleracao.carro1)
          
        end
    
      if (carros.frame == 5 or carros.frame == 6) then -- abaixo e direita
       
      if missil.ativo == true then
        if carros.frame == 5 then
           missil.radianos = 2.16
           pos_m_x =  68
           pos_m_y  = 39  

          elseif carros.frame == 6 then
                 missil.radianos = 2.66
                 pos_m_x =  60
                 pos_m_y  = 53  

          end
      end  
          pista.y = pista.y - (dt * aceleracao.carro1)
          pista.x = pista.x - (dt * aceleracao.carro1)
          --sinalização
          seta.y1 = seta.y1 - (dt * aceleracao.carro1)
          seta.x1 = seta.x1 - (dt * aceleracao.carro1)
          
          seta.y2 = seta.y2 - (dt * aceleracao.carro1)
          seta.x2 = seta.x2 - (dt * aceleracao.carro1)
          
          seta.y3 = seta.y3 - (dt * aceleracao.carro1)
          seta.x3 = seta.x3 - (dt * aceleracao.carro1)
        
          seta.y4 = seta.y4 - (dt * aceleracao.carro1)
          seta.x4 = seta.x4 - (dt * aceleracao.carro1)
          
          seta.y5 = seta.y5 - (dt * aceleracao.carro1)
          seta.x5 = seta.x5 - (dt * aceleracao.carro1)
          
          seta.y6 = seta.y6 - (dt * aceleracao.carro1)
          seta.x6 = seta.x6 - (dt * aceleracao.carro1)
          
          seta.y7 = seta.y7 - (dt * aceleracao.carro1)
          seta.x7 = seta.x7 - (dt * aceleracao.carro1)
          
          seta.y8 = seta.y8 - (dt * aceleracao.carro1)
          seta.x8 = seta.x8 - (dt * aceleracao.carro1)
          
          seta.y9 = seta.y9 - (dt * aceleracao.carro1)
          seta.x9 = seta.x9 - (dt * aceleracao.carro1)
          
          seta.y10 = seta.y10 - (dt * aceleracao.carro1)
          seta.x10 = seta.x10 - (dt * aceleracao.carro1)
          
          seta.y11 = seta.y11 - (dt * aceleracao.carro1)
          seta.x11 = seta.x11 - (dt * aceleracao.carro1)
          
          seta.y12 = seta.y12 - (dt * aceleracao.carro1)
          seta.x12 = seta.x12 - (dt * aceleracao.carro1)
          
          seta.y13 = seta.y13 - (dt * aceleracao.carro1)
          seta.x13 = seta.x13 - (dt * aceleracao.carro1)
          
          seta.y14 = seta.y14 - (dt * aceleracao.carro1)
          seta.x14 = seta.x14 - (dt * aceleracao.carro1)
          
          seta.y15 = seta.y15 - (dt * aceleracao.carro1)
          seta.x15 = seta.x15 - (dt * aceleracao.carro1)
          
          seta.y16 = seta.y16 - (dt * aceleracao.carro1)
          seta.x16 = seta.x16 - (dt * aceleracao.carro1)
          
          seta.y17 = seta.y17 - (dt * aceleracao.carro1)
          seta.x17 = seta.x17 - (dt * aceleracao.carro1)
          
          seta.y18 = seta.y18 - (dt * aceleracao.carro1)
          seta.x18 = seta.x18 - (dt * aceleracao.carro1)
          
          seta.y19 = seta.y19 - (dt * aceleracao.carro1)
          seta.x19 = seta.x19 - (dt * aceleracao.carro1)
          
          seta.y20 = seta.y20 - (dt * aceleracao.carro1)
          seta.x20 = seta.x20 - (dt * aceleracao.carro1)
          
          seta.y21 = seta.y21 - (dt * aceleracao.carro1)
          seta.x21 = seta.x21 - (dt * aceleracao.carro1)
          
          seta.y22 = seta.y22 - (dt * aceleracao.carro1)
          seta.x22 = seta.x22 - (dt * aceleracao.carro1)
          
          seta.y23 = seta.y23 - (dt * aceleracao.carro1)
          seta.x23 = seta.x23 - (dt * aceleracao.carro1)
          
          seta.y24 = seta.y24 - (dt * aceleracao.carro1)
          seta.x24 = seta.x24 - (dt * aceleracao.carro1)
          
          seta.y25 = seta.y25 - (dt * aceleracao.carro1)
          seta.x25 = seta.x25 - (dt * aceleracao.carro1)
          
          seta.y26 = seta.y26 - (dt * aceleracao.carro1)
          seta.x26 = seta.x26 - (dt * aceleracao.carro1)
          
          seta.y27 = seta.y27 - (dt * aceleracao.carro1)
          seta.x27 = seta.x27 - (dt * aceleracao.carro1)
          
          seta.y28 = seta.y28 - (dt * aceleracao.carro1)
          seta.x28 = seta.x28 - (dt * aceleracao.carro1)
          
          seta.y29 = seta.y29 - (dt * aceleracao.carro1)
          seta.x29 = seta.x29 - (dt * aceleracao.carro1)
          
          seta.y30 = seta.y30 - (dt * aceleracao.carro1)
          seta.x30 = seta.x30 - (dt * aceleracao.carro1)
          
          seta.y31 = seta.y31 - (dt * aceleracao.carro1)
          seta.x31 = seta.x31 - (dt * aceleracao.carro1)
          
          seta.y32 = seta.y32 - (dt * aceleracao.carro1)
          seta.x32 = seta.x32 - (dt * aceleracao.carro1)
          
          seta.y33 = seta.y33 - (dt * aceleracao.carro1)
          seta.x33 = seta.x33 - (dt * aceleracao.carro1)
          
          seta.y34 = seta.y34 - (dt * aceleracao.carro1)
          seta.x34 = seta.x34 - (dt * aceleracao.carro1)
          
          seta.y35 = seta.y35 - (dt * aceleracao.carro1)
          seta.x35 = seta.x35 - (dt * aceleracao.carro1)
          
          seta.y36 = seta.y36 - (dt * aceleracao.carro1)
          seta.x36 = seta.x36 - (dt * aceleracao.carro1)
          
          seta.y37 = seta.y37 - (dt * aceleracao.carro1)
          seta.x37 = seta.x37 - (dt * aceleracao.carro1)
          
          seta.y38 = seta.y38 - (dt * aceleracao.carro1)
          seta.x38 = seta.x38 - (dt * aceleracao.carro1)
          
          seta.y39 = seta.y39 - (dt * aceleracao.carro1)
          seta.x39 = seta.x39 - (dt * aceleracao.carro1)
          
          seta.y40 = seta.y40 - (dt * aceleracao.carro1)
          seta.x40 = seta.x40 - (dt * aceleracao.carro1)
          
          seta.y41 = seta.y41 - (dt * aceleracao.carro1)
          seta.x41 = seta.x41 - (dt * aceleracao.carro1)
          
          seta.y42 = seta.y42 - (dt * aceleracao.carro1)
          seta.x42 = seta.x42 - (dt * aceleracao.carro1)
          
          seta.y43 = seta.y43 - (dt * aceleracao.carro1)
          seta.x43 = seta.x43 - (dt * aceleracao.carro1)
          
          seta.y44 = seta.y44 - (dt * aceleracao.carro1)
          seta.x44 = seta.x44 - (dt * aceleracao.carro1)
          
          seta.y45 = seta.y45 - (dt * aceleracao.carro1)
          seta.x45 = seta.x45 - (dt * aceleracao.carro1)
          
          seta.y46 = seta.y46 - (dt * aceleracao.carro1)
          seta.x46 = seta.x46 - (dt * aceleracao.carro1)
          
          seta.y47 = seta.y47 - (dt * aceleracao.carro1)
          seta.x47 = seta.x47 - (dt * aceleracao.carro1)
          
          seta.y48 = seta.y48 - (dt * aceleracao.carro1)
          seta.x48 = seta.x48 - (dt * aceleracao.carro1)
          
          seta.y49 = seta.y49 - (dt * aceleracao.carro1)
          seta.x49 = seta.x49 - (dt * aceleracao.carro1)
          
          seta.y50 = seta.y50 - (dt * aceleracao.carro1)
          seta.x50 = seta.x50 - (dt * aceleracao.carro1)
          
          seta.y51 = seta.y51 - (dt * aceleracao.carro1)
          seta.x51 = seta.x51 - (dt * aceleracao.carro1)
          
          seta.y52 = seta.y52 - (dt * aceleracao.carro1)
          seta.x52 = seta.x52 - (dt * aceleracao.carro1)
          
          seta.y53 = seta.y53 - (dt * aceleracao.carro1)
          seta.x53 = seta.x53 - (dt * aceleracao.carro1)
          
          seta.y54 = seta.y54 - (dt * aceleracao.carro1)
          seta.x54 = seta.x54 - (dt * aceleracao.carro1)
          
          seta.y55 = seta.y55 - (dt * aceleracao.carro1)
          seta.x55 = seta.x55 - (dt * aceleracao.carro1)
          
          seta.y56 = seta.y56 - (dt * aceleracao.carro1)
          seta.x56 = seta.x56 - (dt * aceleracao.carro1)
          
          seta.y57 = seta.y57 - (dt * aceleracao.carro1)
          seta.x57 = seta.x57 - (dt * aceleracao.carro1)
          
          seta.y58 = seta.y58 - (dt * aceleracao.carro1)
          seta.x58 = seta.x58 - (dt * aceleracao.carro1)
          
          seta.y59 = seta.y59 - (dt * aceleracao.carro1)
          seta.x59 = seta.x59 - (dt * aceleracao.carro1)
          
          identificadores.y1 = identificadores.y1 - (dt * aceleracao.carro1)
          identificadores.x1 = identificadores.x1 - (dt * aceleracao.carro1)
          
          identificadores.y2 = identificadores.y2 - (dt * aceleracao.carro1)
          identificadores.x2 = identificadores.x2 - (dt * aceleracao.carro1)
          
          identificadores.y3 = identificadores.y3 - (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 - (dt * aceleracao.carro1)
          
          identificadores.y4 = identificadores.y4 - (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 - (dt * aceleracao.carro1)
          
          identificadores.y5 = identificadores.y5 - (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 - (dt * aceleracao.carro1)
          
          maquina_1.y = maquina_1.y - (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x - (dt * aceleracao.carro1)
          
          maquina_2.y = maquina_2.y - (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x - (dt * aceleracao.carro1)
          
          maquina_3.y = maquina_3.y - (dt * aceleracao.carro1)
          maquina_3.x = maquina_3.x - (dt * aceleracao.carro1)
          
          maquina_4.y = maquina_4.y - (dt * aceleracao.carro1)
          maquina_4.x = maquina_4.x - (dt * aceleracao.carro1)
          
          limitador1.y = limitador1.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador1.x = limitador1.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador3.y = limitador3.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador4.y = limitador4.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador5.y = limitador5.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador6.y = limitador6.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador7.y = limitador7.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador8.y = limitador8.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador9.y = limitador9.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador10.y = limitador10.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador11.y = limitador11.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador12.y = limitador12.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador13.y = limitador13.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador14.y = limitador14.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador15.y = limitador15.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador16.y = limitador16.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador17.y = limitador17.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador18.y = limitador18.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador19.y = limitador19.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador20.y = limitador20.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador21.y = limitador21.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador22.y = limitador22.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador23.y = limitador23.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador24.y = limitador24.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador25.y = limitador25.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador26.y = limitador26.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador27.y = limitador27.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador28.y = limitador28.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador29.y = limitador29.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador30.y = limitador30.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador31.y = limitador31.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x - (dt * aceleracao.carro1)-- posição relativa do limitador
          
          muro1.y = muro1.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro1.x = muro1.x - (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro2.y = muro2.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x - (dt * aceleracao.carro1)-- posição relativa do muro
        
          muro3.y = muro3.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x - (dt * aceleracao.carro1)-- posição relativa do muro
        
          muro4.y = muro4.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x - (dt * aceleracao.carro1)-- posição relativa do muro
          
          --itens
          armadilha.yp1 = armadilha.yp1 - (dt * aceleracao.carro1)
          armadilha.xp1 = armadilha.xp1 - (dt * aceleracao.carro1)
          
          armadilha.yp1_ = armadilha.yp1_ - (dt * aceleracao.carro1)--deixado pelo player
          armadilha.xp1_ = armadilha.xp1_ - (dt * aceleracao.carro1)
          
          armadilha.ym1_ = armadilha.ym1_ - (dt * aceleracao.carro1)--deixado pela maquina
          armadilha.xm1_ = armadilha.xm1_ - (dt * aceleracao.carro1)
          
          escudo.yp1 = escudo.yp1 - (dt * aceleracao.carro1)
          escudo.xp1 = escudo.xp1 - (dt * aceleracao.carro1)
          
          escudo.ym1_ = escudo.ym1_ - (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ - (dt * aceleracao.carro1)--maquina
          
          missil.yp1 = missil.yp1 - (dt * aceleracao.carro1)
          missil.xp1 = missil.xp1 - (dt * aceleracao.carro1)
          
          missil.yp1_ = missil.yp1_ - (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ - (dt * aceleracao.carro1)--player
          
          missil.ym1_ = missil.ym1_ - (dt * aceleracao.carro1)
          missil.xm1_ = missil.xm1_ - (dt * aceleracao.carro1)--maquina
          
          mina.yp1 = mina.yp1 - (dt * aceleracao.carro1)
          mina.xp1 = mina.xp1 - (dt * aceleracao.carro1)
          
          mina.yp1_ = mina.yp1_ - (dt * aceleracao.carro1)--deixada pelo player
          mina.xp1_ = mina.xp1_ - (dt * aceleracao.carro1)
          mina.ym1_ = mina.ym1_ - (dt * aceleracao.carro1)--deixada pelo player
          mina.xm1_ = mina.xm1_ - (dt * aceleracao.carro1)
          
        end
        
        
      if (carros.frame == 8 or carros.frame == 9) then -- abaixo e esqueda
      
        if missil.ativo == true then
          if carros.frame == 8 then

            missil.radianos = 3.66
            pos_m_x =  27
            pos_m_y  = 63 
      
            elseif carros.frame == 9 then

                  missil.radianos = 4.25
                  pos_m_x =  9
                  pos_m_y  = 58 

            end
        
          end  
          pista.y = pista.y - (dt * aceleracao.carro1)
          pista.x = pista.x + (dt * aceleracao.carro1)
          --sinalização
          seta.y1 = seta.y1 - (dt * aceleracao.carro1)
          seta.x1 = seta.x1 + (dt * aceleracao.carro1)
          
          seta.y2 = seta.y2 - (dt * aceleracao.carro1)
          seta.x2 = seta.x2 + (dt * aceleracao.carro1)
          
          seta.y3 = seta.y3 - (dt * aceleracao.carro1)
          seta.x3 = seta.x3 + (dt * aceleracao.carro1)
          
          seta.y4 = seta.y4 - (dt * aceleracao.carro1)
          seta.x4 = seta.x4 + (dt * aceleracao.carro1)
          
          seta.y5 = seta.y5 - (dt * aceleracao.carro1)
          seta.x5 = seta.x5 + (dt * aceleracao.carro1)
        
          seta.y6 = seta.y6 - (dt * aceleracao.carro1)
          seta.x6 = seta.x6 + (dt * aceleracao.carro1)
          
          seta.y7 = seta.y7 - (dt * aceleracao.carro1)
          seta.x7 = seta.x7 + (dt * aceleracao.carro1)
          
          seta.y8 = seta.y8 - (dt * aceleracao.carro1)
          seta.x8 = seta.x8 + (dt * aceleracao.carro1)
          
          seta.y9 = seta.y9 - (dt * aceleracao.carro1)
          seta.x9 = seta.x9 + (dt * aceleracao.carro1)
          
          seta.y10 = seta.y10 - (dt * aceleracao.carro1)
          seta.x10 = seta.x10 + (dt * aceleracao.carro1)
          
          seta.y11 = seta.y11 - (dt * aceleracao.carro1)
          seta.x11 = seta.x11 + (dt * aceleracao.carro1)
          
          seta.y12 = seta.y12 - (dt * aceleracao.carro1)
          seta.x12 = seta.x12 + (dt * aceleracao.carro1)
          
          seta.y13 = seta.y13 - (dt * aceleracao.carro1)
          seta.x13 = seta.x13 + (dt * aceleracao.carro1)
          
          seta.y14 = seta.y14 - (dt * aceleracao.carro1)
          seta.x14 = seta.x14 + (dt * aceleracao.carro1)
          
          seta.y15 = seta.y15 - (dt * aceleracao.carro1)
          seta.x15 = seta.x15 + (dt * aceleracao.carro1)
          
          seta.y16 = seta.y16 - (dt * aceleracao.carro1)
          seta.x16 = seta.x16 + (dt * aceleracao.carro1)
          
          seta.y17 = seta.y17 - (dt * aceleracao.carro1)
          seta.x17 = seta.x17 + (dt * aceleracao.carro1)
          
          seta.y18 = seta.y18 - (dt * aceleracao.carro1)
          seta.x18 = seta.x18 + (dt * aceleracao.carro1)
          
          seta.y19 = seta.y19 - (dt * aceleracao.carro1)
          seta.x19 = seta.x19 + (dt * aceleracao.carro1)
          
          seta.y20 = seta.y20 - (dt * aceleracao.carro1)
          seta.x20 = seta.x20 + (dt * aceleracao.carro1)
          
          seta.y21 = seta.y21 - (dt * aceleracao.carro1)
          seta.x21 = seta.x21 + (dt * aceleracao.carro1)
          
          seta.y22 = seta.y22 - (dt * aceleracao.carro1)
          seta.x22 = seta.x22 + (dt * aceleracao.carro1)
          
          seta.y23 = seta.y23 - (dt * aceleracao.carro1)
          seta.x23 = seta.x23 + (dt * aceleracao.carro1)
          
          seta.y24 = seta.y24 - (dt * aceleracao.carro1)
          seta.x24 = seta.x24 + (dt * aceleracao.carro1)
          
          seta.y25 = seta.y25 - (dt * aceleracao.carro1)
          seta.x25 = seta.x25 + (dt * aceleracao.carro1)
          
          seta.y26 = seta.y26 - (dt * aceleracao.carro1)
          seta.x26 = seta.x26 + (dt * aceleracao.carro1)
          
          seta.y27 = seta.y27 - (dt * aceleracao.carro1)
          seta.x27 = seta.x27 + (dt * aceleracao.carro1)
          
          seta.y28 = seta.y28 - (dt * aceleracao.carro1)
          seta.x28 = seta.x28 + (dt * aceleracao.carro1)
          
          seta.y29 = seta.y29 - (dt * aceleracao.carro1)
          seta.x29 = seta.x29 + (dt * aceleracao.carro1)
          
          seta.y30 = seta.y30 - (dt * aceleracao.carro1)
          seta.x30 = seta.x30 + (dt * aceleracao.carro1)
          
          seta.y31 = seta.y31 - (dt * aceleracao.carro1)
          seta.x31 = seta.x31 + (dt * aceleracao.carro1)
          
          seta.y32 = seta.y32 - (dt * aceleracao.carro1)
          seta.x32 = seta.x32 + (dt * aceleracao.carro1)
          
          seta.y33 = seta.y33 - (dt * aceleracao.carro1)
          seta.x33 = seta.x33 + (dt * aceleracao.carro1)
          
          seta.y34 = seta.y34 - (dt * aceleracao.carro1)
          seta.x34 = seta.x34 + (dt * aceleracao.carro1)
          
          seta.y35 = seta.y35 - (dt * aceleracao.carro1)
          seta.x35 = seta.x35 + (dt * aceleracao.carro1)
          
          seta.y36 = seta.y36 - (dt * aceleracao.carro1)
          seta.x36 = seta.x36 + (dt * aceleracao.carro1)
          
          seta.y37 = seta.y37 - (dt * aceleracao.carro1)
          seta.x37 = seta.x37 + (dt * aceleracao.carro1)
          
          seta.y38 = seta.y38 - (dt * aceleracao.carro1)
          seta.x38 = seta.x38 + (dt * aceleracao.carro1)
          
          seta.y39 = seta.y39 - (dt * aceleracao.carro1)
          seta.x39 = seta.x39 + (dt * aceleracao.carro1)
          
          seta.y40 = seta.y40 - (dt * aceleracao.carro1)
          seta.x40 = seta.x40 + (dt * aceleracao.carro1)
          
          seta.y41 = seta.y41 - (dt * aceleracao.carro1)
          seta.x41 = seta.x41 + (dt * aceleracao.carro1)
          
          seta.y42 = seta.y42 - (dt * aceleracao.carro1)
          seta.x42 = seta.x42 + (dt * aceleracao.carro1)
          
          seta.y43 = seta.y43 - (dt * aceleracao.carro1)
          seta.x43 = seta.x43 + (dt * aceleracao.carro1)
          
          seta.y44 = seta.y44 - (dt * aceleracao.carro1)
          seta.x44 = seta.x44 + (dt * aceleracao.carro1)
          
          seta.y45 = seta.y45 - (dt * aceleracao.carro1)
          seta.x45 = seta.x45 + (dt * aceleracao.carro1)
          
          seta.y46 = seta.y46 - (dt * aceleracao.carro1)
          seta.x46 = seta.x46 + (dt * aceleracao.carro1)
          
          seta.y47 = seta.y47 - (dt * aceleracao.carro1)
          seta.x47 = seta.x47 + (dt * aceleracao.carro1)
          
          seta.y48 = seta.y48 - (dt * aceleracao.carro1)
          seta.x48 = seta.x48 + (dt * aceleracao.carro1)
          
          seta.y49 = seta.y49 - (dt * aceleracao.carro1)
          seta.x49 = seta.x49 + (dt * aceleracao.carro1)
          
          seta.y50 = seta.y50 - (dt * aceleracao.carro1)
          seta.x50 = seta.x50 + (dt * aceleracao.carro1)
          
          seta.y51 = seta.y51 - (dt * aceleracao.carro1)
          seta.x51 = seta.x51 + (dt * aceleracao.carro1)
          
          seta.y52 = seta.y52 - (dt * aceleracao.carro1)
          seta.x52 = seta.x52 + (dt * aceleracao.carro1)
          
          seta.y53 = seta.y53 - (dt * aceleracao.carro1)
          seta.x53 = seta.x53 + (dt * aceleracao.carro1)
          
          seta.y54 = seta.y54 - (dt * aceleracao.carro1)
          seta.x54 = seta.x54 + (dt * aceleracao.carro1)
          
          seta.y55 = seta.y55 - (dt * aceleracao.carro1)
          seta.x55 = seta.x55 + (dt * aceleracao.carro1)
          
          seta.y56 = seta.y56 - (dt * aceleracao.carro1)
          seta.x56 = seta.x56 + (dt * aceleracao.carro1)
          
          seta.y57 = seta.y57 - (dt * aceleracao.carro1)
          seta.x57 = seta.x57 + (dt * aceleracao.carro1)
          
          seta.y58 = seta.y58 - (dt * aceleracao.carro1)
          seta.x58 = seta.x58 + (dt * aceleracao.carro1)
          
          seta.y59 = seta.y59 - (dt * aceleracao.carro1)
          seta.x59 = seta.x59 + (dt * aceleracao.carro1)
          
          identificadores.y1 = identificadores.y1 - (dt * aceleracao.carro1)
          identificadores.x1 = identificadores.x1 + (dt * aceleracao.carro1)
          
          identificadores.y2 = identificadores.y2 - (dt * aceleracao.carro1)
          identificadores.x2 = identificadores.x2 + (dt * aceleracao.carro1)
          
          identificadores.y3 = identificadores.y3 - (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 + (dt * aceleracao.carro1)
          
          identificadores.y4 = identificadores.y4 - (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 + (dt * aceleracao.carro1)
          
          identificadores.y5 = identificadores.y5 - (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 + (dt * aceleracao.carro1)
          
          maquina_1.y = maquina_1.y - (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x + (dt * aceleracao.carro1)
          
          maquina_2.y = maquina_2.y - (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x + (dt * aceleracao.carro1)
          
          maquina_3.y = maquina_3.y - (dt * aceleracao.carro1)
          maquina_3.x = maquina_3.x + (dt * aceleracao.carro1)
          
          maquina_4.y = maquina_4.y - (dt * aceleracao.carro1)
          maquina_4.x = maquina_4.x + (dt * aceleracao.carro1)
          
          limitador1.y = limitador1.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador1.x = limitador1.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador3.y = limitador3.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador4.y = limitador4.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador5.y = limitador5.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador6.y = limitador6.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador7.y = limitador7.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador8.y = limitador8.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador9.y = limitador9.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador10.y = limitador10.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador11.y = limitador11.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador12.y = limitador12.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador13.y = limitador13.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador14.y = limitador14.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador15.y = limitador15.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador16.y = limitador16.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador17.y = limitador17.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador18.y = limitador18.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador19.y = limitador19.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador20.y = limitador20.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador21.y = limitador21.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador22.y = limitador22.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador23.y = limitador23.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador24.y = limitador24.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador25.y = limitador25.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador26.y = limitador26.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador27.y = limitador27.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador28.y = limitador28.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador29.y = limitador29.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador30.y = limitador30.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador31.y = limitador31.y - (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x + (dt * aceleracao.carro1)-- posição relativa do limitador
        
          muro1.y = muro1.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro1.x = muro1.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro2.y = muro2.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro3.y = muro3.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro4.y = muro4.y - (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          --itens
          armadilha.yp1 = armadilha.yp1 - (dt * aceleracao.carro1)
          armadilha.xp1 = armadilha.xp1 + (dt * aceleracao.carro1)
          
          armadilha.yp1_ = armadilha.yp1_ - (dt * aceleracao.carro1)--deixado pelo player
          armadilha.xp1_ = armadilha.xp1_ + (dt * aceleracao.carro1)
          
          armadilha.ym1_ = armadilha.ym1_ - (dt * aceleracao.carro1)--deixado pela maquina
          armadilha.xm1_ = armadilha.xm1_ + (dt * aceleracao.carro1)
          
          escudo.yp1 = escudo.yp1 - (dt * aceleracao.carro1)
          escudo.xp1 = escudo.xp1 + (dt * aceleracao.carro1)
          
          escudo.ym1_ = escudo.ym1_ - (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ + (dt * aceleracao.carro1)--maquina
        
          missil.yp1 = missil.yp1 - (dt * aceleracao.carro1)
          missil.xp1 = missil.xp1 + (dt * aceleracao.carro1)
          
          missil.yp1_ = missil.yp1_ - (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ + (dt * aceleracao.carro1)--player
          
          missil.ym1_ = missil.ym1_ - (dt * aceleracao.carro1)
          missil.xm1_ = missil.xm1_ + (dt * aceleracao.carro1)--maquina
        
          mina.yp1 = mina.yp1 - (dt * aceleracao.carro1)
          mina.xp1 = mina.xp1 + (dt * aceleracao.carro1)
        
          mina.yp1_ = mina.yp1_ - (dt * aceleracao.carro1)--deixadapelo player
          mina.xp1_ = mina.xp1_ + (dt * aceleracao.carro1)
          mina.ym1_ = mina.ym1_ - (dt * aceleracao.carro1)--deixadapelo player
          mina.xm1_ = mina.xm1_ + (dt * aceleracao.carro1)
        
        end
      
      if (carros.frame == 11 or carros.frame == 12)then -- acima e esquerda
        
        if missil.ativo == true then  
          if carros.frame == 11 then

            missil.radianos = 5.24
            pos_m_x =  0
            pos_m_y  = 26  

            elseif carros.frame == 12 then

                    missil.radianos = 5.73
                    pos_m_x =  1
                    pos_m_y  = 10  

              end
            end
        
          pista.y = pista.y + (dt * aceleracao.carro1)
          pista.x = pista.x + (dt * aceleracao.carro1)
          --sinalização
          seta.y1 = seta.y1 + (dt * aceleracao.carro1)
          seta.x1 = seta.x1 + (dt * aceleracao.carro1)
          
          seta.y2 = seta.y2 + (dt * aceleracao.carro1)
          seta.x2 = seta.x2 + (dt * aceleracao.carro1)
          
          seta.y3 = seta.y3 + (dt * aceleracao.carro1)
          seta.x3 = seta.x3 + (dt * aceleracao.carro1)
          
          seta.y4 = seta.y4 + (dt * aceleracao.carro1)
          seta.x4 = seta.x4 + (dt * aceleracao.carro1)
          
          seta.y5 = seta.y5 + (dt * aceleracao.carro1)
          seta.x5 = seta.x5 + (dt * aceleracao.carro1)
          
          seta.y6 = seta.y6 + (dt * aceleracao.carro1)
          seta.x6 = seta.x6 + (dt * aceleracao.carro1)
          
          seta.y7 = seta.y7 + (dt * aceleracao.carro1)
          seta.x7 = seta.x7 + (dt * aceleracao.carro1)
          
          seta.y8 = seta.y8 + (dt * aceleracao.carro1)
          seta.x8 = seta.x8 + (dt * aceleracao.carro1)
          
          seta.y9 = seta.y9 + (dt * aceleracao.carro1)
          seta.x9 = seta.x9 + (dt * aceleracao.carro1)
          
          seta.y10 = seta.y10 + (dt * aceleracao.carro1)
          seta.x10 = seta.x10 + (dt * aceleracao.carro1)
          
          seta.y11 = seta.y11 + (dt * aceleracao.carro1)
          seta.x11 = seta.x11 + (dt * aceleracao.carro1)
          
          seta.y12 = seta.y12 + (dt * aceleracao.carro1)
          seta.x12 = seta.x12 + (dt * aceleracao.carro1)
          
          seta.y13 = seta.y13 + (dt * aceleracao.carro1)
          seta.x13 = seta.x13 + (dt * aceleracao.carro1)
          
          seta.y14 = seta.y14 + (dt * aceleracao.carro1)
          seta.x14 = seta.x14 + (dt * aceleracao.carro1)
          
          seta.y15 = seta.y15 + (dt * aceleracao.carro1)
          seta.x15 = seta.x15 + (dt * aceleracao.carro1)
          
          seta.y16 = seta.y16 + (dt * aceleracao.carro1)
          seta.x16 = seta.x16 + (dt * aceleracao.carro1)
          
          seta.y17 = seta.y17 + (dt * aceleracao.carro1)
          seta.x17 = seta.x17 + (dt * aceleracao.carro1)
          
          seta.y18 = seta.y18 + (dt * aceleracao.carro1)
          seta.x18 = seta.x18 + (dt * aceleracao.carro1)
          
          seta.y19 = seta.y19 + (dt * aceleracao.carro1)
          seta.x19 = seta.x19 + (dt * aceleracao.carro1)
          
          seta.y20 = seta.y20 + (dt * aceleracao.carro1)
          seta.x20 = seta.x20 + (dt * aceleracao.carro1)
          
          seta.y21 = seta.y21 + (dt * aceleracao.carro1)
          seta.x21 = seta.x21 + (dt * aceleracao.carro1)
          
          seta.y22 = seta.y22 + (dt * aceleracao.carro1)
          seta.x22 = seta.x22 + (dt * aceleracao.carro1)
          
          seta.y23 = seta.y23 + (dt * aceleracao.carro1)
          seta.x23 = seta.x23 + (dt * aceleracao.carro1)
          
          seta.y24 = seta.y24 + (dt * aceleracao.carro1)
          seta.x24 = seta.x24 + (dt * aceleracao.carro1)
          
          seta.y25 = seta.y25 + (dt * aceleracao.carro1)
          seta.x25 = seta.x25 + (dt * aceleracao.carro1)
          
          seta.y26 = seta.y26 + (dt * aceleracao.carro1)
          seta.x26 = seta.x26 + (dt * aceleracao.carro1)
          
          seta.y27 = seta.y27 + (dt * aceleracao.carro1)
          seta.x27 = seta.x27 + (dt * aceleracao.carro1)
          
          seta.y28 = seta.y28 + (dt * aceleracao.carro1)
          seta.x28 = seta.x28 + (dt * aceleracao.carro1)
          
          seta.y29 = seta.y29 + (dt * aceleracao.carro1)
          seta.x29 = seta.x29 + (dt * aceleracao.carro1)
          
          seta.y30 = seta.y30 + (dt * aceleracao.carro1)
          seta.x30 = seta.x30 + (dt * aceleracao.carro1)
          
          seta.y31 = seta.y31 + (dt * aceleracao.carro1)
          seta.x31 = seta.x31 + (dt * aceleracao.carro1)
          
          seta.y32 = seta.y32 + (dt * aceleracao.carro1)
          seta.x32 = seta.x32 + (dt * aceleracao.carro1)
          
          seta.y33 = seta.y33 + (dt * aceleracao.carro1)
          seta.x33 = seta.x33 + (dt * aceleracao.carro1)
          
          seta.y34 = seta.y34 + (dt * aceleracao.carro1)
          seta.x34 = seta.x34 + (dt * aceleracao.carro1)
          
          seta.y35 = seta.y35 + (dt * aceleracao.carro1)
          seta.x35 = seta.x35 + (dt * aceleracao.carro1)
          
          seta.y36 = seta.y36 + (dt * aceleracao.carro1)
          seta.x36 = seta.x36 + (dt * aceleracao.carro1)
          
          seta.y37 = seta.y37 + (dt * aceleracao.carro1)
          seta.x37 = seta.x37 + (dt * aceleracao.carro1)
          
          seta.y38 = seta.y38 + (dt * aceleracao.carro1)
          seta.x38 = seta.x38 + (dt * aceleracao.carro1)
          
          seta.y39 = seta.y39 + (dt * aceleracao.carro1)
          seta.x39 = seta.x39 + (dt * aceleracao.carro1)
          
          seta.y40 = seta.y40 + (dt * aceleracao.carro1)
          seta.x40 = seta.x40 + (dt * aceleracao.carro1)
          
          seta.y41 = seta.y41 + (dt * aceleracao.carro1)
          seta.x41 = seta.x41 + (dt * aceleracao.carro1)
          
          seta.y42 = seta.y42 + (dt * aceleracao.carro1)
          seta.x42 = seta.x42 + (dt * aceleracao.carro1)
          
          seta.y43 = seta.y43 + (dt * aceleracao.carro1)
          seta.x43 = seta.x43 + (dt * aceleracao.carro1)
          
          seta.y44 = seta.y44 + (dt * aceleracao.carro1)
          seta.x44 = seta.x44 + (dt * aceleracao.carro1)
          
          seta.y45 = seta.y45 + (dt * aceleracao.carro1)
          seta.x45 = seta.x45 + (dt * aceleracao.carro1)
          
          seta.y46 = seta.y46 + (dt * aceleracao.carro1)
          seta.x46 = seta.x46 + (dt * aceleracao.carro1)
          
          seta.y47 = seta.y47 + (dt * aceleracao.carro1)
          seta.x47 = seta.x47 + (dt * aceleracao.carro1)
          
          seta.y48 = seta.y48 + (dt * aceleracao.carro1)
          seta.x48 = seta.x48 + (dt * aceleracao.carro1)
          
          seta.y49 = seta.y49 + (dt * aceleracao.carro1)
          seta.x49 = seta.x49 + (dt * aceleracao.carro1)
          
          seta.y50 = seta.y50 + (dt * aceleracao.carro1)
          seta.x50 = seta.x50 + (dt * aceleracao.carro1)
          
          seta.y51 = seta.y51 + (dt * aceleracao.carro1)
          seta.x51 = seta.x51 + (dt * aceleracao.carro1)
          
          seta.y52 = seta.y52 + (dt * aceleracao.carro1)
          seta.x52 = seta.x52 + (dt * aceleracao.carro1)
          
          seta.y53 = seta.y53 + (dt * aceleracao.carro1)
          seta.x53 = seta.x53 + (dt * aceleracao.carro1)
          
          seta.y54 = seta.y54 + (dt * aceleracao.carro1)
          seta.x54 = seta.x54 + (dt * aceleracao.carro1)
          
          seta.y55 = seta.y55 + (dt * aceleracao.carro1)
          seta.x55 = seta.x55 + (dt * aceleracao.carro1)
          
          seta.y56 = seta.y56 + (dt * aceleracao.carro1)
          seta.x56 = seta.x56 + (dt * aceleracao.carro1)
          
          seta.y57 = seta.y57 + (dt * aceleracao.carro1)
          seta.x57 = seta.x57 + (dt * aceleracao.carro1)
          
          seta.y58 = seta.y58 + (dt * aceleracao.carro1)
          seta.x58 = seta.x58 + (dt * aceleracao.carro1)
          
          seta.y59 = seta.y59 + (dt * aceleracao.carro1)
          seta.x59 = seta.x59 + (dt * aceleracao.carro1)
          
          identificadores.y1 = identificadores.y1 + (dt * aceleracao.carro1)
          identificadores.x1 = identificadores.x1 + (dt * aceleracao.carro1)
          
          identificadores.y2 = identificadores.y2 + (dt * aceleracao.carro1)
          identificadores.x2 = identificadores.x2 + (dt * aceleracao.carro1)
          
          identificadores.y3 = identificadores.y3 + (dt * aceleracao.carro1)
          identificadores.x3 = identificadores.x3 + (dt * aceleracao.carro1)
          
          identificadores.y4 = identificadores.y4 + (dt * aceleracao.carro1)
          identificadores.x4 = identificadores.x4 + (dt * aceleracao.carro1)
          
          identificadores.y5 = identificadores.y5 + (dt * aceleracao.carro1)
          identificadores.x5 = identificadores.x5 + (dt * aceleracao.carro1)
          
          maquina_1.y = maquina_1.y + (dt * aceleracao.carro1)
          maquina_1.x = maquina_1.x + (dt * aceleracao.carro1)
          
          maquina_2.y = maquina_2.y + (dt * aceleracao.carro1)
          maquina_2.x = maquina_2.x + (dt * aceleracao.carro1)
          
          maquina_3.y = maquina_3.y + (dt * aceleracao.carro1)
          maquina_3.x = maquina_3.x + (dt * aceleracao.carro1)
          
          maquina_4.y = maquina_4.y + (dt * aceleracao.carro1)
          maquina_4.x = maquina_4.x + (dt * aceleracao.carro1)
          
          limitador1.y = limitador1.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador1.x = limitador1.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.y = limitador2.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador2.x = limitador2.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador3.y = limitador3.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador3.x = limitador3.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador4.y = limitador4.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador4.x = limitador4.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador5.y = limitador5.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador5.x = limitador5.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador6.y = limitador6.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador6.x = limitador6.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador7.y = limitador7.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador7.x = limitador7.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador8.y = limitador8.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador8.x = limitador8.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador9.y = limitador9.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador9.x = limitador9.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador10.y = limitador10.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador10.x = limitador10.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador11.y = limitador11.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador11.x = limitador11.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador12.y = limitador12.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador12.x = limitador12.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador13.y = limitador13.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador13.x = limitador13.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador14.y = limitador14.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador14.x = limitador14.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador15.y = limitador15.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador15.x = limitador15.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador16.y = limitador16.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador16.x = limitador16.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador17.y = limitador17.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador17.x = limitador17.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador18.y = limitador18.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador18.x = limitador18.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador19.y = limitador19.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador19.x = limitador19.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador20.y = limitador20.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador20.x = limitador20.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador21.y = limitador21.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador21.x = limitador21.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador22.y = limitador22.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador22.x = limitador22.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador23.y = limitador23.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador23.x = limitador23.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador24.y = limitador24.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador24.x = limitador24.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador25.y = limitador25.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador25.x = limitador25.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador26.y = limitador26.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador26.x = limitador26.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador27.y = limitador27.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador27.x = limitador27.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador28.y = limitador28.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador28.x = limitador28.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador29.y = limitador29.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador29.x = limitador29.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador30.y = limitador30.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador30.x = limitador30.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          limitador31.y = limitador31.y + (dt * aceleracao.carro1)-- posição relativa do limitador
          limitador31.x = limitador31.x + (dt * aceleracao.carro1)-- posição relativa do limitador
          
          muro1.y = muro1.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro1.x = muro1.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro2.y = muro2.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro2.x = muro2.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro3.y = muro3.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro3.x = muro3.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          muro4.y = muro4.y + (dt * aceleracao.carro1)-- posição relativa do muro
          muro4.x = muro4.x + (dt * aceleracao.carro1)-- posição relativa do muro
          
          --itens
          armadilha.yp1 = armadilha.yp1 + (dt * aceleracao.carro1)
          armadilha.xp1 = armadilha.xp1 + (dt * aceleracao.carro1)
          
          armadilha.yp1_ = armadilha.yp1_ + (dt * aceleracao.carro1)--deixada pelo player
          armadilha.xp1_ = armadilha.xp1_ + (dt * aceleracao.carro1)
          
          armadilha.ym1_ = armadilha.ym1_ + (dt * aceleracao.carro1)--deixada pela maquina
          armadilha.xm1_ = armadilha.xm1_ + (dt * aceleracao.carro1)
          
          escudo.yp1 = escudo.yp1 + (dt * aceleracao.carro1)
          escudo.xp1 = escudo.xp1 + (dt * aceleracao.carro1)
          
          escudo.ym1_ = escudo.ym1_ + (dt * aceleracao.carro1)
          escudo.xm1_ = escudo.xm1_ + (dt * aceleracao.carro1)--maquina
          
          
          missil.yp1 = missil.yp1 + (dt * aceleracao.carro1)
          missil.xp1 = missil.xp1 + (dt * aceleracao.carro1)
          
          missil.yp1_ = missil.yp1_ + (dt * aceleracao.carro1)
          missil.xp1_ = missil.xp1_ + (dt * aceleracao.carro1)--player
          
          missil.ym1_ = missil.ym1_ + (dt * aceleracao.carro1)
          missil.xm1_ = missil.xm1_ + (dt * aceleracao.carro1)--maquina
          
          
          mina.yp1 = mina.yp1 + (dt * aceleracao.carro1)
          mina.xp1 = mina.xp1 + (dt * aceleracao.carro1)
          
          mina.yp1_ = mina.yp1_ + (dt * aceleracao.carro1)--deixada pelo player
          mina.xp1_ = mina.xp1_ + (dt * aceleracao.carro1)
          mina.ym1_ = mina.ym1_ + (dt * aceleracao.carro1)--deixada pelo player
          mina.xm1_ = mina.xm1_ + (dt * aceleracao.carro1)
        
        end
      
      end
      
    --freio
    if love.keyboard.isDown("down") then -- botão de freio
      
        timer.freio = timer.freio + dt
      if timer.freio  >= 0.3 then
         
        if  aceleracao.carro1 > 0 then
        
            aceleracao.carro1 = aceleracao.carro1 - (dt * (carros.constante_aceleração1 * 10))
            
          end
      
        if aceleracao.carro1 < 0 then
        
            aceleracao.carro1 = 0
      
          end
        
          timer.impulso = 0
          
        end
      
      end 
      
     if love.keyboard.isDown("space") then
       
       
       
       end
    
    --direção
    if love.keyboard.isDown("left") then
     
        timer.frame_carro = timer.frame_carro + dt
        
      if timer.frame_carro >= 0.1 and aceleracao.carro1 > 5 and carros.colisao_direita == false 
      and carros.colisao_esquerda == false and carros.colisao_acima == false and carros.colisao_abaixo == false 
      and colisor == false then
        
          carros.frame = carros.frame - 1 -- mundança de frame carro
          timer.frame_carro = 0
          if math.floor(aceleracao.carro1/ 4) >= 210 then
          play_som(som[16],0.2, 1,false)
          end
          if carros.frame < 1 then
      
            carros.frame = 12
      
            end
        
          end
          status.vetor = carros.frame -- status do vetor recebendo o vetor anterior
    
      end
    
    if love.keyboard.isDown("right") then
        
      timer.frame_carro = timer.frame_carro + dt
      
      if timer.frame_carro >= 0.1 and aceleracao.carro1 > 5 and carros.colisao_direita == false 
      and carros.colisao_esquerda == false and carros.colisao_acima == false and carros.colisao_abaixo == false 
      and colisor == false then
        
        carros.frame = carros.frame + 1 -- mundança de frame carro
        timer.frame_carro = 0
        if math.floor(aceleracao.carro1/ 4) >= 210 then
        play_som(som[16],0.2, 1,false)
        end
        if carros.frame > 12 then
      
          carros.frame = 1
      
          end
      
      end
        

      status.vetor = carros.frame -- status do vetor recebendo o vetor anterior

   end
  
  end
  
  function Colisao()

          if fase == 3 then -- correção de desenho
             carros.y = 550
            elseif (fase == 6) then
                  carros.y = 550
                  carros.x = 950
            elseif (fase  == 7) then
                  carros.y = 690
                  carros.x = 550

            end
    
    --circuito
    carros.x1 = carros.x 
    carros.x2 = carros.tamx + carros.x1
    
    carros.y1 = carros.y
    carros.y2 = carros.tamy + carros.y1
    --------------instancia para colisão da maquina com player
    m1_x1 = maquina_1.x  
    m1_x2 = m1_x1 + maquina_1.tamx + 5
    
    m1_y1 = maquina_1.y  
    m1_y2 = m1_y1 + maquina_1.tamy + 5
    
    m2_x1 = maquina_2.x  
    m2_x2 = m2_x1 + maquina_2.tamx + 5
    
    m2_y1 = maquina_2.y  
    m2_y2 = m2_y1 + maquina_2.tamy + 5
    
    m3_x1 = maquina_3.x  
    m3_x2 = m3_x1 + maquina_3.tamx + 5
    
    m3_y1 = maquina_3.y  
    m3_y2 = m3_y1 + maquina_3.tamy + 5
    
    m4_x1 = maquina_4.x  
    m4_x2 = m4_x1 + maquina_4.tamx + 5
    
    m4_y1 = maquina_4.y  
    m4_y2 = m4_y1 + maquina_4.tamy + 5
    
    --------------------------------------------
    maquina_1.x1 = maquina_1.x
    maquina_1.x2 = maquina_1.tamx + maquina_1.x1
    
    maquina_1.y1 = maquina_1.y
    maquina_1.y2 = maquina_1.tamy + maquina_1.y1
    
    maquina_2.x1 = maquina_2.x
    maquina_2.x2 = maquina_2.tamx + maquina_2.x1
    
    maquina_2.y1 = maquina_2.y
    maquina_2.y2 = maquina_2.tamy + maquina_2.y1
  
    maquina_3.x1 = maquina_3.x
    maquina_3.x2 = maquina_3.tamx + maquina_3.x1
    
    maquina_3.y1 = maquina_3.y
    maquina_3.y2 = maquina_3.tamy + maquina_3.y1
    
    maquina_4.x1 = maquina_4.x
    maquina_4.x2 = maquina_4.tamx + maquina_4.x1
    
    maquina_4.y1 = maquina_4.y
    maquina_4.y2 = maquina_4.tamy + maquina_4.y1
    
    --id 1
    identificadores.x1_1 = identificadores.x1
    identificadores.x1_2 = identificadores.x1_1 + 8
    
    identificadores.y1_1 = identificadores.y1
    identificadores.y1_2 = identificadores.y1_1 + 900
    --id 2
    identificadores.x2_1 = identificadores.x2
    identificadores.x2_2 = identificadores.x2_1 + 8
    
    identificadores.y2_1 = identificadores.y2
    identificadores.y2_2 = identificadores.y2_1 + 900
    --id 3
    identificadores.x3_1 = identificadores.x3
    identificadores.x3_2 = identificadores.x3_1 + 8
    
    identificadores.y3_1 = identificadores.y3
    identificadores.y3_2 = identificadores.y3_1 + 900
    -- id 4
    identificadores.x4_1 = identificadores.x4
    identificadores.x4_2 = identificadores.x4_1 + 8
    
    identificadores.y4_1 = identificadores.y4
    identificadores.y4_2 = identificadores.y4_1 + 900
    -- id 5
    identificadores.x5_1 = identificadores.x5
    identificadores.x5_2 = identificadores.x5_1 + 1
    
    identificadores.y5_1 = identificadores.y5
    identificadores.y5_2 = identificadores.y5_1 + 900
    
    
    limitador1.x1 = limitador1.x + 120
    limitador1.x2 = limitador1.x1 + (limitador1.tx - 123)
    
    limitador1.y1 = limitador1.y + 75
    limitador1.y2 = limitador1.y1 + (limitador1.ty - 75)
   
    limitador2.x1 = limitador2.x + 145
    limitador2.x2 = limitador2.x1 + (limitador2.tx - 149)

    limitador2.y1 = limitador2.y + 75
    limitador2.y2 = limitador2.y1 + (limitador2.ty - 75)
   
    limitador3.x1 = limitador3.x + 145
    limitador3.x2 = limitador3.x1 + (limitador3.tx - 149)

    limitador3.y1 = limitador3.y + 75
    limitador3.y2 = limitador3.y1 + (limitador3.ty - 75)
   
    limitador4.x1 = limitador4.x + 145
    limitador4.x2 = limitador4.x1 + (limitador4.tx - 149)

    limitador4.y1 = limitador4.y + 75
    limitador4.y2 = limitador4.y1 + (limitador4.ty - 75)
   
    limitador5.x1 = limitador5.x + 145
    limitador5.x2 = limitador5.x1 + (limitador5.tx - 149)

    limitador5.y1 = limitador5.y + 75
    limitador5.y2 = limitador5.y1 + (limitador5.ty - 50)
    
    limitador6.x1 = limitador6.x + 145
    limitador6.x2 = limitador6.x1 + (limitador6.tx - 149)

    limitador6.y1 = limitador6.y + 75
    limitador6.y2 = limitador6.y1 + (limitador6.ty - 75)
   
    limitador7.x1 = limitador7.x + 145
    limitador7.x2 = limitador7.x1 + (limitador7.tx - 149)

    limitador7.y1 = limitador7.y + 75
    limitador7.y2 = limitador7.y1 + (limitador7.ty - 75)
   
    limitador8.x1 = limitador8.x + 145
    limitador8.x2 = limitador8.x1 + (limitador8.tx - 149)

    limitador8.y1 = limitador8.y + 75
    limitador8.y2 = limitador8.y1 + (limitador8.ty - 75)
   
    limitador9.x1 = limitador9.x + 145
    limitador9.x2 = limitador9.x1 + (limitador9.tx - 149)

    limitador9.y1 = limitador9.y + 75
    limitador9.y2 = limitador9.y1 + (limitador9.ty - 75)
   
    limitador10.x1 = limitador10.x + 145
    limitador10.x2 = limitador10.x1 + (limitador10.tx - 149)

    limitador10.y1 = limitador10.y + 75
    limitador10.y2 = limitador10.y1 + (limitador10.ty - 75)
   
    limitador11.x1 = limitador11.x + 145
    limitador11.x2 = limitador11.x1 + (limitador11.tx - 149)

    limitador11.y1 = limitador11.y + 75
    limitador11.y2 = limitador11.y1 + (limitador11.ty - 75)
   
    limitador12.x1 = limitador12.x + 145
    limitador12.x2 = limitador12.x1 + (limitador12.tx - 149)

    limitador12.y1 = limitador12.y + 75
    limitador12.y2 = limitador12.y1 + (limitador12.ty - 75)
   
    limitador13.x1 = limitador13.x + 145
    limitador13.x2 = limitador13.x1 + (limitador13.tx - 149)

    limitador13.y1 = limitador13.y + 75
    limitador13.y2 = limitador13.y1 + (limitador13.ty - 75)
   
    limitador14.x1 = limitador14.x + 145
    limitador14.x2 = limitador14.x1 + (limitador14.tx - 149)

    limitador14.y1 = limitador14.y + 75
    limitador14.y2 = limitador14.y1 + (limitador14.ty - 75)
   
    limitador15.x1 = limitador15.x + 145
    limitador15.x2 = limitador15.x1 + (limitador15.tx - 149)

    limitador15.y1 = limitador15.y + 75
    limitador15.y2 = limitador15.y1 + (limitador15.ty - 75)
    
    limitador16.x1 = limitador16.x + 145
    limitador16.x2 = limitador16.x1 + (limitador16.tx - 149)

    limitador16.y1 = limitador16.y + 75
    limitador16.y2 = limitador16.y1 + (limitador16.ty - 75)
    
    limitador17.x1 = limitador17.x + 145
    limitador17.x2 = limitador17.x1 + (limitador17.tx - 149)
    
    limitador17.y1 = limitador17.y + 75
    limitador17.y2 = limitador17.y1 + (limitador17.ty - 75)
    
    limitador18.x1 = limitador18.x + 145
    limitador18.x2 = limitador18.x1 + (limitador18.tx - 149)
    
    limitador18.y1 = limitador18.y + 75
    limitador18.y2 = limitador18.y1 + (limitador18.ty - 75)
    
    limitador19.x1 = limitador19.x + 145
    limitador19.x2 = limitador19.x1 + (limitador19.tx - 149)
    
    limitador19.y1 = limitador19.y + 75
    limitador19.y2 = limitador19.y1 + (limitador19.ty - 75)
   
    limitador20.x1 = limitador20.x + 145
    limitador20.x2 = limitador20.x1 + (limitador20.tx - 149)
   
    limitador20.y1 = limitador20.y + 75
    limitador20.y2 = limitador20.y1 + (limitador20.ty - 75)
   
    limitador21.x1 = limitador21.x + 145
    limitador21.x2 = limitador21.x1 + (limitador21.tx - 149)
   
    limitador21.y1 = limitador21.y + 75
    limitador21.y2 = limitador21.y1 + (limitador21.ty - 75)
    
    limitador22.x1 = limitador22.x + 145
    limitador22.x2 = limitador22.x1 + (limitador22.tx - 149)
   
    limitador22.y1 = limitador22.y + 75
    limitador22.y2 = limitador22.y1 + (limitador22.ty - 75)
    
    limitador23.x1 = limitador23.x + 145
    limitador23.x2 = limitador23.x1 + (limitador23.tx - 149)
    
    limitador23.y1 = limitador23.y + 75
    limitador23.y2 = limitador23.y1 + (limitador23.ty - 75)
    
    limitador24.x1 = limitador24.x + 145
    limitador24.x2 = limitador24.x1 + (limitador24.tx - 149)
    
    limitador24.y1 = limitador24.y + 75 
    limitador24.y2 = limitador24.y1 + (limitador24.ty - 75)
    
    limitador25.x1 = limitador25.x + 145
    limitador25.x2 = limitador25.x1 + (limitador25.tx - 149)
    
    limitador25.y1 = limitador25.y + 75
    limitador25.y2 = limitador25.y1 + (limitador25.ty - 75)
    
    limitador26.x1 = limitador26.x + 145
    limitador26.x2 = limitador26.x1 + (limitador26.tx - 149)
    
    limitador26.y1 = limitador26.y + 75
    limitador26.y2 = limitador26.y1 + (limitador26.ty - 75)
    
    limitador27.x1 = limitador27.x + 145
    limitador27.x2 = limitador27.x1 + (limitador27.tx - 149)
    
    limitador27.y1 = limitador27.y + 75
    limitador27.y2 = limitador27.y1 + (limitador27.ty - 75)
    
    limitador28.x1 = limitador28.x + 145
    limitador28.x2 = limitador28.x1 + (limitador28.tx - 149)
    
    limitador28.y1 = limitador28.y + 75
    limitador28.y2 = limitador28.y1 + (limitador28.ty - 75)
    
    limitador29.x1 = limitador29.x + 145
    limitador29.x2 = limitador29.x1 + (limitador29.tx - 149)
    
    limitador29.y1 = limitador29.y + 75
    limitador29.y2 = limitador29.y1 + (limitador29.ty - 75)
    
    limitador30.x1 = limitador30.x + 145
    limitador30.x2 = limitador30.x1 + (limitador30.tx - 149)
    
    limitador30.y1 = limitador30.y + 75
    limitador30.y2 = limitador30.y1 + (limitador30.ty - 75)
    
    limitador31.x1 = limitador31.x + 145
    limitador31.x2 = limitador31.x1 + (limitador31.tx - 149)
    
    limitador31.y1 = limitador31.y + 75
    limitador31.y2 = limitador31.y1 + (limitador31.ty - 75)
   
    muro1.x1 = muro1.x + 50
    muro1.x2 = muro1.x1 + muro1.tx

    muro1.y1 = muro1.y + 50
    muro1.y2 = muro1.y1 + muro1.ty
   
    muro2.x1 = muro2.x 
    muro2.x2 = muro2.x1 + muro2.tx

    muro2.y1 = muro2.y 
    muro2.y2 = muro2.y1 + muro2.ty
   
    muro3.x1 = muro3.x 
    muro3.x2 = muro3.x1 + muro3.tx

    muro3.y1 = muro3.y 
    muro3.y2 = muro3.y1 + muro3.ty
   
    muro4.x1 = muro4.x + 120
    muro4.x2 = muro4.x1 + muro4.tx

    muro4.y1 = muro4.y 
    muro4.y2 = muro4.y1 + muro4.ty
    
   ---objetos reativos do player na maquina
   mina.y1_ = mina.yp1_ 
   mina.y2_ = mina.y1_ + 50
   
   mina.x1_ = mina.xp1_ 
   mina.x2_ = mina.x1_ + 50
   
   missil.y1_ = missil.yp1_
   missil.y2_ = missil.y1_ + 25
   
   missil.x1_ = missil.xp1_
   missil.x2_ = missil.x1_ + 25
   
   escudo.y1_ = escudo.yp1_
   escudo.y2_ = escudo.y1_ + 50
   
   escudo.x1_ = escudo.xp1_
   escudo.x2_ = escudo.x1_ + 50
   
   armadilha.y1_ = armadilha.yp1_
   armadilha.y2_ = armadilha.y1_ + 50
   
   armadilha.x1_ = armadilha.xp1_
   armadilha.x2_ = armadilha.x1_ + 50
    
  ---objetos reativos da maquina no player
   mina.ym1_ = mina.ym1_ 
   mina.ym2_ = mina.ym1_ + mina.ty
   
   mina.xm1_ = mina.xm1_ 
   mina.xm2_ = mina.xm1_ + mina.tx
   
   missil.ym1_ = missil.ym1_
   missil.ym2_ = missil.ym1_ + 25
   
   missil.xm1_ = missil.xm1_
   missil.xm2_ = missil.xm1_ + 25
   
   escudo.ym1_ = escudo.ym1_
   escudo.ym2_ = escudo.ym1_ + escudo.ty
   
   escudo.xm1_ = escudo.xm1_
   escudo.xm2_ = escudo.xm1_ + escudo.tx
   
   armadilha.ym1_ = armadilha.ym1_
   armadilha.ym2_ = armadilha.ym1_ + armadilha.ty 
   
   armadilha.xm1_ = armadilha.xm1_ 
   armadilha.xm2_ = armadilha.xm1_ + armadilha.tx 
   
   -- colisão com identificadores (id-1)
   ---carro a direita
   if (identificadores.y1_2 >= carros.y1) and (identificadores.y1_1 <= carros.y2) and (carros.x1 <= identificadores.x1_2 and carros.x1 >= (identificadores.x1_2 - 30)) then
       
     identificadores.id_player = 1
       
      
    end
   -- colisão com identificadores (id-2)
    ---carro a esquerda
   if (identificadores.y2_2 >= carros.y1) and (identificadores.y2_1 <= carros.y2) and (carros.x2 - 125 >= identificadores.x2_1 and (carros.x2  - 125) <= (identificadores.x2_1 + 30)) then
       
      if identificadores.id_player >= 1 then  
       
      identificadores.id_player = 2
       
        end 
      
    end
  -- colisão com identificadores (id-3)
    ---carro a esquerda
   if (identificadores.y3_2 >= carros.y1) and (identificadores.y3_1 <= carros.y2) and (carros.x2 - 125 >= identificadores.x3_1 and (carros.x2  - 125) <= (identificadores.x3_1 + 30)) then
       
      if identificadores.id_player >= 2 then  
       
      identificadores.id_player = 3
       
        end
      
    end
   -- colisão com identificadores (id-4)
   ---carro a direita
   if (identificadores.y4_2 >= carros.y1) and (identificadores.y4_1 <= carros.y2) and (carros.x1 <= identificadores.x4_2 and carros.x1 >= (identificadores.x4_2 - 30)) then
       
      if identificadores.id_player >= 3 then
       
          identificadores.id_player = 4
       
        end
      
    end
  
    -- colisão com identificadores (id-5-linha de chegada)
   ---carro a direita
   if (identificadores.y5_2 >= carros.y1) and (identificadores.y5_1 <= carros.y2) and (carros.x1 <= identificadores.x5_2 and carros.x1 >= (identificadores.x5_2 - 30)) then
       
      if identificadores.id_player == 4 then
        if identificadores.volta == 0 then
           identificadores.volta = 1
           identificadores.id_player = 0
          end
        end
       
       if identificadores.id_player == 4 then
          if identificadores.volta == 1 then
             identificadores.volta = 2
             identificadores.id_player = 0  
         
            end 
        
        end
      

       if identificadores.id_player == 4 then
       if identificadores.volta == 2 then
         identificadores.volta = 3
         identificadores.id_player = 0  
         
        end 
        
      end  
       
        if identificadores.id_player == 4 then
          if identificadores.volta == 3 then
             identificadores.volta = 4
             identificadores.id_player = 0  
         
            end 
          end 
       
        if identificadores.id_player == 4 then
           if identificadores.volta == 4 then
              identificadores.volta = 5
              botoes.b_resultado = true
              identificadores.id_player = 0  
              love.audio.stop(motor[engine])
              
            end 
        
          end
      
      end
    
-- colisão com identificadores maquinas (id-1)
   ---carro a direita
   if (identificadores.y1_2 >= maquina_1.y1) and (identificadores.y1_1 <= maquina_1.y2) and 
      (maquina_1.x1 <= identificadores.x1_2 and maquina_1.x1 >= (identificadores.x1_2 - 30)) then
       
      identificadores.id_m1 = 1
       
    end
   -- colisão com identificadores (id-2)
    ---carro a esquerda
   if (identificadores.y2_2 >= maquina_1.y1) and (identificadores.y2_1 <= maquina_1.y2) and 
      (maquina_1.x2 - 125 >= identificadores.x2_1 and (maquina_1.x2  - 125) <= (identificadores.x2_1 + 30)) then
       
      if identificadores.id_m1 >= 1 then  
       
        identificadores.id_m1 = 2
       
        end 
      
    end
  -- colisão com identificadores (id-3)
    ---carro a esquerda
   if (identificadores.y3_2 >= maquina_1.y1) and (identificadores.y3_1 <= maquina_1.y2) and 
      (maquina_1.x2 - 125 >= identificadores.x3_1 and (maquina_1.x2  - 125) <= (identificadores.x3_1 + 30)) then
       
      if identificadores.id_m1 >= 2 then  
       
         identificadores.id_m1 = 3
       
        end
      
    end
   -- colisão com identificadores (id-4)
   ---carro a direita
   if (identificadores.y4_2 >= maquina_1.y1) and (identificadores.y4_1 <= maquina_1.y2) and 
      (maquina_1.x1 <= identificadores.x4_2 and maquina_1.x1 >= (identificadores.x4_2 - 30)) then
       
      if identificadores.id_m1 >= 3 then
       
         identificadores.id_m1 = 4
       
        end
      
    end
  
    -- colisão com identificadores (id-5-linha de chegada)
   ---carro a direita
   if (identificadores.y5_2 >= maquina_1.y1) and (identificadores.y5_1 <= maquina_1.y2) and
      (maquina_1.x1 <= identificadores.x5_2 and maquina_1.x1 >= (identificadores.x5_2 - 30)) then
       
      if identificadores.id_m1 == 4 then
        if identificadores.volta_m1 == 0 then
           identificadores.volta_m1 = 1
           identificadores.id_m1 = 0
        
          end
        end
       
      if identificadores.id_m1 == 4 then
        if identificadores.volta_m1 == 1 then
           identificadores.volta_m1 = 2
           identificadores.id_m1 = 0  
         
          end 
        
        end
      

       if identificadores.id_m1 == 4 then
       if identificadores.volta_m1 == 2 then
         identificadores.volta_m1 = 3
         identificadores.id_m1 = 0  
         
        end 
        
      end  
        
        
        if identificadores.id_m1 == 4 then
       if identificadores.volta_m1 == 3 then
         identificadores.volta_m1 = 4
         identificadores.id_m1 = 0  
         
        end 
        
      end   
      
       if identificadores.id_m1 == 4 then
       if identificadores.volta_m1 == 4 then
         identificadores.volta_m1 = 5
         identificadores.id_m1 = 0  
         
        end 
        
      end  
      
      
    end
  --maquina 2
  -- colisão com identificadores (id-1)
   ---carro a direita
   if (identificadores.y1_2 >= maquina_2.y1) and (identificadores.y1_1 <= maquina_2.y2) and 
      (maquina_2.x1 <= identificadores.x1_2 and maquina_2.x1 >= (identificadores.x1_2 - 30)) then
       
      identificadores.id_m2 = 1
       
    end
   -- colisão com identificadores (id-2)
    ---carro a esquerda
   if (identificadores.y2_2 >= maquina_2.y1) and (identificadores.y2_1 <= maquina_2.y2) and 
      (maquina_2.x2 - 125 >= identificadores.x2_1 and (maquina_2.x2  - 125) <= (identificadores.x2_1 + 30)) then
       
      if identificadores.id_m2 >= 1 then  
       
        identificadores.id_m2 = 2
       
        end 
      
    end
    
  -- colisão com identificadores (id-3)
    ---carro a esquerda
   if (identificadores.y3_2 >= maquina_2.y1) and (identificadores.y3_1 <= maquina_2.y2) and 
      (maquina_2.x2 - 125 >= identificadores.x3_1 and (maquina_2.x2  - 125) <= (identificadores.x3_1 + 30)) then
       
      if identificadores.id_m2 >= 2 then  
       
        identificadores.id_m2 = 3
       
        end
      
    end
   -- colisão com identificadores (id-4)
   ---carro a direita
   if (identificadores.y4_2 >= maquina_2.y1) and (identificadores.y4_1 <= maquina_2.y2) and 
      (maquina_2.x1 <= identificadores.x4_2 and maquina_2.x1 >= (identificadores.x4_2 - 30)) then
       
      if identificadores.id_m2 >= 3 then
       
        identificadores.id_m2 = 4
       
        end
      
    end
   -- colisão com identificadores (id-5-linha de chegada)
   ---carro a direita
   if (identificadores.y5_2 >= maquina_2.y1) and (identificadores.y5_1 <= maquina_2.y2) and 
      (maquina_2.x1 <= identificadores.x5_2 and maquina_2.x1 >= (identificadores.x5_2 - 30)) then
       
      if identificadores.id_m2 == 4 then
         if identificadores.volta_m2 == 0 then
            identificadores.volta_m2 = 1
            identificadores.id_m2 = 0
        
          end
        end
       
      if identificadores.id_m2 == 4 then
         if identificadores.volta_m2 == 1 then
            identificadores.volta_m2 = 2
            identificadores.id_m2 = 0  
         
          end 
        
        end
      

      if identificadores.id_m2 == 4 then
        if identificadores.volta_m2 == 2 then
           identificadores.volta_m2 = 3
           identificadores.id_m2 = 0  
         
          end 
        
        end  
      
      if identificadores.id_m2 == 4 then
         if identificadores.volta_m2 == 3 then
            identificadores.volta_m2 = 4
            identificadores.id_m2 = 0  
         
          end 
        
        end
      
      if identificadores.id_m2 == 4 then
         if identificadores.volta_m2 == 4 then
            identificadores.volta_m2 = 5
            identificadores.id_m2 = 0  
         
          end 
        
        end
        
    end
  
  --maquina 3
  -- colisão com identificadores (id-1)
   ---carro a direita
   if (identificadores.y1_2 >= maquina_3.y1) and (identificadores.y1_1 <= maquina_3.y2) and
      (maquina_3.x1 <= identificadores.x1_2 and maquina_3.x1 >= (identificadores.x1_2 - 30)) then
       
      identificadores.id_m3 = 1
       
      end
   -- colisão com identificadores (id-2)
    ---carro a esquerda
   if (identificadores.y2_2 >= maquina_3.y1) and (identificadores.y2_1 <= maquina_3.y2) and 
      (maquina_3.x2 - 125 >= identificadores.x2_1 and (maquina_3.x2  - 125) <= (identificadores.x2_1 + 30)) then
       
      if identificadores.id_m3 >= 1 then  
       
         identificadores.id_m3 = 2
       
        end 
      
    end
    
  -- colisão com identificadores (id-3)
    ---carro a esquerda
   if (identificadores.y3_2 >= maquina_3.y1) and (identificadores.y3_1 <= maquina_3.y2) and 
      (maquina_3.x2 - 125 >= identificadores.x3_1 and (maquina_3.x2  - 125) <= (identificadores.x3_1 + 30)) then
       
      if identificadores.id_m3 >= 2 then  
       
        identificadores.id_m3 = 3
       
        end
      
      end
 
   -- colisão com identificadores (id-4)
   ---carro a direita
   if (identificadores.y4_2 >= maquina_3.y1) and (identificadores.y4_1 <= maquina_3.y2) and
      (maquina_3.x1 <= identificadores.x4_2 and maquina_3.x1 >= (identificadores.x4_2 - 30)) then
       
        
      if identificadores.id_m3 >= 3 then
       
         identificadores.id_m3 = 4
       
        end
      
    end
  
    -- colisão com identificadores (id-5-linha de chegada)
   ---carro a direita
   if (identificadores.y5_2 >= maquina_3.y1) and (identificadores.y5_1 <= maquina_3.y2) and 
      (maquina_3.x1 <= identificadores.x5_2 and maquina_3.x1 >= (identificadores.x5_2 - 30)) then
       
      if identificadores.id_m3 == 4 then
        if identificadores.volta_m3 == 0 then
          identificadores.volta_m3 = 1
          identificadores.id_m3 = 0
        
          end
        end
       
      if identificadores.id_m3 == 4 then
         if identificadores.volta_m3 == 1 then
            identificadores.volta_m3 = 2
            identificadores.id_m3 = 0  
         
          end 
        
        end
      

      if identificadores.id_m3 == 4 then
         if identificadores.volta_m3 == 2 then
            identificadores.volta_m3 = 3
            identificadores.id_m3 = 0  
         
            end 
        
        end  
        
      if identificadores.id_m3 == 4 then
         if identificadores.volta_m3 == 3 then
            identificadores.volta_m3 = 4
            identificadores.id_m3 = 0  
         
          end 
        
        end  
        
      if identificadores.id_m3 == 4 then
         if identificadores.volta_m3 == 4 then
            identificadores.volta_m3 = 5
            identificadores.id_m3 = 0  
         
          end 
        
        end  
      
      end    
  
  --maquina 4
  -- colisão com identificadores (id-1)
   ---carro a direita
   if (identificadores.y1_2 >= maquina_4.y1) and (identificadores.y1_1 <= maquina_4.y2) and
      (maquina_4.x1 <= identificadores.x1_2 and maquina_4.x1 >= (identificadores.x1_2 - 30)) then
       
      identificadores.id_m4 = 1
       
    end
   -- colisão com identificadores (id-2)
    ---carro a esquerda
   if (identificadores.y2_2 >= maquina_4.y1) and (identificadores.y2_1 <= maquina_4.y2) and
      (maquina_4.x2 - 125 >= identificadores.x2_1 and (maquina_4.x2  - 125) <= (identificadores.x2_1 + 30)) then
       
      if identificadores.id_m4 >= 1 then  
       
        identificadores.id_m4 = 2
       
        end 
      
    end
  -- colisão com identificadores (id-3)
    ---carro a esquerda
   if (identificadores.y3_2 >= maquina_4.y1) and (identificadores.y3_1 <= maquina_4.y2) and 
      (maquina_4.x2 - 125 >= identificadores.x3_1 and (maquina_4.x2  - 125) <= (identificadores.x3_1 + 30)) then
       
      if identificadores.id_m4 >= 2 then  
       
        identificadores.id_m4 = 3
       
        end
      
    end
   -- colisão com identificadores (id-4)
   ---carro a direita
   if (identificadores.y4_2 >= maquina_4.y1) and (identificadores.y4_1 <= maquina_4.y2) and 
      (maquina_4.x1 <= identificadores.x4_2 and maquina_4.x1 >= (identificadores.x4_2 - 30)) then
       
      if identificadores.id_m4 >= 3 then
       
        identificadores.id_m4 = 4
       
        end
      
    end
    -- colisão com identificadores (id-5-linha de chegada)
   ---carro a direita
   if (identificadores.y5_2 >= maquina_4.y1) and (identificadores.y5_1 <= maquina_4.y2) and 
      (maquina_4.x1 <= identificadores.x5_2 and maquina_4.x1 >= (identificadores.x5_2 - 30)) then
       
      if identificadores.id_m4 == 4 then
         if identificadores.volta_m4 == 0 then
            identificadores.volta_m4 = 1
            identificadores.id_m4 = 0
        
            end
        end
       
      if identificadores.id_m4 == 4 then
         if identificadores.volta_m4 == 1 then
            identificadores.volta_m4 = 2
            identificadores.id_m4 = 0  
         
          end 
        
        end
      
       if identificadores.id_m4 == 4 then
       if identificadores.volta_m4 == 2 then
         identificadores.volta_m4 = 3
         identificadores.id_m4 = 0  
         
        end 
        
      end  
        
      if identificadores.id_m4 == 4 then
         if identificadores.volta_m4 == 3 then
            identificadores.volta_m4 = 4
            identificadores.id_m4 = 0  
         
          end 
        
        end    
      
      if identificadores.id_m4 == 4 then
         if identificadores.volta_m4 == 4 then
            identificadores.volta_m4 = 5
            identificadores.id_m4 = 0  
         
          end 
        
        end  
         
    end
    
 ---colisão com maquinas----------------------------------------------------------------------------------------------------
 constante = 1.5
 constante2 = 5
 --player acima
   if  (carros.x2 - 140  >= m1_x1 and carros.x1 + 40 <= m1_x2) and (carros.y2 -70 > m1_y1 and carros.y1 < m1_y1 - 50)  then
       
        if maquina_1.frame ~= 1 then
          
          aceleracao.carro1 = aceleracao.carro1 / constante
          
          end
           
        if maquina_1.frame == 1 then
         
          aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_1) 
        
          carros.frame = 1
          
          end
           
     --abaixo 
    elseif  (carros.x2 - 140 >= m1_x1 and carros.x1 + 40 <= m1_x2) and (carros.y1 + 39 < m1_y2 and carros.y2  > m1_y2 + 50)  then
   
                if maquina_1.frame == 7 then
      
                  aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_1) 
                  carros.frame = 7
            
                  end
    
                if maquina_1.frame ~= 7 then
        
                  aceleracao.carro1  = aceleracao.carro1 / constante
        
                  end
      
    ---carro a direita
   elseif (carros.y1 <= m1_y2 - 45 and carros.y2 >= m1_y1 + 80) and (carros.x1 + 40 <= m1_x2 and carros.x2 > m1_x2 + 50) then
       
          if maquina_1.frame ~= 4 then
         
              aceleracao.carro1 = aceleracao.carro1 / constante
            end
      
          if maquina_1.frame == 4 then
              aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_1)
              carros.frame = 4
        
            end    
   
   ---carro a esquerda
  elseif  (carros.y1 <= m1_y2 - 45 and carros.y2 >= m1_y1 + 80) and (carros.x2 - 140 >= m1_x1  and carros.x1 < m1_x1 ) then
       
          if maquina_1.frame ~= 10 then
         
            aceleracao.carro1 = aceleracao.carro1 / constante

            end
       
          if maquina_1.frame == 10 then
             aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_1)
             carros.frame = 10
       
            end
      
    end
  
  if fase <= 6 then 
   
   if  (carros.x2 - 140  >= m2_x1 and carros.x1 + 40 <= m2_x2) and (carros.y2 -70 > m2_y1 and carros.y1 < m2_y1 - 50)  then
       
        if maquina_2.frame ~= 1 then
          
          aceleracao.carro1 = aceleracao.carro1 / constante
          
          end
           
        if maquina_2.frame == 1 then
          aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_2)
          carros.frame = 1
          
          end
  
     --abaixo 
   elseif  (carros.x2 - 140 >= m2_x1 and carros.x1 + 40 <= m2_x2) and (carros.y1 + 39 < m2_y2 and carros.y2  > m2_y2 + 50)  then
       
          if maquina_2.frame ~= 7 then
        
            aceleracao.carro1  = aceleracao.carro1 / constante
        
            end
      
          if maquina_2.frame == 7 then
      
            aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_2)
            carros.frame = 7
            
            end    
    
  ---carro a direita
   elseif (carros.y1 <= m2_y2 - 45 and carros.y2 >= m2_y1 + 80) and (carros.x1 + 40 <= m2_x2 and carros.x2 > m2_x2 + 50) then
       
          if maquina_2.frame ~= 4 then
        
            aceleracao.carro1 = aceleracao.carro1 / constante
            end
      
          if maquina_2.frame == 4 then
      
            aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_2)  
            carros.frame = 4
      
            end
       
   ---carro a esquerda
   elseif (carros.y1 <= m2_y2 - 45 and carros.y2 >= m2_y1 + 80) and (carros.x2 - 140 >= m2_x1  and carros.x1 < m2_x1 ) then
         
          if maquina_2.frame ~= 10 then
         
            aceleracao.carro1 = aceleracao.carro1 / constante

            end
       
          if maquina_2.frame == 10 then
            aceleracao.carro1 = ((aceleracao.carro1 / constante2)  + aceleracao.maquina_2)
            carros.frame = 10
       
            end
       
    end
 
   if  (carros.x2 - 140  >= m3_x1 and carros.x1 + 40 <= m3_x2) and (carros.y2 -70 > m3_y1 and carros.y1 < m3_y1 - 50)  then
       
        if maquina_3.frame ~= 1 then
          
         aceleracao.carro1 = aceleracao.carro1 / constante
          
          end
           
        if maquina_3.frame == 1 then
          aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_3)
          carros.frame = 1
          
          end
           
     --abaixo 
   elseif  (carros.x2 - 140 >= m3_x1 and carros.x1 + 40 <= m3_x2) and (carros.y1 + 39 < m3_y2 and carros.y2  > m3_y2 + 50)  then
       
          if maquina_3.frame ~= 7 then
        
             aceleracao.carro1  = aceleracao.carro1 / constante
        
            end
      
          if maquina_3.frame == 7 then
      
            aceleracao.carro1 = ((aceleracao.carro1 / constante2) + carros.y + aceleracao.maquina_3)
            carros.frame = 7
            
            end  
    ---carro a direita
   elseif (carros.y1 <= m3_y2 - 45 and carros.y2 >= m3_y1 + 80) and (carros.x1 + 40 <= m3_x2 and carros.x2 > m3_x2 + 50) then
       
          if maquina_3.frame ~= 4 then
         
            aceleracao.carro1 = aceleracao.carro1 / constante
            end
      
          if maquina_3.frame == 4 then
      
            aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_3)
            carros.frame = 4
      
          end
       
   ---carro a esquerda
   elseif (carros.y1 <= m3_y2 - 45 and carros.y2 >= m3_y1 + 80) and (carros.x2 - 140 >= m3_x1  and carros.x1 < m3_x1 ) then
       
          if maquina_3.frame ~= 10 then
         
            aceleracao.carro1 = aceleracao.carro1 / constante
         
            end
       
          if maquina_3.frame == 10 then
            aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_3)
            carros.frame = 10
       
            end

    end
    
   if  (carros.x2 - 140 >= m4_x1 and carros.x1 + 40 <= m4_x2) and (carros.y1 + 39 < m4_y2 and carros.y2  > m4_y2 + 50)  then
         
       if maquina_4.frame ~= 7 then
        
         aceleracao.carro1  = aceleracao.carro1 / constante
        
        end
      
      if maquina_4.frame == 7 then
        
        aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_4) 
        carros.frame = 7
            
        end 
      
   --acima
  elseif  (carros.x2 - 140  >= m4_x1 and carros.x1 + 40 <= m4_x2) and (carros.y2 -70 > m4_y1 and carros.y1 < m4_y1 - 50)  then
       
         
         if maquina_4.frame ~= 1 then
          
         aceleracao.carro1 = aceleracao.carro1 / constante
          
          end
           
        if maquina_4.frame == 1 then
         aceleracao.carro1 = ((aceleracao.carro1 /  constante2) + aceleracao.maquina_4)
         carros.frame = 1
          
          end  

      ---carro a direita
   elseif (carros.y1 <= m4_y2 - 45 and carros.y2 >= m4_y1 + 80) and (carros.x1 + 40 <= m4_x2 and carros.x2 > m4_x2 + 50) then
       
      if maquina_4.frame ~= 4 then
        
        aceleracao.carro1 = aceleracao.carro1 / constante
      end
      
      if maquina_4.frame == 4 then
        aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_4) 
        carros.frame = 4
       
       end
      
   ---carro a esquerda
   elseif (carros.y1 <= m4_y2 - 45 and carros.y2 >= m4_y1 + 80) and (carros.x2 - 140 >= m4_x1  and carros.x1 < m4_x1 ) then
       
      if maquina_4.frame ~= 10 then
         aceleracao.carro1 = aceleracao.carro1 / constante
      end
       
       if maquina_4.frame == 10 then
       aceleracao.carro1 = ((aceleracao.carro1 / constante2) + aceleracao.maquina_4)
       carros.frame = 10
        
       end 
          
   end

  end
  carros.x = 650
  carros.y = 350-- posição padrão do jogador
-----fim colisão entre carros
--circuito -- limitadores
  if fase == 1 then
   -- limirador1 
   -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador1.x1) and (carros.x1 <= limitador1.x2) and
          (carros.y1 <= limitador1.y2 and carros.y2 > limitador1.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
    end
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador1.x1) and (carros.x1 <= limitador1.x2) and
         (carros.y2 >= limitador1.y1 and carros.y2 < limitador1.y1 + 50) then
       
          carros.colisao_acima = true
       
      
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6  then
      if (limitador1.y2 >= carros.y1) and (limitador1.y1 <= carros.y2) and 
         (carros.x2 - 25 >= limitador1.x1 and carros.x2 <= (limitador1.x1 + 50)) then
       
          carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador1.y2 >= carros.y1) and (limitador1.y1 <= carros.y2) and (carros.x1 <= limitador1.x2 and carros.x1 >= (limitador1.x2-  50)) then
       
        carros.colisao_direita = true
       
        end
    end
   
 end
 
  if fase == 3 then
    --limitador 16
    --abaixo
    if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador16.x1) and (carros.x1 <= limitador16.x2) and
         (carros.y1 <= limitador16.y2 and carros.y2 > limitador16.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
    end
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9  then
      if (carros.x2 >=  limitador16.x1) and (carros.x1 <= limitador16.x2) and
         (carros.y2 >= limitador16.y1 and carros.y2 < limitador16.y1 + 50) then
       
          carros.colisao_acima = true
      
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador16.y2 >= carros.y1) and (limitador16.y1 <= carros.y2) and (carros.x2 >= limitador16.x1 and carros.x2 <= (limitador16.x1 + 50)) then
       
          carros.colisao_esquerda = true
       
      end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador16.y2 >= carros.y1) and (limitador16.y1 <= carros.y2) and (carros.x1 <= limitador16.x2 and carros.x1 >= (limitador16.x2-  50)) then
       
          carros.colisao_direita = true
       
        end
    end
    -- limitador 17
    --abaixo
  if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
    if (carros.x2 >=  limitador17.x1) and (carros.x1 <= limitador17.x2) and
       (carros.y1 <= limitador17.y2 and carros.y2 > limitador17.y2 - 50) then
       
       carros.colisao_abaixo = true
      
      end
    end
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador17.x1) and (carros.x1 <= limitador17.x2) and
         (carros.y2 >= limitador17.y1 and carros.y2 < limitador17.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador17.y2 >= carros.y1) and (limitador17.y1 <= carros.y2) and (carros.x2 >= limitador17.x1 and carros.x2 <= (limitador17.x1+  50)) then
       
         carros.colisao_esquerda = true
       
      end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador17.y2 >= carros.y1) and (limitador17.y1 <= carros.y2) and (carros.x1 <= limitador17.x2 and carros.x1 >= (limitador17.x2-  50)) then
       
         carros.colisao_direita = true
       
        end
    end
   --limitador 18
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador18.x1) and (carros.x1 <= limitador18.x2) and
         (carros.y2 >= limitador18.y1 and carros.y2 < limitador18.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador18.y2 >= carros.y1) and (limitador18.y1 <= carros.y2) and (carros.x2 >= limitador18.x1 and carros.x2 <= (limitador18.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
    end
   --limitador 19 
    --carro abaixo
  if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
    if (carros.x2 >=  limitador19.x1) and (carros.x1 <= limitador19.x2) and
       (carros.y1 <= limitador19.y2 and carros.y2 > limitador19.y2 - 50) then
       
       carros.colisao_abaixo = true
      
      end
   end
  ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador19.y2 >= carros.y1) and (limitador19.y1 <= carros.y2) and (carros.x1 <= limitador19.x2 and carros.x1 >= (limitador19.x2-  50)) then
       
        carros.colisao_direita = true
      
        end
      end
    
    end
  if fase == 4 then
    --limitador 20
     -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador20.x1) and (carros.x1 <= limitador20.x2) and
         (carros.y1 <= limitador20.y2 and carros.y2 > limitador20.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
    end
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador20.x1) and (carros.x1 <= limitador20.x2) and
         (carros.y2 >= limitador20.y1 and carros.y2 < limitador20.y1 + 50) then
       
          carros.colisao_acima = true
       
      end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador20.y2 >= carros.y1) and (limitador20.y1 <= carros.y2) and (carros.x2 >= limitador20.x1 and carros.x2 <= (limitador20.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador20.y2 >= carros.y1) and (limitador20.y1 <= carros.y2) and (carros.x1 <= limitador20.x2 and carros.x1 >= (limitador20.x2-  50)) then
       
       carros.colisao_direita = true
       
      end
   end
   --limitador 21
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador21.x1) and (carros.x1 <= limitador21.x2) and
      (carros.y2 >= limitador21.y1 and carros.y2 < limitador21.y1 + 50) then
       
        carros.colisao_acima = true
       
      end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador21.y2 >= carros.y1) and (limitador21.y1 <= carros.y2) and (carros.x2 >= limitador21.x1 and carros.x2 <= (limitador21.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador21.y2 >= carros.y1) and (limitador21.y1 <= carros.y2) and (carros.x1 <= limitador21.x2 and carros.x1 >= (limitador21.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
    end   
   --limitador 22   
     -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador22.x1) and (carros.x1 <= limitador22.x2) and
         (carros.y2 >= limitador22.y1 and carros.y2 < limitador22.y1 + 50) then
       
         carros.colisao_acima = true
       
        end
      end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador22.y2 >= carros.y1) and (limitador22.y1 <= carros.y2) and (carros.x2 >= limitador22.x1 and carros.x2 <= (limitador22.x1+  50)) then
       
         carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador22.y2 >= carros.y1) and (limitador22.y1 <= carros.y2) and (carros.x1 <= limitador22.x2 and carros.x1 >= (limitador22.x2-  50)) then
       
          carros.colisao_direita = true
      
        end
    end
   --limitador 23
   -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador23.x1) and (carros.x1 <= limitador23.x2) and
      (carros.y1 <= limitador23.y2 and carros.y2 > limitador23.y2 - 50) then
       
       carros.colisao_abaixo = true
      
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador23.y2 >= carros.y1) and (limitador23.y1 <= carros.y2) and (carros.x1 <= limitador23.x2 and carros.x1 >= (limitador23.x2-  50)) then
       
        carros.colisao_direita = true
       
        end
    end
  --limitador 24
  ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador24.y2 >= carros.y1) and (limitador24.y1 <= carros.y2) and (carros.x2 >= limitador24.x1 and carros.x2 <= (limitador24.x1+  50)) then
       
         carros.colisao_esquerda = true
       
        end
    end
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador24.x1) and (carros.x1 <= limitador24.x2) and
         (carros.y1 <= limitador24.y2 and carros.y2 > limitador24.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
    end 
     
  end
   
  if fase == 5 then
     --abaixo
  if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador2.x1) and (carros.x1 <= limitador2.x2) and
        (carros.y1 <= limitador2.y2 and carros.y2 > limitador2.y2 - 50) then
       
        carros.colisao_abaixo = true
      
        end
    end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador2.x1) and (carros.x1 <= limitador2.x2) and
         (carros.y2 >= limitador2.y1 and carros.y2 < limitador2.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador2.y2 >= carros.y1) and (limitador2.y1 <= carros.y2) and (carros.x2 >= limitador2.x1 and carros.x2 <= (limitador2.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador2.y2 >= carros.y1) and (limitador2.y1 <= carros.y2) and (carros.x1 <= limitador2.x2 and carros.x1 >= (limitador2.x2-  50)) then
       
       carros.colisao_direita = true
        
        end
   end
   
   --limitador 3
   --abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador3.x1) and (carros.x1 <= limitador3.x2) and
         (carros.y1 <= limitador3.y2 and carros.y2 > limitador3.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
    end
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador3.x1) and (carros.x1 <= limitador3.x2) and
         (carros.y2 >= limitador3.y1 and carros.y2 < limitador3.y1 + 50) then
       
         carros.colisao_acima = true
       
      
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador3.y2 >= carros.y1) and (limitador3.y1 <= carros.y2) and (carros.x2 >= limitador3.x1 and carros.x2 <= (limitador3.x1+  50)) then
       
          carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador3.y2 >= carros.y1) and (limitador3.y1 <= carros.y2) and (carros.x1 <= limitador3.x2 and carros.x1 >= (limitador3.x2-  50)) then
       
          carros.colisao_direita = true
       
        end
    end
   --limitador 4
   --abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador4.x1) and (carros.x1 <= limitador4.x2) and
         (carros.y1 <= limitador4.y2 and carros.y2 > limitador4.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador4.y2 >= carros.y1) and (limitador4.y1 <= carros.y2) and (carros.x2 >= limitador4.x1 and carros.x2 <= (limitador4.x1+  50)) then
       
          carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador4.y2 >= carros.y1) and (limitador4.y1 <= carros.y2) and (carros.x1 <= limitador4.x2 and carros.x1 >= (limitador4.x2-  50)) then
       
       carros.colisao_direita = true
       
      end
   end
   --limitador 5
   -- carro abaixo (voltar)
  if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
    if (carros.x2 >=  limitador5.x1) and (carros.x1 <= limitador5.x2) and
       (carros.y1 <= limitador5.y2 - 25 and carros.y2 > limitador5.y2) then
       
        carros.colisao_abaixo = true
      
      end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador5.x1) and (carros.x1 <= limitador5.x2) and
         (carros.y2 >= limitador5.y1 and carros.y2 < limitador5.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
 end
  
  if fase == 6 then 
    -- limirador 25 
   -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador25.x1) and (carros.x1 <= limitador25.x2) and
         (carros.y1 <= limitador25.y2 and carros.y2 > limitador25.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
    end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador25.x1) and (carros.x1 <= limitador25.x2) and
         (carros.y2 >= limitador25.y1 and carros.y2 < limitador25.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador25.y2 >= carros.y1) and (limitador25.y1 <= carros.y2) and (carros.x2 >= limitador25.x1 and carros.x2 <= (limitador25.x1+  50)) then
       
          carros.colisao_esquerda = true
       
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador25.y2 >= carros.y1) and (limitador25.y1 <= carros.y2) and (carros.x1 <= limitador25.x2 and carros.x1 >= (limitador25.x2-  50)) then
       
        carros.colisao_direita = true
       
        end
    end
  --limitador 26
  -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador26.x1) and (carros.x1 <= limitador26.x2) and
        (carros.y1 <= limitador26.y2 and carros.y2 > limitador26.y2 - 50) then
       
        carros.colisao_abaixo = true
      
        end
    end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador26.x1) and (carros.x1 <= limitador26.x2) and
         (carros.y2 >= limitador26.y1 and carros.y2 < limitador26.y1 + 50) then
       
          carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then

      if (limitador26.y2 >= carros.y1) and (limitador26.y1 <= carros.y2) and (carros.x2 >= limitador26.x1 and carros.x2 <= (limitador26.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador26.y2 >= carros.y1) and (limitador26.y1 <= carros.y2) and (carros.x1 <= limitador26.x2 and carros.x1 >= (limitador26.x2-  50)) then
       
         carros.colisao_direita = true
       
        end
    end
  --limitador 27
  -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador27.x1) and (carros.x1 <= limitador27.x2) and
         (carros.y1 <= limitador27.y2 and carros.y2 > limitador27.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
      end
  
  ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador27.y2 >= carros.y1) and (limitador27.y1 <= carros.y2) and (carros.x1 <= limitador27.x2 and carros.x1 >= (limitador27.x2-  50)) then
       
         carros.colisao_direita = true
      
        end
      end
  --limitador 28
  
  -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador28.x1) and (carros.x1 <= limitador28.x2) and
         (carros.y1 <= limitador28.y2 and carros.y2 > limitador28.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
    end
  
    ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador28.y2 >= carros.y1) and (limitador28.y1 <= carros.y2) and (carros.x2 >= limitador28.x1 and carros.x2 <= (limitador28.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
    end
   --limitador 29
    -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador29.x1) and (carros.x1 <= limitador29.x2) and
         (carros.y2 >= limitador29.y1 and carros.y2 < limitador29.y1 + 50) then
       
          carros.colisao_acima = true
       
      
        end
    end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador29.y2 >= carros.y1) and (limitador29.y1 <= carros.y2) and (carros.x1 <= limitador29.x2 and carros.x1 >= (limitador29.x2-  50)) then
       
        carros.colisao_direita = true
       
        end
    end 
   --limitador 30
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador30.x1) and (carros.x1 <= limitador30.x2) and
         (carros.y2 >= limitador30.y1 and carros.y2 < limitador30.y1 + 50) then
       
         carros.colisao_acima = true
       
        end
    end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador30.y2 >= carros.y1) and (limitador30.y1 <= carros.y2) and (carros.x2 >= limitador30.x1 and carros.x2 <= (limitador30.x1+  50)) then
       
         carros.colisao_esquerda = true
      
        end
    end
    --limitador 31
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador31.x1) and (carros.x1 <= limitador31.x2) and
         (carros.y1 <= limitador31.y2 and carros.y2 > limitador31.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
    end
    ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador31.y2 >= carros.y1) and (limitador31.y1 <= carros.y2) and (carros.x2 >= limitador31.x1 and carros.x2 <= (limitador31.x1+  50)) then
       
         carros.colisao_esquerda = true
      
        end
    end
  
    end
 
  if fase == 2 then
   
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador6.x1) and (carros.x1 <= limitador6.x2) and
        (carros.y1 <= limitador6.y2 and carros.y2 > limitador6.y2 - 50) then
       
        carros.colisao_abaixo = true
      
        end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador6.x1) and (carros.x1 <= limitador6.x2) and
        (carros.y2 >= limitador6.y1 and carros.y2 < limitador6.y1 + 50) then
       
          carros.colisao_acima = true
      
        end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador6.y2 >= carros.y1) and (limitador6.y1 <= carros.y2) and (carros.x2 >= limitador6.x1 and carros.x2 <= (limitador6.x1+  50)) then
       
        carros.colisao_esquerda = true
      
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador6.y2 >= carros.y1) and (limitador6.y1 <= carros.y2) and (carros.x1 <= limitador6.x2 and carros.x1 >= (limitador6.x2-  50)) then
       
          carros.colisao_direita = true
      
        end
   end
   
   --limitador 7
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador7.x1) and (carros.x1 <= limitador7.x2) and
      (carros.y1 <= limitador7.y2 and carros.y2 > limitador7.y2 - 50) then
       
       carros.colisao_abaixo = true
      
        end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador7.x1) and (carros.x1 <= limitador7.x2) and
         (carros.y2 >= limitador7.y1 and carros.y2 < limitador7.y1 + 50) then
       
          carros.colisao_acima = true
      
        end
   end
   
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador7.y2 >= carros.y1) and (limitador7.y1 <= carros.y2) and (carros.x1 <= limitador7.x2 and carros.x1 >= (limitador7.x2-  50)) then
       
         carros.colisao_direita = true
       
        end
   end
   
   -- limitador 16
   
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador16.y2 >= carros.y1) and (limitador16.y1 <= carros.y2) and (carros.x2 >= limitador16.x1 and carros.x2 <= (limitador16.x1+  50)) then
       
          carros.colisao_esquerda = true
        
        end
    end
   -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador16.x1) and (carros.x1 <= limitador16.x2) and
          (carros.y1 <= limitador16.y2 and carros.y2 > limitador16.y2 - 50) then
       
          carros.colisao_abaixo = true
      
        end
    end
   
   end
 
  if fase == 7 then
    --limitador 8
    -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador8.x1) and (carros.x1 <= limitador8.x2) and
          (carros.y2 >= limitador8.y1 and carros.y2 < limitador8.y1 + 50) then
       
            carros.colisao_acima = true
       
        end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador8.y2 >= carros.y1) and (limitador8.y1 <= carros.y2) and (carros.x2 >= limitador8.x1 and carros.x2 <= (limitador8.x1+  50)) then
       
          carros.colisao_esquerda = true
       
      end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador8.y2 >= carros.y1) and (limitador8.y1 <= carros.y2) and (carros.x1 <= limitador8.x2 and carros.x1 >= (limitador8.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
   end
   --limitador 9 
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador9.x1) and (carros.x1 <= limitador9.x2) and
      (carros.y2 >= limitador9.y1 and carros.y2 < limitador9.y1 + 50) then
       
        carros.colisao_acima = true
       
        end
   end
    ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador9.y2 >= carros.y1) and (limitador9.y1 <= carros.y2) and (carros.x2 >= limitador9.x1 and carros.x2 <= (limitador9.x1+  50)) then
       
       carros.colisao_esquerda = true
       
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador9.y2 >= carros.y1) and (limitador9.y1 <= carros.y2) and (carros.x1 <= limitador9.x2 and carros.x1 >= (limitador9.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
   end
   --limitador 10
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador10.x1) and (carros.x1 <= limitador10.x2) and
      (carros.y1 <= limitador10.y2 and carros.y2 > limitador10.y2 - 50) then
       
       carros.colisao_abaixo = true
      
        end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador10.x1) and (carros.x1 <= limitador10.x2) and
      (carros.y2 >= limitador10.y1 and carros.y2 < limitador10.y1 + 50) then
       
        carros.colisao_acima = true
       
        end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador10.y2 >= carros.y1) and (limitador10.y1 <= carros.y2) and (carros.x2 >= limitador10.x1 and carros.x2 <= (limitador10.x1+  50)) then
       
       carros.colisao_esquerda = true
       
      end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador10.y2 >= carros.y1) and (limitador10.y1 <= carros.y2) and (carros.x1 <= limitador10.x2 and carros.x1 >= (limitador10.x2-  50)) then
       
       carros.colisao_direita = true
       
      end
   end
    --limitador 11
     -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador11.x1) and (carros.x1 <= limitador11.x2) and
      (carros.y1 <= limitador11.y2 and carros.y2 > limitador11.y2 - 50) then
       
       carros.colisao_abaixo = true
      
        end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador11.x1) and (carros.x1 <= limitador11.x2) and
      (carros.y2 >= limitador11.y1 and carros.y2 < limitador11.y1 + 50) then
       
        carros.colisao_acima = true
       
        end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador11.y2 >= carros.y1) and (limitador11.y1 <= carros.y2) and (carros.x2 >= limitador11.x1 and carros.x2 <= (limitador11.x1+  50)) then
       
       carros.colisao_esquerda = true
       
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador11.y2 >= carros.y1) and (limitador11.y1 <= carros.y2) and (carros.x1 <= limitador11.x2 and carros.x1 >= (limitador11.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
   end
   
    --limitador 12
    
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador12.x1) and (carros.x1 <= limitador12.x2) and
      (carros.y2 >= limitador12.y1 and carros.y2 < limitador12.y1 + 50) then
       
        carros.colisao_acima = true
       
      end
   end
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador12.y2 >= carros.y1) and (limitador12.y1 <= carros.y2) and (carros.x2 >= limitador12.x1 and carros.x2 <= (limitador12.x1+  50)) then
       
       carros.colisao_esquerda = true
       
      end
   end
    
    --limitador 13
      -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador13.x1) and (carros.x1 <= limitador13.x2) and
      (carros.y1 <= limitador13.y2 and carros.y2 > limitador13.y2 - 50) then
       
       carros.colisao_abaixo = true
      
      end
   end
   
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador13.y2 >= carros.y1) and (limitador13.y1 <= carros.y2) and (carros.x2 >= limitador13.x1 and carros.x2 <= (limitador13.x1+  50)) then
       
        carros.colisao_esquerda = true
       
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador13.y2 >= carros.y1) and (limitador13.y1 <= carros.y2) and (carros.x1 <= limitador13.x2 and carros.x1 >= (limitador13.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
   end
   
    --limitador 14
     -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  limitador14.x1) and (carros.x1 <= limitador14.x2) and
      (carros.y1 <= limitador14.y2 and carros.y2 > limitador14.y2 - 50) then
       
       carros.colisao_abaixo = true
      
        end
   end
   
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador14.y2 >= carros.y1) and (limitador14.y1 <= carros.y2) and (carros.x2 >= limitador14.x1 and carros.x2 <= (limitador14.x1+  50)) then
       
       carros.colisao_esquerda = true
       
      end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador14.y2 >= carros.y1) and (limitador14.y1 <= carros.y2) and (carros.x1 <= limitador14.x2 and carros.x1 >= (limitador14.x2-  50)) then
       
       carros.colisao_direita = true
       
        end
   end
    --limitador 15
    -- carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12  then
      if (carros.x2 >=  limitador15.x1) and (carros.x1 <= limitador15.x2) and
      (carros.y1 <= limitador15.y2 and carros.y2 > limitador15.y2 - 50) then
       
       carros.colisao_abaixo = true
      
          end
   end
   
   -- carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
      if (carros.x2 >=  limitador15.x1) and (carros.x1 <= limitador15.x2) and
      (carros.y2 >= limitador15.y1 and carros.y2 < limitador15.y1 + 50) then
       
        carros.colisao_acima = true
       
          end
   end
    
   if carros.frame >= 2 and carros.frame <= 6 then
      if (limitador15.y2 >= carros.y1) and (limitador15.y1 <= carros.y2) and (carros.x2 >= limitador15.x1 and carros.x2 <= (limitador15.x1+  50)) then
       
          carros.colisao_esquerda = true
       
        end
   end
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (limitador15.y2 >= carros.y1) and (limitador15.y1 <= carros.y2) and (carros.x1 <= limitador15.x2 and carros.x1 >= (limitador15.x2-  50)) then
       
        carros.colisao_direita = true
       
        end
   end 
    
  end
  -- muros
  --carro acima
   if carros.frame >= 5 and carros.frame <= 9 then
   if (carros.x2 >=  muro1.x1) and (carros.x1 <= muro1.x2) and
      (carros.y2 - 21>= muro1.y1 and carros.y2 < muro1.y1 + 50) then
       
        carros.colisao_acima = true
       
    end
   end
    
    --carro abaixo
   if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 11 or carros.frame == 12 then
      if (carros.x2 >=  muro2.x1) and (carros.x1 <= muro2.x2) and
         (carros.y1 <= muro2.y2 and carros.y2 > muro2.y2 - 50) then
       
         carros.colisao_abaixo = true
      
        end
   end 
     
   
   ---carro a direita
   if carros.frame >= 8 and carros.frame <= 12 then
      if (muro3.y2 >= carros.y1) and (muro3.y1 <= carros.y2) and (carros.x1 <= muro3.x2 and carros.x1 >= (muro3.x2-  50)) then
       
         carros.colisao_direita = true
      
        end
   end 
   
   ---carro a esquerda
   if carros.frame >= 2 and carros.frame <= 6 then
      if (muro4.y2 >= carros.y1) and (muro4.y1 <= carros.y2) and (carros.x2 - 22 >= muro4.x1 and carros.x2 <= (muro4.x1 + 50)) then
       
        carros.colisao_esquerda = true
      
        end
   end

   --efeito reativo dos itens(maquina1)
    if (((maquina_1.x2 >=  missil.x1_) and (maquina_1.x1 <= missil.x2_) and
      (maquina_1.y1  <= missil.y2_ and maquina_1.y2 > missil.y2_)) or 
    
      ((maquina_1.x2 >=  missil.x1_) and (maquina_1.x1 <= missil.x2_) and
      (maquina_1.y2 >= missil.y1_ and maquina_1.y2 < missil.y1_)) or 
    
      ((missil.y2_ >= maquina_1.y1) and (missil.y1_ <= maquina_1.y2) and 
      (maquina_1.x2 >= missil.x1_ and maquina_1.x2 <= missil.x1_)) or 
      ((missil.y2_ >= maquina_1.y1) and (missil.y1_ <= maquina_1.y2) and 
      (maquina_1.x1 <= missil.x2_ and maquina_1.x1 >= missil.x2_))) and (missil.ativo == false ) and missil.esplosao == false then
       
       play_som(som[2], 1, 1, false) 
       maquina_1.explosao = true 
       aceleracao.maquina_1 = 0
       missil.esplosao = true 
    
  end

    if (((maquina_1.x2 >=  mina.x1_) and (maquina_1.x1 <= mina.x2_) and
      (maquina_1.y1 <= mina.y2_ and maquina_1.y2 > mina.y2_)) or 
      ((maquina_1.x2 >=  mina.x1_) and (maquina_1.x1 <= mina.x2_) and
      (maquina_1.y2 >= mina.y1_ and maquina_1.y2 < mina.y1_)) or 
      ((mina.y2_ >= maquina_1.y1) and (mina.y1_ <= maquina_1.y2) and 
      (maquina_1.x2 >= mina.x1_ and maquina_1.x2 <= mina.x1_)) or 
      ((mina.y2_ >= maquina_1.y1) and (mina.y1_ <= maquina_1.y2) and 
      (maquina_1.x1 <= mina.x2_ and maquina_1.x1 >= mina.x2_))) and mina.ativo == true and mina.gatilho == true then
      
       play_som(som[2], 1, 1, false)
       maquina_1.explosao = true 
       aceleracao.maquina_1 = 50
       mina.ativo = false -- desativando mina
      
      end
  
    
    if (((maquina_1.x2 >=  armadilha.x1_) and (maquina_1.x1 <= armadilha.x2_) and
      (maquina_1.y1 <= armadilha.y2_ and maquina_1.y2 > armadilha.y2_)) or
    
      ((maquina_1.x2 >=  armadilha.x1_) and (maquina_1.x1 <= armadilha.x2_) and
      (maquina_1.y2 >= armadilha.y1_ and maquina_1.y2 < armadilha.y1_)) or 
    
      ((armadilha.y2_ >= maquina_1.y1) and (armadilha.y1_ <= maquina_1.y2) and 
      (maquina_1.x2 >= armadilha.x1_ and maquina_1.x2 <= armadilha.x1_)) or 
    
      ((armadilha.y2_ >= maquina_1.y1) and (armadilha.y1_ <= maquina_1.y2) and 
      (maquina_1.x1 <= armadilha.x2_ and maquina_1.x1 >= armadilha.x2_))) and 
      (armadilha.ativo == true and armadilha.gatilho == true and  maquina_2.armadilha == false and maquina_3.armadilha == false and maquina_4.armadilha == false)then
       
        if armadilha.aux_som_m  == true then
              play_som(som[7], 1, 1, false)
              armadilha.aux_som_m = false
          end
       
       timer.trap_car1 = timer.trap_car1 + dt
       if timer.trap_car1 <= 5 then
         maquina_1.armadilha = true
         maquina_2.armadilha = false
         maquina_3.armadilha = false
         maquina_4.armadilha = false
         aceleracao.maquina_1 = - 3
         
       elseif timer.trap_car1 > 5 then
         armadilha.aux_som_m = true
         play_som(som[7], 1, 1, false)
         armadilha.ativo = false
         maquina_1.armadilha = false
    
         end
       
      end
    if fase <= 6 then
    --efeito reativo dos itens(maquina2)
    if (((maquina_2.x2 >=  missil.x1_) and (maquina_2.x1 <= missil.x2_) and
      (maquina_2.y1 <= missil.y2_ and maquina_2.y2 > missil.y2_)) or 
      ((maquina_2.x2 >=  missil.x1_) and (maquina_2.x1 <= missil.x2_) and
      (maquina_2.y2 >= missil.y1_ and maquina_2.y2 < missil.y1_)) or 
      ((missil.y2_ >= maquina_2.y1) and (missil.y1_ <= maquina_2.y2) and 
      (maquina_2.x2 >= missil.x1_ and maquina_2.x2 <= missil.x1_)) or 
      ((missil.y2_ >= maquina_2.y1) and (missil.y1_ <= maquina_2.y2) and 
      (maquina_2.x1 <= missil.x2_ and maquina_2.x1 >= missil.x2_))) and (missil.ativo == false ) and missil.esplosao == false then
       
       play_som(som[2], 1, 1, false) 
       maquina_2.explosao = true 
       aceleracao.maquina_2 = 0
       missil.esplosao = true
    
      end
    if (((maquina_2.x2 >=  mina.x1_) and (maquina_2.x1 <= mina.x2_) and
      (maquina_2.y1 <= mina.y2_ and maquina_2.y2 > mina.y2_)) or 
      ((maquina_2.x2 >=  mina.x1_) and (maquina_2.x1 <= mina.x2_) and
      (maquina_2.y2 >= mina.y1_ and maquina_2.y2 < mina.y1_)) or 
      ((mina.y2_ >= maquina_2.y1) and (mina.y1_ <= maquina_2.y2) and 
      (maquina_2.x2 >= mina.x1_ and maquina_2.x2 <= mina.x1_)) or 
      ((mina.y2_ >= maquina_2.y1) and (mina.y1_ <= maquina_2.y2) and 
      (maquina_2.x1 <= mina.x2_ and maquina_2.x1 >= mina.x2_))) and mina.ativo == true and mina.gatilho == true then
       
       play_som(som[2], 1, 1, false)
       maquina_2.explosao = true 
       aceleracao.maquina_2 = 50
       mina.ativo = false 
      end
    
    if (((maquina_2.x2 >=  armadilha.x1_) and (maquina_2.x1 <= armadilha.x2_) and
      (maquina_2.y1 <= armadilha.y2_ and maquina_2.y2 > armadilha.y2_)) or 
      ((maquina_2.x2 >=  armadilha.x1_) and (maquina_2.x1 <= armadilha.x2_) and
      (maquina_2.y2 >= armadilha.y1_ and maquina_2.y2 < armadilha.y1_)) or 
      ((armadilha.y2_ >= maquina_2.y1) and (armadilha.y1_ <= maquina_2.y2) and 
      (maquina_2.x2 >= armadilha.x1_ and maquina_2.x2 <= armadilha.x1_)) or 
      ((armadilha.y2_ >= maquina_2.y1) and (armadilha.y1_ <= maquina_2.y2) and 
      (maquina_2.x1 <= armadilha.x2_ and maquina_2.x1 >= armadilha.x2_))) and 
      (armadilha.ativo == true and armadilha.gatilho == true and maquina_1.armadilha == false and maquina_3.armadilha == false and maquina_4.armadilha == false) then
     
      if armadilha.aux_som_m  == true then
              play_som(som[7], 1, 1, false)
              armadilha.aux_som_m = false
          end
     
       timer.trap_car2 = timer.trap_car2 + dt
       if timer.trap_car2 <= 5 then
          maquina_2.armadilha = true
          maquina_1.armadilha = false
          maquina_3.armadilha = false
          maquina_4.armadilha = false
         aceleracao.maquina_2 = - 3
        elseif timer.trap_car2 > 5 then
         armadilha.aux_som_m = true
         play_som(som[7], 1, 1, false)
         armadilha.ativo = false
         maquina_2.armadilha = false
         
         end
       
      end
     --efeito reativo dos itens(maquina3)
    if (((maquina_3.x2 >=  missil.x1_) and (maquina_3.x1 <= missil.x2_) and
      (maquina_3.y1 <= missil.y2_ and maquina_3.y2 > missil.y2_)) or 
      ((maquina_3.x2 >=  missil.x1_) and (maquina_3.x1 <= missil.x2_) and
      (maquina_3.y2 >= missil.y1_ and maquina_3.y2 < missil.y1_)) or 
      ((missil.y2_ >= maquina_3.y1) and (missil.y1_ <= maquina_3.y2) and 
      (maquina_3.x2 >= missil.x1_ and maquina_3.x2 <= missil.x1_)) or 
      ((missil.y2_ >= maquina_3.y1) and (missil.y1_ <= maquina_3.y2) and 
      (maquina_3.x1 <= missil.x2_ and maquina_3.x1 >= missil.x2_))) and (missil.ativo == false ) and missil.esplosao == false then
       
       play_som(som[2], 1, 1, false)
       maquina_3.explosao = true 
       aceleracao.maquina_3 = 0
       missil.esplosao = true
    
      end
    if (((maquina_3.x2 >=  mina.x1_) and (maquina_3.x1 <= mina.x2_) and
      (maquina_3.y1 <= mina.y2_ and maquina_3.y2 > mina.y2_)) or 
      ((maquina_3.x2 >=  mina.x1_) and (maquina_3.x1 <= mina.x2_) and
      (maquina_3.y2 >= mina.y1_ and maquina_3.y2 < mina.y1_)) or 
      ((mina.y2_ >= maquina_3.y1) and (mina.y1_ <= maquina_3.y2) and 
      (maquina_3.x2 >= mina.x1_ and maquina_3.x2 <= mina.x1_)) or 
      ((mina.y2_ >= maquina_3.y1) and (mina.y1_ <= maquina_3.y2) and 
      (maquina_3.x1 <= mina.x2_ and maquina_3.x1 >= mina.x2_))) and mina.ativo == true and mina.gatilho == true then
       
       play_som(som[2], 1, 1, false)
       maquina_3.explosao = true 
       aceleracao.maquina_3 = 50
       mina.ativo = false
      
      end
    
    if (((maquina_3.x2 >=  armadilha.x1_) and (maquina_3.x1 <= armadilha.x2_) and
      (maquina_3.y1 <= armadilha.y2_ and maquina_3.y2 > armadilha.y2_)) or 
      ((maquina_3.x2 >=  armadilha.x1_) and (maquina_3.x1 <= armadilha.x2_) and
      (maquina_3.y2 >= armadilha.y1_ and maquina_3.y2 < armadilha.y1_)) or 
      ((armadilha.y2_ >= maquina_3.y1) and (armadilha.y1_ <= maquina_3.y2) and 
      (maquina_3.x2 >= armadilha.x1_ and maquina_3.x2 <= armadilha.x1_)) or 
      ((armadilha.y2_ >= maquina_3.y1) and (armadilha.y1_ <= maquina_3.y2) and 
      (maquina_3.x1 <= armadilha.x2_ and maquina_3.x1 >= armadilha.x2_))) and (armadilha.ativo == true and  armadilha.gatilho == true and maquina_2.armadilha == false and maquina_1.armadilha == false and maquina_4.armadilha == false) then
       
       if armadilha.aux_som_m  == true then
              play_som(som[7], 1, 1, false)
              armadilha.aux_som_m = false
          end
       
       timer.trap_car3 = timer.trap_car3 + dt
       if timer.trap_car3 <= 5 then
          maquina_3.armadilha = true
          maquina_2.armadilha = false
          maquina_1.armadilha = false
          maquina_4.armadilha = false
         aceleracao.maquina_3 = - 3
        elseif timer.trap_car3 > 5 then
         armadilha.aux_som_m = true
         armadilha.ativo = false
         maquina_3.armadilha = false
         play_som(som[7], 1, 1, false)
         end
       
      end
     --efeito reativo dos itens(maquina4)
    if (((maquina_4.x2 >=  missil.x1_) and (maquina_4.x1 <= missil.x2_) and
      (maquina_4.y1 <= missil.y2_ and maquina_4.y2 > missil.y2_)) or 
      ((maquina_4.x2 >=  missil.x1_) and (maquina_4.x1 <= missil.x2_) and
      (maquina_4.y2 >= missil.y1_ and maquina_4.y2 < missil.y1_)) or 
      ((missil.y2_ >= maquina_4.y1) and (missil.y1_ <= maquina_4.y2) and 
      (maquina_4.x2 >= missil.x1_ and maquina_4.x2 <= missil.x1_)) or 
      ((missil.y2_ >= maquina_4.y1) and (missil.y1_ <= maquina_4.y2) and 
      (maquina_4.x1 <= missil.x2_ and maquina_4.x1 >= missil.x2_))) and (missil.ativo == false and  escudo.ativo_maquina == false) and missil.esplosao == false then
       
       play_som(som[2], 1, 1, false)
       missil.visivel = false
       maquina_4.explosao = true 
       aceleracao.maquina_4 = 0
       missil.esplosao = true
    
      end
    if (((maquina_4.x2 >=  mina.x1_) and (maquina_4.x1 <= mina.x2_) and
      (maquina_4.y1 <= mina.y2_ and maquina_4.y2 > mina.y2_)) or 
      ((maquina_4.x2 >=  mina.x1_) and (maquina_4.x1 <= mina.x2_) and
      (maquina_4.y2 >= mina.y1_ and maquina_4.y2 < mina.y1_)) or 
      ((mina.y2_ >= maquina_4.y1) and (mina.y1_ <= maquina_4.y2) and 
      (maquina_4.x2 >= mina.x1_ and maquina_4.x2 <= mina.x1_)) or 
      ((mina.y2_ >= maquina_4.y1) and (mina.y1_ <= maquina_4.y2) and 
      (maquina_4.x1 <= mina.x2_ and maquina_4.x1 >= mina.x2_))) and (mina.ativo == true and mina.gatilho == true and  escudo.ativo_maquina == false )then
       
       play_som(som[2], 1, 1, false)
       maquina_4.explosao = true 
       aceleracao.maquina_4 = 50
       mina.ativo = false 
      
      end
    
    if (((maquina_4.x2 >=  armadilha.x1_) and (maquina_4.x1 <= armadilha.x2_) and
      (maquina_4.y1 <= armadilha.y2_ and maquina_4.y2 > armadilha.y2_)) or 
      ((maquina_4.x2 >=  armadilha.x1_) and (maquina_4.x1 <= armadilha.x2_) and
      (maquina_4.y2 >= armadilha.y1_ and maquina_4.y2 < armadilha.y1_)) or 
      ((armadilha.y2_ >= maquina_4.y1) and (armadilha.y1_ <= maquina_4.y2) and 
      (maquina_4.x2 >= armadilha.x1_ and maquina_4.x2 <= armadilha.x1_)) or 
      ((armadilha.y2_ >= maquina_4.y1) and (armadilha.y1_ <= maquina_4.y2) and 
      (maquina_4.x1 <= armadilha.x2_ and maquina_4.x1 >= armadilha.x2_))) and (armadilha.ativo == true and armadilha.gatilho == true and  maquina_2.armadilha == false and maquina_3.armadilha == false and maquina_1.armadilha == false) and escudo.ativo_maquina == false then
       
            if armadilha.aux_som_m  == true then
              play_som(som[7], 1, 1, false)
              armadilha.aux_som_m = false
              end
        
       timer.trap_car4 = timer.trap_car4 + dt
       if timer.trap_car4 <= 5 then
         maquina_4.armadilha = true
         maquina_2.armadilha = false
         maquina_3.armadilha = false
         maquina_1.armadilha = false
         aceleracao.maquina_4 = - 3
        elseif timer.trap_car4 > 5 then
         armadilha.aux_som_m = true
         play_som(som[7], 1, 1, false)
         armadilha.ativo = false
         maquina_4.armadilha = false
         
         end
       
    end
   end 
    --efeito reativo dos itens(player)
    if (((carros.x2 - 150 >=  missil.xm1_) and (carros.x1  <= missil.xm2_) and -- carro a esquerda
      (carros.y1 <= missil.ym2_ and carros.y2 - 70 >= missil.ym1_)) or 
    
      ((carros.x2 >=  missil.xm1_) and (carros.x1 <= missil.xm2_) and
      (carros.y2 >= missil.ym1_ and carros.y2 < missil.ym1_)) or 
    
      ((missil.ym2_ >= carros.y1) and (missil.ym1_ <= carros.y2) and 
      (carros.x2 >= missil.xm1_ and carros.x2 <= missil.xm1_)) or 
      ((missil.ym2_ >= carros.y1) and (missil.ym1_ <= carros.y2) and 
      (carros.x1 <= missil.xm2_ and carros.x1 >= missil.xm2_))) and 
      (missil.gatilho_m == true and missil.aceleracao_m > 301 and escudo.gatilho ~= true and mina.explosao == false) then
       
       missil.gatilho_m = false
       play_som(som[2], 1, 1, false)
       aceleracao.carro1 = 0 -- perda de velocidade do player
       missil.esplosao_m = true -- esplosão do player
         
        
      end
  
  if fase <= 6 then
    if((mina.ym1_ <= carros.y2 - 70) and (mina.ym2_ >= carros.y1) and 
      (carros.x2 - 145 >= mina.xm1_  and carros.x1 < mina.xm2_ ))
      and (mina.ativo_maquina == true and escudo.gatilho ~= true and missil.esplosao_m == false) then
       
       play_som(som[2], 1, 1, false)
       aceleracao.carro1 = 50
       mina.ativo_maquina = false
       mina.explosao = true
      
      end
    
    if ((armadilha.ym1_ <= carros.y2 - 70) and (armadilha.ym2_ >= carros.y1) and 
      (carros.x2 - 145 >= armadilha.xm1_  and carros.x1 < armadilha.xm2_ )) -- colisão corrigida
      and (armadilha.ativo_maquina == true and  escudo.gatilho ~= true) then
         armadilha.p = true
          
        if armadilha.aux_som  == true then
              play_som(som[7], 1, 1, false)
              armadilha.aux_som = false
          end

    end
   
   if  armadilha.p == true then
      
      timer.trap_player = timer.trap_player + dt
      if timer.trap_player > 0 and timer.trap_player <= 5 then
        
         timer.item_3 = 0 --trava o tempo de randomização
         aceleracao.carro1 = - 5
      
       elseif timer.trap_player >= 5 then
         armadilha.ativo_maquina = false
         timer.trap_player = 0
         play_som(som[7], 1, 1, false)
          armadilha.p = false
				 
         
         
         end
      end
   
   end
   --efeito reativo da colisão
   local constante_co = 1.5
     --abaixo
    if carros.colisao_abaixo == true or colisao_abaixo == true  then
       
      if carros.colisao_abaixo == true then
      timer.limitador = timer.limitador + dt
        end
  
      if aceleracao.carro1 >= 800 then
        
        aceleracao.carro1 = 800
        
        end
 
      pista.y = pista.y - (dt * aceleracao.carro1) /constante_co
      maquina_1.y = maquina_1.y - (dt * aceleracao.carro1) /constante_co -- posição relativa maquina
      maquina_2.y = maquina_2.y - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_3.y = maquina_3.y - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_4.y = maquina_4.y - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      limitador1.y = limitador1.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador2.y = limitador2.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador3.y = limitador3.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador4.y = limitador4.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador5.y = limitador5.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador6.y = limitador6.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador7.y = limitador7.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador8.y = limitador8.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador9.y = limitador9.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador10.y = limitador10.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador11.y = limitador11.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador12.y = limitador12.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador13.y = limitador13.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador14.y = limitador14.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador15.y = limitador15.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador16.y = limitador16.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador17.y = limitador17.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador18.y = limitador18.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador19.y = limitador19.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador20.y = limitador20.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador21.y = limitador21.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador22.y = limitador22.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador23.y = limitador23.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador24.y = limitador24.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador25.y = limitador25.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador26.y = limitador26.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador27.y = limitador27.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador28.y = limitador28.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador29.y = limitador29.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador30.y = limitador30.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador31.y = limitador31.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      muro1.y = muro1.y - (dt * aceleracao.carro1/constante_co)-- posição relativa do muro
      muro2.y = muro2.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro3.y = muro3.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro4.y = muro4.y - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      armadilha.yp1 = armadilha.yp1 - (dt * aceleracao.carro1)/constante_co
      armadilha.yp1_ = armadilha.yp1_ - (dt * aceleracao.carro1)/constante_co--player
      armadilha.ym1_ = armadilha.ym1_ - (dt * aceleracao.carro1)/constante_co--maquina
      escudo.yp1 = escudo.yp1 - (dt * aceleracao.carro1)/constante_co
      escudo.ym1_ = escudo.ym1_ - (dt * aceleracao.carro1)/constante_co--maquina
      missil.yp1 = missil.yp1 - (dt * aceleracao.carro1)/constante_co
      missil.yp1_ = missil.yp1_ - (dt * aceleracao.carro1)/constante_co--player
      missil.ym1_ = missil.ym1_ - (dt * aceleracao.carro1)/constante_co--maquina
      mina.yp1 = mina.yp1 - (dt * aceleracao.carro1)/constante_co
      mina.yp1_ = mina.yp1_ - (dt * aceleracao.carro1)/constante_co--deixada pelo player
      mina.ym1_ = mina.ym1_ - (dt * aceleracao.carro1)/constante_co--deixada pela maquina
      identificadores.y1 = identificadores.y1 - (dt * aceleracao.carro1)/constante_co
      identificadores.y2 = identificadores.y2 - (dt * aceleracao.carro1)/constante_co
      identificadores.y3 = identificadores.y3 - (dt * aceleracao.carro1)/constante_co
      identificadores.y4 = identificadores.y4 - (dt * aceleracao.carro1)/constante_co
      identificadores.y5 = identificadores.y5 - (dt * aceleracao.carro1)/constante_co
      seta.y1 = seta.y1 - (dt * aceleracao.carro1)/constante_co
      seta.y2 = seta.y2 - (dt * aceleracao.carro1)/constante_co
      seta.y3 = seta.y3 - (dt * aceleracao.carro1)/constante_co
      seta.y4 = seta.y4 - (dt * aceleracao.carro1)/constante_co
      seta.y5 = seta.y5 - (dt * aceleracao.carro1)/constante_co
      seta.y6 = seta.y6 - (dt * aceleracao.carro1)/constante_co
      seta.y7 = seta.y7 - (dt * aceleracao.carro1)/constante_co
      seta.y8 = seta.y8 - (dt * aceleracao.carro1)/constante_co
      seta.y9 = seta.y9 - (dt * aceleracao.carro1)/constante_co
      seta.y10 = seta.y10 - (dt * aceleracao.carro1)/constante_co
      seta.y11 = seta.y11 - (dt * aceleracao.carro1)/constante_co
      seta.y12 = seta.y12 - (dt * aceleracao.carro1)/constante_co
      seta.y13 = seta.y13 - (dt * aceleracao.carro1)/constante_co
      seta.y14 = seta.y14 - (dt * aceleracao.carro1)/constante_co
      seta.y15 = seta.y15 - (dt * aceleracao.carro1)/constante_co
      seta.y16 = seta.y16 - (dt * aceleracao.carro1)/constante_co
      seta.y17 = seta.y17 - (dt * aceleracao.carro1)/constante_co
      seta.y18 = seta.y18 - (dt * aceleracao.carro1)/constante_co
      seta.y19 = seta.y19 - (dt * aceleracao.carro1)/constante_co
      seta.y20 = seta.y20 - (dt * aceleracao.carro1)/constante_co
      seta.y21 = seta.y21 - (dt * aceleracao.carro1)/constante_co
      seta.y22 = seta.y22 - (dt * aceleracao.carro1)/constante_co
      seta.y23 = seta.y23 - (dt * aceleracao.carro1)/constante_co
      seta.y24 = seta.y24 - (dt * aceleracao.carro1)/constante_co
      seta.y25 = seta.y25 - (dt * aceleracao.carro1)/constante_co
      seta.y26 = seta.y26 - (dt * aceleracao.carro1)/constante_co
      seta.y27 = seta.y27 - (dt * aceleracao.carro1)/constante_co
      seta.y28 = seta.y28 - (dt * aceleracao.carro1)/constante_co
      seta.y29 = seta.y29 - (dt * aceleracao.carro1)/constante_co
      seta.y30 = seta.y30 - (dt * aceleracao.carro1)/constante_co
      seta.y31 = seta.y31 - (dt * aceleracao.carro1)/constante_co
      seta.y32 = seta.y32 - (dt * aceleracao.carro1)/constante_co
      seta.y33 = seta.y33 - (dt * aceleracao.carro1)/constante_co
      seta.y34 = seta.y34 - (dt * aceleracao.carro1)/constante_co
      seta.y35 = seta.y35 - (dt * aceleracao.carro1)/constante_co
      seta.y36 = seta.y36 - (dt * aceleracao.carro1)/constante_co
      seta.y37 = seta.y37 - (dt * aceleracao.carro1)/constante_co
      seta.y38 = seta.y38 - (dt * aceleracao.carro1)/constante_co
      seta.y39 = seta.y39 - (dt * aceleracao.carro1)/constante_co
      seta.y40 = seta.y40 - (dt * aceleracao.carro1)/constante_co
      seta.y41 = seta.y41 - (dt * aceleracao.carro1)/constante_co
      seta.y42 = seta.y42 - (dt * aceleracao.carro1)/constante_co
      seta.y43 = seta.y43 - (dt * aceleracao.carro1)/constante_co
      seta.y44 = seta.y44 - (dt * aceleracao.carro1)/constante_co
      seta.y45 = seta.y45 - (dt * aceleracao.carro1)/constante_co
      seta.y46 = seta.y46 - (dt * aceleracao.carro1)/constante_co
      seta.y47 = seta.y47 - (dt * aceleracao.carro1)/constante_co
      seta.y48 = seta.y48 - (dt * aceleracao.carro1)/constante_co
      seta.y49 = seta.y49 - (dt * aceleracao.carro1)/constante_co
      seta.y50 = seta.y50 - (dt * aceleracao.carro1)/constante_co
      seta.y51 = seta.y51 - (dt * aceleracao.carro1)/constante_co
      seta.y52 = seta.y52 - (dt * aceleracao.carro1)/constante_co
      seta.y53 = seta.y53 - (dt * aceleracao.carro1)/constante_co
      seta.y54 = seta.y54 - (dt * aceleracao.carro1)/constante_co
      seta.y55 = seta.y55 - (dt * aceleracao.carro1)/constante_co
      seta.y56 = seta.y56 - (dt * aceleracao.carro1)/constante_co
      seta.y57 = seta.y57 - (dt * aceleracao.carro1)/constante_co
      seta.y58 = seta.y58 - (dt * aceleracao.carro1)/constante_co
      seta.y59 = seta.y59 - (dt * aceleracao.carro1)/constante_co     
      
      if timer.limitador >= 0.2 then
        
        carros.colisao_abaixo = false
        aceleracao.carro1 = 0
        timer.limitador = 0
        play_som(som[14], 1, 1, false)
        
        end
      
       if timer.colisao > 0 then
        
        aceleracao.carro1 = aceleracao.carro1 / 1.1
        timer.colisao = 0
        
        carros.x = 650
        carros.y = 350-- posição padrão do jogador
        
        end
    
    end
    --acima
    if carros.colisao_acima == true or colisao_acima == true then
      
     
     if carros.colisao_acima == true then
      timer.limitador = timer.limitador + dt
      end
       
      if aceleracao.carro1 >= 800 then
        
        aceleracao.carro1 = 800
        
        end

      pista.y = pista.y + (dt * aceleracao.carro1)/constante_co
      maquina_1.y = maquina_1.y + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_2.y = maquina_2.y + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_3.y = maquina_3.y + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_4.y = maquina_4.y + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      limitador1.y = limitador1.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador2.y = limitador2.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador3.y = limitador3.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador4.y = limitador4.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador5.y = limitador5.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador6.y = limitador6.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador7.y = limitador7.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador8.y = limitador8.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador9.y = limitador9.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador10.y = limitador10.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador11.y = limitador11.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador12.y = limitador12.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador13.y = limitador13.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador14.y = limitador14.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador15.y = limitador15.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador16.y = limitador16.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador17.y = limitador17.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador18.y = limitador18.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador19.y = limitador19.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador20.y = limitador20.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador21.y = limitador21.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador22.y = limitador22.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador23.y = limitador23.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador24.y = limitador24.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador25.y = limitador25.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador26.y = limitador26.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador27.y = limitador27.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador28.y = limitador28.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador29.y = limitador29.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador30.y = limitador30.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador31.y = limitador31.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      muro1.y = muro1.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro2.y = muro2.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro3.y = muro3.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro4.y = muro4.y + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      armadilha.yp1 = armadilha.yp1 + (dt * aceleracao.carro1)/constante_co
      armadilha.yp1_ = armadilha.yp1_ + (dt * aceleracao.carro1)/constante_co--player
      armadilha.ym1_ = armadilha.ym1_ + (dt * aceleracao.carro1)/constante_co--maquina
      escudo.yp1 = escudo.yp1 + (dt * aceleracao.carro1)/constante_co
      escudo.ym1_ = escudo.ym1_ + (dt * aceleracao.carro1)/constante_co--maquina
      missil.yp1 = missil.yp1 + (dt * aceleracao.carro1)/constante_co
      missil.yp1_ = missil.yp1_ + (dt * aceleracao.carro1)/constante_co--player
      missil.ym1_ = missil.ym1_ + (dt * aceleracao.carro1)/constante_co--maquina
      mina.yp1 = mina.yp1 + (dt * aceleracao.carro1)/constante_co
      mina.yp1_ = mina.yp1_ + (dt * aceleracao.carro1)/constante_co--deixada pelo player
      mina.ym1_ = mina.ym1_ + (dt * aceleracao.carro1)/constante_co--deixada pela maquina
      identificadores.y1 = identificadores.y1 + (dt * aceleracao.carro1)/constante_co
      identificadores.y2 = identificadores.y2 + (dt * aceleracao.carro1)/constante_co
      identificadores.y3 = identificadores.y3 + (dt * aceleracao.carro1)/constante_co
      identificadores.y4 = identificadores.y4 + (dt * aceleracao.carro1)/constante_co
      identificadores.y5 = identificadores.y5 + (dt * aceleracao.carro1)/constante_co
          seta.y1 = seta.y1 + (dt * aceleracao.carro1)/constante_co
          seta.y2 = seta.y2 + (dt * aceleracao.carro1)/constante_co
          seta.y3 = seta.y3 + (dt * aceleracao.carro1)/constante_co
          seta.y4 = seta.y4 + (dt * aceleracao.carro1)/constante_co
          seta.y5 = seta.y5 + (dt * aceleracao.carro1)/constante_co
          seta.y6 = seta.y6 + (dt * aceleracao.carro1)/constante_co
          seta.y7 = seta.y7 + (dt * aceleracao.carro1)/constante_co
          seta.y8 = seta.y8 + (dt * aceleracao.carro1)/constante_co
          seta.y9 = seta.y9 + (dt * aceleracao.carro1)/constante_co
          seta.y10 = seta.y10 + (dt * aceleracao.carro1)/constante_co
          seta.y11 = seta.y11 + (dt * aceleracao.carro1)/constante_co
          seta.y12 = seta.y12 + (dt * aceleracao.carro1)/constante_co
          seta.y13 = seta.y13 + (dt * aceleracao.carro1)/constante_co
          seta.y14 = seta.y14 + (dt * aceleracao.carro1)/constante_co
          seta.y15 = seta.y15 + (dt * aceleracao.carro1)/constante_co
          seta.y16 = seta.y16 + (dt * aceleracao.carro1)/constante_co
          seta.y17 = seta.y17 + (dt * aceleracao.carro1)/constante_co
          seta.y18 = seta.y18 + (dt * aceleracao.carro1)/constante_co
          seta.y19 = seta.y19 + (dt * aceleracao.carro1)/constante_co
          seta.y20 = seta.y20 + (dt * aceleracao.carro1)/constante_co
          seta.y21 = seta.y21 + (dt * aceleracao.carro1)/constante_co
          seta.y22 = seta.y22 + (dt * aceleracao.carro1)/constante_co
          seta.y23 = seta.y23 + (dt * aceleracao.carro1)/constante_co
          seta.y24 = seta.y24 + (dt * aceleracao.carro1)/constante_co
          seta.y25 = seta.y25 + (dt * aceleracao.carro1)/constante_co
          seta.y26 = seta.y26 + (dt * aceleracao.carro1)/constante_co
          seta.y27 = seta.y27 + (dt * aceleracao.carro1)/constante_co
          seta.y28 = seta.y28 + (dt * aceleracao.carro1)/constante_co
          seta.y29 = seta.y29 + (dt * aceleracao.carro1)/constante_co
          seta.y30 = seta.y30 + (dt * aceleracao.carro1)/constante_co
          seta.y31 = seta.y31 + (dt * aceleracao.carro1)/constante_co
          seta.y32 = seta.y32 + (dt * aceleracao.carro1)/constante_co
          seta.y33 = seta.y33 + (dt * aceleracao.carro1)/constante_co
          seta.y34 = seta.y34 + (dt * aceleracao.carro1)/constante_co
          seta.y35 = seta.y35 + (dt * aceleracao.carro1)/constante_co
          seta.y36 = seta.y36 + (dt * aceleracao.carro1)/constante_co
          seta.y37 = seta.y37 + (dt * aceleracao.carro1)/constante_co
          seta.y38 = seta.y38 + (dt * aceleracao.carro1)/constante_co
          seta.y39 = seta.y39 + (dt * aceleracao.carro1)/constante_co
          seta.y40 = seta.y40 + (dt * aceleracao.carro1)/constante_co
          seta.y41 = seta.y41 + (dt * aceleracao.carro1)/constante_co
          seta.y42 = seta.y42 + (dt * aceleracao.carro1)/constante_co
          seta.y43 = seta.y43 + (dt * aceleracao.carro1)/constante_co
          seta.y44 = seta.y44 + (dt * aceleracao.carro1)/constante_co
          seta.y45 = seta.y45 + (dt * aceleracao.carro1)/constante_co
          seta.y46 = seta.y46 + (dt * aceleracao.carro1)/constante_co
          seta.y47 = seta.y47 + (dt * aceleracao.carro1)/constante_co
          seta.y48 = seta.y48 + (dt * aceleracao.carro1)/constante_co
          seta.y49 = seta.y49 + (dt * aceleracao.carro1)/constante_co
          seta.y50 = seta.y50 + (dt * aceleracao.carro1)/constante_co
          seta.y51 = seta.y51 + (dt * aceleracao.carro1)/constante_co
          seta.y52 = seta.y52 + (dt * aceleracao.carro1)/constante_co
          seta.y53 = seta.y53 + (dt * aceleracao.carro1)/constante_co
          seta.y54 = seta.y54 + (dt * aceleracao.carro1)/constante_co
          seta.y55 = seta.y55 + (dt * aceleracao.carro1)/constante_co
          seta.y56 = seta.y56 + (dt * aceleracao.carro1)/constante_co
          seta.y57 = seta.y57 + (dt * aceleracao.carro1)/constante_co
          seta.y58 = seta.y58 + (dt * aceleracao.carro1)/constante_co
          seta.y59 = seta.y59 + (dt * aceleracao.carro1)/constante_co
      
      
      
      if timer.limitador >= 0.2  then
        
        carros.colisao_acima = false
        aceleracao.carro1 = 0
        timer.limitador = 0
        play_som(som[14], 1, 1, false)
        
        end
      
      if timer.colisao > 0 then
        
        aceleracao.carro1 = aceleracao.carro1 / 1.1
        timer.colisao = 0
        carros.x = 650
        carros.y = 350-- posição padrão do jogador
        
        end
      
      
      
      end
    
    --esquerda
    if carros.colisao_esquerda == true or colisao_esquerda == true  then
       
     if carros.colisao_esquerda == true then
      timer.limitador = timer.limitador + dt
      end

      if aceleracao.carro1 >= 800 then
        
        aceleracao.carro1 = 800
        
        end

      pista.x = pista.x + (dt * aceleracao.carro1)/constante_co
      maquina_1.x = maquina_1.x + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_2.x = maquina_2.x + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_3.x = maquina_3.x + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_4.x = maquina_4.x + (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      limitador1.x = limitador1.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador2.x = limitador2.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador3.x = limitador3.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador4.x = limitador4.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador5.x = limitador5.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador6.x = limitador6.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador7.x = limitador7.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador8.x = limitador8.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador9.x = limitador9.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador10.x = limitador10.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador11.x = limitador11.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador12.x = limitador12.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador13.x = limitador13.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador14.x = limitador14.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador15.x = limitador15.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador16.x = limitador16.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador17.x = limitador17.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador18.x = limitador18.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador19.x = limitador19.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador20.x = limitador20.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador21.x = limitador21.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador22.x = limitador22.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador23.x = limitador23.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador24.x = limitador24.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador25.x = limitador25.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador26.x = limitador26.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador27.x = limitador27.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador28.x = limitador28.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador29.x = limitador29.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador30.x = limitador30.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador31.x = limitador31.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      muro1.x = muro1.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro2.x = muro2.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro3.x = muro3.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro4.x = muro4.x + (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      armadilha.xp1 = armadilha.xp1 + (dt * aceleracao.carro1)/constante_co
      armadilha.xp1_ = armadilha.xp1_ + (dt * aceleracao.carro1)/constante_co--player
      armadilha.xm1_ = armadilha.xm1_ + (dt * aceleracao.carro1)/constante_co--maquina
      escudo.xp1 = escudo.xp1 + (dt * aceleracao.carro1)/constante_co
      escudo.xm1_ = escudo.xm1_ + (dt * aceleracao.carro1)/constante_co--player
      missil.xp1 = missil.xp1 + (dt * aceleracao.carro1)/constante_co
      missil.xp1_ = missil.xp1_ + (dt * aceleracao.carro1)/constante_co--player
      missil.xm1_ = missil.xm1_ + (dt * aceleracao.carro1)/constante_co--maquina
      mina.xp1 = mina.xp1 + (dt * aceleracao.carro1)/constante_co
      mina.xp1_ = mina.xp1_ + (dt * aceleracao.carro1)/constante_co--deixada pelo player
      mina.xm1_ = mina.xm1_ + (dt * aceleracao.carro1)/constante_co--deixada pela maquina
      identificadores.x1 = identificadores.x1 + (dt * aceleracao.carro1)/constante_co
      identificadores.x2 = identificadores.x2 + (dt * aceleracao.carro1)/constante_co
      identificadores.x3 = identificadores.x3 + (dt * aceleracao.carro1)/constante_co
      identificadores.x4 = identificadores.x4 + (dt * aceleracao.carro1)/constante_co
      identificadores.x5 = identificadores.x5 + (dt * aceleracao.carro1)/constante_co
          seta.x1 = seta.x1 + (dt * aceleracao.carro1)/constante_co
          seta.x2 = seta.x2 + (dt * aceleracao.carro1)/constante_co
          seta.x3 = seta.x3 + (dt * aceleracao.carro1)/constante_co
          seta.x4 = seta.x4 + (dt * aceleracao.carro1)/constante_co
          seta.x5 = seta.x5 + (dt * aceleracao.carro1)/constante_co
          seta.x6 = seta.x6 + (dt * aceleracao.carro1)/constante_co
          seta.x7 = seta.x7 + (dt * aceleracao.carro1)/constante_co
          seta.x8 = seta.x8 + (dt * aceleracao.carro1)/constante_co
          seta.x9 = seta.x9 + (dt * aceleracao.carro1)/constante_co
          seta.x10 = seta.x10 + (dt * aceleracao.carro1)/constante_co
          seta.x11 = seta.x11 + (dt * aceleracao.carro1)/constante_co
          seta.x12 = seta.x12 + (dt * aceleracao.carro1)/constante_co
          seta.x13 = seta.x13 + (dt * aceleracao.carro1)/constante_co
          seta.x14 = seta.x14 + (dt * aceleracao.carro1)/constante_co
          seta.x15 = seta.x15 + (dt * aceleracao.carro1)/constante_co
          seta.x16 = seta.x16 + (dt * aceleracao.carro1)/constante_co
          seta.x17 = seta.x17 + (dt * aceleracao.carro1)/constante_co
          seta.x18 = seta.x18 + (dt * aceleracao.carro1)/constante_co
          seta.x19 = seta.x19 + (dt * aceleracao.carro1)/constante_co
          seta.x20 = seta.x20 + (dt * aceleracao.carro1)/constante_co
          seta.x21 = seta.x21 + (dt * aceleracao.carro1)/constante_co
          seta.x22 = seta.x22 + (dt * aceleracao.carro1)/constante_co
          seta.x23 = seta.x23 + (dt * aceleracao.carro1)/constante_co
          seta.x24 = seta.x24 + (dt * aceleracao.carro1)/constante_co
          seta.x25 = seta.x25 + (dt * aceleracao.carro1)/constante_co
          seta.x26 = seta.x26 + (dt * aceleracao.carro1)/constante_co
          seta.x27 = seta.x27 + (dt * aceleracao.carro1)/constante_co
          seta.x28 = seta.x28 + (dt * aceleracao.carro1)/constante_co
          seta.x29 = seta.x29 + (dt * aceleracao.carro1)/constante_co
          seta.x30 = seta.x30 + (dt * aceleracao.carro1)/constante_co
          seta.x31 = seta.x31 + (dt * aceleracao.carro1)/constante_co
          seta.x32 = seta.x32 + (dt * aceleracao.carro1)/constante_co
          seta.x33 = seta.x33 + (dt * aceleracao.carro1)/constante_co
          seta.x34 = seta.x34 + (dt * aceleracao.carro1)/constante_co
          seta.x35 = seta.x35 + (dt * aceleracao.carro1)/constante_co
          seta.x36 = seta.x36 + (dt * aceleracao.carro1)/constante_co
          seta.x37 = seta.x37 + (dt * aceleracao.carro1)/constante_co
          seta.x38 = seta.x38 + (dt * aceleracao.carro1)/constante_co
          seta.x39 = seta.x39 + (dt * aceleracao.carro1)/constante_co
          seta.x40 = seta.x40 + (dt * aceleracao.carro1)/constante_co
          seta.x41 = seta.x41 + (dt * aceleracao.carro1)/constante_co
          seta.x42 = seta.x42 + (dt * aceleracao.carro1)/constante_co
          seta.x43 = seta.x43 + (dt * aceleracao.carro1)/constante_co
          seta.x44 = seta.x44 + (dt * aceleracao.carro1)/constante_co
          seta.x45 = seta.x45 + (dt * aceleracao.carro1)/constante_co
          seta.x46 = seta.x46 + (dt * aceleracao.carro1)/constante_co
          seta.x47 = seta.x47 + (dt * aceleracao.carro1)/constante_co
          seta.x48 = seta.x48 + (dt * aceleracao.carro1)/constante_co
          seta.x49 = seta.x49 + (dt * aceleracao.carro1)/constante_co
          seta.x50 = seta.x50 + (dt * aceleracao.carro1)/constante_co
          seta.x51 = seta.x51 + (dt * aceleracao.carro1)/constante_co
          seta.x52 = seta.x52 + (dt * aceleracao.carro1)/constante_co
          seta.x53 = seta.x53 + (dt * aceleracao.carro1)/constante_co
          seta.x54 = seta.x54 + (dt * aceleracao.carro1)/constante_co
          seta.x55 = seta.x55 + (dt * aceleracao.carro1)/constante_co
          seta.x56 = seta.x56 + (dt * aceleracao.carro1)/constante_co
          seta.x57 = seta.x57 + (dt * aceleracao.carro1)/constante_co
          seta.x58 = seta.x58 + (dt * aceleracao.carro1)/constante_co
          seta.x59 = seta.x59 + (dt * aceleracao.carro1)/constante_co
    
      
      if timer.limitador >= 0.2 then
        
        carros.colisao_esquerda = false
        aceleracao.carro1 = 0
        timer.limitador = 0
        play_som(som[14], 1, 1, false)
        
        end
      
       if timer.colisao > 0 then
        
        aceleracao.carro1 = aceleracao.carro1 / 1.1
        timer.colisao = 0
        carros.x = 650
        carros.y = 350-- posição padrão do jogador
        
        end
    
      end
   --direita 
    if carros.colisao_direita == true or colisao_direita == true  then
       
      if carros.colisao_direita == true then
      timer.limitador = timer.limitador + dt
      end

      if aceleracao.carro1 >= 800 then
        
        aceleracao.carro1 = 800
        
      end
    
      pista.x = pista.x - (dt * aceleracao.carro1) /constante_co
      maquina_1.x = maquina_1.x - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_2.x = maquina_2.x - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_3.x = maquina_3.x - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      maquina_4.x = maquina_4.x - (dt * aceleracao.carro1)/constante_co-- posição relativa maquina
      limitador1.x = limitador1.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador2.x = limitador2.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador3.x = limitador3.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador4.x = limitador4.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador5.x = limitador5.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador6.x = limitador6.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador7.x = limitador7.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador8.x = limitador8.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador9.x = limitador9.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador10.x = limitador10.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador11.x = limitador11.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador12.x = limitador12.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador13.x = limitador13.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador14.x = limitador14.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador15.x = limitador15.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador16.x = limitador16.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador17.x = limitador17.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador18.x = limitador18.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador19.x = limitador19.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador20.x = limitador20.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador21.x = limitador21.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador22.x = limitador22.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador23.x = limitador23.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador24.x = limitador24.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador25.x = limitador25.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador26.x = limitador26.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador27.x = limitador27.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador28.x = limitador28.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador29.x = limitador29.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador30.x = limitador30.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      limitador31.x = limitador31.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do limitador
      muro1.x = muro1.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro2.x = muro2.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro3.x = muro3.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      muro4.x = muro4.x - (dt * aceleracao.carro1)/constante_co-- posição relativa do muro
      armadilha.xp1 = armadilha.xp1 - (dt * aceleracao.carro1)/constante_co
      armadilha.xp1_ = armadilha.xp1_ - (dt * aceleracao.carro1)/constante_co--player
      armadilha.xm1_ = armadilha.xm1_ - (dt * aceleracao.carro1)/constante_co--maquina
      escudo.xp1 = escudo.xp1 - (dt * aceleracao.carro1)/constante_co
      escudo.xm1_ = escudo.xm1_ - (dt * aceleracao.carro1)/constante_co--maquina
      missil.xp1 = missil.xp1 - (dt * aceleracao.carro1)/constante_co
      missil.xp1_ = missil.xp1_ - (dt * aceleracao.carro1)/constante_co--player
      missil.xm1_ = missil.xm1_ - (dt * aceleracao.carro1)/constante_co--maquina
      mina.xp1 = mina.xp1 - (dt * aceleracao.carro1)/constante_co
      mina.xp1_ = mina.xp1_ - (dt * aceleracao.carro1)/constante_co--deixada pelo player
      mina.xm1_ = mina.xm1_ - (dt * aceleracao.carro1)/constante_co--deixada pela maquina
      identificadores.x1 = identificadores.x1 - (dt * aceleracao.carro1)/constante_co
      identificadores.x2 = identificadores.x2 - (dt * aceleracao.carro1)/constante_co
      identificadores.x3 = identificadores.x3 - (dt * aceleracao.carro1)/constante_co
      identificadores.x4 = identificadores.x4 - (dt * aceleracao.carro1)/constante_co
      identificadores.x5 = identificadores.x5 - (dt * aceleracao.carro1)/constante_co
          seta.x1 = seta.x1 - (dt * aceleracao.carro1)/constante_co
          seta.x2 = seta.x2 - (dt * aceleracao.carro1)/constante_co
          seta.x3 = seta.x3 - (dt * aceleracao.carro1)/constante_co
          seta.x4 = seta.x4 - (dt * aceleracao.carro1)/constante_co
          seta.x5 = seta.x5 - (dt * aceleracao.carro1)/constante_co
          seta.x6 = seta.x6 - (dt * aceleracao.carro1)/constante_co
          seta.x7 = seta.x7 - (dt * aceleracao.carro1)/constante_co
          seta.x8 = seta.x8 - (dt * aceleracao.carro1)/constante_co
          seta.x9 = seta.x9 - (dt * aceleracao.carro1)/constante_co
          seta.x10 = seta.x10 - (dt * aceleracao.carro1)/constante_co
          seta.x11 = seta.x11 - (dt * aceleracao.carro1)/constante_co
          seta.x12 = seta.x12 - (dt * aceleracao.carro1)/constante_co
          seta.x13 = seta.x13 - (dt * aceleracao.carro1)/constante_co
          seta.x14 = seta.x14 - (dt * aceleracao.carro1)/constante_co
          seta.x15 = seta.x15 - (dt * aceleracao.carro1)/constante_co
          seta.x16 = seta.x16 - (dt * aceleracao.carro1)/constante_co
          seta.x17 = seta.x17 - (dt * aceleracao.carro1)/constante_co
          seta.x18 = seta.x18 - (dt * aceleracao.carro1)/constante_co
          seta.x19 = seta.x19 - (dt * aceleracao.carro1)/constante_co
          seta.x20 = seta.x20 - (dt * aceleracao.carro1)/constante_co
          seta.x21 = seta.x21 - (dt * aceleracao.carro1)/constante_co
          seta.x22 = seta.x22 - (dt * aceleracao.carro1)/constante_co
          seta.x23 = seta.x23 - (dt * aceleracao.carro1)/constante_co
          seta.x24 = seta.x24 - (dt * aceleracao.carro1)/constante_co
          seta.x25 = seta.x25 - (dt * aceleracao.carro1)/constante_co
          seta.x26 = seta.x26 - (dt * aceleracao.carro1)/constante_co
          seta.x27 = seta.x27 - (dt * aceleracao.carro1)/constante_co
          seta.x28 = seta.x28 - (dt * aceleracao.carro1)/constante_co
          seta.x29 = seta.x29 - (dt * aceleracao.carro1)/constante_co
          seta.x30 = seta.x30 - (dt * aceleracao.carro1)/constante_co
          seta.x31 = seta.x31 - (dt * aceleracao.carro1)/constante_co
          seta.x32 = seta.x32 - (dt * aceleracao.carro1)/constante_co
          seta.x33 = seta.x33 - (dt * aceleracao.carro1)/constante_co
          seta.x34 = seta.x34 - (dt * aceleracao.carro1)/constante_co
          seta.x35 = seta.x35 - (dt * aceleracao.carro1)/constante_co
          seta.x36 = seta.x36 - (dt * aceleracao.carro1)/constante_co
          seta.x37 = seta.x37 - (dt * aceleracao.carro1)/constante_co
          seta.x38 = seta.x38 - (dt * aceleracao.carro1)/constante_co
          seta.x39 = seta.x39 - (dt * aceleracao.carro1)/constante_co
          seta.x40 = seta.x40 - (dt * aceleracao.carro1)/constante_co
          seta.x41 = seta.x41 - (dt * aceleracao.carro1)/constante_co
          seta.x42 = seta.x42 - (dt * aceleracao.carro1)/constante_co
          seta.x43 = seta.x43 - (dt * aceleracao.carro1)/constante_co
          seta.x44 = seta.x44 - (dt * aceleracao.carro1)/constante_co
          seta.x45 = seta.x45 - (dt * aceleracao.carro1)/constante_co
          seta.x46 = seta.x46 - (dt * aceleracao.carro1)/constante_co
          seta.x47 = seta.x47 - (dt * aceleracao.carro1)/constante_co
          seta.x48 = seta.x48 - (dt * aceleracao.carro1)/constante_co
          seta.x49 = seta.x49 - (dt * aceleracao.carro1)/constante_co
          seta.x50 = seta.x50 - (dt * aceleracao.carro1)/constante_co
          seta.x51 = seta.x51 - (dt * aceleracao.carro1)/constante_co
          seta.x52 = seta.x52 - (dt * aceleracao.carro1)/constante_co
          seta.x53 = seta.x53 - (dt * aceleracao.carro1)/constante_co
          seta.x54 = seta.x54 - (dt * aceleracao.carro1)/constante_co
          seta.x55 = seta.x55 - (dt * aceleracao.carro1)/constante_co
          seta.x56 = seta.x56 - (dt * aceleracao.carro1)/constante_co
          seta.x57 = seta.x57 - (dt * aceleracao.carro1)/constante_co
          seta.x58 = seta.x58 - (dt * aceleracao.carro1)/constante_co
          seta.x59 = seta.x59 - (dt * aceleracao.carro1)/constante_co
      
      if timer.limitador >= 0.2 then
        
        carros.colisao_direita = false
        aceleracao.carro1 = 0
        timer.limitador = 0
        play_som(som[14], 1, 1, false)
        
        end
      
      if timer.colisao > 0  then
        
        aceleracao.carro1 = aceleracao.carro1 / 1.1
        timer.colisao = 0
        carros.x = 650
        carros.y = 350-- posição padrão do jogador
        
      end
      
      end
	
end


  
  
  
  function I_A_Itens()
   
   --maquina 1
   -- carro acima
   --if carros.frame == 5 or carros.frame == 6 or carros.frame == 7 or carros.frame == 8 or carros.frame == 9 or carros.frame == 10 --or carros.frame == 11 then
   if (missil.xm1_ + 50 >=  muro1.x1) and (missil.xm1_ <= muro1.x2) and
      (missil.ym1_ + 50 >= muro1.y1 and missil.ym1_ + 50 < muro1.y1 + 50) and missil.gatilho_m == true then
       
      missil.gatilho_m = false
      missil.disparo_m = false
      missil.aceleracao_m = 300
      missil.xm1_ = 0
      missil.ym1_ = 0
      timer.item_1 = 0 
      
      
    end
    -- carro abaixo
   --if carros.frame == 1 or carros.frame == 2 or carros.frame == 3 or carros.frame == 13 or carros.frame == 14 then
   if (missil.xm1_ + 50 >=  muro2.x1) and (missil.xm1_ <= muro2.x2) and
      (missil.ym1_ <= muro2.y2 and missil.ym1_ + 50 > muro2.y2 - 50) and missil.gatilho_m == true then
       
      missil.gatilho_m = false
      missil.disparo_m = false
      missil.aceleracao_m = 300
      missil.xm1_ = 0
      missil.ym1_ = 0
      timer.item_1 = 0 
      missil.vetor_m = 4
      
    end
    ---carro a direita
   --if carros.frame == 9 or carros.frame == 10 or carros.frame == 11 or carros.frame == 12 or carros.frame == 13 or carros.frame == 14 then
   if (muro3.y2 >= missil.ym1_) and (muro3.y1 <= missil.ym1_ + 50) and (missil.xm1_ <= muro3.x2 and missil.xm1_ >= (muro3.x2-  50)) and missil.gatilho_m == true then
       
      missil.gatilho_m = false
      missil.disparo_m = false
      missil.aceleracao_m = 300
      missil.xm1_ = 0
      missil.ym1_ = 0
      timer.item_1 = 0 
    
    end

   ---carro a esquerda
   --if carros.frame == 2 or carros.frame == 3 or carros.frame == 4 or carros.frame == 5 or carros.frame == 6 or carros.frame == 7 then
   if (muro4.y2 >= missil.ym1_) and (muro4.y1 <= missil.ym1_ + 50) and (missil.xm1_ + 50 >= muro4.x1 and missil.xm1_ + 50 <= (muro4.x1 + 50)) and missil.gatilho_m == true then
       
      missil.gatilho_m = false
      missil.disparo_m = false
      missil.aceleracao_m = 300
      missil.xm1_ = 0
      missil.ym1_ = 0
      timer.item_1 = 0

    end

 
  timer.item_1 = timer.item_1 + dt
  if  (timer.item_1 >= 10 and missil.gatilho_m == false) or timer.item_1 >= 10 then
      timer.item_1 = 0 
      missil.gatilho_m =  true
      missil.disparo_m = false
      missil.aceleracao_m = 300
      missil.xm1_ = maquina_1.x  -- missil recebendo posição
      missil.ym1_ = maquina_1.y
  
  end

   -- coordenadas do missil
   if missil.gatilho_m == true then
  
   if (carros.x + carros.tamx + 500 < maquina_1.x) then -- player a esquerda da maquina
         
      condicao = 1  
      missil.disparo_m = true
      missil.vetor_m = 5
     elseif (maquina_1.x + maquina_1.tamx + 500 < carros.x) then-- player a direita da maquina
           
            condicao = 2
            missil.disparo_m = true
            missil.vetor_m = 3

     elseif (carros.y > maquina_1.y + maquina_1.tamy + 500) then-- player abaixo da maquina
            
            condicao = 3
            missil.disparo_m = true
            missil.vetor_m = 4
     
     elseif (carros.y + carros.tamy + 500 < maquina_1.y) then -- player acima da maquina
           
            condicao = 4
            missil.disparo_m = true
            missil.vetor_m = 2
           
     end
   
 end

 if condicao == 1 then
   
   if missil.disparo_m == true then
    missil.aceleracao_m = missil.aceleracao_m + (dt * missil.aceleracao_m)
    
      missil.xm1_ = missil.xm1_ - (dt * missil.aceleracao_m)
      end
      
    elseif  condicao == 2 then
          
      if missil.disparo_m == true then
            missil.aceleracao_m = missil.aceleracao_m + (dt * missil.aceleracao_m)
            
            missil.xm1_ = missil.xm1_ + (dt * missil.aceleracao_m)
            
           end 
      elseif condicao == 3 then
             
          if missil.disparo_m == true then 
             missil.aceleracao_m = missil.aceleracao_m + (dt * missil.aceleracao_m)
           
            missil.ym1_ = missil.ym1_ + (dt * missil.aceleracao_m)
            
          end
      elseif condicao == 4 then
            
          if missil.disparo_m == true then
             missil.aceleracao_m = missil.aceleracao_m + (dt * missil.aceleracao_m)
            
            missil.ym1_ = missil.ym1_ - (dt * missil.aceleracao_m)
          end
   end

  --maquina 2
      timer.item_2 = timer.item_2 + dt
      
      
      if mina.ativo_maquina == true and timer.item_2 >= 5 then
        timer.item_2 = 0
        mina.ativo_maquina = false
    
        end
    
    if mina.ativo_maquina == false and timer.item_2 >= 5 then
        timer.item_2 = 0
        mina.ativo_maquina = true
        cord_inst = true
        end
    
   
       if mina.ativo_maquina == true and cord_inst == true then
       aux_mx = math.random(10,15)
       aux_my = math.random(10, 40)
       
       cord_inst = false
       mina.xm1_ = maquina_2.x --mudar depois
       mina.ym1_ = maquina_2.y + (aux_mx + aux_my)
       
        end
   
  --maquina 3
      timer.item_3 = timer.item_3 + dt
      
      if (armadilha.ativo_maquina == true and timer.item_3 >= 5) then --tempo de rand para setar false para o objeto
        timer.item_3 = 0
        armadilha.ativo_maquina = false
    
        end
    
    if armadilha.ativo_maquina == false and timer.item_3 >= 5 then --tempo de rand para setar true para o objeto
        timer.item_3 = 0
        armadilha.ativo_maquina = true
        cord_inst_arm = true-- variavel que trava coordenada do objeto
        
      end
   
       if armadilha.ativo_maquina == true and cord_inst_arm == true then
       
       aux_cx = math.random(1,10)
       aux_cy = math.random(20, 40)
       cord_inst_arm = false -- variavel que trava coordenada do objeto
       armadilha.xm1_ = (maquina_3.x + (aux_cx * aux_cy))--mudar depois
       armadilha.ym1_ = (maquina_3.y + (aux_cy * aux_cx))
       
          end
     
  --maquina 4
    timer.item_4 = timer.item_4 + dt
      
    if escudo.ativo_maquina == true and timer.item_4 >= 15 then
        timer.item_4 = 0
        escudo.ativo_maquina = false
    
      end
    
    if (escudo.ativo_maquina == false and timer.item_4 >= 10) and maquina_4.armadilha == false then
        timer.item_4 = 0
        escudo.ativo_maquina = true
        
      end
   
       if escudo.ativo_maquina == true then
      
          escudo.xm1_ = maquina_4.x--mudar depois
          escudo.ym1_ = maquina_4.y
       
       end

 end
 
  function Aciona_itens()
   
    if fase  == 3 then -- correção de desenho
       carros.y = 550
      
      end
    if (fase == 6) then
            
            carros.y = 550
            carros.x = 950
        end    
    if (fase == 7) then
            
            carros.y = 690
            carros.x = 550

    end
 
   --missil
      if love.keyboard.isDown("q") and missil.ativo == true then -- gatilho

         missil.xp1_ = carros.x + pos_m_x
         missil.yp1_ = carros.y + pos_m_y
         missil.dec = true-- decremento 
      if  missil.ativo == true and missil.gatilho == false and missil.ativo_player == true and math.floor(timer.largada) > 11  then
          missil.ativo_player = false
          play_som(som[1], 1, 1, false)
          missil.ativo = false
          missil.gatilho = true
        
        end

     end   
 
       if missil.gatilho == true and aux_g == true  then -- direção do disparo
       
          frame = carros.frame
          aux_g = false
        end  
        
       if missil.gatilho == true and missil.aceleracao < 10000 then-- aceleração do missil
        
        missil.aceleracao = missil.aceleracao + ((dt * 2) * missil.aceleracao)
       
        end 
        
        if missil.aceleracao >= 10000 then-- reset do missil
        
          missil.aceleracao = 10000
          missil.gatilho = false
         
          end
       
      --vetores basicos de direção  
    if missil.gatilho == true then
       missil.visivel = true -- visibilidade 
        
      if (frame == 1)then -- acima
        missil.yp1_ = missil.yp1_ - 25
        missil.yp1_ = missil.yp1_ - (dt * missil.aceleracao)
        end
      
      if (frame == 7) then -- abaixo
         missil.yp1_ = missil.yp1_ + 25
         missil.yp1_ = missil.yp1_ + (dt * missil.aceleracao)
         end
      
      if (frame == 4) then -- direita
         missil.xp1_ = missil.xp1_ + 25
         missil.xp1_ = missil.xp1_ + (dt * missil.aceleracao)
        end 
      
      if (frame == 10) then -- esquerda
        missil.xp1_ = missil.xp1_ - 25
        missil.xp1_ = missil.xp1_ - (dt * missil.aceleracao)
        end
      
      if (frame == 2 or frame == 3)then -- acima e direita
         missil.yp1_ = missil.yp1_ - 25
         missil.xp1_ = missil.xp1_ + 25 
          
         missil.yp1_ = missil.yp1_ - (dt * missil.aceleracao)
         missil.xp1_ = missil.xp1_ + (dt * missil.aceleracao)
        end
      
      if (frame == 5 or frame == 6) then -- abaixo e direita
         missil.yp1_ = missil.yp1_ + 25
         missil.xp1_ = missil.xp1_ + 25 
         missil.yp1_ = missil.yp1_ + (dt * missil.aceleracao)
         missil.xp1_ = missil.xp1_ + (dt * missil.aceleracao)
        
        end
      
      if (frame == 8 or frame == 9) then -- abaixo e esqueda
          missil.yp1_ = missil.yp1_ + 25
          missil.xp1_ = missil.xp1_ - 25 
        
          missil.yp1_ = missil.yp1_ + (dt * missil.aceleracao)
          missil.xp1_ = missil.xp1_ - (dt * missil.aceleracao)
         
        end
        
       if (frame == 11 or frame == 12)then -- acima e esquerda
          
          missil.yp1_ = missil.yp1_ - 25
          missil.xp1_ = missil.xp1_ - 25 
         
          missil.yp1_ = missil.yp1_ - (dt * missil.aceleracao)
          missil.xp1_ = missil.xp1_ - (dt * missil.aceleracao)
         
        end
      
      end 
      
    --mina
    --tecla de disparo
    if mina.ativo_player == true and  love.keyboard.isDown("w") then
       play_som(som[8], 1, 1, false)
       mina.xp1_ = carros.x
       mina.yp1_ = carros.y
       mina.gatilho = true
       mina.ativo = true
       mina.ativo_player = false 
      end
        
    if mina.gatilho == true then
      if mina.ativo_player == true then
      mina.xp1_ = carros.x
      mina.yp1_ = carros.y

      end
      
    end
    if mina.ativo == true then
       timer.mina_ = timer.mina_ + dt 
      end
    if timer.mina_ >= 20 then
       mina.ativo = false
      end
    
 --escudo 
  if escudo.ativo_player == true and timer.item_3 ~= 0 and love.keyboard.isDown("r") then
       escudo.xp1_ = carros.x
       escudo.yp1_ = carros.y
       escudo.gatilho = true
       play_som(som[9], 1, 1, false)
       escudo.ativo_player = false 
      end
        
    if escudo.ativo_player == false and escudo.ativo == true then
       timer.escudo = timer.escudo + dt 
      if timer.escudo >= 15 then
        play_som(som[9], 1, 1, false)
        escudo.ativo = false
        escudo.gatilho = false  
        timer.escudo = 0
        end
      
      end
        
    if escudo.gatilho == true then
      if escudo.ativo_player == true then
      escudo.xp1_ = carros.x
      escudo.yp1_ = carros.y
      
      end
      
    end
  
  --armadilha
  --tecla de disparo
if armadilha.ativo_player == true and  love.keyboard.isDown("e") then
       armadilha.xp1_ = carros.x
       armadilha.yp1_ = carros.y
       armadilha.gatilho = true
       play_som(som[8], 1, 1, false)
       armadilha.ativo_player = false 
      end
      
    if armadilha.gatilho == true then
      if armadilha.ativo_player == true then
      armadilha.xp1_ = carros.x
      armadilha.yp1_ = carros.y
      
      end
      
    end
    
      if armadilha.gatilho == true then
       timer.armadilha_ = timer.armadilha_ + dt 
      end
    if timer.armadilha_ >= 20 then
       armadilha.ativo = false
      end
    
  
  end
  
 function Explosao()
   
   if missil.esplosao_m == true then
   
     timer.explosao = timer.explosao + dt * 20
    
     if math.floor(timer.explosao) > 10 then
       
        missil.esplosao_m = false
        timer.explosao = 0
       
       end
     
    end
   
     if mina.explosao == true then
       
        timer.explosao = timer.explosao + dt * 20
     
        if math.floor(timer.explosao) > 10 then
       
          mina.explosao = false
          timer.explosao = 0
       
          end
     
    end
   --maquina1
      if maquina_1.explosao == true then
       
         timer.explosao = timer.explosao + dt * 20
     
        if math.floor(timer.explosao) > 10 then
       
          maquina_1.explosao = false
          timer.explosao = 0
       
          end
     
     
      end
   
     if maquina_1.explosao == true then

     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
        maquina_1.explosao = false
        timer.explosao = 0
       
       end
     
      end
   --
   if maquina_2.explosao == true then
 
     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
       maquina_2.explosao = false
       timer.explosao = 0
       
       end
     
    end
   
     if maquina_2.explosao == true then
     
     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
        maquina_2.explosao = false
        timer.explosao = 0
       
       end
     
    end
   --
   if maquina_3.explosao == true then
    
     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
       maquina_3.explosao = false
       timer.explosao = 0
       
       end
     
    end
   
     if maquina_3.explosao == true then
   
     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
        maquina_3.explosao = false
        timer.explosao = 0
       
       end
     
    end
  
   if maquina_4.explosao == true then

     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
       maquina_4.explosao = false
       timer.explosao = 0
       
       end
     
    end
   
     if maquina_4.explosao == true then
     
     timer.explosao = timer.explosao + dt * 20
     
     if math.floor(timer.explosao) > 10 then
       
        maquina_4.explosao = false
        timer.explosao = 0
       
       end
     
    end
   
   end
 
 function I_A_rota()
   
   
   if fase == 1 then-- condição da pista
       --esquerda maquina 1
    if (maquina_1.x - pista.x == 1701 ) or (maquina_1.y - pista.y >= 3225 and maquina_1.x - pista.x > 7661)then
       direita_m1 = false
       esquerda_m1 = true
       acima_m1 = false
       abaixo_m1 = false
    
      end
  
    --esquerda maquina 2
    if (maquina_2.x - pista.x == 2001 ) or (maquina_2.y - pista.y >= 3125 and maquina_2.x - pista.x > 7661)then
       direita_m2 = false
       esquerda_m2 = true
       acima_m2 = false
       abaixo_m2 = false
    
      end
  
       --esquerda maquina 3
    if (maquina_3.x - pista.x == 2201 ) or (maquina_3.y - pista.y >= 3125 and maquina_3.x - pista.x > 7661)then
       direita_m3 = false
       esquerda_m3 = true
       acima_m3 = false
       abaixo_m3 = false
    
      end
  
  
  --esquerda maquina 4
    if (maquina_4.x - pista.x == 2401) or (maquina_4.y - pista.y >= 3325 and maquina_4.x - pista.x > 7661)then
       direita_m4 = false
       esquerda_m4 = true
       acima_m4 = false
       abaixo_m4 = false
    
      end
  
  
  --acima maquina 1
    if (maquina_1.x - pista.x < 550 and maquina_1.y - pista.y > 555 ) then 
       direita_m1 = false
       esquerda_m1 = false
       acima_m1 = true
       abaixo_m1 = false
      
      end
  
  --acima maquina 2
    if (maquina_2.x - pista.x < 640 and maquina_2.y - pista.y > 540 ) then 
       direita_m2 = false
       esquerda_m2 = false
       acima_m2 = true
       abaixo_m2 = false
      
      end
    
  --acima maquina 3
    if (maquina_3.x - pista.x < 400 and maquina_3.y - pista.y > 530 ) then 
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = true
      abaixo_m3 = false
      
      end
    
    --acima maquina 4
    if (maquina_4.x - pista.x < 400 and maquina_4.y - pista.y > 450 ) then 
       direita_m4 = false
       esquerda_m4 = false
       acima_m4 = true
       abaixo_m4 = false
      
      end
    
  
     --direita maquina 1
    if (maquina_1.y - pista.y <= 300) then
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false
      
    end
    
     --direita maquina 2
    if (maquina_2.y - pista.y <= 550) then
      direita_m2 = true
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = false
      
      end
  
  --direita maquina 3
    if (maquina_3.y - pista.y <= 300) then
       direita_m3 = true
       esquerda_m3 = false
       acima_m3 = false
       abaixo_m3 = false
      
      end
    
    --direita maquina 4
    if (maquina_4.y - pista.y <= 550) then
       direita_m4 = true
       esquerda_m4 = false
       acima_m4 = false
       abaixo_m4 = false
      
       end
    --abaixo maquina 1
    if (maquina_1.x - pista.x > 7661 and maquina_1.y - pista.y < 3125) then
       direita_m1 = false
       esquerda_m1 = false
       acima_m1 = false
       abaixo_m1 = true
      
      end
    
     --abaixo maquina 2
    if (maquina_2.x - pista.x > 7661 and maquina_2.y - pista.y < 3125) then
       direita_m2 = false
       esquerda_m2 = false
       acima_m2 = false
       abaixo_m2 = true
      
      end
    
    --abaixo maquina 3
    if (maquina_3.x - pista.x > 7661 and maquina_3.y - pista.y < 3125) then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = true
      
      end
    
    --abaixo maquina 4
    if (maquina_4.x - pista.x > 7761 and maquina_4.y - pista.y < 3125) then
       direita_m4 = false
       esquerda_m4 = false
       acima_m4 = false
       abaixo_m4 = true
      
      end
    
      end
   
   if fase == 3 then-- condição da pista
       --esquerda maquina 1
    if (maquina_1.x - pista.x == 1801 and maquina_1.y - pista.y == 3600) or (maquina_1.y - pista.y >= 2700 ) or
       (maquina_1.x - pista.x < 5190 and maquina_1.x - pista.x > 1801 and maquina_1.y - pista.y == 3600 ) then
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
  end
   --esquerda maquina 2
    if (maquina_2.x - pista.x == 2001 and maquina_2.y - pista.y == 3400) or (maquina_2.y - pista.y >= 2600 ) or
       (maquina_2.x - pista.x < 5290 and maquina_2.x - pista.x > 2001 and maquina_2.y - pista.y == 3400 ) then
      direita_m2 = false
      esquerda_m2 = true
      acima_m2 = false
      abaixo_m2 = false
    
  end 
     --esquerda maquina 3
    if (maquina_3.x - pista.x == 2201 and maquina_3.y - pista.y == 3600) or (maquina_3.y - pista.y >= 2700 ) or 
       (maquina_3.x - pista.x < 5190 and maquina_3.x - pista.x > 2201 and maquina_3.y - pista.y == 3600 ) then
      direita_m3 = false
      esquerda_m3 = true
      acima_m3 = false
      abaixo_m3 = false
    
  end
  
  --esquerda maquina 4
    if (maquina_4.x - pista.x == 2401 and maquina_4.y - pista.y == 3400) or (maquina_4.y - pista.y >= 2600 ) or 
       (maquina_4.x - pista.x < 5290 and maquina_4.x - pista.x > 2001 and maquina_4.y - pista.y == 3400 ) then
      direita_m4 = false
      esquerda_m4 = true
      acima_m4 = false
      abaixo_m4 = false
    
  end
  
  
  -- acima
  if (maquina_1.x - pista.x <= 211 ) or (maquina_1.x - pista.x > 2900 and  maquina_1.x - pista.x < 7900 and maquina_1.y - pista.y <= 1050 and maquina_1.y - pista.y > 150 ) then
     direita_m1 = false
     esquerda_m1 = false
     acima_m1 = true
     abaixo_m1 = false
    
  end
 --maquina 2
  if (maquina_2.x - pista.x <= 311 ) or 
    (maquina_2.x - pista.x > 2800 and  maquina_2.x - pista.x < 7800 and maquina_2.y - pista.y <= 1150 and maquina_2.y - pista.y > 250 ) then
     direita_m2 = false
     esquerda_m2 = false
     acima_m2 = true
     abaixo_m2 = false
    
    end

  -- acima maquina 3
  if (maquina_3.x - pista.x <= 211 ) or 
     (maquina_3.x - pista.x > 2900 and  maquina_3.x - pista.x < 7900 and maquina_3.y - pista.y <= 1050 and maquina_3.y - pista.y > 150 ) then
     direita_m3 = false
     esquerda_m3 = false
     acima_m3 = true
     abaixo_m3 = false
    
    end
  --maquina 4
  if (maquina_4.x - pista.x <= 311) or 
     (maquina_4.x - pista.x > 2800 and  maquina_4.x - pista.x < 7800 and maquina_4.y - pista.y <= 1150 and maquina_4.y - pista.y > 250 ) then
     direita_m4 = false
     esquerda_m4 = false
     acima_m4 = true
     abaixo_m4 = false
    
    end
  
   -- direita
  if (maquina_1.y - pista.y <= 1050 and  maquina_1.x - pista.x < 2900) or 
     (maquina_1.y - pista.y <= 150 and  maquina_1.x - pista.x > 2900 and maquina_1.x - pista.x < 7900) then
     direita_m1 = true
     esquerda_m1 = false
     acima_m1 = false
     abaixo_m1 = false
    
    end
  --maquina 2
  if (maquina_2.y - pista.y <= 1150 and  maquina_2.x - pista.x < 2800) or
     (maquina_2.y - pista.y <= 250 and  maquina_2.x - pista.x > 2800 and maquina_2.x - pista.x < 7800) then
     direita_m2 = true
     esquerda_m2 = false
     acima_m2 = false
     abaixo_m2 = false
    
    end
  -- direita maquina 3
  if (maquina_3.y - pista.y <= 1050 and  maquina_3.x - pista.x < 2900) or
     (maquina_3.y - pista.y <= 150 and  maquina_3.x - pista.x > 2900 and maquina_3.x - pista.x < 7900) then
     direita_m3 = true
     esquerda_m3 = false
     acima_m3 = false
     abaixo_m3 = false
    
    end
  --maquina 4
  if (maquina_4.y - pista.y <= 1150 and  maquina_4.x - pista.x < 2800) or 
     (maquina_4.y - pista.y <= 250 and  maquina_4.x - pista.x > 2800 and maquina_4.x - pista.x < 7800) then
     direita_m4 = true
     esquerda_m4 = false
     acima_m4 = false
     abaixo_m4 = false
    
  end
  
  -- abaixo
  if (maquina_1.y - pista.y <= 150 and  maquina_1.x - pista.x > 7900 and maquina_1.y - pista.y < 2700)  or 
     (maquina_1.x - pista.x > 5100 and maquina_1.x - pista.x < 5190 and  maquina_1.y - pista.y > 2700 and  maquina_1.y - pista.y < 3600 )then 
     direita_m1 = false
     esquerda_m1 = false
     acima_m1 = false
     abaixo_m1 = true
    
    end
  --maquina 2
  if (maquina_2.y - pista.y <= 250 and  maquina_2.x - pista.x > 7800 and maquina_2.y - pista.y < 2600)  or
     (maquina_2.x - pista.x > 5200 and maquina_2.x - pista.x < 5290 and  maquina_2.y - pista.y > 2600 and  maquina_2.y - pista.y < 3400 )then 
     direita_m2 = false
     esquerda_m2 = false
     acima_m2 = false
     abaixo_m2 = true
    
    end
  -- abaixo maquina 3
  if (maquina_3.y - pista.y <= 150 and  maquina_3.x - pista.x > 7900 and maquina_3.y - pista.y < 2700)  or 
     (maquina_3.x - pista.x > 5100 and maquina_3.x - pista.x < 5190 and  maquina_3.y - pista.y > 2700 and  maquina_3.y - pista.y < 3600 )then 
     direita_m3 = false
     esquerda_m3 = false
     acima_m3 = false
     abaixo_m3 = true
    
    end
  --maquina 4
  if (maquina_4.y - pista.y <= 250 and  maquina_4.x - pista.x > 7800 and maquina_4.y - pista.y < 2600)  or
     (maquina_4.x - pista.x > 5200 and maquina_4.x - pista.x < 5290 and  maquina_4.y - pista.y > 2600 and  maquina_4.y - pista.y < 3400 )then 
     direita_m4 = false
     esquerda_m4 = false
     acima_m4 = false
     abaixo_m4 = true
    
    end
  
   end
   if fase == 4 then-- condição da pista
       --esquerda maquina 1
    if (maquina_1.x - pista.x == 1801 and maquina_1.y - pista.y == 3500) or (maquina_1.y - pista.y >= 3500) then
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
      end
   
    if (maquina_2.x - pista.x == 2000 and maquina_2.y - pista.y == 3300) or (maquina_2.y - pista.y >= 3300) then
      direita_m2 = false
      esquerda_m2 = true
      acima_m2 = false
      abaixo_m2 = false
    
      end
   --maquina 3
   if (maquina_3.x - pista.x == 1801 and maquina_3.y - pista.y == 3500) or (maquina_3.y - pista.y >= 3500) then
      direita_m3 = false
      esquerda_m3 = true
      acima_m3 = false
      abaixo_m3 = false
    
      end
   --maquina 4
   if (maquina_4.x - pista.x == 2000 and maquina_4.y - pista.y == 3300) or (maquina_4.y - pista.y >= 3300) then
      direita_m4 = false
      esquerda_m4 = true
      acima_m4 = false
      abaixo_m4 = false
    
      end 
   --acima
  if (maquina_1.x - pista.x < 200) or ( maquina_1.x - pista.x >= 2850 and maquina_1.y - pista.y < 950)  then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = true
      abaixo_m1 = false
    
    end
  --maquina 2
  if (maquina_2.x - pista.x < 300) or ( maquina_2.x - pista.x >= 2750 and maquina_2.y - pista.y < 1050)  then
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = true
      abaixo_m2 = false
    
    end
  --maquina 3
  if (maquina_3.x - pista.x < 200) or ( maquina_3.x - pista.x >= 2850 and maquina_3.y - pista.y < 950)  then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = true
      abaixo_m3 = false
    
    end
  --maquina 2
  if (maquina_4.x - pista.x < 300) or ( maquina_4.x - pista.x >= 2750 and maquina_4.y - pista.y < 1050)  then
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = true
      abaixo_m4 = false
    
    end
  
  --direita
  if (maquina_1.y - pista.y < 950 and maquina_1.x - pista.x < 2850) or 
     (maquina_1.y - pista.y < 130 and maquina_1.x - pista.x < 4000) or 
     (maquina_1.y - pista.y > 2550 and maquina_1.y - pista.y < 3500 and maquina_1.x - pista.x > 4000 and maquina_1.x - pista.x < 8100)  then
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false
    
      end
   --maquina 2
   if (maquina_2.y - pista.y < 1050 and maquina_2.x - pista.x < 2750) or 
      (maquina_2.y - pista.y < 230 and maquina_2.x - pista.x < 3900) or 
      (maquina_2.y - pista.y > 2450 and maquina_2.y - pista.y < 3400 and maquina_2.x - pista.x > 3900 and maquina_2.x - pista.x < 8000)  then
      direita_m2 = true
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = false
    
      end
   --maquina 3
   if (maquina_3.y - pista.y < 950 and maquina_3.x - pista.x < 2850) or
      (maquina_3.y - pista.y < 130 and maquina_3.x - pista.x < 4000) or
      (maquina_3.y - pista.y > 2550 and maquina_3.y - pista.y < 3500 and maquina_3.x - pista.x > 4000 and maquina_3.x - pista.x < 8100)  then
      direita_m3 = true
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = false
    
    end
  --maquina 4
   if (maquina_4.y - pista.y < 1050 and maquina_4.x - pista.x < 2750) or 
      (maquina_4.y - pista.y < 230 and maquina_4.x - pista.x < 3900) or 
      (maquina_4.y - pista.y > 2450 and maquina_4.y - pista.y < 3400 and maquina_4.x - pista.x > 3900 and maquina_4.x - pista.x < 8000)  then
      direita_m4 = true
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = false
    
  end 
   
   --abaixo
  if (maquina_1.x - pista.x > 4000 and maquina_1.y - pista.y < 2550) or (maquina_1.x - pista.x > 8100 and maquina_1.y - pista.y < 3500) then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = true
    
    end
  --maquina 2
  if (maquina_2.x - pista.x > 3900 and maquina_2.y - pista.y < 2450) or (maquina_2.x - pista.x > 8000 and maquina_2.y - pista.y < 3400) then
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = true
    
    end
  --maquina 3
  if (maquina_3.x - pista.x > 4000 and maquina_3.y - pista.y < 2550) or (maquina_3.x - pista.x > 8100 and maquina_3.y - pista.y < 3500) then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = true
    
    end
  --maquina 4
  if (maquina_4.x - pista.x > 3900 and maquina_4.y - pista.y < 2450) or (maquina_4.x - pista.x > 8000 and maquina_4.y - pista.y < 3400) then
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = true
    
    end
  
  end 
   if fase == 2 then-- condição da pista
      
       --esquerda maquina 1
    if (maquina_1.x - pista.x == 1701 and maquina_1.y - pista.y == 3425) or (maquina_1.x - pista.x >= 1701 and maquina_1.y - pista.y >= 3285) then
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
      end 
  
   --esquerda maquina 2
    if (maquina_2.x - pista.x == 2001 and maquina_2.y - pista.y == 3325) or (maquina_2.x - pista.x >= 1801 and maquina_2.y - pista.y >= 3285) then
      direita_m2 = false
      esquerda_m2 = true
      acima_m2 = false
      abaixo_m2 = false
    
      end
  
    --esquerda maquina 3
    if (maquina_3.x - pista.x == 2201 and maquina_3.y - pista.y == 3425) or (maquina_3.x - pista.x >= 1801 and maquina_3.y - pista.y >= 3385) then
      direita_m3 = false
      esquerda_m3 = true
      acima_m3 = false
      abaixo_m3 = false
    
      end
  
  --esquerda maquina 4
    if (maquina_4.x - pista.x == 2401 and maquina_4.y - pista.y == 3325) or (maquina_4.x - pista.x >= 1801 and maquina_4.y - pista.y >= 3285) then
      direita_m4 = false
      esquerda_m4 = true
      acima_m4 = false
      abaixo_m4 = false
    
      end
  
  --acima maquina 1
    if (maquina_1.x - pista.x < 400 and maquina_1.y - pista.y > 450 ) then 
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = true
      abaixo_m1 = false
      
      end
    
    --acima maquina 2
    if (maquina_2.x - pista.x < 706 and maquina_2.y - pista.y > 540 ) then 
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = true
      abaixo_m2 = false
      
      end
    
    --acima maquina 3
    if (maquina_3.x - pista.x < 606 and maquina_3.y - pista.y > 540 ) then 
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = true
      abaixo_m3 = false
      
      end
    
    --acima maquina 4
    if (maquina_4.x - pista.x < 300 and maquina_4.y - pista.y > 350 ) then 
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = true
      abaixo_m4 = false
      
      end
    
     --direita maquina 1
    if (maquina_1.y - pista.y <= 340 and maquina_1.x - pista.x < 4231 ) or 
       (maquina_1.x - pista.x < 7761 and maquina_1.x - pista.x > 4231  and maquina_1.y - pista.y >= 1580 and maquina_1.y - pista.y < 3285) then 
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false
      
      end
    
    --direita maquina 2
    if (maquina_2.y - pista.y <= 440 and maquina_2.x - pista.x < 4231 ) or 
       (maquina_2.x - pista.x < 7761 and maquina_2.x - pista.x > 4231  and maquina_2.y - pista.y >= 1580 and maquina_2.y - pista.y < 3285) then 
      direita_m2 = true
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = false
      
      end
    
    --direita maquina 3
    if (maquina_3.y - pista.y <= 540 and maquina_3.x - pista.x < 4331 ) or 
       (maquina_3.x - pista.x < 7761 and maquina_3.x - pista.x > 4231  and maquina_3.y - pista.y >= 1580 and maquina_3.y - pista.y < 3285) then 
      direita_m3 = true
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = false
      
      end
    --direita maquina 4
    if (maquina_4.y - pista.y <= 400 and maquina_4.x - pista.x < 4231) or
       (maquina_4.x - pista.x < 7761 and maquina_4.x - pista.x > 4231  and maquina_4.y - pista.y >= 1500 and maquina_4.y - pista.y < 3285) then 
      direita_m4 = true
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = false
      
      end
 
     --abaixo maquina 1
    if (maquina_1.x - pista.x > 4231 and maquina_1.y - pista.y < 1580) or 
       (maquina_1.x - pista.x > 7761 and maquina_1.y - pista.y <= 3285) then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = true
      
        end
    
    --abaixo maquina 2
    if (maquina_2.x - pista.x > 4331 and maquina_2.y - pista.y < 1580) or (maquina_2.x - pista.x > 7761 and maquina_2.y - pista.y <= 3285) then
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = true
      
    end
    
    --abaixo maquina 3
    if (maquina_3.x - pista.x > 4331 and maquina_3.y - pista.y < 1580) or (maquina_3.x - pista.x > 7861 and maquina_3.y - pista.y <= 3285) then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = true
      
      end
    
    --abaixo maquina 4
    if (maquina_4.x - pista.x > 4490 and maquina_4.y - pista.y < 1580) or (maquina_4.x - pista.x > 7861 and maquina_4.y - pista.y <= 3305) then
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = true
      
      end
 
 
    end
   if fase == 5 then-- condição da pista

       --esquerda maquina 1
    if (maquina_1.x - pista.x == 1801 and maquina_1.y - pista.y == 3425) or 
      (maquina_1.y - pista.y > 3120)or (maquina_1.y - pista.y > 3130  and maquina_1.x - pista.x <= 7781) then-- corrigir colapso sireita esquerda
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
      end
  
     --esquerda maquina 2
    if (maquina_2.x - pista.x == 2001 and maquina_2.y - pista.y == 3325) or 
      (maquina_2.y - pista.y > 3120)or (maquina_2.y - pista.y > 3130  and maquina_2.x - pista.x <= 7781) then-- corrigir colapso sireita esquerda
      direita_m2 = false
      esquerda_m2 = true
      acima_m2 = false
      abaixo_m2 = false
    
      end
  
    --esquerda maquina 3
    if (maquina_3.x - pista.x == 1801 and maquina_3.y - pista.y == 3425) or 
      (maquina_3.y - pista.y > 3120)or (maquina_3.y - pista.y > 3130  and maquina_3.x - pista.x <= 7781) then-- corrigir colapso sireita esquerda
      direita_m3 = false
      esquerda_m3 = true
      acima_m3 = false
      abaixo_m3 = false
    
      end
  
  --esquerda maquina 4
    if (maquina_4.x - pista.x == 2001 and maquina_4.y - pista.y == 3325) or 
      (maquina_4.y - pista.y > 3120)or (maquina_4.y - pista.y > 3130  and maquina_4.x - pista.x <= 7781) then-- corrigir colapso sireita esquerda
      direita_m4 = false
      esquerda_m4 = true
      acima_m4 = false
      abaixo_m4 = false
    
      end
  
  --acima maquina 1
    if (maquina_1.x - pista.x < 471 and maquina_1.y - pista.y > 540 ) or 
       (maquina_1.x - pista.x > 5181 and maquina_1.x - pista.x < 7781 and maquina_1.y - pista.y < 3130) then 
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = true
      abaixo_m1 = false
      
      end
    
    --acima maquina 2
    if (maquina_2.x - pista.x < 371 and maquina_2.y - pista.y > 500 ) or 
       (maquina_2.x - pista.x > 5181 and maquina_2.x - pista.x < 7781 and maquina_2.y - pista.y < 3130) then 
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = true
      abaixo_m2 = false
      
      end
    
    --acima maquina 3
    if (maquina_3.x - pista.x < 471 and maquina_3.y - pista.y > 540 ) or 
       (maquina_3.x - pista.x > 5181 and maquina_3.x - pista.x < 7781 and maquina_3.y - pista.y < 3130) then 
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = true
      abaixo_m3 = false
      
      end
    
    --acima maquina 4
    if (maquina_4.x - pista.x < 371 and maquina_4.y - pista.y > 500 ) or 
      (maquina_4.x - pista.x > 5181 and maquina_4.x - pista.x < 7781 and maquina_4.y - pista.y < 3130) then 
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = true
      abaixo_m4 = false
      
      end
    
  --direita maquina 1
   if (maquina_1.y - pista.y <= 540 and maquina_1.x - pista.x < 3051) or 
      (maquina_1.y - pista.y > 2710 and maquina_1.y - pista.y < 3130 and maquina_1.x - pista.x > 3051 and maquina_1.x - pista.x < 5181) or 
      (maquina_1.y - pista.y < 590 and maquina_1.x - pista.x > 5181 )  then
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false

    end
  
  --direita maquina 2
   if (maquina_2.y - pista.y <= 440 and maquina_2.x - pista.x < 3051) or
      (maquina_2.y - pista.y > 2710 and maquina_2.y - pista.y < 3130 and maquina_2.x - pista.x > 3051 and maquina_2.x - pista.x < 5181) or 
      (maquina_2.y - pista.y < 590 and maquina_2.x - pista.x > 5181 )  then
      direita_m2 = true
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = false

      end
  
  --direita maquina 3
   if (maquina_3.y - pista.y <= 540 and maquina_3.x - pista.x < 3051) or 
      (maquina_3.y - pista.y > 2710 and maquina_3.y - pista.y < 3130 and maquina_3.x - pista.x > 3051 and maquina_3.x - pista.x < 5181) or
      (maquina_3.y - pista.y < 590 and maquina_3.x - pista.x > 5181 )  then
      direita_m3 = true
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = false

    end

--direita maquina 4
   if (maquina_4.y - pista.y <= 440 and maquina_4.x - pista.x < 3051) or
      (maquina_4.y - pista.y > 2710 and maquina_4.y - pista.y < 3130 and maquina_4.x - pista.x > 3051 and maquina_4.x - pista.x < 5181) or 
      (maquina_4.y - pista.y < 590 and maquina_4.x - pista.x > 5181 )  then
      direita_m4 = true
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = false

      end
    
    --abaixo maquina 1
    if (maquina_1.x - pista.x > 3051 and maquina_1.x - pista.x < 5181 and maquina_1.y - pista.y < 2710) or 
       (maquina_1.y - pista.y < 3130 and maquina_1.x - pista.x > 7781)  then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = true
    
      end
    
    --abaixo maquina 2
    if (maquina_2.x - pista.x > 3151 and maquina_2.x - pista.x < 5181 and maquina_2.y - pista.y < 2710) or 
       (maquina_2.y - pista.y < 3130 and maquina_2.x - pista.x > 7781)  then
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = true
    
      end
    
    --abaixo maquina 3
    if (maquina_3.x - pista.x > 3051 and maquina_3.x - pista.x < 5181 and maquina_3.y - pista.y < 2710) or 
       (maquina_3.y - pista.y < 3130 and maquina_3.x - pista.x > 7781)  then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = true
    
  end
  
    --abaixo maquina 4
    if (maquina_4.x - pista.x > 3151 and maquina_4.x - pista.x < 5181 and maquina_4.y - pista.y < 2710) or 
       (maquina_4.y - pista.y < 3130 and maquina_4.x - pista.x > 7781)  then
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = true
    
      end
    
   end
   
 
   if fase == 6 then

      --esquerda maquina 1
    if (maquina_1.x - pista.x == 1801 and maquina_1.y - pista.y == 3600) or 
       (maquina_1.y - pista.y <= 2700) or (maquina_1.y - pista.y >= 2650)  or 
       (maquina_1.x - pista.x > 1801 and maquina_1.y - pista.y >= 3600 ) then
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
      end 
      --esquerda maquina 2
    if (maquina_2.x - pista.x == 2201 and maquina_2.y - pista.y == 3400) or 
       (maquina_2.y - pista.y <= 2550) or (maquina_2.y - pista.y >= 2550)  or 
       ( maquina_2.x - pista.x > 2201 and maquina_2.y - pista.y >= 3400 ) then
      direita_m2 = false
      esquerda_m2 = true
      acima_m2 = false
      abaixo_m2 = false
    
      end 
  --maquina 3
   if (maquina_3.x - pista.x == 1801 and maquina_3.y - pista.y == 3600) or 
      (maquina_3.y - pista.y <= 2450) or (maquina_3.y - pista.y >= 2650)  or 
      (maquina_3.x - pista.x > 1801 and maquina_3.y - pista.y >= 3600 ) then
      direita_m3 = false
      esquerda_m3 = true
      acima_m3 = false
      abaixo_m3 = false
      end
      
  --maquina 4
  if (maquina_4.x - pista.x == 2201 and maquina_4.y - pista.y == 3400) or 
     (maquina_4.y - pista.y <= 2550) or (maquina_4.y - pista.y >= 2550)  or 
     (maquina_4.x - pista.x > 2201 and maquina_4.y - pista.y >= 3400 ) then
      direita_m4 = false
      esquerda_m4 = true
      acima_m4 = false
      abaixo_m4 = false
    
      end
  
      --acima maquina 1
    if (maquina_1.x - pista.x <= 1400 and maquina_1.y - pista.y > 2700) or 
       (maquina_1.x - pista.x < 170) or (maquina_1.x - pista.x > 2820 and maquina_1.y - pista.y < 1350 and  maquina_1.y - pista.y > 150) then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = true
      abaixo_m1 = false
    
      end 
     --maquina 2
      if (maquina_2.x - pista.x <= 1500 and maquina_2.y - pista.y > 2450) or 
         (maquina_2.x - pista.x < 270) or (maquina_2.x - pista.x > 2720 and maquina_2.y - pista.y < 1450 and  maquina_2.y - pista.y > 150) then--rever
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = true
      abaixo_m2 = false
    
      end
    --maquina 3
    if (maquina_3.x - pista.x <= 1400 and maquina_3.y - pista.y > 2450) or 
       (maquina_3.x - pista.x < 170) or (maquina_3.x - pista.x > 2820 and maquina_3.y - pista.y < 1350 and  maquina_3.y - pista.y > 150) then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = true
      abaixo_m3 = false
    end
   --maquina 4
      if (maquina_4.x - pista.x <= 1500 and maquina_4.y - pista.y > 2450) or (maquina_4.x - pista.x < 270) or 
         (maquina_4.x - pista.x > 2720 and maquina_4.y - pista.y < 1450 and  maquina_4.y - pista.y > 150) then--rever
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = true
      abaixo_m4 = false
    
      end 
     
     
      --direita maquina 1
    if (maquina_1.y - pista.y < 1100 and maquina_1.x - pista.x < 2820) or (maquina_1.y - pista.y < 150) or 
       (maquina_1.y - pista.y > 1350 and maquina_1.y - pista.y < 2650 and maquina_1.x - pista.x > 5700 and maquina_1.x - pista.x < 8150) then
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false
    
      end
     --maquina 2
     if (maquina_2.y - pista.y < 1200 and maquina_2.x - pista.x < 2720) or (maquina_2.y - pista.y < 250) or 
        (maquina_2.y - pista.y > 1250 and maquina_2.y - pista.y < 2550 and maquina_2.x - pista.x > 5600 and maquina_2.x - pista.x < 8250) then
      direita_m2 = true
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = false
    
      end
    --maquina 3
     if (maquina_3.y - pista.y < 1100 and maquina_3.x - pista.x < 2820) or (maquina_3.y - pista.y < 150) or 
        (maquina_3.y - pista.y > 1350 and maquina_3.y - pista.y < 2650 and maquina_3.x - pista.x > 5700 and maquina_3.x - pista.x < 8150) then
      direita_m3 = true
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = false
    
      end
     --maquina 4
     if (maquina_4.y - pista.y < 1200 and maquina_4.x - pista.x < 2720) or (maquina_4.y - pista.y < 250) or 
        (maquina_4.y - pista.y > 1250 and maquina_4.y - pista.y < 2550 and maquina_4.x - pista.x > 5600 and maquina_4.x - pista.x < 8250) then
      direita_m4 = true
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = false
    
      end
     
       --abaixo maquina 1
    if ( maquina_1.x - pista.x > 5700 and maquina_1.y - pista.y < 1350) or 
       (maquina_1.x - pista.x > 8150 and maquina_1.y - pista.y < 2650) or
       (maquina_1.x - pista.x <= 5500 and maquina_1.x - pista.x >= 5400 and maquina_1.y - pista.y > 2650 and maquina_1.y - pista.y < 3600)then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = true
    
      end
    --maquina 2
    if ( maquina_2.x - pista.x > 5600 and maquina_2.y - pista.y < 1250) or 
       (maquina_2.x - pista.x > 8050 and maquina_2.y - pista.y < 2550) or
       (maquina_2.x - pista.x <= 5600 and maquina_2.x - pista.x >= 5500 and maquina_2.y - pista.y > 2550 and maquina_2.y - pista.y < 3400)then
      direita_m2 = false
      esquerda_m2 = false
      acima_m2 = false
      abaixo_m2 = true
    
      end
     --maquina 3
     if ( maquina_3.x - pista.x > 5700 and maquina_3.y - pista.y < 1350) or 
        (maquina_3.x - pista.x > 8150 and maquina_3.y - pista.y < 2650) or 
        (maquina_3.x - pista.x <= 5500 and maquina_3.x - pista.x >= 5400 and maquina_3.y - pista.y > 2650 and maquina_3.y - pista.y < 3600)then
      direita_m3 = false
      esquerda_m3 = false
      acima_m3 = false
      abaixo_m3 = true
    
      end
    --maquina 4
    if ( maquina_4.x - pista.x > 5600 and maquina_4.y - pista.y < 1250) or 
       (maquina_4.x - pista.x > 8050 and maquina_4.y - pista.y < 2550) or 
       (maquina_4.x - pista.x <= 5600 and maquina_4.x - pista.x >= 5500 and maquina_4.y - pista.y > 2550 and maquina_4.y - pista.y < 3400)then
      direita_m4 = false
      esquerda_m4 = false
      acima_m4 = false
      abaixo_m4 = true
    
      end 
    
     end
 
   if fase == 7 then-- condição da pista
     
       --esquerda
    if (maquina_1.x - pista.x == 1801 and maquina_1.y - pista.y == 3425) or 
       (maquina_1.y - pista.y > 2750 and maquina_1.x - pista.x >= 1801 ) or (maquina_1.y - pista.y >= 3425) then
      direita_m1 = false
      esquerda_m1 = true
      acima_m1 = false
      abaixo_m1 = false
    
    end 
    
    --acima
    if (maquina_1.x - pista.x <= 301 and maquina_1.y - pista.y > 400) or 
       (maquina_1.x - pista.x >= 6711 and maquina_1.x - pista.x < 6899 and maquina_1.y - pista.y <= 2450) then 
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = true
      abaixo_m1 = false
      
    end
    
   --direita
    if (maquina_1.y - pista.y <= 400  and maquina_1.x - pista.x < 2806 ) or 
    (maquina_1.y - pista.y >= 1335 and maquina_1.y - pista.y < 3000 and maquina_1.x - pista.x >= 2806     and maquina_1.x - pista.x < 3941) or (maquina_1.y - pista.y <= 2600    and maquina_1.x - pista.x >= 3941 and maquina_1.x - pista.x < 6711 ) or 
    (maquina_1.y - pista.y <     333 and maquina_1.x - pista.x >= 6711 and maquina_1.x - pista.x < 7961)then 
      direita_m1 = true
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = false
      
      end
  
  --abaixo
    if (maquina_1.x - pista.x >= 2806 and maquina_1.x - pista.x < 5011 and maquina_1.y - pista.y < 1335 ) or 
       (maquina_1.x - pista.x >= 3941 and maquina_1.x - pista.x < 5011 and maquina_1.y - pista.y < 2425 ) or 
       (maquina_1.x - pista.x >= 7961 and maquina_1.y - pista.y > 330 and maquina_1.y - pista.y < 2755) or 
       (maquina_1.x - pista.x >= 7961 and maquina_1.y - pista.y < 2750)  or 
       (maquina_1.y - pista.y > 2750 and maquina_1.y - pista.y <= 3425 and maquina_1.x - pista.x >= 5061 and maquina_1.x - pista.x <= 5091) then
      direita_m1 = false
      esquerda_m1 = false
      acima_m1 = false
      abaixo_m1 = true
      
      end
  
  end
 
   if  aceleracao.maquina_1 < maquina_1.motor.velocidade then
        
        aceleracao.maquina_1 = aceleracao.maquina_1 + (dt * maquina_1.motor.constante_aceleração_MT)
      
    end
      
      if aceleracao.maquina_1 >= maquina_1.motor.velocidade then
      
          aceleracao.maquina_1 = maquina_1.motor.velocidade
      
        end
      
      --vetores basicos de direção  
      if acima_m1 == true then
        
        maquina_1.y = maquina_1.y - (dt * aceleracao.maquina_1)--acima
        missil.ym1_ = missil.ym1_ - (dt * aceleracao.maquina_1)--acima
        maquina_1.frame = 1
        end

      
      if abaixo_m1 == true then
        
        maquina_1.y = maquina_1.y + (dt * aceleracao.maquina_1)-- abaixo
        missil.ym1_ = missil.ym1_ + (dt * aceleracao.maquina_1)-- abaixo
        maquina_1.frame = 7
        end
      
      if direita_m1 == true then
        
        maquina_1.x = maquina_1.x + (dt * aceleracao.maquina_1)-- direita
        missil.xm1_ = missil.xm1_ + (dt * aceleracao.maquina_1)-- direita
        maquina_1.frame = 4
        end
      
      if esquerda_m1 == true then
        
        maquina_1.x = maquina_1.x - (dt * aceleracao.maquina_1)-- esquerda 
        missil.xm1_ = missil.xm1_ - (dt * aceleracao.maquina_1)-- esquerda 
        maquina_1.frame = 10
        end
         
      --maquina 2
         if  aceleracao.maquina_2 < maquina_2.motor.velocidade then
        
            aceleracao.maquina_2 = aceleracao.maquina_2 + (dt * maquina_2.motor.constante_aceleração_MT)
      
            end
      
      if aceleracao.maquina_2 >= maquina_2.motor.velocidade then
        
          aceleracao.maquina_2 = maquina_2.motor.velocidade
      
        end
      
      --vetores basicos de direção  
      if acima_m2 == true then
        
        maquina_2.y = maquina_2.y - (dt * aceleracao.maquina_2)--acima
        maquina_2.frame = 1
        end
      
      if abaixo_m2 == true then
        
        maquina_2.y = maquina_2.y + (dt * aceleracao.maquina_2)-- abaixo
        maquina_2.frame = 7
        end
      
      if direita_m2 == true then
        
        maquina_2.x = maquina_2.x + (dt * aceleracao.maquina_2)-- direita
        maquina_2.frame = 4
        end
      
      if esquerda_m2 == true then
        
        maquina_2.x = maquina_2.x - (dt * aceleracao.maquina_2)-- esquerda 
        maquina_2.frame = 10
        end
         
       --maquina 3
         if  aceleracao.maquina_3 < maquina_3.motor.velocidade then
        
            aceleracao.maquina_3 = aceleracao.maquina_3 + (dt * maquina_3.motor.constante_aceleração_MT)
      
            end
      
      if aceleracao.maquina_3 >= maquina_3.motor.velocidade then
        
        aceleracao.maquina_3 = maquina_3.motor.velocidade
      
        end
      
      --vetores basicos de direção  
      if acima_m3 == true then
        
        maquina_3.y = maquina_3.y - (dt * aceleracao.maquina_3)--acima
        maquina_3.frame = 1
        end
      
      if abaixo_m3 == true then
        
        maquina_3.y = maquina_3.y + (dt * aceleracao.maquina_3)-- abaixo
        maquina_3.frame = 7
        end
      
      if direita_m3 == true then
        
        maquina_3.x = maquina_3.x + (dt * aceleracao.maquina_3)-- direita
        maquina_3.frame = 4
        end
      
      if esquerda_m3 == true then
        
        maquina_3.x = maquina_3.x - (dt * aceleracao.maquina_3)-- esquerda
        maquina_3.frame = 10
        end
      
      --maquina 4
         if  aceleracao.maquina_4 < maquina_4.motor.velocidade then
        
             aceleracao.maquina_4 = aceleracao.maquina_4 + (dt * maquina_4.motor.constante_aceleração_MT)
      
          end
      
      if aceleracao.maquina_4 >= maquina_4.motor.velocidade then
        
          aceleracao.maquina_4 = maquina_4.motor.velocidade
      
        end
      
      --vetores basicos de direção  
      if acima_m4 == true then
        
        maquina_4.y = maquina_4.y - (dt * aceleracao.maquina_4)--acima
        maquina_4.frame = 1
        end
      
      if abaixo_m4 == true then
        
        maquina_4.y = maquina_4.y + (dt * aceleracao.maquina_4)-- abaixo
        maquina_4.frame = 7
        end
      
      if direita_m4 == true then
        
        maquina_4.x = maquina_4.x + (dt * aceleracao.maquina_4)-- direita
        maquina_4.frame = 4
        end
      
      if esquerda_m4 == true then
        
        maquina_4.x = maquina_4.x - (dt * aceleracao.maquina_4)-- esquerda 
        maquina_4.frame = 10
        end
         
   end
  
function Geracao_Itens()
        
   if missil.ativo == false and (carros.selecao == 1 or carros.selecao == 4 or carros.selecao == 3)  then
       
       timer.missil = timer.missil + dt
       
       if timer.missil >= 10 then
          play_som(som[5], 1, 1, false)
          missil.esplosao = false
          missil.ativo = true
          missil.ativo_player = true
          missil.aceleracao = 300
          aux_g = true
          timer.missil = 0
           
         end
       
      end
     
      if mina.ativo == false and (carros.selecao == 1 or carros.selecao == 2)  then
       timer.mina_ = 0
       timer.mina = timer.mina + dt
       
       if timer.mina >= 10 then
          play_som(som[4], 1, 1, false)
          mina.ativo = true
          mina.gatilho = false
          mina.ativo_player = true
          timer.mina = 0
         
         end
       
      end
    
    
     if escudo.ativo == false and (carros.selecao == 2 or carros.selecao == 4 or carros.selecao == 5) then
       
       timer.escudo = timer.escudo + dt
       
       if  timer.escudo >= 10 then
           play_som(som[6], 1, 1, false) 
           escudo.ativo = true
           escudo.gatilho = false
           escudo.ativo_player = true
           timer.escudo = 0
           
         end
       
      end
  
    if armadilha.ativo == false and (carros.selecao == 3 or carros.selecao == 5) then
       timer.armadilha_ = 0
       timer.armadilha = timer.armadilha + dt
       
       if timer.armadilha >= 10 then
         play_som(som[3], 1, 1, false)
         armadilha.ativo = true
         armadilha.ativo_player = true
         armadilha.gatilho = false
         timer.armadilha = 0
         
         end
       
      end
    
  end--funcao

end--pause

--efeito sonoros em stop
   if  botoes.b_circuito == false  or botoes.b_resultado == true or botoes.b_loja == true then
             
              if  motor[engine]:isPlaying()  then
                  love.audio.stop(motor[engine])
                end
              love.audio.stop(som[1])
              love.audio.stop(som[2])
              love.audio.stop(som[3])
              love.audio.stop(som[4])
              love.audio.stop(som[5])
              love.audio.stop(som[6])
              love.audio.stop(som[7])
              love.audio.stop(som[8])
              love.audio.stop(som[9])
              love.audio.stop(som[14])
              
    end

  if botoes.b_modo_l == true then
     fase = estagios.mod
      end

  if not tema[9]:isPlaying() and botoes.b_loja == true then
      
      play_som(tema[9],0.6,1,true)
      
      elseif  botoes.b_loja == false then
      
      love.audio.stop(tema[9])
  end

  if   not tema[8]:isPlaying() and (botoes.b_idioma == true and botoes.b_selecao_c == false or botoes.b_loja == true) then
   
   
        play_som(tema[8],0.6,1,true)--tema
  
  elseif (botoes.b_selecao_c == true) then
  
      love.audio.stop(tema[8])
 
 
 
 end


function Tema_Musical()
 


    if not tema[fase]:isPlaying() and (math.floor(timer.largada) > 12 and fase ~= 8 and fase ~= 9) and botoes.b_resultado == false and botoes.b_loja ==false then

      play_som(tema[fase],0.6,1,true)-- musica da fase
      
      
    elseif botoes.b_resultado == true or botoes.b_loja == true then
      
      love.audio.stop(tema[fase])
      
      
      
    
    
    end
 
  end -- função


end-- update

function love.draw()
 
  tx = love.graphics.getWidth();
  ty = love.graphics.getHeight();
  
  px = ((tx * 100) / 1728)
  px = (px / 100)
 
  py = ((ty * 100) / 1036)
  py = (py / 100)



if timer.credito <= 9 then
  
    love.graphics.draw(objetos[112],0 * px,0 * py,_,px,py)
  end

  love.graphics.setFont(speed_time)
--telas
if botoes.b_inicial == false and timer.credito >= 10 then-- tela de seleçao de idioma
    
    seta_ativo_x = 450
    seta_ativo_y = 500
    seta_inativo_x = 110
    seta_inativo_y = 500
    love.graphics.draw(objetos[8],0*px,0*py,_,px,py)
    
    
    if botoes.b_idioma == false then--idioma
      
      if botoes.b_idioma_indice == 1 then   
        love.graphics.draw(objetos[7],620 * px,265 * py,_,1.3 * px,1.3 * py)
        love.graphics.draw(objetos[9],920 * px,265* py,_,px,py)
        
        elseif botoes.b_idioma_indice == 2 then
               love.graphics.draw(objetos[7],620 * px,265 * py,_,px,py)
               love.graphics.draw(objetos[9],920 * px,265 * py,_,1.3 * px,1.3 * py)
          
        
        end

    love.graphics.draw(objetos[42],1450 * px ,930 * py,_,px,py)
    love.graphics.draw(objetos[52],1630 * px,920 *py,_,px,py)-- botão "A"
    
    end
    
    --tela inicial
    if botoes.b_idioma == true then

      if botoes.b_idioma_indice == 1 then --ingle
     
        love.graphics.draw(objetos[28],712 * px,610 * py,_,px,py)
    
        elseif botoes.b_idioma_indice == 2 then-- portugues
               love.graphics.draw(objetos[16],687 * px,610 * py,_,px,py)
    
        end
  
      love.graphics.draw(objetos[56],361.25 * px,100 * py,_,px,py)
      love.graphics.draw(objetos[52],900 * px,605 * py,_,px,py)
      love.graphics.draw(objetos[110],690 * px,700 * py,_,px,py)
      
    end
  
    
    end
      -- tela de modo 
    if botoes.b_modo_h == false and botoes.b_modo_l == false and botoes.b_inicial == true then
       
        local x, y = 1.5, 1.5
        love.graphics.draw(objetos[12],0*px,0*py,_,px,py)
        
        if botoes.b_idioma_indice == 1 then --ingles
          love.graphics.draw(objetos[29],607 *px,10 * py,_,1.5 * px,1.5 *py)
          if modos_game.mod == 1 then 
            love.graphics.draw(objetos[30],950 * px,265 * py,_,x *px,y *py)
            love.graphics.draw(objetos[88], 100 * px, 265 *py,_,px,px)
            elseif modos_game.mod ~= 1 then
            love.graphics.draw(objetos[30],1025 * px,265 * py,_,px,py)
        
            end
        
        if modos_game.mod == 2 then
          love.graphics.draw(objetos[39],950 * px,350 * py,_,x *px,y *py)
          love.graphics.draw(objetos[90], 100 * px, 265 * py,_,px,py)
          elseif modos_game.mod ~= 2 then
          love.graphics.draw(objetos[39],1025 * px,350 * py,_,px,py)
          end
        
        if modos_game.mod == 3 then
          love.graphics.draw(objetos[32],950 * px,435 * py,_,x * px,y * py)
          love.graphics.draw(objetos[102], 100 * px, 215 * py,_,px,py)
          elseif modos_game.mod ~= 3 then
          love.graphics.draw(objetos[32],1025 * px,435 * py,_,px,py)
          end
        
        if modos_game.mod ~= 3 then
           love.graphics.draw(objetos[52],1630 * px,940 * py,_,px,py)--botão "A"
           love.graphics.draw(objetos[42],1450 * px,950 *py,_,px,py) -- accept
          end
        
        elseif botoes.b_idioma_indice == 2 then --portugues     
               love.graphics.draw(objetos[17],551 * px,10 *py,_,1.5 * px,1.5 * py)
               if modos_game.mod == 1 then 
              love.graphics.draw(objetos[18],950 * px,265 * py,_,x * px,y * py)
              love.graphics.draw(objetos[87], 100 * px, 265 * py,_,px,py)
              elseif modos_game.mod ~= 1 then
                    love.graphics.draw(objetos[18],1025 * px,265 * py,_,px,py)
                end
        
        if modos_game.mod == 2 then
          love.graphics.draw(objetos[19],950 * px,350 * py,_,x * px,y * py)
          love.graphics.draw(objetos[89], 100 * px, 265 * py,_,px,py)
          elseif modos_game.mod ~= 2 then
                love.graphics.draw(objetos[19],1025 * px,350 * py,_,px,py)
          end
        
        if modos_game.mod == 3 then
          love.graphics.draw(objetos[24],950 * px,435 * py,_,x *px,y * py)
          love.graphics.draw(objetos[103], 100 * px, 215 * py,_,px,py)
          elseif modos_game.mod ~= 3 then
          love.graphics.draw(objetos[24],1025 * px,435 * py,_,px,py)
          end
        
        if modos_game.mod ~= 3 then
           love.graphics.draw(objetos[52],1655 * px,940 * py,_,px,py)--botão "A"
           love.graphics.draw(objetos[40],1450 * px,950 * py,_,px,py)--aceitar
          end
        
        
        end
      
    end 
      --seleção de pista
      if botoes.b_modo_l ==  true and  botoes.b_selecao_pista == false then
       
        love.graphics.draw(objetos[12],0 * px,0 * py,_,px,py)
        if estagios.mod == nil then
           estagios.mod = 7
           end
        if estagios.mod <= pista.progresso then -- (- 20) (-128)
          love.graphics.draw(tracado[estagios.mod],(estagios.x + 70) * px, (estagios.y - 28) * py,_,0.5 * px, 0.5 * py) -- pistas
        
          elseif estagios.mod > pista.progresso then
                 love.graphics.draw(objetos[96], (estagios.x + 300) * px, (estagios.y) * py,_,px,py) -- pistas
        
          end
        
      if estagios.mod == 1 then
        love.graphics.draw(objetos[3],(seta_ativo_x + 330) * px,(seta_ativo_y) * py,_,0.5 * px,1 * py) 
        love.graphics.draw(objetos[4],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
        end
      
      if estagios.mod > 1  and estagios.mod < 10 then
        love.graphics.draw(objetos[3],(seta_ativo_x + 330) * px,(seta_ativo_y) * py,_,0.5 * px,1 * py) 
        love.graphics.draw(objetos[14],(seta_inativo_x) * px,(seta_inativo_y) * py,_,0.5 * px,1 * py)
        end
        
      if estagios.mod == 7 then
        love.graphics.draw(objetos[15],(seta_ativo_x + 330) * px,(seta_ativo_y) * py,_,0.5 * px,1 * py) 
        love.graphics.draw(objetos[14],(seta_inativo_x) * px,(seta_inativo_y) * py,_,0.5 * px,1 * py)
        end
        
        aux_alin = 55  
      if botoes.b_idioma_indice == 1 then --ingles
        love.graphics.draw(objetos[35],540 * px,10 * py,_,1.5 * px,1.5 * py)
        love.graphics.draw(objetos[42],1450 * px,950 * py,_,px,py)
        love.graphics.draw(objetos[43],50 *px,940 * py,_,px,py)
        love.graphics.draw(objetos[52],1630 * px,940 *py,_,px,py)--botão "A"
        love.graphics.draw(objetos[53],317 * px,930 *py,_,px,py)--botão "S"
        love.graphics.draw(objetos[13], 1000 * px, 372 * py,_,px,py)
    
      elseif botoes.b_idioma_indice == 2 then --portugues
        love.graphics.draw(objetos[22],380 * px,10 *py,_,1.5 *px,1.5 *py)
        love.graphics.draw(objetos[40],1450 * px,950 *py,_,px,py)
        love.graphics.draw(objetos[41],50 * px,940 * py,_,px,py)
        love.graphics.draw(objetos[52],1655 * px,940 * py,_,px,py)--botão "A"
        love.graphics.draw(objetos[53],238 * px,930 *py,_,px,py)--botão "S"
        love.graphics.draw(objetos[2], 1000 * px, 372 * py,_,px,py)
    
      end  
        love.graphics.setFont(speed_time)  
        love.graphics.print(fase, (1150 + aux_alin * botoes.b_idioma_indice) * px , 372 * py,_,px,py)
        love.graphics.print(pista.percurso[fase],(1150 + aux_alin * botoes.b_idioma_indice) * px , 427 * py,_,px,py)
        love.graphics.print(pista.curvas[fase],(1150 + aux_alin * botoes.b_idioma_indice) * px , 472 * py,_px,py)
        love.graphics.draw(objetos[81],(1200 + aux_alin * botoes.b_idioma_indice) * px , 422 * py,_,px,py)  
        
     
      end
      
      -- tela de seleção de carros 
      if (botoes.b_modo_h ==  true or botoes.b_selecao_pista == true) and  botoes.b_selecao_c == false then
        
          love.graphics.draw(objetos[12],0 * px,0 * py,_,px,py)
   
          if carros.selecao == 1 then
            love.graphics.draw(objetos[3],seta_ativo_x * px,seta_ativo_y * py,_,0.5 * px,1 * py) 
            love.graphics.draw(objetos[4],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 *py)
            end
      
          if carros.selecao > 1  and carros.selecao < 5 then
            love.graphics.draw(objetos[3],seta_ativo_x *px,seta_ativo_y * py,_,0.5 * px,1 *py) 
            love.graphics.draw(objetos[14],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
            end
        
          if carros.selecao == 5 then
            love.graphics.draw(objetos[15],seta_ativo_x * px,seta_ativo_y * py,_,0.5 * px,1 * py) 
            love.graphics.draw(objetos[14],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
            end  
      
      if carros.selecao == 1 then
        love.graphics.draw(carros[1],260 * px ,500 * py,_,px,py)
        love.graphics.draw(objetos[63],1200 * px,500 * py,_,px,py)
        love.graphics.draw(objetos[62],1200 * px,600 * py,_,px,py)
      --itens
        love.graphics.draw(missil[0],260 * px, 700 * py,_,px,py)
        love.graphics.draw(mina[2],320 * px, 700 * py,_,px,py)
  
        elseif  carros.selecao == 2 then
                love.graphics.draw(carros_2[1],260 * px ,500 * py,_,px,py)
                love.graphics.draw(objetos[62],1200 * px,500 * py,_,px,py)
                love.graphics.draw(objetos[63],1200 * px,600 * py,_,px,py)
       --itens
                love.graphics.draw(mina[2],260 * px, 700 * py,_,px,py)
                love.graphics.draw(escudo[1],320 * px, 700 * py,_,px,py)
  
        elseif  carros.selecao == 3 then
                love.graphics.draw(carros_3[1],260 * px ,500 * py,_,px,py)
                love.graphics.draw(objetos[64],1200 * px,500 * py,_,px,py)
                love.graphics.draw(objetos[67],1200 * px,600 * py,_,px,py)
       --itens
                love.graphics.draw(missil[0],260 * px, 700 * py,_,px,py)
                love.graphics.draw(armadilha[2],320 * px, 700 * py,_,px,py)
  
        elseif  carros.selecao == 4 then
                love.graphics.draw(carros_4[1],260 * px ,500 * py,_,px,py)
                love.graphics.draw(objetos[67],1200 * px,500 * py,_,px,py)
                love.graphics.draw(objetos[64],1200 * px,600 * py,_,px,py)
       --itens
                love.graphics.draw(escudo[1],260 * px, 700 * py,_,px,py)
                love.graphics.draw(missil[0],320 * px, 700 * py,_,px,py)
      
        elseif  carros.selecao == 5 and botoes.libera_super_carro  == false then-- novo carro travado
                love.graphics.draw(objetos[96],(seta_ativo_x - 200) * px,(seta_ativo_y) * py,_,px,py)
                love.graphics.draw(objetos[64],1200 * px,500 * py,_,px,py)
                love.graphics.draw(objetos[64],1200 * px,600 *py,_,px,py)
     
        elseif  carros.selecao == 5 and botoes.libera_super_carro == true then -- novo carro liberado
                love.graphics.draw(carros_5[1],260 * px,500 * py_,px,py)
                love.graphics.draw(objetos[64],1200 * px,500 * py,_,px,py)
                love.graphics.draw(objetos[64],1200 * px,600 * py,_,px,py)
        --itens
                love.graphics.draw(missil[0],260 * px, 700 * py,_,px,py)
                love.graphics.draw(armadilha[2],320 * px, 700 * py,_,px,py)
        
        end  
    
      if botoes.b_idioma_indice == 1 then --ingles
        love.graphics.draw(objetos[34],670 * px,10 * py,_,1.5 * px,1.5 * py)
        love.graphics.draw(objetos[42],1450 * px,950 * py,_,px,py)
        love.graphics.draw(objetos[43],50 * px,940 * py,_,px,py)
        love.graphics.draw(objetos[52],1630 * px,940 * py,_,px,py)--botão "A"
        love.graphics.draw(objetos[53],317 * px,930 * py,_,px,py)--botão "S"
        love.graphics.draw(objetos[61],700 * px,500 * py,_,px,py)--descrição
     
        elseif botoes.b_idioma_indice == 2 then --portugues
              love.graphics.draw(objetos[21],493 * px,10 * py,_,1.5 * px,1.5 * py)
              love.graphics.draw(objetos[40],1450 * px,950 * py,_,px,py)
              love.graphics.draw(objetos[41],50 * px,940 * py,_,px,py)
              love.graphics.draw(objetos[52],1655 * px,940 * py,_,px,py)--botão "A"
              love.graphics.draw(objetos[53],238 * px,930 * py,_,px,py)--botão "S"
              love.graphics.draw(objetos[60],700 * px,500 * py,_,px,py)--descrição
        
        end
    
    end
     -- tela de resultados
     if (botoes.b_resultado == true and maquina_1.chegada == true and maquina_2.chegada == true and maquina_3.chegada == true and
        maquina_4.chegada == true) or ((timer.resultado_f > 0 and timer.resultado_f < 5 and atributo.posicao == 1) or 
        (timer.resultado_f > 0 and atributo.posicao == 2 )) then-- tela de resultados
      
        love.graphics.draw(objetos[11],0 * px,0 * py,_,px,py)-- tela de resultados
        
        if botoes.b_idioma_indice == 1  then --ingles
          love.graphics.draw(objetos[36],310 * px,100 * py,_,0.5 * px,0.5 *py)
          love.graphics.draw(objetos[37],700 * px,100 * py,_,0.5 * px,0.5 * py)
          love.graphics.draw(objetos[38],1200 * px,100 * py,_,0.5 * px,0.5 * py)
          if fase <= 6 then
            love.graphics.draw(objetos[42],1450 * px,950 * py,_,px,py)
            love.graphics.draw(objetos[52],1630 * px,940 * py,_,px,py)--botão "A"
          end

          elseif botoes.b_idioma_indice == 2  then --portugues
                love.graphics.draw(objetos[25],310 * px,100 * py,_,0.5 * px,0.5 * py)
                love.graphics.draw(objetos[26],700 * px,100 * py,_,0.5 * px,0.5 * py)
                love.graphics.draw(objetos[27],1200 * px,100 * py,_,0.5 * px,0.5 * py)
          if  fase <= 6   then
              love.graphics.draw(objetos[40],1450 * px,950 * py,_,px,py)
              love.graphics.draw(objetos[52],1655 * px,940 * py,_,px,py)--botão "A"
          end
          
        end
        
       if ((fase == 1 and atributo.posicao == 1) or (fase == 2 and atributo.posicao == 1) or (fase == 3 and atributo.posicao <= 2) --texto informativo
              or (fase == 4 and atributo.posicao <= 2) or (fase == 5 and atributo.posicao == 1) or (fase == 6 and atributo.posicao <= 2) or
              (fase == 8 and atributo.posicao == 1)) and botoes.b_modo_l == false then
                
              if botoes.b_idioma_indice == 1 then --ingles   
                
                if botoes.b_modo_l == false then
                love.graphics.draw(objetos[94], 0 * px,10 * py,_,px,py)
                love.graphics.draw(objetos[65], 10 * px, 100 * py,_,0.5 * px, 0.5 * py) --nivel do motor
                  end
              elseif botoes.b_idioma_indice == 2 then --portugues
                if botoes.b_modo_l == false then
                      love.graphics.draw(objetos[93], 0 * px,10 * py,_,px,py)
                      love.graphics.draw(objetos[66], 10 * px, 100 * py,_,0.5 * px, 0.5 * py) --nivel do motor
                    end
                  end
                love.graphics.draw(objetos[95],(200 + (10 * botoes.b_idioma_indice )) * px,102 * py ,_,0.5 * px,0.5 * py)
                
          elseif ((fase == 1 and atributo.posicao > 1) or (fase == 2 and atributo.posicao > 1) or (fase == 3 and atributo.posicao > 2) 
              or (fase == 4 and atributo.posicao > 2) or (fase == 5 and atributo.posicao > 1) or (fase == 6 and atributo.posicao > 2) or
              (fase == 8 and atributo.posicao > 1)) or botoes.b_modo_l == true then
                
                  if botoes.b_idioma_indice == 1 then --ingles
                    if botoes.b_modo_l == false then
                      love.graphics.draw(objetos[92], 0 * px,10 * py,_,px,py) 
                      end
                    love.graphics.draw(objetos[43],50 * px,940 * py,_,px,py)
                    love.graphics.draw(objetos[53],317 * px,930 * py,_,px,py)--botão "S"
                    
                  elseif botoes.b_idioma_indice == 2 then-- portugues
                        if botoes.b_modo_l == false then
                          love.graphics.draw(objetos[91], 0 * px,10 * py,_,px,py)
                      end
                    love.graphics.draw(objetos[41],50 * px,940 * py,_,px,py)
                    love.graphics.draw(objetos[53],238 * px,930 * py,_,px,py)--botão "S"
                    
                  end
                
              end
          
         --love.graphics.setFont(speed_time)
      
      --tempo
          love.graphics.print(tostring(carros.t), px_ * px, py_ * py,_,px,py)
          love.graphics.print(tostring(maquina_1.t), pm1x * px, pm1y * py,_,px,py)
          if fase <= 6 then
          love.graphics.print(tostring(maquina_2.t), pm2x * px, pm2y * py,_,px,py)
          love.graphics.print(tostring(maquina_3.t), pm3x * px, pm3y * py,_,px,py)
          love.graphics.print(tostring(maquina_4.t), pm4x * px, pm4y * py,_,px,py)
          end
          
      --premiação
        if  botoes.b_resultado == true then
          love.graphics.print(math.floor(aux_p)..",00", 1450 * px, py_ * py,_,px,py)
          love.graphics.draw(objetos[46],1400 * px,py_*py,_,0.5 * px,0.5 * py)
          love.graphics.print(math.floor(maquina_1.premiacao)..",00", 1450 * px, pm1y * py,_,px,py)
          love.graphics.draw(objetos[46],1400 * px,pm1y * py,_,0.5 * px,0.5 * py)
          if fase <= 6 then
          love.graphics.print(math.floor(maquina_2.premiacao)..",00", 1450 * px, pm2y * py,_,px,py)
          love.graphics.draw(objetos[46],1400,pm2y,_,0.5,0.5)
          love.graphics.print(math.floor(maquina_3.premiacao)..",00", 1450 * px, pm3y * py,_,px,py)
          love.graphics.draw(objetos[46],1400,pm3y,_,0.5,0.5)
          love.graphics.print(math.floor(maquina_4.premiacao)..",00", 1450 * px, pm4y * py,_,px,py)
          love.graphics.draw(objetos[46],1400 * px,pm4y * py,_,0.5 * px,0.5 * py)
          end
        end  
      
      --desenho dos carros por ordem de chegada
      --player
      if carros.selecao == 1 and botoes.b_resultado == true then
        love.graphics.draw(maquina_1[1], (px_ - 300) * px, py_ * py,_,0.6 * px,0.6 * py) -- maquina
  
      elseif  carros.selecao == 2 then
              love.graphics.draw(maquina_2[1], (px_ - 300) * px, (py_) * py,_,0.6 * px,0.6 * py) -- maquina
  
      elseif  carros.selecao == 3 then
              love.graphics.draw(maquina_3[1], (px_ - 300) * px, (py_) * py,_,0.6 * px,0.6 * py) -- maquina
  
      elseif  carros.selecao == 4 then
              love.graphics.draw(maquina_4[1], (px_ - 300) * px, py_ * py,_,0.6 * px,0.6 * py) -- maquina
        
      elseif  carros.selecao == 5 then -- corrigir
              love.graphics.draw(maquina_5[1], (px_ - 300) * px, py_ * py,_,0.6 * px,0.6 * py) -- maquina
        
        end 

       if fase <= 6 then
          
          if pm2y < 110 then
            
            pm2y = 110
            end
          love.graphics.draw(maquina_1[1], (pm1x - 300) * px,pm1y * py,_,0.6 * px,0.6 *  py) -- maquina
          love.graphics.draw(maquina_2[1], (pm2x - 300) * px,pm2y * py,_,0.6 * px,0.6 * py) -- maquina
          love.graphics.draw(maquina_3[1], (pm3x - 300) * px,pm3y * py,_,0.6 * px,0.6 * py) -- maquina
          love.graphics.draw(maquina_4[1], (pm4x - 300) * px,pm4y * py,_,0.6 * px,0.6 * py) -- maquina
        end
        
         if fase >= 7 then
            love.graphics.draw(maquina_5[1], (pm1x - 300) * px,pm1y * py,_,0.6 * px,0.6 * py) -- maquina
   
        end
    
      end
      
      if (botoes.b_loja == true and botoes.b_resultado == false)  then-- loja

          love.graphics.draw(objetos[12],0 * px,0 * py,_,px,py)-- loja

      --supondo quantidade de itens = 3
      if itens_compra.indice == 1 then-- motor 1
         love.graphics.draw(objetos[3],(seta_ativo_x + 290) * px,seta_ativo_y * py,_,0.5 * px,1 * py) 
         love.graphics.draw(objetos[4],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
         love.graphics.draw(objetos[62],1300 * px,500 * py,_,px,py) 
         love.graphics.draw(objetos[63],1300 * px,600 * py,_,px,py) 
         love.graphics.print(itens_compra.preco1..",00",470 * px,320 * py,_,px,py)--preço
      
        end
      
      if itens_compra.indice == 2 then -- motor 2
         love.graphics.draw(objetos[3],(seta_ativo_x + 290) * px,seta_ativo_y * py,_,0.5 * px,1 * py) 
         love.graphics.draw(objetos[14],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
         love.graphics.draw(objetos[63],1300 * px,500 * py,_,px,py) 
        love.graphics.draw(objetos[63],1300 * px,600 * py,_,px,py)
        love.graphics.print(itens_compra.preco2..",00",470 * px,320 * py,_,px,py)--preço 
        end
        
      if itens_compra.indice == 3 then-- motor 3
         love.graphics.draw(objetos[15],(seta_ativo_x + 290) * px,seta_ativo_y * py,_,0.5 * px,1 * py) 
         love.graphics.draw(objetos[14],seta_inativo_x * px,seta_inativo_y * py,_,0.5 * px,1 * py)
         love.graphics.draw(objetos[64],1300 * px,500 * py,_,px,py) 
         love.graphics.draw(objetos[64],1300 * px,600 * py,_,px,py)
         love.graphics.print(itens_compra.preco3..",00", 470 * px,320 * py,_,px,py)--preço 
        end 
     
      love.graphics.draw(objetos[56 + itens_compra.indice],200 * px,400 * py,_,px,py)
      
      if botoes.b_idioma_indice == 1 then --ingles
        love.graphics.draw(objetos[33],783 * px,10 * py,_,1.5 * px,1.5 * py)
        love.graphics.draw(objetos[45],1100 * px,330 * py,_,0.4 * px,0.4 * py)
        love.graphics.draw(objetos[42],1450 * px,950 * py,_,px,py)
        love.graphics.draw(objetos[43],50 * px,940 * py,_,px,py)
        love.graphics.draw(objetos[52],1630 * px,940 * py,_,px,py)--botão "A"
        love.graphics.draw(objetos[53],317 * px,930 * py,_,px,py)--botão "S"
        love.graphics.draw(objetos[61],900 * px,500 * py,_,px,py)
        love.graphics.draw(objetos[65],900 * px,700 * py,_,px,py)
        love.graphics.print(itens_compra.indice,1272 * px, 720 * py,_,px,py) -- nivel do motor
        
      elseif botoes.b_idioma_indice == 2 then --portugues
             love.graphics.draw(objetos[20],810 * px,10 * py,_,1.5 * px,1.5 * py)
             love.graphics.draw(objetos[44],1100 * px,330 * py,_,0.4 * px,0.4 * py)
             love.graphics.draw(objetos[40],1450 * px,950 * py,_,px,py)
             love.graphics.draw(objetos[41],50 * px,940 * py,_,px,py)
             love.graphics.draw(objetos[52],1655 * px,940 * py,_,px,py)--botão "A"
             love.graphics.draw(objetos[53],238 * px,930 * py,_,px,py)--botão "S"
             love.graphics.draw(objetos[60],900 * px,500 * py,_,px,py)
             love.graphics.draw(objetos[66],900 * px,700 * py,_,px,py)
             love.graphics.print(itens_compra.indice,1352 * px, 720 * py,_,px,py)
        
    end
         
       
       if botoes.b_loja_cp == false then
          love.graphics.print(math.floor(carros.premiacao)..",00", 1240 * px, 320 * py,_,px,py)
       
       elseif botoes.b_loja_cp == true then
              
              love.graphics.print(math.floor(carros.drecremento_premiacao)..",00", 1240 * px, 320 * py,_,px,py)
       
        end
       love.graphics.draw(objetos[46],450 * px,330 * py,_,0.4 * px,0.4 * py) --cifrão
       
     end

-- desenho da pista 
  if ((botoes.b_loja_ct == true or botoes.b_selecao_c == true) and (timer.resultado_f <= 0)) then 
    
    if botoes.b_circuito == false or timer.proxima_pista > 0 then
      
      love.graphics.draw(objetos[82],0 * px,0 * py,_,px,py) -- apresentação do próximo estagio
      love.graphics.draw(tracado[fase], (estagios.x + 20) * px, (estagios.y - 128) * py,_,0.5 * px, 0.5 * py) -- pistas
        
        if botoes.b_idioma_indice == 1 then --ingles
            love.graphics.draw(objetos[13], 1000 * px, 372 * py,_,px,py)
        if fase == 1 or fase == 2 or  fase == 5 or fase == 7 then
           
           love.graphics.draw(objetos[100], (estagios.x + 20) * px, 700 * py,_,px,py)         
          
        elseif fase == 3 or fase == 4 or fase == 6 then
              
                love.graphics.draw(objetos[101], (estagios.x + 20) * px, 700 * py,_,px,py) 
          
          end
    
      elseif botoes.b_idioma_indice == 2 then --portugues
              love.graphics.draw(objetos[2], 1000 * px, 372 * py,_,px,py)
        
        if fase == 1 or fase == 2 or  fase == 5 or fase == 7 then
           
           love.graphics.draw(objetos[98], (estagios.x + 20) * px, 700 * py,_,px,py)         
          
        elseif fase == 3 or fase == 4 or fase == 6 then
              
                love.graphics.draw(objetos[99], (estagios.x + 20) * px, 700 * py,_,px,py) 
          
          end

        end  
      aux_alin = 55 
      love.graphics.print(fase, (1150 + aux_alin * botoes.b_idioma_indice) * px , 372 * py,_,px,py)
      love.graphics.print(pista.percurso[fase],(1150 + aux_alin * botoes.b_idioma_indice) * px , 427 * py,_,px,py)
      love.graphics.print(pista.curvas[fase],(1150 + aux_alin * botoes.b_idioma_indice) * px , 472 * py,_,px,py)
      love.graphics.draw(objetos[81],(1200 + aux_alin * botoes.b_idioma_indice) * px , 422 * py,_,px,py)  
      end
    
  if botoes.b_circuito == true and botoes.b_loja == false and timer.proxima_pista == 0 and
    (botoes.b_resultado == false or maquina_1.chegada == false or maquina_2.chegada == false or maquina_3.chegada == false or maquina_4.chegada == false) then
   
  if fase == 1 then-- fundo circuito
    love.graphics.draw(pista[8], (pista.x - 700) * px, (pista.y - 500) * py,_,6 * px,6 * py)
  
  elseif fase == 2 then
        love.graphics.draw(pista[9], (pista.x - 700) * px, (pista.y - 500) * py,_,6 * px,6 * py)
  
  elseif fase == 3 then
        love.graphics.draw(pista[10], (pista.x - 700) * px, (pista.y - 800) * py,_,6 * px,6 * py)
  
  elseif fase == 4 then
        love.graphics.draw(pista[11], (pista.x - 700) * px, (pista.y - 500) * py,_,6 * px,6 * py)
  
  elseif fase == 5 then
        love.graphics.draw(pista[12], (pista.x - 700) * px, (pista.y - 500) * py,_,6 * px,6 * py)
  
  elseif fase == 6 then
        love.graphics.draw(pista[13], (pista.x - 1000) * px, (pista.y - 800) * py,_,6 * px,6 * py)
  
  elseif fase == 7 then
        love.graphics.draw(pista[14], (pista.x - 600) * px, (pista.y - 1100) * py,_,6 * px,6 * py)
  
  end
  
  love.graphics.draw(pista[fase], pista.x * px, pista.y * py,_,7 * px,7 * py)-- pista do circuito
   
  if fase == 1 then-- circuito
    love.graphics.draw(limitador1[1], limitador1.x * px,limitador1.y * py,_,px,py)-- estagio 1
    love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 578) * py,- 1.57,0.38 * py,0.2 * px)-- estagio 1
    love.graphics.draw(objetos[77], (pista.x + 1000) * px, (pista.y + 2800) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
    love.graphics.draw(objetos[77], (pista.x + 7250) * px, (pista.y + 2800) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
    love.graphics.draw(objetos[80], (pista.x + 4000) * px, (pista.y + 2800) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões
  
  for y_ = 1, 5, 1 do  -- baner vertical esq
  love.graphics.draw(objetos[79], (pista.x + 900) * px, ((pista.y + 400) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
 
  for y_ = 1, 5, 1 do  -- baner vetical direita
  love.graphics.draw(objetos[79], (pista.x + 7150) * px, ((pista.y + 400) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 13, 1 do  -- baner horizontal acima
  love.graphics.draw(objetos[79], ((pista.x + 850) + (x_* 450)) * px, (pista.y + 800) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 5, 1 do  -- baner horizontal abaixo
  love.graphics.draw(objetos[79],((pista.x + 1200) + (x_* 450)) * px, (pista.y + 2800) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 5, 1 do  -- baner horizontal abaixo
  love.graphics.draw(objetos[79], ((pista.x + 4200) + (x_* 450)) * px, (pista.y + 2800) * py,_,0.5 * px,0.5 * py)
    end 

  love.graphics.draw(objetos[5], seta.x1 * px,seta.y1 * py,seta.r5, 0.5 * px, 0.5 * py)-- estagio 1
  love.graphics.draw(objetos[5], seta.x2 * px,seta.y2 * py, seta.r2, 0.5 * px, 0.5 * py)-- estagio 1
  love.graphics.draw(objetos[5], seta.x3 * px,seta.y3 * py, seta.r3, 0.5 * px, 0.5 * py )-- estagio 1
  love.graphics.draw(objetos[5], seta.x4 * px,seta.y4 * py, seta.r4, 0.5 * px, 0.5 * py )-- estagio 1
  
    end

  if fase == 2 then-- circuito
  love.graphics.draw(limitador6[6], limitador6.x * px,limitador6.y * py,_,px,py)-- estagio 2
  love.graphics.draw(limitador7[7], limitador7.x * px,limitador7.y * py,_,px,py)-- estagio 2
  love.graphics.draw(limitador16[16], limitador16.x * px,(limitador16.y + 600) * py,_,0.83 * px, 0.658 * py)-- estagio 2
  love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 717) * py, - 1.57,0.324 * py, 0.2 * px)-- estagio 
  love.graphics.draw(objetos[5], seta.x5 * px,seta.y5 * py, seta.r5, 0.5 * px, 0.5 * py)-- estagio 2
  love.graphics.draw(objetos[5], seta.x6 * px,seta.y6 * py, seta.r6, 0.5 * px, 0.5 * py)-- estagio 2
  love.graphics.draw(objetos[5], seta.x7 * px,seta.y7 * py, seta.r7, 0.5 * px, 0.5 * py)-- estagio 2
  love.graphics.draw(objetos[5], seta.x8 * px,seta.y8 * py, seta.r8, 0.5 * px, 0.5 * py )-- estagio 2
  love.graphics.draw(objetos[6], seta.x9 * px,seta.y9 * py, seta.r9, 0.5 * px, 0.5 * py )-- estagio 2
  love.graphics.draw(objetos[5], seta.x10 * px,seta.y10 * py, seta.r10, 0.5 * px, 0.5 * py)-- estagio 2
  love.graphics.draw(objetos[5], seta.x11 * px,seta.y11 * py, seta.r11, 0.5 * px, 0.5 * py)-- estagio 2

   for y_ = 1, 5, 1 do -- vertical esq
      love.graphics.draw(objetos[79], (pista.x + 1200) * px, ((pista.y + 450) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
  
    for y_ = 1, 5, 1 do -- vertical esq arvore
        love.graphics.draw(objetos[107], (pista.x + 3900) * px, ((pista.y + 450) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
      end
  
     for y_ = 1, 3, 1 do -- vertical esq arvore
        love.graphics.draw(objetos[107], (pista.x + 4750) * px,((pista.y - 150) + (y_ * 300)) * py,_,0.5 * px,0.5 * py)
      end
  
   for y_ = 1, 3, 1 do  -- baner vetical direita
      love.graphics.draw(objetos[79],(pista.x + 7230) * px,((pista.y + 1650) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
      end
  
  for x_ = 1, 5, 1 do  -- baner horizontal acima
      love.graphics.draw(objetos[79],((pista.x + 1200) + (x_* 450)) * px, (pista.y + 850) * py,_,0.5 * px,0.5 * py)
    end
  
   for x_ = 1, 8, 1 do  -- baner horizontal acima
      love.graphics.draw(objetos[79], ((pista.x + 4300) + (x_* 450)) * px, (pista.y + 1090) * py,_,0.5 * px,0.5 * py)
    end
  
   for x_ = 1, 7, 1 do  -- arvore horizontal acima
      love.graphics.draw(objetos[107],((pista.x + 3800) + (x_* 450)) * px,(pista.y + 1890) * py,_,0.5 * px,0.5 * py)
    end
  
   for x_ = 1, 5, 1 do  -- arvore horizontal abaixo
      love.graphics.draw(objetos[107],((pista.x + 4600) + (x_* 450)) * px,(pista.y + 2840) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 6, 1 do  -- arvore horizontal abaixo
    love.graphics.draw(objetos[107],((pista.x + 1000) + (x_* 450)) * px, (pista.y + 2840) * py,_,0.5 * px,0.5 * py)
    end
    love.graphics.draw(objetos[77], (pista.x + 1200) * px, (pista.y + 2950) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
    love.graphics.draw(objetos[77], (pista.x + 7150) * px,(pista.y + 2950) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
    love.graphics.draw(objetos[80], (pista.x + 4500) * px, (pista.y + 2950) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões
  
  end
  
  if fase == 3 then-- circuito
    love.graphics.draw(limitador16[16], limitador16.x * px,limitador16.y * py,_,px,py)
    love.graphics.draw(limitador17[17], limitador17.x * px,limitador17.y * py,_,px,py)
    love.graphics.draw(limitador18[18], limitador18.x * px,limitador18.y * py,_,0.96 * px,0.94 * py)
    love.graphics.draw(limitador19[19],(limitador19.x + 300) * px,(limitador19.y + 120) * py,_,0.892 * px,0.881 * py)
    love.graphics.draw(objetos[1],(identificadores.x5) * px,(identificadores.y5 + 773) * py, - 1.57,0.3 * py, 0.2 * px)-- estagio
    love.graphics.draw(objetos[5], seta.x12 * px,seta.y12 * py, seta.r12, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[5], seta.x13 * px,seta.y13 * py, seta.r13, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[6], seta.x14 * px,seta.y14 * py, seta.r14, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[5], seta.x15 * px,seta.y15 * py, seta.r15, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[5], seta.x16 * px,seta.y16 * py, seta.r16, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[5], seta.x17 * px,seta.y17 * py, seta.r17, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[6], seta.x18 * px,seta.y18 * py, seta.r18, 0.5 * px, 0.5 * py)-- estagio 2
    love.graphics.draw(objetos[5], seta.x19 * px,seta.y19 * py, seta.r19, 0.5 * px, 0.5 * py)-- estagio 2
  
  for y_ = 1, 4, 1 do --bane vertical
    love.graphics.draw(objetos[79],(pista.x + 700) * px,((pista.y + 1100) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
   
  for y_ = 1, 4, 1 do --cactus vertical
    love.graphics.draw(objetos[108],(pista.x + 3250) * px,((pista.y + 525) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end
   
  for y_ = 1, 4, 1 do --cactus vertical 2
    love.graphics.draw(objetos[108],(pista.x + 2450) * px,((pista.y - 50) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end
   
  for y_ = 1, 4, 1 do --cactus vertical 3
    love.graphics.draw(objetos[108],(pista.x + 4900) * px,((pista.y + 2300) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end
   
  for y_ = 1, 4, 1 do --cactus vertical 4
    love.graphics.draw(objetos[108],(pista.x + 5675) * px,((pista.y + 2850) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end
   
  for y_ = 1, 4, 1 do --baner vertical 2
    love.graphics.draw(objetos[79],(pista.x + 7200) * py,((pista.y + 200) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
   
  for x_ = 1, 8, 1 do  -- baner horizontal abaixo
    love.graphics.draw(objetos[79],((pista.x + 700) + (x_* 450)) * px,(pista.y + 3120) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 4, 1 do  -- baner horizontal abcima 1
    love.graphics.draw(objetos[79],((pista.x + 700) + (x_* 450)) * px,(pista.y + 1520) * py,_,0.5 * px,0.5 * py)
  end 

  for x_ = 1, 11, 1 do  -- cactus horizontal abcima 1
    love.graphics.draw(objetos[108],((pista.x + 50) + (x_* 200)) * px, (pista.y + 750) * py,_,0.3 * px,0.3 * py)
  end 

  for x_ = 1, 3, 1 do  -- cactus horizontal abcima 2
    love.graphics.draw(objetos[108],((pista.x + 5800) + (x_* 200)) * px,(pista.y + 2950) * py,_,0.3 * px,0.3 * py)
  end 

  for x_ = 1, 5, 1 do  -- cactus horizontal abcima 2
    love.graphics.draw(objetos[108],((pista.x + 7000) + (x_* 200)) * px,(pista.y + 2950) * py,_,0.3 * px,0.3 * py)
  end 

  for x_ = 1, 5, 1 do  -- baner horizontal abcima 2
    love.graphics.draw(objetos[79],((pista.x + 4700) + (x_* 450)) * px,(pista.y + 2220) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 8, 1 do  -- baner horizontal abcima 3
    love.graphics.draw(objetos[79],((pista.x + 2800) + (x_* 485)) * px,(pista.y + 600) * py,_,0.5 * px,0.5 * py)
    end 
 
  love.graphics.draw(objetos[77],(pista.x + 700) * px,(pista.y + 3070) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[77],(pista.x + 5700) * px,(pista.y + 2900) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[80],(pista.x + 6700) * px,(pista.y + 2900) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões

end

  if fase == 4 then-- circuito
  love.graphics.draw(limitador20[20], limitador20.x * px,limitador20.y * py,_,px,py)
  love.graphics.draw(limitador21[21], limitador21.x * px,limitador21.y * py,_,px,0.85 * py)
  love.graphics.draw(limitador22[22], limitador22.x * px,limitador22.y * py,_,px,py)
  love.graphics.draw(limitador23[23], (limitador23.x + 350) * px,(limitador23.y + 200) * py,_,0.874 * px,0.801 * py)
  love.graphics.draw(limitador24[24], limitador24.x * px,limitador24.y * py ,_,0.98 * px,1 * py)
  love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 767) * py, - 1.57,0.4 * py, 0.2 * px)-- estagio
  love.graphics.draw(objetos[5], seta.x20 * px,seta.y20 * py, seta.r20, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x21 * px,seta.y21 * py, seta.r21, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x22 * px,seta.y22 * py, seta.r22, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x23 * px,seta.y23 * py, seta.r23, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x24 * px,seta.y24 * py, seta.r24, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x25 * px,seta.y25 * py, seta.r25, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x26 * px,seta.y26 * py, seta.r26, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x27 * px,seta.y27 * py, seta.r27, 0.5 * px, 0.5 * py )
  
  for y_ = 1, 4, 1 do -- vertical 1
    love.graphics.draw(objetos[79],(pista.x + 700) * px,((pista.y + 1000) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

   for y_ = 1, 4, 1 do -- cactus vertical 1
      love.graphics.draw(objetos[108],(pista.x + 2350) * px,((pista.y - 125) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end
  
  for y_ = 1, 7, 1 do -- cactus vertical 2
    love.graphics.draw(objetos[108],(pista.x + 3500) * px,((pista.y + 1200) + (y_ * 200)) * py,_,0.3 * px,0.3 * py)
    end

  for y_ = 1, 6, 1 do -- vertical 2
    love.graphics.draw(objetos[79],(pista.x + 4300) * px,((pista.y - 340) + (y_ * 370)) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 15, 1 do  -- baner horizontal abaixo
    love.graphics.draw(objetos[79],((pista.x + 220) + (x_* 450)) * px,(pista.y + 3040) * py,_,0.5 * px,0.5 * py)
    end 
  
  for x_ = 1, 4, 1 do  -- baner horizontal acima
    love.graphics.draw(objetos[79],((pista.x ) + (x_* 450)) * px, (pista.y + 700) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 10, 1 do  -- cactus horizontal acima
    love.graphics.draw(objetos[108],((pista.x + 900 ) + (x_* 200)) * px,(pista.y + 1400) * py,_,0.3 * px,0.3 * py)
    end
  
  for x_ = 1, 8, 1 do  -- baner horizontal acima 2
    love.graphics.draw(objetos[79],((pista.x + 4300) + (x_* 450)) * px,(pista.y + 1900) * py,_,0.5 * px,0.5 * py)
    end
  
    love.graphics.draw(objetos[77],(pista.x + 7500) * px,(pista.y + 3000) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
    love.graphics.draw(objetos[80],(pista.x + 3100) * px,(pista.y + 900) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões
  end

  if fase == 5 then-- circuito
     love.graphics.draw(limitador2[2], limitador2.x * px,limitador2.y * py,_,px,py)-- estagio 2
     love.graphics.draw(limitador3[3], limitador3.x * px,limitador3.y * py,_,px,py)-- estagio 2
     love.graphics.draw(limitador4[4], limitador4.x * px,limitador4.y * py,_,px,py)-- estagio 2
     love.graphics.draw(limitador5[5], limitador5.x * px,limitador5.y * py,_,px,py)-- estagio 2
     love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 606) * py, - 1.57,0.38 * py, 0.2 * px)-- estagio
     love.graphics.draw(objetos[5], seta.x28 * px,seta.y28 * py, seta.r28, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[5], seta.x29 * px,seta.y29 * py, seta.r29, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[5], seta.x30 * px,seta.y30 * py, seta.r30, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[6], seta.x31 * px,seta.y31 * py, seta.r31, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[6], seta.x32 * px,seta.y32 * py, seta.r32, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[5], seta.x33 * px,seta.y33 * py, seta.r33, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[5], seta.x34 * px,seta.y34 * py, seta.r34, 0.5 * px, 0.5 * py)
     love.graphics.draw(objetos[5], seta.x35 * px,seta.y35 * py, seta.r35, 0.5 * px, 0.5 * py)

  for y_ = 1, 5, 1 do  -- baner
    love.graphics.draw(objetos[79],(pista.x + 750) * px,((pista.y + 500) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 5, 1 do  -- baner vertical 2
    love.graphics.draw(objetos[79],(pista.x + 5500) * px,((pista.y + 500) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
  
  for y_ = 1, 5, 1 do  -- baner vertical 3
    love.graphics.draw(objetos[79],(pista.x + 7150) * px,((pista.y + 500) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
  
  for y_ = 1, 5, 1 do  -- baner vertical 4
    love.graphics.draw(objetos[79],(pista.x + 2450) * px,((pista.y + 500) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 4, 1 do  -- baner horizontal acima 1
    love.graphics.draw(objetos[79],((pista.x + 850) + (x_* 400)) * px,(pista.y + 900) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 4, 1 do  -- baner horizontal acima 2
    love.graphics.draw(objetos[79], ((pista.x + 5550) + (x_* 400)) * px, (pista.y + 900) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 4, 1 do  -- baner horizontal abaixo
    love.graphics.draw(objetos[79],((pista.x + 600) + (x_* 450)) *px,(pista.y + 2840) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 4, 1 do  -- baner horizontal abaixo 2
    love.graphics.draw(objetos[79],((pista.x + 5050) + (x_* 450)) * px,(pista.y + 2840) * py,_,0.5 * px,0.5 * py)
    end 
  
  for y_ = 1 , 4, 1 do -- casa
    love.graphics.draw(objetos[72],(pista.x + 3650) * px,((pista.y + 100) + (y_ * 400)) * py,_,0.5 * px,1 * py)
    end
  
  for y_ = 1 , 4, 1 do-- casa
    love.graphics.draw(objetos[72],(pista.x + 4450) * px,((pista.y + 100) + (y_ * 400)) * py,_,0.5 * px,1 * py)
    end
 
  love.graphics.draw(objetos[77],(pista.x + 800) * px,(pista.y + 2800) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[77], (pista.x + 7250) * px,(pista.y + 2800) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
 
end

  if fase == 6 then-- circuito
  
  love.graphics.draw(limitador25[25], limitador25.x * px,limitador25.y * py,_,px,py)
  love.graphics.draw(limitador26[26], limitador26.x * px,limitador26.y * py,_,px,py)
  love.graphics.draw(limitador27[27], (limitador27.x + 100) * px,(limitador27.y + 100) * py,_,0.96*px,0.9 *py)
  love.graphics.draw(limitador28[28], limitador28.x * px,(limitador28.y + 100) * py,_,0.97 * px,0.9 * py)
  love.graphics.draw(limitador29[29], (limitador29.x + 1300) * px,limitador29.y * py,_,0.48 *px,0.92 *py)
  love.graphics.draw(limitador30[30], limitador30.x * px,limitador30.y * py,_,0.97 * px,0.9 * py)
  love.graphics.draw(limitador31[31], limitador31.x * px,limitador31.y * py,_,px,py)
   
  love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 796) * py,- 1.57,0.33 * py, 0.2 * px)-- estagio
  love.graphics.draw(objetos[6], seta.x37 * px,seta.y37 * py, seta.r37, 0.5 * px, 0.5 *py)
  love.graphics.draw(objetos[5], seta.x38 * px,seta.y38 * py, seta.r38, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x39 * px,seta.y39 * py, seta.r39, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x40 * px,seta.y40 * py, seta.r40, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x41 * px,seta.y41 * py, seta.r41, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x42 * px,seta.y42 * py, seta.r42, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x43 * px,seta.y43 * py, seta.r43, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x44 * px,seta.y44 * py, seta.r44, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x45 * px,seta.y45 * py, seta.r45, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x46 * px,seta.y46 * py, seta.r46, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x47 * px,seta.y47 * py, seta.r47, 0.5 * px, 0.5 * py)
  
   for y_ = 1, 2, 1 do  -- baner vertical
    love.graphics.draw(objetos[79],(pista.x + 650) * px,((pista.y + 1200) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- arvore vertical
    love.graphics.draw(objetos[107],(pista.x + 1050) * px,((pista.y + 2700) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- arvore vertical 2
    love.graphics.draw(objetos[107],(pista.x + 1900) * px,((pista.y + 1950) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end
  
  for y_ = 1, 2, 1 do  -- arvore vertical 3
    love.graphics.draw(objetos[107],(pista.x + 6000) * px,((pista.y + 2600) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- arvore vertical 4
    love.graphics.draw(objetos[107],(pista.x + 2200) * px,((pista.y - 250) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- arvore vertical 5
    love.graphics.draw(objetos[107],(pista.x + 6000) * px,((pista.y - 250) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- arvore vertical 6
    love.graphics.draw(objetos[107],(pista.x + 5100) * px,((pista.y + 1950) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 2, 1 do  -- baner vertical 2
    love.graphics.draw(objetos[79],(pista.x + 7350) * px,((pista.y + 1200) + (y_ * 400)) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 5, 1 do  -- baner horizontal
    love.graphics.draw(objetos[79],((pista.x - 200) + (x_* 450)) * px,(pista.y + 820) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 4, 1 do  -- baner horizontal
    love.graphics.draw(objetos[79],((pista.x + 650) + (x_* 450)) * px,(pista.y + 1600) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 4, 1 do  -- arvore horizontal
    love.graphics.draw(objetos[107],((pista.x + 2550) + (x_* 625)) * px,(pista.y + 620) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 5, 1 do  -- baner horizontal 2
    love.graphics.draw(objetos[79],((pista.x + 5550) + (x_* 450)) * px,(pista.y + 820) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 4, 1 do  -- baner horizontal 4
    love.graphics.draw(objetos[79],((pista.x + 5150) + (x_* 450)) * px,(pista.y + 1600) * py,_,0.5 * px,0.5 * py)
    end

   for x_ = 1, 3, 1 do  -- baner horizontal 5
    love.graphics.draw(objetos[79],((pista.x + 5800) + (x_* 450)) * px,(pista.y + 2950) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 5, 1 do  -- arvore horizontal 2
    love.graphics.draw(objetos[107],((pista.x + 5050) + (x_* 400)) * px,(pista.y + 2025) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 5, 1 do  -- baner horizontal 3
    love.graphics.draw(objetos[79],((pista.x + 2630) + (x_* 450)) * px,(pista.y + 3110) * py,_,0.5 * px,0.5 * py)
    end 

  love.graphics.draw(objetos[77], (pista.x + 1900) * px,(pista.y + 3000) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[77], (pista.x + 8050) * px,(pista.y + 2950) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[80], (pista.x + 4000) * px,(pista.y + 650) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões

  end

  if fase == 7 then -- circuito
  love.graphics.draw(limitador8[8], limitador8.x * px, limitador8.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador9[9], limitador9.x * px, limitador9.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador10[10], limitador10.x * px, limitador10.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador11[11], limitador11.x * px, limitador11.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador12[12], limitador12.x * px, limitador12.y * py,_,0.96 * px,1 * py)--estagio 4
  love.graphics.draw(limitador13[13], limitador13.x * px, limitador13.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador14[14], limitador14.x * px, limitador14.y * py,_,px,py)--estagio 4
  love.graphics.draw(limitador15[15], limitador15.x * px, limitador15.y * py,_,px,py)--estagio 4
  love.graphics.draw(objetos[1], identificadores.x5 * px,(identificadores.y5 + 801) * py, - 1.57,0.26 * py, 0.2 * px)-- estagio
  love.graphics.draw(objetos[5], seta.x48 * px,seta.y48 * py, seta.r48, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x49 * px,seta.y49 * py, seta.r49, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x50 * px,seta.y50 * py, seta.r50, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x51 * px,seta.y51 * py, seta.r51, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x52 * px,seta.y52 * py, seta.r52, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x53 * px,seta.y53 * py, seta.r53, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x54 * px,seta.y54 * py, seta.r54, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x55 * px,seta.y55 * py, seta.r55, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x56 * px,seta.y56 * py, seta.r56, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x57 * px,seta.y57 * py, seta.r57, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[6], seta.x58 * px,seta.y58 * py, seta.r58, 0.5 * px, 0.5 * py)
  love.graphics.draw(objetos[5], seta.x59 * px,seta.y59 * py, seta.r59, 0.5 * px, 0.5 * py)
  

   for y_ = 1, 5, 1 do  -- baner vertical 1
    love.graphics.draw(objetos[79],(pista.x + 600) * px,((pista.y + 150) + (y_ * 510)) * py,_,0.5 * px,0.5 * py)
    end

   for y_ = 1, 2, 1 do  --arvore  vertical 1
    love.graphics.draw(objetos[106],(pista.x + 2300) * px,((pista.y + 150) + (y_ * 510)) * py,_,0.5 * px,0.5 * py)
    end
  
   for y_ = 1, 2, 1 do  --arvore  vertical 3
    love.graphics.draw(objetos[106],(pista.x + 3500) * px,((pista.y + 1150) + (y_ * 510)) * py,_,0.5 * px,0.5 * py)
    end

   for y_ = 1, 4, 1 do  --arvore  vertical 4
    love.graphics.draw(objetos[106],(pista.x + 6975) * px,((pista.y + 100) + (y_ * 510)) * py,_,0.5 * px,0.5 * py)
    end
  
  for x_ = 1, 3, 1 do  -- arvore horizontal 1
    love.graphics.draw(objetos[106],((pista.x + 2850) + (x_* 450)) * px, (pista.y + 750) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 3, 1 do  -- arvore horizontal 2
    love.graphics.draw(objetos[106],((pista.x + 4350) + (x_* 450)) * px,(pista.y + 1800) * py,_,0.5 * px,0.5 * py)
    end 

  for y_ = 1, 3, 1 do  -- baner vertical 2
    love.graphics.draw(objetos[79],(pista.x + 6000) * px,((pista.y + 300) + (y_ * 500)) * py,_,0.5 * px,0.5 * py)
    end

  for y_ = 1, 5, 1 do  -- baner vertical 3
    love.graphics.draw(objetos[79],(pista.x + 7400) * px,((pista.y + 150) + (y_ * 450)) * py,_,0.5 * px,0.5 * py)
    end

  for x_ = 1, 9, 1 do  -- baner horizontal abaixo
    love.graphics.draw(objetos[79],((pista.x + 150) + (x_* 450)) * px,(pista.y + 3180) * py,_,0.5 * px,0.5 * py)
    end 

  for x_ = 1, 3, 1 do  -- baner horizontal acima
    love.graphics.draw(objetos[79],((pista.x + 600) + (x_* 450)) * px,(pista.y + 650) * py,_,0.5 * px,0.5 * py)
    end 

  love.graphics.draw(objetos[77], (pista.x + 1000) * px,(pista.y + 2800) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[77], (pista.x + 7250) * px,(pista.y + 3200) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[80], (pista.x + 4000) * px,(pista.y + 2800) * py,_,0.4 * px,0.4 * py)-- cavalho caminhões
  love.graphics.draw(objetos[71], (pista.x + 5550) * px,(pista.y+ 3200) * py,_,0.7 * px,1 * py)-- casa
  love.graphics.draw(objetos[72], (pista.x + 6150) * px,(pista.y+ 3200) * py,_,0.7 * px,1 * py)-- casa
  for y_ = 1 , 3, 1 do-- casa
    love.graphics.draw(objetos[71],(pista.x + 4450) * px,((pista.y + 500) + (y_ * 400)) * py,_,0.5 * px,1 * py)
    end

   for y_ = 1 , 2, 1 do-- casa
    love.graphics.draw(objetos[71],(pista.x + 3150) * px,((pista.y- 300) + (y_ * 400)) * py,_,0.5 * px,1 * py)
    end

end

  --player

  if missil.gatilho == true and missil.esplosao == false then
    love.graphics.draw(missil[2], missil.xp1_ * px, missil.yp1_ * py,missil.radianos, px,py)-- disparo do player
  end

if mina.ativo == true and mina.gatilho == true then--player
  love.graphics.draw(mina[2], mina.xp1_ * px , mina.yp1_ * py,_,px,py)--item(efeito)
    end

 if (armadilha.ativo == true and armadilha.gatilho == true) and 
    (maquina_1.armadilha == false and maquina_2.armadilha == false and maquina_3.armadilha == false and maquina_4.armadilha == false) then
    love.graphics.draw(armadilha[2], armadilha.xp1_ * px , armadilha.yp1_ * py,_,px,py)--player
  end
  
--maquinas
  if  missil.gatilho_m  == true  then
      love.graphics.draw(missil[missil.vetor_m],(missil.xm1_ + 15) * px,(missil.ym1_ + 8) * py,_,px,py)-- disparo da maquina
    end
  
  if fase <= 6 then
  
  if mina.ativo_maquina == true  then--maquina
     love.graphics.draw(mina[2], mina.xm1_ * px, mina.ym1_ * py,_,px,py)--item(efeito) 
    end

   if armadilha.ativo_maquina == true and timer.trap_player <= 0 then
      love.graphics.draw(armadilha[2], armadilha.xm1_ * px, armadilha.ym1_ * py,_,px,py)--maquina
    end
  
  end
  -- escudo fica em cima do carro
  if fase <= 7  then-- circuito
  --externo  
  love.graphics.draw(muro1[1], muro1.x * px, (muro1.y - 4) * py,_,1 * px,0.456 * py)--fase do circuito
  love.graphics.draw(muro2[2], muro2.x * px, (muro2.y + 7) * py,_,1 * px,0.456 * py)--fase do circuito
  love.graphics.draw(muro3[3], muro3.x * px, muro3.y * py,_,0.7 * px,0.456 * py)--fase do circuito
  love.graphics.draw(muro4[4], muro4.x * px, muro4.y * py,_,0.7 * px,0.456 * py)--fase do circuito
  love.graphics.draw(objetos[77], (muro1.x - 100) * px, (muro1.y + 50) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  love.graphics.draw(objetos[77], (muro2.x - 100) * px, (muro2.y - 150) * py,_,0.35 * px,0.35 * py)--caminhão guindaste
  for y = 1, 5 , 1 do  
    love.graphics.draw(objetos[78],(muro4.x + 400) * px,((muro4.y) + (y * 400)) * py,_,0.27 * px,0.3 * py)-- jeep
    end
 
  --arquibancada
  for x = muro2.x + 200, muro4.x - 800, 800 do
    love.graphics.draw(objetos[73], x * px, (muro2.y - 80) * py,_,px,py)-- arquibancada acima
    end
  
  for x = muro2.x + 200, muro4.x - 800, 800 do
    love.graphics.draw(objetos[74], x * px, (muro1.y + 60) * py,_,px,py)-- arquibancada abaixo
    end
  
  for x = muro3.y + 300, muro1.y - 800, 800 do
    love.graphics.draw(objetos[75], (muro3.x - 120) * px  , x * py,_,px,py)-- arquibancada esquerda
    end
  
  for x = muro4.y + 300, muro1.y - 800, 800 do
    love.graphics.draw(objetos[76], (muro4.x + 80) * px , x * py,_,px,py)-- arquibancada direita
    end
  if math.floor(timer.largada) <= 12 then
  love.graphics.draw(objetos[109],(carros.x - 5) * px,(carros.y - 5) * py,_,0.55 * px,0.55 * py)
    end
  if carros.selecao == 1 then -- carro do player
    
    love.graphics.draw(carros[carros.frame],carros.x * px, carros.y * py,_,0.6 * px,0.6 * py)

    elseif  carros.selecao == 2 then
            love.graphics.draw(carros_2[carros.frame],carros.x * px,carros.y * py,_,0.6 * px,0.6 * py)
  
  elseif  carros.selecao == 3 then
          love.graphics.draw(carros_3[carros.frame],carros.x * px, carros.y * py,_,0.6 * px,0.6 * py)
  
  elseif  carros.selecao == 4 then
          love.graphics.draw(carros_4[carros.frame],carros.x * px, carros.y * py,_,0.6 * px,0.6 * py)
  
  elseif  carros.selecao == 5 and botoes.libera_super_carro == true then
          love.graphics.draw(carros_5[carros.frame],carros.x * px, carros.y * py,_,0.6 * px,0.6 * py)
  
  end

  if mina.explosao == true or missil.esplosao_m == true then -- efeito de explosao

    love.graphics.draw(explosao[math.floor(timer.explosao)], carros.x * px , carros.y * py,_,px,py)
  
    end
  
  if escudo.ativo == true and escudo.gatilho == true then
    love.graphics.draw(escudo[2], (escudo.xp1_ - 75) * px , (escudo.yp1_ - 50) * py,_,px,py)--item sendo usado no player
    end
  
  if timer.trap_player > 0 and timer.trap_player ~= 0 then
    
    love.graphics.draw(armadilha[3],(carros.x - 75) * px, (carros.y - 50) * py,_,px,py)-- player preso
    
    end
  
  --explosão
   love.graphics.draw(maquina_1[maquina_1.frame], maquina_1.x * px, maquina_1.y * py,_,0.6 * px,0.6 * py) -- maquina
   if maquina_1.explosao == true then -- efeito de explosao
      love.graphics.draw(explosao[math.floor(timer.explosao)], maquina_1.x * px , maquina_1.y * py,_,px,py)
    end
  if fase <= 6 then
    love.graphics.draw(maquina_2[maquina_2.frame], maquina_2.x * px, maquina_2.y * py,_,0.6 * px,0.6 * py) -- maquina
  if maquina_2.explosao == true then -- efeito de explosao
    love.graphics.draw(explosao[math.floor(timer.explosao)], maquina_2.x * px, maquina_2.y * py,_,px,py)
  end

  love.graphics.draw(maquina_3[maquina_3.frame], maquina_3.x * px, maquina_3.y * py,_,0.6 * px,0.6 * py) -- maquina
  if maquina_3.explosao == true then -- efeito de explosao
    love.graphics.draw(explosao[math.floor(timer.explosao)], maquina_3.x * px , maquina_3.y * py,_,px,py)
  end
  
    love.graphics.draw(maquina_4[maquina_4.frame], maquina_4.x * px, maquina_4.y * py,_,0.6 * px,0.6 * py) -- maquina
    if maquina_4.explosao == true then -- efeito de explosao
      love.graphics.draw(explosao[math.floor(timer.explosao)], maquina_4.x * px, maquina_4.y * py,_,px,py)
    end
  end
  
  if fase == 7 then
    love.graphics.draw(maquina_5[maquina_1.frame], maquina_1.x * px, maquina_1.y * py,_,0.6 * px,0.6 * py) -- maquina
   if maquina_1.explosao == true then -- efeito de explosao
      love.graphics.draw(explosao[math.floor(timer.explosao)], maquina_1.x * px , maquina_1.y * py,_,px,py)
    end
  end
  --armadilha
   if maquina_1.armadilha == true and armadilha.gatilho == true then
     
     love.graphics.draw(armadilha[3],(maquina_1.x - 75) * px,(maquina_1.y - 50) * py,_,px,py)--maquina
    
      end
  
  if fase <= 6 then
  
  if maquina_2.armadilha == true and armadilha.gatilho == true then
     
     love.graphics.draw(armadilha[3],(maquina_2.x - 75) * px, (maquina_2.y - 50) * py,_,px,py)--maquina
    
    end
  
  if maquina_3.armadilha == true and armadilha.gatilho == true then
     
     love.graphics.draw(armadilha[3],(maquina_3.x - 75) * px,(maquina_3.y - 50) * py,_,px,py)--maquina
    
    end
  
  if maquina_4.armadilha == true and armadilha.gatilho == true then
     
     love.graphics.draw(armadilha[3],(maquina_4.x - 75) * px,(maquina_4.y - 50) * py,_,px,py)--maquina
    
    end
  end
  
  
  if fase <= 6 then
  if escudo.ativo_maquina == true then -- escudo da maquina
    love.graphics.draw(escudo[2],(escudo.xm1_ - 75) * px,(escudo.ym1_ - 50) * py,_,px,py)--item
    end
  end

end
 
  --itens ativos e inativos no display
 if missil.ativo == false then
    love.graphics.draw(missil[1],120 * px,10 * py,_,0.5 * px,0.5 * py)
 
  elseif missil.ativo == true then
        love.graphics.draw(missil[0],120 * px,10 * py,_,0.5 * px,0.5 * py)
 
 end
 
 if mina.ativo_player == false then
    love.graphics.draw(mina[1],160 * px,10 * py,_,0.5 * px,0.5 * py)
  elseif mina.ativo_player == true then
        love.graphics.draw(mina[2],160 * px,10 * py,_,0.5 * px,0.5 * py)  
 end
 
 if armadilha.ativo_player == false then
    love.graphics.draw(armadilha[1],210 * px,10 * py,_,0.5 * px,0.5 * py)
  elseif armadilha.ativo_player == true then
        love.graphics.draw(armadilha[2],210 * px,10 * py,_,0.5 * px,0.5 * py)
 
 end
 
 if escudo.ativo_player == false then
    love.graphics.draw(escudo[0],260 * px,10 * py,_,0.5 * px,0.5 * py)
    elseif escudo.ativo_player == true then
          love.graphics.draw(escudo[1],260 * px,10 * py,_,0.5 * px,0.5 * py)
 
 end
 
 love.graphics.draw(objetos[49],455 * px,10 * py,_,0.5 * px,0.5 * py)
 love.graphics.draw(objetos[47],755 * px,10 * py,_,0.5 * px,0.5 * py)
 love.graphics.setFont(speed_time)
 love.graphics.print(math.floor(aceleracao.carro1/ 4), 835 * px, 10 * py,_,px,py)
 if math.floor(timer.largada) >= 11 then
 love.graphics.print(math.floor(timer.largada  - 11),520 * px, 10 * py,_,px,py)
 end
 love.graphics.draw(objetos[48],885 * px,10 * py,_,0.2 * px,0.2 * py)
 love.graphics.draw(objetos[50],10 * px,10 * py,_,0.5 * px,0.5 * py)
 if identificadores.volta + 1 <= 4 then
 love.graphics.print(tostring(identificadores.volta + 1), 60 * px, 10 * py,_,px,py)
 
elseif (identificadores.volta + 1) >= 5 then

        love.graphics.draw(objetos[111],60 * px,10 * py,_,0.3 * px,0.5 * py)
 end
 

if math.floor(timer.largada) >= 9 and math.floor(timer.largada) <= 11 then -- tempo para largada

   love.graphics.draw(objetos[83 + (math.floor(timer.largada)- 9)], 814 * px, 100 * py,_,px,py)

end

end-- fim condição circuito


  if timer.pause == true then
    
     if botoes.b_idioma_indice == 1 then --ingles
   
        love.graphics.draw(objetos[69], 614 * px, 193 * py,_,px,py)
        love.graphics.draw(objetos[68], 614 * px, 243 * py,_,px,py)
        
       elseif botoes.b_idioma_indice == 2 then -- portugues
              love.graphics.draw(objetos[69], 614 * px, 193 * py,_,px,py)
              love.graphics.draw(objetos[70], 614 * px, 243 * py,_,px,py)
        
      end
    
    end

end
  
   if fase == 9 then
       if botoes.b_idioma_indice == 1 then -- ingles
          love.graphics.draw(objetos[105], 0 * px, 0 * py,_,px,py)
          
          elseif botoes.b_idioma_indice == 2 then -- portugues
                 love.graphics.draw(objetos[104], 0 * px, 0 * py,_,px,py)
        end

      
      end

  end
function play_som(som, vol, pit, loop)
	som:stop()
	som:setVolume(vol)
	som:setPitch(pit)
	som:setLooping(loop)
	som:play()
end
