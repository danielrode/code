
-------------------------------------------------------------------------------
-- Pre Plugin Options
----

-- Set leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"


-------------------------------------------------------------------------------
-- Plugins
----

-- Theme
vim.pack.add({{
    src = 'https://github.com/folke/tokyonight.nvim',
    version = 'stable',
}})
-- vim.cmd[[colorscheme tokyonight-night]]
-- vim.cmd[[colorscheme tokyonight-storm]]
vim.cmd[[colorscheme tokyonight-moon]]

-- Git gutter
-- vim.pack.add({{
--     src = 'https://github.com/lewis6991/gitsigns.nvim',
--     version = 'release',
-- }})
vim.pack.add({'https://github.com/nvim-mini/mini.diff'})
require('mini.diff').setup {
    view = { style = 'number', },
}

-- Better comments
vim.pack.add({{
    src = 'https://github.com/folke/ts-comments.nvim',
    version = 'stable',
}})
require("ts-comments").setup()

-- Auto bullet (lists)
vim.pack.add({{
    src = 'https://github.com/gaoDean/autolist.nvim',
    version = 'stable',
}})
require("autolist").setup()

-- Keybinding cheat sheet
vim.pack.add({{
    src = 'https://github.com/folke/which-key.nvim',
    version = 'stable',
}})
require("which-key").setup()

-- Select via indentation level
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.indentscope',
    version = 'stable',
}})
require('mini.indentscope').setup({
    draw = {
        -- Disable visual animation
        animation = require('mini.indentscope').gen_animation.none(),
        -- Disable drawing scope
        predicate = function(scope) return false end,
    }
})

-- Auto insert corresponding character for pairs
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.pairs',
    version = 'stable',
}})
require('mini.pairs').setup()

-- Better text objects
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.ai',
    version = 'stable',
}})
require('mini.ai').setup()

-- Surround keybindings
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.surround',
    version = 'stable',
}})
require('mini.surround').setup()

-- Pretty bufferline
vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim'
})
require('lualine').setup()

-- Treesitter
vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
})
require("nvim-treesitter").setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})
require('nvim-treesitter').install {
    "bash",
    "c",
    "diff",
    "html",
    "javascript",
    "jsdoc",
    "json",
    "lua",
    "luadoc",
    "luap",
    "markdown",
    "markdown_inline",
    "printf",
    "python",
    "query",
    "regex",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "xml",
    "yaml",
}

