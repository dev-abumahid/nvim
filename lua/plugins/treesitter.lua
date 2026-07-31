return {
  -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',

  build = ':TSUpdate',

  main = 'nvim-treesitter.configs',

  opts = {
    ensure_installed = {
      -- Neovim
      'lua',
      'vim',
      'vimdoc',
      'query',

      -- Shell
      'bash',

      -- Web
      'html',
      'css',
      'javascript',
      'typescript',
      'tsx',
      'json',

      -- Backend
      'sql',
      'prisma',
      'yaml',
      'toml',
      'dockerfile',

      -- Git
      'gitignore',

      -- Markdown
      'markdown',
      'markdown_inline',

      -- Regex
      'regex',
    },

    -- Automatically install missing parsers
    auto_install = true,

    highlight = {
      enable = true,
    },

    indent = {
      enable = true,
    },
  },
}
