	classe = {}
	classe.__index = classe
	
	function classe.new()
		local self = setmetatable({}, classe)

		return self
	end
	
	function classe.metodo(self)
	
	end
	