return {
  -- Detect tabstop and shiftwidth automatically
  'tpope/vim-sleuth',

  -- Auto close brackets, quotes, etc.
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = true,
  },

  -- "gc" to comment visual regions/lines
  { 'numToStr/Comment.nvim', opts = {} },

  -- Git signs in the gutter
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  -- Git commands inside nvim
  { 'https://tpope.io/vim/fugitive.git' },

  -- Highlight TODO, NOTE, FIXME etc in comments
  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  -- Collection of small independent plugins
  {
    'echasnovski/mini.nvim',
    config = function()
      -- Better text objects: va), yinq, ci' etc.
      require('mini.ai').setup { n_lines = 500 }

      -- Surround: saiw), sd', sr)' etc.
      require('mini.surround').setup()

      -- Statusline at the bottom of each buffer
      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },
}
