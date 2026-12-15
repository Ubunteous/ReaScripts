-- vim_mode_nowindow.lua
-- Vim-style temporary modes for REAPER, with NO popup window.
-- Requires the js_ReaScriptAPI extension (ReaPack -> ReaTeam Extensions).
--
-- Works with keyboards/remappers that use tap-hold keys (kanata, QMK, KMonad...).
-- Those emit a key press + release within a millisecond or two, often long after the
-- physical press, so the script reads key *down events* (JS_VKeys_GetDown) instead of
-- sampling the current key state once per frame.
--
-- Usage from a binding script:
--   local vim = dofile(script_dir .. "vim_mode_nowindow.lua")
--   vim.run({
--     ["a"]       = { name = "Go to start", action = 40042 },
--     ["C-m"]     = { name = "Next track",  action = 40285 },
--     ["S-n"]     = { name = "Prev track",  action = 40286 },
--     ["M-f"]     = { name = "Log",         action = function() ... end },
--     ["C-x r b"] = { name = "Jump",        action = 40042 },   -- key sequence
--     ["C-x C-r b"] = { name = "Jump 2",    action = 40043 },   -- key sequence
--     ["g"]       = { name = "Go to...", action = {   -- explicit nested mode
--       ["t"] = { name = "Next track", action = 40285 },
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
-- Keys use Emacs notation: zero or more modifier prefixes followed by a base key.
--   Modifiers:  C- = Ctrl     S- = Shift     M- = Meta (Alt)     s- = Super (Windows key)
--               A- is accepted as another spelling of M-.   Order does not matter ("C-S-e" = "S-C-e").
--   Modifiers must match EXACTLY: "a" fires only with no modifier held, "C-a" only with
--   Ctrl alone, "C-S-a" only with Ctrl+Shift.
--   Base keys:
--     a-z, 0-9                          letters are always lowercase: use "S-a", never "A"
--     ; = , - . / ` [ \ ] '             unshifted punctuation (US layout), e.g. "S-/" for "?"
--     RET SPC TAB ESC DEL               Emacs names (DEL = Backspace)
--     left right up down home end pageup pagedown insert delete backspace enter space
--     f1 ... f12                        (names are case-insensitive; <left> style is accepted too)
--   Examples:  "a"  "C-m"  "S-n"  "C-S-e"  "M-f"  "C-<left>"  "S-TAB"  "C--" (Ctrl+minus)
--   A bare number (e.g. 65) is a raw Windows virtual-key code and matches with ANY modifiers.
--
-- Key sequences: separate keys with spaces, as in Emacs.
--   "C-x r b"     Ctrl+x, then r, then b
--   "C-x C-r b"   Ctrl+x, then Ctrl+r, then b
--   Each step is matched exactly like a single key (so modifiers may be held or released
--   between steps). Sequences are turned into nested modes automatically: after "C-x" the
--   help/hint lists what can follow, the timeout restarts on every step, Esc / C-g cancels
--   at any point, and a key that doesn't continue the sequence cancels it.
--   Sequences sharing a prefix are merged ("C-x r b" and "C-x r n" share "C-x r"), and
--   they can be mixed freely with explicit nested tables ("C-x" = { ... }).
--   A prefix can't also be a command: if "C-x" is bound to an action, "C-x r b" is skipped.
--   Entries that can't be parsed, and conflicts, are reported in REAPER's console.
--
-- Built-in keys while a mode is active:
--   Esc, C-g      cancel the mode
--   ?  (S-/)      pause the timeout and toggle a list of every shortcut and its name
--   anything else not mapped cancels the mode (the key is swallowed)
--
-- Options (second argument of run):
--   title     string  label used in the hint/help (default "mode")
--   timeout   number  seconds before the mode cancels itself (default 5, 0 = never);
--                     restarts after each key of a sequence
--   hint      bool    show a compact key list tooltip right away (default false)
--   toolbar   bool    light up the script's toolbar button during the mode (default true)
--   grace     number  seconds after start during which key events are ignored, so the
--                     trigger key can't leak in (default 0.05; later steps of a sequence use 0)
--   colour    string|number  Catppuccin colour name (see CATPPUCCIN below) or a 0xRRGGBB integer
--                     used for the top bar while the mode waits for input (default "mauve";
--                     false disables). "color" is accepted as an alias.
--   theme_key string  REAPER theme colour key to change (default "col_tl_fg")
--   help_key  string  key that toggles the help list, Emacs notation (default "S-/").
--                     vk 63 is always accepted as help as well.

local M = {}

-- Modifier bits used throughout
local SHIFT, CTRL, ALT, SUPER = 1, 2, 4, 8

local MOD_PREFIX = { C = CTRL, S = SHIFT, M = ALT, A = ALT, s = SUPER }

local NAMED_VK = {
   esc = 27, escape = 27,
   ret = 13, enter = 13, ["return"] = 13,
   spc = 32, space = 32,
   tab = 9,
   del = 8, backspace = 8,          -- Emacs: DEL is the Backspace key
   delete = 46,                     -- forward delete
   left = 37, up = 38, right = 39, down = 40,
   home = 36, ["end"] = 35, pageup = 33, pagedown = 34, insert = 45,
}
for i = 1, 12 do NAMED_VK["f" .. i] = 111 + i end

local PUNCT_VK = {
   [";"] = 186, ["="] = 187, [","] = 188, ["-"] = 189, ["."] = 190,
   ["/"] = 191, ["`"] = 192, ["["] = 219, ["\\"] = 220, ["]"] = 221, ["'"] = 222,
}

-- Modifier / lock / mouse keys that should never count as "the next key"
local IGNORED_VK = {}
for _, vk in ipairs({ 1, 2, 4, 5, 6, 16, 17, 18, 20, 91, 92, 144, 145, 160, 161, 162, 163, 164, 165 }) do
   IGNORED_VK[vk] = true
end

-- Catppuccin (Macchiato) palette, as 0xRRGGBB integers
local CATPPUCCIN = {
   rosewater = 16047062,
   flamingo  = 15779526,
   pink      = 16104934,
   mauve     = 13017334,
   red       = 15566742,
   maroon    = 15636896,
   peach     = 16099711,   -- 0xF5A97F (the value in the original list, 1604011814, had a stray digit sequence)
   yellow    = 15651999,
   green     = 10934933,
   teal      = 9164234,
   sky       = 9557987,
   sapphire  = 8242404,
   blue      = 9088500,
   lavender  = 12041720,
   text      = 13292533,
}
M.colours = CATPPUCCIN

-- Name or 0xRRGGBB number -> colour in REAPER's native format, or nil.
-- SetThemeColor wants the native format (BGR on Windows), so plain 0xRRGGBB
-- integers must go through ColorToNative or red and blue end up swapped.
local function resolve_colour(c)
   if type(c) == "string" then c = CATPPUCCIN[c:lower()] end
   if type(c) ~= "number" or c < 0 or c > 0xFFFFFF then return nil end
   local r, g, b = (c >> 16) & 255, (c >> 8) & 255, c & 255
   return reaper.ColorToNative(r, g, b) | 0x1000000
end

local VK_ESC = 27
local VK_G = 71
local os_name = reaper.GetOS() or ""
local IS_MAC = os_name:find("OSX") ~= nil or os_name:find("macOS") ~= nil

-- How each modifier is detected: virtual-key codes + JS_Mouse_GetState bit mask.
-- (On macOS REAPER reports Cmd as bit 4 and the physical Ctrl key as bit 32, and both
--  count as Ctrl here, as before; there is no separate Super on macOS.)
local MODS = {
   { bit = SHIFT, vks = { 16, 160, 161 }, mouse = 8 },
   { bit = CTRL,  vks = { 17, 162, 163 }, mouse = IS_MAC and (4 | 32) or 4 },
   { bit = ALT,   vks = { 18, 164, 165 }, mouse = 16 },
   { bit = SUPER, vks = { 91, 92 },       mouse = IS_MAC and 0 or 32 },
}

local function any_vk(arr, vks)
   for _, vk in ipairs(vks) do
      if arr:byte(vk) ~= 0 then return true end
   end
   return false
end

-- Returns vk, modifier_mask  (mask is nil for "any modifiers"), or nil if unparseable.
-- Takes ONE key (no spaces); sequences are split before this is called.
local function parse_key(k)
   if type(k) == "number" then return k, nil end
   if type(k) ~= "string" or k == "" then return nil end

   local mask, s = 0, k
   while true do
      local p, rest = s:match("^([CSMAs])%-(.+)$")
      if not p then break end
      mask = mask | MOD_PREFIX[p]
      s = rest
   end

   local vk
   if #s == 1 then
      local b = s:byte()
      if b >= 97 and b <= 122 then vk = b - 32           -- a-z (uppercase is rejected on purpose)
      elseif b >= 48 and b <= 57 then vk = b             -- 0-9
      else vk = PUNCT_VK[s] end
   else
      local name = s:lower():gsub("^<(.*)>$", "%1")
      vk = NAMED_VK[name]
   end
   if not vk then return nil end
   return vk, mask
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

---------------------------------------------------------------------------------------
-- Key sequences: "C-x r b" -> nested modes
---------------------------------------------------------------------------------------

-- Splits "C-x r b" into { "C-x", "r", "b" }. Non-strings (raw vk numbers) stay single.
local function split_seq(k)
   if type(k) ~= "string" then return { k } end
   local t = {}
   for tok in k:gmatch("%S+") do t[#t + 1] = tok end
   return t
end

-- Canonical id of one key, so "C-S-x" and "S-C-x" are recognised as the same key.
local function canon(tok)
   local vk, mask = parse_key(tok)
   if not vk then return nil end
   return vk .. ":" .. (mask == nil and "any" or mask)
end

-- Turns a table that may contain space-separated sequences into an ordinary table of
-- nested modes (single keys only). Problems are appended to `problems` as strings.
local function expand(actions, problems)
   local function new_node() return { items = {}, byid = {} } end

   local function new_item(node, id, label)
      local item = { label = label }
      node.items[#node.items + 1] = item
      node.byid[id] = item
      return item
   end

   local fill

   local function add(node, tokens, i, v, fullkey)
      local tok = tokens[i]
      local id = canon(tok)
      if not id then
         problems[#problems + 1] = tostring(fullkey) .. "  (unrecognized key \"" .. tostring(tok) .. "\")"
         return
      end
      local item = node.byid[id]

      if i == #tokens then
         local name, action = normalize(v)
         if type(action) == "table" then
            -- explicit nested mode: merge into any prefix node already created
            if item and item.leaf then
               problems[#problems + 1] = tostring(fullkey) .. "  (already bound to an action)"
               return
            end
            item = item or new_item(node, id, tok)
            if name then item.name = name end
            item.child = item.child or new_node()
            fill(item.child, action)
         else
            if item then
               problems[#problems + 1] = tostring(fullkey) ..
                  (item.leaf and "  (duplicate key)" or "  (is also a prefix of a longer sequence)")
               return
            end
            item = new_item(node, id, tok)
            item.leaf, item.name, item.action = true, name, action
         end
      else
         if item and item.leaf then
            problems[#problems + 1] = tostring(fullkey) ..
               "  (\"" .. tostring(tok) .. "\" is already bound to an action, so it can't start a sequence)"
            return
         end
         item = item or new_item(node, id, tok)
         item.child = item.child or new_node()
         add(item.child, tokens, i + 1, v, fullkey)
      end
   end

   fill = function(node, tbl)
      local keys = {}
      for k in pairs(tbl) do keys[#keys + 1] = k end
      table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)   -- deterministic
      for _, k in ipairs(keys) do
         local tokens = split_seq(k)
         if #tokens == 0 then
            problems[#problems + 1] = "\"" .. tostring(k) .. "\"  (empty key)"
         else
            add(node, tokens, 1, tbl[k], k)
         end
      end
   end

   local function finalize(node)
      local out = {}
      for _, item in ipairs(node.items) do
         local action
         if item.child then
            action = finalize(item.child)
         else
            action = item.action
            if action == nil then action = function() end end
         end
         out[item.label] = { name = item.name, action = action }
      end
      return out
   end

   local root = new_node()
   fill(root, actions)
   return finalize(root)
end

--- Enter a temporary mode.
function M.run(actions, opts)
   opts = opts or {}
   local title     = opts.title or "mode"
   local timeout   = opts.timeout or 5
   local show_hint = opts.hint == true
   local toolbar   = opts.toolbar ~= false
   local grace     = opts.grace or 0.05
   local help_key  = opts.help_key or "S-/"
   local colour_opt = opts.colour
   if colour_opt == nil then colour_opt = opts.color end
   if colour_opt == nil then colour_opt = "mauve" end
   local theme_key = opts.theme_key or "col_tl_fg"
   local native_colour = colour_opt and resolve_colour(colour_opt) or nil
   if colour_opt and not native_colour then
      reaper.ShowConsoleMsg("vim_mode_nowindow: unknown colour \"" .. tostring(colour_opt) .. "\" (top bar colour not changed)\n")
   end
   local help_vk, help_mask = parse_key(help_key)
   if not help_vk then help_vk, help_mask = 191, SHIFT end

   if not (reaper.JS_VKeys_GetState and reaper.JS_VKeys_GetDown and reaper.JS_VKeys_Intercept) then
      reaper.ShowMessageBox(
         "This script needs the js_ReaScriptAPI extension (v1.3 or newer).\n" ..
         "Install it via ReaPack: ReaTeam Extensions > js_ReaScriptAPI.",
         "vim_mode_nowindow", 0)
      return
   end

   if reaper.set_action_options then reaper.set_action_options(1) end

   -- Expand "C-x r b" style sequences into nested modes (done once, at the top level;
   -- the nested modes that get started afterwards receive already-expanded tables)
   if not opts._expanded then
      local problems = {}
      actions = expand(actions, problems)
      if #problems > 0 then
         reaper.ShowConsoleMsg("vim_mode_nowindow: problem(s) in \"" .. title .. "\", entries skipped:\n  "
            .. table.concat(problems, "\n  ")
            .. "\n(use e.g. \"a\", \"C-m\", \"S-n\", \"M-f\", \"C-x r b\"; letters must be lowercase)\n")
      end
   end

   -- Build lookup table (key = vk * 16 + modifier mask) and display lists
   local map, entries = {}, {}
   for k, v in pairs(actions) do
      local vk, mask = parse_key(k)
      if vk then
         local name, action = normalize(v)
         local entry = {
            label  = tostring(k),
            name   = name or default_name(action),
            action = action,
            is_sub = type(action) == "table",
         }
         if mask == nil then
            for m = 0, 15 do map[vk * 16 + m] = entry end
         else
            map[vk * 16 + mask] = entry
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
   lines[#lines + 1] = "Esc / C-g: cancel"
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

   local function refresh_theme()
      if reaper.UpdateTimeline then reaper.UpdateTimeline() end
      if reaper.UpdateArrange then reaper.UpdateArrange() end
   end
   local function set_bar(on)
      if not native_colour then return end
      -- -1 restores the theme's own colour
      reaper.SetThemeColor(theme_key, on and native_colour or -1, 0)
      refresh_theme()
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
         set_bar(false)                           -- restore the top bar colour
      end
   end
   reaper.atexit(cleanup)

   -- Block every key from reaching REAPER while the mode is active
   reaper.JS_VKeys_Intercept(-1, 1)
   set_toggle(true)
   set_bar(true)                                   -- top bar colour while waiting for input

   local t_start = reaper.time_precise()
   local last = t_start                            -- end of the previous event window
   local last_help_toggle = -1
   local latch = {}                                -- modifier tapped at the very end of the last frame
   local paused = opts.paused == true              -- set once "?" has been pressed (inherited by nested modes)
   local help_visible = opts.help_visible == true  -- nested modes keep showing help if the parent was

   -- Snapshot of keys already down (the trigger key is probably still held).
   -- Used to tell a genuinely new press from the OS auto-repeat of a held key.
   local prev = {}
   do
      local st = reaper.JS_VKeys_GetState(t_start)
      for vk = 1, 255 do prev[vk] = st:byte(vk) ~= 0 end
   end

   local function loop()
      if not active then return end
      local now = reaper.time_precise()

      if not paused and timeout > 0 and now - t_start > timeout then cleanup() return end

      -- Event window for this frame is (since, now].
      local since = last
      last = now

      -- st   : keys that are held right now
      -- down : keys that had a key-DOWN event inside the window, even if they were already
      --        released again. Tap-hold layers (kanata/QMK) emit the tapped key as an
      --        instant press+release, so a held-state snapshot alone would miss them.
      local st   = reaper.JS_VKeys_GetState(since - 0.02)
      local down = reaper.JS_VKeys_GetDown(since)

      -- Modifiers. A modifier can be (a) physically held, (b) reported in the state array, or
      -- (c) injected together with the key (e.g. kanata sending C-m as ctrl-down, m-down,
      -- m-up, ctrl-up in <1 ms). Case (c) only shows up as a down event.
      local phys = reaper.JS_Mouse_GetState and reaper.JS_Mouse_GetState(255) or 0
      local held, tapped, mask = {}, {}, 0
      for i, m in ipairs(MODS) do
         held[i]   = (phys & m.mouse) ~= 0 or any_vk(st, m.vks)
         tapped[i] = any_vk(down, m.vks)
         if held[i] or tapped[i] or latch[i] then mask = mask | m.bit end
      end

      -- First new key press in the window. A key that is still down and was already down
      -- last frame is an auto-repeat (or the held trigger key), not a new press.
      local pressed
      for vk = 1, 255 do
         local is_down = st:byte(vk) ~= 0
         if not pressed and not IGNORED_VK[vk] and down:byte(vk) ~= 0 and not (prev[vk] and is_down) then
            pressed = vk
         end
         prev[vk] = is_down
      end

      -- A modifier tap that finished at the very end of this frame, with its key arriving in
      -- the next one, would otherwise be lost: carry it over for a single frame.
      for i = 1, #MODS do
         latch[i] = (not pressed) and tapped[i] and not held[i]
      end

      if pressed and now - t_start > grace then
         if pressed == VK_ESC or (pressed == VK_G and (mask & CTRL) ~= 0) then
            cleanup()                              -- interrupt
            return
         elseif pressed == 63 or (pressed == help_vk and mask == help_mask) then
            -- help key (63 kept for layouts where "?" arrives as its own vk code)
            if now - last_help_toggle > 0.15 then  -- debounce: one tap can show up in two windows
               last_help_toggle = now
               paused = true                       -- stop the timeout
               help_visible = not help_visible
               if not help_visible then clear_tip() end
            end
         else
            local entry = map[pressed * 16 + mask]
            cleanup(entry ~= nil and entry.is_sub)  -- release keys BEFORE running the action
            if entry then
               if entry.is_sub then
                  -- Next step of a sequence / nested mode: the help tooltip (and paused
                  -- timeout) carry over and the tooltip is replaced by the next level's key
                  -- list on its first frame. grace = 0: the key that opened this level is
                  -- already consumed, and a fast typist may hit the next key immediately.
                  M.run(entry.action, {
                           title = title .. " " .. entry.label, timeout = timeout, hint = show_hint,
                           toolbar = toolbar, help_key = help_key,
                           paused = paused, help_visible = help_visible, grace = 0,
                           colour = colour_opt, theme_key = theme_key,
                           _expanded = true,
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
