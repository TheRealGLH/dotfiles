local gh = function(repo)
  return "https://github.com/" .. repo .. ".git"
end

vim.pack.add({
  { src = gh("nvim-lua/plenary.nvim") },
  { src = gh("nvim-tree/nvim-web-devicons") },
  { src = gh("MunifTanjim/nui.nvim") },

  { src = gh("hrsh7th/cmp-nvim-lsp") },
  { src = gh("L3MON4D3/LuaSnip") },
  { src = gh("saadparwaiz1/cmp_luasnip") },
  { src = gh("rafamadriz/friendly-snippets") },
  { src = gh("hrsh7th/nvim-cmp") },

  { src = gh("goolord/alpha-nvim") },
  { src = gh("mfussenegger/nvim-dap") },
  { src = gh("rcarriga/nvim-dap-ui") },
  { src = gh("nvim-neotest/nvim-nio") },
  { src = gh("lewis6991/gitsigns.nvim") },
  { src = gh("lukas-reineke/indent-blankline.nvim") },
  { src = gh("nvim-lualine/lualine.nvim") },
  { src = gh("williamboman/mason.nvim") },
  { src = gh("williamboman/mason-lspconfig.nvim") },
  { src = gh("nvim-neo-tree/neo-tree.nvim"), version = "v3.x" },
  { src = gh("nvimtools/none-ls.nvim") },
  { src = gh("nvimtools/none-ls-extras.nvim") },
  { src = gh("alexghergh/nvim-tmux-navigation") },
  { src = gh("nvim-telescope/telescope.nvim"), version = "v0.2.1" },
  { src = gh("nvim-telescope/telescope-ui-select.nvim") },
  { src = gh("akinsho/toggleterm.nvim") },
  { src = gh("nvim-treesitter/nvim-treesitter") },
  { src = gh("folke/which-key.nvim") },
}, {
  load = true,
  confirm = false,
})

-- Keep colorscheme setup first to avoid highlight flicker from later plugin setup.
-- colors/terminal.lua: ANSI-only scheme that follows the terminal's palette.
vim.cmd.colorscheme("terminal")

require("plugins.mason-lsp").setup()
require("plugins.autocomplete").setup()
require("plugins.dashboard").setup()
require("plugins.debug-dap").setup()
require("plugins.gitsign").setup()
require("plugins.indent-blankline").setup()
require("plugins.lualine").setup()
require("plugins.neotree").setup()
require("plugins.none-ls").setup()
require("plugins.nvim-tmux-navigator").setup()
require("plugins.telescope").setup()
require("plugins.toggle-term").setup()
require("plugins.treesitter").setup()

vim.defer_fn(function()
  require("plugins.whichkey").setup()
end, 50)

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if not ev.data or not ev.data.spec then
      return
    end

    if ev.data.spec.name == "nvim-treesitter" and (ev.data.kind == "install" or ev.data.kind == "update") then
      vim.schedule(function()
        pcall(vim.cmd, "TSUpdate")
      end)
    end
  end,
})
