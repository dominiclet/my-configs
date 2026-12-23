-- vscode-keymaps.lua binds keymaps to VSCode actions when running inside vscode-neovim
-- Mirrors the Neovim keymaps (including LSP and plugin keymaps) without loading any plugins

local vscode = require('vscode')

local function action(name)
    return function()
        vscode.action(name)
    end
end

local function vmap(mode, shortcut, name)
    vim.keymap.set(mode, shortcut, action(name), { noremap = true, silent = true, nowait = true })
end

-- Jumping to a reference/implementation makes VSCode select the symbol, which vscode-neovim mirrors as visual mode.
-- After gr/gi, drop straight back to normal mode on the next selection-driven visual mode, until the user types a key
-- (other than zj/zk, which step through references and select too)
local suppress_visual = false
local pending_z = false

local function jump(name)
    return function()
        suppress_visual = true
        vscode.action(name)
    end
end

vim.on_key(function(_, typed)
    if not suppress_visual or typed == nil or typed == '' then
        return
    end
    if typed == 'z' then
        pending_z = true
        return
    end
    if pending_z and (typed == 'j' or typed == 'k') then
        pending_z = false
        return
    end
    pending_z = false
    suppress_visual = false
end)

vim.api.nvim_create_autocmd('ModeChanged', {
    pattern = '*:[vV\x16]*',
    callback = function()
        if suppress_visual then
            vim.schedule(function()
                vim.api.nvim_feedkeys(vim.keycode('<Esc>'), 'n', false)
            end)
        end
    end,
})

-- Remove Neovim's default gr* LSP keymaps so `gr` fires immediately instead of waiting for a second key
for _, lhs in ipairs({ 'grn', 'grr', 'gri', 'gra', 'grt' }) do
    pcall(vim.keymap.del, 'n', lhs)
end
pcall(vim.keymap.del, 'x', 'gra')

-- Easier quit (`:q` via <cmd> runs inside nvim and doesn't close the VSCode editor)
vmap('n', '<leader>q', 'workbench.action.closeActiveEditor')

-- Tab navigation
vmap('n', 'te', 'workbench.action.files.newUntitledFile')
vmap('n', 'tn', 'workbench.action.nextEditor')
vmap('n', 'tp', 'workbench.action.previousEditor')

-- Quickfix list (references peek is the closest VSCode equivalent)
vmap('n', 'zj', 'goToNextReference')
vmap('n', 'zk', 'goToPreviousReference')
vmap('n', 'zc', 'closeReferenceSearch')

-- LSP
vmap('n', 'K', 'editor.action.showHover')
vmap('n', 'gd', 'editor.action.revealDefinition')
vim.keymap.set('n', 'gi', jump('editor.action.goToImplementation'), { noremap = true, silent = true, nowait = true })
vmap('n', '<C-l>', 'editor.action.triggerParameterHints')
vim.keymap.set('n', 'gr', jump('editor.action.goToReferences'), { noremap = true, silent = true, nowait = true })
vmap('n', '<leader>rn', 'editor.action.rename')
vmap('n', '<leader>ff', 'editor.action.formatDocument')
vmap('n', '<leader>ca', 'editor.action.quickFix')

-- Telescope
vmap('n', '<leader>pf', 'workbench.action.quickOpen')
vmap('n', '<leader>pg', 'workbench.action.findInFiles')
vmap('n', '<leader>pb', 'workbench.action.showAllEditors')

-- Harpoon
vmap('n', '<leader>1', 'workbench.action.openEditorAtIndex1')
vmap('n', '<leader>2', 'workbench.action.openEditorAtIndex2')
vmap('n', '<leader>3', 'workbench.action.openEditorAtIndex3')
vmap('n', '<leader>4', 'workbench.action.openEditorAtIndex4')

-- Git (gitsigns / neogit)
vmap('n', '<leader>gS', 'git.stage')
vmap('n', '<leader>gp', 'editor.action.dirtydiff.next')
vmap('n', '<leader>gg', 'workbench.view.scm')

-- Oil
vmap('n', '<leader>fo', 'workbench.files.action.showActiveFileInExplorer')

-- File explorer
vmap('n', '<C-h>', 'workbench.action.toggleSidebarVisibility')

-- Trouble
vmap('n', '<leader>xx', 'workbench.actions.view.problems')
vmap('n', '<leader>cs', 'workbench.action.gotoSymbol')
