vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.swapfile = false
vim.opt.formatoptions:append('r')

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- 'termguicolors' paints over the terminal palette.
vim.opt.termguicolors = false
vim.cmd('syntax on')
vim.cmd.colorscheme('terminal')

vim.keymap.set('n', '<leader>e', '<cmd>Explore<cr>', { desc = 'Open netrw' })

-- competitive programming

vim.g.cf_template = vim.fn.expand('~/.vim/templates/cf.cpp')

-- Bootstrap lazy.nvim.
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system({
    'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
      { out, 'WarningMsg' },
      { '\nPress any key to exit...', 'ErrorMsg' },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    config = function()
      require('plugins.lualine')
    end,
  },
  {
    'lewis6991/gitsigns.nvim',
    event = 'BufReadPre',
    config = function()
      require('plugins.git')
    end,
  },
  {
    'ibhagwan/fzf-lua',
    cmd = 'FzfLua',
    keys = {
      { '<C-p>', '<cmd>FzfLua files<cr>', desc = 'Find files' },
      { '<leader>f', '<cmd>FzfLua files<cr>', desc = 'Find files' },
      { '<leader>s', '<cmd>FzfLua live_grep<cr>', desc = 'Search in files' },
      { '<leader>b', '<cmd>FzfLua buffers<cr>', desc = 'Find buffers' },
    },
    config = function()
      require('plugins.fzf')
    end,
  },
  {
    'xeluxee/competitest.nvim',
    dependencies = { 'MunifTanjim/nui.nvim' },
    cmd = { 'CompetiTest', 'CF' },
    keys = {
      { '<leader>rr', '<cmd>CompetiTest run<cr>', desc = 'Run CP test cases' },
      { '<leader>rc', '<cmd>CompetiTest receive testcases<cr>', desc = 'Receive CP test cases' },
    },
    config = function()
      require('plugins.competitest')
    end,
  },
}, {
  checker = { enabled = true },
  install = { colorscheme = { 'terminal' } },
})
