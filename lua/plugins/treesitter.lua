-- Highlight, edit, and navigate code.
-- Uses the nvim-treesitter `main` branch API (the old `nvim-treesitter.configs` module no longer exists).
-- Installing parsers needs the `tree-sitter` CLI (0.26.1+) and a C compiler; see README.md.
local parsers = {
  -- Neovim
  'lua',
  'vim',
  'vimdoc',
  'query',

  -- Shell
  'bash',

  -- Web / Node / React / Next.js
  'html',
  'css',
  'scss',
  'javascript',
  'typescript',
  'tsx',
  'jsdoc',
  'json',
  'graphql',

  -- Backend
  'sql',
  'prisma',
  'yaml',
  'toml',
  'dockerfile',
  'terraform',
  'hcl',
  'make',

  -- Git
  'gitignore',

  -- Markdown
  'markdown',
  'markdown_inline',

  -- Regex
  'regex',
}

-- Skip treesitter on very large files: it is the biggest CPU/RAM cost when opening big logs, dumps, or minified files
local max_filesize = 512 * 1024 -- 512 KB

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- This plugin does not support lazy-loading
  build = ':TSUpdate',
  config = function()
    if vim.fn.executable 'tree-sitter' == 1 then
      require('nvim-treesitter').install(parsers) -- No-op for parsers that are already installed
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
      callback = function(args)
        local buf = args.buf
        local ok_stat, stat = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
        if ok_stat and stat and stat.size > max_filesize then
          return
        end

        -- Highlighting (silently skipped when no parser is installed for this filetype)
        if not pcall(vim.treesitter.start, buf) then
          return
        end

        -- Indentation, only where nvim-treesitter ships indent queries
        local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
        if lang and vim.treesitter.query.get(lang, 'indents') then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
