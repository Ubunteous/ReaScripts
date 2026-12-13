-- FROM ankurabha369

------------------------------------------------------------
-- MY VISUAL PLUGIN BROWSER
-- REAPER + ReaImGui + JS_ReaScriptAPI
--
-- FEATURES
--
-- VST3 / VST3i
-- VST2 / VST2i
-- JS / JSFX
-- CLAP / CLAPi
-- AU
-- DX
-- ALL
--
-- SCANNER:
--
-- Open FX
-- Wait for GUI
-- Directly capture FX window
-- Save PNG
-- Close FX
-- Move to next FX
--
-- No REAPER screenshot action required.
-- Note: only works for JS plugins.

------------------------------------------------------------

------------------------------------------------------------
-- UTILS
------------------------------------------------------------

local function msg(text)
   reaper.ShowConsoleMsg(tostring(text).."\n")
end

------------------------------------------------------------
-- CONTEXT
------------------------------------------------------------

local ctx = reaper.ImGui_CreateContext("Plugin Browser")
local SCRIPT_NAME = "Plugin Browser"

------------------------------------------------------------
-- THUMBNAIL DIRECTORY
------------------------------------------------------------

local CAPTURE_DIR = reaper.GetResourcePath() .. "/Data/FX_Thumbnails"

------------------------------------------------------------
-- THUMBNAIL DISPLAY SIZE
------------------------------------------------------------

local ITEM_WIDTH  = 180
local ITEM_HEIGHT = 105

------------------------------------------------------------
-- SCANNER SPEED
------------------------------------------------------------

-- Frames to wait after opening an FX.
--
-- 20 frames is roughly:
-- 0.33 sec at 60 FPS
--
-- Increase to 30-40 if some plugins need
-- more time to draw their interface.
------------------------------------------------------------

local OPEN_WAIT_FRAMES = 20 -- default

------------------------------------------------------------
-- PLUGIN TYPE FILTERS
------------------------------------------------------------

