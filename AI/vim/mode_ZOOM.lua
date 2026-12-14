local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "ZOOM",
	  ["Ctrl H"] = {
		 name = "View: Zoom out horizontal",
		 action = 1011,
	  },
	  h = {
		 name = "View: Zoom in horizontal",
		 action = 1012,
	  },
	  i = {
		 name = "SWS: Toggle zoom to selected items or time selection",
		 action = "_SWS_TOGZOOMI",
	  },
	  o = {
		 name = "Script: amagalma_Smart contextual zoom.lua",
		 action = "_RS7874bd606e8aa12d2de9547f9b4b41808edfd5b8",
	  },
	  p = {
		 name = "Script: zoom to selection or full project.lua",
		 action = "_RS484ad10e554183976c2eb404e5dfba95f06a64be",
	  },
	  r = {
		 name = "View: Restore previous zoom level",
		 action = 40869,
	  },
	  ["Ctrl R"] = {
		 name = "View: Restore next zoom level",
		 action = 40875,
	  },
	  v = {
		 name = "View: Zoom in vertical",
		 action = 40111,
	  },
	  ["Ctrl V"] = {
		 name = "View: Zoom out vertical",
		 action = 40112,
	  },
	  -- "TRACK",
	  -- "",
	  ["Ctrl A"] = {
		 name = "Xenakios/SWS: Scroll track view to home",
		 action = "_XENAKIOS_TVPAGEHOME",
	  },
	  a = {
		 name = "Xenakios/SWS: Set selected tracks heights to A",
		 action = "_XENAKIOS_SELTRAXHEIGHTA",
	  },
	  c = {
		 name = "View: Cycle track zoom between minimum, default, and maximum height (limit to 100% of arrange view)",
		 action = 42698,
	  },
	  b = {
		 name = "Xenakios/SWS: Set selected tracks heights to B",
		 action = "_XENAKIOS_SELTRAXHEIGHTB",
	  },
	  d = {
		 name = "View: Toggle track zoom to minimum height",
		 action = 40110,
	  },
	  ["Ctrl E"] = {
		 name = "Xenakios/SWS: Scroll track view to end",
		 action = "_XENAKIOS_TVPAGEEND",
	  },
	  e = {
		 name = "View: Expand selected track height, minimize others",
		 action = 40723,
	  },
	  ["Ctrl M"] = {
		 name = "View: Toggle track zoom to maximum height (limit to 100% of arrange view)",
		 action = 40113,
	  },
	  m = {
		 name = "View: Minimize all tracks",
		 action = 40727,
	  },
	  n = {
		 name = "View: Toggle track zoom to default height",
		 action = 42697,
	  },
	  t = {
		 name = "SWS: Toggle zoom to selected tracks and time selection",
		 action = "_SWS_TOGZOOMTT",
	  },
	  z = {
		 name = "View: Toggle track zoom to maximum height (limit to 100% of arrange view)",
		 action = 40113,
	  },
})
