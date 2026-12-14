local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "Project",
	  f = {
		 name = "Script: zoom to selection or full project.lua",
		 action = "_RS484ad10e554183976c2eb404e5dfba95f06a64be",
	  },
	o = {
	   name = "View: Zoom out project",
		 action = 40295,
	  },
	  -- "",
	  -- "Item",
	h = {
	   name = "SWS: Toggle horizontal zoom to selected items or time selection",
		 action = "_SWS_TOGZOOMHORIZ",
	  },
	i = {
	   name = "SWS: Toggle zoom to selected items or time selection",
		 action = "_SWS_TOGZOOMI",
	  },
	v = {
	   name = "SWS: Vertical zoom to selected items",
		 action = "_SWS_VZOOMIITEMS",
	  },
	  -- "",
	  -- "Track",
	d = {
	   name = "View: Toggle track zoom to default height",
		 action = 42697,
	  },
	M = {
	   name = "View: Toggle track zoom to maximum height (limit to 100% of arrange view)",
		 action = 40113,
	  },
	m = {
	   name = "View: Toggle track zoom to minimum height",
		 action = 40110,
	  },
	t = {
	   name = "SWS: Toggle zoom to selected tracks and time selection",
		 action = "_SWS_TOGZOOMTT",
	  },
	["Shift !"] = {
	   name = "View: Expand selected track height, minimize others",
		 action = 40723,
	  },
})
