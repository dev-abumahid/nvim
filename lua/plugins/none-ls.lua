return {
  'nvimtools/none-ls.nvim',
  config = function()
    local null_ls = require 'null-ls'
    local formatting = null_ls.builtins.formatting -- to setup formatters
    local diagnostics = null_ls.builtins.diagnostics -- to setup linters

    -- The tools below are installed by mason-tool-installer (see lsp.lua)
    local sources = {
      diagnostics.checkmake,
      -- prettierd keeps one Prettier process alive, so format-on-save is ~20 ms instead of starting Node each time.
      -- It uses the project's own prettier version and .prettierrc when present.
      formatting.prettierd.with {
        filetypes = {
          'javascript',
          'javascriptreact',
          'typescript',
          'typescriptreact',
          'css',
          'scss',
          'html',
          'json',
          'jsonc',
          'yaml',
          'markdown',
          'graphql',
        },
      },
      formatting.stylua,
      formatting.shfmt.with { args = { '-i', '4' } },
      formatting.terraform_fmt,
    }

    local augroup = vim.api.nvim_create_augroup('LspFormatting', {})
    null_ls.setup {
      -- debug = true, -- Enable debug mode. Inspect logs with :NullLsLog.
      sources = sources,
      -- you can reuse a shared lspconfig on_attach callback here
      on_attach = function(client, bufnr)
        if client:supports_method 'textDocument/formatting' then
          vim.api.nvim_clear_autocmds { group = augroup, buffer = bufnr }
          vim.api.nvim_create_autocmd('BufWritePre', {
            group = augroup,
            buffer = bufnr,
            callback = function()
              -- Only none-ls formats; otherwise ts_ls/jsonls/yamlls would format the same file a second time
              vim.lsp.buf.format {
                async = false,
                bufnr = bufnr,
                filter = function(c)
                  return c.name == 'null-ls'
                end,
              }
            end,
          })
        end
      end,
    }
  end,
}
