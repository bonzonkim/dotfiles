local status, obsidian = pcall(require, "obsidian")
if not status then return end

obsidian.setup({
  legacy_commands = false,
  workspaces = {
    {
      name = "obsidian-git",
      path = "~/Library/Mobile Documents/iCloud~md~obsidian/Documents/obsidian-git",
    },
  },
  picker = { name = "telescope.nvim" },
  -- same folder as the Obsidian app's attachmentFolderPath
  attachments = { folder = "9999. Images" },
  -- render-markdown.nvim already draws checkboxes and links
  ui = { enable = false },
})
