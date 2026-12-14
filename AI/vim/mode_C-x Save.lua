local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  -- "General",
	  b = {
		 name = "File: Save live output to disk (bounce)...",
	  action = 40017,
   },
	c = {
	   name = "File: Consolidate tracks...",
	  action = 40185,
   },
   -- "",
   -- "Freeze",
	d = {
	   name = "View: Show track freeze details",
	  action = 41654,
   },
	f = {
	   name = "Track: Freeze to stereo (render pre-fader, save/remove items and online FX)",
	  action = 41223,
   },
	u = {
	   name = "Track: Unfreeze tracks (restore previously saved items and FX)",
	  action = 41644,
   },
   -- "",
   -- "Render",
	o = {
	   name = "File: Open render queue",
	  action = 40929,
   },
	q = {
	   name = "File: Add project to render queue, using the most recent render settings",
	  action = 41823,
   },
	r = {
	   name = "File: Render project to disk...",
	  action = 40015,
   },
	s = {
	   name = "SWS/AW: Render tracks to stereo stem tracks, obeying time selection",
	   action = "_SWS_AWRENDERSTEREOSMART",
   },
})
