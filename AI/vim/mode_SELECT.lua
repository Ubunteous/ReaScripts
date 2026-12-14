local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "SEARCH",
	  f = {
		 name = "Search track (mpl)",
		 action = "_RSc10597a6100715d118f922a525999ba3d07426a0",
	  },
	  ["Ctrl F"] = {
		 name = "Search Track (smandrap)",
		 action = "_RS1f8af54498e9ba92eb8b1daa71afc6f2c3764579",
	  },
	  -- "",
	  -- "FOCUS",
	  a = {
		 name = "SWS/BR: Focus arrange",
		 action = "_BR_FOCUS_ARRANGE_WND",
	  },
	  m = {
		 name = "SWS/SN: Focus MIDI editor",
		 action = "_SN_FOCUS_MIDI_EDITOR",
	  },
	  t = {
		 name = "SWS/BR: Focus tracks",
		 action = "_BR_FOCUS_TRACKS",
	  },
	  y = {
		 name = "SWS/S&M: Focus main window (only valid within custom actions)",
		 action = "_S&M_WNMAIN",
	  },
	  -- "",
	  -- "ITEMS",
	  -- "C-B PLACEHOLDER ITEMS TO BEGINING",
	  -- "C-E PLACEHOLDER ITEMS TO END",
	  b = {
		 name = "Item navigation: Select and move to item in previous track",
		 action = 40418,
	  },
	  g = {
		 name = "Item grouping: Select all items in groups",
		 action = 40034,
	  },
	  h = {
		 name = "SWS: Select children of selected folder track(s)",
		 action = "_SWS_SELCHILDREN2",
	  },
	  i = {
		 name = "Item: Select all items in track",
		 action = 40421,
	  },
	  p = {
		 name = "SWS: Add item(s) to right of selected item(s) to selection",
		 action = "_SWS_ADDRIGHTITEM",
	  },
	  u = {
		 name = "Xenakios/SWS: Select items under edit cursor on selected tracks",
		 action = "_XENAKIOS_SELITEMSUNDEDCURSELTX",
	  },
	  w = {
		 name = "Item navigation: Select and move to item in next track",
		 action = 40419,
	  },
	  -- "",
	  -- "TIME SELECTION",
	  c = {
		 name = "Time selection: Set start point",
		 action = 40625,
	  },
	  d = {
		 name = "Time selection: Set end point",
		 action = 40626,
	  },
	  s = {
		 name = "SWS: Set time selection to selected items (skip if time selection exists)",
		 action = "_SWS_SAFETIMESEL",
	  },
	  ["Ctrl X"] = {
		 name = "Go to start of time selection",
		 action = 40630,
	  },
	  x = {
		 name = "Go to end of time selection",
		 action = 40631,
	  },
})
