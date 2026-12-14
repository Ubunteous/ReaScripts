local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  a = {
		 name = "Xenakios/SWS: Select items to start of track",
		 action = "_XENAKIOS_SELITEMSTOSTARTOFTRACK",
	  },
	e = {
	   name = "Xenakios/SWS: Select items to end of track",
		 action = "_XENAKIOS_SELITEMSTOENDOFTRACK",
	  },
	g = {
	   name = "Item grouping: Select all items in groups",
		 action = 40034,
	  },
	s = {
	   name = "Item: Select all items in current time selection",
		 action = 40717,
	  },
	t = {
	   name = "Item: Select all items on selected tracks in current time selection",
		 action = 40718,
	  },
	i = {
	   name = "Script: Select all items on track.lua",
		 action = "_RS31d03918596ed7c7c9e90a2f8e2695cb4c2c81be",
	  },
})
