require "reta_curva"
require "direcao"
require "animsprite"
require "classe"

tecla = love.keyboard
audio = love.audio
gr = love.graphics
love.mouse.setVisible(true)

function love.load()
  
  --ADAPTAÇÃO PARA VARIOS TAMANHOS DE TELA
  tx = love.graphics.getWidth();
  ty = love.graphics.getHeight();
  
  px = ((tx * 100) / tx)
  px = (px / 100)
 
  py = ((ty * 100) / ty)
  py = (py / 100)
  
  
  --som
  som = {tema_musica = {}, efeito = {},  efeito2 = {}, motor = {}}
  som.ativo = 0 
    for init = 0, 3, 1 do
      som.tema_musica[init] = audio.newSource("snd/game-music/musica"..init..".mp3", "static") 
    end
  
    for init = 1 , 6, 1 do
      som.efeito[init] = audio.newSource("snd/game-music/efeito"..init..".mp3","static")
    end  
    for init = 4 , 8 ,1 do
      som.efeito2[init] = audio.newSource("snd/game-music/efeito"..init..".wav", "static")
    end
   
    for init = 1 , 3, 1 do
      som.motor[init] = audio.newSource("snd/game-music/CarEngine"..init..".wav", "static")
    end
    
 ----------------------------variavel de progresão do game(sistema de arquivo) 
  for line in io.lines ("save_game_perfil.txt") do  
    if tonumber(line) > 1 then
      fase_corrida_tempo = tonumber(line);
      else
      fase_corrida_tempo = 1-- variavel que controla desenho do cadiado
  
    end
  
  end 
 
  retorno_tela_modo = false
  retorno_tela_select_car = false
  modo_jogo = 1
  
  acep_retry = {}
    for init = 1, 2, 1 do
      acep_retry[init] = gr.newImage("img/acept_retry_"..init..".png")
    end
 
  marcha = 1-- variavel do cambio
  
  x_d = 3-- virar para esquerda , direita ou reta 
  tamanho_x = 0
  tamanho_y = 0
   
  faixa_reta = {}-- faixas da pista
  faixa_reta.x = 695
  faixa_reta.f1_y = 525
  faixa_reta.f2_y = 612
  faixa_reta.f2_q2_y = 551
  faixa_reta.f3_q2_y = 676
  faixa_reta.c = faixa_reta.x
  faixa_reta.c2 = faixa_reta.x
  fator_rotacao = 0 -- rotação das faixas
  deslocamento = 2-- delocamento das paixas na pista
  transicao_qudro = 0
  
    for init = 1, 3 , 1 do-- faixas da pista
      faixa_reta[init] = gr.newImage("img/faixa"..init..".png")
    end
 
  x_ob = 0.1-- variaveis de escala do objeto placa
  y_ob = 0.1
  
  x_ob_g = 0.1-- variaveis de escala do objeto galao
  y_ob_g = 0.1
  
  
  x_ob_p = 0.1
  y_ob_p = 0.1
  
  arvore_obj = 0.3-- variaveis de escala do objeto vegetação
  arvore_obj_2 = 0.3
  arvore_obj_3 = 0.3

------------------carros de teste---------------
car_teste_player = {}
car_teste_player.x = 400
car_teste_player.y = 640


car_teste_maquina = {}
car_teste_maquina.x = 600
car_teste_maquina.y = 570

----criar struct para carros----------------------------------------------------
frame_car_regular = 3
car_yaris = { constante_ap_yaris, xd_yaris = 1, yd_yaris = 1, visible_yaris = true}
car_yaris.x = 800
car_yaris.y = 570
car_yaris.celeritas = 15.50


  for init = 1, 5, 1 do
    car_yaris[init] = gr.newImage("img/yaris-preto_mt/yaris"..init..".png")
  end

car_prius = {constante_ap_prius, xd_prius = 1, yd_prius = 1,visible_prius = true}
car_prius.x = 800
car_prius.y = 570
car_prius.celeritas = 16.50

  for init = 1, 5, 1 do
    car_prius[init] = gr.newImage("img/prius/prius"..init..".png")
  end

car_camihonet = { constante_ap_camihonet, xd_camihonet = 1, yd_camihonet = 1, visible_camihonet = true}
car_camihonet.x = 800
car_camihonet.y = 570
car_camihonet.celeritas = 16.50

  for init = 1, 5, 1 do
    car_camihonet[init] = gr.newImage("img/camihonet/camihonet"..init..".png")
  end
------------------carros apenas para boot
car_avanza = { constante_ap_avanza, xd_avanza = 1, yd_avanza = 1, visible_avanza = true}
car_avanza.y = 0 
car_avanza.x = 680

  for init = 2, 4, 1 do
    car_avanza[init] = gr.newImage("img/avanza/avanza"..init..".png")
  end

car_yaris_sedan = { constante_ap_yaris_sedan, xd_yaris_sedan = 1, yd_yaris_sedan= 1, visible_yaris_sedan = true}
car_yaris_sedan.y = 0 
car_yaris_sedan.x = 680

  for init = 2, 4, 1 do
    car_yaris_sedan[init] = gr.newImage("img/yaris_sedan/yaris_sedan"..init..".png")
  end
------------------------------------objetos 
 galao_gasolina = {}
  for init = 1, 2, 1 do
    galao_gasolina[init] = gr.newImage("img/galao_gasolina"..init..".png")
  end

 galao_gasolina.objx = 700 
 galao_gasolina.objy = 520 
 galao_gasolina.ocorencia = 0
 id_g = 5000-- galao de gasoina
 -------------------desenho do carros para seleção-------------------------

 frame_carro = 1
 carro = {}
 carro2 = {}
 carro3 = {}
 carro4 = {}
 carro5 = {} 
 carro6 = {}
 carro7 = {}
	
 carro.img = animsprite.new("img/carro_select/toyota1.jpg", 6, 6, 36, 0.1, true)
 carro2.img = animsprite.new("img/carro_select/toyota2.jpg", 6, 6, 36, 0.1, true)
 carro3.img = animsprite.new("img/carro_select/toyota3.jpg", 6, 6, 36, 0.1, true)
 carro4.img = animsprite.new("img/carro_select/toyota4.jpg", 6, 6, 36, 0.1, true)
 carro5.img = animsprite.new("img/carro_select/toyota5.jpg", 6, 6, 36, 0.1, true)
 carro6.img = animsprite.new("img/carro_select/toyota6.jpg", 6, 6, 36, 0.1, true)
 carro7.img = animsprite.new("img/carro_select/toyota7.jpg", 6, 6, 36, 0.1, true)

 carro.img.x, carro.img.y = 70, 300
 carro2.img.x, carro2.img.y = 70, 350
 carro3.img.x, carro3.img.y = 70, 350
 carro4.img.x, carro4.img.y = 70, 300
 carro5.img.x, carro5.img.y = 70, 310
 carro6.img.x, carro6.img.y = 70, 300
 carro7.img.x, carro7.img.y = 70, 350

logo = {}-- logo das marcas
  for init = 1, 8 , 1 do
    logo[init] = gr.newImage("img/marcas/logo"..init..".png")
  end

mini_logo = {}-- logo das marcas em tamanho reduzido
  for init = 1, 8, 1 do
    mini_logo[init] = gr.newImage("img/marcas/mini_logo"..init..".png")
  end

faixa_selecao = {}
  for init = 1, 5 , 1 do
    faixa_selecao[init] = gr.newImage("img/faixa_selecao"..init..".png")
  end

status = {}
  for init = 1, 4, 1 do
    status[init] = gr.newImage("img/status"..init..".png")  
  end 
status_selecao = 1

indice = {}
  for init = 1, 6 , 1 do--indice dos apspectos do carro
    indice[init] = gr.newImage("img/indice"..init..".jpg")
  end

texto = {}--carrega imagens com textos
  for init = 2, 9 , 1 do
    texto[init] = gr.newImage("img/texto_c"..init..".jpg")
  end


botao = {}
  for init = 1, 4 , 1 do
    botao[init] = gr.newImage("img/botao"..init..".png")
  end

tipo_corrida = {}
  for init = 2 , 4, 1 do
    tipo_corrida[init] = gr.newImage("img/tipo_corrida"..init..".jpg")
  end

corrida_trecho = {}
  for init = 1 ,3 ,1 do
    corrida_trecho[init] = gr.newImage("img/trecho"..init..".jpg")
  end

foto_evento = { modo = {} }
  for init = 1 , 3, 1 do
    foto_evento[init] = gr.newImage("img/estrada_referencia"..init..".jpg")
  end

  for  m = 2, 4, 1 do
    foto_evento.modo[m] =  gr.newImage("img/modo_game"..m..".jpg")
  end

descricao = {}
  for init = 1 , 4 , 1 do
    descricao[init] = gr.newImage("img/descricao"..init..".png")
  end

nome = {}
  for init = 1, 8 , 1 do
    nome[init] = gr.newImage("img/carro_select/nome"..init..".jpg")
  end

objeto = {}
  for init = 1 , 5, 1 do
    objeto[init] = gr.newImage("img/objeto"..init..".png")
  end

cemaforo = {}
  for init = 1, 3, 1 do 
    cemaforo[init] = gr.newImage("img/cemaforo"..init..".png")
  end 
c_m = 0 -- variavel que controla ocorencia do som e sprite do cemaforo ao iniciar a fase

--------------------objetos----------------------------------------------------
placa = {}-- placas usadas na estrada
  for init = 1 , 9, 1 do --ate indice 4 placa de saida da cidade
    placa[init] = gr.newImage("img/placas/placa"..init..".png")
  end
tipo_placa = 5
placa1x = 513
placa1y = 380

placa2x = 343
placa2y = 220

placa3x = 230
placa3y = 70

placa4x = - 42
placa4y = 20

placa.objx = 540
placa.objy = 510
placa7_x = 630
placa7_y = 510

----------------------------quadros da pista---------------------------------------------------
frame_cd = 0
curva_d = {}--curva p/direita
curva_d.x = 0
curva_d.y = 520

  for d = 1, 13, 1 do
    curva_d[d] = gr.newImage("img/quadro_d"..d..".png")
  end

curva_e = {}--curva p/esquerda
curva_e.x = 0
curva_e.y = 520

  for e = 1, 13, 1 do
    curva_e[e] = gr.newImage("img/quadro_e"..e..".png")
  end

frame_r = 0
reta_regular = {}--retas
reta_regular.x = 0
reta_regular.y = 520

  for init = 1 , 5 , 1 do 
    reta_regular[init] = gr.newImage("img/quadro_reta"..init..".png")
  end

frame_s = 0--ocorencia de subida
subi = {}--subida
subi.y = 0

  for init = 1 , 12 , 1 do
    subi[init] = gr.newImage("img/quadro_retas"..init..".png")
  end

--variaveis de controle e desenho
sc = 1 
sc_ant = 1
x_t = 533--transparencia de seleção na tela inicial
y_t = 450
cat = 1
cat_p = 2-- tipo de modo de jogo
p_c = 1
p_t = 1	
s = false-- variavel que confirmae seleção da categoria
s_t_p = false-- variavel que confirma seleção de categoria de pista
start = false-- variavel de start na tela inicial
selecao = false-- variavel que confirma  seleção da pista
s_car = false-- variavel que confirma seleção de carro
d = false--ocorrencia de curva para a direita
e = false --ocorrencia de curva para a esquerda
--carro adversario
rand_car = 0
rand = false
dist = 0-- distancia do adversario
diferenca_acumulada_p = 0 -- diferença acumulada da distancia
diferenca_acumulada_m = 0
diferenca_acumulada = 0 -- diferença acumulada da distancia
--------voltas---variaveis para corrida em circuito
volta_p = 1
volta_m = 1
aux_p = false
aux_m = false
--variaveis de aceleração
celeritas = 0
rand_celeritas = 0-- variavel que gera velocodade da maquina
pedal_aceleracao = 0
pedal_freio = 0
massa_generica = 1
massa_generica_m = 1
impulso = 0
 --------relogio
timer = {}
timer.d = 0
timer.s = 0
timer.c = 0
timer.f = 0 -- derrapada
timer.apresetacao = 0
timer.Animacao = 1
timer.cemaforo = 0
timer.segundo = 60
timer.minuto_time_1 = 3
timer.minuto_time_2 = 6
timer.minuto_time_3 = 11
timer.hora = 0 
timer.celeritas = 0
rand_c = false
-- aceleração--------------
timer.aceleracao = 0
timer.impulso = 0
constante_aproximacao = 0
constante_aproximacao_m = 1000 -- variavel de teste
constante_ap_prius = 1000-- distancia inicial da maquina
constante_ap_yaris = 4000
constante_ap_camihonet = 6000 
constante_ap_avanza = 15000
constante_ap_yaris_sedan = 20000
constante = 1-- função aceleração
velocidade_media = 0 -- velocidade media do jogador
velocidade_media_m = 0
v_m_m = 0 -- velocidade da maquina
t = 0
s_s = 0
celeritas_centripeta = 0-- variavel de simulação de força para o centro
indice_curva = 0-- indice de quadros de curva
mov_pista = 0-- movimentação da pista
car_p_frente = false
tras = 0
-----colisao--------------
batida = false
variavel = 650
--------------------------
capa = gr.newImage("img/capa.jpg")-- tela inicial do jogo
categoria = gr.newImage("img/categoria.png")-- fundo de seleção dos carros
------------------------------velocimetro------------------------------------------------
velocimetro = gr.newImage("img/velocimetro.png")
speed = gr.newImage("img/speed.png")
km = gr.newImage("img/kmh.jpg")

indice_cor = {}--indice de velocidade
  for init = 1, 4, 1 do
    indice_cor[init] = gr.newImage("img/grad_"..init..".jpg") 
  end
fonte_velocimetro = gr.newFont("fon/DS-DIGIT.TTF", 50)
fonte_texto = gr.newFont("fon/Tunapoke.TTF", 100)
----------------fundo--------------------------
fundo = {c1 = {}, c2 = {}, c3 = {}, c4 = {}}
  for init = 0 , 9 , 1 do
    fundo[init] = gr.newImage("img/panorama_fundo/fundo"..init..".png")
  end

fundo.c1.x = - 167
fundo.c1.y = 295

fundo.c2.x = - 1867
fundo.c2.y = 295

fundo.c3.x = 1533
fundo.c3.y = 295

fundo.c4.x = - 307
fundo.c4.y = 200
------------------------asfalto circuito_trecho---------------------------
estrada = {}
  for init = 1 , 2 , 1 do
    estrada[init] = gr.newImage("img/chaveamento_pista_"..init..".png")
  end
estrada.fundo = gr.newImage("img/asfalto3.jpg")
estrada_chave = 1
estrada.y = 458
estrada.x = 0

cenario = {}
  for init = 1, 2, 1 do
    cenario[init] = gr.newImage("img/chaveamento_cenario_"..init..".png") 
  end
----------vegetação----------------------------
arvore = {cafe = {}, acacia = {},  bush = {}, albero = {},
arbusto = {}, trepadeira = {}, arvore1_rb = {} , arbusto_rb = {},arvore2_rb = {}, arbusto_fb = {}}
arvore1_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore1_x2 = 490 

