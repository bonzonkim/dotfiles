vim.filetype.add({
  extension = {
    gotmpl = 'gotmpl',
  },
  pattern = {
    [".*/templates/.*%.tpl"] = "helm",
    [".*/templates/.*%.ya?ml"] = "helm",
    ["helmfile.*%.ya?ml"] = "helm",
  },
})

local languages = {
  "go",
  "tsx",
  "toml",
  "php",
  "python",
  "json",
  "yaml",
  "css",
  "html",
  "lua",
  "markdown",
  "markdown_inline",
}

require("nvim-treesitter").install(languages)

-- Preserve the old TSX parser aliases with Neovim's native parser mapping.
vim.treesitter.language.register("tsx", {
  "javascript",
  "typescript.tsx",
  "javascriptreact",
  "typescriptreact",
})

local enabled_filetypes = {
  go = true,
  javascript = true,
  ["typescript.tsx"] = true,
  javascriptreact = true,
  typescriptreact = true,
  toml = true,
  php = true,
  python = true,
  json = true,
  yaml = true,
  css = true,
  html = true,
  lua = true,
  markdown = true,
}

vim.api.nvim_create_autocmd("FileType", {
  callback = function(event)
    if not enabled_filetypes[event.match] then
      return
    end

    vim.treesitter.start(event.buf)
    vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
