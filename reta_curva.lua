function reta_curva()
--------------Trecho--------------------------------------------------------------------

if frame_r >= 1 then
celeritas_centripeta = 0
end
if cat_p == 2 and p_t == 1 then-- trecho s.s paraiso - são tomas de aquino


--915,292 metros / 5 = 183,058 ,dividiu por 5 por causa dos 4 frames de reta alongada e mais a reta regular


if ((constante_aproximacao >= 0 ) and (constante_aproximacao <= 835.292)) 
or ((constante_aproximacao >= 4133.928 ) and  (constante_aproximacao <= 4837.998))-- 5º reta-- fazer a volta ate reta regular
or ((constante_aproximacao >= 6749.047) and  (constante_aproximacao <= 7111.142))-- 6º reta
or  ((constante_aproximacao >= 8318.111) and (constante_aproximacao <= 8660.090))-- 8ª reta 
or  ((constante_aproximacao >= 9388.293) and (constante_aproximacao <= 9440.594))-- 9ª reta1
or  ((constante_aproximacao >= 9623.652) and (constante_aproximacao <= 9649.802))-- 9ª reta3
or  ((constante_aproximacao >= 10331.889) and (constante_aproximacao <= 11219.008 ))-- 10ª reta
or ((constante_aproximacao >= 13118.990) and (constante_aproximacao <= 13900.105))-- 12ª 
or ((constante_aproximacao >= 18218.449) and (constante_aproximacao <= 18500.000))-- 15ª 
or ((constante_aproximacao >= 19303.682) and (constante_aproximacao <=19503.681))-- 15ª 
or ((constante_aproximacao >= 22664.143) and (constante_aproximacao <=22904.485 ))-- 18ª 
or ((constante_aproximacao >= 25279.254) and (constante_aproximacao <= 25600.000))-- final_final

then

frame_r = 5
frame_s = 0
e = false
d = false
end

if ((constante_aproximacao >= 835.293) and (constante_aproximacao <= 855.293))  
or ((constante_aproximacao >= 4113.882) and  (constante_aproximacao <= 4133.927 ))-- 5º reta
or ((constante_aproximacao >= 6728.931) and  (constante_aproximacao <= 6749.046))-- 6º reta
or ((constante_aproximacao >= 7111.143) and  (constante_aproximacao <= 7131.258))-- 6º reta
or  ((constante_aproximacao >= 8297.995) and (constante_aproximacao <= 8318.110 ))-- 8ª reta 
or  ((constante_aproximacao >= 8660.091) and (constante_aproximacao <= 8680.206))-- 8ª reta 
or  ((constante_aproximacao >= 9362.142) and (constante_aproximacao <= 9388.292))-- 9ª reta1
or  ((constante_aproximacao >= 9440.595) and (constante_aproximacao <= 9466.745))-- 9ª reta2
or  ((constante_aproximacao >= 9597.501) and (constante_aproximacao <= 9623.651))-- 9ª reta3
or  ((constante_aproximacao >= 9649.803) and (constante_aproximacao <= 9675.953 ))-- 9ª reta4
or  ((constante_aproximacao >= 10305.772) and (constante_aproximacao <= 10331.888))-- 10ª reta
or  ((constante_aproximacao >= 11219.009) and (constante_aproximacao <= 11254.124))-- 10ª reta
or ((constante_aproximacao >= 13098.874) and (constante_aproximacao <= 13118.989 ))-- 12ª 
or ((constante_aproximacao >= 13900.105) and (constante_aproximacao <= 13920.221))-- 12ª 
or ((constante_aproximacao >= 18198.333) and (constante_aproximacao <= 18218.448))-- 14ª 
or ((constante_aproximacao >= 18500.001) and (constante_aproximacao <= 18520.116))-- 14ª 
or ((constante_aproximacao >= 19283.566) and (constante_aproximacao <=19303.681))-- 15ª 
or ((constante_aproximacao >= 19503.682) and (constante_aproximacao <=19523.797))-- 15ª 
or ((constante_aproximacao >= 22644.027) and (constante_aproximacao <= 22664.142))-- 18ª 
or ((constante_aproximacao >= 22904.486) and (constante_aproximacao <=22924.601))-- 18ª 
or ((constante_aproximacao >= 25259.138) and (constante_aproximacao <= 25279.253))-- final 

then


frame_r = 4
frame_s = 0
e = false
d = false


end

if ((constante_aproximacao >= 855.294) and (constante_aproximacao <= 875.294)) 
or ((constante_aproximacao >= 4093.696 ) and  (constante_aproximacao <=4113.881 ))-- 5º reta
or ((constante_aproximacao >= 6708.815) and  (constante_aproximacao <= 6728.930))-- 6º reta
or ((constante_aproximacao >= 7132.259) and  (constante_aproximacao <= 7151.374))-- 6º reta
or  ((constante_aproximacao >= 8277.879) and (constante_aproximacao <= 8297.994 ))-- 8ª reta 
or  ((constante_aproximacao >= 8680.207) and (constante_aproximacao <= 8700.322 ))-- 8ª reta 
or  ((constante_aproximacao >= 9335.991) and (constante_aproximacao <= 9362.141))-- 9ª reta1
or  ((constante_aproximacao >= 9466.746) and (constante_aproximacao <= 9492.896))-- 9ª reta2
or  ((constante_aproximacao >= 9571.350) and (constante_aproximacao <= 9597.500))-- 9ª reta3
or  ((constante_aproximacao >= 9675.954) and (constante_aproximacao <= 9702.104 ))-- 9ª reta4
or  ((constante_aproximacao >= 10279.657) and (constante_aproximacao <= 10305.772))-- 10ª reta
or  ((constante_aproximacao >= 11254.125) and (constante_aproximacao <= 11271.240))-- 10ª reta
or ((constante_aproximacao >= 13078.758) and (constante_aproximacao <= 13098.873))-- 12ª 
or ((constante_aproximacao >= 13920.222) and (constante_aproximacao <= 13940.337))-- 12ª 
or ((constante_aproximacao >= 18178.217) and (constante_aproximacao <= 18198.332))-- 14ª 
or ((constante_aproximacao >= 18520.117) and (constante_aproximacao <= 18540.233))-- 14ª 
or ((constante_aproximacao >= 19263.450) and (constante_aproximacao <=19283.565))-- 15ª 
or ((constante_aproximacao >= 19523.798) and (constante_aproximacao <=19543.913))-- 15ª 
or ((constante_aproximacao >= 22623.911) and (constante_aproximacao <= 22644.026))-- 18ª 
or ((constante_aproximacao >= 22924.602) and (constante_aproximacao <=22944.717))-- 18ª 
or ((constante_aproximacao >= 25239.022) and (constante_aproximacao <= 25259.137))-- final 

 then

frame_r = 3
frame_s = 0
e = false
d = false
end

if ((constante_aproximacao >= 875.295) and (constante_aproximacao <= 895.295)) 
or ((constante_aproximacao >= 4073.580 ) and  (constante_aproximacao <= 4093.695))-- 5º reta
or ((constante_aproximacao >= 6688.699) and  (constante_aproximacao <= 6708.814))-- 6º reta
or ((constante_aproximacao >= 7151.375) and  (constante_aproximacao <= 7171.490))-- 6º reta
or  ((constante_aproximacao >= 8257.763) and (constante_aproximacao <= 8277.878 ))-- 8ª reta 
or  ((constante_aproximacao >= 8700.323) and (constante_aproximacao <= 8720.438))-- 8ª reta 
or  ((constante_aproximacao >= 9309.840) and (constante_aproximacao <= 9335.990))-- 9ª reta1
or  ((constante_aproximacao >= 9492.897) and (constante_aproximacao <= 9519.047))-- 9ª reta2
or  ((constante_aproximacao >= 9545.199) and (constante_aproximacao <= 9571.349))-- 9ª reta3
or  ((constante_aproximacao >= 9702.105) and (constante_aproximacao <= 9728.255))-- 9ª reta4
or  ((constante_aproximacao >= 10253.541) and (constante_aproximacao <= 10279.656))-- 10ª reta
or  ((constante_aproximacao >= 11271.241) and (constante_aproximacao <= 11297.356))-- 10ª reta
or ((constante_aproximacao >= 13058.642) and (constante_aproximacao <= 13078.757))-- 12ª 
or ((constante_aproximacao >= 13940.338) and (constante_aproximacao <= 13960.453))-- 12ª 
or ((constante_aproximacao >= 18158.101) and (constante_aproximacao <= 18178.216))-- 14ª 
or ((constante_aproximacao >= 18540.234) and (constante_aproximacao <= 18560.349))-- 14ª 
or ((constante_aproximacao >= 19243.334) and (constante_aproximacao <=19263.449))-- 15ª 
or ((constante_aproximacao >= 19543.914) and (constante_aproximacao <=19564.029))-- 15ª 
or ((constante_aproximacao >= 22603.795) and (constante_aproximacao <= 22623.910))-- 18ª 
or ((constante_aproximacao >= 22944.718) and (constante_aproximacao <=22964.833))-- 18ª 
or ((constante_aproximacao >= 25218.906) and (constante_aproximacao <= 25239.021))-- final 

then

frame_r = 2
frame_s = 0
e = false
d = false
end

if ((constante_aproximacao >= 895.296) and (constante_aproximacao <= 915.296)) 
or ((constante_aproximacao >= 1438.363) and (constante_aproximacao <= 1830.631)) 
or ((constante_aproximacao >= 2353.649) and  (constante_aproximacao <= 2876.673)) 
or ((constante_aproximacao >= 3399.691 ) and  (constante_aproximacao <= 3530.446)) 
or ((constante_aproximacao >= 4053.463 ) and  (constante_aproximacao <= 4073.579))-- 5º reta
or ((constante_aproximacao >= 6668.582) and  (constante_aproximacao <= 6688.698))-- 6º reta
or ((constante_aproximacao >= 7171.491) and  (constante_aproximacao <= 7191.606))-- 6º reta
or  ((constante_aproximacao >= 7714.624) and (constante_aproximacao <= 7976.136))-- 7ª reta
or  ((constante_aproximacao >= 8237.646) and (constante_aproximacao <= 8257.762))-- 8ª reta 
or  ((constante_aproximacao >= 8720.439) and (constante_aproximacao <= 8760.670))-- 8ª reta 
or  ((constante_aproximacao >= 9283.688) and (constante_aproximacao <= 9309.839))-- 9ª reta1
or  ((constante_aproximacao >= 9519.048) and (constante_aproximacao <= 9545.198 ))-- 9ª reta2
or  ((constante_aproximacao >= 9728.256) and (constante_aproximacao <= 9754.406))-- 9ª reta4
or  ((constante_aproximacao >= 10277.424) and (constante_aproximacao <= 10253.540))-- 10ª reta
or  ((constante_aproximacao >= 11297.357) and (constante_aproximacao <= 11323.472))-- 10ª reta
or ((constante_aproximacao >= 12107.997) and (constante_aproximacao <= 12369.508))-- 11ª 
or ((constante_aproximacao >= 13038.525) and (constante_aproximacao <= 13058.641))-- 12ª 
or ((constante_aproximacao >= 13960.454) and (constante_aproximacao <= 13980.569))-- 12ª 
or ((constante_aproximacao >= 14503.636) and (constante_aproximacao <= 15130.621))-- 12ª 
or ((constante_aproximacao >= 15522.885) and (constante_aproximacao <= 16307.420))-- 13ª 
or ((constante_aproximacao >= 17091.945) and (constante_aproximacao <= 17614.968))-- 14ª 
or ((constante_aproximacao >= 18137.985) and (constante_aproximacao <= 18158.100))-- 14ª 
or ((constante_aproximacao >= 18560.350) and (constante_aproximacao <= 18580.465))-- 14ª 
or ((constante_aproximacao >= 19223.218) and (constante_aproximacao <=19243.333))-- 15ª 
or ((constante_aproximacao >= 19564.030) and (constante_aproximacao <=20230.089))-- 15ª 
or ((constante_aproximacao >= 21014.615) and (constante_aproximacao <= 21537.638))-- 16ª 
or ((constante_aproximacao >= 21799.148) and (constante_aproximacao <= 22060.660))-- 17ª 
or ((constante_aproximacao >= 22583.679) and (constante_aproximacao <= 22603.794))-- 18ª 
or ((constante_aproximacao >= 22964.834) and (constante_aproximacao <= 23368.214))-- 18ª 
or ((constante_aproximacao >= 23760.473) and (constante_aproximacao <= 24021.985))-- 19ª 
or ((constante_aproximacao >= 24414.255) and (constante_aproximacao <= 24937.278))-- 20ª 
or ((constante_aproximacao >= 25198.789) and (constante_aproximacao <= 25218.905))-- final 

then


frame_r = 1
frame_s = 0
--sub1b = false
--d = false
--e = false
e = false
d = false


end
--subida
if  ((constante_aproximacao >= 13980.570) and (constante_aproximacao <= 14000.685))-- 12ª 
or ((constante_aproximacao >= 14483.520) and (constante_aproximacao <= 14503.635))-- 12ª 
or ((constante_aproximacao >= 18580.466) and (constante_aproximacao <= 18600.581))-- 14ª 
or ((constante_aproximacao >= 19203.102) and (constante_aproximacao <=19223.217))-- 14ª 


then 

frame_s = 1
frame_r = 0



end

if  ((constante_aproximacao >= 14000.686) and (constante_aproximacao <= 14020.801))-- 12ª 
or ((constante_aproximacao >= 14463.404) and (constante_aproximacao <= 14483.519))-- 12ª 
or ((constante_aproximacao >= 18600.582) and (constante_aproximacao <= 18620.697))-- 14ª 
or ((constante_aproximacao >= 19182.986) and (constante_aproximacao <= 19203.101))-- 14ª 


then 




frame_s = 2
frame_r = 0

end

if  ((constante_aproximacao >= 14020.802) and (constante_aproximacao <= 14040.917))-- 12ª 
or ((constante_aproximacao >= 14443.288) and (constante_aproximacao <= 14463.403))-- 12ª 
or ((constante_aproximacao >= 18620.698) and (constante_aproximacao <= 18640.813))-- 14ª 
or ((constante_aproximacao >= 19162.870) and (constante_aproximacao <= 19182.985))-- 14ª 


then 



frame_s = 3
frame_r = 0

end
if  ((constante_aproximacao >= 14040.918) and (constante_aproximacao <= 14061.033))-- 12ª 
or ((constante_aproximacao >= 14423.172) and (constante_aproximacao <= 14443.287))-- 12ª 
or ((constante_aproximacao >= 18640.814) and (constante_aproximacao <= 18660.929))-- 14ª 
or ((constante_aproximacao >= 19142.754) and (constante_aproximacao <= 19162.869))-- 14ª 


then 



frame_s = 4
frame_r = 0


end
if  ((constante_aproximacao >=  14061.034) and (constante_aproximacao <= 14081.149))-- 12ª 
or ((constante_aproximacao >= 14403.056) and (constante_aproximacao <= 14423.171))-- 12ª 
or ((constante_aproximacao >= 18660.930) and (constante_aproximacao <= 18681.045))-- 14ª 
or ((constante_aproximacao >= 19122.638) and (constante_aproximacao <= 19142.753))-- 14ª 


