local status, wezterm = pcall(require, "wezterm")
if (not status) then return end

local act = wezterm.action

local theme_state_file = wezterm.home_dir .. "/.local/state/theme-mode"
wezterm.add_to_config_reload_watch_list(theme_state_file)
local light_scheme = "Witch Light"
local dark_scheme = "Witch Dark"

local function read_mode()
  local f = io.open(theme_state_file, "r")
  if not f then return "dark" end
  local mode = f:read("*l")
  f:close()
  return mode == "light" and "light" or "dark"
end

local function write_mode(mode)
  local f = io.open(theme_state_file, "w")
  if not f then
    os.execute("mkdir -p " .. theme_state_file:match("(.*)/"))
    f = io.open(theme_state_file, "w")
  end
  if not f then
    wezterm.log_error("cannot write " .. theme_state_file)
    return false
  end
  f:write(mode .. "\n")
  f:close()
  return true
end

local function scheme_for(mode)
  return mode == "light" and light_scheme or dark_scheme
end

local function apply_scheme(window, mode)
  local overrides = window:get_config_overrides() or {}
  local scheme = scheme_for(mode)
  if overrides.color_scheme == scheme then return end
  overrides.color_scheme = scheme
  window:set_config_overrides(overrides)
end

wezterm.on("toggle-dark-mode", function(window)
  local mode = read_mode() == "light" and "dark" or "light"
  if write_mode(mode) then apply_scheme(window, mode) end
end)

wezterm.on("window-config-reloaded", function(window)
  apply_scheme(window, read_mode())
end)

return {
  color_scheme = scheme_for(read_mode()),
  color_schemes = {
    [dark_scheme] = {
      background = "#161f31",
      foreground = "#c9d8ee",
      cursor_bg = "#c9d8ee",
      cursor_fg = "#161f31",
      ansi = { "#000000", "#dc4154", "#5bcf75", "#f0a421", "#50bcef", "#da87ea", "#7dcfff", "#c9d8ee" },
      brights = { "#596683", "#ff5874", "#4ad860", "#ffc021", "#629df2", "#ff3483", "#90d2fa", "#a9bad6" },
    },
    [light_scheme] = {
      background = "#f3f4f6",
      foreground = "#1f2937",
      cursor_bg = "#1d4ed8",
      cursor_fg = "#f3f4f6",
      ansi = { "#1f2937", "#be123c", "#15803d", "#a16207", "#1d4ed8", "#6d28d9", "#0e7490", "#e5e7eb" },
      brights = { "#6b7280", "#e11d48", "#16a34a", "#ca8a04", "#2563eb", "#7c3aed", "#0891b2", "#f9fafb" },
    },
  },
  enable_tab_bar = false,
  font = wezterm.font("MesloLGS Nerd Font", {weight="Bold", stretch="Normal", style="Normal"}),
  font_size = 18.0,

  -- Transparency and blur settings
  window_background_opacity = 0.9,
  text_background_opacity = 1.0,
  macos_window_background_blur = 18,

  window_decorations = "RESIZE",

  window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
  },

  -- Keybindings
  keys = {
    -- Jump cursor by word
    -- Rebind OPT-Left as ALT-b to match Terminal.app behavior
    {
      key = 'LeftArrow',
      mods = 'OPT',
      action = act.SendKey {
        key = 'b',
        mods = 'ALT',
      },
    },
    -- Rebind OPT-Right as ALT-f to match Terminal.app behavior
    {
      key = 'RightArrow',
      mods = 'OPT',
      action = act.SendKey {
        key = 'f',
        mods = 'ALT',
      },
    },
    {
      key = "q",
      mods = "CTRL",
      action = wezterm.action 
      {
        EmitEvent = "toggle-dark-mode"
      },
    },
    {
    key = 'Enter',
    mods = 'CTRL',
    -- Send a standard line feed or map to a specific action
    action = wezterm.action.SendString('\n'),
  },
  }
}
