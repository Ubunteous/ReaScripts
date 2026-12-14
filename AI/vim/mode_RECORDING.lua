local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "RECORD",
	  p = {
		 name = "SWS/BR: Toggle preview take under mouse through track (start from mouse position)",
		 action = "_BR_TPREV_TAKE_CURSOR_TRACK_POS",
	  },
	q = {
	   name = "Transport: Stop (DELETE all recorded media)",
		 action = 40668,
	  },
	r = {
	   name = "Track: Toggle record arming for current/last touched track",
		 action = 40294,
	  },
	s = {
	   name = "Move comp area at mouse up, or switch items to previous take",
		 action = 42612,
	  },
	t = {
	   name = "SWS: Transport: Record/stop",
		 action = "_SWS_RECTOGGLE",
	  },
	  -- "",
	  -- "TAKE",
	a = {
	   name = "Take: Activate take under mouse",
		 action = 41342,
	  },
	c = {
	   name = "Take: Crop to active take in items",
		 action = 40131,
	  },
	d = {
	   name = "Take: Delete active take from items",
		 action = 40129,
	  },
	e = {
	   name = "Take: Switch items to previous take",
		 action = 40126,
	  },
	f = {
	   name = "Item: Show FX chain for item take",
		 action = 40638,
	  },
	n = {
	   name = "Take: Switch items to next take",
		 action = 40125,
	  },
	  -- "",
	  -- "UNDO RECORD PLACEHOLDER",
	  -- "MISSING COMP ACTIONS",
})