arvore2_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore2_x2 = 490 

arvore3_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore3_x2 = 490 
arvore_x_unix = 725
arvore_x_unix_2 = 580

teste_y = 520--indice da primeira arvore
teste_y2 = 510--indice da segunda arvore
teste_y3 = 500--indice da teira arvore
teste_y_unix1 = 495
teste_y_unix2 = 435
space = 60--espaço de geração da vegetação
space2 = 120

inicio_arv3 = 900
  for init = 1, 2, 1 do
    arvore.cafe[init] = gr.newImage("img/arvores/selecionadas/cafe"..init..".png")
  end

  for init = 1, 2, 1 do
    arvore.acacia[init] = gr.newImage("img/arvores/selecionadas/acacia"..init..".png")
  end

  for init = 1, 2, 1 do
    arvore.bush[init] = gr.newImage("img/arvores/selecionadas/bush"..init..".png")
  end

  for init = 1, 2, 1 do
    arvore.albero[init] = gr.newImage("img/arvores/selecionadas/albero"..init..".png")
  end

  for init = 1, 2, 1 do
    arvore.trepadeira[init] = gr.newImage("img/arvores/selecionadas/trepadeira"..init..".png")
  end

  for init = 1, 3 , 1 do
  arvore.arbusto[init] = gr.newImage("img/arvores/selecionadas/arbusto_g"..init..".png")
  end

  for init = 1, 2, 1 do
  arvore.arvore1_rb[init] = gr.newImage("img/arvores/selecionadas/sp"..init..".png")
  end 

  for init = 1, 2, 1 do
    arvore.arbusto_rb[init] = gr.newImage("img/arvores/selecionadas/arbusto_sp"..init..".png")
  end 
 
  for init = 1, 2, 1 do 
    arvore.arvore2_rb[init] = gr.newImage("img/arvores/selecionadas/rb"..init..".png") 
  end

  for init = 1 , 2, 1 do 
    arvore.arbusto_fb[init] = gr.newImage("img/arvores/selecionadas/arbusto3_"..init..".png")
  end 

	    
end

function love.update(dt)
  
  
timer.apresetacao = timer.apresetacao + dt -- tempo das primeiras telas  
   if  love.keyboard.isDown("l") and start == false and timer.apresetacao >= 16  then
		tocarsom(som.efeito[5], 1, 1,false)
    start = true
    love.timer.sleep(3.3)
    tocarsom(som.tema_musica[0], 0.5, 1, true)
		
        
		end
	----condicão de start----------------------
	if selecao  == true then
		Estrada()-- função ja estruturada
		Faixas()-- fução ja estruturada
		Direcao()-- função ja estruturada
		Aceleracao()-- função ja estruturada
    indice_gasolina(id_g)--função ja estruturada 
		Movimenta_objeto()-- função  estruturada
		Colisao()-- função ja estruturada
    Profundidade_tamanho()-- função ja estruturada
		Transicao_fundo()-- -- função ja estruturada
		Centripeta()-- -- função ja estruturada 
		reta_curva()-- função ja estruturada
		A_I()-- função nao estruturada - necessita refinamento
		Movimenta_carro()-- função ja estruturada
		adversario()-- função nao estruturada -- necessita refinamento para circuito
		Posicao_relativa()-- função nao estruturada -- necessita refinamento para circuito
    controle_objeto()--função ja estruturada 
    sistema_conquista()--função ja estruturada
    Som_efeito()--função ja estruturada
    
  end

--aceleração e velocidade-------------

function timer_modo()

if cat_p == 2 and p_t == 1 then
  
  timer.cemaforo = timer.cemaforo + dt
  if c_m >= 3 then 
    timer.segundo = timer.segundo - dt
  end
	if timer.segundo <= 0 and timer.minuto_time_1 > 0 then
      timer.segundo = timer.segundo + 60
      timer.minuto_time_1 = timer.minuto_time_1 - 1
  end
		if timer.minuto_time_1 <= 0 then
        timer.minuto_time_1 = 0
      if timer.segundo <= 0 then
          timer.segundo = 0
      end  
				
		end
 aux_t = timer.minuto_time_1
  end

if cat_p == 2 and p_t == 2 then
  
   timer.cemaforo = timer.cemaforo + dt
  if timer.cemaforo >= 7 then 
    timer.segundo = timer.segundo - dt
  end
	if timer.segundo <= 0 and timer.minuto_time_2 > 0 then
      timer.segundo = timer.segundo + 60
      timer.minuto_time_2 = timer.minuto_time_2 - 1
  end
		if timer.minuto_time_2 <= 0 then
        timer.minuto_time_2 = 0
      if timer.segundo <= 0 then
          timer.segundo = 0
      end  
				--timer.hora = timer.hora + 1
		end
 aux_t = timer.minuto_time_2 
end

if cat_p == 2 and p_t == 3 then
  
  timer.cemaforo = timer.cemaforo + dt
  if timer.cemaforo >= 7 then 
    timer.segundo = timer.segundo - dt
  end
	if timer.segundo <= 0 and timer.minuto_time_3 > 0 then
      timer.segundo = timer.segundo + 60
      timer.minuto_time_3 = timer.minuto_time_3 - 1
  end
		if timer.minuto_time_3 <= 0 then
        timer.minuto_time_3 = 0
      if timer.segundo <= 0 then
        timer.segundo = 0
      end  
				
		end
  
  aux_t = timer.minuto_time_3
end

end

 timer.s = timer.s + dt
 timer.d = timer.d + dt
 timer.c = timer.c + dt
 timer.f = timer.f + dt -- timer para acionar derrapada
  
	if tecla.isDown("f11") then

  love.event.quit()
  end

	function Aceleracao()
  if frame_carro == 6 then
    aux_c = 0.013
    if celeritas >= car_yaris.celeritas then
        celeritas = car_yaris.celeritas
    end
   
    if celeritas >= 3.875 and marcha == 1 and (not tecla.isDown("m")) then
        celeritas = 3.875
    end
   if (celeritas >= 3.875 ) and (tecla.isDown("m")) then
        celeritas =  celeritas + aux_c
        marcha = 2
        elseif celeritas >= 7.75  and marcha == 2 then
        celeritas = 7.75
    end
  
   if (celeritas >= 7.75 ) and (tecla.isDown("m") and marcha == 2 ) then
        celeritas =  celeritas + aux_c
        marcha = 3
        elseif celeritas >= 11.625  and marcha == 3 then
        celeritas = 11.625
    end 
 
  if (celeritas >= 11.625 ) and (tecla.isDown("m") and marcha == 3 ) then
      celeritas =  celeritas + aux_c
      marcha = 4

    end 
   
   if celeritas <= 3.875 then
      marcha = 1
   end
   
   if celeritas > 3.875 and celeritas <= 7.75 then
        marcha = 2
   end 
    
    if celeritas > 7.75 and celeritas <=  11.625 then
      marcha = 3
    end 
   
    if celeritas >  11.625 then
      marcha = 4
    end 
    
  end
  
    if frame_carro == 4 then
      aux_c = 0.02
    if celeritas >= car_prius.celeritas then
      celeritas = car_prius.celeritas
   end
   if celeritas >= 4.25 and marcha == 1 and (not tecla.isDown("m")) then
      celeritas = 4.25
  end
   if (celeritas >= 4.25 ) and (tecla.isDown("m")) then
      celeritas =  celeritas + aux_c
      marcha = 2
      elseif celeritas >= 8.25  and marcha == 2 then
      celeritas = 8.25 
    end
  
   if (celeritas >= 8.25 ) and (tecla.isDown("m") and marcha == 2 ) then
      celeritas =  celeritas + aux_c
      marcha = 3
      elseif celeritas >= 12.375  and marcha == 3 then
      celeritas = 12.375
   end 
 
  if (celeritas >= 12.375 ) and (tecla.isDown("m") and marcha == 3 ) then
   celeritas =  celeritas + aux_c
   marcha = 4

   end 
 
  if celeritas <=  4.25 then
      marcha = 1
  end
   
   if celeritas >  4.25 and celeritas <= 8.25 then
      marcha = 2
   end 
    
    if celeritas > 8.25 and celeritas <=  12.375 then
      marcha = 3
    end 
   
    if celeritas >  12.375 then
      marcha = 4
    end 
  
  end
  
  if frame_carro == 2 then
    aux_c = 0.015
    if celeritas >= car_camihonet.celeritas then
      celeritas = car_camihonet.celeritas
    end
   
   if celeritas >= 4.25 and marcha == 1 and (not tecla.isDown("m")) then
      celeritas = 4.25
   end
   if (celeritas >= 4.25 ) and (tecla.isDown("m")) then
      celeritas =  celeritas + aux_c
      marcha = 2
      elseif celeritas >= 8.25  and marcha == 2 then
      celeritas = 8.25 
    end
  
   if (celeritas >= 8.25 ) and (tecla.isDown("m") and marcha == 2 ) then
      celeritas =  celeritas + aux_c
      marcha = 3
      elseif celeritas >= 12.375  and marcha == 3 then
      celeritas = 12.375
   end 
 
  if (celeritas >= 12.375 ) and (tecla.isDown("m") and marcha == 3 ) then
    celeritas =  celeritas + aux_c
    marcha = 4

  end 
 
  if celeritas <=  4.25 then
    marcha = 1
  end
   
   if celeritas >  4.25 and celeritas <= 8.25 then
      marcha = 2
   end 
    
    if celeritas > 8.25 and celeritas <=  12.375 then
      marcha = 3
    end 
   
    if celeritas >  12.375 then
      marcha = 4
    end 
 
  end

	if tecla.isDown("up") and id_g > 0 and math.floor(timer.cemaforo) >= 12  then-- aceleração e cambio

		timer.aceleracao = timer.aceleracao + dt	
		if timer.aceleracao >= 1.3  then
      celeritas = celeritas + aux_c
		
      if mov_pista < 1000 then
        mov_pista = mov_pista + 2
      end

		end
		
		timer.impulso = 0
		  
	end
	
	if tecla.isDown("down") then-- desaceleração (freio)
    
		 timer.desaceleracao = timer.desaceleracao + dt
 
		if timer.desaceleracao >= 1 then
      celeritas = celeritas - 0.06
		if mov_pista >= 1  then
      if velocidade_media >= 41 then
      mov_pista = mov_pista - 1
		end
		if velocidade_media <= 40 and velocidade_media >= 21 then
      mov_pista = mov_pista - 0.5
		end
      if velocidade_media <= 20 then
      mov_pista = mov_pista - 0.15
      end
        if mov_pista <= 0 then
          mov_pista = 0
        end
		end
		if velocidade_media <= 0 then
      celeritas = 0
      mov_pista = 0
		end
  end
	
	end
	
	if (not tecla.isDown("up")) and (not tecla.isDown("down"))  or id_g <= 0 then
	--teorema do impulso e quantidade de movimento	
	timer.aceleracao = 0
  
	if (velocidade_media > 0 ) then
  
    timer.impulso = timer.impulso + dt

    --impulso = ^f[variação de força] * ^t[variação de tempo]
    impulso = (celeritas * massa_generica) * (timer.aceleracao) 
	
    if velocidade_media >= 61 then
	
      constante = 240
    end
	
	
	if velocidade_media <= 60 and velocidade_media >= 41 then
	
    constante = 300
	end
	
	if velocidade_media <= 40 and velocidade_media >= 21 then
	
    constante = 360
	end
	
	if velocidade_media <= 20 and velocidade_media >= 11 then
	
    constante = 480
	end
	
	if velocidade_media <= 10 and velocidade_media >= 6 then
	
    constante = 840
	end
	
	if velocidade_media <= 5 and velocidade_media >= 3 then
	
    constante = 960
	end
	
	if velocidade_media <= 2  then
	
    constante = 1020
	end
	
	
 celeritas = celeritas + (impulso - ((timer.impulso ) / constante)) 
	
		if mov_pista >= 1 then
      if velocidade_media >= 181 then
        mov_pista = mov_pista - 0.5
      end
      if velocidade_media >= 61 and velocidade_media <= 180 then
      mov_pista = mov_pista - 0.2
      end
      if velocidade_media <= 60 and velocidade_media >= 41 then
        mov_pista = mov_pista - 2
      end
      if velocidade_media <= 40 and velocidade_media >= 21 then
        mov_pista = mov_pista - 1.5
      end
      if velocidade_media <= 20 and velocidade_media >= 11 then
        mov_pista = mov_pista - 0.8
      end
      if velocidade_media <= 10 then
        mov_pista = mov_pista - 0.01
      end
      if mov_pista <= 0 then
        mov_pista = 0
      end
		end
	
		if celeritas < 0.3 then
      celeritas = 0
      mov_pista = 0
		end
	
	end

	end
	
	if not tecla.isDown("down") then
    timer.desaceleracao = 0
	end

	constante_aproximacao = constante_aproximacao + (celeritas / 6)-- definição de distancia percorrida
	velocidade_media = celeritas * 10 --definição de velocidade
	velocidade_media_m = (constante_aproximacao - 0)/(timer.segundo - 0)-- calc da velocidade media(apenas calculo)
	
  if velocidade_media_m == 40 then
    t = timer.segundo
    s_s = constante_aproximacao
	
	end
 --velocidade media = ^s / ^t[a graduação de espaço em função da (velocidade * tempo) esta correta ]
 --aceleração media = ^v / ^t
end

  
  function indice_gasolina()
      
     if id_g > 0 then 
      -- constante_aproximacao = constante_aproximacao + (celeritas / 6)-- definição de velocidade
      id_g =  id_g - (celeritas / 6)
     end
    
  end 

if status_selecao <= 1 then
     
    elseif status_selecao > 1 then
end
 
if start == true then
    selecao_categoria()
end
  
function selecao_categoria()--seleção de marcas
	
if s == false then -- s variavel que trava a seleção da marca
if tecla.isDown("right")then
if timer.d >= 0.1 then
cat =  cat + 1
timer.d = 0
end
end


if tecla.isDown("left") then
if timer.d >= 0.1 then
cat = cat - 1
timer.d = 0
end
end

if cat > 8 then

cat = 8
end

if cat < 1 then
cat = 1

end

end

if cat ~= 1 and tecla.isDown("e") and s == false then
  if not som.efeito2[8]:isPlaying()  then
  tocarsom(som.efeito2[8], 4, 1.5, false)
  end
  s = false
  end

if cat == 1 and tecla.isDown("e")  and s == false then -- trocar por enter(confrimação)
s = true
 if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end
end

if tecla.isDown("v") then

  if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end

  end

end
--selecão carros-------------------------------------------------------------------------------------------
if s == true and  s_car == false then

Selecao_carros()

end

function Selecao_carros()