then 



frame_s = 5
frame_r = 0

end

if  ((constante_aproximacao >=  14081.150) and (constante_aproximacao <= 14101.265))-- 12ª 
or ((constante_aproximacao >= 14382.940) and (constante_aproximacao <= 14403.055))-- 12ª 
or ((constante_aproximacao >= 18681.046) and (constante_aproximacao <= 18701.161))-- 14ª 
or ((constante_aproximacao >= 19102.522) and (constante_aproximacao <= 19122.637))-- 14ª 


then 
frame_s = 6
frame_r = 0

end
if  ((constante_aproximacao >= 14101.266) and (constante_aproximacao <= 14121.431))-- 12ª 
or ((constante_aproximacao >= 14362.824) and (constante_aproximacao <= 14382.939))-- 12ª 
or ((constante_aproximacao >= 18701.162) and (constante_aproximacao <= 18721.277))-- 14ª 
or ((constante_aproximacao >= 19082.406) and (constante_aproximacao <= 19102.521))-- 14ª 


then 

frame_s = 7
frame_r = 0
end

if  ((constante_aproximacao >= 14121.432) and (constante_aproximacao <= 14141.547))-- 12ª 
or ((constante_aproximacao >= 14342.708) and (constante_aproximacao <= 14362.823))-- 12ª 
or ((constante_aproximacao >= 18721.278) and (constante_aproximacao <= 18741.393))-- 14ª 
or ((constante_aproximacao >= 19062.290) and (constante_aproximacao <= 19082.405))-- 14ª 


then 
frame_s = 8
frame_r = 0


end
if  ((constante_aproximacao >= 14141.548) and (constante_aproximacao <= 14161.663))-- 12ª 
or ((constante_aproximacao >= 14322.592) and (constante_aproximacao <= 14342.707))-- 12ª 
or ((constante_aproximacao >= 18741.394) and (constante_aproximacao <= 18761.509))-- 14ª 
or ((constante_aproximacao >= 19042.174) and (constante_aproximacao <= 19062.289))-- 14ª 


then 

frame_s = 9
frame_r = 0



end

if  ((constante_aproximacao >= 14161.664) and (constante_aproximacao <= 14181.779))-- 12ª 
or ((constante_aproximacao >= 14302.476) and (constante_aproximacao <= 14322.591))-- 12ª 
or ((constante_aproximacao >= 18761.510) and (constante_aproximacao <= 18781.625))-- 14ª 
or ((constante_aproximacao >= 19022.058) and (constante_aproximacao <= 19042.173))-- 14ª 


then 

frame_s = 10
frame_r = 0


end

if  ((constante_aproximacao >= 14181.780) and (constante_aproximacao <= 14201.895 ))-- 12ª 
or ((constante_aproximacao >= 14282.360) and (constante_aproximacao <= 14302.475))-- 12ª 
or ((constante_aproximacao >= 18781.626) and (constante_aproximacao <= 18801.741))-- 14ª 
or ((constante_aproximacao >= 19001.942) and (constante_aproximacao <= 19022.057))-- 14ª 


then 

frame_s = 11
frame_r = 0


end

if  ((constante_aproximacao >= 14201.896) and (constante_aproximacao <= 14282.359))-- 12ª 
or ((constante_aproximacao >= 18801.742) and (constante_aproximacao <= 19001.941))-- 14ª 


then 
frame_s = 12
frame_r = 0


end

----------------------------- curva para a esquerda-------------------------
if ((constante_aproximacao >= 915.297) and (constante_aproximacao <=  935.412)) or 
((constante_aproximacao >= 1418.247) and (constante_aproximacao <= 1438.362)) or
((constante_aproximacao >= 2876.674) and (constante_aproximacao <= 2896.790))or--2º
 ((constante_aproximacao >= 3379.575) and (constante_aproximacao <= 3399.690))--2º
 or  ((constante_aproximacao >= 7191.607) and (constante_aproximacao <= 7211.723))-- 6ª
 or  ((constante_aproximacao >= 7694.508) and (constante_aproximacao <= 7714.623))-- 6ª
 or  ((constante_aproximacao >= 8760.671) and (constante_aproximacao <= 8780.787))-- 8ª
  or  ((constante_aproximacao >= 9263.572) and (constante_aproximacao <= 9283.687))-- 8ª
or ((constante_aproximacao >= 12369.509) and (constante_aproximacao <= 12395.624))-- 11ª 
or ((constante_aproximacao >= 13012.409) and (constante_aproximacao <= 13038.524))-- 11ª 
or ((constante_aproximacao >= 15130.622) and (constante_aproximacao <= 15145.709))-- 12ª 
or ((constante_aproximacao >= 15507.798) and (constante_aproximacao <= 15522.884))-- 12ª 
or ((constante_aproximacao >= 17614.969) and (constante_aproximacao <= 17635.084))-- 14ª 
or ((constante_aproximacao >= 18117.869) and (constante_aproximacao <= 18137.984))-- 14ª 
or ((constante_aproximacao >= 20230.090) and (constante_aproximacao <= 20260.264 ))-- 15ª 
or ((constante_aproximacao >= 20984.441) and (constante_aproximacao <= 21014.614))-- 15ª 
or ((constante_aproximacao >= 22060.661) and (constante_aproximacao <= 22080.777))-- 17ª 
or ((constante_aproximacao >= 22563.562) and (constante_aproximacao <= 22583.678))-- 17ª 
or ((constante_aproximacao >= 24021.986) and (constante_aproximacao <= 24037.072))-- 19ª 
or ((constante_aproximacao >= 24384.074) and (constante_aproximacao <= 24414.254))-- 19ª 


then
e = true
d = false
frame_r = 0
frame_cd = 1
frame_s = 0
indice_curva = 0.38

end


if ((constante_aproximacao >= 935.413 ) and (constante_aproximacao <= 955.528)) or
 ((constante_aproximacao >= 1398.14) and (constante_aproximacao <= 1418.246)) or
((constante_aproximacao >= 2896.791) and (constante_aproximacao <= 2916.906))or-- 2º
((constante_aproximacao >= 3359.459) and (constante_aproximacao <= 3379.574))--2º 
or  ((constante_aproximacao >= 7211.724) and (constante_aproximacao <= 7231.839))-- 6ª
or  ((constante_aproximacao >= 7674.393) and (constante_aproximacao <= 7694.507))-- 6ª
or  ((constante_aproximacao >= 8780.788) and (constante_aproximacao <= 8800.903))-- 8ª
or  ((constante_aproximacao >= 9243.456) and (constante_aproximacao <= 9263.571))-- 8ª
or ((constante_aproximacao >= 12395.625) and (constante_aproximacao <= 12421.740))-- 11ª 
or ((constante_aproximacao >= 12986.292) and (constante_aproximacao <= 13012.408))-- 11ª 
or ((constante_aproximacao >= 15145.710) and (constante_aproximacao <= 15160.796))-- 12ª 
or ((constante_aproximacao >= 15492.711) and (constante_aproximacao <= 15507.797))-- 12ª 
or ((constante_aproximacao >= 17635.085) and (constante_aproximacao <= 17655.200))-- 14ª 
or ((constante_aproximacao >= 18097.753) and (constante_aproximacao <= 18117.868))-- 14ª 
or ((constante_aproximacao >= 20260.265) and (constante_aproximacao <= 20290.438))-- 15ª 
or ((constante_aproximacao >= 20954.267) and (constante_aproximacao <= 20984.440))-- 15ª 
or ((constante_aproximacao >= 22080.778) and (constante_aproximacao <= 22100.893))-- 17ª 
or ((constante_aproximacao >= 22543.446) and (constante_aproximacao <= 22563.561))-- 17ª 
or ((constante_aproximacao >= 24037.073) and (constante_aproximacao <= 24052.159))-- 19ª 
or ((constante_aproximacao >= 24368.987) and (constante_aproximacao <= 24384.073))-- 19ª 


then
e = true
d = false
frame_r = 0
frame_cd = 2
frame_s = 0  
indice_curva = 0.76

end

if ((constante_aproximacao >= 955.529 ) and (constante_aproximacao <= 975.644)) or 
 ((constante_aproximacao >= 1378.015) and (constante_aproximacao <= 1398.13)) or
  ((constante_aproximacao >= 2916.907) and (constante_aproximacao <= 2937.022))or--2º
 ((constante_aproximacao >= 3339.343) and (constante_aproximacao <= 3359.458))--2º
 or  ((constante_aproximacao >= 7231.840) and (constante_aproximacao <= 7251.955))-- 6ª
 or  ((constante_aproximacao >= 7654.276) and (constante_aproximacao <= 7674.392))-- 6ª
  or  ((constante_aproximacao >= 8800.904) and (constante_aproximacao <= 8821.019))-- 8ª
 or  ((constante_aproximacao >= 9223.340) and (constante_aproximacao <= 9243.455))-- 8ª
or ((constante_aproximacao >= 12421.741) and (constante_aproximacao <= 12447.856))-- 11ª 
or ((constante_aproximacao >= 12960.177) and (constante_aproximacao <= 12986.292))-- 11ª 
or ((constante_aproximacao >= 15160.797) and (constante_aproximacao <= 15175.883))-- 12ª 
or ((constante_aproximacao >= 15477.624) and (constante_aproximacao <= 15492.710))-- 12ª 
or ((constante_aproximacao >= 17655.200) and (constante_aproximacao <= 17675.316))-- 14ª 
or ((constante_aproximacao >= 18077.637) and (constante_aproximacao <= 18097.752))-- 14ª 
or ((constante_aproximacao >= 20290.439) and (constante_aproximacao <= 20320.612))-- 15ª 
or ((constante_aproximacao >= 20924.093) and (constante_aproximacao <= 20954.266))-- 15ª 
or ((constante_aproximacao >= 22100.894) and (constante_aproximacao <= 22121.009))-- 17ª 
or ((constante_aproximacao >= 22523.330) and (constante_aproximacao <= 22543.445))-- 17ª 
or ((constante_aproximacao >=  24052.160) and (constante_aproximacao <=24076.246))-- 19ª 
or ((constante_aproximacao >= 24353.900) and (constante_aproximacao <= 24368.986))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 3
frame_s = 0
indice_curva = 1.14

end

if ((constante_aproximacao >= 975.645) and (constante_aproximacao <= 995.81)) or 
((constante_aproximacao >= 1357.899) and (constante_aproximacao <= 1378.014)) or
((constante_aproximacao >= 2937.023) and (constante_aproximacao <= 2957.138))or--2º
((constante_aproximacao >= 3319.226) and (constante_aproximacao <= 3339.342))--2º
or  ((constante_aproximacao >= 7251.956) and (constante_aproximacao <= 7272.071))-- 6ª
or  ((constante_aproximacao >= 7634.160) and (constante_aproximacao <= 7654.275))-- 6ª
or  ((constante_aproximacao >= 8821.020) and (constante_aproximacao <= 8841.135))-- 8ª
 or  ((constante_aproximacao >= 9203.224) and (constante_aproximacao <= 9223.339))-- 8ª
or ((constante_aproximacao >= 12447.857) and (constante_aproximacao <= 12473.972))-- 11ª 
or ((constante_aproximacao >= 12934.061) and (constante_aproximacao <= 12960.176))-- 11ª 
or ((constante_aproximacao >= 15175.884) and (constante_aproximacao <= 15190.970 ))-- 12ª 
or ((constante_aproximacao >= 15462.537) and (constante_aproximacao <= 15477.623))-- 12ª 
or ((constante_aproximacao >= 17675.317) and (constante_aproximacao <= 17695.432))-- 14ª 
or ((constante_aproximacao >= 18057.521) and (constante_aproximacao <= 18077.636))-- 14ª 
or ((constante_aproximacao >= 20320.613) and (constante_aproximacao <= 20350.786))-- 15ª 
or ((constante_aproximacao >= 20893.919) and (constante_aproximacao <= 20924.092))-- 15ª 
or ((constante_aproximacao >= 22121.010) and (constante_aproximacao <= 22141.125))-- 17ª 
or ((constante_aproximacao >= 22503.214) and (constante_aproximacao <= 22523.329))-- 17ª 
or ((constante_aproximacao >= 24076.247) and (constante_aproximacao <=24082.333))-- 19ª 
or ((constante_aproximacao >= 24338.813) and (constante_aproximacao <= 24353.899))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 4
frame_s = 0
indice_curva = 1.52
reta = false


end

if ((constante_aproximacao >= 995.82) and (constante_aproximacao <= 1015.926)) or 
 ((constante_aproximacao >= 1337.783) and (constante_aproximacao <= 1357.898)) or
((constante_aproximacao >= 2957.139) and (constante_aproximacao <= 2977.254))or--2º
 ((constante_aproximacao >= 3299.110) and (constante_aproximacao <= 3319.226))--2º 
or  ((constante_aproximacao >= 7272.072) and (constante_aproximacao <= 7292.187))-- 6ª
or  ((constante_aproximacao >= 7614.044) and (constante_aproximacao <= 7634.159))-- 6ª
or  ((constante_aproximacao >= 8841.136) and (constante_aproximacao <= 8861.251))-- 8ª
 or  ((constante_aproximacao >= 9183.108) and (constante_aproximacao <= 9203.223))-- 8ª
or ((constante_aproximacao >= 12473.973) and (constante_aproximacao <= 12500.088))-- 11ª 
or ((constante_aproximacao >= 12907.945) and (constante_aproximacao <= 12934.060))-- 11ª 
or ((constante_aproximacao >= 15190.971) and (constante_aproximacao <= 15206.057 ))-- 12ª 
or ((constante_aproximacao >= 15447.450) and (constante_aproximacao <= 15462.536))-- 12ª 
or ((constante_aproximacao >= 17695.433) and (constante_aproximacao <= 17715.548))-- 14ª 
or ((constante_aproximacao >= 18037.405) and (constante_aproximacao <= 18057.520))-- 14ª 
or ((constante_aproximacao >= 20350.787) and (constante_aproximacao <= 20380.960))-- 15ª 
or ((constante_aproximacao >= 20863.745) and (constante_aproximacao <= 20893.918))-- 15ª 
or ((constante_aproximacao >= 22141.126) and (constante_aproximacao <= 22161.241))-- 17ª 
or ((constante_aproximacao >= 22483.098) and (constante_aproximacao <= 22503.213))-- 17ª 
or ((constante_aproximacao >= 24082.334) and (constante_aproximacao <= 24097.420))-- 19ª 
or ((constante_aproximacao >= 24323.726) and (constante_aproximacao <= 24338.812))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 5
frame_s = 0
indice_curva = 1.9

end

if ((constante_aproximacao >= 1015.927) and (constante_aproximacao <= 1036.042)) or 
 ((constante_aproximacao >= 1317.667) and (constante_aproximacao <= 1337.782)) or
 ((constante_aproximacao >= 2977.255) and (constante_aproximacao <= 2997.370)) or--2º
 ((constante_aproximacao >= 3278.995) and (constante_aproximacao <= 3299.110))--2º
 or  ((constante_aproximacao >= 7292.188) and (constante_aproximacao <= 7312.303))-- 6ª
 or  ((constante_aproximacao >= 7593.928) and (constante_aproximacao <= 7614.043))-- 6ª
  or  ((constante_aproximacao >= 8861.252) and (constante_aproximacao <= 8881.367))-- 8ª
 or  ((constante_aproximacao >= 9162.992) and (constante_aproximacao <= 9183.107))-- 8ª
