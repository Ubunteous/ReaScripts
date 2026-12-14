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

local function CleanName(name)
   name = tostring(name or "")

   name = name:gsub("^[ACLiPSTV23]+:%s*", "") -- type
   name = name:gsub("%b[]", "") -- brackets
   name = name:gsub(" %(.*", "") -- vendor

   if name == "" then
	  name = "Unknown Plugin"
   end

   return name
end

local function make_fx_inserts(plugin_names)
   -- Format for fx entries: "{PLUGIN-FORMAT: NAME (VENDOR)}"
	  local fx = {}
	  for _, name in pairs(plugin_names) do
		 fx[CleanName(name)] = function() add_fx_to_selected_tracks(name) end
	  end
	  return fx
end

local completions = {
   ["Advanced synth"] = make_fx_inserts({
		 "CLAPi: ACE (u-he)",
		 "CLAPi: FilterscapeVA (u-he)",
		 "CLAPi: Zebra2 (u-he)",
		 "CLAPi: Zebra3 (u-he)",
		 "CLAPi: ZebraHZ (u-he)",
		 "CLAPi: Zebralette (u-he)",
		 "CLAPi: Zebralette3 (u-he)",
		 "VSTi: The Mangle (Sound Guru)",
   }),

   ["Analog synth"] = make_fx_inserts({
		 "CLAPi: Diva (u-he)",
		 "CLAPi: OB-Xf (Surge Synth Team)",
		 "CLAPi: Repro-1 (u-he)",
		 "CLAPi: Repro-5 (u-he)",
		 "CLAPi: TAL BassLine 101 (TAL-Togu Audio Line)",
		 "CLAPi: TAL U-No-LX-V2 (TAL-Togu Audio Line)",
		 "CLAPi: TAL-J-8 (TAL-Togu Audio Line)",
		 "CLAPi: TAL-J8X (TAL-Togu Audio Line)",
		 "CLAPi: TAL-Pha (TAL-Togu Audio Line)",
		 "VST3i: Obsession (Synapse Audio)",
		 "VST3i: The Legend (Synapse Audio)",
   }),

   Analysis = make_fx_inserts({
		 "VST3: TDR Prism (Tokyo Dawn Labs)",
		 "VST3: TrackControl (DMGAudio)",
		 "VST3: VUMTdeluxe (Klanghelm)",
		 "VST3: Youlean Loudness Meter 2 (Youlean) (24ch)",
   }),

   Compressor = make_fx_inserts({
		 "CLAP: Presswerk (u-he)",
		 "LV2: Couture (Auburn Sounds)",
		 "LV2: Lens (Auburn Sounds)",
		 "VST3: DC8C3 (Klanghelm)",
		 "VST3: Lens (Auburn Sounds)",
		 "VST3: MJUC (Klanghelm)",
		 "VST3: Presswerk (u-he)",
		 "VST3: TDR Kotelnikov GE (Tokyo Dawn Labs)",
		 "VST3: TDR Molot GE (Tokyo Dawn Labs)",
		 "VST3: TrackComp (DMGAudio)",
   }),

   Creative = make_fx_inserts({
		 "CLAP: Filterscape (u-he)",
		 "VST3: SDRR2 (Klanghelm)",
		 "VST3: ScalerAudio 2 (Plugin Boutique)",
		 "VST3: ValhallaSpaceModulator (Valhalla DSP, LLC)",
		 "VST3: apShaper (apulSoft)",
		 "VST3: apUnmask (apulSoft)",
		 "VST3i: Harmony Bloom (Mario Nieto)",
		 "VSTi: Scaler 2 (Plugin Boutique)",
   }),

   Delay = make_fx_inserts({
		 "CLAP: MFM2 (u-he)",
		 "CLAP: Uhbik Delay (u-he)",
		 "VST3: TENS (Klanghelm)",
		 "VST3: ValhallaDelay (Valhalla DSP, LLC)",
   }),

   EQ = make_fx_inserts({
		 "CLAP: FilterscapeQ6 (u-he)",
		 "JS: ReEQ2 - Parametric Graphic Equalizer",
		 "VST3: apQualizr2 (apulSoft)",
		 "VST3: EQuilibrium (DMGAudio)",
		 "VST3: TDR Nova GE (Tokyo Dawn Labs)",
		 "VST3: TDR SlickEQ M (Tokyo Dawn Labs)",
		 "VST3: TDR VOS SlickEQ GE (Tokyo Dawn Labs)",
   }),

   ["FM Synth"] = make_fx_inserts({
		 "CLAPi: Bazille (u-he)",
		 "CLAPi: chipsynth OPMZ (Plogue Art et Technologie, Inc)",
		 "CLAPi: chipsynth OPS7 (Plogue Art et Technologie, Inc)",
   }),

   Limit = make_fx_inserts({
		 "LV2: Renegate (Auburn Sounds)",
		 "VST3: Limitless (DMGAudio)",
		 "VST3: Multiplicity (DMGAudio)",
		 "VST3: TB_Barricade_v4 (ToneBoosters)",
		 "VST3: TDR Limiter 6 GE (Tokyo Dawn Labs)",
		 "VST3: TrackLimit (DMGAudio)",
		 "VST3: TrackDS (DMGAudio)",
		 "VST3: TrackGate (DMGAudio)",
		 "VST: TDR Limiter 6 GE (Tokyo Dawn Labs)",
   }),

   Reverb = make_fx_inserts({
		 "CLAP: Uhbik Ambience (u-he)",
		 "LV2: Selene (Auburn Sounds)",
		 "VST3: apVerb (apulSoft)",
		 "VST3: ValhallaFreqEcho (Valhalla DSP, LLC)",
		 "VST3: ValhallaFutureVerb (Valhalla DSP, LLC)",
		 "VST3: ValhallaRoom (Valhalla DSP, LLC)",
		 "VST3: ValhallaShimmer (Valhalla DSP, LLC)",
		 "VST3: ValhallaVintageVerb (Valhalla DSP, LLC)",
   }),

   Samplers = make_fx_inserts({
		 "CLAPi: chipsynth SFC (Plogue Art et Technologie, Inc)",
		 "CLAPi: sforzando (Plogue Art et Technologie, Inc)",
		 "CLAPi: TAL Sampler (TAL-Togu Audio Line)",
		 "CLAPi: TAL-Drum (TAL-Togu Audio Line)",
		 "VST3i: TX16Wx (CWITEC) (2->24ch)",
		 "VSTi: SINE Player (Orchestral Tools) (32 out)",
   }),

   Uhbik = (function()
		 local fx = {}
		 for _, name in ipairs({"Ambience", "Compressor", "Delay", "EQ", "Flanger",
								"Grainshift", "Phaser", "Runciter", "Shifter", "Tremolo"}) do
			fx[name] = function() add_fx_to_selected_tracks("CLAP: Uhbik "..name.." (u-he)") end
		 end
		 return fx
   end)(),

   ["Wavetable synth"] = make_fx_inserts({
		 "CLAPi: Hive (u-he)",
		 "VST3i: DUNE 3 (Synapse Audio)",
		 "VST3i: Serum 2 (Xfer Records)",
   }),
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