-- Fuzzy menus/selectors
vim.pack.add({
    'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-telescope/telescope.nvim',
    'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
})
require('telescope').setup{
    defaults = {
        mappings = {
            i = {
                -- Open file in new tab
                ["<CR>"] = require("telescope.actions").select_tab,
                -- Prevent needing to double-escape to exit menu
                ["<Esc>"] = require("telescope.actions").close,
            },
            n = {
                -- Open file in new tab
                ["<CR>"] = require("telescope.actions").select_tab,
            },
        },
    },
    pickers = {
        find_files = {
            mappings = {
                i = {
                    -- Open file in new tab
                    ["<CR>"] = require("telescope.actions").select_tab,
                },
            },
        },
    },
}
vim.keymap.set('n', '<leader>ff', require("telescope.builtin").find_files,
    { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', require("telescope.builtin").live_grep,
    { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', require("telescope.builtin").buffers,
    { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', require("telescope.builtin").help_tags,
    { desc = 'Telescope help tags' })


-------------------------------------------------------------------------------
-- Post Plugin Options
----

-- Allow Left arrow key to wrap to the previous line
vim.opt.whichwrap:append("<>")  -- normal and visual modes
vim.opt.whichwrap:append("[]")  -- insert and replace modes

-- Combine git gutter and line number column (if there is space)
vim.opt.signcolumn = "number"

-- Tabs as spaces
vim.opt.expandtab = true   -- Convert tabs to spaces
vim.opt.tabstop = 4        -- Number of spaces that equal a 'tab'
vim.opt.shiftwidth = 4     -- Number of spaces for indentation (by default)
vim.opt.softtabstop = 4    -- Number of spaces a tab equals while editing

-- Yank to system clipboard
vim.opt.clipboard = "unnamedplus"

-- Soft wrap text
vim.opt.wrap = true
vim.opt.linebreak = true    -- Wrap on whitespace (not mid-word)
vim.opt.breakindent = true  -- Match indentation level

-- Set visual ruler
vim.opt.colorcolumn = "80"

-- Enable line-numbering
vim.opt.number = true
vim.opt.relativenumber = false

-- Enable smart-case searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- True color (not needed for foot? todo)
-- vim.opt.termguicolors = true

-- Cursor shapes per mode
-- vim.opt.guicursor = {
--     "n-v-c:block",
--     "i-ci-ve:ver25",
--     "r-cr:hor20"
-- }

-- Tame Python auto indentation behavior
-- https://neovim.io/doc/user/indent/#_python
vim.g.python_indent = {
    open_paren = 'shiftwidth()',
    nested_paren = 'shiftwidth()',
    continue = 'shiftwidth()',
    closed_paren_align_last_line = false,
}

-- Remove trailing whitespace on save
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
    pattern = {"*"},
    callback = function(ev)
        save_cursor = vim.fn.getpos(".")
        vim.cmd([[%s/\s\+$//e]])
        vim.fn.setpos(".", save_cursor)
    end,
})


-------------------------------------------------------------------------------
-- Keybindings
----

-- Save and quit
vim.keymap.set({'n', 'i', 'v'}, '<C-d>', '<cmd>qa<CR>', { desc = "Quit all" })
vim.keymap.set({'n', 'v'}, '<C-q>', '<cmd>qa<CR>', { desc = "Quit all" })
vim.keymap.set(
    {'n', 'i', 'v'}, '<C-s>', '<cmd>w<CR><Esc>', { desc = "Save file" }
)

-- Undo redo
vim.keymap.set('n', 'U', '<C-r>', {
    noremap = true, silent = true, desc = "Redo"
})

-- Insert date/time
local insert_date = function()
    local date_str = os.date("%Y-%m-%d %H:%M")
    vim.api.nvim_put({date_str}, 'c', true, true)
end
vim.keymap.set(
    {'n', 'i'},
    '<F3>',
    insert_date,
    { desc = "Insert current date/time" })

vim.keymap.set('v', '<F3>', function()
    vim.cmd('normal! d')
    insert_date()
    end, { desc = "Replace selection with date" })

-- Toggle comments
vim.keymap.set({'n'}, '<C-/>', 'gcc',
    { remap = true, desc = "Toggle comment" })
vim.keymap.set({'v'}, '<C-/>', 'gc',
    { remap = true, desc = "Toggle comment" })

-- Sort
vim.keymap.set('n', '<F9>', ':%sort<CR>', { desc = "Sort file" })
vim.keymap.set('v', '<F9>', ':sort<CR>', { desc = "Sort selection" })

-- Toggle soft wrap
vim.keymap.set({'n', 'i', 'v'}, '<F10>', function()
    vim.wo.wrap = not vim.wo.wrap
    print("Soft wrap: " .. tostring(vim.wo.wrap))
end, { desc = "Toggle soft wrap" })

-- Buffer (tab) management
vim.keymap.set(
    'n', 'gn', '<cmd>tabnext<CR>', { desc = "Next buffer" })
vim.keymap.set(
    'n', 'gN', '<cmd>tabNext<CR>', { desc = "Previous buffer" })
vim.keymap.set(
    'n', '<leader>x', '<cmd>bdelete<CR>', { desc = "Close buffer" })
vim.keymap.set(
    'n', '<leader>X', '<cmd>bdelete!<CR>',
    { desc = "Force close buffer" })

-- Delete selection without yanking
vim.keymap.set({'n', 'v'}, '<Del>', '"_x',
    { desc = "Delete without yank" })

-- Allow Delete key to delete empty line under cursor in normal mode
vim.keymap.set('n', { 'x', '<Del>' }, function()
    if vim.api.nvim_get_current_line():match("^%s*$") then
      return '"_dd'  -- Don't copy (use black hole registry)
    else
      return 'x'
    end
end, { expr = true, silent = true, desc = "Delete current empty line" })

-- Delete line(s)
vim.keymap.set({ 'n', 'x' }, '<S-Del>', 'Vx', { desc = 'Delete line' })
vim.keymap.set('i', '<S-Del>', '<C-o>"_dd', { desc = 'Delete line' })
vim.keymap.set('v', '<S-Del>', 'Vx', { desc = 'Delete line' })

-- Copy current file path to Wayland clipboard
vim.keymap.set('n', '<leader>Ay', function()
    local filepath = vim.fn.expand('%:p')
    vim.fn.system('wl-copy', filepath)
    print("Copied path to clipboard: " .. filepath)
    end, { desc = "Copy file path to Wayland clipboard" })

-- Hard-wrap (reflow) text
vim.keymap.set('n', '<C-,>', 'gqq', { desc = "Reflow line" })
vim.keymap.set('v', '<C-,>', 'gq', { desc = "Reflow selection" })

-- Markdown Paste command (<space>p)
vim.keymap.set(
    {'n', 'v'},
    '<leader>p',
    ':r !md-paste<CR>',
    { desc = "Paste markdown output" })

-- Replace selection with clipboard contents
vim.keymap.set({'v'}, 'R', '"_c<C-r>+<esc>`[v`]h',
    { desc = 'Replace selection with clipboard contents' })