if cat == 1 then--marca 1 = toyota

	if tecla.isDown("left") then
	
	if timer.c >= 0.1 then
	frame_carro = frame_carro - 1-- variavel que seleciona carro
	timer.c = 0
	end
	if frame_carro <= 1 then
	frame_carro = 1
	end
	end
	
	if tecla.isDown("right") then

	if timer.c >= 0.1 then
	frame_carro = frame_carro + 1
	timer.c = 0
	end
	if frame_carro >= 7 then
	frame_carro = 7
	end
	end
	
	carro.img:atualizar(dt)
	carro2.img:atualizar(dt)
	carro3.img:atualizar(dt)
	carro4.img:atualizar(dt)
	carro5.img:atualizar(dt)
	carro6.img:atualizar(dt)
	carro7.img:atualizar(dt)

end


if cat == 2 then-- outra marca
end

if tecla.isDown("w") and frame_carro %2 ~= 0 then
  s_car = false
  if not som.efeito2[8]:isPlaying()  then
  tocarsom(som.efeito2[8], 4, 1.5, false)
  end
  
  end

if tecla.isDown("w") and frame_carro %2 == 0 then

s_car = true
if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end
end

if tecla.isDown("v") then

selecao_categoria()
s_car = false
s = false

if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end
end  

end

-------------selecao tipo de pista---------------------------------------------------------------------------------------
if s_car == true and selecao == false then
selecao_tipo_pista()
end
function selecao_tipo_pista()

if s_t_p == false then -- s variavel que trava a seleção da categoria de pista
if tecla.isDown("right")then
if timer.d >= 0.1 then
cat_p =  cat_p + 1
timer.d = 0
end
end

if tecla.isDown("left") then
if timer.d >= 0.1 then
cat_p = cat_p - 1
timer.d = 0
end
end

if cat_p > 4 then

cat_p = 4
end

if cat_p < 2 then
cat_p = 2

end

end

if tecla.isDown("e") and cat_p ~= 2 and s_car == true then
  s_t_p = false
  if not som.efeito2[8]:isPlaying()  then
  tocarsom(som.efeito2[8], 4, 1.5, false)
  end
  
  end

if tecla.isDown("e") and cat_p == 2  and s_car == true then -- trocar por enter(confrimação)
s_t_p = true
if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end

end

if tecla.isDown("v") then
  
if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end
end 

end
----------------------------------seleção da pista-----------------------
if s_t_p == true and selecao == false then
selecao_pista()
end

function selecao_pista()

if cat_p == 2 then-- varivel que seleciona trecho

if tecla.isDown("right")then
if timer.d >= 0.1 then
p_t = p_t + 1
timer.d = 0
end
end

if tecla.isDown("left")then
if timer.d >= 0.1 then
p_t = p_t - 1
timer.d = 0
end
end

if p_t > 3 then -- 3 numero de pistas disponiveis

p_t = 3-- variavel que seleciona o circuito

end

if p_t < 1 then

p_t = 1

end


end

if cat_p == 1 then-- categoria circuito

if tecla.isDown("up")then
p_c = p_c + 1

end

if tecla.isDown("down")then
p_c = p_c - 1

end

if p_c > 3 then -- 3 numero de trechos disponiveis

p_c = 3

end

if p_c < 1 then

p_c = 1

end


end

if tecla.isDown("w") and fase_corrida_tempo < p_t and p_t ~= 1 then 
  selecao = false
  if not som.efeito2[8]:isPlaying()  then
  tocarsom(som.efeito2[8], 1, 1, false)
  end
  
 end

if tecla.isDown("w") and fase_corrida_tempo >= p_t then 

selecao = true  
if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end
  
  audio.pause(som.tema_musica[0])-- voltando a tocar a musica tema do game
  
end

if tecla.isDown("v") then

start = true
s = false
s_t_p = false
selecao = false
s_car = false
selecao_categoria()
if not som.efeito2[7]:isPlaying()  then
  tocarsom(som.efeito2[7], 1, 1, false)
  end

end

end

function Som_efeito()
  
  aux_engine = marcha
  if aux_engine >= 4 then
    aux_engine = 3
    end
  
  if celeritas > 0 then 
      tocarsom( som.motor[aux_engine], 0.7, celeritas/16.5 ,true)-- motor
  
     end
  
  if ((tecla.isDown("left") and e == true) or (tecla.isDown("right") and d == true )) and (frame_r == 0 and frame_s == 0) and       frame_cd >=4  then 
      if timer.f >= 0.1 then
      tocarsom(som.efeito2[6], 1, celeritas/16.5 ,false)-- efeito de derrapada
        timer.f = 0
        end
      end
  
  if tecla.isDown("b") then-- efeito de busina
    
    tocarsom(som.efeito[1], 0.8, 1, false)-- pit maior mais agudo
    
    end
 
  if math.floor(timer.cemaforo) == 6 then
    c_m = 1
    if not som.efeito2[4]:isPlaying()  then
    tocarsom(som.efeito2[4], 1, 1 , false)
    
      end
    
    end
  if math.floor(timer.cemaforo) == 9  then
    c_m = 2
  
    if not som.efeito2[4]:isPlaying() then
    tocarsom(som.efeito2[4], 1, 1 , false)
    
      end
   
    end  
  if math.floor(timer.cemaforo) == 12  then
    c_m = 3
   
    if not som.efeito2[4]:isPlaying() then
    tocarsom(som.efeito2[4], 1, 1.5, false)
    
      end
    
  end
  if math.floor(timer.cemaforo) >= 14  then
    c_m = 4
    if not som.tema_musica[p_t]:isPlaying() then
      -- tocarsom(som.tema_musica[p_t], 0.6, 1, true)-- musica da fase
    end
    
  
    end
   
 end
--------------------adversario-----------------------------------------------------------------------
function adversario()
	
	if selecao == false then
	
	rand = false
	end
	if rand == false then
	rand_car = love.math.random(1, 3)

	rand = true
	end

end

-------------------------------Inteligencia Artificial-------------------------------
function A_I()
if cat_p == 1 or cat_p == 2 then-- cat_p seleciona o tipo de corrida [2= trecho, 1 = circuito]

if cat == 1 and rand_c == false then

timer.celeritas = timer.celeritas + dt
  if (timer.celeritas > 0) and (timer.celeritas <= 20) then
rand_celeritas = (timer.celeritas / 2)
constante_ap_prius = constante_ap_prius + (rand_celeritas / 6)
constante_ap_camihonet = constante_ap_camihonet + (rand_celeritas / 6)
constante_ap_yaris = constante_ap_yaris + (rand_celeritas / 6)
constante_ap_avanza = constante_ap_avanza - (rand_celeritas / 6)
constante_ap_yaris_sedan = constante_ap_yaris_sedan - (rand_celeritas / 6)
v_m_m = rand_celeritas * 10 -- velocidade da maquina

  end

end

end
if timer.celeritas >= 20 then
timer.celeritas = timer.celeritas - 1
end

end
-----------------estrada-------------------------------------------------
 function Estrada()
   
 if (cat_p == 2) then

 	estrada.y = estrada.y  +( dt * ((mov_pista + (celeritas) )/4)) * (marcha/ 2.5)
	if estrada.y >= 520 then
		estrada.y = 458
    faixa_reta.f1_y = 525
    faixa_reta.f2_y = 612
    estrada_chave = estrada_chave + 1
    if estrada_chave > 2 then
      estrada_chave = 1
      faixa_reta.f2_q2_y = 551
      faixa_reta.f3_q2_y = 676
      end
	end
  
end
  
end

----------------------faixas aa pista------------------------------------------------
function Faixas()
  if estrada_chave == 2 then
  faixa_reta.f1_y = faixa_reta.f1_y + ( dt * ((mov_pista + (celeritas) )/4)) * (marcha/ 2.5)
  faixa_reta.f2_y = faixa_reta.f2_y + ( dt * ((mov_pista + (celeritas) )/4)) * (marcha/ 2.5)
    end
  if estrada_chave == 1  then
  faixa_reta.f2_q2_y = faixa_reta.f2_q2_y + ( dt * ((mov_pista + (celeritas) )/4)) * (marcha/ 2.5)
  faixa_reta.f3_q2_y = faixa_reta.f3_q2_y + ( dt * ((mov_pista + (celeritas) )/4)) * (marcha/ 2.5)
    end
end
------------------objetos--and--carros---------------------------------------------	
	function Movimenta_objeto()
	
	placa.objy = (placa.objy) + ((celeritas/ 1000) * 0.01)-- deloca objetos na vertical(profundidade)
  teste_y = teste_y + ((celeritas) * 0.01)  
  teste_y2 = teste_y2 + ((celeritas) * 0.01) 
  teste_y3 = teste_y3 + ((celeritas) * 0.01)  
  teste_y_unix1 = teste_y_unix1 + ((celeritas/2) * 0.01)
    
  if  galao_gasolina.ocorencia == 1 then
  galao_gasolina.objy = galao_gasolina.objy + ( 2 * (celeritas) * 0.1)
  end

  local mult = 21.5
  if tipo_placa == 9 then
  mult = 35
  end  
  placa.objx = placa.objx - ((celeritas * 0.1) * mult )--corige posição das arvores na lateral(x)
  
  if  galao_gasolina.ocorencia == 1 then
  galao_gasolina.objx = galao_gasolina.objx + ((celeritas * 0.1) * (mult / 12 ))
  end

  x_ob = x_ob + (celeritas /450)-- variaveis que alteram tamanho do objeto placa
  y_ob = y_ob + (celeritas /450)
  
  
   if teste_y >= 520 then-- tamanho das arvores
   
  arvore_obj = arvore_obj + (celeritas /450)
  arvore1_x = arvore1_x + ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a direita
	arvore1_x2 = arvore1_x2 - ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a esquerda
	arvore_x_unix = arvore_x_unix + ((celeritas * 0.5) * 5)
  arvore_x_unix_2 = arvore_x_unix_2 - ((celeritas * 0.6) * 7)
  
  end
  if teste_y2 >= 520 then


  arvore_obj_2 = arvore_obj_2 + (celeritas /450)
  arvore2_x = arvore2_x + ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a direita
	arvore2_x2 = arvore2_x2 - ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a esquerda
	
 end
  if teste_y3 >= 520 then
  
 
  arvore_obj_3 = arvore_obj_3 + (celeritas /450)
  arvore3_x = arvore3_x + ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a direita
	arvore3_x2 = arvore3_x2 - ((celeritas * 0.1) * 5 )--corrige posição das arvores na lateral (x) a esquerda
	
 end
  
  if teste_y >= 530 then
  arvore1_x = 820 -- posição inicial em x das arvores em cada lado da pista
  arvore1_x2 = 490
  teste_y = 519
  arvore_obj = 0.3
  arvore_x_unix = 725 
  arvore_x_unix_2 = 580
  
end

  if teste_y2 >= 530 then
  arvore2_x = 820 -- posição inicial em x das arvores em cada lado da pista
  arvore2_x2 = 490
  teste_y2 =510
  arvore_obj_2 = 0.3

end

  if teste_y3 >= 530 then
  arvore3_x = 820 -- posição inicial em x das arvores em cada lado da pista
  arvore3_x2 = 490
  teste_y3 = 500
  arvore_obj_3 = 0.3
end

  if  galao_gasolina.objy > 768 or  galao_gasolina.ocorencia == 0 then
    
  x_ob_g = 0.1-- variaveis de escala do objeto galao
  y_ob_g = 0.1
 end 

  if galao_gasolina.ocorencia == 1 then
  x_ob_g = x_ob_g + (celeritas /300)-- variaveis que alteram tamanho do objeto
  y_ob_g = y_ob_g + (celeritas /300)
  
  end
	if e == true and velocidade_media >= 1 then-- jogando arvore para direita
	arvore1_x = arvore1_x + ((frame_cd / 2) * 1.1)
  arvore2_x = arvore2_x + ((frame_cd / 2) * 1.1)
  arvore3_x = arvore3_x + ((frame_cd / 2) * 1.1)
  
  end
	if d == true and velocidade_media >= 1 then-- jogando arvore para esquerda
  arvore1_x2 = arvore1_x2 - ((frame_cd / 2) * 1.1)
  arvore2_x2 = arvore2_x2 - ((frame_cd / 2) * 1.1)
  arvore3_x2 = arvore3_x2 - ((frame_cd / 2) * 1.1)
  
	end
	
	if constante_aproximacao >= 200 then--deslocamento da placa saisa s.s paraiso
	placa1y = placa1y + (celeritas * 0.2)
	placa2y = placa2y + (celeritas * 0.2)
	placa3y = placa3y + (celeritas * 0.2)
	placa4y = placa4y + (celeritas * 0.2)
  end

	end
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
function Movimenta_carro()

if frame_carro ~= 4 then

car_teste_maquina.y = (car_teste_maquina.y - (rand_celeritas - celeritas)/ 100)

end

if frame_carro ~= 2 then
car_camihonet.y = (car_camihonet.y - (rand_celeritas - celeritas)/ 100)

end

if frame_carro ~= 6 then
car_yaris.y = (car_yaris.y - (rand_celeritas - celeritas)/ 100)


end

if car_teste_maquina.y >= 515 then
visible_prius = true
end

if car_teste_maquina.y <= 514  then

visible_prius = false
end

 if subi.y >= car_teste_maquina.y + 25  then--maquina so fica visivel se estiver na profundidade correta em relação a subida
       visible_prius = false 
      
      elseif subi.y < car_teste_maquina.y then
        visible_prius = true
       end 
       
if car_yaris.y >= 515  then
visible_yaris = true
end

if car_yaris.y <= 514     then

visible_yaris = false
end

 if subi.y >= car_yaris.y + 25  then--maquina so fica visivel se estiver na profundidade correta em relação a subida
       visible_yaris = false 
      
      elseif subi.y < car_yaris.y then
        visible_yaris = true
  end 

if car_camihonet.y >= 515  
 then
visible_camihonet = true
end

if car_camihonet.y <= 514    then

visible_camihonet = false
end

 if subi.y >= car_camihonet.y + 25  then--maquina so fica visivel se estiver na profundidade correta em relação a subida
       visible_camihonete = false 
      
      elseif subi.y < car_camihonet.y then
        visible_camihonet = true
  end 

if car_avanza.y >= 515  
 then
visible_avanza = true
end

if car_avanza.y <= 514  then

visible_avanza = false
end

 if subi.y >= car_avanza.y + 25  then--maquina so fica visivel se estiver na profundidade correta em relação a subida
       visible_avanza = false 
      
      elseif subi.y < car_avanza.y then
        visible_avanza = true
  end 

if car_yaris_sedan.y >= 515  
 then
visible_yaris_sedan = true
end

if car_yaris_sedan.y <= 514  then

visible_yaris_sedan = false
end

 if subi.y >= car_yaris_sedan.y + 25  then--maquina so fica visivel se estiver na profundidade correta em relação a subida
       visible_yaris_sedan = false 
      
      elseif subi.y < car_yaris_sedan.y then
        visible_yaris_sedan = true
  end 

end
-------------------------------controla a ocorencia de placas-----------------------------------------------
function controle_objeto()
  
if  (cat_p == 2 and p_t == 1)then -- ss paraiso - sao tomas de aquino
  
