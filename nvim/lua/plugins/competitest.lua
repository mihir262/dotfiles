vim.api.nvim_create_user_command('CF', function()
  local template = vim.g.cf_template
  if vim.fn.filereadable(template) == 0 then
    vim.api.nvim_err_writeln('Missing template: ' .. template)
    return
  end
  vim.cmd('0r ' .. vim.fn.fnameescape(template))
  if vim.fn.getline('$') == '' then
    vim.cmd('$delete _')
  end
  vim.fn.search('void solve()', 'w')
  vim.cmd('normal! j')
  vim.cmd('startinsert!')
end, { desc = 'Load the Codeforces C++ template' })

require('competitest').setup({
  compile_command = {
    cpp = {
      exec = '/opt/homebrew/bin/g++-16',
      args = { '-std=c++17', '-O2', '-Wall', '$(FNAME)', '-o', '$(FNOEXT)' },
    },
  },
  run_command = { cpp = { exec = './$(FNOEXT)' } },
  output_compare_method = 'squish',
})

vim.keymap.set('n', '<leader>rr', '<cmd>CompetiTest run<cr>',
  { desc = 'Run CP test cases' })
vim.keymap.set('n', '<leader>rc', '<cmd>CompetiTest receive testcases<cr>',
  { desc = 'Receive CP test cases' })