or ((constante_aproximacao >= 12500.089) and (constante_aproximacao <= 12526.204))-- 11ª 
or ((constante_aproximacao >= 12881.829) and (constante_aproximacao <= 12907.944))-- 11ª 
or ((constante_aproximacao >= 15206.058) and (constante_aproximacao <= 15221.144))-- 12ª 
or ((constante_aproximacao >= 15432.363) and (constante_aproximacao <= 15447.449 ))-- 12ª 
or ((constante_aproximacao >= 17715.549) and (constante_aproximacao <= 17735.664))-- 14ª 
or ((constante_aproximacao >= 18017.289) and (constante_aproximacao <= 18037.404))-- 14ª 
or ((constante_aproximacao >= 20380.961) and (constante_aproximacao <= 20411.134))-- 15ª 
or ((constante_aproximacao >= 20833.571) and (constante_aproximacao <= 20863.744))-- 15ª 
or ((constante_aproximacao >= 22161.242) and (constante_aproximacao <= 22181.357))-- 17ª 
or ((constante_aproximacao >= 22462.982) and (constante_aproximacao <= 22483.097))-- 17ª 
or ((constante_aproximacao >= 24097.421) and (constante_aproximacao <= 24112.507))-- 19ª 
or ((constante_aproximacao >= 24308.639) and (constante_aproximacao <= 24323.725))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 6
frame_s = 0
indice_curva = 2.28

end

if ((constante_aproximacao >= 1036.043) and (constante_aproximacao <= 1056.158)) or 
 ((constante_aproximacao >= 1297.56) and (constante_aproximacao <= 1317.666)) or
((constante_aproximacao >= 2997.371) and (constante_aproximacao <= 3017.486))or--2º
 ((constante_aproximacao >= 3258.879) and (constante_aproximacao <= 3278.994))--2º
or  ((constante_aproximacao >= 7312.303) and (constante_aproximacao <= 7332.419))-- 6ª
or  ((constante_aproximacao >= 7573.812) and (constante_aproximacao <= 7593.927 ))-- 6ª 
  or  ((constante_aproximacao >= 8881.368) and (constante_aproximacao <= 8901.483))-- 8ª
 or  ((constante_aproximacao >= 9142.876) and (constante_aproximacao <= 9162.991))-- 8ª
or ((constante_aproximacao >= 12526.205) and (constante_aproximacao <= 12552.320))-- 11ª 
or ((constante_aproximacao >= 12855.713) and (constante_aproximacao <= 12881.828))-- 11ª 
or ((constante_aproximacao >= 15221.145) and (constante_aproximacao <= 15236.231))-- 12ª 
or ((constante_aproximacao >= 15417.276) and (constante_aproximacao <= 15432.362))-- 12ª 
or ((constante_aproximacao >= 17735.665) and (constante_aproximacao <= 17755.780))-- 14ª 
or ((constante_aproximacao >= 17997.173) and (constante_aproximacao <= 18017.288))-- 14ª 
or ((constante_aproximacao >= 20411.135) and (constante_aproximacao <= 20441.308))-- 15ª 
or ((constante_aproximacao >= 20803.397) and (constante_aproximacao <= 20833.570))-- 15ª 
or ((constante_aproximacao >= 22181.358) and (constante_aproximacao <= 22201.473))-- 17ª 
or ((constante_aproximacao >= 22442.866) and (constante_aproximacao <= 22462.981))-- 17ª 
or ((constante_aproximacao >= 24112.508) and (constante_aproximacao <= 24127.594))-- 19ª 
or ((constante_aproximacao >= 24293.552) and (constante_aproximacao <= 24308.638))-- 19ª 

 then
e = true
d = false
frame_r = 0
frame_cd = 7
frame_s = 0
indice_curva = 2.66

end

if  ((constante_aproximacao >= 1056.159) and (constante_aproximacao <= 1076.274)) or 
((constante_aproximacao >= 1277.435) and (constante_aproximacao <= 1297.55))  or
((constante_aproximacao >= 3017.486) and (constante_aproximacao <= 3037.602))or--2º
((constante_aproximacao >= 3238.763) and (constante_aproximacao <= 3258.878))--2º
or  ((constante_aproximacao >= 7332.420) and (constante_aproximacao <= 7352.535))-- 6ª
or  ((constante_aproximacao >= 7553.696) and (constante_aproximacao <= 7573.811))-- 6ª
 or  ((constante_aproximacao >= 8901.484) and (constante_aproximacao <= 8921.599))-- 8ª
 or  ((constante_aproximacao >= 9122.760) and (constante_aproximacao <= 9142.875))-- 8ª
or ((constante_aproximacao >= 12552.321) and (constante_aproximacao <= 12578.436))-- 11ª 
or ((constante_aproximacao >= 12829.597) and (constante_aproximacao <= 12855.712))-- 11ª 
or ((constante_aproximacao >= 15236.232) and (constante_aproximacao <= 15251.318))-- 12ª 
or ((constante_aproximacao >= 15402.189) and (constante_aproximacao <= 15417.275))-- 12ª 
or ((constante_aproximacao >= 17755.781) and (constante_aproximacao <= 17775.896))-- 14ª 
or ((constante_aproximacao >= 17977.057) and (constante_aproximacao <= 17997.172))-- 14ª 
or ((constante_aproximacao >= 20441.309) and (constante_aproximacao <= 20471.482))-- 15ª 
or ((constante_aproximacao >= 20773.223) and (constante_aproximacao <= 20803.396))-- 15ª 
or ((constante_aproximacao >= 22201.474) and (constante_aproximacao <= 22221.589))-- 17ª 
or ((constante_aproximacao >= 22422.750) and (constante_aproximacao <= 22442.865))-- 17ª 
or ((constante_aproximacao >= 24127.595) and (constante_aproximacao <= 24142.681))-- 19ª 
or ((constante_aproximacao >= 24278.465) and (constante_aproximacao <= 24293.551))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 8
indice_curva = 3.04
frame_s = 0
end

if ((constante_aproximacao >= 1076.275) and (constante_aproximacao <= 1096.39)) or 
 ((constante_aproximacao >= 1257.319) and (constante_aproximacao <= 1277.434)) or 
 ((constante_aproximacao >= 3037.603) and (constante_aproximacao <= 3057.718))or--2º
 ((constante_aproximacao >= 3218.647) and (constante_aproximacao <= 3238.762))--2º
 or  ((constante_aproximacao >= 7352.536) and (constante_aproximacao <= 7372.651))-- 6ª
 or  ((constante_aproximacao >= 7533.580) and (constante_aproximacao <= 7553.695))-- 6ª
  or  ((constante_aproximacao >= 8921.600) and (constante_aproximacao <= 8941.715))-- 8ª
 or  ((constante_aproximacao >= 9102.644) and (constante_aproximacao <= 9122.759))-- 8ª
or ((constante_aproximacao >= 12578.437) and (constante_aproximacao <= 12604.552))-- 11ª 
or ((constante_aproximacao >= 12803.481) and (constante_aproximacao <= 12829.596))-- 11ª 
or ((constante_aproximacao >= 15251.319) and (constante_aproximacao <= 15266.405))-- 12ª 
or ((constante_aproximacao >= 15387.102) and (constante_aproximacao <= 15402.188))-- 12ª 
or ((constante_aproximacao >= 17775.897) and (constante_aproximacao <= 17796.012))-- 14ª 
or ((constante_aproximacao >= 17956.941) and (constante_aproximacao <= 17977.056))-- 14ª 
or ((constante_aproximacao >= 20471.483) and (constante_aproximacao <= 20501.656))-- 15ª 
or ((constante_aproximacao >= 20743.049) and (constante_aproximacao <= 20773.222))-- 15ª 
or ((constante_aproximacao >= 22221.590) and (constante_aproximacao <= 22241.705))-- 17ª 
or ((constante_aproximacao >= 22402.634) and (constante_aproximacao <= 22422.749))-- 17ª 
or ((constante_aproximacao >= 24142.682) and (constante_aproximacao <= 24157.768))-- 19ª 
or ((constante_aproximacao >= 24263.378) and (constante_aproximacao <= 24278.464))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 9
frame_s = 0
indice_curva = 3.42

end

if ((constante_aproximacao >= 1096.40) and (constante_aproximacao <= 1116.506)) or 
((constante_aproximacao >= 1237.203) and (constante_aproximacao <= 1257.318)) or 
((constante_aproximacao >= 3057.719) and (constante_aproximacao <= 3077.834)) or --2º
 ((constante_aproximacao >= 3198.530) and (constante_aproximacao <= 3218.646))--2º
 or  ((constante_aproximacao >= 7372.652) and (constante_aproximacao <= 7392.767))-- 6ª
 or  ((constante_aproximacao >= 7513.464) and (constante_aproximacao <= 7533.579))-- 6ª
 or  ((constante_aproximacao >= 8941.716) and (constante_aproximacao <= 8961.831))-- 8ª
 or  ((constante_aproximacao >= 9082.528) and (constante_aproximacao <= 9102.643))-- 8ª
or ((constante_aproximacao >= 12604.553) and (constante_aproximacao <= 12630.668))-- 11ª 
or ((constante_aproximacao >= 12777.365) and (constante_aproximacao <= 12803.480))-- 11ª 
or ((constante_aproximacao >= 15266.406) and (constante_aproximacao <= 15281.492 ))-- 12ª 
or ((constante_aproximacao >= 15372.015) and (constante_aproximacao <= 15387.101))-- 12ª 
or ((constante_aproximacao >= 17796.013) and (constante_aproximacao <= 17816.128))-- 14ª 
or ((constante_aproximacao >= 17936.825) and (constante_aproximacao <= 17956.940))-- 14ª 
or ((constante_aproximacao >= 20501.657) and (constante_aproximacao <= 20531.830))-- 15ª 
or ((constante_aproximacao >= 20712.875) and (constante_aproximacao <= 20743.048))-- 15ª 
or ((constante_aproximacao >= 22241.706) and (constante_aproximacao <= 22261.821))-- 17ª 
or ((constante_aproximacao >= 22382.518) and (constante_aproximacao <= 22402.633))-- 17ª 
or ((constante_aproximacao >= 24157.769) and (constante_aproximacao <= 24172.855))-- 19ª 
or ((constante_aproximacao >= 24248.291) and (constante_aproximacao <= 24263.377))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 10
frame_s = 0
indice_curva = 3.8

end

if ((constante_aproximacao >= 1116.507) and (constante_aproximacao <= 1136.622)) or 
 ((constante_aproximacao >= 1217.087) and (constante_aproximacao <= 1237.202)) or 
 ((constante_aproximacao >= 3077.835) and (constante_aproximacao <= 3097.950)) or--2º
 ((constante_aproximacao >= 3178.415) and (constante_aproximacao <= 3198.530))--2º
 or  ((constante_aproximacao >= 7392.768) and (constante_aproximacao <= 7412.883))-- 6ª
 or  ((constante_aproximacao >= 7493.348) and (constante_aproximacao <= 7513.463))-- 6ª
  or  ((constante_aproximacao >= 8961.832) and (constante_aproximacao <= 8981.947))-- 8ª
 or  ((constante_aproximacao >= 9062.412) and (constante_aproximacao <= 9082.527))-- 8ª
or ((constante_aproximacao >= 12630.668) and (constante_aproximacao <= 12656.784))-- 11ª 
or ((constante_aproximacao >= 12751.249) and (constante_aproximacao <= 12777.364))-- 11ª 
or ((constante_aproximacao >= 15281.493) and (constante_aproximacao <= 15296.579 ))-- 12ª 
or ((constante_aproximacao >= 15356.928) and (constante_aproximacao <= 15372.014 ))-- 12ª 
or ((constante_aproximacao >= 17816.129) and (constante_aproximacao <= 17836.244))-- 14ª 
or ((constante_aproximacao >= 17916.709) and (constante_aproximacao <= 17936.824))-- 14ª 
or ((constante_aproximacao >= 20531.831) and (constante_aproximacao <= 20562.004))-- 15ª 
or ((constante_aproximacao >= 20682.701) and (constante_aproximacao <= 20712.874))-- 15ª 
or ((constante_aproximacao >= 22261.822) and (constante_aproximacao <= 22281.937))-- 17ª 
or ((constante_aproximacao >= 22362.402) and (constante_aproximacao <= 22382.517))-- 17ª 
or ((constante_aproximacao >= 24172.856) and (constante_aproximacao <= 24187.942))-- 19ª 
or ((constante_aproximacao >= 24233.204) and (constante_aproximacao <= 24248.290))-- 19ª 

 then
e = true
d = false
frame_r = 0
frame_cd = 11
frame_s = 0
indice_curva = 4.18

end

if ((constante_aproximacao >= 1136.623) and (constante_aproximacao <= 1156.738)) or 
((constante_aproximacao >= 1196.98) and (constante_aproximacao <= 1217.086)) or
((constante_aproximacao >= 3097.951) and (constante_aproximacao <= 3118.066 ))or--2º
((constante_aproximacao >= 3158.299) and (constante_aproximacao <= 3178.414 ))--2º
or  ((constante_aproximacao >= 7412.884) and (constante_aproximacao <= 7432.999))-- 6ª
or  ((constante_aproximacao >= 7473.232) and (constante_aproximacao <= 7493.347))-- 6ª
 or  ((constante_aproximacao >= 8981.948) and (constante_aproximacao <= 9002.063))-- 8ª
 or  ((constante_aproximacao >= 9042.296) and (constante_aproximacao <= 9062.411))-- 8ª
or ((constante_aproximacao >= 12656.785) and (constante_aproximacao <= 12682.900))-- 11ª 
or ((constante_aproximacao >= 12725.133) and (constante_aproximacao <= 12751.248))-- 11ª 
or ((constante_aproximacao >= 15296.580) and (constante_aproximacao <=  15311.666))-- 12ª 
or ((constante_aproximacao >= 15341.841) and (constante_aproximacao <=  15356.927))-- 12ª 
or ((constante_aproximacao >= 17836.245) and (constante_aproximacao <= 17856.360))-- 14ª 
or ((constante_aproximacao >= 17896.593) and (constante_aproximacao <= 17916.708))-- 14ª 
or ((constante_aproximacao >=  20562.005) and (constante_aproximacao <= 20519.178))-- 15ª 
or ((constante_aproximacao >=  20652.527) and (constante_aproximacao <= 20682.700))-- 15ª 
or ((constante_aproximacao >= 22281.938) and (constante_aproximacao <= 22302.053))-- 17ª 
or ((constante_aproximacao >= 22342.286) and (constante_aproximacao <= 22362.401))-- 17ª 
or ((constante_aproximacao >= 24187.943) and (constante_aproximacao <= 24203.029))-- 19ª 
or ((constante_aproximacao >= 24218.117) and (constante_aproximacao <= 24233.203))-- 19ª 

then
e = true
d = false
frame_r = 0
frame_cd = 12
frame_s = 0
indice_curva = 4.56

end

