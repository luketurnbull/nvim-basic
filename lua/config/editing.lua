local gh = require('config.pack').gh

vim.pack.add {
  gh 'NMAC427/guess-indent.nvim',
  gh 'windwp/nvim-autopairs',
  gh 'mg979/vim-visual-multi',
}
require('guess-indent').setup {}
require('nvim-autopairs').setup {}

require('mini.ai').setup {
  -- Avoid conflicts with built-in incremental selection on Neovim 0.12+.
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}
require('mini.surround').setup()

require('mini.move').setup {
  mappings = {
    left = 'H',
    right = 'L',
    down = 'J',
    up = 'K',
    line_left = '',
    line_right = '',
    line_down = '',
    line_up = '',
  },
  options = { reindent_linewise = false },
}