-- -- does not preserve order
-- local function keys(table)
--    local keys = {}
--    for key in pairs(table) do
-- 	  keys[#keys+1] = key
--    end
--    return keys
-- end

local type_enabled = {
   JS = false,
   LV2 = false,
   LV2i = false,
   VST2 = false,
   VST2i = false,
   VST3 = false,
   VST3i = false,
   CLAP = false,
   CLAPi = false,
   -- AU = false,
   -- DX = false,
}
local plugin_types_ordered = { "JS", "LV2", "LV2i", "VST", "VSTi", "VST3", "VST3i", "CLAP", "CLAPi" }

local plugin_category_enabled =  {
   EQ = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Filterscape (u-he)",
		 "CLAP: FilterscapeQ6 (u-he)",
		 "CLAP: TAL-Filter-2 (TAL-Togu Audio Line)",
		 "CLAP: Uhbik EQ (u-he)",
		 "JS: ReEQ2 - Parametric Graphic Equalizer",
		 "VST3: apQualizr2 (apulSoft)",
		 "VST3: EQuilibrium (DMGAudio)",
		 "VST3: TB Equalizer Pro (ToneBoosters)",
		 "VST3: TB_Equalizer_v4 (ToneBoosters)",
		 "VST3: TB_Morphit_v1 (ToneBoosters)",
		 "VST3: TDR Arbiter (Tokyo Dawn Labs)",
		 "VST3: TDR Elliptical (Tokyo Dawn Labs)",
		 "VST3: TDR Infrasonic (Tokyo Dawn Labs)",
		 -- "VST3: TDR Nova (Tokyo Dawn Labs)",
		 "VST3: TDR Nova GE (Tokyo Dawn Labs)",
		 "VST3: TDR SlickEQ M (Tokyo Dawn Labs)",
		 "VST3: TDR Ultrasonic (Tokyo Dawn Labs)",
		 "VST3: TDR VOS SlickEQ GE (Tokyo Dawn Labs)",
	  },
   },
   COMP = { -- COMPRESSOR
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Presswerk (u-he)",
		 "CLAP: Uhbik Compressor (u-he)",
		 -- "LV2: Couture (Auburn Sounds) (Mono)",
		 "LV2: Couture (Auburn Sounds)",
		 -- "LV2: Lens (Auburn Sounds) (Mono)",
		 "LV2: Lens (Auburn Sounds)",
		 -- "VST3: Couture (Auburn Sounds)",
		 "VST3: DC8C3 (Klanghelm)",
		 "VST3: Lens (Auburn Sounds)",
		 "VST3: MJUC (Klanghelm)",
		 "VST3: Presswerk (u-he)",
		 "VST3: TB_Compressor_v4 (ToneBoosters)",
		 "VST3: TB_MBC_v1 (ToneBoosters)",
		 "VST3: TDR Kotelnikov GE (Tokyo Dawn Labs)",
		 "VST3: TDR Molot GE (Tokyo Dawn Labs)",
		 "VST3: TrackComp (DMGAudio)",
	  },
   },
   LIMIT = {
	  ENABLED = false,
	  PLUGINS = {
		 -- "LV2: Renegate (Auburn Sounds) (Mono)",
		 "LV2: Renegate (Auburn Sounds)",
		 "VST3: Limitless (DMGAudio)",
		 "VST3: Multiplicity (DMGAudio)",
		 -- "VST3: Renegate (Auburn Sounds)",
		 "VST3: TB_Barricade_v4 (ToneBoosters)",
		 "VST3: TDR Limiter 6 GE (Tokyo Dawn Labs)",
		 "VST3: TrackLimit (DMGAudio)",
		 "VST3: TrackDS (DMGAudio)",
		 "VST3: TrackGate (DMGAudio)",
		 "VST: TDR Limiter 6 GE (Tokyo Dawn Labs)",
	  },
   },
   ANALYSE = { -- ANALYSIS
	  ENABLED = false,
	  PLUGINS = {
		 "VST3: TDR Prism (Tokyo Dawn Labs)",
		 "VST3: TrackControl (DMGAudio)",
		 "VST3: VUMTdeluxe (Klanghelm)",
		 "VST3: Youlean Loudness Meter 2 (Youlean) (24ch)",
		 -- "VST: Youlean Loudness Meter 2 (Youlean) (24ch)",
	  },
   },
   DELAY = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: MFM2 (u-he)",
		 "CLAP: Uhbik Delay (u-he)",
		 "VST3: TENS (Klanghelm)",
		 "VST3: ValhallaDelay (Valhalla DSP, LLC)",
	  },
   },
   REVERB = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Uhbik Ambience (u-he)",
		 -- "LV2: Selene (Auburn Sounds) (1->2ch)",
		 "LV2: Selene (Auburn Sounds)",
		 "VST3: apVerb (apulSoft)",
		 -- "VST3: Selene (Auburn Sounds)",
		 "VST3: TB_Reverb_v4 (ToneBoosters)",
		 "VST3: ValhallaFreqEcho (Valhalla DSP, LLC)",
		 "VST3: ValhallaFutureVerb (Valhalla DSP, LLC)",
		 "VST3: ValhallaRoom (Valhalla DSP, LLC)",
		 "VST3: ValhallaShimmer (Valhalla DSP, LLC)",
		 "VST3: ValhallaVintageVerb (Valhalla DSP, LLC)",
	  },
   },
   DIST = { -- DISTORTION
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Uhbik Runciter (u-he)",
		 "VST3: SDRR2 (Klanghelm)",
		 "VST3: apShaper (apulSoft)",
	  },
   },
   MISC = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Uhbik Flanger (u-he)",
		 "CLAP: Uhbik Grainshift (u-he)",
		 "CLAP: Uhbik Phaser (u-he)",
		 "CLAP: Uhbik Shifter (u-he)",
		 "CLAP: Uhbik Tremolo (u-he)",
		 -- "LV2: Graillon 3 (Auburn Sounds) (Mono)",
		 "LV2: Graillon 3 (Auburn Sounds)",
		 -- "LV2: Inner Pitch (Auburn Sounds) (Mono)",
		 "LV2: Inner Pitch (Auburn Sounds)",
		 "LV2: Panagement 2 (Auburn Sounds)",
		 "LV2: Psypan 2 (Auburn Sounds)",
		 "VST3: apUnmask (apulSoft)",
		 -- "VST3: Panagement 2 (Auburn Sounds)",
		 -- "VST3: Psypan 2 (Auburn Sounds)",
		 "VST3: ScalerAudio 2 (Plugin Boutique)",
		 "VST3: ValhallaSpaceModulator (Valhalla DSP, LLC)",
		 "VST3i: Harmony Bloom (Mario Nieto)",
		 "VSTi: Scaler 2 (Plugin Boutique)",
	  },
   },
   ANALOG = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAPi: Diva (u-he)",
		 "CLAPi: OB-Xf (Surge Synth Team)",
		 "CLAPi: Repro-1 (u-he)",
		 "CLAPi: Repro-5 (u-he)",
		 "CLAPi: TAL BassLine 101 (TAL-Togu Audio Line)",
		 "CLAPi: TAL U-No-LX-V2 (TAL-Togu Audio Line)",
		 "CLAPi: TAL-J-8 (TAL-Togu Audio Line)",
		 "CLAPi: TAL-J8X (TAL-Togu Audio Line)",
		 "CLAPi: TAL-NoiseMaker (TAL-Togu Audio Line)",
		 "CLAPi: TAL-Pha (TAL-Togu Audio Line)",
		 -- "VST3i: OB-Xf (Surge Synth Team)",
		 "VST3i: Obsession (Synapse Audio)",
		 "VST3i: Primer 2 (Audible Genius)",
		 "VST3i: The Legend (Synapse Audio)",
		 -- "VSTi: Primer 2 (Audible Genius)",
	  },
   },
   WT = { -- WAVETABLE
	  ENABLED = false,
	  PLUGINS = {
		 "CLAPi: DUNE 3 (Synapse Audio)",
		 "CLAPi: Hive (u-he)",
		 "VST3i: DUNE 3 (Synapse Audio)",
		 "VST3i: Serum 2 (Xfer Records)",
	  },
   },
   FM = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAPi: Aalto 2 (Madrona Labs)",
		 "CLAPi: Bazille (u-he)",
		 -- "VST3i: Aalto 2 (Madrona Labs) (4 out)",
		 "CLAPi: chipsynth OPMZ (Plogue Art et Technologie, Inc)",
		 "CLAPi: chipsynth OPS7 (Plogue Art et Technologie, Inc)",
	  },
   },
   ADV = { -- ADVANCED SYNTH (additive, modular...)
	  ENABLED = false,
	  PLUGINS = {
		 "CLAPi: ACE (u-he)",
		 "CLAPi: FilterscapeVA (u-he)",
		 "CLAPi: TAL Mod (TAL-Togu Audio Line)",
		 "CLAPi: Zebra2 (u-he)",
		 "CLAPi: Zebra3 (u-he)",
		 "CLAPi: ZebraHZ (u-he)",
		 "CLAPi: Zebralette (u-he)",
		 "CLAPi: Zebralette3 (u-he)",
		 "LV2: Cardinal FX (DISTRHO)",
		 "LV2: Cardinal Mini (DISTRHO) (7ch)",
		 "LV2i: Cardinal Synth (DISTRHO) (2 out)",
		 -- "VST3: Cardinal FX (DISTRHO)",
		 -- "VST3i: Cardinal Synth (DISTRHO)",
		 "VSTi: The Mangle (Sound Guru)",
	  },
   },
   SAMPLE = {
	  ENABLED = false,
	  PLUGINS = {
		 "CLAP: Zebrify (u-he)",
		 "CLAPi: chipsynth SFC (Plogue Art et Technologie, Inc)",
		 "CLAPi: sforzando (Plogue Art et Technologie, Inc)",
		 "CLAPi: TAL Sampler (TAL-Togu Audio Line)",
		 "CLAPi: TAL-Drum (TAL-Togu Audio Line)",
		 -- "VST3i: TAL Sampler (TAL-Togu Audio Line)",
		 -- "VST3i: TAL-Drum (TAL-Togu Audio Line)",
		 "VST3i: TX16Wx (CWITEC) (2->24ch)",
		 "VSTi: SINE Player (Orchestral Tools) (32 out)",
		 -- "VSTi: TX16Wx (CWITEC) (2->24ch)",
	  },
   },
   UHBIK = {
	  ENABLED = true,
	  PLUGINS = {
		 "CLAP: Uhbik Ambience (u-he)",
		 "CLAP: Uhbik Compressor (u-he)",
		 "CLAP: Uhbik Delay (u-he)",
		 "CLAP: Uhbik EQ (u-he)",
		 "CLAP: Uhbik Flanger (u-he)",
		 "CLAP: Uhbik Grainshift (u-he)",
		 "CLAP: Uhbik Phaser (u-he)",
		 "CLAP: Uhbik Runciter (u-he)",
		 "CLAP: Uhbik Shifter (u-he)",
		 "CLAP: Uhbik Tremolo (u-he)",
	  }
   }
}
local plugin_categories_ordered = { "EQ", "COMP", "LIMIT", "ANALYSE", "DELAY", "REVERB", "DIST", "MISC", "ANALOG", "WT", "FM", "ADV", "SAMPLE", "UHBIK" }

