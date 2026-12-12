function GetActionsWithShortcut()
   local i, t = 0, {}

   -- 0 - Main
   -- 100 - Main (alt recording)
   -- 32060 - MIDI Editor
   -- 32061 - MIDI Event List Editor
   -- 32062 - MIDI Inline Editor
   -- 32063 - Media Explorer
   local section = 0

   while true do
	  local cmdID, cmdName = reaper.kbd_enumerateActions(section, i)
	  i = i + 1

	  if cmdID == 0 then
		 break
	  end

	  local nbShortcuts = reaper.CountActionShortcuts(section, cmdID)
	  if nbShortcuts > 0 then
		 if nbShortcuts > 1 then t[#t+1] = "\n===" end
		 for shortcutIndex = 0, nbShortcuts-1 do
			_, description = reaper.GetActionShortcutDesc(section, cmdID, shortcutIndex)
			t[#t+1] = string.format("%s: %s [ID: %s]", description, cmdName, cmdID)
		 end
		 if nbShortcuts > 1 then t[#t+1] = "===\n" end
	  end
   end
   return t
end

function DumpToFile(data)
   local outputPath = os.getenv("HOME").."/Desktop/output.txt"
   local file = io.open(outputPath, "w")

   if file then
	  file:write(table.concat(data, "\n"))
	  file:close()
	  reaper.ShowConsoleMsg("File written to "..outputPath)
   else
	  reaper.ShowConsoleMsg("Failed to open file.")
   end
end

DumpToFile(GetActionsWithShortcut())
