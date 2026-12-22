-- vscode-keymaps.lua binds keymaps to VSCode actions when running inside vscode-neovim
-- Mirrors the Neovim keymaps (including LSP and plugin keymaps) without loading any plugins

local vscode = require('vscode')

local function action(name)
    return function()
        vscode.action(name)
    end
end

local function vmap(mode, shortcut, name)
    vim.keymap.set(mode, shortcut, action(name), { noremap = true, silent = true })
end

-- Easier quit (`:q` via <cmd> runs inside nvim and doesn't close the VSCode editor)
vmap('n', '<leader>q', 'workbench.action.closeActiveEditor')

-- Tab navigation
vmap('n', 'te', 'workbench.action.splitEditor')
vmap('n', 'tn', 'workbench.action.nextEditor')
vmap('n', 'tp', 'workbench.action.previousEditor')

-- Quickfix list (references peek is the closest VSCode equivalent)
vmap('n', 'zj', 'goToNextReference')
vmap('n', 'zk', 'goToPreviousReference')
vmap('n', 'zc', 'closeReferenceSearch')

-- LSP
vmap('n', 'K', 'editor.action.showHover')
vmap('n', 'gd', 'editor.action.revealDefinition')
vmap('n', 'gi', 'editor.action.goToImplementation')
vmap('n', '<C-l>', 'editor.action.triggerParameterHints')
vmap('n', 'gr', 'editor.action.goToReferences')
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
