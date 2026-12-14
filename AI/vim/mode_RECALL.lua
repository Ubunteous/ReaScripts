local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  ["Ctrl A"] = {
		 action = "_SWS_RESTOREVIEW",
		 name = "SWS: Restore arrange view, slot 1",
	  },
	  a = {
		 action = "_SWS_SAVEVIEW",
		 name = "SWS: Save current arrange view, slot 1",
	  },
	  ["Ctrl C"] = {
		 action = "_BR_RESTORE_CURSOR_POS_SLOT_1",
		 name = "SWS/BR: Restore edit cursor position, slot 01",
	  },
	  c = {
		 action = "_BR_SAVE_CURSOR_POS_SLOT_1",
		 name = "SWS/BR: Save edit cursor position, slot 01",
	  },
	  ["Ctrl F"] = {
		 action = "_S&M_SMART_PST_FXCHAIN",
		 name = "SWS/S&M: Paste FX chain (depending on focus)",
	  },
	  f = {
		 action = "_S&M_SMART_CPY_FXCHAIN",
		 name = "SWS/S&M: Copy FX chain (depending on focus)",
	  },
	  i = {
		 action = "_SWS_RESTLASTSEL",
		 name = "SWS: Restore last item selection on selected track(s)",
	  },
	  ["Ctrl N"] = {
		 action = "_SWSSNAPSHOT_GET1",
		 name = "SWS: Recall snapshot 1",
	  },
	  n = {
		 action = "_SWSSNAPSHOT_SAVE1",
		 name = "SWS: Save as snapshot 1",
	  },
	  ["Ctrl S"] = {
		 action = 41239,
		 name = "Selection set: Load set #01",
	  },
	  s = {
		 action = 41229,
		 name = "Selection set: Save set #01",
	  },
	  ["Ctrl R"] = {
		 action = "_SWS_RESTORESEL",
		 name = "SWS: Restore saved track selection",
	  },
	  r = {
		 action = "_SWS_SAVESEL",
		 name = "SWS: Save current track selection",
	  },
	  ["Ctrl T"] = {
		 action = 40444,
		 name = "Screenset: Load track view #01",
	  },
	  t = {
		 action = 40464,
		 name = "Screenset: Save track view #01",
	  },
	  ["Ctrl W"] = {
		 action = 40454,
		 name = "Screenset: Load window set #01",
	  },
	  w = {
		 action = 40474,
		 name = "Screenset: Save window set #01",
	  },
	  -- "ADD CTRL TO RESTORE",
})
