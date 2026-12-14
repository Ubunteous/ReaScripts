local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "ITEM",
	b = {
		 name = "Item: Duplicate items",
		 action = 41295,
	  },
	c = {
		 name = "Item: Copy selected area of items",
		 action = 40060,
	  },
	g = {
		 name = "Item grouping: Group items",
		 action = 40032,
	  },
	["Ctrl G"] = {
	   name = "Item grouping: Select all items in groups",
	   action = 40034,
	},
	h = {
		 name = "Item: Heal splits in items",
		 action = 40548,
	  },
	m = {
		 name = "Xenakios/SWS: Move selected items to edit cursor",
		 action = "_XENAKIOS_MOVEITEMSTOEDITCURSOR",
	  },
	n = {
		 name = "Item properties: Normalize items (each item separately) to +0dB peak",
		 action = 40108,
	  },
	p = {
		 name = "Xenakios/SWS: Explode selected items to new tracks (keeping positions)",
		 action = "_XENAK_SPRDITOVERNEWTX",
	  },
	q = {
		 name = "Item: Quantize item positions to grid...",
		 action = 40316,
	  },
	r = {
	   name = "Xenakios/SWS: Toggle ripple edit (one track) on/off",
		 action = "_XENAK_TOGGLERIPPLE1TRACK",
	  },
	s = {
	   name = "Item: Split items at edit or play cursor (ignore grouping, select right)",
		 action = 40186,
	  },
	t = {
	   name = "SWS/AW: Trim selected items to selection or cursor (crop)",
		 action = "_SWS_AWTRIMCROP",
	  },
	u = {
	   name = "Item: Glue items within time selection",
		 action = 42432,
	  },
	x = {
	   name = "Item: Cut selected area of items",
		 action = 40307,
	  },
	  -- "",
	  -- "TIME SELECTION",
	a = {
	   name = "Go to start of time selection",
		 action = 40630,
	  },
	d = {
	   name = "Time selection: Remove contents of time selection (moving later items)",
		 action = 40201,
	  },
	e = {
	   name = "Go to end of time selection",
		 action = 40631,
	  },
	Space = {
	   name = "Time selection: Insert empty space at time selection (moving later items)",
	   action = 40200,
	  },
	  -- "",
	  -- "PREVIEW",
	l = {
	   name = "Xenakios/SWS: Preview selected media item (toggle)",
		 action = "_SWS_PREVIEWTOGGLE",
	  },
	["Ctrl L"] = {
	   name = "Xenakios/SWS: Preview selected media item through track (toggle)",
	   action = "_SWS_PREVIEWTRACKTOG",
	},
})
