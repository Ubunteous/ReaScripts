local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  ["Shift 4"] = {
		 name = "Envelope: Insert 4 envelope points at time selection",
		 action = 40726,
	  },
	  ["'"] = {
		 name = "Envelope: Insert 4 envelope points at time selection",
		 action = 40726,
	  },
	  a = {
		 name = "Envelope: Delete all selected points",
		 action = 40333,
	  },
	  c = {
		 name = "Envelope: Select points in time selection",
		 action = 40330,
	  },
	  d = {
		 name = "Envelope: Delete automation items > Update to sel",
		 action = 42086,
	  },
	  e = {
		 name = "Envelopes: View envelopes for last touched track/item",
		 action = 40019,
	  },
	  f = {
		 name = "SWS/BR: Toggle show all active FX envelopes for selected tracks",
		 action = "_BR_T_SHOW_ACT_FX_ENV_SEL_TRACK",
	  },
	  h = {
		 name = "SWS/BR: Toggle show all FX envelopes for selected tracks",
		 action = "_BR_T_SHOW_FX_ENV_SEL_TRACK",
	  },
	  i = {
		 name = "Envelope: Insert automation item",
		 action = 42082,
	  },
	  l = {
		 name = "FX: Show/hide track/take envelope for last touched FX parameter",
		 action = 41142,
	  },
	  p = {
		 name = "Envelope: Add/edit envelope point value exactly at cursor",
		 action = 40152,
	  },
	  s = {
		 name = "SWS/FNG: Time stretch selected envelope points",
		 action = "_FNG_ENV_TIME_STRETCH",
	  },
	  t = {
		 name = "Time selection: Extend time selection to next transient in items",
		 action = 40802,
	  },
	  v = {
		 name = "FX: Show/hide track/take envelope for last touched FX parameter",
		 action = 41142,
	  },
	  y = {
		 name = "SWS/NF: Cycle through track automation modes",
		 action = "_NF_CYCLE_TRACK_AUTOMATION_MODES",
	  },
	  -- "AUTOMATION MODE (5-0 for Trim/Read - Read - Touch - Write - Latch - Latch Preview)"
	  ["Shift 5"] = {
		 name = "Automation: Set track automation mode to trim/read",
		 action = 40400,
	  },
	  ["("] = {
		 name = "Automation: Set track automation mode to trim/read",
		 action = 40400,
	  },
	  ["Shift 6"] = {
		 name = "Automation: Set track automation mode to read",
		 action = 40401,
	  },
	  ["-"] = {
		 name = "Automation: Set track automation mode to read",
		 action = 40401,
	  },
	  ["Shift 7"] = {
		 name = "Automation: Set track automation mode to touch",
		 action = 40402,
	  },
	  ["è"] = {
		 name = "Automation: Set track automation mode to touch",
		 action = 40402,
	  },
	  ["Shift 8"] = {
		 name = "Automation: Set track automation mode to write",
		 action = 40403,
	  },
	  ["_"] = {
		 name = "Automation: Set track automation mode to write",
		 action = 40403,
	  },
	  ["Shift 9"] = {
		 name = "Automation: Set track automation mode to latch",
		 action = 40404,
	  },
	  ["ç"] = {
		 name = "Automation: Set track automation mode to latch",
		 action = 40404,
	  },
	  ["Shift 0"] = {
		 name = "Automation: Set track automation mode to latch preview",
		 action = 42023,
	  },
	  ["à"] = {
		 name = "Automation: Set track automation mode to latch preview",
		 action = 42023,
	  },
	  g = {
		 name = "Item: Fade items in to cursor",
		 action = 40509,
	  },
	  m = {
		 name = "Item: Fade items out from cursor",
		 action = 40510,
	  },
	  k = {
		 name = "Item: Cycle through fade-in shapes",
		 action = 41520,
	  },
	  u = {
		 name = "Item: Cycle through fade-out shapes",
		 action = 41527,
	  },
	  j = {
		 name = "Item: Cycle through crossfade shapes",
		 action = 41534,
	  },
	  n = {
		 name = "Xenakios/SWS: Nudge item volume up",
		 action = "_XENAKIOS_NUDGEITEMVOLUP",
	  },
	  ["Ctrl N"] = {
		 name = "Xenakios/SWS: Nudge item volume down",
		 action = "_XENAKIOS_NUDGEITEMVOLDOWN",
	  },
	  o = {
		 name = "Item: Crossfade any overlapping items",
		 action = 41059,
	  },
	  r = {
		 name = "Item: Remove fade in",
		 action = 41191,
	  },
	  x = {
		 name = "Item: Crossfade items within time selection",
		 action = 40916,
	  }
})