local function no_plugin_type_enabled()
   for _, value in pairs(type_enabled) do
	  if value == true then return false end
   end
   return true
end

local function no_plugin_category_enabled()
   for _, category in pairs(plugin_category_enabled) do
	  if category["ENABLED"] == true then return false end
   end
   return true
end

------------------------------------------------------------
-- STATE
------------------------------------------------------------

local plugins = {}

local image_cache = {}

local filter_text = ""

local scanning = false

local scan_index = 1

local temp_track = nil

local current_fx = nil

local scan_stage = "idle"

local wait_frames = 0

local scan_total = 0

local scan_done = 0

local retry_map = {}
local MAX_CAPTURE_RETRIES = 3


------------------------------------------------------------
-- CREATE DIRECTORY
------------------------------------------------------------

reaper.RecursiveCreateDirectory(
   CAPTURE_DIR,
   0
)


------------------------------------------------------------
-- CHECK REQUIRED JS API
------------------------------------------------------------

if not reaper.JS_Window_GetRect
   or not reaper.JS_Window_SetForeground
   or not reaper.JS_Window_SetFocus
   or not reaper.JS_GDI_GetWindowDC
   or not reaper.JS_GDI_ReleaseDC
   or not reaper.JS_GDI_Blit
   or not reaper.JS_LICE_CreateBitmap
   or not reaper.JS_LICE_GetDC
   or not reaper.JS_LICE_WritePNG
   or not reaper.JS_LICE_DestroyBitmap
then

   reaper.ShowMessageBox(
	  "JS_ReaScriptAPI is required.\n\n" ..
	  "Install or update JS_ReaScriptAPI through ReaPack.",
	  SCRIPT_NAME,
	  0
   )

   return

end


------------------------------------------------------------
-- FILE EXISTS
------------------------------------------------------------

local function FileExists(path)

   local f =
	  io.open(
		 path,
		 "rb"
	  )

   if f then

	  f:close()

	  return true

   end

   return false

end


------------------------------------------------------------
-- CLEAN PLUGIN NAME AND VENDOR NAME
------------------------------------------------------------

local function VendorName(name)
   return string.match(name, "%((.-)%)")
end

local function CleanName(name)
   name = tostring(name or "")

   --------------------------------------------------------
   -- Remove plugin type prefix
   --------------------------------------------------------

   name = name:gsub("^JS:%s*", "")
   name = name:gsub("^LV2[i]?: %s*", "")
   name = name:gsub("^VST[i]?:%s*", "")
   name = name:gsub("^VST3[i]?:%s*", "")
   name = name:gsub("^CLAP[i]?:%s*", "")
   -- name = name:gsub("^AU:%s*", "")
   -- name = name:gsub("^DX:%s*", "")

   --------------------------------------------------------
   -- Remove brackets
   --------------------------------------------------------

   name = name:gsub("%b[]", "")

   --------------------------------------------------------
   -- Remove vendor
   --------------------------------------------------------

   name = name:gsub(" %(.*", "")

   --------------------------------------------------------
   -- Windows invalid filename characters
   --------------------------------------------------------

   name = name:gsub('[\\/:*?"<>|]', "_")

   --------------------------------------------------------
   -- Clean spaces
   --------------------------------------------------------

   name = name:gsub("%s+", " ")
   name = name:gsub("^%s+", "")
   name = name:gsub("%s+$", "")

   --------------------------------------------------------
   -- Fallback
   --------------------------------------------------------

   if name == "" then
	  name = "Unknown Plugin"
   end

   return name
end

------------------------------------------------------------
-- THUMBNAIL PATH
------------------------------------------------------------

local function GetThumbnailPath(name)
   local vendor = VendorName(name)
   if vendor then
	  vendor = vendor.."/"
   else
	  -- fallback when no vendor
	  vendor = "Misc/"
   end

   return CAPTURE_DIR
	  .. "/"
	  .. vendor
	  .. CleanName(name)
	  .. ".png"
end

------------------------------------------------------------
-- REMOVE ORPHAN THUMBNAILS
------------------------------------------------------------

local function RemoveOrphanThumbnails()
   -- refresh plugin list to be safe
   RefreshPluginDatabase()

   local plugin_map = {}
   for _, name in ipairs(plugins or {}) do
	  if name then
		 plugin_map[CleanName(name) .. ".png"] = true
	  end
   end

   local i = 0
   local removed = 0
   local fname = reaper.EnumerateFiles(CAPTURE_DIR, i)
   while fname and fname ~= "" do
	  local low = fname:lower()
	  if low:match("%.png$") then
		 if not plugin_map[fname] then
			local full = CAPTURE_DIR .. "/" .. fname
			local ok = pcall(function() os.remove(full) end)
			if ok then removed = removed + 1 end
		 end
	  end
	  i = i + 1
	  fname = reaper.EnumerateFiles(CAPTURE_DIR, i)
   end

   reaper.ShowMessageBox("Removed " .. tostring(removed) .. " orphan thumbnails.", SCRIPT_NAME, 0)

   image_cache = {}
end


------------------------------------------------------------
-- SKIP LIST (manual handling for problematic plugins)
------------------------------------------------------------

local SKIP_FILE = CAPTURE_DIR .. "/skip_list.txt"
local skip_map = {}

local function LoadSkipMap()
   local m = {}
   local f = io.open(SKIP_FILE, "r")
   if not f then return m end
   for line in f:lines() do
	  if line and line ~= "" then
		 m[line] = true
	  end
   end
   f:close()
   return m
end

local function MarkSkip(name)
   if not name then return end
   local ok = pcall(function()
		 local f = io.open(SKIP_FILE, "a")
		 if f then f:write(name .. "\n") f:close() end
   end)
   skip_map[name] = true
end

local function UnmarkSkip(name)
   if not name then return end
   local m = LoadSkipMap()
   if not m[name] then return end
   m[name] = nil
   pcall(function()
		 local f = io.open(SKIP_FILE, "w")
		 if f then
            for k,_ in pairs(m) do f:write(k .. "\n") end
            f:close()
		 end
   end)
   skip_map[name] = nil
end

-- load skip map at startup
skip_map = LoadSkipMap()


------------------------------------------------------------
-- GET PLUGIN TYPE AND CATEGORY
------------------------------------------------------------

