local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "SELECT",
	  ["Shift 1"] = {
		 name = "Track: Select track 01",
		 action = 40939,
	  },
	  ["&"] = {
		 name = "Track: Select track 01",
		 action = 40939,
	  },
	  ["Ctrl A"] = {
		 name = "Track: Unselect (clear selection of) all tracks",
		 action = 40297,
	  },
	  a = {
		 name = "Track: Select all top level tracks",
		 action = 41803,
	  },
	  -- "",
	  -- "MANAGE",
	  d = {
		 name = "Script: Delete Tracks DWIM.lua",
		 action = "_RS201dacc79f6a25865999af9fd0b71cb51613d007",
	  },
	  r = {
		 name = "Track: Rename last touched track",
		 action = 40696,
	  },
	  s = {
		 name = "Track: Toggle solo for selected tracks",
		 action = 7,
	  },
	  m = {
		 name = "Track: Toggle mute for selected tracks",
		 action = 6,
	  },
	  b = {
		 name = "Track: Toggle FX bypass for selected tracks",
		 action = 8,
	  },
	  i = {
		 name = "Script: Insert Track.lua",
		 action = "_RS8233689e7c9c164d7af4508fea7c30be06465105",
	  },
	  t = {
		 name = "Track: Insert track from template...",
		 action = 46000,
	  },
	  -- "",
	  -- "FOLDER",
	  n = {
		 name = "Xenakios/SWS: Dismantle selected folder",
		 action = "_XENAKIOS_SELTRACKTONOTFOLDER",
	  },
	  f = {
		 name = "Xenakios/SWS: Set selected tracks as folder",
		 action = "_XENAKIOS_SELTRACKSASFOLDER",
	  },
	  g = {
		 name = "Track: Move tracks to folder...",
		 action = 42786,
	  },
})
