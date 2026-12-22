-- nvim-keymaps.lua holds keymaps that only make sense in ordinary Neovim
-- VSCode equivalents live in vscode-keymaps.lua

-- Tab navigation
map('n', 'te', '<cmd>tab split<cr>')
map('n', 'tn', '<cmd>tabnext<cr>')
map('n', 'tp', '<cmd>tabprev<cr>')

-- Quickfix list
map('n', 'zj', '<cmd>cnext<cr>')
map('n', 'zk', '<cmd>cprev<cr>')
map('n', 'zc', '<cmd>cclose<cr>')
