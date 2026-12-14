local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  a = {
		 name = "Script: Instantiate Synth Additive DWIM.lua",
		 action = "_RS57dfdb6c2e1c9ff2ca2088c8d9309d6d18884392",
	  },
	b = {
	   name = "Script: Instantiate Synth Bass DWIM.lua",
		 action = "_RSb552394666e4baec5986da6843420e1a53adb1ce",
	  },
	f = {
	   name = "Script: Instantiate Synth FM DWIM.lua",
		 action = "_RS75c0d0c81bbac4357d6a58684a69038328add405",
	  },
	l = {
	   name = "Script: Instantiate Synth Lead DWIM.lua",
		 action = "_RSc9d0e334547a380d9541f54555fc50f706fd1b00",
	  },
	p = {
	   name = "Script: Instantiate Synth Pad DWIM.lua",
		 action = "_RS92cc5ea7a30e638d37d1ea6cf3670f03908d42a1",
	  },
	w = {
	   name = "Script: Instantiate Synth Wavetable DWIM.lua",
		 action = "_RS5c13296c88bee392d8648219759651b357fa3fb0",
	  },
})
