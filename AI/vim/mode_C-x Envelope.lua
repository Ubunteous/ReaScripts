local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  a = {
		 name = "SWS/S&M: Toggle arming of all active envelopes for selected tracks",
		 action = "_S&M_TGLARMALLENVS",
	  },
	  b = {
		 name = "Envelope: Toggle bypass for selected envelope",
		 action = 40883,
	  },
	  f = {
		 name = "FX: Show/hide track/take envelope for last touched FX parameter",
		 action = 41142,
	  },
	  h = {
		 name = "Envelope: Hide all envelopes for tracks",
		 action = 40889,
	  },
	  l = {
	   name = "Envelopes: View envelopes for last touched track/item",
	   action = 40019,
	},
	s = {
	   name = "Envelope: Toggle display all visible envelopes in lanes for tracks",
	   action = 40891,
	},
	t = {
	   name = "Envelope: Toggle show all active envelopes for tracks",
	   action = 40890,
	},
	u = {
	   name = "Automation: Unarm all envelopes",
	   action = 41163,
	},
})
