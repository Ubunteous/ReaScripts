local script_dir = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local vim = dofile(script_dir .. "vim.lua")

vim.run({
	  a = {
		 action = "_RS538ae681a000815a8dc76c65f0c1d9ef2f99d9c3",
		 name = "Automation",
	  },
	  c = {
		 action = "_RS47187b332cb82933516ab0fbea9e8cfff35ec15d",
		 name = "Scripts",
	  },
	  f = {
		 action = "_RSe33d78a9ca233795c2f77b3c4f0b4c6ceb7cda95",
		 name = "FX",
	  },
	  h = {
		 action = "_RS71c587bf4fd6e958ed90cdcbb85fa0a7a8b0ff35",
		 name = "Core Plugins",
	  },
	  k = {
		 action = "_RS60e2c0c757b119e8328f83b6ba962cb4ba20ae85",
		 name = "Insert",
	  },
	  l = {
		 action = "_RS027ee598ef7c998b0da79512ee83f11e0f51dd79",
		 name = "Item",
	  },
	  m = {
		 action = "_RS67e2db3308297af1a49a5b578af55eb2983c0e8d",
		 name = "Marker",
	  },
	  o = {
		 action = "_RSe7897085e8f25fc326160f0b51b871bc35721560",
		 name = "Options",
	  },
	  r = {
		 action = "_RS2834d9b3ed47d06d697a1ecc1ee98832af9a4b93",
		 name = "Recording",
	  },
	  s = {
		 action = "_RS298ae31d33f4468d9acdb85db33526f4839a2271",
		 name = "Select",
	  },
	  t = {
		 action = "_RS7b9cbccaac0b444058c56371dea9c30b0b65171d",
		 name = "Script: souk21_sequences_TRACK.lua",
	  },
	  z = {
		 action = "_RS4ebd673ca6f706df82a7026731ba730914cac4ee",
		 name = "Zoom",
	  },
	  ["="] = {
		 action = "_RS93b1318b3a67990de3d70b0ac9c7618dbbbe16f2",
		 name = "Recall",
	  },
})
