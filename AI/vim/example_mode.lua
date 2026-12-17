local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	["S-a"] = {
		name = "Log a message",
		action = function()
			reaper.ShowConsoleMsg("action1 ran\n")
		end,
	},
	d = { name = "next", action = 40285 }, -- command ID
	f = { name = "next", action = 40285 }, -- command ID
	["S-f"] = { name = "prev", action = 40286 }, -- command ID

	["S-b"] = { name = "Go to start of project", action = 40042 }, -- command ID

	x = { "Save all selected items (SWS)", "_SWS_SAVEALLSELITEMS1" }, -- positional + named command

	g = {
		name = "Go to...",
		action = { -- nested mode: d, g, then one of these
			t = { name = "Next track", action = 40285 },
			["S-t"] = { name = "Previous track", action = 40286 },
		},
	},
	w = { name = "next", action = 40285 }, -- command ID
}, { title = "Title", timeout = 5 })