if (constante_aproximacao >= 800) and (constante_aproximacao <= 801)
or (constante_aproximacao >= 2666) and (constante_aproximacao <= 2667)
or(constante_aproximacao >= 6990) and (constante_aproximacao <= 6991)
or (constante_aproximacao >= 8560) and (constante_aproximacao <= 8561) --8
or (constante_aproximacao >= 12169) and (constante_aproximacao <= 12170)--11
or (constante_aproximacao >= 14930) and (constante_aproximacao <= 14931)  --12
or (constante_aproximacao >= 17414) and (constante_aproximacao <= 17415)--14
or (constante_aproximacao >= 20030) and (constante_aproximacao <= 20031)--15
or (constante_aproximacao >= 21840) and (constante_aproximacao <= 21841)--17
or (constante_aproximacao >= 22784) and (constante_aproximacao <= 22785)--18
or (constante_aproximacao >= 24737) and (constante_aproximacao <= 24738)--20
then
  
  tipo_placa = 7
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
  
end

if (constante_aproximacao >= 1630) and (constante_aproximacao <= 1631)
or (constante_aproximacao >= 3330) and (constante_aproximacao <= 3331 )
or (constante_aproximacao >= 4637) and (constante_aproximacao <= 4638)
or (constante_aproximacao >= 7776) and (constante_aproximacao <= 7777)-- 7
or (constante_aproximacao >= 9554) and (constante_aproximacao <= 9555)--9
or (constante_aproximacao >= 11123) and (constante_aproximacao <= 11124)-- 10
or (constante_aproximacao >= 16107) and (constante_aproximacao <= 16108)--13
or (constante_aproximacao >= 21337) and (constante_aproximacao <= 21338)--16
or (constante_aproximacao >= 23880) and (constante_aproximacao <= 23881)--19
then

  tipo_placa = 6
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
 
end
if (constante_aproximacao >= 20500) and (constante_aproximacao <= 20501) then

  tipo_placa = 9
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510

end

if (constante_aproximacao >= 13040) and (constante_aproximacao <= 13041 )
or (constante_aproximacao >= 18480) and (constante_aproximacao <= 18481)
then
   
    tipo_placa = 8
    x_ob = 0.1
    y_ob = 0.1
    placa.objx = 660
    placa.objy = 510
    
end

if  ((constante_aproximacao >= 3500) and (constante_aproximacao <= 3510)) 
or  ((constante_aproximacao >= 7500) and (constante_aproximacao <= 7510))
or  ((constante_aproximacao >= 10500) and (constante_aproximacao <= 10550))
or  ((constante_aproximacao >= 14000) and (constante_aproximacao <= 14050))
or  ((constante_aproximacao >= 17500) and (constante_aproximacao <= 17550))
or  ((constante_aproximacao >= 21500) and (constante_aproximacao <= 21550))
or  ((constante_aproximacao >= 25000) and (constante_aproximacao <= 25050))
then
  
 galao_gasolina.ocorencia = 1
 --cont_g = 1
 galao_gasolina.objx = 700 
 galao_gasolina.objy = 520 

end

end

if  (cat_p == 2 and p_t == 3)then -- ribeirao preto - sao carlos

if (constante_aproximacao >= 48771) and (constante_aproximacao <= 48772)--placa esquerda
or (constante_aproximacao >= 82966) and (constante_aproximacao <= 82967)
then
  
  tipo_placa = 7
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
  
end

if (constante_aproximacao >= 71561) and (constante_aproximacao <= 71562)--placa direita

then
  
  tipo_placa = 6
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
  
end

if ((constante_aproximacao >= 4000) and (constante_aproximacao <= 4050)) 
or  ((constante_aproximacao >= 7000) and (constante_aproximacao <= 7010))
or  ((constante_aproximacao >= 9000) and (constante_aproximacao <= 9010))
or  ((constante_aproximacao >= 14500) and (constante_aproximacao <= 14510))
or  ((constante_aproximacao >= 19000) and (constante_aproximacao <= 19010))
or  ((constante_aproximacao >= 23500) and (constante_aproximacao <= 23010))
or  ((constante_aproximacao >= 28500) and (constante_aproximacao <= 28510))
or  ((constante_aproximacao >= 34000) and (constante_aproximacao <= 34010))
or  ((constante_aproximacao >= 39000) and (constante_aproximacao <= 39010))
or  ((constante_aproximacao >= 43500) and (constante_aproximacao <= 43510))
or  ((constante_aproximacao >= 48000) and (constante_aproximacao <= 48010))
or  ((constante_aproximacao >= 52500) and (constante_aproximacao <= 52510))
or  ((constante_aproximacao >= 57000) and (constante_aproximacao <= 57010))
or  ((constante_aproximacao >= 61000) and (constante_aproximacao <= 61010))
or  ((constante_aproximacao >= 66000) and (constante_aproximacao <= 66010))
or  ((constante_aproximacao >= 70000) and (constante_aproximacao <= 70010))
or  ((constante_aproximacao >= 74000) and (constante_aproximacao <= 74010))
or  ((constante_aproximacao >= 79000) and (constante_aproximacao <= 79010))
or  ((constante_aproximacao >= 83000) and (constante_aproximacao <= 83010))
or  ((constante_aproximacao >= 88000) and (constante_aproximacao <= 88010))
or  ((constante_aproximacao >= 90000) and (constante_aproximacao <= 90010))
or  ((constante_aproximacao >= 95000) and (constante_aproximacao <= 95010))
or  ((constante_aproximacao >= 98000) and (constante_aproximacao <= 98010))

then

 galao_gasolina.ocorencia = 1
 galao_gasolina.objx = 700 
 galao_gasolina.objy = 520 

end

end

if  (cat_p == 2 and p_t == 2)then -- franca - batatais

if (constante_aproximacao >= 627) and (constante_aproximacao <= 628)--placa esquerda
or (constante_aproximacao >= 7164) and (constante_aproximacao <= 7165)
or (constante_aproximacao >= 15883) and (constante_aproximacao <= 15884)
or (constante_aproximacao >= 27199) and (constante_aproximacao <= 27200)
or (constante_aproximacao >= 44027) and (constante_aproximacao <= 44028)
then
  
  tipo_placa = 7
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
  
end

if ((constante_aproximacao >= 2801) and (constante_aproximacao <= 2802))--placa direita
or ((constante_aproximacao >= 11723) and (constante_aproximacao <= 11724))--2 cuv eq ida 
or ((constante_aproximacao >= 23711) and (constante_aproximacao <= 23712))
or ((constante_aproximacao >= 31707) and (constante_aproximacao <= 31607))
then
  
  tipo_placa = 6
  x_ob = 0.1
  y_ob = 0.1
  placa.objx = 660
  placa.objy = 510
  
end

if ((constante_aproximacao >= 1500) and (constante_aproximacao <= 1510)) --galao de gasolina
or  ((constante_aproximacao >= 7000) and (constante_aproximacao <= 7010))
or  ((constante_aproximacao >= 10500) and (constante_aproximacao <= 10510))
or  ((constante_aproximacao >= 14000) and (constante_aproximacao <= 14010))
or  ((constante_aproximacao >= 17500) and (constante_aproximacao <= 15010))
or  ((constante_aproximacao >= 21500) and (constante_aproximacao <= 21510))
or  ((constante_aproximacao >= 26000) and (constante_aproximacao <= 26010))
or  ((constante_aproximacao >= 31000) and (constante_aproximacao <= 31010))
or  ((constante_aproximacao >= 35500) and (constante_aproximacao <= 35510))
or  ((constante_aproximacao >= 40000) and (constante_aproximacao <= 40010))
or  ((constante_aproximacao >= 43500) and (constante_aproximacao <= 43510))
or  ((constante_aproximacao >= 47000) and (constante_aproximacao <= 47010))
then

 galao_gasolina.ocorencia = 1
 galao_gasolina.objx = 700 
 galao_gasolina.objy = 520 

end

end

end

-------------------------poisição relativa------------------------------------
function Posicao_relativa()

local vm = 1
local vp = 1
if (constante_aproximacao > constante_aproximacao_m)  and (constante_aproximacao > 0) then

--player na frente
diferenca_acumulada = constante_aproximacao - constante_aproximacao_m

--maquina alcando  player por tras sem dar volta no player
if car_teste_maquina.y >= 780 and ( diferenca_acumulada >= 100 and diferenca_acumulada <= 200) then 

car_teste_maquina.y = diferenca_acumulada + 780
aux_m = true
end

--maquina alcando  player por tras dando volta no player
if ( diferenca_acumulada >= 100 and diferenca_acumulada <= 200) and (volta_m > vm) and (aux_m == false) then 

car_teste_maquina.y = diferenca_acumulada + 780
vm = volta_m

end

end

if (constante_aproximacao_m > constante_aproximacao)  and (constante_aproximacao_m > 0) then

--maquina na frente
diferenca_acumulada = constante_aproximacao_m - constante_aproximacao

if car_teste_maquina.y <=  180 and ( diferenca_acumulada >= 100 and diferenca_acumulada <= 200) then 

car_teste_maquina.y = ( - diferenca_acumulada) + (- 180)
aux_p = true
end

if ( diferenca_acumulada >= 100 and diferenca_acumulada <= 200) and (volta_p > vp) and (aux_p == false)then 

car_teste_maquina.y = ( - diferenca_acumulada) + (- 180)
vp = volta_p

end

end

end
------------------colsisão----------------------------------------------------
function Colisao()
-- tamaho da galao de gasolina
tamanho_x_gas = (80 * x_ob_g)
tamanho_y_gas  = (80 * y_ob_g)

-- player recebendo tamanho t_x e t_y
if frame_car_regular == 1 or frame_car_regular == 5 then
  
 if frame_carro == 6 then 

  tamanho_x_p = 281
  tamanho_y_p = 199
end

 if frame_carro == 2 then 

  tamanho_x_p = 339
  tamanho_y_p = 216
end

if frame_carro == 4 then 

  tamanho_x_p = 322
  tamanho_y_p = 205
  end
  
end 


if frame_car_regular == 2 or frame_car_regular == 4 then
  
  if frame_carro == 6 then
  tamanho_x_p = 242
  tamanho_y_p = 196
end

if frame_carro == 2 then 

  tamanho_x_p = 270
  tamanho_y_p = 216
end


if frame_carro == 4 then 

  tamanho_x_p = 263
  tamanho_y_p = 203
  end

end 

if frame_car_regular == 3 then
  
  if frame_carro == 6 then
  tamanho_x_p = 200
  tamanho_y_p = 198
end

if frame_carro == 2 then 

  tamanho_x_p = 225
  tamanho_y_p = 216
end


if frame_carro == 4 then 

  tamanho_x_p = 225
  tamanho_y_p = 206
  end

end


------------------prius
if x_d == 2 or x_d == 4 then
 tamanho_x = 263
 tamanho_y = 203
  
end

if x_d == 3  then
   tamanho_x = 225
   tamanho_y = 206
   
end
----------------yaris
if x_d == 2 or x_d == 4 then
 tamanho_x_yaris = 263
 tamanho_y_yaris = 203
  
end

if x_d == 3  then
   tamanho_x_yaris = 225
   tamanho_y_yaris = 206
 
end
-----------------camihonet
if x_d == 2 or x_d == 4 then
 tamanho_x_camihonet = 270
 tamanho_y_camihonet = 216
  
end

if x_d == 3  then
   tamanho_x_camihonet = 225
   tamanho_y_camihonet = 216
 
end
-----------------------avanza
if x_d == 2 or x_d == 4 then
 tamanho_x_avanza = 291
 tamanho_y_avanza = 241
  
end

if x_d == 3  then
   tamanho_x_avanza = 261
   tamanho_y_avanza = 239
 
end
-----------------------yaris_sedan
if x_d == 2 or x_d == 4 then
 tamanho_x_yaris_sedan = 270
 tamanho_y_yaris_sedan = 216
   
end

if x_d == 3  then
   tamanho_x_yaris_sedan = 225
   tamanho_y_yaris_sedan = 216
 
end

-- player recebendo tamanho t_x e t_y
if frame_carro == 6 then
p_x1 = 	car_yaris.x
p_x2 = 	car_yaris.x + tamanho_x_p
p_x3 = 	car_yaris.x
p_x4 =  car_yaris.x + tamanho_x_p

p_y1 = 	car_yaris.y
p_y2 = 	car_yaris.y 
p_y3 = 	car_yaris.y + tamanho_y_p
p_y4 = 	car_yaris.y + tamanho_y_p
end

if frame_carro == 2 then
p_x1 = 	car_camihonet.x
p_x2 = 	car_camihonet.x + tamanho_x_p
p_x3 = 	car_camihonet.x
p_x4 =  car_camihonet.x + tamanho_x_p

p_y1 = 	car_camihonet.y
p_y2 = 	car_camihonet.y 
p_y3 = 	car_camihonet.y + tamanho_y_p
p_y4 = 	car_camihonet.y + tamanho_y_p
end

if frame_carro == 4 then
p_x1 = 	car_prius.x
p_x2 = 	car_prius.x + tamanho_x_p
p_x3 = 	car_prius.x
p_x4 =  car_prius.x + tamanho_x_p

p_y1 = 	car_prius.y
p_y2 = 	car_prius.y 
p_y3 = 	car_prius.y + tamanho_y_p
p_y4 = 	car_prius.y + tamanho_y_p
end

-- maquina recebendo tamanho t_x e t_y------prius
m_x1 = 	car_teste_maquina.x
m_x2 = 	car_teste_maquina.x + tamanho_x
m_x3 = 	car_teste_maquina.x
m_x4 =  car_teste_maquina.x + tamanho_x

m_y1 = 	car_teste_maquina.y
m_y2 = 	car_teste_maquina.y 
m_y3 = 	car_teste_maquina.y + tamanho_y
m_y4 = 	car_teste_maquina.y + tamanho_y
------yaris
m_x1_yaris = 	car_yaris.x
m_x2_yaris = 	car_yaris.x + tamanho_x_yaris
m_x3_yaris = 	car_yaris.x
m_x4_yaris =  car_yaris.x + tamanho_x_yaris

m_y1_yaris = 	car_yaris.y
m_y2_yaris = 	car_yaris.y 
m_y3_yaris = 	car_yaris.y + tamanho_y_yaris
m_y4_yaris = 	car_yaris.y + tamanho_y_yaris
-------camihonet
m_x1_camihonet = 	car_camihonet.x
m_x2_camihonet = 	car_camihonet.x + tamanho_x_camihonet
m_x3_camihonet = 	car_camihonet.x
m_x4_camihonet =  car_camihonet.x + tamanho_x_camihonet

m_y1_camihonet = 	car_camihonet.y
m_y2_camihonet = 	car_camihonet.y 
m_y3_camihonet = 	car_camihonet.y + tamanho_y_camihonet
m_y4_camihonet = 	car_camihonet.y + tamanho_y_camihonet
-------------avanza
m_x1_avanza = 	car_avanza.x
m_x2_avanza = 	car_avanza.x + tamanho_x_avanza
m_x3_avanza = 	car_avanza.x
m_x4_avanza =   car_avanza.x + tamanho_x_avanza

