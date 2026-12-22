local status, wezterm = pcall(require, "wezterm")
if (not status) then return end

local act = wezterm.action

local theme_state_file = wezterm.home_dir .. "/.local/state/theme-mode"
wezterm.add_to_config_reload_watch_list(theme_state_file)
local light_scheme = "Builtin Solarized Light"
local dark_scheme = "Builtin Solarized Dark"
local claude_settings_file = wezterm.home_dir .. "/.claude/settings.json"
local codex_config_file = wezterm.home_dir .. "/.codex/config.toml"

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

local function update_file(path, transform)
  local f = io.open(path, "r")
  if not f then return end
  local content = f:read("*a")
  f:close()

  local updated = transform(content)
  if updated == content then return end

  f = io.open(path, "w")
  if not f then
    wezterm.log_error("cannot write " .. path)
    return
  end
  f:write(updated)
  f:close()
end

local function sync_cli_themes(mode)
  local claude_theme = mode == "light" and "light" or "dark"
  local codex_theme = mode == "light" and "solarized-light" or "solarized-dark"

  update_file(claude_settings_file, function(content)
    return (content:gsub('("theme"%s*:%s*")[^"]+(")', "%1" .. claude_theme .. "%2", 1))
  end)

  update_file(codex_config_file, function(content)
    local in_tui = false
    return (content:gsub("[^\n]*\n?", function(line)
      local section = line:match("^%s*%[([^]]+)%]")
      if section then in_tui = section == "tui" end
      if in_tui then
        line = line:gsub('^(%s*theme%s*=%s*")[^"]+(")', "%1" .. codex_theme .. "%2", 1)
      end
      return line
    end))
  end)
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
  if write_mode(mode) then
    sync_cli_themes(mode)
    apply_scheme(window, mode)
  end
end)

wezterm.on("window-config-reloaded", function(window)
  local mode = read_mode()
  sync_cli_themes(mode)
  apply_scheme(window, mode)
end)

sync_cli_themes(read_mode())

return {
  color_scheme = scheme_for(read_mode()),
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
