vim.loader.enable()

-- Leaders must be set before plugins load.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

-- Disable unused remote-plugin providers.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Use the Node host installed for the active Node.js version.
local node_host = vim.fn.exepath 'neovim-node-host'
if node_host ~= '' then vim.g.node_host_prog = node_host end

vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.fillchars:append { eob = ' ' }
vim.o.inccommand = 'split'
vim.o.cursorline = false
vim.o.scrolloff = 15
vim.o.confirm = true

vim.filetype.add {
  extension = {
    gohtml = 'gotmpl',
    gotexttmpl = 'gotmpl',
    gotmpl = 'gotmpl',
  },
}
