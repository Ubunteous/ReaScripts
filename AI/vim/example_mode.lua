local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
  A = { name = "Log a message", action = function()
    reaper.ShowConsoleMsg("action1 ran\n")
  end },

  f = { name = "next", action = 40285 },   -- command ID
  F = { name = "prev", action = 40286 },   -- command ID

  B = { name = "Go to start of project", action = 40042 },   -- command ID

  x = { "Save all selected items (SWS)", "_SWS_SAVEALLSELITEMS1" },  -- positional + named command

  g = { name = "Go to...", action = {                         -- nested mode: d, g, then one of these
    t = { name = "Next track",     action = 40285 },
    T = { name = "Previous track", action = 40286 },
  }},
		}, { title = "Title", timeout = 5 })
