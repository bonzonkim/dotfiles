-- wezterm ctrl+q writes "light"/"dark" here; nvim follows it so both switch together
local state_file = vim.fn.expand("~/.local/state/theme-mode")
local state_dir = vim.fn.fnamemodify(state_file, ":h")

local function read_mode()
  local ok, lines = pcall(vim.fn.readfile, state_file)
  if ok and lines[1] == "light" then
    return "light"
  end
  return "dark"
end

local current

local function apply(mode)
  local scheme = mode == "light" and "witch-light" or "witch-dark"
  if mode == current and vim.g.colors_name == scheme then
    return
  end
  current = mode
  vim.o.background = mode
  vim.cmd.colorscheme(scheme)
end

apply(read_mode())

local function sync()
  apply(read_mode())
end

-- fs_event on the directory survives the file being recreated, a watch on the file itself would not
vim.fn.mkdir(state_dir, "p")
local uv = vim.uv or vim.loop
local watcher = uv.new_fs_event()
if watcher then
  watcher:start(state_dir, {}, vim.schedule_wrap(function(_, filename)
    if filename == nil or filename == vim.fn.fnamemodify(state_file, ":t") then
      sync()
    end
  end))
end

-- fallback for terminals that never deliver the fs_event (e.g. nvim running over ssh/tmux)
vim.api.nvim_create_autocmd({ "FocusGained", "VimResume" }, { callback = sync })

vim.api.nvim_create_user_command("ThemeSync", sync, {})