if ((constante_aproximacao >= 1156.739) and (constante_aproximacao <= 1196.97)) or
((constante_aproximacao >= 3118.067) and (constante_aproximacao <= 3158.298))--2º
or  ((constante_aproximacao >= 7433.000) and (constante_aproximacao <= 7473.231))-- 6ª
or  ((constante_aproximacao >= 9002.064) and (constante_aproximacao <= 9042.295))-- 8ª
or ((constante_aproximacao >= 12682.900) and (constante_aproximacao <= 12725.132))-- 11ª 
or ((constante_aproximacao >= 15311.667) and (constante_aproximacao <=  15341.840))-- 12ª 
or ((constante_aproximacao >= 17856.361) and (constante_aproximacao <= 17896.592))-- 14ª 
or ((constante_aproximacao >=  20519.179) and (constante_aproximacao <= 20652.526))-- 15ª 
or ((constante_aproximacao >= 22302.054) and (constante_aproximacao <= 22342.285))-- 17ª 
or ((constante_aproximacao >= 24203.030) and (constante_aproximacao <= 24218.116))-- 19ª 

 then
--valor original para indice 13 1176.854
e = true
d = false
frame_r = 0
frame_cd = 13
frame_s = 0
indice_curva = 4.94

		end
-------------------------------------------------------------------------------
-------------------------------- curva para a direita------------------------
if ((constante_aproximacao >= 1830.632) and (constante_aproximacao <=  1850.748)) or 
((constante_aproximacao >= 2333.534) and (constante_aproximacao <= 2353.648)) or
((constante_aproximacao >= 3530.447) and (constante_aproximacao <= 3550.562)) or--2º
((constante_aproximacao >= 4033.347) and (constante_aproximacao <= 4053.462)) or --2º
((constante_aproximacao >= 4837.999) and (constante_aproximacao <= 4908.406)) or-- 5º
((constante_aproximacao >= 6598.175) and (constante_aproximacao <= 6668.581)) -- 5º
or ((constante_aproximacao >= 7976.137) and (constante_aproximacao <= 7986.195)) --7º
or ((constante_aproximacao >= 8227.587) and (constante_aproximacao <= 8237.645)) --7º
or ((constante_aproximacao >= 9754.408) and (constante_aproximacao <= 9774.523)) --9º
or ((constante_aproximacao >= 10257.308) and (constante_aproximacao <= 10277.423)) --9
or  ((constante_aproximacao >= 11323.473) and (constante_aproximacao <= 11353.646))-- 10ª 
or ((constante_aproximacao >= 12077.823) and (constante_aproximacao <= 12107.996))-- 10ª 
or ((constante_aproximacao >= 16307.421) and (constante_aproximacao <= 16337.594))-- 13ª 
or ((constante_aproximacao >= 17061.771) and (constante_aproximacao <= 17091.944))-- 13ª 
or ((constante_aproximacao >= 21537.639) and (constante_aproximacao <= 21547.697))-- 16ª 
or ((constante_aproximacao >= 21789.090) and (constante_aproximacao <= 21799.147))-- 16ª 
or ((constante_aproximacao >= 23368.215) and (constante_aproximacao <= 23383.302))-- 18ª 
or ((constante_aproximacao >= 23745.386) and (constante_aproximacao <= 23760.472))-- 18ª 
or ((constante_aproximacao >= 24937.279) and (constante_aproximacao <= 24947.336))-- 20ª 
or ((constante_aproximacao >= 25188.730) and (constante_aproximacao <= 25198.788))-- 20ª 

then
e = false
d = true
frame_r = 0
frame_cd = 1
indice_curva = - 0.38
frame_s = 0
end

if ((constante_aproximacao >= 1850.749 ) and (constante_aproximacao <= 1870.864)) or
		((constante_aproximacao >= 2313.417) and (constante_aproximacao <= 2333.532)) or
		((constante_aproximacao >= 3550.563) and (constante_aproximacao <= 3570.678)) or--2º
		((constante_aproximacao >= 4013.231) and (constante_aproximacao <= 4033.346)) or--2º
		((constante_aproximacao >= 4908.407) and (constante_aproximacao <= 4978.813)) or-- 5º
		((constante_aproximacao >= 6527.768) and (constante_aproximacao <= 6598.174)) -- 5º
		or ((constante_aproximacao >= 7986.196) and (constante_aproximacao <= 7996.253)) --7
		or ((constante_aproximacao >= 8217.530) and (constante_aproximacao <= 8227.587)) --7º
		or ((constante_aproximacao >= 9774.524) and (constante_aproximacao <=9794.639)) --9º
		or ((constante_aproximacao >= 10237.192) and (constante_aproximacao <= 10257.307)) --9
   or  ((constante_aproximacao >= 11353.647) and (constante_aproximacao <= 11383.820))-- 10ª 
   or ((constante_aproximacao >= 12047.649) and (constante_aproximacao <= 12077.822))-- 10ª 
	or ((constante_aproximacao >= 16337.595) and (constante_aproximacao <= 16367.768))-- 13ª 
	or ((constante_aproximacao >= 17031.597) and (constante_aproximacao <= 17061.770))-- 13ª 
or ((constante_aproximacao >= 21547.698) and (constante_aproximacao <= 21557.755))-- 16ª 
or ((constante_aproximacao >= 21779.032) and (constante_aproximacao <= 21789.089))-- 16ª 
or ((constante_aproximacao >= 23383.303) and (constante_aproximacao <= 23398.385))-- 18ª 
or ((constante_aproximacao >= 23730.299) and (constante_aproximacao <= 23745.385))-- 18ª 
or ((constante_aproximacao >= 24947.337) and (constante_aproximacao <= 24957.394))-- 20ª 
or ((constante_aproximacao >= 25178.671) and (constante_aproximacao <= 25188.729))-- 20ª 

then
e = false
d = true
frame_r = 0
frame_cd = 2
indice_curva = - 0.76
frame_s = 0
end

if ((constante_aproximacao >= 1870.865 ) and (constante_aproximacao <= 1890.98)) or 
 ((constante_aproximacao >= 2293.4) and (constante_aproximacao <= 2313.416)) or 
((constante_aproximacao >= 3570.679) and (constante_aproximacao <= 3590.794)) or--2º
((constante_aproximacao >= 3993.115) and (constante_aproximacao <= 4013.230)) or--2º
((constante_aproximacao >= 4978.814) and (constante_aproximacao <= 5049.220)) or-- 5º
((constante_aproximacao >= 6457.361) and (constante_aproximacao <= 6527.768)) -- 5º 
or ((constante_aproximacao >= 7996.254) and (constante_aproximacao <= 8006.311)) --7º
or ((constante_aproximacao >= 8207.472) and (constante_aproximacao <= 8217.529)) --7º
or ((constante_aproximacao >= 9794.640) and (constante_aproximacao <=9814.755)) --9º
or ((constante_aproximacao >= 10217.076) and (constante_aproximacao <= 10237.191)) --9
or  ((constante_aproximacao >= 11383.821) and (constante_aproximacao <= 11413.994))-- 10ª 
or ((constante_aproximacao >= 12017.475) and (constante_aproximacao <= 12047.648))-- 10ª 
or ((constante_aproximacao >= 16367.769) and (constante_aproximacao <= 16397.942))-- 13ª 
or ((constante_aproximacao >= 17001.423) and (constante_aproximacao <= 17031.596))-- 13ª 
or ((constante_aproximacao >= 21557.756) and (constante_aproximacao <= 21567.813))-- 16ª 
or ((constante_aproximacao >= 21768.974) and (constante_aproximacao <= 21779.031))-- 16ª 
or ((constante_aproximacao >= 23398.386) and (constante_aproximacao <= 23413.471))-- 18ª 
or ((constante_aproximacao >= 23715.212) and (constante_aproximacao <= 23730.298))-- 18ª 
or ((constante_aproximacao >= 24957.395) and (constante_aproximacao <= 24967.452))-- 20ª 
or ((constante_aproximacao >= 25168.613) and (constante_aproximacao <= 25178.670))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 3
indice_curva = - 1.14
frame_s = 0
end

if ((constante_aproximacao >= 1890.99) and (constante_aproximacao <= 1911.096)) or 
((constante_aproximacao >= 2273.185) and (constante_aproximacao <= 2293.3)) or
((constante_aproximacao >= 3590.795) and (constante_aproximacao <= 3610.910)) or--2º
((constante_aproximacao >= 3972.999) and (constante_aproximacao <= 3993.114)) or--2º
((constante_aproximacao >= 5049.221) and (constante_aproximacao <= 5119.627)) or-- 5º
((constante_aproximacao >= 6386.954) and (constante_aproximacao <= 6457.360)) -- 5º
or ((constante_aproximacao >= 8006.312) and (constante_aproximacao <= 8016.369)) --7º
or ((constante_aproximacao >= 8197.414) and (constante_aproximacao <= 8207.471)) --7º
or ((constante_aproximacao >= 9814.756) and (constante_aproximacao <= 9834.871)) --9º
or ((constante_aproximacao >= 10196.960) and (constante_aproximacao <= 10217.075)) --9
or  ((constante_aproximacao >= 11413.995) and (constante_aproximacao <= 11444.168))-- 10ª 
or ((constante_aproximacao >= 11987.301) and (constante_aproximacao <= 12017.474))-- 10ª 
or ((constante_aproximacao >= 16397.943) and (constante_aproximacao <= 16428.116 ))-- 13ª 
or ((constante_aproximacao >= 16971.249) and (constante_aproximacao <= 17001.422))-- 13ª 
or ((constante_aproximacao >= 21567.814) and (constante_aproximacao <= 21577.871))-- 16ª 
or ((constante_aproximacao >= 21758.916) and (constante_aproximacao <= 21768.973))-- 16ª 
or ((constante_aproximacao >= 23413.472) and (constante_aproximacao <= 23428.558))-- 18ª 
or ((constante_aproximacao >= 23700.125) and (constante_aproximacao <= 23715.211))-- 18ª 
or ((constante_aproximacao >= 24967.453) and (constante_aproximacao <= 24977.510))-- 20ª 
or ((constante_aproximacao >= 25158.555) and (constante_aproximacao <= 25168.612))-- 20ª 

then
e = false
d = true
frame_r = 0
frame_cd = 4
indice_curva = - 1.52
frame_s = 0
end

if ((constante_aproximacao >= 1911.097) and (constante_aproximacao <= 1931.212)) or 
 ((constante_aproximacao >= 2253.069) and (constante_aproximacao <= 2273.184)) or
 ((constante_aproximacao >= 3610.911) and (constante_aproximacao <= 3631.026)) or--2º
 ((constante_aproximacao >= 3952.883) and (constante_aproximacao <= 3972.998)) or--2º
 ((constante_aproximacao >= 5119.628) and (constante_aproximacao <= 5190.034)) or -- 5º
 ((constante_aproximacao >= 6316.547) and (constante_aproximacao <= 6386.953)) -- 5º
 or ((constante_aproximacao >= 8016.369) and (constante_aproximacao <= 8026.427)) --7º
 or ((constante_aproximacao >= 8187.356) and (constante_aproximacao <= 8197.413)) --7º
 or ((constante_aproximacao >= 9834.872) and (constante_aproximacao <= 9854.987)) --9º
 or ((constante_aproximacao >= 10176.844) and (constante_aproximacao <= 10196.959)) --9
 or  ((constante_aproximacao >= 11444.169) and (constante_aproximacao <= 11474.342))-- 10ª 
 or ((constante_aproximacao >= 11957.127) and (constante_aproximacao <= 11987.300))-- 10ª 
or ((constante_aproximacao >= 16428.117) and (constante_aproximacao <= 16458.290))-- 13ª 
or ((constante_aproximacao >= 16941.075) and (constante_aproximacao <= 16971.248))-- 13ª 
or ((constante_aproximacao >= 21577.872) and (constante_aproximacao <= 21587.929))-- 16ª 
or ((constante_aproximacao >= 21748.858) and (constante_aproximacao <= 21758.915))-- 16ª 
or ((constante_aproximacao >= 23428.559) and (constante_aproximacao <= 23443.645 ))-- 18ª 
or ((constante_aproximacao >= 23685.038) and (constante_aproximacao <= 23700.124))-- 18ª 
or ((constante_aproximacao >= 24977.511) and (constante_aproximacao <= 24987.568))-- 20ª 
or ((constante_aproximacao >= 25148.497) and (constante_aproximacao <= 25158.554))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 5
indice_curva = - 1.9
frame_s = 0
end

if ((constante_aproximacao >= 1931.213) and (constante_aproximacao <= 1951.328)) or 
 ((constante_aproximacao >= 2232.953) and (constante_aproximacao <= 2253.068)) or
((constante_aproximacao >= 3631.027) and (constante_aproximacao <= 3651.142)) or--2º
((constante_aproximacao >= 3932.767) and (constante_aproximacao <= 3952.882)) or--2º
((constante_aproximacao >= 5190.035) and (constante_aproximacao <= 5260.441)) or-- 5º
((constante_aproximacao >= 6246.140) and (constante_aproximacao <= 6316.546)) -- 5º
or ((constante_aproximacao >= 8026.427) and (constante_aproximacao <= 8036.485)) --7º 
or ((constante_aproximacao >= 8177.298) and (constante_aproximacao <= 8187.355)) --7º
or ((constante_aproximacao >= 9854.988) and (constante_aproximacao <= 9875.103)) --9º
or ((constante_aproximacao >= 10156.728) and (constante_aproximacao <= 10176.843)) --9º 
or  ((constante_aproximacao >= 11474.343) and (constante_aproximacao <= 11504.516))-- 10ª 
or ((constante_aproximacao >= 11926.953) and (constante_aproximacao <= 11957.126))-- 10ª 
or ((constante_aproximacao >= 16458.291) and (constante_aproximacao <= 16488.464))-- 13ª 
or ((constante_aproximacao >= 16910.901) and (constante_aproximacao <= 16941.074))-- 13ª 
or ((constante_aproximacao >= 21587.930) and (constante_aproximacao <= 21597.987))-- 16ª 
or ((constante_aproximacao >= 21738.800) and (constante_aproximacao <= 21748.857))-- 16ª 
or ((constante_aproximacao >= 23443.646) and (constante_aproximacao <=23458.732))-- 18ª 
or ((constante_aproximacao >=23669.951) and (constante_aproximacao <=23685.037))-- 18ª 
or ((constante_aproximacao >= 24987.569) and (constante_aproximacao <= 24997.626))-- 20ª 
or ((constante_aproximacao >= 25138.439) and (constante_aproximacao <= 25148.496))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 6
indice_curva = - 2.28
frame_s = 0
end

if ((constante_aproximacao >= 1951.329) and (constante_aproximacao <= 1971.444)) or 
 ((constante_aproximacao >= 2212.837) and (constante_aproximacao <= 2232.952)) or
 ((constante_aproximacao >= 3651.143) and (constante_aproximacao <= 3671.258)) or--2º
 ((constante_aproximacao >= 3912.651) and (constante_aproximacao <= 3932.766)) or--2º
 ((constante_aproximacao >= 5260.442) and (constante_aproximacao <= 5330.848)) or -- 5º
