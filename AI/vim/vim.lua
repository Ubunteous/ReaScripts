-- vim_mode_nowindow.lua
-- Vim-style temporary modes for REAPER, with NO popup window.
-- Requires the js_ReaScriptAPI extension (ReaPack -> ReaTeam Extensions).
--
-- Usage from a binding script:
--   local vim = dofile(script_dir .. "vim_mode_nowindow.lua")
--   vim.run({
--     A = { name = "Go to start", action = 40042 },
--     B = { name = "Log something", action = function() ... end },
--     g = { name = "Go to...", action = {            -- nested mode
--       t = { name = "Next track", action = 40285 },
--     }},
--   }, { title = "d" })
--
-- Entry formats (all equivalent):
--   { name = "Foo", action = X }
--   { "Foo", X }
--   X                      (unnamed; a name is generated for the help list)
--
-- Action X can be:
--   function -> called | number -> command ID | string -> named command ("_RS...", "_SWS...")
--   table    -> nested mode (same format as the top-level table)
--
-- Keys:
--   "a" / "A" / "1"     letters (case sensitive: "A" = Shift+a) and digits
--   ";" "=" "," "-" "." "/" "`" "[" "\\" "]" "'"   unshifted punctuation (US layout)
--   "Left","Right","Up","Down","Home","End","Delete","Enter","Space","Tab","Backspace"
--   a number            raw Windows virtual-key code (works on macOS/Linux too), any shift state
--
-- Built-in keys while a mode is active:
--   Esc, Ctrl+g   cancel the mode
--   ?             pause the timeout and toggle a list of every shortcut and its name
--   anything else not mapped cancels the mode (the key is swallowed)
--
-- Options (second argument of run):
--   title    string   label used in the hint/help (default "mode")
--   timeout  number   seconds before the mode cancels itself (default 5, 0 = never)
--   hint     bool     show a compact key list tooltip right away (default false)
--   toolbar  bool     light up the script's toolbar button during the mode (default true)
--   help_vk / help_shift   key used for help (default 191 + shift = "?" on a US layout)

local M = {}

local NAMED_VK = {
  Esc = 27, Enter = 13, Space = 32, Tab = 9, Backspace = 8,
  Left = 37, Up = 38, Right = 39, Down = 40,
  Home = 36, End = 35, Delete = 46,
}

local PUNCT_VK = {
  [";"] = 186, ["="] = 187, [","] = 188, ["-"] = 189, ["."] = 190,
  ["/"] = 191, ["`"] = 192, ["["] = 219, ["\\"] = 220, ["]"] = 221, ["'"] = 222,
}

-- Modifier / lock / mouse keys that should never count as "the next key"
local IGNORED_VK = {}
for _, vk in ipairs({ 1, 2, 4, 5, 6, 16, 17, 18, 20, 91, 92, 144, 145, 160, 161, 162, 163, 164, 165 }) do
  IGNORED_VK[vk] = true
end

local VK_SHIFT = 16
local VK_ESC = 27
local VK_G = 71
local IS_MAC = (reaper.GetOS() or ""):find("OSX") ~= nil or (reaper.GetOS() or ""):find("macOS") ~= nil

-- Returns vk, shift ("any" | true | false) or nil
local function parse_key(k)
  if type(k) == "number" then return k, "any" end
  if type(k) ~= "string" then return nil end
  if NAMED_VK[k] then return NAMED_VK[k], "any" end
  if PUNCT_VK[k] then return PUNCT_VK[k], false end
  if #k == 1 then
    local b = k:byte()
    if b >= 97 and b <= 122 then return b - 32, false end   -- a-z
    if b >= 65 and b <= 90  then return b, true end         -- A-Z (shift)
    if b >= 48 and b <= 57  then return b, false end        -- 0-9
  end
  return nil
end

-- Accepts { name=, action= } | { "name", action } | bare action. Returns name, action.
local function normalize(v)
  if type(v) == "table" then
    if v.action ~= nil or v.name ~= nil then
      return v.name, v.action
    elseif type(v[1]) == "string" and v[2] ~= nil then
      return v[1], v[2]
    end
  end
  return nil, v
end

local function default_name(action)
  local t = type(action)
  if t == "number" then return "action " .. action end
  if t == "string" then return action end
  if t == "table" then return "(submode)" end
  return "(function)"
end

local function run_action(a)
  local t = type(a)
  if t == "function" then
    a()
  elseif t == "number" then
    reaper.Main_OnCommand(a, 0)
  elseif t == "string" then
    local id = reaper.NamedCommandLookup(a)
    if id ~= 0 then reaper.Main_OnCommand(id, 0) end
  end
end

