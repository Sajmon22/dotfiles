return {
  -- 1. Mason for managing external tools
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  -- 2. Bridge between Mason and lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { 
      "williamboman/mason.nvim", 
      "neovim/nvim-lspconfig" 
    },
    config = function()
        
      require("mason-lspconfig").setup({
        ensure_installed = { 
          "html",           
          "cssls",          
          "ts_ls",          
          "intelephense"    
        },
        -- 'automatic_enable = true' is now the default behind the scenes.
        -- It automatically starts any LSP installed via Mason.
      })
    end,
  },

  -- 3. Neovim's native LSP configuration
  {
    "neovim/nvim-lspconfig",
    config = function()
         vim.api.nvim_create_autocmd('LspAttach', {
          group = vim.api.nvim_create_augroup('UserLspConfig', {}),
          callback = function(ev)
            -- Enable completion triggered by <c-x><c-o>
            vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

            -- Buffer local mappings.
            -- See `:help vim.lsp.*` for documentation on any of the below functions
            local opts = { buffer = ev.buf, silent = true }

            -- Navigation
            vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
            vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
            vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
            vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
            
            -- Docs
            vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
            vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
            
            -- Actions
            vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
            vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
            vim.keymap.set('n', '<leader>t', function()
              vim.lsp.buf.format { async = true }
            end, opts)
          end,
        })

        vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
        vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
        vim.keymap.set('n', '<leader>o', vim.diagnostic.open_float)     -- If you ever need to pass custom settings to a specific LSP, 
      -- you now use Neovim's native `vim.lsp.config` BEFORE they attach.
      --
      -- Example for PHP (intelephense):
      -- vim.lsp.config('intelephense', {
      --   settings = {
      --     intelephense = {
      --       files = { maxSize = 5000000 }
      --     }
      --   }
      -- })

      -- The keymaps stay exactly the same:
    end,
  },


}
