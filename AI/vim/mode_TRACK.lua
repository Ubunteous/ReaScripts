local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "SELECT",
	  ["Shift 1"] = {
		 action = 40939,
		 name = "Track: Select track 01",
	  },
	  ["&"] = {
		 action = 40939,
		 name = "Track: Select track 01",
	  },
	  ["Ctrl A"] = {
		 action = 40297,
		 name = "Track: Unselect (clear selection of) all tracks",
	  },
	  a = {
		 action = 41803,
		 name = "Track: Select all top level tracks",
	  },
	  -- "",
	  -- "MANAGE",
	  r = {
		 action = 40696,
		 name = "Track: Rename last touched track",
	  },
	  s = {
		 action = 7,
		 name = "Track: Toggle solo for selected tracks",
	  },
	  m = {
		 action = 6,
		 name = "Track: Toggle mute for selected tracks",
	  },
	  b = {
		 action = 8,
		 name = "Track: Toggle FX bypass for selected tracks",
	  },
	  i = {
		 action = "_RS8233689e7c9c164d7af4508fea7c30be06465105",
		 name = "Script: Insert Track.lua",
	  },
	  t = {
		 action = 46000,
		 name = "Track: Insert track from template...",
	  },
	  -- "",
	  -- "FOLDER",
	  Tab = {
		 action = 1042,
		 name = "Track: Cycle folder collapsed state",
	  },
	  ["Shift Tab"] = {
		 action = 1042,
		 name = "Track: Cycle folder collapsed state",
	  },
	  c = {
		 action = "_SWS_SELCHILDREN2",
		 name = "SWS: Select children of selected folder track(s)",
	  },
	  d = {
		 action = "_XENAKIOS_SELTRACKTONOTFOLDER",
		 name = "Xenakios/SWS: Dismantle selected folder",
	  },
	  f = {
		 action = "_XENAKIOS_SELTRACKSASFOLDER",
		 name = "Xenakios/SWS: Set selected tracks as folder",
	  },
	  g = {
		 action = 42786,
		 name = "Track: Move tracks to folder...",
	  },
	  h = {
		 action = "_SWS_UNCOLLAPSE",
		 name = "SWS: Set selected folder(s) uncollapsed",
	  },
	  n = {
		 action = "_SWS_SELALLPARENTS",
		 name = "SWS: Select all folders (parents only)",
	  },
	  o = {
		 action = "_SWS_SELPARENTS",
		 name = "SWS: Select only parent(s) of selected folder track(s)",
	  },
	  p = {
		 action = "_SWS_SELPARENTS2",
		 name = "SWS: Select parent(s) of selected folder track(s)",
	  },
	  u = {
		 action = "_SWS_FOLDERPREV",
		 name = "SWS: Set selected track(s) to same folder as previous track",
	  },
	  v = {
		 action = "_RS1256477e4721a6f60170bf0d0de35a1b74b1223e",
		 name = "Script: Cycle unselected folders visibility.lua",
	  },
	  w = {
		 action = "_S&M_FOLDEROFF",
		 name = "SWS/S&M: Set selected tracks folder states to normal",
	  },
	  y = {
		 action = 1041,
		 name = "Track: Cycle track folder state",
	  },
})
