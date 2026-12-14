local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  c = {
		 action = "_RSe9a81874586ffd39de3090197ac4c21ab93d8be1",
		 name = "ReaComp",
	  },
	b = {
	   action = "_RS098f6c72b6bc5824e5c9e118518632975609407f",
		 name = "TAL BassLine 101",
	  },
	d = {
	   action = "_RS36df6f781e44c82c87263c9dcf4c65745e35efda",
		 name = "TAL-Drum",
	  },
	e = {
	   action = "_RSbd429059a69060037be2a0154c8c6544658be566",
		 name = "ReEQ",
	  },
	g = {
	   action = "_RSb17e350a67b750cb21056a42c13118b7a2712f51",
		 name = "ReSpectrum",
	  },
	h = {
	   action = "_RS6430e2962e6a4810510618683d62b87c5f20740f",
		 name = "Hive",
	  },
	l = {
	   action = "_RSa3aec25f4b21df8d59c84ec5b975e49b88ff7da6",
		 name = "ReaLimit",
	  },
	p = {
	   action = "_RS0a67b7b02d9cb6521a2226556047530b61290d5c",
		 name = "TAL-Pha",
	  },
	r = {
	   action = "_RS4d67730b1b510dca4644b2de0524689e84b05b57",
		 name = "Dragonfly Early Reflections",
	  },
	s = {
	   action = "_RS05924703e61c7599fdb199c43afc9cc5fae3bd0d",
		 name = "TAL Sampler",
	  },
	u = {
	   action = "_RS2391b54d9f2b00340539725ae09b95b0445f8260",
		 name = "TAL U-No-LX-V2",
	  },
})
