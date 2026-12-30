local M = {}

function M.setup()
  require('mini.move').setup {
    mappings = {
      -- Move the active Visual selection with Shift + hjkl.
      left = 'H',
      right = 'L',
      down = 'J',
      up = 'K',

      -- Keep Normal-mode movement unchanged.
      line_left = '',
      line_right = '',
      line_down = '',
      line_up = '',
    },
    options = {
      -- Relocate lines without changing their existing indentation.
      reindent_linewise = false,
    },
  }
end

return M
