local gh = require('config.pack').gh

---@type (string | vim.pack.Spec)[]
local plugins = {
  gh 'nvim-lua/plenary.nvim',
  gh 'nvim-telescope/telescope.nvim',
  gh 'nvim-telescope/telescope-ui-select.nvim',
}
if vim.fn.executable 'make' == 1 then table.insert(plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end
vim.pack.add(plugins)

require('telescope').setup {
  extensions = {
    ['ui-select'] = { require('telescope.themes').get_dropdown() },
  },
}

pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

local builtin = require 'telescope.builtin'
local function map(keys, picker, desc, mode) vim.keymap.set(mode or 'n', keys, picker, { desc = desc }) end

map('<leader>ff', builtin.find_files, 'Find files')
map('<leader>fa', function() builtin.find_files { follow = true, no_ignore = true, hidden = true } end, 'Find all files')
map('<leader>fw', builtin.live_grep, 'Live grep')
map('<leader>fb', builtin.buffers, 'Find buffers')
map('<leader>fh', builtin.help_tags, 'Find help')
map('<leader>fo', builtin.oldfiles, 'Find old files')
map('<leader>fz', builtin.current_buffer_fuzzy_find, 'Find in current buffer')
map('<leader>ma', builtin.marks, 'Find marks')
map('<leader>cm', builtin.git_commits, 'Git commits')
map('<leader>gt', builtin.git_status, 'Git status')
map('<leader>sk', builtin.keymaps, '[S]earch [K]eymaps')
map('<leader>ss', builtin.builtin, '[S]earch [S]elect Telescope')
map('<leader>sw', builtin.grep_string, '[S]earch current [W]ord', { 'n', 'v' })
map('<leader>sd', builtin.diagnostics, '[S]earch [D]iagnostics')
map('<leader>sr', builtin.resume, '[S]earch [R]esume')
map('<leader>sc', builtin.commands, '[S]earch [C]ommands')

map(
  '<leader>/',
  function()
    builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      winblend = 10,
      previewer = false,
    })
  end,
  '[/] Fuzzily search in current buffer'
)

map(
  '<leader>s/',
  function()
    builtin.live_grep {
      grep_open_files = true,
      prompt_title = 'Live Grep in Open Files',
    }
  end,
  '[S]earch [/] in Open Files'
)

map('<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, '[S]earch [N]eovim files')
