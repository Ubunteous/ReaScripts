local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "FX",
	a = {
		 action = "_RS76c562757dab24e8ce1c75d8dccde3625b9e1e1e",
		 name = "Analog Synth",
	  },
	c = {
		 action = 40016,
		 name = "Placeholder: Compressors/Dynamics",
	  },
	d = {
		 action = 40016,
		 name = "Placeholder: Distortion",
	  },
	e = {
		 action = 40016,
		 name = "Placeholder EQ",
	  },
	h = {
	   action = "_RS71c587bf4fd6e958ed90cdcbb85fa0a7a8b0ff35",
		 name = "Core Plugins",
	  },
	i = {
	   action = 40701,
		 name = "Insert virtual instrument on new track...",
	  },
	m = {
	   action = 40016,
		 name = "Placeholder: Modular",
	  },
	r = {
	   action = "_RS97535cd5e69ff424e8899a5943afd6819521d7b1",
		 name = "Time FX",
	  },
	s = {
	   action = 40016,
		 name = "Placeholder: Samples",
	  },
	w = {
	   action = "_RS069f610a61500c73b55c4dfda9bcc995401f2c46",
		 name = "Wavetable",
	  },
	  -- "",
	  -- "ITEMS AND TEMPLATES",
	f = {
	   action = 40018,
		 name = "Insert media files...",
	  },
	k = {
	   action = "_RS67e2db3308297af1a49a5b578af55eb2983c0e8d",
		 name = "Marker",
	  },
	p = {
	   action = 40214,
		 name = "Insert new MIDI item...",
	  },
	t = {
	   action = "_RS9940c6a142c00b49d48d104475583de39c2d4251",
		 name = "Placeholder: Insert track from template",
	  },
	x = {
	   action = 40271,
		 name = "View: Show FX browser window",
	  },
})