m_y1_avanza = 	car_avanza.y
m_y2_avanza = 	car_avanza.y 
m_y3_avanza = 	car_avanza.y + tamanho_y_avanza
m_y4_avanza = 	car_avanza.y + tamanho_y_avanza
-------------yaris_sedan
m_x1_yaris_sedan = 	car_yaris_sedan.x
m_x2_yaris_sedan = 	car_yaris_sedan.x + tamanho_x_yaris_sedan
m_x3_yaris_sedan = 	car_yaris_sedan.x
m_x4_yaris_sedan =   car_yaris_sedan.x + tamanho_x_yaris_sedan

m_y1_yaris_sedan = 	car_yaris_sedan.y
m_y2_yaris_sedan = 	car_yaris_sedan.y 
m_y3_yaris_sedan = 	car_yaris_sedan.y + tamanho_y_yaris_sedan
m_y4_yaris_sedan = 	car_yaris_sedan.y + tamanho_y_yaris_sedan
-------------------------------------------------------------player coletando gasolina
if frame_s == 0 and ( p_x4  >= 1431  or p_x1  <= - 65) then-- player saindo da pista sem ocorrencia de curva

celeritas = celeritas - 0.02
elseif frame_s >= 1 and ( p_x4  >= 1431 + (frame_s * 10) or p_x1  <= - (65 - frame_s * 10)) then-- ocorrencia de curva
celeritas = celeritas - 0.02

end

add = false---trecho responsavel por colisão com galao de gasolina
if (( galao_gasolina.objx <= p_x2) and ( galao_gasolina.objx  >= p_x1) and galao_gasolina.objy >= 659 ) and  galao_gasolina.objy <= 768  then

if (galao_gasolina.ocorencia == 1) and  add == false then
 add = true
 galao_gasolina.ocorencia = 0
 id_g = id_g + 5000 
 tocarsom(som.efeito2[5], 1, 1 , false)--som da gasolina
 
end

end

  if ((p_x1 > galao_gasolina.objx ) and (galao_gasolina.objx + tamanho_x_gas >= p_x1))  and galao_gasolina.objy + tamanho_y_gas >= p_x1 and galao_gasolina.objy <= 768 then -- colisao lateral com maquina a esquerda do player
if (galao_gasolina.ocorencia == 1) and  add == false then
 add = true
 galao_gasolina.ocorencia = 0
 id_g = id_g + 5000 
 tocarsom(som.efeito2[5], 1, 1 , false)--som da gasolina

end

end  
  
  if ((galao_gasolina.objx  > p_x1) and (p_x4 >= galao_gasolina.objx ))  and colisao_lateral == 0 and galao_gasolina.objy + tamanho_y_gas >= p_x1 and galao_gasolina.objy <= 768 then-- colisao lateral com maquina a direita do player

if (galao_gasolina.ocorencia == 1) and  add == false then
 add = true
 galao_gasolina.ocorencia = 0
 id_g = id_g + 5000 
 tocarsom(som.efeito2[5], 1, 1 , false)--som da gasolina
end

end  

-----------------------------------------------colisao com prius
colisao = 0
colisao_lateral = 0
if (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3 <= p_x2) and (m_x4 >= p_x1) )  then

colisao = 1
elseif (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3 >= p_x2) or (m_x4 <= p_x1) ) then
colisao = 0

end

if  yd_prius == 1 then 
  
  if ((p_x1 > m_x1) and (m_x2 >= p_x1))  and colisao_lateral == 0  and m_y1 <= 580 then -- colisao lateral com maquina a esquerda do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x + 100
    car_camihonet.x = car_camihonet.x + 110 
    car_prius.x = car_prius.x + 105
    car_teste_maquina.x = car_teste_maquina.x - 100
    colisao_lateral = 1
  end  
  
  if ((m_x1 > p_x1) and (p_x4 >= m_x1))  and colisao_lateral == 0 and m_y1 <= 580 then-- colisao lateral com maquina a direita do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x - 100
    car_camihonet.x = car_camihonet.x - 110
    car_prius.x = car_prius.x - 105
    car_teste_maquina.x = car_teste_maquina.x + 100
    colisao_lateral = 1
  end  
  
end  
---------------------------------------------------------colisao com yaris
if (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3_yaris <= p_x2) and (m_x4_yaris >= p_x1) )  then

colisao = 1
elseif (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3_yaris >= p_x2) or (m_x4_yaris <= p_x1) ) then
colisao = 0

end

if  yd_yaris == 1 then 
  
  if ((p_x1 > m_x1_yaris) and (m_x2_yaris >= p_x1))  and colisao_lateral == 0  and m_y1_yaris <= 580 then -- colisao lateral com maquina a esquerda do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x - 100
    car_camihonet.x = car_camihonet.x + 110 
    car_prius.x = car_prius.x + 105
    colisao_lateral = 1
  end  
  
  if ((m_x1_yaris > p_x1) and (p_x4 >= m_x1_yaris))  and colisao_lateral == 0 and m_y1_yaris <= 580 then-- colisao lateral com maquina a direita do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x + 100
    car_camihonet.x = car_camihonet.x - 110
    car_prius.x = car_prius.x - 105
    colisao_lateral = 1
  end  
  
end
------------------------------------------colisao com camihonet
if (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3_camihonet <= p_x2) and (m_x4_camihonet >= p_x1) )  then

colisao = 1
elseif (yd_prius == 0.8 or xd_camihonet == 0.8 or yd_yaris == 0.8) and ((m_x3_camihonet >= p_x2) or (m_x4_camihonet <= p_x1) ) then
colisao = 0

end

if  yd_camihonet == 1 then 
  
  if ((p_x1 > m_x1_camihonet) and (m_x2_camihonet >= p_x1))  and colisao_lateral == 0  and m_y1_camihonet <= 580 then -- colisao lateral com maquina a esquerda do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x + 100
    car_camihonet.x = car_camihonet.x - 110 
    car_prius.x = car_prius.x + 105
    colisao_lateral = 1
end  
  
  if ((m_x1_camihonet > p_x1) and (p_x4 >= m_x1_camihonet))  and colisao_lateral == 0 and m_y1_camihonet <= 580 then-- colisao lateral com maquina a direita do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x - 100
    car_camihonet.x = car_camihonet.x + 110
    car_prius.x = car_prius.x - 105
    colisao_lateral = 1
  end  
  
end
----------------------colisao com avanza
if (yd_avanza == 0.8 or yd_yaris_sedan == 0.8) and ((m_x3_avanza <= p_x2) and (m_x4_avanza >= p_x1) )  then

colisao = 1
elseif (yd_avanza == 0.8 or yd_yaris_sedan == 0.8) and ((m_x3_avanza >= p_x2) or (m_x4_avanza <= p_x1) ) then
colisao = 0

end

if  yd_avanza == 1 then 
  
  if ((p_x1 > m_x1_avanza) and (m_x2_avanza >= p_x1))  and colisao_lateral == 0  and m_y1_avanza <= 580 then -- colisao lateral com maquina a esquerda do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x + 300
    car_prius.x = car_prius.x + 305
    car_camihonet.x= car_camihonet.x + 310
    car_avanza.x = car_avanza.x - 300 
    colisao_lateral = 1
  end  
  
  if ((m_x1_avanza > p_x1) and (p_x4 >= m_x1_avanza))  and colisao_lateral == 0 and m_y1_avanza <= 580 then-- colisao lateral com maquina a direita do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x - 300
    car_prius.x = car_prius.x - 305
    car_camihonet.x= car_camihonet.x - 310
    car_avanza.x = car_avanza.x + 300 
    colisao_lateral = 1
  end  
  
end
--------------------colisao com yaris_sedan
if (yd_avanza == 0.8 or yd_yaris_sedan == 0.8) and ((m_x3_yaris_sedan <= p_x2) and (m_x4_yaris_sedan >= p_x1) )  then

colisao = 1
elseif (yd_avanza == 0.8 or yd_yaris_sedan == 0.8) and ((m_x3_yaris_sedan >= p_x2) or (m_x4_yaris_sedan <= p_x1) ) then
colisao = 0

end

if  yd_yaris_sedan == 1 then 
  
  if ((p_x1 > m_x1_yaris_sedan) and (m_x2_yaris_sedan >= p_x1))  and colisao_lateral == 0  and m_y1_yaris_sedan <= 580 then -- colisao lateral com maquina a esquerda do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x + 300
    car_prius.x = car_prius.x + 305
    car_camihonet.x= car_camihonet.x + 310
    car_yaris_sedan.x = car_yaris_sedan.x - 305 
    colisao_lateral = 1
  end  
  
  if ((m_x1_yaris_sedan > p_x1) and (p_x4 >= m_x1_yaris_sedan))  and colisao_lateral == 0 and m_y1_yaris_sedan <= 580 then-- colisao lateral com maquina a direita do player
    tocarsom(som.efeito[4], 1, 1 , false)--colisao
    car_yaris.x = car_yaris.x - 300
    car_prius.x = car_prius.x - 305
    car_camihonet.x= car_camihonet.x - 310
    car_yaris_sedan.x = car_yaris_sedan.x + 305 
    colisao_lateral = 1
  end  
  
end

end
---------------------------centripeta----------------------------------------
function Centripeta()

celeritas_centripeta = indice_curva * (celeritas / 24)
--car_teste_player.x = car_teste_player.x - celeritas_centripeta
if d == true then-- movimento das faixas na horizontal
  if frame_cd == 1 then
  faixa_reta.x = 702.69
  end

  if frame_cd == 2 then
  faixa_reta.x = 718.38
  
end

 if frame_cd == 3 then
  faixa_reta.x = 725
end

 if frame_cd == 4 then
  faixa_reta.x = 733.45
end

 if frame_cd == 5 then
  faixa_reta.x = 741.14
  end

 if frame_cd == 6 then
  faixa_reta.x = 748.83
end

 if frame_cd == 7 then
  faixa_reta.x = 756.52
end

 if frame_cd == 8 then
  faixa_reta.x = 764.21
end

 if frame_cd == 9 then
  faixa_reta.x = 771.9
end

 if frame_cd == 10 then
  faixa_reta.x = 779.59
end

 if frame_cd == 11 then
  faixa_reta.x = 787.28
end

 if frame_cd == 12 then
  faixa_reta.x = 802.66
end

 if frame_cd == 13 then
  faixa_reta.x = 802.66
end

faixa_reta.c = faixa_reta.x - 25  
faixa_reta.c2 = faixa_reta.x - 65
elseif frame_r >= 1 or frame_s >= 1 then 

faixa_reta.x = 695
faixa_reta.c = 695
faixa_reta.c2 = 695

end  

if e == true then
  if frame_cd == 1 then
  faixa_reta.x = 672.31
  end

  if frame_cd == 2 then
  faixa_reta.x = 644.62
end

 if frame_cd == 3 then
  faixa_reta.x = 636.93
end

 if frame_cd == 4 then
  faixa_reta.x = 619.24
end

 if frame_cd == 5 then
  faixa_reta.x = 611.55
  end

 if frame_cd == 6 then
  faixa_reta.x = 602.86
end

 if frame_cd == 7 then
  faixa_reta.x = 591.17
end

 if frame_cd == 8 then
  faixa_reta.x = 587.48
end

 if frame_cd == 9 then
  faixa_reta.x = 580.79
end

 if frame_cd == 10 then
  faixa_reta.x = 572.1
end

 if frame_cd == 11 then
  faixa_reta.x = 564.41
end

 if frame_cd == 12 then
  faixa_reta.x = 556.72
end

 if frame_cd == 13 then
  faixa_reta.x = 541.34
end
faixa_reta.c = faixa_reta.x + 25  
faixa_reta.c2 = faixa_reta.x + 65
elseif frame_r >= 1 or frame_s >= 1 then 

faixa_reta.x = 695
faixa_reta.c = 695
faixa_reta.c2 = 695

end 

if frame_r <= 0 then-- ocorrencia de curva
if cat == 1 and frame_carro == 6 then-- frame_carro variavel que determina qual carro foi escilhido
car_yaris.x = car_yaris.x + celeritas_centripeta

end

if cat == 1 and frame_carro == 4 then
car_prius.x = car_prius.x + celeritas_centripeta

end

if cat == 1 and frame_carro == 2 then
car_camihonet.x = car_camihonet.x + celeritas_centripeta

end

if cat == 2 and s_s == 1 then
car_sport_1_player.x = car_sport_1_player.x + celeritas_centripeta

end

if cat == 2 and s_s == 2 then
car_sport_2_player.x = car_sport_2_player.x + celeritas_centripeta

end

if cat == 2 and s_s == 3 then
car_sport_3_player.x = car_sport_3_player.x + celeritas_centripeta

end
end

end
-----------------------------sistemadeconquista------------------------------------------------
function sistema_conquista()

if cat_p == 2  then--modo de jogo contra-relógio
if p_t == 1  then-- 1 trecho s.s paraiso a sao tomas de aquino
if (constante_aproximacao >= 25600)  and (timer.minuto_time_1 >= 0 and timer.segundo > 0  )  then
  fase_corrida_tempo = 2
  arquivo = io.open ("save_game_perfil.txt", "w")
  arquivo:write (fase_corrida_tempo)
  reset_modo()

elseif ((timer.minuto_time_1 == 0 and timer.segundo == 0  )  and (constante_aproximacao < 25600) ) or (id_g <= 0 and celeritas <= 0 ) then
fase_corrida_tempo = 1
arquivo = io.open ("save_game_perfil.txt", "w")
arquivo:write (fase_corrida_tempo)
reset_modo()

end

end

if p_t == 2  then-- 1 trecho franca a batatais
if (constante_aproximacao >= 49400)  and (timer.minuto_time_2 >= 0  and timer.segundo > 0)   then
  fase_corrida_tempo = 3
  arquivo = io.open ("save_game_perfil.txt", "w")
  arquivo:write (fase_corrida_tempo)
  reset_modo()

elseif ((timer.minuto_time_2 == 0 and timer.segundo == 0 ) and  (constante_aproximacao < 49400)) or (id_g <= 0 and celeritas <= 0 ) then
fase_corrida_tempo = 2
arquivo = io.open ("save_game_perfil.txt", "w")
arquivo:write (fase_corrida_tempo)
reset_modo()
end
end

if p_t == 3  then-- 1 ribeirão a são carlos
if  (constante_aproximacao >= 101000) and (timer.minuto_time_3 >= 0 and timer.segundo > 0 )  then
  fase_corrida_tempo = 4
  arquivo = io.open ("save_game_perfil.txt", "w")
  arquivo:write (fase_corrida_tempo)
  reset_modo()
   


elseif ((timer.minuto_time_3 == 0 and timer.segundo == 0 ) and (constante_aproximacao < 101000)) or (id_g <= 0 and celeritas <= 0 )  then
    fase_corrida_tempo = 3
    arquivo = io.open ("save_game_perfil.txt", "w")
    arquivo:write (fase_corrida_tempo)
    reset_modo()

end
end

end

