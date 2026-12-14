local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  g = {
		 name = "Item: Glue items within time selection",
		 action = 42432,
	  },
	h = {
	   name = "Item: Heal splits in items",
		 action = 40548,
	  },
	k = {
	   name = "Locking: Toggle full item locking mode",
		 action = 40576,
	  },
	l = {
	   name = "Xenakios/SWS: Trim/untrim item left edge to edit cursor",
		 action = "_XENAKIOS_TRIM_LEFTEDGETO_EDCURSOR",
	  },
	m = {
	   name = "Item properties: Toggle mute",
		 action = 40175,
	  },
	r = {
	   name = "Xenakios/SWS: Trim/untrim item right edge to edit cursor",
	   action = "_XENAKIOS_TRIM_RIGHTEDGETO_EDCURSOR",
	  },
	u = {
	   name = "Item: Glue items within time selection",
	   action = 42432,
	  },
})