((constante_aproximacao >= 6175.733) and (constante_aproximacao <= 6246.139)) -- 5º 
or ((constante_aproximacao >= 8036.486) and (constante_aproximacao <= 8046.544)) --7º
or ((constante_aproximacao >= 8167.240) and (constante_aproximacao <= 8177.297)) --7º
or ((constante_aproximacao >= 9875.104) and (constante_aproximacao <= 9895.219 )) --9º  
or ((constante_aproximacao >= 10136.612) and (constante_aproximacao <= 10156.727)) --9º
or  ((constante_aproximacao >= 11504.517) and (constante_aproximacao <= 11534.690))-- 10ª 
or ((constante_aproximacao >= 11896.779) and (constante_aproximacao <= 11926.952))-- 10ª 
or ((constante_aproximacao >= 16488.465) and (constante_aproximacao <= 16518.638))-- 13ª 
or ((constante_aproximacao >= 16880.727) and (constante_aproximacao <= 16910.900))-- 13ª 
or ((constante_aproximacao >= 21597.988) and (constante_aproximacao <= 21608.045))-- 16ª 
or ((constante_aproximacao >= 21728.742) and (constante_aproximacao <= 21738.799))-- 16ª 
or ((constante_aproximacao >= 23458.733) and (constante_aproximacao <=23473.819))-- 18ª 
or ((constante_aproximacao >= 23654.864) and (constante_aproximacao <=23669.950))-- 18ª 
or ((constante_aproximacao >= 24997.627) and (constante_aproximacao <= 25007.684))-- 20ª 
or ((constante_aproximacao >= 25128.381) and (constante_aproximacao <= 25138.438))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 7
indice_curva = - 2.66
frame_s = 0
end

if  ((constante_aproximacao >= 1971.445) and (constante_aproximacao <= 1991.56)) or 
((constante_aproximacao >= 2192.73) and (constante_aproximacao <= 2212.836)) or
((constante_aproximacao >= 3671.259) and (constante_aproximacao <= 3691.374)) or--2º
((constante_aproximacao >= 3892.535) and (constante_aproximacao <= 3912.650)) or--2º
((constante_aproximacao >= 5330.849) and (constante_aproximacao <= 5401.255)) or-- 5º
((constante_aproximacao >= 6105.326) and (constante_aproximacao <= 6175.732)) -- 5º
or ((constante_aproximacao >= 8046.545) and (constante_aproximacao <= 8056.601)) --7º
or ((constante_aproximacao >= 8157.182) and (constante_aproximacao <= 8167.239)) --7º
or ((constante_aproximacao >= 9895.220) and (constante_aproximacao <= 9915.335)) --9º
or ((constante_aproximacao >= 10116.496) and (constante_aproximacao <= 10136.611)) --9º
or ((constante_aproximacao >= 11534.691) and (constante_aproximacao <= 11564.864))-- 10ª 
or ((constante_aproximacao >= 11866.605) and (constante_aproximacao <= 11896.778))-- 10ª 
or ((constante_aproximacao >= 16518.639) and (constante_aproximacao <= 16548.812))-- 13ª 
or ((constante_aproximacao >= 16850.553) and (constante_aproximacao <= 16880.726))-- 13ª 
or ((constante_aproximacao >= 21608.046) and (constante_aproximacao <= 21618.103))-- 16ª 
or ((constante_aproximacao >= 21718.684) and (constante_aproximacao <= 21728.741))-- 16ª 
or ((constante_aproximacao >= 23473.820) and (constante_aproximacao <=23488.906))-- 18ª 
or ((constante_aproximacao >= 23639.777) and (constante_aproximacao <=23654.863))-- 18ª 
or ((constante_aproximacao >= 25007.685) and (constante_aproximacao <= 25017.742))-- 20ª 
or ((constante_aproximacao >= 25118.323) and (constante_aproximacao <= 25128.380))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 8
indice_curva = - 3.04
frame_s = 0
end

if ((constante_aproximacao >= 1991.57) and (constante_aproximacao <= 2011.676)) or 
 ((constante_aproximacao >= 2172.605) and (constante_aproximacao <= 2192.72)) or
 ((constante_aproximacao >= 3691.375) and (constante_aproximacao <= 3711.490 )) or --2º
 ((constante_aproximacao >= 3872.419) and (constante_aproximacao <= 3892.534)) or--2º
 ((constante_aproximacao >= 5401.256) and (constante_aproximacao <= 5471.662)) or-- 5º
 ((constante_aproximacao >= 6034.919) and (constante_aproximacao <= 6105.325)) -- 5º
 or ((constante_aproximacao >= 8056.602) and (constante_aproximacao <= 8066.659)) --7º
 or ((constante_aproximacao >= 8147.124) and (constante_aproximacao <= 8157.181)) --7º
 or ((constante_aproximacao >= 9915.336) and (constante_aproximacao <= 9935.451)) --9º
 or ((constante_aproximacao >= 10096.380) and (constante_aproximacao <= 10116.495)) --9º
or ((constante_aproximacao >= 11564.865) and (constante_aproximacao <= 11595.038))-- 10ª 
or ((constante_aproximacao >= 11836.431) and (constante_aproximacao <= 11866.604))-- 10ª 
or ((constante_aproximacao >= 16548.813) and (constante_aproximacao <= 16578.986))-- 13ª 
or ((constante_aproximacao >= 16820.379) and (constante_aproximacao <= 16850.552))-- 13ª 
or ((constante_aproximacao >= 21618.104) and (constante_aproximacao <= 21628.161))-- 16ª 
or ((constante_aproximacao >= 21708.626) and (constante_aproximacao <= 21718.683))-- 16ª 
or ((constante_aproximacao >= 23488.907) and (constante_aproximacao <=23503.993))-- 18ª 
or ((constante_aproximacao >= 23624.690) and (constante_aproximacao <=23639.776))-- 18ª 
or ((constante_aproximacao >= 25017.743) and (constante_aproximacao <= 25027.800))-- 20ª 
or ((constante_aproximacao >= 25108.265) and (constante_aproximacao <=25118.322))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 9
indice_curva = - 3.42
frame_s = 0
end

if ((constante_aproximacao >= 2011.677) and (constante_aproximacao <= 2031.792)) or 
((constante_aproximacao >= 2152.489) and (constante_aproximacao <= 2172.604)) or
((constante_aproximacao >= 3711.491) and (constante_aproximacao <= 3731.606)) or--2º
((constante_aproximacao >= 3852.303) and (constante_aproximacao <= 3872.418)) or--2º
((constante_aproximacao >= 5471.663) and (constante_aproximacao <= 5542.069)) or-- 5º
((constante_aproximacao >= 5964.512) and (constante_aproximacao <= 6034.918)) -- 5º
or ((constante_aproximacao >= 8066.660) and (constante_aproximacao <= 8076.717)) --7º
or ((constante_aproximacao >= 8137.066) and (constante_aproximacao <= 8147.123)) --7º
or ((constante_aproximacao >= 9935.452) and (constante_aproximacao <= 9955.567)) --9º
or ((constante_aproximacao >= 10076.264) and (constante_aproximacao <= 10096.379)) --9º
or ((constante_aproximacao >= 11595.039) and (constante_aproximacao <= 11625.212))-- 10ª 
or ((constante_aproximacao >= 11806.257) and (constante_aproximacao <= 11836.430))-- 10ª 
or ((constante_aproximacao >= 16578.987) and (constante_aproximacao <= 16609.160))-- 13ª 
or ((constante_aproximacao >= 16790.205) and (constante_aproximacao <= 16820.378))-- 13ª 
or ((constante_aproximacao >= 21628.162) and (constante_aproximacao <= 21638.219))-- 16ª 
or ((constante_aproximacao >= 21698.568) and (constante_aproximacao <= 21708.625))-- 16ª 
or ((constante_aproximacao >= 23503.994) and (constante_aproximacao <=23519.080))-- 18ª 
or ((constante_aproximacao >= 23609.603) and (constante_aproximacao <=23624.689))-- 18ª 
or ((constante_aproximacao >= 25027.801) and (constante_aproximacao <= 25037.858))-- 20ª 
or ((constante_aproximacao >= 25098.207) and (constante_aproximacao <= 25108.264))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 10
indice_curva = - 3.8
frame_s = 0
end

if ((constante_aproximacao >= 2031.793) and (constante_aproximacao <= 2051.908)) or 
 ((constante_aproximacao >= 2132.373) and (constante_aproximacao <= 2152.488)) or
 ((constante_aproximacao >= 3731.607) and (constante_aproximacao <= 3751.722)) or--2º
 ((constante_aproximacao >= 3832.187) and (constante_aproximacao <= 3852.302)) or--2º
 ((constante_aproximacao >= 5542.070) and (constante_aproximacao <= 5612.476)) or -- 5º
 ((constante_aproximacao >= 5894.105) and (constante_aproximacao <= 5964.511)) -- 5º
 or ((constante_aproximacao >= 8076.718) and (constante_aproximacao <= 8086.775)) --7º
 or ((constante_aproximacao >= 8127.008) and (constante_aproximacao <= 8137.065)) --7º
 or ((constante_aproximacao >= 9955.568) and (constante_aproximacao <= 9975.683)) --9º
 or ((constante_aproximacao >= 10056.148) and (constante_aproximacao <= 10076.263)) --9º
 or ((constante_aproximacao >= 11625.213) and (constante_aproximacao <= 11655.386))-- 10ª 
 or ((constante_aproximacao >= 11776.083) and (constante_aproximacao <= 11806.256))-- 10ª 
or ((constante_aproximacao >= 16609.161) and (constante_aproximacao <= 16639.334))-- 13ª 
or ((constante_aproximacao >= 16760.031) and (constante_aproximacao <= 16790.204))-- 13ª 
or ((constante_aproximacao >= 21638.220) and (constante_aproximacao <= 21648.277))-- 16ª 
or ((constante_aproximacao >= 21688.510) and (constante_aproximacao <= 21698.567))-- 16ª 
or ((constante_aproximacao >= 23519.081) and (constante_aproximacao <=23534.167))-- 18ª 
or ((constante_aproximacao >= 23594.516) and (constante_aproximacao <=23609.602))-- 18ª 
or ((constante_aproximacao >= 25037.859) and (constante_aproximacao <= 25047.916))-- 20ª 
or ((constante_aproximacao >= 25088.149) and (constante_aproximacao <= 25098.206))-- 20ª 

 then
e = false
d = true
frame_r = 0
frame_cd = 11
indice_curva = - 4.18
frame_s = 0
end

if ((constante_aproximacao >= 2051.909) and (constante_aproximacao <= 2072.024)) or 
((constante_aproximacao >= 2112.257) and (constante_aproximacao <= 2132.372)) or
((constante_aproximacao >= 3751.723) and (constante_aproximacao <= 3771.838)) or--2º
((constante_aproximacao >= 3812.071) and (constante_aproximacao <= 3832.186)) or--2º
((constante_aproximacao >= 5612.477) and (constante_aproximacao <= 5682.883)) or-- 5º
((constante_aproximacao >= 5823.698) and (constante_aproximacao <= 5894.104)) -- 5º 
or ((constante_aproximacao >= 8086.776) and (constante_aproximacao <= 8096.833)) --7º
or ((constante_aproximacao >= 8116.950) and (constante_aproximacao <= 8127.007)) --7º
or ((constante_aproximacao >= 9975.684) and (constante_aproximacao <= 9995.799)) --9º
or ((constante_aproximacao >= 10036.032) and (constante_aproximacao <= 10056.147)) --9º
or ((constante_aproximacao >= 11655.387) and (constante_aproximacao <= 11685.560))-- 10ª 
or ((constante_aproximacao >= 11745.909) and (constante_aproximacao <= 11776.082))-- 10ª 
or ((constante_aproximacao >= 16639.335) and (constante_aproximacao <= 16669.508))-- 13ª 
or ((constante_aproximacao >= 16729.857) and (constante_aproximacao <= 16760.030))-- 13ª 
or ((constante_aproximacao >= 21648.278) and (constante_aproximacao <= 21658.335))-- 16ª 
or ((constante_aproximacao >= 21678.452) and (constante_aproximacao <= 21688.509))-- 16ª 
or ((constante_aproximacao >= 23534.168) and (constante_aproximacao <=23549.254))-- 18ª 
or ((constante_aproximacao >= 23579.429) and (constante_aproximacao <=23594.515))-- 18ª 
or ((constante_aproximacao >= 25047.917) and (constante_aproximacao <= 25057.974))-- 20ª 
or ((constante_aproximacao >= 25078.091) and (constante_aproximacao <= 25088.148))-- 20ª 

then
e = false
d = true
frame_r = 0
frame_cd = 12
indice_curva = - 4.56
frame_s = 0
end

if ((constante_aproximacao >= 2072.025) and (constante_aproximacao <= 2112.256)) or
((constante_aproximacao >= 3771.839) and (constante_aproximacao <= 3812.070)) or--2º
((constante_aproximacao >= 5682.884) and (constante_aproximacao <= 5823.697)) -- 5º
or ((constante_aproximacao >= 8096.834) and (constante_aproximacao <= 8116.949)) --7º
or ((constante_aproximacao >= 9995.800) and (constante_aproximacao <= 10036.031 )) --9º
or ((constante_aproximacao >= 11685.561) and (constante_aproximacao <= 11745.908))-- 10ª 
or ((constante_aproximacao >= 16669.509) and (constante_aproximacao <= 16729.856))-- 13ª 
or ((constante_aproximacao >= 21658.336) and (constante_aproximacao <= 21678.451))-- 16ª 
or ((constante_aproximacao >= 23549.255) and (constante_aproximacao <=23579.428))-- 18ª 
or ((constante_aproximacao >= 25057.975) and (constante_aproximacao <= 25078.090))-- 20ª 

 then
--valor original para indice 13 1176.854
e = false
d = true
frame_r = 0
frame_cd = 13
indice_curva = - 4.94
frame_s = 0

		end



end