end
---------------------reset das variaveis dos objetos-------------------------- 
function reset_modo()

 celeritas = 0
 constante_aproximacao = 0
 s_car = true 
 selecao = false
 id_g = 5000
 timer.segundo = 0--resetando timers
 timer.cemaforo = 0 
 frame_car_regular = 3-- variavel que controla frame do carro

--voltando carros a posicção inicial
constante_ap_prius = 1000
constante_ap_yaris = 4000
constante_ap_camihonet = 6000 
constante_ap_avanza = 15000
constante_ap_yaris_sedan = 20000
-- colocando carros na posição inicial em x do player
car_camihonet.x = 800
car_prius.x = 800
car_yaris.x = 800

audio.stop(som.tema_musica[p_t])--pausando a musica da corrida
audio.play(som.tema_musica[0])-- voltando a tocar a musica tema do game
audio.stop(som.motor[1])-- parando motor 
audio.stop(som.motor[2])-- parando motor
audio.stop(som.motor[3])-- parando motor

--resetando objetos genericos  
x_ob = 0.1-- variaveis de escala do objeto placa
y_ob = 0.1
  
x_ob_g = 0.1-- variaveis de escala do objeto galao
y_ob_g = 0.1
  
  
x_ob_p = 0.1
y_ob_p = 0.1
  
arvore_obj = 0.3-- variaveis de escala do objeto vegetação
arvore_obj_2 = 0.3
arvore_obj_3 = 0.3


arvore1_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore1_x2 = 490 

arvore2_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore2_x2 = 490 

arvore3_x = 820 -- posição inicial em x das arvores em cada lado da pista
arvore3_x2 = 490 
arvore_x_unix = 725
arvore_x_unix_2 = 580

teste_y = 520--indice da primeira arvore
teste_y2 = 510--indice da segunda arvore
teste_y3 = 500--indice da teira arvore
teste_y_unix1 = 495
teste_y_unix2 = 435
--frame_arvore = 1
space = 60
space2 = 120
--space3 = 260

placa.objx = 540
placa.objy = 510
placa7_x = 630
placa7_y = 510
tipo_placa = 5
-- quadro da pista
estrada_chave = 1
--faixas
faixa_reta.x = 695
faixa_reta.f1_y = 525
faixa_reta.f2_y = 612

end

if constante_aproximacao > 2213 and (p_c == 1 or p_c == 2) and p_t ~= 1 and cat_p ~= 2 then
reset_objetos()-- função não estruturada
end
if constante_aproximacao > 2062 and (p_c == 3) and p_t ~= 1  and cat_p ~= 2 then
reset_objetos()-- função não estruturada
end


if constante_aproximacao_m > 2213 and (p_c == 1 or p_c == 2) and cat_p ~= 2 then
reset_maquina()-- função não estruturada
end
if constante_aproximacao_m > 2062 and (p_c == 3) and cat_p ~= 2 then
reset_maquina()-- função não estruturada
end

function reset_objetos()

constante_aproximacao = 0-- variavel que mede distancia
arvore1.y = 180
poste1.y = 180
arvore2.y = 250
poste2.y = 250
poste3.y = 350
arvore3.y = 350
poste4.y = 550
arvore4.y = 550
volta_p = volta_p + 1
aux_p = false

end

function reset_maquina()

constante_aproximacao_m = 0
volta_m = volta_m + 1
aux_m = false

end
---------------------movimento do cenario de fundo-----------------------------
function Transicao_fundo()
if indice_curva < 0 and frame_r <= 0 and (velocidade_media > 0) then
 
fundo.c1.x = fundo.c1.x - 0.5 
fundo.c2.x = fundo.c2.x - 0.5 
fundo.c3.x = fundo.c3.x - 0.5 
fundo.c4.x = fundo.c4.x - 0.15 

elseif
 
 indice_curva > 0 and frame_r <= 0 and (velocidade_media > 0) then
 
fundo.c1.x = fundo.c1.x + 0.5 
fundo.c2.x = fundo.c2.x + 0.5 
fundo.c3.x = fundo.c3.x + 0.5 
fundo.c4.x = fundo.c4.x + 0.15 

end

if frame_s == 1 then

fundo.c1.y = 300
fundo.c2.y = 300
fundo.c3.y = 300

elseif frame_s == 2 then

fundo.c1.y = 305
fundo.c2.y = 305
fundo.c3.y = 305

elseif frame_s == 3 then

fundo.c1.y = 310
fundo.c2.y = 310
fundo.c3.y = 310

elseif frame_s == 4 then

fundo.c1.y = 315
fundo.c2.y = 315
fundo.c3.y = 315

elseif frame_s == 5 then

fundo.c1.y = 320
fundo.c2.y = 320
fundo.c3.y = 320

elseif frame_s == 6 then

fundo.c1.y = 325
fundo.c2.y = 325
fundo.c3.y = 325

elseif frame_s == 7 then

fundo.c1.y = 330
fundo.c2.y = 330
fundo.c3.y = 330

elseif frame_s == 8 then

fundo.c1.y = 335
fundo.c2.y = 335
fundo.c3.y = 335

elseif frame_s == 9 then

fundo.c1.y = 340
fundo.c2.y = 340
fundo.c3.y = 340

elseif frame_s == 10 then

fundo.c1.y = 345
fundo.c2.y = 345
fundo.c3.y = 345

elseif frame_s == 11 then

fundo.c1.y = 350
fundo.c2.y = 350
fundo.c3.y = 350

elseif frame_s == 12 then

fundo.c1.y = 355
fundo.c2.y = 355
fundo.c3.y = 355

end

if frame_s < 1 then
fundo.c1.y = 295
fundo.c2.y = 295
fundo.c3.y = 295

end


end

function Profundidade_tamanho()--cria ilusão de profundidade alterando a coordenada y e 
      if frame_carro ~= 4 then
      if constante_ap_prius - constante_aproximacao <= 100 and colisao == 0 then
       xd_prius = 1
       yd_prius = 1
       
      elseif
      constante_ap_prius - constante_aproximacao >= 100 and  constante_ap_prius - constante_aproximacao <= 199 and colisao == 1 then
       xd_prius = 0.8
       yd_prius = 0.8
       car_teste_maquina.y = 560
       car_teste_maquina.x = 800
       
       
     elseif
     constante_ap_prius - constante_aproximacao >= 200  and constante_ap_prius - constante_aproximacao < 300 then
       xd_prius = 0.5
       yd_prius = 0.5
      car_teste_maquina.y = 555
      car_teste_maquina.x = 780
      
      elseif
      constante_ap_prius - constante_aproximacao >= 300  and constante_ap_prius - constante_aproximacao < 400 then
       xd_prius = 0.432
       yd_prius = 0.432
       car_teste_maquina.y = 545 
        car_teste_maquina.x = 760
      elseif
      constante_ap_prius - constante_aproximacao >= 400  and constante_ap_prius - constante_aproximacao < 500 then
       xd_prius = 0.369
       yd_prius = 0.369
       car_teste_maquina.y = 535 
       car_teste_maquina.x = 740
         
      elseif
      constante_ap_prius - constante_aproximacao >= 500  and constante_ap_prius - constante_aproximacao < 600 then
       xd_prius = 0.27
       yd_prius = 0.27
       car_teste_maquina.x = 720
       car_teste_maquina.y = 525
           
      elseif
      (constante_ap_prius - constante_aproximacao >= 600 and constante_ap_prius - constante_aproximacao <= 700) and     frame_r == 5 then
       xd_prius = 0.102
       yd_prius = 0.102
      car_teste_maquina.y = 515 
      car_teste_maquina.x = 700
       
    end
   
    
end


  if frame_carro ~= 6 then
if constante_ap_yaris - constante_aproximacao <= 100 and colisao == 0 then
  
       xd_yaris = 1
       yd_yaris = 1
       
     elseif
      constante_ap_yaris - constante_aproximacao >= 100 and  constante_ap_yaris - constante_aproximacao <= 199  and colisao == 1 then
       xd_yaris = 0.8
       yd_yaris = 0.8
       car_yaris.y = 560
       car_yaris.x = 800
       
       
     elseif
     constante_ap_yaris - constante_aproximacao >= 200  and constante_ap_yaris - constante_aproximacao < 300 then
       xd_yaris = 0.5
       yd_yaris = 0.5
      car_yaris.y = 555
      car_yaris.x = 780
      

      elseif
      constante_ap_yaris - constante_aproximacao >= 300  and constante_ap_yaris - constante_aproximacao < 400 then
       xd_yaris = 0.432
       yd_yaris = 0.432
       car_yaris.y = 545 
        car_yaris.x = 760
      elseif
      constante_ap_yaris - constante_aproximacao >= 400  and constante_ap_yaris - constante_aproximacao < 500 then
       xd_yaris = 0.369
       yd_yaris = 0.369
       car_yaris.y = 535 
       car_yaris.x = 740
         
      elseif
      constante_ap_yaris - constante_aproximacao >= 500  and constante_ap_yaris - constante_aproximacao < 600 then
       xd_yaris = 0.27
       yd_yaris = 0.27
       car_yaris.x = 720
       car_yaris.y = 525
           
      elseif
      (constante_ap_yaris - constante_aproximacao >= 600 and constante_ap_yaris - constante_aproximacao <= 700) and     frame_r == 5 then
       xd_yaris = 0.102
       yd_yaris = 0.102
      car_yaris.y = 515 
      car_yaris.x = 700
       
    end
      
    
    
    end
    
    
   
    if frame_carro ~= 2 then
   if constante_ap_camihonet - constante_aproximacao <= 100 and colisao == 0 then
       xd_camihonet = 1
       yd_camihonet = 1
       
     elseif
      constante_ap_camihonet - constante_aproximacao >= 100 and  constante_ap_camihonet - constante_aproximacao <= 199 and colisao == 1 then
       xd_camihonet = 0.8
       yd_camihonet = 0.8
       car_camihonet.y = 560
       car_camihonet.x = 800
       
       
     elseif
     constante_ap_camihonet - constante_aproximacao >= 200  and constante_ap_camihonet - constante_aproximacao < 300 then
       xd_camihonet = 0.5
       yd_camihonet = 0.5
      car_camihonet.y = 555
      car_camihonet.x = 780
      

      elseif
      constante_ap_camihonet - constante_aproximacao >= 300  and constante_ap_camihonet - constante_aproximacao < 400 then
       xd_camihonet = 0.432
       yd_camihonet = 0.432
       car_camihonet.y = 545 
        car_camihonet.x = 760
      elseif
      constante_ap_camihonet - constante_aproximacao >= 400  and constante_ap_camihonet - constante_aproximacao < 500 then
       xd_camihonet = 0.369
       yd_camihonet = 0.369
       car_camihonet.y = 535 
       car_camihonet.x = 740
         
      elseif
      constante_ap_camihonet - constante_aproximacao >= 500  and constante_ap_camihonet - constante_aproximacao < 600 then
       xd_camihonet = 0.27
       yd_camihonet = 0.27
       car_camihonet.x = 720
       car_camihonet.y = 525
           
      elseif
      (constante_ap_camihonet - constante_aproximacao >= 600 and constante_ap_camihonet - constante_aproximacao <= 700) and     frame_r == 5 then
       xd_camihonet = 0.102
       yd_camihonet = 0.102
      car_camihonet.y = 515 
      car_camihonet.x = 700
       
    end
     
    
  end
  
  
   -- carros no sentido oposto
  if constante_ap_avanza - constante_aproximacao <= 50 then
       xd_avanza = 1
       yd_avanza = 1
       car_avanza.y = 600
     -- constante_ap_avanza = 14000-- joga o carro para outra posiçao na pista

  
  elseif constante_ap_avanza - constante_aproximacao <= 100 then
       xd_avanza = 1
       yd_avanza = 1
       car_avanza.y = 570
      
     elseif
      constante_ap_avanza - constante_aproximacao >= 100 and  constante_ap_avanza - constante_aproximacao <= 199 then
       xd_avanza = 0.8
       yd_avanza = 0.8
       car_avanza.y = 560
       car_avanza.x = 180
       
       
     elseif
     constante_ap_avanza - constante_aproximacao >= 200  and constante_ap_avanza - constante_aproximacao < 300 then
       xd_avanza = 0.5
       yd_avanza = 0.5
      car_avanza.y = 555
      car_avanza.x = 300
      

      elseif
      constante_ap_avanza - constante_aproximacao >= 300  and constante_ap_avanza - constante_aproximacao < 400 then
       xd_avanza = 0.432
       yd_avanza = 0.432
       car_avanza.y = 545 
        car_avanza.x = 380
      elseif
      constante_ap_avanza - constante_aproximacao >= 400  and constante_ap_avanza - constante_aproximacao < 500 then
       xd_avanza = 0.369
       yd_avanza = 0.369
       car_avanza.y = 535 
       car_avanza.x = 460
         
      elseif
      constante_ap_avanza - constante_aproximacao >= 500  and constante_ap_avanza - constante_aproximacao < 600 then
       xd_avanza = 0.27
       yd_avanza = 0.27
       car_avanza.x = 560
       car_avanza.y = 525
           
      elseif
      (constante_ap_avanza - constante_aproximacao >= 600 and constante_ap_avanza - constante_aproximacao <= 700) and     frame_r == 5 then
       xd_avanza = 0.102
       yd_avanza = 0.102
      car_avanza.y = 515 
      car_avanza.x = 680
       
    end
    
      if constante_ap_yaris_sedan - constante_aproximacao <= 50 then
       xd_yaris_sedan = 1
       yd_yaris_sedan = 1
       car_yaris_sedan.y = 600
       --constante_ap_yaris_sedan = 18000-- joga o carro para outra posição na pista

  elseif constante_ap_yaris_sedan - constante_aproximacao <= 100 then
       xd_yaris_sedan = 1
       yd_yaris_sedan = 1
       car_yaris_sedan.y = 570
      
     elseif
      constante_ap_yaris_sedan - constante_aproximacao >= 100 and  constante_ap_yaris_sedan - constante_aproximacao <= 199 then
       xd_yaris_sedan = 0.8
       yd_yaris_sedan = 0.8
       car_yaris_sedan.y = 560
       car_yaris_sedan.x = 180
       
       
     elseif
     constante_ap_yaris_sedan - constante_aproximacao >= 200  and constante_ap_yaris_sedan - constante_aproximacao < 300 then
       xd_yaris_sedan = 0.5
       yd_yaris_sedan = 0.5
      car_yaris_sedan.y = 555
      car_yaris_sedan.x = 300
      

      elseif
      constante_ap_yaris_sedan - constante_aproximacao >= 300  and constante_ap_yaris_sedan - constante_aproximacao < 400 then
       xd_yaris_sedan = 0.432
       yd_yaris_sedan = 0.432
       car_yaris_sedan.y = 545 
        car_yaris_sedan.x = 380
      elseif
      constante_ap_yaris_sedan - constante_aproximacao >= 400  and constante_ap_yaris_sedan - constante_aproximacao < 500 then
       xd_yaris_sedan = 0.369
       yd_yaris_sedan = 0.369
       car_yaris_sedan.y = 535 
       car_yaris_sedan.x = 460
         
      elseif
      constante_ap_yaris_sedan - constante_aproximacao >= 500  and constante_ap_yaris_sedan - constante_aproximacao < 600 then
       xd_yaris_sedan = 0.27
       yd_yaris_sedan = 0.27
       car_yaris_sedan.x = 560
       car_yaris_sedan.y = 525
           
      elseif
      (constante_ap_yaris_sedan - constante_aproximacao >= 600 and constante_ap_yaris_sedan - constante_aproximacao <= 700) and     frame_r == 5 then
       xd_yaris_sedan = 0.102
       yd_yaris_sedan = 0.102
      car_yaris_sedan.y = 515 
      car_yaris_sedan.x = 680
       
    end
    
  
  end  

