--x_seta, y_seta = love.mouse.getPosition() 
 function love.mousepressed(x_seta, y_seta, botao)

---if	x_seta >= 533 and  x_seta <= 833 and y_seta >= 450 and y_seta <= 550 then
     
  
	 --if  botao == 'l' and start == false and timer.apresetacao >= 9  then	
   if  love.keyboard.isDown("l") and start == false and timer.apresetacao >= 9  then
		tocarsom(som.efeito[5], 1, 1,false)
    start = true
    love.timer.sleep(3.3)
    tocarsom(som.tema_musica[0], 0.5, 1, true)
		
        
		end
		
--end
--ajuda

 if x_seta >= 583 and  x_seta <= 783 and y_seta >= 450 and y_seta <= 500 then	
		
		
		if botao == 'l' then  
		ajuda = true
		voltar = false
		
	end
	
	end
		
		if botao == 'l' and x_seta >= 1 and  x_seta <= 150 and y_seta >= 450 and y_seta <= 550 then
	   
				voltar = true
				ajuda = false
				
		
			end

			
end