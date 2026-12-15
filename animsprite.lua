	animsprite = {}
	animsprite.__index = animsprite
	
	function animsprite.new(img, qfv, qfh, qfr, tmlim, loop)
		local self = setmetatable({}, animsprite)

		self.img = gr.newImage(img)

		local thimg = self.img:getWidth()  -- tamanho horizontal (em pixels) da imagem
		local tvimg = self.img:getHeight()  -- tamanho vertical (em pixels) da imagem
		local thfra = thimg / qfh  -- tamanho horizontal (em pixels) do frame
		local tvfra = tvimg / qfv  -- tamanho vertical (em pixels) do frame

		self.frat = 1 -- frame atual da animação
		self.tmp = 0  -- contador que controla o tmp entre dois frames
		self.tmlim = tmlim  -- tmp limite (maior: mais lento ; menor: mais rápido)
		self.qtfr = qfr -- qtde de frames
		self.x, self.y = 0, 0 -- posição inicial do sprite
		self.frame = {} -- armazena as coordenadas do sprite para cada frame da animação
		self.loop = loop -- define se a animação será repetida infinitamente
		self.ativo = false
		k = 1
		for i = 0, qfv - 1 do
			for j = 0, qfh - 1 do
				self.frame[k] = gr.newQuad(j * thfra, i * tvfra, thfra, tvfra, thimg, tvimg)
				k = k + 1
			end
		end
		return self
	end
	
	function animsprite.atualizar(self, dt)
		
			self.tmp = self.tmp + dt
			if self.tmp >= self.tmlim then
				self.tmp = 0
				self.frat = self.frat + 1 -- avança ao próximo frame
				if self.frat > self.qtfr then
					self.frat = 1
					
				end
			end
		
	end
	
	function animsprite.desenhar(self, fr)
	
			gr.draw(self.img, self.frame[fr], math.floor(self.x), math.floor(self.y))
		
	end