local function GetPluginType(name)
   if not name then
	  return nil
   end

   local upper = name:upper()

   for type_name, _ in pairs(type_enabled) do
	  if upper:match("^"..type_name:upper()..":") then return type_name end
   end

   return nil
end

local function GetPluginCategories(candidate_name)
   if not candidate_name then
	  return nil
   end

   local candidate_categories = {}
   for _, category in pairs(plugin_categories_ordered) do
	  for _, plugin_name in pairs(plugin_category_enabled[category]["PLUGINS"]) do
		 if plugin_name == candidate_name then
			table.insert(candidate_categories, category)
		 end
	  end
   end

   if candidate_categories == {} then return nil end

   return candidate_categories
end

------------------------------------------------------------
-- CHECK TYPE AND CATEGORY
------------------------------------------------------------

-- type is vst, vst3, clap...
local function IsTypeEnabled(name)
   local plugin_type = GetPluginType(name)
   if not plugin_type then return false end
   return type_enabled[plugin_type] == true
end

-- category is compressor, eq...
local function IsCategoryEnabled(name)
   local candidate_categories = GetPluginCategories(name)
   if not candidate_categories then return false end

   for _, candidate_category in pairs(candidate_categories) do
	  if plugin_category_enabled[candidate_category]["ENABLED"] then return true end
   end

   return false
end

------------------------------------------------------------
-- LOAD INSTALLED PLUGINS
------------------------------------------------------------

local function LoadPlugins()
   local result = {}
   local i = 0
   local is_any_plugin_type_enabled = not no_plugin_type_enabled() -- vst, clap...
   local is_any_plugin_category_enabled = not no_plugin_category_enabled() -- eq, comp...

   while true do
	  local retval, name = reaper.EnumInstalledFX(i)

	  if not retval then
		 break
	  end

	  if name and name ~= "" and
		 ((is_any_plugin_category_enabled and not is_any_plugin_type_enabled) or IsTypeEnabled(name)) and
		 (not is_any_plugin_category_enabled or IsCategoryEnabled(name))
	  then
		 table.insert(result, name)
	  end

	  i = i + 1
   end


   --------------------------------------------------------
   -- Sort alphabetically
   --------------------------------------------------------

   table.sort(
	  result,
	  function(a, b)

		 return a:lower()
			< b:lower()

	  end
   )


   return result

end


------------------------------------------------------------
-- REFRESH PLUGIN DATABASE
------------------------------------------------------------

local function RefreshPluginDatabase()
   plugins = LoadPlugins()
end


------------------------------------------------------------
-- TRACK VALIDATION
------------------------------------------------------------

local function IsTrackValid(track)
   return track ~= nil and reaper.ValidatePtr2(0, track, "MediaTrack*")
end

------------------------------------------------------------
-- REMOVE OLD SCANNER TRACKS
------------------------------------------------------------

local function RemoveOldScannerTracks()

   for i =
	  reaper.GetNumTracks() - 1,
	  0,
	  -1
   do

	  local track =
		 reaper.GetTrack(
			0,
			i
		 )


	  local ok,
		 name =
		 reaper.GetSetMediaTrackInfo_String(
			track,
			"P_NAME",
			"",
			false
		 )


	  if ok
		 and (
			name ==
			"TEMP_VISUAL_PLUGIN_BROWSER"
		 )
	  then

		 reaper.DeleteTrack(
			track
		 )

	  end

   end

end


------------------------------------------------------------
-- CREATE TEMP TRACK
------------------------------------------------------------

local function CreateTempTrack()

   if IsTrackValid(temp_track) then
	  return true
   end


   local count =
	  reaper.GetNumTracks()


   reaper.InsertTrackAtIndex(
	  count,
	  false
   )


   temp_track =
	  reaper.GetTrack(
		 0,
		 count
	  )


   if not IsTrackValid(temp_track) then

	  temp_track = nil

	  return false

   end


   reaper.GetSetMediaTrackInfo_String(
	  temp_track,
	  "P_NAME",
	  "TEMP_VISUAL_PLUGIN_BROWSER",
	  true
   )


   --------------------------------------------------------
   -- Hide from TCP
   --------------------------------------------------------

   reaper.SetMediaTrackInfo_Value(
	  temp_track,
	  "B_SHOWINTCP",
	  0
   )


   --------------------------------------------------------
   -- Hide from mixer
   --------------------------------------------------------

   reaper.SetMediaTrackInfo_Value(
	  temp_track,
	  "B_SHOWINMIXER",
	  0
   )


   reaper.SetOnlyTrackSelected(
	  temp_track
   )


   return true

end


------------------------------------------------------------
-- REMOVE CURRENT FX
------------------------------------------------------------

local function RemoveCurrentFX()

   if not IsTrackValid(temp_track) then

	  current_fx = nil

	  return

   end


   if current_fx ~= nil then

	  local count =
		 reaper.TrackFX_GetCount(
			temp_track
		 )


	  if current_fx >= 0
		 and current_fx < count
	  then

		 ------------------------------------------------
		 -- Hide FX window FIRST
		 ------------------------------------------------

		 reaper.TrackFX_Show(
			temp_track,
			current_fx,
			2
		 )


		 ------------------------------------------------
		 -- Small flush
		 ------------------------------------------------

		 reaper.UpdateArrange()


		 ------------------------------------------------
		 -- Delete FX
		 ------------------------------------------------

		 reaper.TrackFX_Delete(
			temp_track,
			current_fx
		 )

	  end

   end


   current_fx = nil

end


------------------------------------------------------------
-- DELETE TEMP TRACK
------------------------------------------------------------

local function DeleteTempTrack()

   RemoveCurrentFX()


   if IsTrackValid(temp_track) then

	  reaper.DeleteTrack(
		 temp_track
	  )

   end


   temp_track = nil

end


------------------------------------------------------------
-- STOP SCAN
------------------------------------------------------------

local function StopScan()

   scanning = false

   scan_stage = "idle"

   wait_frames = 0

   DeleteTempTrack()

end


------------------------------------------------------------
-- DIRECT FX WINDOW CAPTURE
------------------------------------------------------------

