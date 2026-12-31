vim.o.background = 'dark'

local palette = {
  base00 = '#0a0a0a',
  base01 = '#101010',
  base02 = '#333333',
  base03 = '#7d7d7d',
  base04 = '#929292',
  base05 = '#ededed',
  base06 = '#f4f4f4',
  base07 = '#ffffff',
  base08 = '#ff4d42',
  base09 = '#f3874f',
  base0A = '#e6c15c',
  base0B = '#9fd08a',
  base0C = '#74cfd1',
  base0D = '#7fb2e8',
  base0E = '#d093d0',
  base0F = '#cc8b6a',
}

require('mini.base16').setup {
	palette = palette,
	use_cterm = true,
}

local comment = { fg = palette.base03, italic = true } 
vim.api.nvim_set_hl(0, 'Comment', comment)
vim.api.nvim_set_hl(0, '@comment', comment)

vim.api.nvim_set_hl(0, 'Normal', { fg = palette.base05, bg = 'NONE' })

for _, group in ipairs { 'LineNr', 'LineNrAbove', 'LineNrBelow', 'CursorLineNr', 'SignColumn', 'FoldColumn' } do
  vim.cmd(('highlight %s guibg=NONE ctermbg=NONE'):format(group))
end

vim.api.nvim_set_hl(0, 'NeoTreeWinSeparator', { fg = palette.base00, bg = 'NONE', ctermfg = 0 })
vim.api.nvim_set_hl(0, 'DapUIWinSeparator', { fg = palette.base00, bg = 'NONE', ctermfg = 0 })

vim.g.colours_name = 'static_noir'
