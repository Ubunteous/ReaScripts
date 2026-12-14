local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  d = {
		 name = "Markers: Delete marker near cursor",
		 action = 40613,
	  },
	  i = {
		 name = "SWS/S&M: Insert marker at edit cursor",
		 action = "_S&M_INS_MARKER_EDIT",
	  },
	  n = {
		 name = "Markers: Go to next marker/project end",
		 action = 40173,
	  },
	p = {
	   name = "Markers: Go to previous marker/project start",
		 action = 40172,
	  },
})