local function CaptureFXWindow(
	  track,
	  fx_idx,
	  filename
							  )

   --------------------------------------------------------
   -- Get floating FX window
   --------------------------------------------------------

   local hwnd =
	  reaper.TrackFX_GetFloatingWindow(
		 track,
		 fx_idx
	  )


   if not hwnd then
	  return false
   end


   --------------------------------------------------------
   -- Bring window to foreground
   --------------------------------------------------------

   reaper.JS_Window_SetForeground(
	  hwnd
   )

   reaper.JS_Window_SetFocus(
	  hwnd
   )

   --------------------------------------------------------
   -- Get window dimensions
   --------------------------------------------------------

   local ok,
	  left,
	  top,
	  right,
	  bottom =
	  reaper.JS_Window_GetRect(
		 hwnd
	  )


   if not ok then
	  return false
   end


   local width =
	  right - left


   local height =
	  bottom - top


   if width <= 0
	  or height <= 0
   then

	  return false

   end


   --------------------------------------------------------
   -- Get source window DC
   --------------------------------------------------------

   local src_dc =
	  reaper.JS_GDI_GetWindowDC(
		 hwnd
	  )


   if not src_dc then
	  return false
   end


   --------------------------------------------------------
   -- Create bitmap
   --------------------------------------------------------

   local bitmap =
	  reaper.JS_LICE_CreateBitmap(
		 true,
		 width,
		 height
	  )


   if not bitmap then

	  reaper.JS_GDI_ReleaseDC(
		 hwnd,
		 src_dc
	  )

	  return false

   end


   --------------------------------------------------------
   -- Get destination DC
   --------------------------------------------------------

   local dest_dc =
	  reaper.JS_LICE_GetDC(
		 bitmap
	  )


   if not dest_dc then

	  reaper.JS_LICE_DestroyBitmap(
		 bitmap
	  )

	  reaper.JS_GDI_ReleaseDC(
		 hwnd,
		 src_dc
	  )

	  return false

   end


   --------------------------------------------------------
   -- Copy window
   --------------------------------------------------------

   reaper.JS_GDI_Blit(
	  dest_dc,
	  0,
	  0,
	  src_dc,
	  0,
	  0,
	  width,
	  height
   )


   --------------------------------------------------------
   -- Save PNG
   --------------------------------------------------------

   local success =
	  reaper.JS_LICE_WritePNG(
		 filename,
		 bitmap,
		 false
	  )


   --------------------------------------------------------
   -- Cleanup
   --------------------------------------------------------

   reaper.JS_GDI_ReleaseDC(
	  hwnd,
	  src_dc
   )


   reaper.JS_LICE_DestroyBitmap(
	  bitmap
   )


   return success == true

end


------------------------------------------------------------
-- START SCAN
------------------------------------------------------------

local function StartScan()

   if scanning then
	  return
   end


   --------------------------------------------------------
   -- Refresh plugin list
   --------------------------------------------------------

   RefreshPluginDatabase()


   if #plugins == 0 then

	  reaper.ShowMessageBox(
		 "No plugins match your selected types.",
		 SCRIPT_NAME,
		 0
	  )

	  return

   end


   --------------------------------------------------------
   -- Remove old scanner
   --------------------------------------------------------

   DeleteTempTrack()


   --------------------------------------------------------
   -- Create scanner track
   --------------------------------------------------------

   if not CreateTempTrack() then

	  reaper.ShowMessageBox(
		 "Could not create scanner track.",
		 SCRIPT_NAME,
		 0
	  )

	  return

   end


   --------------------------------------------------------
   -- Start
   --------------------------------------------------------

   scan_index = 1

   scan_done = 0

   scan_total =
	  #plugins

   current_fx = nil

   wait_frames = 0

   scan_stage = "load"

   scanning = true

end


------------------------------------------------------------
-- RUN SCANNER
------------------------------------------------------------

local function RunScanner()
   if not scanning then
	  return
   end

   --------------------------------------------------------
   -- FINISHED
   --------------------------------------------------------

   if scan_index > #plugins then

	  StopScan()

	  return

   end


   --------------------------------------------------------
   -- WAIT
   --------------------------------------------------------

   if wait_frames > 0 then

	  wait_frames =
		 wait_frames - 1

	  return

   end


   --------------------------------------------------------
   -- CURRENT PLUGIN
   --------------------------------------------------------

   local plugin_name =
	  plugins[scan_index]

   -- skip if user marked this plugin to be skipped
   if skip_map[plugin_name] then
	  scan_index = scan_index + 1
	  return
   end

   -- skip if does not match search box (when used)
   if filter_text ~= "" then
	  local lower_plugin_name=plugins[scan_index]:lower()
	  local lower_filter = filter_text:lower()
	  local match = lower_plugin_name:find(lower_filter, 1, true)

	  if not match then
		 scan_index = scan_index + 1
		 return
	  end
   end

   local thumbnail = GetThumbnailPath(plugin_name)

   --------------------------------------------------------
   -- SKIP EXISTING THUMBNAIL
   --------------------------------------------------------

   if scan_stage == "load"
	  and FileExists(thumbnail)
   then

	  scan_done =
		 scan_done + 1

	  scan_index =
		 scan_index + 1

	  return

   end


   --------------------------------------------------------
   -- LOAD PLUGIN
   --------------------------------------------------------

   if scan_stage == "load" then

	  ----------------------------------------------------
	  -- Make sure scanner track exists
	  ----------------------------------------------------

	  if not IsTrackValid(temp_track) then

		 if not CreateTempTrack() then

			scan_done =
			   scan_done + 1

			scan_index =
			   scan_index + 1

			return

		 end

	  end


	  reaper.SetOnlyTrackSelected(
		 temp_track
	  )


	  ----------------------------------------------------
	  -- Add FX
	  ----------------------------------------------------

	  local fx =
		 reaper.TrackFX_AddByName(
			temp_track,
			plugin_name,
			false,
			-1
		 )


	  if fx < 0 then

		 scan_done =
			scan_done + 1

		 scan_index =
			scan_index + 1

		 return

	  end


	  current_fx = fx


	  ----------------------------------------------------
	  -- OPEN FLOATING WINDOW
	  ----------------------------------------------------

	  reaper.TrackFX_Show(
		 temp_track,
		 current_fx,
		 3
	  )


	  ----------------------------------------------------
	  -- Wait for GUI
	  ----------------------------------------------------

	  wait_frames =
		 OPEN_WAIT_FRAMES


	  scan_stage =
		 "capture"


	  return

   end


   --------------------------------------------------------
   -- CAPTURE
   --------------------------------------------------------

   if scan_stage == "capture" then

	  ----------------------------------------------------
	  -- Check FX
	  ----------------------------------------------------

	  if not IsTrackValid(temp_track)
		 or current_fx == nil
	  then

		 scan_done =
			scan_done + 1

		 scan_index =
			scan_index + 1

		 scan_stage =
			"load"

		 return

	  end


	  ----------------------------------------------------
	  -- Check floating window
	  ----------------------------------------------------

	  local hwnd =
		 reaper.TrackFX_GetFloatingWindow(
			temp_track,
			current_fx
		 )


	  ----------------------------------------------------
	  -- Window hasn't appeared yet
	  ----------------------------------------------------

	  if not hwnd then

		 wait_frames = 5

		 return

	  end


	  ----------------------------------------------------
	  -- DIRECT CAPTURE
	  ----------------------------------------------------

	  local success =
		 CaptureFXWindow(
			temp_track,
			current_fx,
			thumbnail
		 )


	  ----------------------------------------------------
	  -- SUCCESS
	  ----------------------------------------------------

	  if success
		 and FileExists(thumbnail)
	  then

		 ------------------------------------------------
		 -- Clear cached image
		 ------------------------------------------------

		 image_cache[plugin_name] =
			nil


		 ------------------------------------------------
		 -- Count
		 ------------------------------------------------

		 scan_done =
			scan_done + 1


		 ------------------------------------------------
		 -- CLOSE PLUGIN
		 ------------------------------------------------

		 RemoveCurrentFX()


		 ------------------------------------------------
		 -- NEXT PLUGIN
		 ------------------------------------------------

		 scan_index =
			scan_index + 1


		 scan_stage =
			"load"


		 ------------------------------------------------
		 -- Only tiny pause
		 ------------------------------------------------

		 wait_frames = 2

	  else

		 ------------------------------------------------
		 -- Capture failed.
		 -- Retry a few times, then skip this plugin.
		 ------------------------------------------------

		 retry_map[scan_index] = (retry_map[scan_index] or 0) + 1

		 if retry_map[scan_index] >= MAX_CAPTURE_RETRIES then
			Log("Capture failed repeatedly for: " .. tostring(plugin_name) .. "; skipping")
			-- ensure plugin window is closed and delete fx
			RemoveCurrentFX()

			scan_done = scan_done + 1
			scan_index = scan_index + 1
			scan_stage = "load"
			wait_frames = 2
			retry_map[scan_index] = nil
		 else
			-- small backoff before retrying
			wait_frames = 10
		 end

	  end


	  return

   end

