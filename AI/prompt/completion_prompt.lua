-- Completion Prompt (library)
-- A small floating text field with "/"-separated completion for REAPER.
-- Uses only the built-in gfx API (no extensions required).
-- Optional: js_ReaScriptAPI makes the window stay on top.
--
-- This file does nothing on its own. It returns a function:
--
--   local run = dofile(path_to_this_file)
--   run(completions, options)
--
-- See my_completions.lua for a complete example.
--
-- completions: the completion tree
--   * string key  -> table      : category (nest as deep as you like)
--   * string key  -> function   : leaf with its own handler
--   * array string (no key)     : leaf using the default on_select
--
-- Handlers (including on_select) are called with:
--   full_path : "Compressor/PRO-Q/Another/Thing"
--   leaf      : "Thing"
--   path      : { "Compressor", "PRO-Q", "Another", "Thing" }
--
-- options (all optional):
--   on_select          function  default handler for leaves without their own
--   close_after_submit boolean   close the window after running (true)
--   auto_run_single    boolean   run a leaf once typed text exactly matches it
--                                and it is the only completion left (true)
--   title              string    window title ("Completion Prompt")
--   font_size          number    logical pixels, scaled for HiDPI (16)
--   win_w              number    window width (960)
--   win_h              number    window height (500, or taller if max_rows needs it)
--   max_rows           number    max visible suggestion rows (8); fewer are shown
--                                if the window height cannot fit them
--   row_h, input_h, pad          layout sizes (26, 42, 8)
--   ui_scale           number    extra manual scaling (1.0)
--   center_offset_x/y  number    nudge from screen center (-40, 0)
--
-- Keys:
--   Tab / Space / "/"  complete the selected suggestion (adds "/" for categories)
--   Ctrl+Space         insert a literal space
--   Up/Down, Ctrl+P/N  change the selected suggestion (previous/next)
--   Enter              complete if incomplete, trigger the action if complete
--   Esc                close
--   Backspace          delete one character
--   Ctrl+Backspace     delete back to the previous "/" (kept), or everything