if cat_p == 2 and p_t == 3 then-- trecho ribeirao preto - são carlos
  --frames de reta
 if ((constante_aproximacao >= 0 ) and (constante_aproximacao <= 6516.128 )) 
 or ((constante_aproximacao >= 8576.129) and (constante_aproximacao <= 8596.128))-- salta para frames de subida
 or ((constante_aproximacao >= 9056.128) and (constante_aproximacao <= 28000))-- volta  e ida para subida
  or ((constante_aproximacao >= 28441) and (constante_aproximacao <= 48870))-- fim da primeira reta 
  or ((constante_aproximacao >= 55371)) and (constante_aproximacao <=  71660) -- volta da  1ºcurva esquerda [começo e fim da 2º reta]
 or ((constante_aproximacao >= 76550)) and (constante_aproximacao <=  83066) -- volta 1º curva direita[começo e fim da 3º reta]
 or ((constante_aproximacao >= 87957)) and (constante_aproximacao <= 101000)--volta 2º curva esq[começo e fim da 4º reta]
 then -- reta regular 1
  frame_r =  1 
  frame_s = 0
  e = false
  end
  
    
 if ((constante_aproximacao >= 6516.129 ) and (constante_aproximacao <= 7016.128 ))  
 or ((constante_aproximacao >= 8556.129) and (constante_aproximacao <= 8576.128))
 then -- reta regular 2
  frame_r =  2 
  frame_s = 0
  
  end
  
  
 if ((constante_aproximacao >= 7016.129) and (constante_aproximacao <= 7516.128 )) 
  or ((constante_aproximacao >= 8536.129 ) and (constante_aproximacao <= 8556.128))
 then -- reta regular 3
  frame_r =  3 
  frame_s = 0
  
  end
  
  
 if ((constante_aproximacao >= 7516.129) and (constante_aproximacao <=  8016.128))  
 or ((constante_aproximacao >= 8516.129 ) and (constante_aproximacao <= 8536.128))
 then -- reta regular 4
  frame_r =  4 
  frame_s = 0
  
  end
  
 if ((constante_aproximacao >= 8016.129 ) and (constante_aproximacao <= 8516.128))  then -- reta regular 5
  frame_r =  5
  frame_s = 0
  
  end
  
  ---frames de subida
  if ((constante_aproximacao >= 8596.128) and (constante_aproximacao <= 8616.128))-- frame subida 1
  or ((constante_aproximacao >= 9036.129) and (constante_aproximacao <= 9056.128))-- salta para frame de reta
   or ((constante_aproximacao >= 28001) and (constante_aproximacao <= 28020)) -- ida  2º subida 
    or ((constante_aproximacao >= 28421) and (constante_aproximacao <= 28440))-- volta 2º subida -- salto parareta
 then -- 
  frame_r =  0
  frame_s = 1
  
  end
  
  
    if ((constante_aproximacao >= 8616.129) and (constante_aproximacao <= 8636.128))-- frame subida 2
    or ((constante_aproximacao >= 9016.129) and (constante_aproximacao <= 9036.128))
    or ((constante_aproximacao >= 28021) and (constante_aproximacao <= 28040 ))-- ida 2º subida
    or ((constante_aproximacao >= 28401) and (constante_aproximacao <= 28420))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 2
  
  end
  
     if ((constante_aproximacao >= 8636.129) and (constante_aproximacao <= 8656.128))-- frame subida 3
     or ((constante_aproximacao >= 8996.129) and (constante_aproximacao <= 9016.128))
     or ((constante_aproximacao >= 28041) and (constante_aproximacao <=  28060))-- ida 2º subida
    or ((constante_aproximacao >= 28381) and (constante_aproximacao <= 28400))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 3
  
  end
  
     if ((constante_aproximacao >= 8656.129) and (constante_aproximacao <=  8676.128))-- frame subida 4
  or ((constante_aproximacao >= 8976.128) and (constante_aproximacao <= 8996.128))
  or ((constante_aproximacao >= 28061) and (constante_aproximacao <=  28080))-- ida 2º subida
     or ((constante_aproximacao >= 28361) and (constante_aproximacao <= 28380))-- volta 2º subida
  
 then 
  frame_r =  0
  frame_s = 4
  
  end
  
     if ((constante_aproximacao >= 8676.129) and (constante_aproximacao <= 8696.128 ))-- frame subida 5
 or ((constante_aproximacao >= 8956.129) and (constante_aproximacao <= 8976.128))
 or ((constante_aproximacao >= 28081) and (constante_aproximacao <=  28100))-- ida 2º subida
   or ((constante_aproximacao >= 28341 ) and (constante_aproximacao <= 28360))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 5
  
  end
  
  if ((constante_aproximacao >= 8696.129 ) and (constante_aproximacao <= 8716.128))-- frame subida 6
  or ((constante_aproximacao >= 8936.129) and (constante_aproximacao <= 8956.128))
  or ((constante_aproximacao >= 28101) and (constante_aproximacao <=  28120))-- ida 2º subida
   or ((constante_aproximacao >= 28321) and (constante_aproximacao <= 28340 ))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 6
  
  end
  
   if ((constante_aproximacao >= 8716.129) and (constante_aproximacao <= 8736.128))-- frame subida 7
 or ((constante_aproximacao >= 8916.129) and (constante_aproximacao <= 8936.128 ))
 or ((constante_aproximacao >= 28121) and (constante_aproximacao <= 28122 ))-- ida 2º subida
 or ((constante_aproximacao >= 28301) and (constante_aproximacao <=  28320))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 7
  
  end
  
   if ((constante_aproximacao >= 8736.129) and (constante_aproximacao <= 8756.128))-- frame subida 8
  or ((constante_aproximacao >= 8896.129) and (constante_aproximacao <= 8916.128 ))
  or ((constante_aproximacao >= 28122) and (constante_aproximacao <= 28142 ))-- ida 2º subida
     or ((constante_aproximacao >= 28281) and (constante_aproximacao <=  28300 ))-- volta 2º subida
  
 then 
  frame_r =  0
  frame_s = 8
  
  end
  if ((constante_aproximacao >= 8756.129) and (constante_aproximacao <= 8776.128 ))-- frame subida 9
   or ((constante_aproximacao >= 8876.129 ) and (constante_aproximacao <= 8896.128 ))
   or ((constante_aproximacao >= 28143) and (constante_aproximacao <=  28160))-- ida 2º subida
   or ((constante_aproximacao >= 28261) and (constante_aproximacao <=   28280))-- volta 2º subida
   
 then 
  frame_r =  0
  frame_s = 9
  
end
 if ((constante_aproximacao >= 8776.129) and (constante_aproximacao <= 8796.128 ))-- frame subida 10
  or ((constante_aproximacao >= 8856.129) and (constante_aproximacao <= 8876.128 ))
   or ((constante_aproximacao >= 28161) and (constante_aproximacao <=  28180))-- ida 2º subida
   or ((constante_aproximacao >= 28241) and (constante_aproximacao <=   28260))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 10
  
  end
  
  if ((constante_aproximacao >= 8796.129) and (constante_aproximacao <= 8816.128 ))-- frame subida 11
 or ((constante_aproximacao >= 8836.129) and (constante_aproximacao <= 8856.128 ))
 or ((constante_aproximacao >= 28181) and (constante_aproximacao <=  28200))-- ida 2º subida
 or ((constante_aproximacao >= 28221) and (constante_aproximacao <=   28240))-- volta 2º subida
 then 
  frame_r =  0
  frame_s = 11
  
  end
  
  
  if ((constante_aproximacao >= 8816.129) and (constante_aproximacao <=  8836.128))-- frame subida 12
  or ((constante_aproximacao >= 28200) and (constante_aproximacao <= 28220  ))-- ida 2º subida
 then 
  frame_r =  0
  frame_s = 12
  
end

-- curva para esquerda
if ((constante_aproximacao >= 48871) and (constante_aproximacao <= 49120))-- ida esquerd
or ((constante_aproximacao >= 55121)) and (constante_aproximacao <= 55370) -- volta 1º curva esq
 or ((constante_aproximacao >= 83066)) and (constante_aproximacao <=  83254)--ida 2º curva esq
or ((constante_aproximacao >= 87769)) and (constante_aproximacao <= 87956)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 1
frame_s = 0
indice_curva = 0.38

end

if ((constante_aproximacao >= 49121) and (constante_aproximacao <=  49370))-- ida esquerd
or ((constante_aproximacao >= 54871)) and (constante_aproximacao <= 55120) -- volta 1º curva esq
 or ((constante_aproximacao >= 83255)) and (constante_aproximacao <= 83442)--ida 2º curva esq
or ((constante_aproximacao >= 87581)) and (constante_aproximacao <= 87768)--volta 2º curva esq


then
e = true
d = false
frame_r = 0
frame_cd = 2
frame_s = 0
indice_curva = 0.76


end

if ((constante_aproximacao >= 49371) and (constante_aproximacao <=  49620))-- ida esquerd 
or ((constante_aproximacao >= 54621)) and (constante_aproximacao <= 54870) -- volta 1º curva esq
 or ((constante_aproximacao >= 83443)) and (constante_aproximacao <= 83630)--ida 2º curva esq
or ((constante_aproximacao >= 87393)) and (constante_aproximacao <= 87580)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 3
frame_s = 0
indice_curva = 1.14


end

if ((constante_aproximacao >= 49621) and (constante_aproximacao <= 49870 ))-- ida esquerd 
or ((constante_aproximacao >= 54371)) and (constante_aproximacao <= 54620) -- volta 1º curva esq
 or ((constante_aproximacao >= 83631)) and (constante_aproximacao <= 83818)--ida 2º curva esq
or ((constante_aproximacao >= 87205)) and (constante_aproximacao <= 87392)--volta 2º curva esq


then
e = true
d = false
frame_r = 0
frame_cd = 4
frame_s = 0
indice_curva = 1.52

end

if ((constante_aproximacao >= 49871) and (constante_aproximacao <=  50120))-- ida esquerd 
or ((constante_aproximacao >= 54121)) and (constante_aproximacao <= 54370) -- volta 1º curva esq
 or ((constante_aproximacao >= 83819)) and (constante_aproximacao <= 84006)--ida 2º curva esq
or ((constante_aproximacao >= 87017)) and (constante_aproximacao <= 87204)--volta 2º curva esq


then
e = true
d = false
frame_r = 0
frame_cd = 5
frame_s = 0
indice_curva = 1.9

end

if ((constante_aproximacao >= 50121) and (constante_aproximacao <=  50370))-- ida esquerd 
or ((constante_aproximacao >= 53871)) and (constante_aproximacao <= 54120) -- volta 1º curva esq
 or ((constante_aproximacao >= 84007)) and (constante_aproximacao <= 84194)--ida 2º curva esq
or ((constante_aproximacao >= 86829)) and (constante_aproximacao <= 87016)--volta 2º curva esq



then
e = true
d = false
frame_r = 0
frame_cd = 6
frame_s = 0
indice_curva = 2.28

end


if ((constante_aproximacao >= 50371) and (constante_aproximacao <= 50620 ))-- ida esquerd 
or ((constante_aproximacao >= 53621) and (constante_aproximacao <= 53870)) -- volta 1º curva esq
or ((constante_aproximacao >= 84195)) and (constante_aproximacao <= 84382)--ida 2º curva esq
or ((constante_aproximacao >= 86641)) and (constante_aproximacao <= 86828)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 7
frame_s = 0
indice_curva = 2.66

end
  

if ((constante_aproximacao >= 50621) and (constante_aproximacao <= 50870))-- ida esquerd 
or ((constante_aproximacao >= 53371) and (constante_aproximacao <= 53620)) -- volta 1º curva esq
or ((constante_aproximacao >= 84383)) and (constante_aproximacao <= 84570)--ida 2º curva esq
or ((constante_aproximacao >= 86453)) and (constante_aproximacao <= 86640)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 8
frame_s = 0
indice_curva = 3.04

end  
  
 
if ((constante_aproximacao >= 50871) and (constante_aproximacao <= 51120))-- ida esquerd
or ((constante_aproximacao >= 53121) and (constante_aproximacao <=  53370)) -- volta 1º curva esq
or ((constante_aproximacao >= 84571)) and (constante_aproximacao <= 84758)--ida 2º curva esq
or ((constante_aproximacao >= 86265)) and (constante_aproximacao <=86452 )--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 9
frame_s = 0
indice_curva = 3.42

end  


if ((constante_aproximacao >= 51121) and (constante_aproximacao <= 51370))-- ida esquerd 
or ((constante_aproximacao >= 52871) and (constante_aproximacao <=  53120)) -- volta 1º curva esq
or ((constante_aproximacao >= 84760)) and (constante_aproximacao <= 84946)--ida 2º curva esq
or ((constante_aproximacao >= 86077)) and (constante_aproximacao <= 86264)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 10
frame_s = 0
indice_curva = 3.8

end


if ((constante_aproximacao >= 51371) and (constante_aproximacao <= 51620))-- ida esquerd 
or ((constante_aproximacao >= 52621) and (constante_aproximacao <=  52870)) -- volta 1º curva esq
or ((constante_aproximacao >= 84947)) and (constante_aproximacao <= 85134)--ida 2º curva esq
or ((constante_aproximacao >= 85889)) and (constante_aproximacao <= 86076)--volta 2º curva esq


then
e = true
d = false
frame_r = 0
frame_cd = 11
frame_s = 0
indice_curva = 4.18

end


if ((constante_aproximacao >= 51620) and (constante_aproximacao <= 51870))-- ida esquerd 
or ((constante_aproximacao >= 52371) and (constante_aproximacao <=  52620)) -- volta 1º curva esq
or ((constante_aproximacao >= 85135)) and (constante_aproximacao <= 85322)--ida 2º curva esq
or ((constante_aproximacao >= 85700)) and (constante_aproximacao <= 85888)--volta 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 12
frame_s = 0
indice_curva = 4.56

end


if ((constante_aproximacao >= 51871) and (constante_aproximacao <= 52120 )) -- volta 1º curva esq
or ((constante_aproximacao >= 52121) and (constante_aproximacao <=  52370)) -- volta 1º curva esq
or ((constante_aproximacao >= 85323)) and (constante_aproximacao <= 85698)--ida 2º curva esq

then
e = true
d = false
frame_r = 0
frame_cd = 13
frame_s = 0
indice_curva = 4.94

end

--curva para direita
if ((constante_aproximacao >= 71661)) and (constante_aproximacao <=  71849)-- ida d
or ((constante_aproximacao >= 76362)) and (constante_aproximacao <= 76550) -- volta 1º curva d



then
e = false
d = true
frame_r = 0
frame_cd = 1
frame_s = 0
indice_curva = - 0.38

end

if ((constante_aproximacao >= 71850)) and (constante_aproximacao <=  72037)-- ida esquerd
or ((constante_aproximacao >= 76174)) and (constante_aproximacao <=76361) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 2
frame_s = 0
indice_curva = - 0.76

end

if ((constante_aproximacao >= 72038)) and (constante_aproximacao <= 72225)-- ida esquerd
or ((constante_aproximacao >= 75986)) and (constante_aproximacao <=76173) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 3
frame_s = 0
indice_curva = - 1.14

end

 
if ((constante_aproximacao >= 72226)) and (constante_aproximacao <= 72413 )-- ida esquerd
or ((constante_aproximacao >= 75798)) and (constante_aproximacao <=75985) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 4
frame_s = 0
indice_curva = - 1.52

end 



if ((constante_aproximacao >= 72414)) and (constante_aproximacao <=  72601)-- ida esquerd
or ((constante_aproximacao >= 75610)) and (constante_aproximacao <= 75797) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 5
frame_s = 0
indice_curva = - 1.9

end 


if ((constante_aproximacao >= 72602)) and (constante_aproximacao <= 72789 )-- ida esquerd
or ((constante_aproximacao >= 75422)) and (constante_aproximacao <= 75609) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 6
frame_s = 0
indice_curva = - 2.28

end 


if ((constante_aproximacao >= 72790)) and (constante_aproximacao <=  72977)-- ida esquerd
or ((constante_aproximacao >= 75234)) and (constante_aproximacao <= 75421) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 7
frame_s = 0
indice_curva = - 2.66

end 

if ((constante_aproximacao >=  72978)) and (constante_aproximacao <= 73165)-- ida esquerd
or ((constante_aproximacao >= 75046)) and (constante_aproximacao <= 75233) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 8
frame_s = 0
indice_curva = - 3.04

end 


if ((constante_aproximacao >= 73166)) and (constante_aproximacao <= 73353)-- ida esquerd
or ((constante_aproximacao >= 74858)) and (constante_aproximacao <= 75045) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 9
frame_s = 0
indice_curva = - 3.42