end

function love.draw()

local corecao_c = 0-- coreção da posição da vegetação no eixo x em função do desenho de curva
--local corecao_c_e = 0-- coreção da posição da vegetação no eixo x em função do desenho de curva

if selecao  == true then
timer_modo()

---------------------------------asfalto----------------------------------------------------------------------------------
if (cat_p == 1 ) or (cat_p == 2)then -- condição de desenho para modo de  game  circuito e contra-relogio

 gr.draw(estrada.fundo, estrada.x * px, estrada.y * py,_,px,py)
 local escalonamento_1 = 0
 local escalonamento_2 = 0 
 local escalonamento_3 = 0
  
 if e == true then
   escalonamento_3 =  140
   escalonamento_2 = 75
   escalonamento_1 = 20
   
 elseif d == true then
    escalonamento_3 = - 140
    escalonamento_2 = -75
    escalonamento_1 = - 20
 elseif d == false and e == false then
    escalonamento_3 = 0
    escalonamento_1 = 0
    escalonamento_2 = 0
   end
    
 if e == true then 
   
   fator_rotacao = - 0.04
 elseif d == true then
   
   fator_rotacao = 0.04
   
   end
   
 if  estrada_chave == 2 then
  if  faixa_reta.f1_y >= 540 then
 gr.draw(faixa_reta[1], ((faixa_reta.x - 3) + escalonamento_1) * px,  faixa_reta.f1_y * py,frame_cd * fator_rotacao,1.5 * px, 1.5 * py)-- faixa menor aumentada 
    elseif faixa_reta.f1_y <= 540 and frame_r >= 1 then
      gr.draw(faixa_reta[1], (faixa_reta.x - 3) * px,  faixa_reta.f1_y * py,frame_cd * fator_rotacao,px,py)   
    end

 gr.draw(faixa_reta[2], ((faixa_reta.x - 7) + escalonamento_2) *px, faixa_reta.f2_y * py, frame_cd * fator_rotacao,_,px,py )
  end
 if estrada_chave == 1 then 
 gr.draw(faixa_reta[2], ((faixa_reta.x - 7) + escalonamento_2) * px,  faixa_reta.f2_q2_y * py, frame_cd * fator_rotacao,px,py )
 gr.draw(faixa_reta[3], ((faixa_reta.x - 7) + escalonamento_3) * px, faixa_reta.f3_q2_y * py, frame_cd * fator_rotacao,px,py)
 
  end
 gr.draw(cenario[estrada_chave],estrada.x * px,estrada.y * py,_,px,py) 
 
end

if (cat_p == 2 and (p_t >= 1 ) ) then-- trecho1

if frame_r >= 1 and frame_s == 0   then

gr.draw(reta_regular[frame_r], reta_regular.x * px, reta_regular.y * py,_,px,py)-- retas

end
----------------subida--------------------------------
if frame_s >= 1 then

if frame_s == 1 then
subi.x = 0
subi.y = 525
end
if frame_s == 2 then
subi.x = 0
subi.y = 530
end
if frame_s == 3 then
subi.x = 0
subi.y = 535
end
if frame_s == 4 then
subi.x = 0
subi.y = 540
end
if frame_s == 5 then
subi.x = 0
subi.y = 545
end
if frame_s == 6 then
subi.x = 0
subi.y = 550
end
if frame_s == 7 then
subi.x = 0
subi.y = 555
end
if frame_s == 8 then
subi.x = 0
subi.y = 560
end
if frame_s == 9 then
subi.x = 0
subi.y = 565
end
if frame_s == 10 then
subi.x = 0
subi.y = 570
end
if frame_s == 11 then
subi.x = 0
subi.y = 575
end
if frame_s == 18 then
subi.x = 0
subi.y = 580
end
gr.draw(subi[frame_s],subi.x *px , subi.y * py,_,px,py)
gr.print(frame_s, 500, 500)
end
---------------------curva para a esquerda-----------------------------------
if e == true then

gr.draw(curva_e[frame_cd], curva_e.x * px, curva_e.y * py,_,px,py)
corecao_c = - 20-- variavel responsavel por corrigir posição da vegetação no eixo x em função da ocorencia de curva
end
-----------------curva para a direita------------------------------------------------
if d == true then

gr.draw(curva_d[frame_cd], curva_d.x * px, curva_d.y * py,_,px,py)
corecao_c =  20-- variavel responsavel por corrigir posição da vegetação no eixo x em função da ocorencia de curva
end

end
if d == false and e == false then
  corecao_c = 0-- variavel responsavel por corrigir posição da vegetação no eixo x em função da ocorencia de curva
end 

if galao_gasolina.ocorencia == 1 then
   gr.draw(galao_gasolina[1], galao_gasolina.objx * px , galao_gasolina.objy *py,_,(x_ob_g/ 4) *px, (y_ob_g / 4) * py)

end  
-----fundo----------------------------------------------------
if  (cat_p == 2 and p_t == 1)then -- paraiso - sao tomas de aquino
  gr.draw(fundo[1], 0, 0,_,px,py)
	gr.draw(fundo[4], fundo.c4.x * px, fundo.c4.y *py,_,px,py)
	gr.draw(fundo[2], fundo.c1.x * px, fundo.c1.y * py,_,px,py)
	gr.draw(fundo[3], fundo.c2.x * px, fundo.c2.y * py,_,px,py)
  gr.draw(fundo[3], fundo.c3.x * px, fundo.c3.y * py,_,px,py)
 end
 
 if (cat_p == 2 and p_t == 3) then-- ribeirao saõ carlos
  gr.draw(fundo[0], 0, 0,_,px,py)
  gr.draw(fundo[6],fundo.c2.x * px, (fundo.c2.y+ 139) * py,_,px,py)
  gr.draw(fundo[5],fundo.c1.x * px, (fundo.c1.y+ 139) * py,_,px,py)
  gr.draw(fundo[6],fundo.c3.x * px, (fundo.c3.y+ 139) * py,_,px,py)
 end
 
  if (cat_p == 2 and p_t == 2) then-- franca - batatais
  gr.draw(fundo[7], 0, 0,_,px,py)
  gr.draw(fundo[9], fundo.c2.x * px, fundo.c2.y * py,_,px,py)
  gr.draw(fundo[8], fundo.c1.x * px, fundo.c1.y * py,_,px,py)
  gr.draw(fundo[9], fundo.c3.x * px, fundo.c3.y * py,_,px,py)
 
 end
-------------------------objetos---------------------------------------------------------------------------------------------
if (cat_p == 2 and p_t == 2) then--franca - batatais

if constante_aproximacao < 5000 or 
	constante_aproximacao >= 40001 and constante_aproximacao <= 49400 then
	
	   
   if   teste_y >= 520  and (teste_y +  40 * arvore_obj) > subi.y   then
		for cont = arvore1_x , 1366, (space - 20) * arvore_obj do
		gr.draw(arvore.arbusto[1],(cont - 40) + corecao_c , teste_y ,_,arvore_obj, arvore_obj) -- linha de vegetação a direita
		end
		for cont = arvore1_x2   , - 80 , - (space - 20)* arvore_obj do  
		gr.draw(arvore.arbusto[1], (cont  + 90) + corecao_c , teste_y , _, arvore_obj,arvore_obj)-- linha de vegetação a esquerda
  end
end
  
  
     if   teste_y2 >= 520 and (teste_y +  (40 * arvore_obj_2) > subi.y )  then
		for cont = arvore2_x , 1366, (space - 20) * arvore_obj_2 do
		gr.draw(arvore.arbusto[2], (cont - 40) + corecao_c , teste_y2     ,_,arvore_obj_2, arvore_obj_2)
		end
		for cont = arvore2_x2   , - 80 , - (space - 20) * arvore_obj_2 do
		
		gr.draw(arvore.arbusto[2], (cont  + 90) + corecao_c , teste_y2  , _, arvore_obj_2,arvore_obj_2)
  end
end


   if   teste_y3 >= 520 and (teste_y +  (40 * arvore_obj_3) > subi.y )   then
		for cont = arvore3_x , 1366, (space - 20) * arvore_obj_3 do
		gr.draw(arvore.arbusto[3], (cont - 40) + corecao_c , teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space - 20) * arvore_obj_3 do
		
		gr.draw(arvore.arbusto[3], (cont  + 90) + corecao_c , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end
		
  end

	if constante_aproximacao >= 5001 and constante_aproximacao <= 10000 or 
	constante_aproximacao >= 30001 and constante_aproximacao <= 40000 or
  constante_aproximacao >= 20001 and constante_aproximacao <= 30000 
	then
	
	 
		   if   teste_y >= 520  and (teste_y +  (40 * arvore_obj) > subi.y )  then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.cafe[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) * arvore_obj do
		
		gr.draw(arvore.cafe[1], (cont - 130) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
  end
end

		
  end

  	if constante_aproximacao <= 20000 and constante_aproximacao >= 10001  then
	
	 
   if   teste_y >= 520 and (teste_y +  (40 * arvore_obj) > subi.y ) then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) *arvore_obj do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
  end
end
  
  
   if   teste_y3 >= 520 and (teste_y +  (40 * arvore_obj_3) > subi.y )  then
		for cont = arvore3_x , 1366, (space + 10) * arvore_obj_3 do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space + 10)  * arvore_obj_3 do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end

		
		end

   gr.draw(placa[tipo_placa],placa.objx, placa.objy,_,x_ob, y_ob)
   
end


if (cat_p == 2 and p_t == 3) then--ribeirao - sao carlos
  
	if constante_aproximacao < 10000  or
	constante_aproximacao >= 80001 and constante_aproximacao <= 101000 then

	 
	
   if   teste_y >= 520 and (teste_y +  (40 * arvore_obj) > subi.y )  then
		for cont = arvore1_x , 1366, (space - 20) * arvore_obj do
		gr.draw(arvore.arbusto[1], (cont - 40) + corecao_c, teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space - 20)* arvore_obj do
		
		gr.draw(arvore.arbusto[1], (cont  + 90) + corecao_c , teste_y , _, arvore_obj,arvore_obj)
  end
end
  
  
     if   teste_y2 >= 520 and (teste_y +  (40 * arvore_obj_2) > subi.y )  then
		for cont = arvore2_x , 1366, (space - 20) * arvore_obj_2 do
		gr.draw(arvore.arbusto[2], (cont - 40) + corecao_c, teste_y2     ,_,arvore_obj_2, arvore_obj_2)
		end
		for cont = arvore2_x2   , - 80 , - (space - 20) * arvore_obj_2 do
		
		gr.draw(arvore.arbusto[2], (cont  + 90) + corecao_c , teste_y2  , _, arvore_obj_2,arvore_obj_2)
  end
end

   if   teste_y3 >= 520 and (teste_y +  (40 * arvore_obj_3) > subi.y )  then
		for cont = arvore3_x , 1366, (space - 20) * arvore_obj_3 do
		gr.draw(arvore.arbusto[3], (cont - 40) + corecao_c, teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space - 20) * arvore_obj_3 do
		
		gr.draw(arvore.arbusto[3], (cont  + 90) + corecao_c , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end
		
  end
  
  if constante_aproximacao <= 20000 and constante_aproximacao > 10001 or 
	constante_aproximacao >= 30001 and constante_aproximacao <= 40000 or
	constante_aproximacao >= 50001 and constante_aproximacao <= 80000	
	then
	
	    if   teste_y >= 520 and (teste_y +  (40 * arvore_obj) > subi.y )  then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.cafe[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) * arvore_obj do
		
		gr.draw(arvore.cafe[1], (cont - 130) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
  end
end
  

		
  end
  
  if constante_aproximacao <= 30001 and constante_aproximacao > 20001 or 
	constante_aproximacao >= 40001 and constante_aproximacao <= 50000 then
	
	 
	
   if   teste_y >= 520 and (teste_y +  (40 * arvore_obj) > subi.y )  then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) *arvore_obj do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
  end
end
  
   if   teste_y3 >= 520 and (teste_y +  (40 * arvore_obj_3) > subi.y )  then
		for cont = arvore3_x , 1366, (space + 10) * arvore_obj_3 do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space + 10)  * arvore_obj_3 do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end
  
  end
  
   gr.draw(placa[tipo_placa],placa.objx, placa.objy,_,x_ob, y_ob)
  end
  
if (cat_p == 2 and p_t == 1) then-- s.s paraiso - sao tomas de aquino
if  constante_aproximacao >= 200 then--placa de saida da cidade

if placa1y >= 380 and placa1y <= 405    then

gr.draw(placa[1], placa1x, placa1y)

else
		if placa1y >= 406 and placa2y < 292 then
		gr.draw(placa[2], placa2x, placa2y)
	
		else
			if placa2y >= 292 and placa3y < 170 then
			gr.draw(placa[3], placa3x, placa3y)
		
			else
			if placa3y >= 170 and placa4y < 150  then
			gr.draw(placa[4], placa4x, placa4y)
			
			end
			
			end
		
		end

end

end

	if constante_aproximacao < 900 
	or constante_aproximacao >= 12001 and constante_aproximacao <= 14000 
  or constante_aproximacao >= 18001 and constante_aproximacao <= 20000 then  
		
   if   teste_y >= 520 and (teste_y +  (40 * arvore_obj) > subi.y )  then
		for cont = arvore1_x , 1366, (space - 20) * arvore_obj do
		gr.draw(arvore.arbusto[1], (cont - 40) + corecao_c, teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space - 20)* arvore_obj do
		
		gr.draw(arvore.arbusto[1], (cont  + 90) + corecao_c , teste_y , _, arvore_obj,arvore_obj)
  end
end

     if   teste_y2 >= 520  and  (teste_y +  (40 * arvore_obj_2) > subi.y )  then
		for cont = arvore2_x , 1366, (space - 20) * arvore_obj_2 do
		gr.draw(arvore.arbusto[2], (cont - 40) + corecao_c, teste_y2     ,_,arvore_obj_2, arvore_obj_2)
		end
		for cont = arvore2_x2   , - 80 , - (space - 20) * arvore_obj_2 do
		
		gr.draw(arvore.arbusto[2], (cont  + 90) + corecao_c , teste_y2  , _, arvore_obj_2,arvore_obj_2)
  end
