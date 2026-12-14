local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  f = {
		 action = "_RS105bf29fedad5d0085def45e57461ca66b84b14d",
		 name = "Script: Instantiate Generator or FX DWIM.lua",
	  },
	i = {
	   action = 40142,
		 name = "Insert empty item",
	  },
	l = {
	   action = 42500,
		 name = "Track lanes: Insert empty lane at top of track",
	  },
	m = {
	   action = 40018,
		 name = "Insert media files...",
	  },
	s = {
	   action = 40200,
		 name = "Time selection: Insert empty space at time selection (moving later items)",
	  },
	t = {
	   action = 41352,
	   name = "Item: Add an empty take after the active take",
	  },
	v = {
	   action = 42666,
	   name = "Track: Insert visual spacer after tracks",
	  },
})
