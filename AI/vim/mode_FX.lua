local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "SHOW FX",
	  ["Shift 1"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 1",
		 action = "_S&M_SHOWFXCHAIN1",
	  },
	  ["&"] = {
		 name = "Placeholder",
		 action = "_S&M_SHOWFXCHAIN1",
	  },
	  ["Shift 2"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 2",
		 action = "_S&M_SHOWFXCHAIN2",
	  },
	  ["é"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 2",
		 action = "_S&M_SHOWFXCHAIN2",
	  },
	  ["Shift 3"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 3",
		 action = "_S&M_SHOWFXCHAIN3",
	  },
	  ["\\"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 3",
		 action = "_S&M_SHOWFXCHAIN3",
	  },
	  ["Shift 4"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 4",
		 action = "_S&M_SHOWFXCHAIN4",
	  },
	  ["'"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 4",
		 action = "_S&M_SHOWFXCHAIN4",
	  },
	  ["Shift 5"] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 5",
		 action = "_S&M_SHOWFXCHAIN5",
	  },
	  ["("] = {
		 name = "SWS/S&M: Show FX chain for selected tracks, FX 5",
		 action = "_S&M_SHOWFXCHAIN5",
	  },
	  -- "",
	  -- "TOGGLE FX BYPASS",
	  ["Ctrl Shift 1"] = {
		 name = "SWS/S&M: Toggle FX 1 bypass for selected tracks",
		 action = "_S&M_FXBYP1",
	  },
	  ["Ctrl &"] = {
		 name = "SWS/S&M: Toggle FX 1 bypass for selected tracks",
		 action = "_S&M_FXBYP1",
	  },
	  ["Ctrl Shift 2"] = {
		 name = "SWS/S&M: Toggle FX 2 bypass for selected tracks",
		 action = "_S&M_FXBYP2",
	  },
	  ["Ctrl é"] = {
		 name = "SWS/S&M: Toggle FX 2 bypass for selected tracks",
		 action = "_S&M_FXBYP2",
	  },
	  ["Ctrl Shift 3"] = {
		 name = "SWS/S&M: Toggle FX 3 bypass for selected tracks",
		 action = "_S&M_FXBYP3",
	  },
	  ["Ctrl \""] = {
		 name = "SWS/S&M: Toggle FX 3 bypass for selected tracks",
		 action = "_S&M_FXBYP3",
	  },
	  ["Ctrl Shift 4"] = {
		 name = "SWS/S&M: Toggle FX 4 bypass for selected tracks",
		 action = "_S&M_FXBYP4",
	  },
	  ["Ctrl '"] = {
		 name = "SWS/S&M: Toggle FX 4 bypass for selected tracks",
		 action = "_S&M_FXBYP4",
	  },
	  ["Ctrl Shift 5"] = {
		 name = "SWS/S&M: Toggle FX 5 bypass for selected tracks",
		 action = "_S&M_FXBYP5",
	  },
	  ["Ctrl ("] = {
		 name = "SWS/S&M: Toggle FX 5 bypass for selected tracks",
		 action = "_S&M_FXBYP5",
	  },
	  b = {
		 name = "Track: Toggle FX bypass for selected tracks",
		 action = 8,
	  },
	  l = {
		 name = "SWS/S&M: Select last FX for selected tracks",
		 action = "_S&M_SEL_LAST_FX",
	  },
	  -- "",
	  -- "FX",
	  s = {
		 name = "SWS/S&M: Toggle show FX chain windows for selected tracks",
		 action = "_S&M_TOGLFXCHAIN",
	  },
	  v = {
		 name = "Track: View FX chain for current/last touched track",
		 action = 40291,
	  },
	  u = {
		 name = "SWS/S&M: Move selected FX up in chain for selected tracks",
		 action = "_S&M_MOVE_FX_UP",
	  },
	  d = {
		 name = "SWS/S&M: Move selected FX down in chain for selected tracks",
		 action = "_S&M_MOVE_FX_DOWN",
	  },
	  n = {
		 name = "SWS/S&M: Move selected FX down in chain for selected tracks",
		 action = "_S&M_MOVE_FX_DOWN",
	  },
	  e = {
		 name = "SWS/S&M: Move selected FX down in chain for selected tracks",
		 action = "_S&M_MOVE_FX_DOWN",
	  },
	  x = {
		 name = "SWS/S&M: Set all FX (except 1) offline for selected tracks",
		 action = "_S&M_FXOFF_ALL_OFF_EXCPT1",
	  },
	  X = {
		 name = "Track: Set all FX online for selected tracks",
		 action = 40536,
	  },
})
