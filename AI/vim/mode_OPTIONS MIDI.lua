local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  a = {
		 name = "Options: Avoid automatically setting MIDI items from other tracks editable",
		 action = 40901,
	  },
	  c = {
		 name = "Color notes/CC by channel",
		 action = 40739,
	  },
	  d = {
		 name = "Options: Double-click extends the bounds of the nearest media item",
		 action = 40838,
	  },
	  e = {
		 name = "Options: MIDI track list selection is linked to editability",
		 action = 40891,
	  },
	  g = {
		 name = "Options: Snap note ends to grid (when snap is enabled)",
		 action = 40637,
	  },
	  l = {
		 name = "Options: Always snap notes to the left (when snap is enabled)",
		 action = 40748,
	  },
	  n = {
		 name = "View: Toggle snap to grid",
		 action = 1014,
	  },
	  o = {
		 name = "Options: Soft-snap notes to other notes",
		 action = 41025,
	  },
	  s = {
		 name = "Options: MIDI inputs as step input mode",
		 action = 40481,
	  },
	  v = {
		 name = "Options: MIDI track list selection is linked to visibility",
		 action = 40892,
	  },
})