end


------------------------------------------------------------
-- ADD PLUGIN TO USER TRACK
------------------------------------------------------------

local function AddPlugin(name)

   if not name then
	  return
   end

   local track = reaper.GetSelectedTrack(0, 0)
   if not track then
	  reaper.ShowMessageBox("Select a track first.", SCRIPT_NAME, 0)
	  return
   end

   reaper.TrackFX_AddByName(track, name, false, -1)
end


------------------------------------------------------------
-- LOAD IMAGE
------------------------------------------------------------

local function GetImage(name)

   --------------------------------------------------------
   -- Cached
   --------------------------------------------------------

   if image_cache[name] ~= nil then
	  if image_cache[name] == false then
		 return nil
	  end
	  return image_cache[name]
   end

   --------------------------------------------------------
   -- File
   --------------------------------------------------------

   -- called on initial gui load
   local path = GetThumbnailPath(name)
   if not FileExists(path) then
	  image_cache[name] = false
	  return nil
   end

   --------------------------------------------------------
   -- Create image
   --------------------------------------------------------

   local img = reaper.ImGui_CreateImage(path)
   if img then

	  ----------------------------------------------------
	  -- Attach image to context.
	  --
	  -- This keeps the image valid between defer cycles.
	  ----------------------------------------------------

	  if reaper.ImGui_Attach then

		 reaper.ImGui_Attach(
			ctx,
			img
		 )

	  end


	  image_cache[name] =
		 img


	  return img

   end


   image_cache[name] =
	  false


   return nil

end


------------------------------------------------------------
-- DRAW ASPECT-RATIO THUMBNAIL
------------------------------------------------------------

local function DrawThumbnail(
	  name,
	  img
							)

   --------------------------------------------------------
   -- Starting position
   --------------------------------------------------------

   local start_x,
	  start_y =
	  reaper.ImGui_GetCursorPos(
		 ctx
	  )


   --------------------------------------------------------
   -- CORRECT ReaImGui API
   --
   -- IMPORTANT:
   --
   -- ImGui_Image_GetSize(img)
   --
   -- NOT:
   --
   -- ImGui_Image_GetSize(ctx, img)
   --------------------------------------------------------

   local iw,
	  ih =
	  reaper.ImGui_Image_GetSize(
		 img
	  )


   --------------------------------------------------------
   -- Invalid image
   --------------------------------------------------------

   if not iw
	  or not ih
	  or iw <= 0
	  or ih <= 0
   then

	  return reaper.ImGui_Button(
		 ctx,
		 "NO PREVIEW",
		 ITEM_WIDTH,
		 ITEM_HEIGHT
	  )

   end


   --------------------------------------------------------
   -- Calculate proportional scale
   --------------------------------------------------------

   local scale =
	  math.min(
		 ITEM_WIDTH / iw,
		 ITEM_HEIGHT / ih
	  )


   local draw_w =
	  iw * scale


   local draw_h =
	  ih * scale


   --------------------------------------------------------
   -- Center image
   --------------------------------------------------------

   local offset_x =
	  (ITEM_WIDTH - draw_w) / 2


   local offset_y =
	  (ITEM_HEIGHT - draw_h) / 2


   --------------------------------------------------------
   -- Invisible clickable area
   --------------------------------------------------------

   reaper.ImGui_InvisibleButton(
	  ctx,
	  "##thumbnail_" .. tostring(name),
	  ITEM_WIDTH,
	  ITEM_HEIGHT
   )


   local clicked =
	  reaper.ImGui_IsItemClicked(
		 ctx
	  )


   --------------------------------------------------------
   -- Draw actual image
   --------------------------------------------------------

   reaper.ImGui_SetCursorPos(
	  ctx,
	  start_x + offset_x,
	  start_y + offset_y
   )


   reaper.ImGui_Image(
	  ctx,
	  img,
	  draw_w,
	  draw_h
   )


   --------------------------------------------------------
   -- Restore cursor to bottom of thumbnail
   --------------------------------------------------------

   reaper.ImGui_SetCursorPos(
	  ctx,
	  start_x,
	  start_y + ITEM_HEIGHT
   )


   return clicked

end


------------------------------------------------------------
-- THEME
------------------------------------------------------------