end

   if   teste_y3 >= 520  and  (teste_y +  (40 * arvore_obj_3) > subi.y )   then
		for cont = arvore3_x , 1366, (space - 20) * arvore_obj_3 do
		gr.draw(arvore.arbusto[3], (cont - 40) + corecao_c, teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space - 20) * arvore_obj_3 do
		
		gr.draw(arvore.arbusto[3], (cont  + 90) + corecao_c , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end

		end

--------------------------------vegetação----------------------------------------------
	if constante_aproximacao <= 2000 and constante_aproximacao > 901 or 
	   constante_aproximacao >= 20001 and constante_aproximacao <= 22000 or
     constante_aproximacao >= 14001 and constante_aproximacao <= 16000  or
     constante_aproximacao >= 16001 and constante_aproximacao <= 18000 
     then
	 
   if   teste_y >= 520  and  (teste_y +  (40 * arvore_obj) > subi.y )   then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.cafe[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) * arvore_obj do
		
		gr.draw(arvore.cafe[1], (cont - 130) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
    end
  end
  
end		
		
		
	if constante_aproximacao >= 2001 and constante_aproximacao <= 5000 or 
	 constante_aproximacao >= 22001 and constante_aproximacao <= 25600 or
   constante_aproximacao >= 8001 and constante_aproximacao <= 12000 or
	 constante_aproximacao >= 5001 and constante_aproximacao <= 8000  then
  
   if   teste_y >= 520  and (teste_y +  (40 * arvore_obj) > subi.y )    then
		for cont = arvore1_x , 1366, (space + 10) * arvore_obj do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y    ,_,arvore_obj, arvore_obj)
		end
		for cont = arvore1_x2   , - 80 , - (space + 10) *arvore_obj do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y , _, arvore_obj,arvore_obj)
  end
end
  
   if   teste_y3 >= 520  and  (teste_y +  (40 * arvore_obj_3) > subi.y )   then
		for cont = arvore3_x , 1366, (space + 10) * arvore_obj_3 do
		gr.draw(arvore.arbusto_fb[1], (cont + 110) + corecao_c , teste_y3     ,_,arvore_obj_3, arvore_obj_3)
		end
		for cont = arvore3_x2   , - 80 , - (space + 10)  * arvore_obj_3 do
		
		gr.draw(arvore.arbusto_fb[1], (cont - 110) + corecao_c  , teste_y3  , _, arvore_obj_3,arvore_obj_3)
  end
end
  
end	
	  
  gr.draw(galao_gasolina[1], 1000,10,_,0.5,0.5) 
  gr.draw(galao_gasolina[2], 1060,20,_,0.5,0.5) 
  gr.print((id_g/ 1000) - ((id_g/ 1000) % 0.01), 1100,10  ) 
  
 --placas de sinalização
 gr.draw(placa[tipo_placa],placa.objx, placa.objy,_,x_ob, y_ob)

 end
 
-----------estado do game---------------------------------
  gr.draw(velocimetro, 0, 0)-- velocimetro

  if c_m > 0 and c_m <= 3 then
  gr.draw( cemaforo[c_m], 640, 50 )-- cemaforo
  end
  
if frame_carro == 6 then
if marcha >= 1   then
 
  gr.draw(indice_cor[1], 150,115)

if velocidade_media > 19  then
gr.draw(indice_cor[1], 150,110)
end
end
if marcha >= 2 then
 
gr.draw(indice_cor[2], 150,105)

if velocidade_media > 57.5  then
gr.draw(indice_cor[2], 150,100)
end
end
if marcha >= 3 then
  
gr.draw(indice_cor[3], 150,95)
if velocidade_media > 96 then
gr.draw(indice_cor[3], 150,90)
end
end
if marcha >= 4 then
gr.draw(indice_cor[4], 150,85)
if velocidade_media > 116.25 then
gr.draw(indice_cor[4], 150,80)
end
end
end

if frame_carro == 2 or frame_carro == 4 then
if marcha >= 1   then
 
gr.draw(indice_cor[1], 150,115)

if velocidade_media > 20  then
gr.draw(indice_cor[1], 150,110)
end
end
if marcha >= 2 then
 
gr.draw(indice_cor[2], 150,105)

if velocidade_media > 60  then
gr.draw(indice_cor[2], 150,100)
end
end
if marcha >= 3 then
  
gr.draw(indice_cor[3], 150,95)
if velocidade_media > 100 then
gr.draw(indice_cor[3], 150,90)
end
end
if marcha >= 4 then
gr.draw(indice_cor[4], 150,85)
if velocidade_media > 130 then
gr.draw(indice_cor[4], 150,80)
end
end
end

gr.setFont(fonte_velocimetro)
if selecao == false then
gr.setFont(fonte_texto)
end
gr.draw(speed, 70, 50)
gr.printf(math.floor(velocidade_media), 70, 80, 300)
gr.draw(km, 70, 120)
gr.print(marcha, 90, 140)

gr.draw(galao_gasolina[1], 1000,10,_,0.5,0.5) 
gr.draw(galao_gasolina[2], 1060,20,_,0.5,0.5) 
gr.print((id_g/ 1000) - ((id_g/ 1000) % 0.01), 1100,10  ) 

--------------------carros de teste---------------------

  if e == true then
  x_d = 4
  end
  if d == true then
  x_d = 2
end  
if frame_r >= 1 then
x_d = 3
end

   if constante_ap_yaris_sedan - constante_aproximacao <= 701 and visible_yaris_sedan == true and car_yaris_sedan.y <= 580  then
    if x_d == 2 then
    x_d = 4 
    end
    if x_d == 4 then
    x_d = 2
    end
 gr.draw(car_yaris_sedan[x_d], car_yaris_sedan.x, car_yaris_sedan.y ,_, xd_yaris_sedan, yd_yaris_sedan)
end
 
  if constante_ap_avanza - constante_aproximacao <= 701 and visible_avanza == true and car_avanza.y <= 580  then
    if x_d == 2 then
    x_d = 4 
    end
    if x_d == 4 then
    x_d = 2
    end
 gr.draw(car_avanza[x_d], car_avanza.x, car_avanza.y ,_, xd_avanza, yd_avanza)
end
 
 if constante_ap_yaris - constante_aproximacao <= 701 and visible_yaris == true and car_yaris.y <= 580  and frame_carro ~= 6 then
 
 gr.draw(car_yaris[x_d], car_yaris.x, car_yaris.y ,_, xd_yaris, yd_yaris)
end

 if constante_ap_camihonet - constante_aproximacao <= 701 and visible_camihonet == true and car_camihonet.y <= 580  and frame_carro ~= 2  then
 
 gr.draw(car_camihonet[x_d], car_camihonet.x, car_camihonet.y ,_, xd_camihonet, yd_camihonet)
 end
 if constante_ap_prius - constante_aproximacao <= 701  and visible_prius == true and car_teste_maquina.y <= 580  and frame_carro ~= 4 then
 gr.draw(car_prius[x_d], car_teste_maquina.x , car_teste_maquina.y ,_, xd_prius, yd_prius)--dist 0
 
end

if (cat == 1) then-- para 

if frame_carro == 6  then
		gr.draw(car_yaris[frame_car_regular],car_yaris.x,car_yaris.y)
	end

if frame_carro == 4 then
		gr.draw(car_prius[frame_car_regular], car_prius.x, car_prius.y)
end

if frame_carro == 2  then
   gr.draw(car_camihonet[frame_car_regular], car_camihonet.x, car_camihonet.y)

end

end

if (cat == 2) then-- para carros sport

if s_s == 1 then
		gr.draw(car_sport_1_player.img, car_sport_1_player.x, car_sport_1_player.y)

end

if s_s == 2 then
		gr.draw(car_sport_2_player.img, car_sport_2_player.x, car_sport_2_player.y)
end

if s_s == 3 then
		gr.draw(car_sport_3_player.img, car_sport_3_player.x, car_sport_3_player.y)
end

end

end
--tela de aprsentação
if (start == false) then
  
  if timer.apresetacao <= 10 then
  gr.draw(indice[5], 0, 0)
    end
  
  if timer.apresetacao >= 11 and timer.apresetacao <= 16 then
  gr.draw(indice[6], 0, 0)
    end
  gr.print(math.floor(timer.apresetacao), 0, 0)
  end

--tela inicial
if (start == false and timer.apresetacao >= 17)  then
  
  gr.draw(capa, 0, 0)
  gr.setFont(fonte_velocimetro)
  gr.draw(status[3], x_t, y_t)--transparencia 

  if  fase_corrida_tempo > 1 then
 
  gr.draw(status[2], 533, 450)
    else
  gr.draw(status[1], 533, 450)
  
  end

end
--------------------------seleção do tipo de  marcas
	if (start == true and s_car == false) then
	local x , y-- tela seleção das marcas
	x = 433
	y = 230
	d = 1
	dx = 480.5
	b = 2
	odx = 1166
	ody = 500
	oex = 100
	oey = 500
	gr.draw(categoria, 0, 0)
	if s == true then
	x = 700
	y = 80
	d = 2
	dx = 555.5
	b = 3
	gr.draw(faixa_selecao[3], 0, 0)
	end
	if cat > 7  then  
	od = 2
	oe = 3
	end
	if (cat >= 2 and cat <= 7) then
	od = 1
	oe = 3
	end	
	if cat <= 1  then
	od = 1
	oe = 4
	end
	gr.draw(faixa_selecao[1], 0, 0)
	gr.draw(descricao[d], dx, 0)
	gr.draw(faixa_selecao[2], 0, 700)
  if s == false then
	gr.draw(logo[cat], x, y)
end-- seleção de marca

	
	if cat ~= 1 then
	gr.draw(objeto[5], 910, y)
	end
	gr.draw(botao[b], 200, 720)
  gr.draw(texto[8], 0, 720)
  
  
	if s == true then -- desenho dos carros
    
	gr.draw(mini_logo[cat], x, y)
	gr.draw(faixa_selecao[4], x + 110, y)
	gr.draw(nome[frame_carro], x + 120, y)
	gr.draw(nome[8], x + 120, 200)-- descrição das caracteristicas
 
	
    
	oex = 0
	odx = 600
	if frame_carro > 6  then  
	od = 2
	oe = 3
	end
	if (frame_carro >= 2 and frame_carro <= 6) then
	od = 1
	oe = 3
	end	
	if frame_carro <= 1  then
	od = 1
	oe = 4
	end
	
	if cat == 1 then
	if frame_carro == 1 then
	carro.img:desenhar(carro.img.frat)
  gr.draw(indice[1], 820, 540)
  gr.draw(indice[2], 820, 240)
  gr.draw(indice[2], 820, 390)
	end
	
	if frame_carro == 2 then
	carro2.img:desenhar(carro2.img.frat)
  gr.draw(indice[1], 820, 540)
  gr.draw(indice[3], 820, 240)
  gr.draw(indice[3], 820, 390)
	end
	
	if frame_carro == 3 then
	carro3.img:desenhar(carro3.img.frat)
  gr.draw(indice[3], 820, 540)
  gr.draw(indice[4], 820, 240)
  gr.draw(indice[4], 820, 390)
	end
	
	if frame_carro == 4 then
	carro4.img:desenhar(carro4.img.frat)
  gr.draw(indice[3], 820, 540)
  gr.draw(indice[3], 820, 240)
  gr.draw(indice[2], 820, 390)
	end
	if frame_carro == 5 then
	carro5.img:desenhar(carro5.img.frat)
  gr.draw(indice[1], 820, 540)
  gr.draw(indice[3], 820, 240)
  gr.draw(indice[2], 820, 390)
	end
	
	if frame_carro == 6 then
	carro6.img:desenhar(carro6.img.frat)
  gr.draw(indice[4], 820, 540)
  gr.draw(indice[2], 820, 240)
  gr.draw(indice[1], 820, 390)
	end
	
	if frame_carro == 7 then
	carro7.img:desenhar(carro7.img.frat)
  gr.draw(indice[3], 820, 540)
  gr.draw(indice[3], 820, 240)
  gr.draw(indice[2], 820, 390)
	end
	if frame_carro % 2 ~= 0 then
	gr.draw(objeto[5], 610, y)
	end
	end
  gr.draw(botao[4], 1166, 720)
  gr.draw(texto[9], 966, 720)
  
	end
	gr.draw(objeto[od], odx,ody )
	gr.draw(objeto[oe], oex, oey)
  
	end	
---------------------------------seleção do tipo de pista-------------------------------------
	if (s_car == true and selecao == false)  then
	d = 3 
	dx = 452.5
	b = 2
	gr.draw(categoria, 0, 0)
	gr.draw(faixa_selecao[1], 0, 0)
	gr.draw(faixa_selecao[2], 0, 700)
	
	if s_t_p == false then
		gr.draw(tipo_corrida[cat_p], 110, 90)
    gr.draw(foto_evento.modo[cat_p] ,620 , 90)  
		if cat_p == 4 or cat_p == 3 then
		gr.draw(objeto[5], 460, 90)
  end
   gr.draw(texto[cat_p], 620, 430)
	end

	if s_t_p == true then-- seleção da pista
	d = 4
	dx = 483.5
	b = 3

	if cat_p == 1 then-- pista ?
	end
	
	if cat_p == 2 then-- tipo de pista == trecho
  
	gr.draw(corrida_trecho[p_t],110,90)-- pista tipo trecho
	gr.draw(foto_evento[p_t], 620 , 90)
	
 if fase_corrida_tempo < p_t and p_t ~= 1 then 
   --aux = 2
   gr.draw(objeto[5],460,90)--cadeado
 end
 
 if fase_corrida_tempo > p_t then 
   	gr.draw(acep_retry[1], 460, 90)-- trecho concluido
 end

	if p_t <= 1 then
	od = 1
	oe = 4
	end
	if p_t > 1 and p_t < 3 then
	od = 1
	oe = 3
	end
	if p_t >= 3 then
	od = 2
	oe = 3
	end
	gr.draw(objeto[oe], 10,500 )
  gr.draw(objeto[od], 510, 500)
	end
	
  gr.draw(texto[p_t + 4], 620, 430)
    
  gr.draw(botao[4], 1166, 720)
  gr.draw(texto[9], 966, 720) 
   
	end
	
	if cat_p == 2  then
	od = 1
	oe = 4
end
if cat_p == 3 then
	od = 1
	oe = 3
	end
	if cat_p == 4 then
	od = 2
	oe = 3
	end
	if s_t_p == false then
	gr.draw(objeto[oe], 10,500 )
  gr.draw(objeto[od], 510, 500)
	end
	gr.draw(descricao[d], dx, 0)
	gr.draw(botao[b], 200, 720)
  gr.draw(texto[8], 0, 720)

	end
if c_m == 4 then
    gr.print(aux_t..":".. math.floor(timer.segundo) , 603,  10)
  end
   
   
    fps = love.timer.getFPS()
  love.graphics.print("FPS:"..fps, 1200, 50)
  
   
end
function tocarsom(som, vol, pit, loop)
	som:stop()
	som:setVolume(vol)
	som:setPitch(pit)
	som:setLooping(loop)
	som:play()
end