return function(completions, opts)
   opts = opts or {}
   local function opt(key, default)
	  if opts[key] == nil then return default end
	  return opts[key]
   end

   -- Default handler, used by every leaf that has no function of its own.
   local on_select = opts.on_select or function(full_path, leaf, path)
	  reaper.ShowConsoleMsg(leaf .. "\n")
   end

   local CLOSE_AFTER_SUBMIT = opt("close_after_submit", true)
   local AUTO_RUN_SINGLE    = opt("auto_run_single", true)
   local TITLE     = opt("title", "Completion Prompt")
   local FONT_SIZE = opt("font_size", 16)  -- logical pixels; scaled for HiDPI
   local WIN_W     = opt("win_w", 960)
   -- Window height in logical pixels. If not given, the default is the larger of
   -- DEFAULT_WIN_H and the height needed to show MAX_ROWS rows.
   local WIN_H_OPT = opt("win_h", nil)
   local DEFAULT_WIN_H = 500
   local MAX_ROWS  = opt("max_rows", 8)
   local ROW_H     = opt("row_h", 26)
   local INPUT_H   = opt("input_h", 42)
   local PAD       = opt("pad", 8)
   -- Extra manual scaling on top of automatic HiDPI scaling (1.0 = none).
   local UI_SCALE  = opt("ui_scale", 1.0)

   -- Window is centered on the screen, then nudged by these pixel offsets.
   -- A negative X shifts it left (compensates for text starting at the left edge).
   local CENTER_OFFSET_X = opt("center_offset_x", -40)
   local CENTER_OFFSET_Y = opt("center_offset_y", 0)

   ----------------------------------------------------------------------
   -- Completion logic
   ----------------------------------------------------------------------

   local function split_path(s)
	  local t, pos = {}, 1
	  while true do
		 local i = s:find("/", pos, true)
		 if not i then t[#t + 1] = s:sub(pos); break end
		 t[#t + 1] = s:sub(pos, i - 1)
		 pos = i + 1
	  end
	  return t
   end

   -- Returns a sorted list of
   --   { name = string, child = table|nil, action = function|nil }
   -- The tree never changes while the prompt is open, so results are cached
   -- per node (callers must not modify the returned list).
   local entries_cache = {}
   local function list_entries(node)
	  local cached = entries_cache[node]
	  if cached then return cached end
	  local out = {}
	  for k, v in pairs(node) do
		 if type(k) == "string" then
			out[#out + 1] = {
			   name   = k,
			   child  = (type(v) == "table") and v or nil,
			   action = (type(v) == "function") and v or nil,
			}
		 elseif type(v) == "string" then
			out[#out + 1] = { name = v }
		 end
	  end
	  table.sort(out, function(a, b) return a.name:lower() < b.name:lower() end)
	  entries_cache[node] = out
	  return out
   end

   local function find_exact(node, name)
	  local lname = name:lower()
	  for _, e in ipairs(list_entries(node)) do
		 if e.name:lower() == lname then return e end
	  end
   end

   -- Works out where we are in the tree for the given text.
   local function compute_analysis(text)
	  local segs = split_path(text)
	  local node, canon = completions, {}
	  for i = 1, #segs - 1 do
		 local e = find_exact(node, segs[i])
		 if not (e and e.child) then return { valid = false } end
		 canon[#canon + 1] = e.name
		 node = e.child
	  end
	  local frag = segs[#segs]
	  local lfrag = frag:lower()
	  local prefix_hits, substr_hits = {}, {}
	  for _, e in ipairs(list_entries(node)) do
		 local ln = e.name:lower()
		 if lfrag == "" or ln:sub(1, #lfrag) == lfrag then
			prefix_hits[#prefix_hits + 1] = e
		 elseif ln:find(lfrag, 1, true) then
			substr_hits[#substr_hits + 1] = e
		 end
	  end
	  for _, e in ipairs(substr_hits) do prefix_hits[#prefix_hits + 1] = e end
	  return { valid = true, node = node, canon = canon, frag = frag, cands = prefix_hits }
   end

   -- analyze() is called several times per frame / keypress with the same text,
   -- so results are cached per text (callers must not modify them).
   local analysis_cache = {}
   local function analyze(text)
	  local cached = analysis_cache[text]
	  if cached then return cached end
	  local result = compute_analysis(text)
	  analysis_cache[text] = result
	  return result
   end

   local function path_prefix(canon)
	  if #canon == 0 then return "" end
	  return table.concat(canon, "/") .. "/"
   end

   ----------------------------------------------------------------------
   -- State
   ----------------------------------------------------------------------

   local text = ""
   local sel = 1

   local function set_text(t)
	  text = t
	  sel = 1
   end

   -- Ctrl+Backspace: delete back to the previous "/" (which is kept), or
   -- everything if there is no "/" before the cursor. A trailing "/" is
   -- skipped first, so "Compressor/PRO-Q/" becomes "Compressor/".
   local function delete_segment()
	  local trimmed = text
	  if trimmed:sub(-1) == "/" then trimmed = trimmed:sub(1, -2) end
	  local last_slash = trimmed:match(".*()/") -- position of the last "/"
	  if last_slash then
		 set_text(trimmed:sub(1, last_slash))
	  else
		 set_text("")
	  end
   end

   -- Runs the leaf's own handler if it has one, otherwise the default on_select.
   local function submit(canon, entry)
	  local path = {}
	  for _, p in ipairs(canon) do path[#path + 1] = p end
	  path[#path + 1] = entry.name
	  local handler = entry.action or on_select
	  -- A failing handler must not take the prompt down with it
	  local ok, err = pcall(handler, table.concat(path, "/"), entry.name, path)
	  if not ok then
		 reaper.ShowConsoleMsg("Completion Prompt: handler error: " .. tostring(err) .. "\n")
	  end
   end

   -- Complete with the given entry. Returns true if a leaf was reached.
   local function accept(a, entry, submit_leaf)
	  if entry.child then
		 set_text(path_prefix(a.canon) .. entry.name .. "/")
		 return false
	  end
	  set_text(path_prefix(a.canon) .. entry.name)
	  if submit_leaf then submit(a.canon, entry) end
	  return true
   end

   local function handle_tab()
	  local a = analyze(text)
	  if not a.valid then return false end
	  local entry = a.cands[sel]
	  if entry then accept(a, entry, false) return true end
	  return false
   end

   -- Returns true if the window should close
   local function handle_enter()
	  if text == "" then return false end
	  local a = analyze(text)
	  if not a.valid then return false end

	  local exact = (a.frag ~= "") and find_exact(a.node, a.frag) or nil
	  if exact and not exact.child then
		 submit(a.canon, exact)
		 return CLOSE_AFTER_SUBMIT
	  end

	  local entry = exact or a.cands[sel]
	  if not entry then return false end
	  local reached_leaf = accept(a, entry, true)
	  return reached_leaf and CLOSE_AFTER_SUBMIT
   end

   -- If exactly one completion remains, it is a leaf, and the typed text is an
   -- exact (case-insensitive) match for it, run it.
   -- Returns true if the window should close.
   local function auto_run_single()
	  if not AUTO_RUN_SINGLE then return false end
	  local a = analyze(text)
	  if not a.valid or #a.cands ~= 1 then return false end
	  local entry = a.cands[1]
	  if entry.child then return false end -- categories are only completed via Tab
	  if a.frag == "" or entry.name:lower() ~= a.frag:lower() then return false end
	  accept(a, entry, true)
	  return CLOSE_AFTER_SUBMIT
   end

   ----------------------------------------------------------------------
   -- Drawing
   ----------------------------------------------------------------------

   local function color(r, g, b, a) gfx.set(r / 255, g / 255, b / 255, a or 1) end

   -- Pixel layout, filled in once the window exists (depends on display scale)
   local L = {}

   local function setup_layout()
	  local scale = (gfx.ext_retina or 1)
	  if scale < 1 then scale = 1 end
	  scale = scale * UI_SCALE
	  local function px(v) return math.floor(v * scale + 0.5) end

	  L.font_px = px(FONT_SIZE)
	  gfx.setfont(1, "Arial", L.font_px)
	  local _, th = gfx.measurestr("Ag")
	  L.th      = th
	  L.pad     = px(PAD)
	  L.text_x  = px(PAD + 8)
	  -- never let rows be shorter than the text they contain
	  L.input_h = math.max(px(INPUT_H), th + 2 * L.pad + px(4))
	  L.row_h   = math.max(px(ROW_H), th + px(8))
   end

   local function draw()
	  local a = analyze(text)
	  local cands = a.valid and a.cands or {}
	  if sel > #cands then sel = #cands end
	  if sel < 1 then sel = 1 end

	  gfx.setfont(1) -- select the font created in setup_layout()
	  local th, pad = L.th, L.pad

	  -- background
	  color(30, 30, 34)
	  gfx.rect(0, 0, gfx.w, gfx.h, true)

	  -- input box
	  local box_h = L.input_h - pad
	  color(45, 45, 52)
	  gfx.rect(pad, pad, gfx.w - 2 * pad, box_h, true)
	  color(90, 140, 220)
	  gfx.rect(pad, pad, gfx.w - 2 * pad, box_h, false)

	  local tx = L.text_x
	  local ty = pad + (box_h - th) // 2

	  color(235, 235, 240)
	  gfx.x, gfx.y = tx, ty
	  gfx.drawstr(text)
	  local tw = gfx.measurestr(text)

	  -- ghost completion
	  local top = cands[sel]
	  if a.valid and top and a.frag ~= "" and top.name:lower():sub(1, #a.frag) == a.frag:lower() then
		 local rest = top.name:sub(#a.frag + 1) .. (top.child and "/" or "")
		 color(130, 130, 140)
		 gfx.x, gfx.y = tx + tw, ty
		 gfx.drawstr(rest)
	  end

	  -- caret
	  if reaper.time_precise() % 1 < 0.6 then
		 color(235, 235, 240)
		 gfx.rect(tx + tw, ty, math.max(1, L.font_px // 12), th, true)
	  end

	  -- suggestion list
	  local list_y = L.input_h + pad // 2
	  -- Rows that really fit in the window, capped at MAX_ROWS
	  local fit = (gfx.h - list_y - pad) // L.row_h
	  local visible = math.max(1, math.min(MAX_ROWS, fit))
	  local offset = 0
	  if sel > visible then offset = sel - visible end
	  for row = 1, math.min(visible, #cands - offset) do
		 local idx = row + offset
		 local e = cands[idx]
		 local y = list_y + (row - 1) * L.row_h
		 if idx == sel then
			color(60, 90, 150)
			gfx.rect(pad, y, gfx.w - 2 * pad, L.row_h, true)
		 end
		 color(e.child and 240 or 215, e.child and 200 or 215, e.child and 120 or 220)
		 gfx.x, gfx.y = tx, y + (L.row_h - th) // 2
		 gfx.drawstr(e.name .. (e.child and "/" or ""))
	  end
	  if not a.valid then
		 color(150, 90, 90)
		 gfx.x, gfx.y = tx, list_y + (L.row_h - th) // 2
		 gfx.drawstr("unknown path")
	  elseif #cands == 0 and text ~= "" then
		 color(150, 90, 90)
		 gfx.x, gfx.y = tx, list_y + (L.row_h - th) // 2
		 gfx.drawstr("no matches")
	  end
   end

   ----------------------------------------------------------------------
   -- Main loop
   ----------------------------------------------------------------------

   local KEY_BACKSPACE, KEY_TAB, KEY_ENTER, KEY_ESC = 8, 9, 13, 27
   local KEY_UP, KEY_DOWN = 30064, 1685026670
   local KEY_SPACE, KEY_SLASH = 32, 47
   local KEY_CTRL_P, KEY_CTRL_N = 16, 14 -- Ctrl+letter reports the letter's index (P=16, N=14)
   local KEY_CTRL_BACKSPACE = 127 -- what REAPER reports for Ctrl+Backspace

   -- Ctrl/Cmd, Alt/Option or Win/Control held (bits 4, 16, 32 of gfx.mouse_cap)
   local function modifier_held()
	  return (gfx.mouse_cap & (4 | 16 | 32)) ~= 0
   end

   -- Ctrl/Cmd (bit 4) or Control on macOS (bit 32) held
   local function ctrl_held()
	  return (gfx.mouse_cap & (4 | 32)) ~= 0
   end

   local function loop()
	  local c = gfx.getchar()
	  if c == -1 or c == KEY_ESC then gfx.quit() return end

	  while c ~= 0 do
		 if c == KEY_CTRL_BACKSPACE or (c == KEY_BACKSPACE and modifier_held()) then
			delete_segment()
		 elseif c == KEY_BACKSPACE then
			if #text > 0 then
			   -- remove one UTF-8 character
			   local off = utf8.offset(text, -1) or #text
			   set_text(text:sub(1, off - 1))
			end
		 elseif c == KEY_SPACE and ctrl_held() then
			-- Ctrl+Space inserts a literal space
			set_text(text .. " ")
			if auto_run_single() then gfx.quit() return end
		 elseif c == KEY_TAB or c == KEY_SPACE or c == KEY_SLASH then
			-- Tab, Space and "/" all complete the selected suggestion
			if handle_tab() and auto_run_single() then gfx.quit() return end
		 elseif c == KEY_ENTER then
			if handle_enter() then gfx.quit() return end
		 elseif c == KEY_UP or c == KEY_CTRL_P then
			sel = math.max(1, sel - 1)
		 elseif c == KEY_DOWN or c == KEY_CTRL_N then
			sel = sel + 1 -- clamped in draw()
		 elseif (c >= 32 and c < 127) or (c >= 160 and c <= 255) then
			set_text(text .. utf8.char(c))
			if auto_run_single() then gfx.quit() return end
		 end
		 c = gfx.getchar()
	  end

	  draw()
	  gfx.update()
	  reaper.defer(loop)
   end

   -- Opt in to HiDPI: gfx.ext_retina becomes 2.0 (or similar) on high-res displays.
   gfx.ext_retina = 1

   -- Window size in logical units (scaled to device pixels by gfx.ext_retina).
   local WIN_H = WIN_H_OPT or math.max(DEFAULT_WIN_H, INPUT_H + MAX_ROWS * ROW_H + 2 * PAD)
   local init_w = math.floor(WIN_W * UI_SCALE + 0.5)
   local init_h = math.floor(WIN_H * UI_SCALE + 0.5)

   -- Work area of the monitor the mouse is currently on
   local mx, my = reaper.GetMousePosition()
   local sl, st, sr, sb = reaper.my_getViewport(mx, my, mx + 1, my + 1, mx, my, mx + 1, my + 1, true)
   local win_x = math.floor((sl + sr) / 2 - init_w / 2 + CENTER_OFFSET_X)
   local win_y = math.floor((math.min(st, sb) + math.max(st, sb)) / 2 - init_h / 2 + CENTER_OFFSET_Y)

   gfx.init(TITLE, init_w, init_h, 0, win_x, win_y)
   setup_layout()

   -- Keep on top if js_ReaScriptAPI is installed
   if reaper.JS_Window_Find then
	  local hwnd = reaper.JS_Window_Find(TITLE, true)
	  if hwnd then reaper.JS_Window_SetZOrder(hwnd, "TOPMOST", hwnd) end
   end

   loop()
end