end 


if ((constante_aproximacao >= 73354)) and (constante_aproximacao <= 73541)-- ida esquerd
or ((constante_aproximacao >= 74670)) and (constante_aproximacao <= 74857) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 10
frame_s = 0
indice_curva = - 3.8

end 


if ((constante_aproximacao >= 73542)) and (constante_aproximacao <= 73729)-- ida esquerd
or ((constante_aproximacao >= 74482)) and (constante_aproximacao <= 74669) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 11
frame_s = 0
indice_curva = - 4.18

end 

if ((constante_aproximacao >= 73730)) and (constante_aproximacao <= 73917)-- ida esquerd
or ((constante_aproximacao >= 74294)) and (constante_aproximacao <= 74481) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 12
frame_s = 0
indice_curva = - 4.56

end 


if ((constante_aproximacao >= 73918)) and (constante_aproximacao <= 74293)-- ida esquerd
--or ((constante_aproximacao >= 55121)) and (constante_aproximacao <= 55370) -- volta 1º curva esq



then
e = false
d = true
frame_r = 0
frame_cd = 13
frame_s = 0
indice_curva = - 4.94

end 

 end 
 
 if cat_p == 2 and p_t == 2 then-- trecho franca- batatais
 --reta
  if ((constante_aproximacao >= 0 ) and (constante_aproximacao <= 145.2 )) -- 1º reta

 then -- reta regular 1
  frame_r =  5 
  frame_s = 0
  e = false
  
  
end
  if ((constante_aproximacao >= 146.2 ) and (constante_aproximacao <=  290.4)) -- 1º reta

 then -- reta regular 1
  frame_r =  4 
  frame_s = 0
  e = false
end
  if ((constante_aproximacao >= 291.4 ) and (constante_aproximacao <= 435.6)) -- 1º reta

 then -- reta regular 1
  frame_r =  3 
  frame_s = 0
  e = false
end

if ((constante_aproximacao >= 436.6 ) and (constante_aproximacao <= 580.8 )) -- 1º reta

 then -- reta regular 1
  frame_r =  2 
  frame_s = 0
  e = false
end
if ((constante_aproximacao >= 581.8 ) and (constante_aproximacao <=  726)) -- 1º reta
  or ((constante_aproximacao >= 2171) and (constante_aproximacao <= 2900))-- 2º reta
  or ((constante_aproximacao >= 3630) and (constante_aproximacao <= 7263 ))-- 3º reta
  or ((constante_aproximacao >= 7994) and (constante_aproximacao <= 11623))-- 4 º reta
or ((constante_aproximacao >= 12353) and (constante_aproximacao <=15982 ))-- 5º reta
or ((constante_aproximacao >= 17281) and (constante_aproximacao <= 23810))-- 6 º reta
or ((constante_aproximacao >= 26021) and (constante_aproximacao <= 28198))-- 7 reta
 or ((constante_aproximacao >= 29629) and (constante_aproximacao <= 31806))-- 8 reta
or ((constante_aproximacao >= 33237) and (constante_aproximacao <= 44126))--  9 reta
or ((constante_aproximacao >= 45557) and (constante_aproximacao <= 49400 ))--  7 d volta (fim do trecho)
     
 then 
  frame_r =  1 
  frame_s = 0
  e = false
  d = false
  frame_cd = 0
end


 --curva esquerda
if ((constante_aproximacao >= 727) and (constante_aproximacao <= 782.5))-- ida direita
or ((constante_aproximacao >= 2115.5) and (constante_aproximacao <= 2170))--volta direita
or ((constante_aproximacao >= 7264) and (constante_aproximacao <= 7292))-- 2 curva direita ida
or ((constante_aproximacao >= 7966) and (constante_aproximacao <= 7993))-- 2 curva direita ida
or ((constante_aproximacao >= 15983) and (constante_aproximacao <= 16030))-- 5 º curva direita ida
or ((constante_aproximacao >= 17231) and (constante_aproximacao <= 17280))-- 5 º curva direita vo
or ((constante_aproximacao >= 28199) and (constante_aproximacao <= 28253))-- 6 d ida
or ((constante_aproximacao >= 29574) and (constante_aproximacao <= 29628))-- 6 d ida
or ((constante_aproximacao >= 44127) and (constante_aproximacao <= 44181))--  7 d ida
or ((constante_aproximacao >= 45502) and (constante_aproximacao <= 45556 ))--  7 d volta
     
then
e = true
d = false
frame_r = 0
frame_cd = 1
frame_s = 0
indice_curva =  0.38

end  

if ((constante_aproximacao >= 783.5) and (constante_aproximacao <= 838))-- ida direita
or ((constante_aproximacao >= 2060) and (constante_aproximacao <= 2114.5))--volta direita
  or ((constante_aproximacao >=  7293) and (constante_aproximacao <=7320))-- 2 curva direita ida
or ((constante_aproximacao >= 7938) and (constante_aproximacao <= 7965))-- 2 curva direita ida
or ((constante_aproximacao >= 16031) and (constante_aproximacao <= 16080))-- 5 º curva direita ida
or ((constante_aproximacao >= 17181) and (constante_aproximacao <= 17230))-- 5 º curva direita vo
or ((constante_aproximacao >= 28254) and (constante_aproximacao <= 28308))-- 6 d ida
or ((constante_aproximacao >= 29519) and (constante_aproximacao <= 29573))-- 6 d ida
or ((constante_aproximacao >= 44182) and (constante_aproximacao <= 44236))--  7 d ida
or ((constante_aproximacao >= 45447) and (constante_aproximacao <= 45501))--  7 d volta
     
then
e = true
d = false
frame_r = 0
frame_cd = 2
frame_s = 0
frame_cd = 2
indice_curva =  0.76

end 


if ((constante_aproximacao >=  839) and (constante_aproximacao <= 893.5))-- ida direita
or ((constante_aproximacao >= 2004.5) and (constante_aproximacao <= 2059))--volta direita
or ((constante_aproximacao >= 7321) and (constante_aproximacao <= 7348))-- 2 curva direita ida
or ((constante_aproximacao >= 7910) and (constante_aproximacao <= 7937))-- 2 curva direita ida
or ((constante_aproximacao >= 16081) and (constante_aproximacao <= 16130))-- 5 º curva direita ida
or ((constante_aproximacao >= 17131) and (constante_aproximacao <= 17180))-- 5 º curva direita vo
or ((constante_aproximacao >= 28309) and (constante_aproximacao <= 28363))-- 6 d ida
or ((constante_aproximacao >= 29464) and (constante_aproximacao <= 29518))-- 6 d ida
or ((constante_aproximacao >= 44237) and (constante_aproximacao <= 44291))--  7 d ida
or ((constante_aproximacao >= 45392) and (constante_aproximacao <= 45446))--  7 d volta
   

then
e = true
d = false
frame_r = 0
frame_cd = 3
frame_s = 0
indice_curva =  1.14

end 

if ((constante_aproximacao >=  894.5) and (constante_aproximacao <= 949))-- ida direita
or ((constante_aproximacao >= 1949) and (constante_aproximacao <= 2003.5))--volta direita
or ((constante_aproximacao >= 7349) and (constante_aproximacao <=7376 ))-- 2 curva direita ida
or ((constante_aproximacao >= 7882) and (constante_aproximacao <= 7909))-- 2 curva direita ida
or ((constante_aproximacao >= 16131) and (constante_aproximacao <= 16180))-- 5 º curva direita ida
or ((constante_aproximacao >= 17081) and (constante_aproximacao <= 17130))-- 5 º curva direita vo
or ((constante_aproximacao >= 28364) and (constante_aproximacao <= 28418))-- 6 d ida
or ((constante_aproximacao >= 29409) and (constante_aproximacao <= 29463))-- 6 d ida
or ((constante_aproximacao >= 44292) and (constante_aproximacao <= 44346))--  7 d ida
or ((constante_aproximacao >= 45337) and (constante_aproximacao <= 45391))--  7 d volta
 
 
then
e = true
d = false
frame_r = 0
frame_cd = 4
frame_s = 0
indice_curva =  1.52

end 


if ((constante_aproximacao >=  950) and (constante_aproximacao <= 1004.5))-- ida direita
or ((constante_aproximacao >= 1893.5) and (constante_aproximacao <= 1948))--volta direita
or ((constante_aproximacao >= 7377 ) and (constante_aproximacao <=7404))-- 2 curva direita ida
or ((constante_aproximacao >= 7854) and (constante_aproximacao <= 7881))-- 2 curva direita ida
or ((constante_aproximacao >= 16181) and (constante_aproximacao <= 16230))-- 5 º curva direita ida
or ((constante_aproximacao >= 17031) and (constante_aproximacao <= 17080))-- 5 º curva direita volta
or ((constante_aproximacao >= 28419) and (constante_aproximacao <= 28473))-- 6 d ida
or ((constante_aproximacao >= 29354) and (constante_aproximacao <= 29408))-- 6 d ida
or ((constante_aproximacao >= 44347) and (constante_aproximacao <= 44401))--  7 d ida
or ((constante_aproximacao >= 45282) and (constante_aproximacao <= 45336))--  7 d volta
 

then
e = true
d = false
frame_r = 0
frame_cd = 5
frame_s = 0
indice_curva =  1.9

end 

if ((constante_aproximacao >=  1005.5) and (constante_aproximacao <= 1060))-- ida direita
or ((constante_aproximacao >= 1838 ) and (constante_aproximacao <= 1892.5))--volta direita
or ((constante_aproximacao >= 7405) and (constante_aproximacao <= 7432))-- 2 curva direita ida
or ((constante_aproximacao >= 7826) and (constante_aproximacao <= 7853))-- 2 curva direita ida
or ((constante_aproximacao >= 16231) and (constante_aproximacao <= 16280))-- 5 º curva direita ida
or ((constante_aproximacao >= 16981) and (constante_aproximacao <= 17030))-- 5 º curva direita volta
or ((constante_aproximacao >= 28474) and (constante_aproximacao <= 28528))-- 6 d ida
or ((constante_aproximacao >= 29299) and (constante_aproximacao <= 29353))-- 6 d ida
or ((constante_aproximacao >= 44402) and (constante_aproximacao <= 44456))--  7 d ida
or ((constante_aproximacao >= 45227) and (constante_aproximacao <= 45281))--  7 d volta
  



then
e = true
d = false
frame_r = 0
frame_cd = 6
frame_s = 0
indice_curva =  2.28

end 

if ((constante_aproximacao >=  1061) and (constante_aproximacao <= 1115.5))-- ida direita
or ((constante_aproximacao >= 1782.5 ) and (constante_aproximacao <= 1837))--volta direita
or ((constante_aproximacao >= 7433) and (constante_aproximacao <=7460))-- 2 curva direita ida
or ((constante_aproximacao >= 7797) and (constante_aproximacao <= 7825))-- 2 curva direita ida
or ((constante_aproximacao >= 16281) and (constante_aproximacao <= 16330))-- 5 º curva direita ida
or ((constante_aproximacao >= 16931) and (constante_aproximacao <= 16980 ))-- 5 º curva direita volta
or ((constante_aproximacao >= 28529) and (constante_aproximacao <= 28583))-- 6 d ida
or ((constante_aproximacao >= 29244) and (constante_aproximacao <= 29298))-- 6 d ida
or ((constante_aproximacao >= 44457) and (constante_aproximacao <= 44511))--  7 d ida
or ((constante_aproximacao >= 45172) and (constante_aproximacao <= 45226))--  7 d volta
  


then
e = true
d = false
frame_r = 0
frame_cd = 7
frame_s = 0
indice_curva =  2.66

end


if ((constante_aproximacao >=  1116.5) and (constante_aproximacao <= 1171))-- ida direita
or ((constante_aproximacao >= 1727) and (constante_aproximacao <=1781.5 ))--volta direita
or ((constante_aproximacao >= 7461) and (constante_aproximacao <=7488))-- 2 curva direita ida
or ((constante_aproximacao >= 7769) and (constante_aproximacao <= 7796))-- 2 curva direita ida
or ((constante_aproximacao >= 16331) and (constante_aproximacao <= 16380))-- 5 º curva direita ida
or ((constante_aproximacao >= 16881) and (constante_aproximacao <= 16930))-- 5 º curva direita volta
or ((constante_aproximacao >= 28584) and (constante_aproximacao <= 28638))-- 6 d ida
or ((constante_aproximacao >= 29189) and (constante_aproximacao <= 29243))-- 6 d ida
or ((constante_aproximacao >= 44512) and (constante_aproximacao <= 44566))--  7 d ida
or ((constante_aproximacao >= 45117) and (constante_aproximacao <= 45171))--  7 d volta
  

then
e = true
d = false
frame_r = 0
frame_cd = 8
frame_s = 0
indice_curva =  3.04

end


if ((constante_aproximacao >= 1172) and (constante_aproximacao <= 1226.5))-- ida direita
or ((constante_aproximacao >= 1671.5) and (constante_aproximacao <= 1726))--volta direita
or ((constante_aproximacao >= 7489) and (constante_aproximacao <=7516))-- 2 curva direita ida
or ((constante_aproximacao >= 7741) and (constante_aproximacao <=7768))-- 2 curva direita ida
or ((constante_aproximacao >= 16381) and (constante_aproximacao <= 16430))-- 5 º curva direita ida
or ((constante_aproximacao >= 16831 ) and (constante_aproximacao <= 16880))-- 5 º curva direita volta
or ((constante_aproximacao >= 28639) and (constante_aproximacao <= 28693))-- 6 d ida
or ((constante_aproximacao >= 29134) and (constante_aproximacao <= 29188))-- 6 d ida
or ((constante_aproximacao >= 44567) and (constante_aproximacao <= 44621))--  7 d ida
or ((constante_aproximacao >= 45062) and (constante_aproximacao <= 45116 ))--  7 d volta
 


then
e = true
d = false
frame_r = 0
frame_cd = 9
frame_s = 0
indice_curva = 3.42

end

if ((constante_aproximacao >= 1227.5) and (constante_aproximacao <= 1282))-- ida direita
or ((constante_aproximacao >= 1616) and (constante_aproximacao <= 1670.5))--volta direita
or ((constante_aproximacao >= 7517) and (constante_aproximacao <=7544))-- 2 curva direita ida
or ((constante_aproximacao >= 7713) and (constante_aproximacao <=7740))-- 2 curva direita ida
or ((constante_aproximacao >= 16431) and (constante_aproximacao <= 16480))-- 5 º curva direita ida
or ((constante_aproximacao >= 16781) and (constante_aproximacao <= 16830 ))-- 5 º curva direita volta
or ((constante_aproximacao >= 28694) and (constante_aproximacao <= 28748))-- 6 d ida
or ((constante_aproximacao >= 29079) and (constante_aproximacao <= 29133))-- 6 d ida
or ((constante_aproximacao >= 44622) and (constante_aproximacao <= 44676))--  7 d ida
or ((constante_aproximacao >= 45007) and (constante_aproximacao <= 45061))--  7 d volta
  

then
e = true
d = false
frame_r = 0
frame_cd = 10
frame_s = 0
indice_curva =  3.8

end