--- Enter a temporary mode.
function M.run(actions, opts)
  opts = opts or {}
  local title      = opts.title or "mode"
  local timeout    = opts.timeout or 5
  local show_hint  = opts.hint == true
  local toolbar    = opts.toolbar ~= false
  local help_vk    = opts.help_vk or 191
  local help_shift = opts.help_shift
  if help_shift == nil then help_shift = true end

  if not (reaper.JS_VKeys_GetState and reaper.JS_VKeys_Intercept) then
    reaper.ShowMessageBox(
      "This script needs the js_ReaScriptAPI extension (v1.3 or newer).\n" ..
      "Install it via ReaPack: ReaTeam Extensions > js_ReaScriptAPI.",
      "vim_mode_nowindow", 0)
    return
  end

  if reaper.set_action_options then reaper.set_action_options(1) end

  -- Build lookup table and display lists
  local map, entries = {}, {}
  for k, v in pairs(actions) do
    local vk, shift = parse_key(k)
    if vk then
      local name, action = normalize(v)
      local entry = {
        label  = tostring(k),
        name   = name or default_name(action),
        action = action,
        is_sub = type(action) == "table",
      }
      if shift == "any" then
        map[vk * 2] = entry
        map[vk * 2 + 1] = entry
      else
        map[vk * 2 + (shift and 1 or 0)] = entry
      end
      entries[#entries + 1] = entry
    end
  end
  table.sort(entries, function(a, b) return a.label < b.label end)

  local labels = {}
  local lines = { "-- " .. title .. " --" }
  for _, e in ipairs(entries) do
    labels[#labels + 1] = e.label
    lines[#lines + 1] = e.label .. "   " .. e.name .. (e.is_sub and "  ..." or "")
  end
  lines[#lines + 1] = "Esc / Ctrl+g: cancel"
  local compact_text = "-- " .. title .. " --   " .. table.concat(labels, " ")
  local help_text = table.concat(lines, "\n")

  -- Toolbar button state (lights up while in the mode)
  local _, _, sec, cmd = reaper.get_action_context()
  local function set_toggle(on)
    if toolbar and cmd and cmd ~= 0 then
      reaper.SetToggleCommandState(sec, cmd, on and 1 or 0)
      reaper.RefreshToolbar2(sec, cmd)
    end
  end

  local active = true
  local tip_shown = false
  local function clear_tip()
    if tip_shown then
      reaper.TrackCtl_SetToolTip("", 0, 0, false)
      tip_shown = false
    end
  end
  -- keep_ui = true when handing over to a nested mode, so the tooltip/toolbar don't flicker
  local function cleanup(keep_ui)
    if not active then return end
    active = false
    reaper.JS_VKeys_Intercept(-1, -1)          -- release all keys
    if not keep_ui then
      clear_tip()
      set_toggle(false)
    end
  end
  reaper.atexit(cleanup)

  -- Block every key from reaching REAPER while the mode is active
  reaper.JS_VKeys_Intercept(-1, 1)
  set_toggle(true)

  local t_start = reaper.time_precise()
  local last = t_start
  local paused = opts.paused == true              -- set once "?" has been pressed (inherited by nested modes)
  local help_visible = opts.help_visible == true  -- nested modes keep showing help if the parent was

  -- Snapshot of keys already down (the trigger key is probably still held)
  local prev = {}
  do
    local st = reaper.JS_VKeys_GetState(t_start)
    for vk = 1, 255 do prev[vk] = st:byte(vk) ~= 0 end
  end

  local function loop()
    if not active then return end
    local now = reaper.time_precise()

    if not paused and timeout > 0 and now - t_start > timeout then cleanup() return end

    -- Keys currently down or pressed since the previous frame
    local st = reaper.JS_VKeys_GetState(last - 0.02)
    last = now

    -- Modifiers: the key-state array may only report keys pressed recently, so a Shift that
    -- was already held is read from the physical modifier state instead (and both are combined).
    local mods = reaper.JS_Mouse_GetState and reaper.JS_Mouse_GetState(255) or 0
    local shift = (mods & 8) ~= 0
      or st:byte(VK_SHIFT) ~= 0 or st:byte(160) ~= 0 or st:byte(161) ~= 0
    local ctrl  = (mods & 4) ~= 0 or (IS_MAC and (mods & 32) ~= 0)
      or st:byte(17) ~= 0 or st:byte(162) ~= 0 or st:byte(163) ~= 0

    local pressed
    for vk = 1, 255 do
      local down = st:byte(vk) ~= 0
	  -- not prev[vk] does not play well with tap mods
	  if down and not prev[vk] and not IGNORED_VK[vk] and not pressed then
		 pressed = vk
      end
	  prev[vk] = down
    end

    -- Ignore the first ~100 ms so the trigger key's own repeat can't leak in
	if pressed and now - t_start > 0.1 then
	   if pressed == VK_ESC or (ctrl and pressed == VK_G) then
		  cleanup()                              -- interrupt
		  return
      elseif pressed == 63 then -- "?" -- pressed == help_vk and shift == help_shift then
		 paused = true                          -- stop the timeout
	  help_visible = not help_visible
	  if not help_visible then clear_tip() end
      else
        local entry = map[pressed * 2 + (shift and 1 or 0)]
        cleanup(entry ~= nil and entry.is_sub)  -- release keys BEFORE running the action
        if entry then
          if entry.is_sub then
            -- Nested mode: the help tooltip (and paused timeout) carry over and the
            -- tooltip is replaced by the nested mode's own key list on its first frame.
            M.run(entry.action, {
              title = title .. " " .. entry.label, timeout = timeout, hint = show_hint,
              toolbar = toolbar, help_vk = help_vk, help_shift = help_shift,
              paused = paused, help_visible = help_visible,
            })
          elseif entry.action ~= nil then
            run_action(entry.action)
          end
        end
        return
      end
    end

    if help_visible or show_hint then
      local mx, my = reaper.GetMousePosition()
      reaper.TrackCtl_SetToolTip(help_visible and help_text or compact_text, mx + 14, my + 14, true)
      tip_shown = true
    end

    reaper.defer(loop)
  end

  loop()
end

return M
