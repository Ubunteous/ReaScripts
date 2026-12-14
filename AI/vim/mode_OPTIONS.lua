local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "VISUAL",
	b = {
		 action = 41157,
		 name = "View: Show project bay window",
	  },
	c = {
		 action = 40378,
		 name = "View: Show big clock window",
	  },
	d = {
		 action = 40279,
		 name = "Toggle Hide/Show Docker",
	  },
	g = {
		 action = 40768,
		 name = "View: Show track grouping matrix window",
	  },
	m = {
		 action = 40078,
		 name = "View: Toggle mixer visible",
	  },
	v = {
		 action = 40377,
		 name = "View: Show virtual MIDI keyboard",
	  },
	u = {
		 action = 40313,
		 name = "View: Attach/unattach docker to/from main window",
	  },
	w = {
		 action = 42031,
		 name = "View: Show track wiring diagram",
	  },
	  -- "",
	  -- "MANAGE",
	["-"] = {
	   action = 40327,
		 name = "View: Show track group manager window",
	  },
 ["Shift +"] = {
	action = 40326,
		 name = "View: Show region/marker manager window",
	  },
 ["="] = {
	action = "_SWSSNAPSHOT_OPEN",
		 name = "SWS: Open snapshots window",
	  },
 e = {
	action = 42678,
		 name = "View: Show envelope manager window",
	  },
	n = {
	   action = 40268,
		 name = "View: Show navigator window",
	  },
	o = {
	   action = 41882,
		 name = "View: Show monitoring FX chain",
	  },
	r = {
	   action = 40251,
		 name = "View: Show routing matrix window",
	  },
	t = {
	   action = 40906,
		 name = "View: Show track manager window",
	  },
	z = {
	   action = 41157,
		 name = "View: Show project bay window",
	  },
	  -- "",
	  -- "UTILITIES",
	a = {
	   action = 40605,
		 name = "Show action list",
	  },
	k = {
	   action = "_REAPACK_BROWSE",
		 name = "ReaPack: Browse packages...",
	  },
	p = {
	   action = 40016,
		 name = "Options: Preferences...",
	  },
	s = {
	   action = 40301,
		 name = "View: Scale finder window",
	  },
	x = {
	   action = 50124,
		 name = "Media explorer: Show/hide media explorer",
	  },
})