local function PushTheme()

   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_WindowBg(),
	  0x121212FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_ChildBg(),
	  0x181818FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_Button(),
	  0x242424FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_ButtonHovered(),
	  0x343434FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_ButtonActive(),
	  0x1DB954FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_FrameBg(),
	  0x202020FF
   )


   reaper.ImGui_PushStyleColor(
	  ctx,
	  reaper.ImGui_Col_Text(),
	  0xD0D0D0FF
   )


   reaper.ImGui_PushStyleVar(
	  ctx,
	  reaper.ImGui_StyleVar_WindowRounding(),
	  8
   )


   reaper.ImGui_PushStyleVar(
	  ctx,
	  reaper.ImGui_StyleVar_FrameRounding(),
	  6
   )


   reaper.ImGui_PushStyleVar(
	  ctx,
	  reaper.ImGui_StyleVar_ItemSpacing(),
	  10,
	  10
   )

end


------------------------------------------------------------
-- POP THEME
------------------------------------------------------------

local function PopTheme()

   reaper.ImGui_PopStyleColor(
	  ctx,
	  7
   )


   reaper.ImGui_PopStyleVar(
	  ctx,
	  3
   )

end


------------------------------------------------------------
-- TYPE CHECKBOX
------------------------------------------------------------

local function TypeCheckbox(label, key)
   local changed, value = reaper.ImGui_Checkbox(ctx, label, type_enabled[key])

   if changed then
	  type_enabled[key] = value

	  if not scanning then
		 RefreshPluginDatabase()
	  end
   end
end

local function CategoryCheckbox(label, key)
   local changed, value = reaper.ImGui_Checkbox(ctx, label, plugin_category_enabled[key]["ENABLED"])
   local force_refresh = false

   if not changed then return end

   if value == true then
	  if no_plugin_category_enabled() then
		 for key, _ in pairs(type_enabled) do type_enabled[key] = false end
	  else
		 for key, _ in pairs(plugin_category_enabled) do plugin_category_enabled[key]["ENABLED"] = false end
	  end
	  force_refresh = true
   end

   plugin_category_enabled[key]["ENABLED"] = value

   if value == false and no_plugin_type_enabled() and no_plugin_category_enabled() then
	  type_enabled["CLAPi"] = true
	  force_refresh = true
   end

   if force_refresh or not scanning then
	  RefreshPluginDatabase()
   end
end

------------------------------------------------------------
-- MAIN LOOP
------------------------------------------------------------

