-- my_completions.lua

-- Structure of the completion tree:
--   * string key  -> table      : category (can be nested as deep as you like)
--   * string key  -> function   : leaf with its own handler
--   * array string (no key)     : leaf using the default on_select

local function add_fx_to_selected_tracks(fxname)
   local count = reaper.CountSelectedTracks(0)
   if count == 0 then
	  reaper.ShowMessageBox("No track selected", "Error", 0)
	  return
   end

   reaper.Undo_BeginBlock()
   for i = 0, count - 1 do
	  local track = reaper.GetSelectedTrack(0, i)
	  local idx = reaper.TrackFX_AddByName(track, fxname, false, -1)
	  if idx < 0 then
		 reaper.ShowConsoleMsg("FX not found: " .. fxname .. "\n")
	  end
   end
   reaper.Undo_EndBlock("Add FX: " .. fxname, -1)
end

-- Handlers (including on_select) are called with:
--   full_path : "Compressor/PRO-Q/Another/Thing"
--   leaf      : "Thing"
--   path      : { "Compressor", "PRO-Q", "Another", "Thing" }
local completions = {
   Compressor = {
	  "Compresstron",                       -- leaf, default handler
	  ["PRO-Q"] = {                         -- category
		 Another = {                         -- category
			"Thing",                          -- leaf, default handler
			["Custom"] = function() add_fx_to_selected_tracks("CLAP: Uhbik EQ (u-he)") end
		 },
	  },
   },
   Equalizer = {
	  "REeQ2", "Novus", "Test", "TestQ", "TestA", "TestB", "TestC", "TestD", "TestE"
   },
   Uhbik = (function()
		 local fx = {}
		 for _, name in ipairs({"Ambience", "Compressor", "Delay", "EQ", "Flanger",
								"Grainshift", "Phaser", "Runciter", "Shifter", "Tremolo"}) do
			fx[name] = function() add_fx_to_selected_tracks("CLAP: Uhbik "..name.." (u-he)") end
		 end
		 return fx
   end)()
}

-- Locate completion_prompt.lua next to this script
local script_dir = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or ""
local run = dofile(script_dir .. "completion_prompt.lua")

run(completions,
	{
	   -- on_select = function (full_path, leaf, path) reaper.ShowConsoleMsg(leaf .. "\n") end,
	   -- close_after_submit = true,
	   -- auto_run_single    = true,
	   -- font_size          = 16,
	   -- win_w = 960,
	   -- ui_scale           = 1.0,
	   -- center_offset_x    = -40,
	   -- ...
})
