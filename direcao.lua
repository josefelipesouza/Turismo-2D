	
function Direcao()

if (cat == 1) and (velocidade_media >= 1) then-- para carros marca  toyota

if frame_carro == 6 and tecla.isDown("left")  then
		--car_popular_1_player.x = car_popular_1_player.x - 10

if   timer.s >= 0.1   then
car_yaris.x = car_yaris.x - 10
frame_car_regular = frame_car_regular + 1
 timer.s = 0 

if frame_car_regular >= 5 then
frame_car_regular = 5
 

end
end

			
end


if (frame_car_regular < 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular + 1
 timer.s = 0
end

if frame_carro == 6 and tecla.isDown("right")  then
		--car_popular_1_player.x = car_popular_1_player.x + 10

if  timer.s >= 0.1  then
car_yaris.x = car_yaris.x + 10
frame_car_regular = frame_car_regular - 1
 timer.s = 0 

if frame_car_regular <= 1 then
frame_car_regular = 1


end
end
			
end

if (frame_car_regular > 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular - 1
 timer.s = 0
end




--

if frame_carro == 4 and tecla.isDown("left")  then
		--car_popular_1_player.x = car_popular_1_player.x - 10

if   timer.s >= 0.1   then
car_prius.x = car_prius.x - 10
frame_car_regular = frame_car_regular + 1
 timer.s = 0 

if frame_car_regular >= 5 then
frame_car_regular = 5
 

end
end

			
end


if (frame_car_regular < 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular + 1
 timer.s = 0
end

if frame_carro == 4 and tecla.isDown("right")  then
		--car_popular_1_player.x = car_popular_1_player.x + 10

if  timer.s >= 0.1  then
car_prius.x = car_prius.x + 10
frame_car_regular = frame_car_regular - 1
 timer.s = 0 

if frame_car_regular <= 1 then
frame_car_regular = 1


end
end
			
end

if (frame_car_regular > 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular - 1
 timer.s = 0
end
--

if frame_carro == 2 and tecla.isDown("left")  then
		--car_popular_1_player.x = car_popular_1_player.x - 10

if   timer.s >= 0.1   then
car_camihonet.x = car_camihonet.x - 10
frame_car_regular = frame_car_regular + 1
 timer.s = 0 

if frame_car_regular >= 5 then
frame_car_regular = 5
 

end
end

			
end


if (frame_car_regular < 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular + 1
 timer.s = 0
end

if frame_carro == 2 and tecla.isDown("right")  then
		--car_popular_1_player.x = car_popular_1_player.x + 10

if  timer.s >= 0.1  then
car_camihonet.x = car_camihonet.x + 10
frame_car_regular = frame_car_regular - 1
 timer.s = 0 

if frame_car_regular <= 1 then
frame_car_regular = 1


end
end
			
end

if (frame_car_regular > 3 and timer.s >= 0.3 ) then
frame_car_regular = frame_car_regular - 1
 timer.s = 0
end



end


if (cat == 2) and (velocidade_media >= 1) then-- para carros sport

if s_s == 1 and tecla.isDown("left")  then
		car_sport_1_player.x = car_sport_1_player.x - 10
end

if s_s == 1 and tecla.isDown("right")  then
		car_sport_1_player.x = car_sport_1_player.x + 10
end



if s_s == 2 and tecla.isDown("left") then
		 car_sport_2_player.x = car_sport_2_player.x - 10
end


if s_s == 2 and tecla.isDown("right") then
		 car_sport_2_player.x = car_sport_2_player.x + 10
end



if s_s == 3 and tecla.isDown("left") then
   car_sport_3_player.x = car_sport_3_player.x - 10

end


if s_s == 3 and tecla.isDown("right") then
   car_sport_3_player.x = car_sport_3_player.x + 10

end




end




end