local function Loop()

   --------------------------------------------------------
   -- RUN SCANNER
   --------------------------------------------------------

   RunScanner()


   --------------------------------------------------------
   -- THEME
   --------------------------------------------------------

   PushTheme()


   --------------------------------------------------------
   -- WINDOW SIZE
   --------------------------------------------------------

   reaper.ImGui_SetNextWindowSize(
	  ctx,
	  950,
	  650,
	  reaper.ImGui_Cond_FirstUseEver()
   )


   --------------------------------------------------------
   -- BEGIN WINDOW
   --------------------------------------------------------

   local visible,
	  open =
	  reaper.ImGui_Begin(
		 ctx,
		 SCRIPT_NAME,
		 true
	  )


   if visible then

	  ----------------------------------------------------
	  -- SEARCH
	  ----------------------------------------------------

	  local width = reaper.ImGui_GetContentRegionAvail(ctx)
	  -- reaper.ImGui_SetNextItemWidth(ctx, width - 220)
	  reaper.ImGui_SetNextItemWidth(ctx, width)

	  local changed
	  changed, filter_text = reaper.ImGui_InputTextWithHint(ctx, "##search", "Search plugins...", filter_text)

	  ----------------------------------------------------
	  -- SCAN BUTTON
	  ----------------------------------------------------

	  -- reaper.ImGui_SameLine(ctx)

	  -- if scanning then
	  --    if reaper.ImGui_Button(ctx, "STOP SCAN", 200, 0) then
	  -- 	  StopScan()
	  --    end
	  -- else
	  --    if reaper.ImGui_Button(ctx, "GENERATE PREVIEWS", 200, 0) then
	  -- 	  StartScan()
	  --     end
	  -- end

	  ----------------------------------------------------
	  -- PLUGIN TYPES AND CATEGORIES
	  ----------------------------------------------------

	  reaper.ImGui_Separator(ctx)
	  -- reaper.ImGui_Text(ctx, "Generate thumbnails for:")

	  for index, value in ipairs(plugin_types_ordered) do
		 TypeCheckbox(value, value)
		 if index ~= #plugin_types_ordered then reaper.ImGui_SameLine(ctx) end
	  end

	  for index, value in ipairs(plugin_categories_ordered) do
		 CategoryCheckbox(value, value)
		 if index ~= #plugin_categories_ordered then reaper.ImGui_SameLine(ctx) end
	  end

	  ----------------------------------------------------
	  -- STATUS
	  ----------------------------------------------------

	  -- reaper.ImGui_Separator(ctx)

	  -- if scanning then
	  --    local percent = 0

	  --    if scan_total > 0 then
	  -- 	  percent = scan_done / scan_total
	  --    end

	  --    reaper.ImGui_Text(ctx, string.format("Scanning: %d / %d", scan_done, scan_total))
	  --    reaper.ImGui_ProgressBar(ctx, percent, -1, 20)

	  --    if scan_index <= #plugins then
	  -- 	  reaper.ImGui_Text(ctx, "Current: " .. tostring(plugins[scan_index]))
	  --    end

	  -- else
	  --    reaper.ImGui_Text(ctx, string.format("%d plugins available", #plugins))
	  -- end


	  ----------------------------------------------------
	  -- REFRESH BUTTON
	  ----------------------------------------------------

	  -- reaper.ImGui_Separator(ctx)

	  -- if reaper.ImGui_Button(ctx, "REFRESH", 120, 0) then
	  --    RefreshPluginDatabase()
	  --    image_cache = {}
	  -- end

	  -- reaper.ImGui_SameLine(ctx)

	  -- if reaper.ImGui_Button(
	  --     ctx,
	  --     "RELOAD IMAGES",
	  --     150,
	  --     0
	  -- ) then
	  --    image_cache = {}
	  -- end

	  -- reaper.ImGui_SameLine(ctx)
	  -- if reaper.ImGui_Button(ctx, "Remove orphan thumbnails", 220, 0) then
	  --     RemoveOrphanThumbnails()
	  -- end

	  ----------------------------------------------------
	  -- GRID
	  ----------------------------------------------------

	  reaper.ImGui_Separator(ctx)

	  local child_visible = reaper.ImGui_BeginChild(ctx, "PluginGrid", 0, 0)
	  if child_visible then

		 ------------------------------------------------
		 -- Available width
		 ------------------------------------------------

		 local available = reaper.ImGui_GetContentRegionAvail(ctx)

		 ------------------------------------------------
		 -- Number of columns
		 ------------------------------------------------

		 local columns = math.max(1, math.floor(available / (ITEM_WIDTH + 20)))

		 ------------------------------------------------
		 -- BEGIN TABLE
		 ------------------------------------------------

		 local table_visible = reaper.ImGui_BeginTable(ctx, "PluginTable", columns)
		 if table_visible then

			------------------------------------------------
			-- PLUGIN LOOP
			------------------------------------------------

			for _, name in ipairs(plugins) do

			   local lower_name = name:lower()
			   local lower_filter = filter_text:lower()

			   local match = filter_text == "" or lower_name:find(lower_filter, 1, true)

			   if match then

				  ------------------------------------------------
				  -- NEXT COLUMN
				  ------------------------------------------------

				  reaper.ImGui_TableNextColumn(ctx)

				  ------------------------------------------------
				  -- UNIQUE ID
				  ------------------------------------------------

				  reaper.ImGui_PushID(ctx, name)

				  ------------------------------------------------
				  -- IMAGE
				  ------------------------------------------------

				  local img = GetImage(name)

				  local clicked = false

				  if img then
					 clicked = DrawThumbnail(name, img)

					 reaper.ImGui_Spacing(ctx)

					 -- -- Edit controls for existing thumbnail
					 -- if reaper.ImGui_Button(ctx, "Replace", math.floor(ITEM_WIDTH/2) - 4, 20) then
					 --      local retval, sel = reaper.GetUserFileNameForRead("", "Select image to replace thumbnail", "")
					 --      if sel and sel ~= "" then
					 --          local src = sel
					 --          local dest = GetThumbnailPath(name)
					 --          local ok = pcall(function()
					 --              local fr = io.open(src, "rb")
					 --              if fr then
					 --                  local data = fr:read("*a")
					 --                  fr:close()
					 --                  local fw = io.open(dest, "wb")
					 --                  if fw then fw:write(data) fw:close() end
					 --              end
					 --          end)
					 --          if ok then
					 --              image_cache[name] = nil
					 --          else
					 --              reaper.ShowMessageBox("Failed to replace thumbnail.", SCRIPT_NAME, 0)
					 --          end
					 --      end
					 --  end

					 -- reaper.ImGui_SameLine(ctx)
					 -- if reaper.ImGui_Button(ctx, "Clear", math.ceil(ITEM_WIDTH/2) - 4, 20) then
					 --      local dest = GetThumbnailPath(name)
					 --      local ok = pcall(function()
					 --          os.remove(dest)
					 --      end)
					 --      if ok then
					 --          image_cache[name] = nil
					 --      else
					 --          reaper.ShowMessageBox("Failed to remove thumbnail.", SCRIPT_NAME, 0)
					 --      end
					 --  end

				  else

					 if reaper.ImGui_Button(ctx, "NO PREVIEW", ITEM_WIDTH, ITEM_HEIGHT) then
						clicked = true
					 end

					 reaper.ImGui_Spacing(ctx)

					 -- small action buttons: Load Image and Skip
					 if reaper.ImGui_Button(ctx, "Load Image", math.floor(ITEM_WIDTH/2) - 4, 20) then
						local retval, sel = reaper.GetUserFileNameForRead("", "Select image to load", "")
						if sel and sel ~= "" then
						   local src = sel
						   local dest = GetThumbnailPath(name)
						   local ok = pcall(function()
								 local fr = io.open(src, "rb")
								 if fr then
									local data = fr:read("*a")
									fr:close()
									local fw = io.open(dest, "wb")
									if fw then fw:write(data) fw:close() end
								 end
						   end)
						   if ok then
							  image_cache[name] = nil
							  UnmarkSkip(name)
						   else
							  reaper.ShowMessageBox("Failed to copy image.", SCRIPT_NAME, 0)
						   end
						end
					 end

					 reaper.ImGui_SameLine(ctx)
					 -- show skipped state
					 if skip_map[name] then
						-- red filled button indicating skipped
						reaper.ImGui_PushStyleColor(ctx, reaper.ImGui_Col_Button(), 0xAAFF5555)
						reaper.ImGui_PushStyleColor(ctx, reaper.ImGui_Col_ButtonActive(), 0xCCFF7777)
						if reaper.ImGui_Button(ctx, "Skipped", math.ceil(ITEM_WIDTH/2) - 4, 20) then
						   -- clicking toggles unskip
						   UnmarkSkip(name)
						end
						reaper.ImGui_PopStyleColor(ctx)
						reaper.ImGui_PopStyleColor(ctx)
					 else
						if reaper.ImGui_Button(ctx, "Skip", math.ceil(ITEM_WIDTH/2) - 4, 20) then
						   MarkSkip(name)
						end
					 end
				  end

				  ------------------------------------------------
				  -- CLICK
				  ------------------------------------------------

				  if clicked then
					 AddPlugin(name)
				  end

				  ------------------------------------------------
				  -- NAME
				  ------------------------------------------------

				  reaper.ImGui_TextWrapped(ctx, CleanName(name))

				  ------------------------------------------------
				  -- TYPE
				  ------------------------------------------------

				  reaper.ImGui_TextDisabled(ctx, GetPluginType(name) or "")
				  reaper.ImGui_Spacing(ctx)

				  ------------------------------------------------
				  -- POP ID
				  ------------------------------------------------

				  reaper.ImGui_PopID(ctx)
			   end
			end

			------------------------------------------------
			-- IMPORTANT:
			-- ALWAYS END TABLE
			------------------------------------------------

			reaper.ImGui_EndTable(ctx)
		 end

		 ------------------------------------------------
		 -- END CHILD
		 ------------------------------------------------

		 reaper.ImGui_EndChild(ctx)
	  end

	  ----------------------------------------------------
	  -- END WINDOW
	  ----------------------------------------------------

	  reaper.ImGui_End(ctx)
   end


   --------------------------------------------------------
   -- POP THEME
   --------------------------------------------------------

   PopTheme()

   --------------------------------------------------------
   -- CONTINUE
   --------------------------------------------------------

   if open then
	  reaper.defer(Loop)
   else
	  StopScan()

	  ----------------------------------------------------
	  -- DO NOT call ImGui_DestroyContext()
	  ----------------------------------------------------

   end

end


------------------------------------------------------------
-- INITIALIZE
------------------------------------------------------------

RemoveOldScannerTracks()
RefreshPluginDatabase()

------------------------------------------------------------
-- START
------------------------------------------------------------

reaper.defer(Loop)
