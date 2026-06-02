vim.g.mapleader = " "

vim.opt.clipboard = 'unnamedplus'
vim.wo.relativenumber = true
vim.opt.number = true
vim.opt.signcolumn = "number"
vim.opt.shortmess:append("I")

vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting


-- 1. Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Configure plugins
require("lazy").setup({
    { import = "plugins" },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {},
    },
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
          require("fzf-lua").setup({})
        end
      },



    {
      'stevearc/oil.nvim',
      dependencies = { "nvim-tree/nvim-web-devicons" }, -- Optional: Adds file icons
      config = function()
        -- Your shortcut to open it
        vim.keymap.set("n", "<leader>e", "<Cmd>Oil<CR>", { desc = "Open File Manager" })
        
        -- Your setup to make Escape close it
        require("oil").setup({
          keymaps = {
            ["<Esc>"] = "actions.close", 
            ["h"] = "actions.parent",
            ["l"] = "actions.select",
          },
        })
      end
    }
})

-- 3. Keybindings
-- Map Ctrl+f to open fzf-lua
vim.keymap.set('n', '<leader>f', function()
    require('fzf-lua').files()
end, { desc = 'Fzf Find Files' })

-- Escape terminal mode easily
vim.keymap.set('t', '<esc>', [[<leader>k<C-n>]], {desc = "Exit terminal mode"})

-- 1. Bind your shortcut to open Oil (e.g., Space + e)
vim.keymap.set("n", "<leader>e", "<Cmd>Oil<CR>", { desc = "Open File Manager" })


vim.cmd("colorscheme tokyonight-night")