if ((constante_aproximacao >= 1283) and (constante_aproximacao <= 1337.5))-- ida direita
or ((constante_aproximacao >= 1560.5) and (constante_aproximacao <= 1615))--volta direita
or ((constante_aproximacao >=7545) and (constante_aproximacao <= 7572))-- 2 curva direita ida
or ((constante_aproximacao >= 7685) and (constante_aproximacao <=7712))-- 2 curva direita ida
or ((constante_aproximacao >= 16481) and (constante_aproximacao <= 16530))-- 5 º curva direita ida
or ((constante_aproximacao >= 16731) and (constante_aproximacao <= 16780))-- 5 º curva direita volta
or ((constante_aproximacao >= 28749) and (constante_aproximacao <= 28803))-- 6 d ida
or ((constante_aproximacao >= 29024) and (constante_aproximacao <= 29078))-- 6 d ida
or ((constante_aproximacao >= 44677) and (constante_aproximacao <= 44731))--  7 d ida
or ((constante_aproximacao >= 44952) and (constante_aproximacao <= 45006))--  7 d volta
   
then
e = true
d = false
frame_r = 0
frame_cd = 11
frame_s = 0
indice_curva =  4.18

end

 if ((constante_aproximacao >= 1338.5)) and (constante_aproximacao <= 1393)-- ida direita
or ((constante_aproximacao >= 1505)) and (constante_aproximacao <= 1559.5)--volta direita
or ((constante_aproximacao >= 7573)) and (constante_aproximacao <= 7600)-- 2 curva direita ida
or ((constante_aproximacao >= 7657)) and (constante_aproximacao <= 7684)-- 2 curva direita ida
or ((constante_aproximacao >= 16531) and (constante_aproximacao <= 16580))-- 5 º curva direita ida
or ((constante_aproximacao >= 16681) and (constante_aproximacao <= 16730))-- 5 º curva direita volta
or ((constante_aproximacao >= 28804) and (constante_aproximacao <= 28858))-- 6 d ida
or ((constante_aproximacao >= 28969) and (constante_aproximacao <= 29023))-- 6 d ida
or ((constante_aproximacao >= 44732) and (constante_aproximacao <= 44786))--  7 d ida
or ((constante_aproximacao >= 44897) and (constante_aproximacao <= 44951))--  7 d volta
  

then
e = true
d = false
frame_r = 0
frame_cd = 12
frame_s = 0
indice_curva =  4.56

end

 if ((constante_aproximacao >= 1394)) and (constante_aproximacao <= 1504)-- ida direita
or ((constante_aproximacao >= 7601)) and (constante_aproximacao <= 7656 )-- 2 curva direita ida
or ((constante_aproximacao >= 16581) and (constante_aproximacao <= 16680 ))-- 5 º curva direita ida
or ((constante_aproximacao >= 28859) and (constante_aproximacao <= 28968))-- 6 d ida
or ((constante_aproximacao >= 44787) and (constante_aproximacao <= 44896))--  7 d ida
 


then
e = true
d = false
frame_r = 0
frame_cd = 13
frame_s = 0
indice_curva =  4.94

end

 --curva para direita
  if ((constante_aproximacao >= 2901) and (constante_aproximacao <= 2928))-- ida 
or ((constante_aproximacao >= 3602) and (constante_aproximacao <= 3629))--volta esq
or ((constante_aproximacao >= 11623) and (constante_aproximacao <= 11651))--2 cuv eq ida 
or ((constante_aproximacao >= 12325) and (constante_aproximacao <= 12352))--2 cuv eq volta 
or ((constante_aproximacao >= 23811) and (constante_aproximacao <= 23895))-- 3 ida eq
or ((constante_aproximacao >= 25936) and (constante_aproximacao <= 26020))-- 3 volta eq
or ((constante_aproximacao >= 31807) and (constante_aproximacao <= 31861))-- 4 eq ida 
or ((constante_aproximacao >= 33182) and (constante_aproximacao <= 33236))-- 4 eq volta 

then
e = false
d = true
frame_r = 0
frame_cd = 1
frame_s = 0
indice_curva = - 0.38

end
 
 if ((constante_aproximacao >= 2929) and (constante_aproximacao <=  2956 ))-- ida direita
or ((constante_aproximacao >= 3574) and (constante_aproximacao <= 3601))--volta esq
or ((constante_aproximacao >= 11652) and (constante_aproximacao <= 11679 ))--2 cuv eq ida 
or ((constante_aproximacao >= 12297) and (constante_aproximacao <= 12324))--2 cuv eq volta 
or ((constante_aproximacao >= 23896) and (constante_aproximacao <= 23980))-- 3 ida eq
or ((constante_aproximacao >= 25851) and (constante_aproximacao <= 25935))-- 3 volta eq
or ((constante_aproximacao >= 31862) and (constante_aproximacao <= 31916))-- 4 eq ida 
or ((constante_aproximacao >= 33127) and (constante_aproximacao <= 33181))-- 4 eq volta 

then
e = false
d = true
frame_r = 0
frame_cd = 2
frame_s = 0
indice_curva = - 0.76

end
 
 
if ((constante_aproximacao >= 2957) and (constante_aproximacao <= 2984 ))-- ida direita
or ((constante_aproximacao >= 3546) and (constante_aproximacao <= 3573))--volta esq
or ((constante_aproximacao >= 11680) and (constante_aproximacao <= 11707))--2 cuv eq ida 
or ((constante_aproximacao >= 12269) and (constante_aproximacao <= 12296))--2 cuv eq volta 
or ((constante_aproximacao >= 23981) and (constante_aproximacao <= 24065))-- 3 ida eq
or ((constante_aproximacao >= 25766) and (constante_aproximacao <= 25850))-- 3 volta eq
or ((constante_aproximacao >= 31917) and (constante_aproximacao <= 31971))-- 4 eq ida 
or ((constante_aproximacao >= 33072) and (constante_aproximacao <= 33126))-- 4 eq volta 

then
e = false
d = true
frame_r = 0
frame_cd = 3
frame_s = 0
indice_curva = - 1.14

end

    if ((constante_aproximacao >= 2985) and (constante_aproximacao <= 3012))-- ida direita
or ((constante_aproximacao >= 3518) and (constante_aproximacao <= 3545))--volta esq(verificar)
or ((constante_aproximacao >= 11708) and (constante_aproximacao <= 11735))--2 cuv eq ida 
or ((constante_aproximacao >= 12241) and (constante_aproximacao <= 12268))--2 cuv eq volta 
or ((constante_aproximacao >= 24066) and (constante_aproximacao <= 24150))-- 3 ida eq
or ((constante_aproximacao >= 25681) and (constante_aproximacao <= 25765))-- 3 volta eq
or ((constante_aproximacao >= 31972) and (constante_aproximacao <= 32026))-- 4 eq ida 
or ((constante_aproximacao >= 33017) and (constante_aproximacao <= 33071))-- 4 eq volta 


then
e = false
d = true
frame_r = 0
frame_cd = 4
frame_s = 0
indice_curva = - 1.52

end

    if ((constante_aproximacao >= 3013) and (constante_aproximacao <=  3040))-- ida direita
or ((constante_aproximacao >= 3490) and (constante_aproximacao <= 3517))--volta esq
or ((constante_aproximacao >= 11736) and (constante_aproximacao <= 11763))--2 cuv eq ida 
or ((constante_aproximacao >= 12213) and (constante_aproximacao <=12240 ))--2 cuv eq volta 
or ((constante_aproximacao >= 24151) and (constante_aproximacao <= 24235))-- 3 ida eq
or ((constante_aproximacao >= 25596) and (constante_aproximacao <= 25680))-- 3 volta eq
or ((constante_aproximacao >= 32027) and (constante_aproximacao <= 32081))-- 4 eq ida 
or ((constante_aproximacao >= 32962) and (constante_aproximacao <= 33016))-- 4 eq volta 



then
e = false
d = true
frame_r = 0
frame_cd = 5
frame_s = 0
indice_curva = - 1.9

end


if ((constante_aproximacao >= 3041) and (constante_aproximacao <= 3068))-- ida direita
or ((constante_aproximacao >= 3462) and (constante_aproximacao <= 3489))--volta esq
or ((constante_aproximacao >= 11764) and (constante_aproximacao <= 11791))--2 cuv eq ida 
or ((constante_aproximacao >= 12185) and (constante_aproximacao <= 12212))--2 cuv eq volta 
or ((constante_aproximacao >= 24236) and (constante_aproximacao <= 24320))-- 3 ida eq
or ((constante_aproximacao >= 25511) and (constante_aproximacao <= 25595))-- 3 volta eq
or ((constante_aproximacao >= 32082) and (constante_aproximacao <= 32136))-- 4 eq ida 
or ((constante_aproximacao >= 32907) and (constante_aproximacao <= 32961))-- 4 eq volta 




then
e = false
d = true
frame_r = 0
frame_cd = 6
frame_s = 0
indice_curva = - 2.28

end


if ((constante_aproximacao >= 3069) and (constante_aproximacao <= 3096))-- ida direita
or ((constante_aproximacao >= 3434) and (constante_aproximacao <= 3461))--volta esq
or ((constante_aproximacao >= 11792) and (constante_aproximacao <= 11820))--2 cuv eq ida 
or ((constante_aproximacao >= 12157) and (constante_aproximacao <= 12184))--2 cuv eq volta 
or ((constante_aproximacao >= 24321) and (constante_aproximacao <= 24405))-- 3 ida eq
or ((constante_aproximacao >= 25426) and (constante_aproximacao <= 25510))-- 3 volta eq
or ((constante_aproximacao >= 32137) and (constante_aproximacao <= 32191))-- 4 eq ida 
or ((constante_aproximacao >= 32852) and (constante_aproximacao <= 32906))-- 4 eq volta 




then
e = false
d = true
frame_r = 0
frame_cd = 7
frame_s = 0
indice_curva = - 2.66

end

if ((constante_aproximacao >= 3097) and (constante_aproximacao <= 3124))-- ida esquerda
or ((constante_aproximacao >= 3406) and (constante_aproximacao <= 3433))--volta esq
or ((constante_aproximacao >= 11821) and (constante_aproximacao <= 11848))--2 cuv eq ida 
or ((constante_aproximacao >= 12129) and (constante_aproximacao <= 12156))--2 cuv eq volta 
or ((constante_aproximacao >= 24406) and (constante_aproximacao <= 24490))-- 3 ida eq
or ((constante_aproximacao >= 25341) and (constante_aproximacao <= 25425))-- 3 volta eq
or ((constante_aproximacao >= 32192) and (constante_aproximacao <= 32246))-- 4 eq ida 
or ((constante_aproximacao >= 32797) and (constante_aproximacao <= 32851))-- 4 eq volta 



then
e = false
d = true
frame_r = 0
frame_cd = 8
frame_s = 0
indice_curva = - 3.04

end

if ((constante_aproximacao >= 3125) and (constante_aproximacao <= 3152))-- ida esquerda
or ((constante_aproximacao >= 3378) and (constante_aproximacao <= 3405))--volta esq
or ((constante_aproximacao >= 11849) and (constante_aproximacao <= 11876))--2 cuv eq ida 
or ((constante_aproximacao >= 12101) and (constante_aproximacao <= 12128))--2 cuv eq volta 
or ((constante_aproximacao >= 24491) and (constante_aproximacao <= 24575))-- 3 ida eq
or ((constante_aproximacao >= 25256) and (constante_aproximacao <= 25340))-- 3 volta eq
or ((constante_aproximacao >= 32247) and (constante_aproximacao <= 32301))-- 4 eq ida 
or ((constante_aproximacao >= 32742) and (constante_aproximacao <= 32796))-- 4 eq volta 




then
e = false
d = true
frame_r = 0
frame_cd = 9
frame_s = 0
indice_curva = - 3.42

end

if ((constante_aproximacao >= 3153) and (constante_aproximacao <= 3180))-- ida esquerda
or ((constante_aproximacao >= 3350) and (constante_aproximacao <= 3377))--volta esq
or ((constante_aproximacao >= 11877) and (constante_aproximacao <= 11904))--2 cuv eq ida 
or ((constante_aproximacao >= 12073) and (constante_aproximacao <=12100 ))--2 cuv eq volta 
or ((constante_aproximacao >= 24576) and (constante_aproximacao <= 24660))-- 3 ida eq
or ((constante_aproximacao >= 25171) and (constante_aproximacao <= 25255))-- 3 volta eq
or ((constante_aproximacao >= 32302) and (constante_aproximacao <= 32356))-- 4 eq ida 
or ((constante_aproximacao >= 32687) and (constante_aproximacao <= 32741))-- 4 eq volta




then
e = false
d = true
frame_r = 0
frame_cd = 10
frame_s = 0
indice_curva = - 3.8

end
if ((constante_aproximacao >= 3181) and (constante_aproximacao <= 3208))-- ida esquerda
or ((constante_aproximacao >= 3322) and (constante_aproximacao <= 3349))--volta esq
or ((constante_aproximacao >= 11905) and (constante_aproximacao <= 11932))--2 cuv eq ida 
or ((constante_aproximacao >= 12045) and (constante_aproximacao <= 12072))--2 cuv eq volta 
or ((constante_aproximacao >= 24661) and (constante_aproximacao <= 24745))-- 3 ida eq
or ((constante_aproximacao >= 25086) and (constante_aproximacao <= 25170))-- 3 volta eq
or ((constante_aproximacao >= 32357) and (constante_aproximacao <= 32411))-- 4 eq ida 
or ((constante_aproximacao >= 32632) and (constante_aproximacao <= 32686))-- 4 eq volta


then
e = false
d = true
frame_r = 0
frame_cd = 11
frame_s = 0
indice_curva = - 4.18

end

if ((constante_aproximacao >= 3209) and (constante_aproximacao <= 3236))-- ida esquerda
or ((constante_aproximacao >= 3294) and (constante_aproximacao <= 3321))--volta esq
or ((constante_aproximacao >= 11933) and (constante_aproximacao <= 11960))--2 cuv eq ida 
or ((constante_aproximacao >= 12017) and (constante_aproximacao <=12044 ))--2 cuv eq ida 
or ((constante_aproximacao >= 24746) and (constante_aproximacao <= 24830))-- 3 ida eq
or ((constante_aproximacao >= 25001) and (constante_aproximacao <= 25085 ))-- 3 volta eq
or ((constante_aproximacao >= 32412) and (constante_aproximacao <= 32466))-- 4 eq ida 
or ((constante_aproximacao >= 32577) and (constante_aproximacao <= 32631 ))-- 4 eq volta

then
e = false
d = true
frame_r = 0
frame_cd = 12
frame_s = 0
indice_curva = - 4.56


end

if ((constante_aproximacao >= 3237) and (constante_aproximacao <= 3293))-- ida esquerda
or ((constante_aproximacao >= 11961) and (constante_aproximacao <= 12016))--2 cuv eq ida 
or ((constante_aproximacao >= 24831) and (constante_aproximacao <= 25000))-- 3 ida eq
or ((constante_aproximacao >= 32467) and (constante_aproximacao <= 32576))-- 4 eq ida 



then

e = false
d = true
frame_r = 0
frame_cd = 13
frame_s = 0
indice_curva = - 4.94

end











 
 
 
 end
 


end--fim da função