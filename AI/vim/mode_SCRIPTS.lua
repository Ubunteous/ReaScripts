local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  ["Shift 1"] = {
		 name = "Script: mpl_Monitor selected track with track 1.lua",
		 action = "_RSef828d60e40a951ae6a85d554baa22eb378c6550",
	  },
	  ["&"] = {
		 name = "Script: mpl_Monitor selected track with track 1.lua",
		 action = "_RSef828d60e40a951ae6a85d554baa22eb378c6550",
	  },
	  a = {
		 name = "Script: Reaticulate_Main.lua",
		 action = "_RSbe259504561f6a52557d2d1c64e52ef13527bf17",
	  },
	  b = {
		 name = "Script: Visual_FX_Browser.lua",
		 action = "_RS05aa1a5a73e19d70131a7acface21c6fbe2f3de9",
	  },
	  c = {
		 name = "ReaScript: Show ReaScript console",
		 action = 42663,
	  },
	  f = {
		 name = "FX Devices",
		 action = "_RS540c9c802c39bc04f23c5f607637ab71788503db",
	  },
	  g = {
		 name = "Script: daniellumertz_ReaGoTo.lua",
		 action = "_RS2d017b4e4974b8156553c3c31ba1ae52ceed21d1",
	  },
	  h = {
		 name = "Script: daniellumertz_Layers.lua",
		 action = "_RSb0597cd8fc77bc01db3235d51864073b87415227",
	  },
	  i = {
		 name = "Script: daniellumertz_Alternator.lua",
		 action = "_RSab29542ccd11a958e7c127b67c8cd591c8567ca0",
	  },
	  j = {
		 name = "Script: DanielLumertz_MIDI Toolkit.lua",
		 action = "_RSd0dbd807534419ec661519923157cd489833df05",
	  },
	  k = {
		 name = "Script: mpl_Keyboard Shortcuts Visualizer.lua",
		 action = "_RS14767c6f6be29295da5ff4c33ba8f99690bc9d8f",
	  },
	  l = {
		 name = "Script: Lokasenna_Show only specified tracks.lua",
		 action = "_RS93dac004f186ce8bc96864970e91375cbe9b146c",
	  },
	  m = {
		 name = "Script: cool_MK Slicer.lua",
		 action = "_RS9046b9e404c280177dd4309db8cca88a6fac66ef",
	  },
	  ["Ctrl M"] = {
		 name = "Script: MK Slicer (80icio MOD).lua",
		 action = "_RSb35b707915b6970bd4d4559e3cb2f4af7b029675",
	  },
	  n = {
		 name = "Script: amagalma_gianfini_ReaNamer (track-item-region-marker renaming utility).lua",
		 action = "_RS7e31552116b8976d3fb79ccc8c49e7faf5b61391",
	  },
	  o = {
		 name = "Script: amagalma_ReaNoir track-item-take coloring utility.lua",
		 action = "_RS3b8d8b2140a32d0bfaa6eda3bd21b06d0b7b215b",
	  },
	  p = {
		 name = "Script: Sexan_ParaNormal_FX_Router.lua",
		 action = "_RS4466532563f07c099f8ec22b9b79e819e0d3f3d4",
	  },
	  r = {
		 name = "ReaPack: Browse packages...",
		 action = "_REAPACK_BROWSE",
	  },
	  s = {
		 name = "Script: ArthurMcArthur_McSequencer.lua",
		 action = "_RSd3d7da049cdaf36646c7efdbec7cb80fdd31be4d",
	  },
	  t = {
		 name = "Script: Advanced Tempo Tool.lua",
		 action = "_RS1ea2604cbcdb9f8e59979ce90933d518875a4a8f",
	  },
	  v = {
		 name = "Script: Cycle unselected folders visibility.lua",
		 action = "_RS1256477e4721a6f60170bf0d0de35a1b74b1223e",
	  },
	  y = {
		 name = "Script: Lokasenna_Radial Menu - Open menu 21 - mine.lua",
		 action = "_RSf88bcf7ec5d20c32094208464d909550f99704c6",
	  },
	  z = {
		 name = "Script: amagalma_Smart contextual zoom.lua",
		 action = "_RS7874bd606e8aa12d2de9547f9b4b41808edfd5b8",
	  },
})
