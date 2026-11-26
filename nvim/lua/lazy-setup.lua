-- lua/lazy_setup.lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("lazy").setup({
  -- Lazy plugin spec list
  { "neovim/nvim-lspconfig" },
  { "nvimdev/lspsaga.nvim" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/nvim-cmp" },
  { "nvim-lualine/lualine.nvim" },
  { "windwp/nvim-ts-autotag" },
  { "windwp/nvim-autopairs" },
  { "kyazdani42/nvim-web-devicons" },
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate"
  },
  { "lukas-reineke/indent-blankline.nvim" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  --{ "mfussenegger/nvim-jdtls" },
  { "nvim-lua/plenary.nvim" },
  { "onsails/lspkind.nvim" },
  { "kburdett/vim-nuuid" },
  {
    "nvim-telescope/telescope-file-browser.nvim",
    dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" }
  },
  { "akinsho/nvim-bufferline.lua" },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup()
    end,
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      image = {
        enabled = true,
        -- Obsidian ![[x.png]] embeds live in the vault attachment folder, not next to the note
        resolve = function(path, src)
          local ok, api = pcall(require, "obsidian.api")
          if not ok or src:match("^%a+://") or not api.path_is_note(path) then return nil end
          local resolved = api.resolve_image_path(src)
          if vim.uv.fs_stat(resolved) then return resolved end
        end,
      },
    },
  },
  {
    "sontungexpt/witch",
    version = "2.1.0",
    lazy = false,
    priority = 1000,
    opts = {
      palette = "dark",
      dim = {
        enabled = false,
      },
    },
  },
  { "rebelot/kanagawa.nvim" },
  { "tidalcycles/vim-tidal" },
  { "brenoprata10/nvim-highlight-colors" },
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "saadparwaiz1/cmp_luasnip" }
  },
  { "saadparwaiz1/cmp_luasnip" },
  { "towolf/vim-helm" },
  { "mfussenegger/nvim-ansible" },
  { "karb94/neoscroll.nvim" },
  { "jake-stewart/multicursor.nvim", branch = "1.0" },
  { "bluz71/vim-moonfly-colors", name = "moonfly" },
  { "EdenEast/nightfox.nvim" },
  { "Tsuzat/NeoSolarized.nvim" },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      -- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
    },
    lazy = false, -- neo-tree will lazily load itself
    ---@module "neo-tree"
    ---@type neotree.Config?
    opts = {
      -- fill any relevant options here
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  },
  {
  "folke/noice.nvim",
  event = "VeryLazy",
  opts = {
    -- add any options here
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    "MunifTanjim/nui.nvim",
    -- OPTIONAL:
    --   `nvim-notify` is only needed, if you want to use the notification view.
    --   If not available, we use `mini` as the fallback
    "rcarriga/nvim-notify",
    }
  },
  {
    "Wansmer/treesj",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },
  {
  "ray-x/go.nvim",
    dependencies = {  -- optional packages
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup()
    end,
    event = {"CmdlineEnter"},
    ft = {"go", 'gomod'},
    build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
  },
  {
    "Wansmer/symbol-usage.nvim",
    event = "LspAttach",
  },
  {
  "someone-stole-my-name/yaml-companion.nvim",
  dependencies = {
      { "neovim/nvim-lspconfig" },
      { "nvim-lua/plenary.nvim" },
      { "nvim-telescope/telescope.nvim" },
  },
  config = function()
    require("telescope").load_extension("yaml_schema")
    end,
  },
  {
    "ramilito/kubectl.nvim",
    config = function()
      require("kubectl").setup()
    end,
  },
  {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  build = function()
    vim.fn["mkdp#util#install"]()
  end,
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
  end,
  ft = { "markdown" },
  },
  { "mistricky/codesnap.nvim", build = "make" },
  { "wojciech-kulik/xcodebuild.nvim" },
  {
    "bngarren/checkmate.nvim",
    ft = "markdown", -- Lazy loads for Markdown files matching patterns in 'files'
    opts = {
    },
  },
  { "obsidian-nvim/obsidian.nvim", version = "*" },
  { "dimaportenko/telescope-simulators.nvim" },
  { "sindrets/diffview.nvim", cmd = { "DiffviewOpen", "DiffviewFileHistory" } },
  --{
  --"bonzonkim/strudel.nvim",
  --build = "npm install --prefix osc-bridge",
  --config = function()
  --  require("strudel").setup()
  --end
  --},
  {
    "ThePrimeagen/99",
      config = function()
        local _99 = require("99")

        _99.setup({
          provider = _99.Providers.OpenCodeProvider,

          model = "openrouter/anthropic/claude-sonnet-4.6",
          logger = {
            level = _99.DEBUG,
            path = "/tmp/99.log",
          },

          tmp_dir = "./tmp",
        })
        vim.keymap.set("v", "<leader>9v", function()
				_99.visual()
        end)

        --- if you have a request you dont want to make any changes, just cancel it
        vim.keymap.set("n", "<leader>9x", function()
          _99.stop_all_requests()
        end)

        vim.keymap.set("n", "<leader>9s", function()
          _99.search()
        end)
      end
  },
  {
    'nvim-flutter/flutter-tools.nvim',
    lazy = false,
    dependencies = {
        'nvim-lua/plenary.nvim',
        'stevearc/dressing.nvim', -- optional for vim.ui.select
    },
    config = true,
  },
  {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
  },
},
{
  install = { colorscheme = { "witch-dark" } },
  checker = { enabled = false },
})
