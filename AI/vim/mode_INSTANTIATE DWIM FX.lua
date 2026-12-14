local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  c = {
		 name = "Script: Instantiate Compressor DWIM.lua",
		 action = "_RS9ac91308559157844d8674d99f7e3820cc81552b",
	  },
	  d = {
		 name = "Script: Instantiate Dynamics DWIM.lua",
		 action = "_RSaad299f88e6d29e742b8bb14252626c1e50d7fa6",
	  },
	  e = {
		 name = "Script: Instantiate EQ DWIM.lua",
		 action = "_RS1619d0609ea63f1f1116f1ba41702b13b15bcea6",
	  },
	  r = {
		 name = "Script: Instantiate Reverb DWIM.lua",
		 action = "_RSbdd1d7d58bc943ff5342bc48e98cc3414b3dbbeb",
	  },
	  s = {
		 name = "Script: Instantiate Distortion DWIM.lua",
		 action = "_RScf90da153832d9775465da42c102bf32dacb634d",
	  },
	  v = {
		 name = "Script: Instantiate Visuals DWIM.lua",
		 action = "_RS8016d2f0fd79ffd6d22e688008723cdf52dab8c9",
	  },
})
