function controle_objeto()
if (constante_aproximacao >= 800) and (constante_aproximacao <= 900)
or (constante_aproximacao >= 2776) and (constante_aproximacao <= 2676)
or(constante_aproximacao >= 7091) and (constante_aproximacao <= 6990)
or (constante_aproximacao >= 8660) and (constante_aproximacao <= 8560) --8
or (constante_aproximacao >= 12269) and (constante_aproximacao <= 12169)--11
or (constante_aproximacao >= 15030) and (constante_aproximacao <= 14930)  --12
or (constante_aproximacao >= 17514) and (constante_aproximacao <= 17414)--14
or (constante_aproximacao >= 20130) and (constante_aproximacao <= 20030)--15
or (constante_aproximacao >= 21940) and (constante_aproximacao <= 21840)--17
or (constante_aproximacao >= 22884) and (constante_aproximacao <= 22784)--18
or (constante_aproximacao >= 24837) and (constante_aproximacao <= 24737)--20
then
  
  tipo_placa = 7

else
if
 (constante_aproximacao >= 1730) and (constante_aproximacao <= 1630)
or (constante_aproximacao >= 3430) and (constante_aproximacao <= 3330)
or (constante_aproximacao >= 4737) and (constante_aproximacao <= 4637)
or (constante_aproximacao >= 7876) and (constante_aproximacao <= 7776)-- 7
or (constante_aproximacao >= 9654) and (constante_aproximacao <= 9554)--9
or (constante_aproximacao >= 11223) and (constante_aproximacao <= 11123)-- 10
or (constante_aproximacao >= 16207) and (constante_aproximacao <= 16107)--13
or (constante_aproximacao >= 21437) and (constante_aproximacao <= 21337)--16
or (constante_aproximacao >= 23980) and (constante_aproximacao <= 23880)--19
then

  tipo_placa = 6
 
  else
if

 (constante_aproximacao >= 20500) and (constante_aproximacao <=20600) then

  tipo_placa = 9

else

if (constante_aproximacao >= 13880) and (constante_aproximacao <= 13780)
or (constante_aproximacao >= 18580) and (constante_aproximacao <= 18480)
then
   
    tipo_placa = 8
  
  
end
end
end
end
end