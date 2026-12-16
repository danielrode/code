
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
vim.cmd[[colorscheme tokyonight-moon]]  -- other themes: night, storm

-- Git gutter
vim.pack.add({'https://github.com/nvim-mini/mini.diff'})
require('mini.diff').setup {
    view = { style = 'number', },
}

-- Better comments
vim.pack.add({{
    src = 'https://github.com/numtostr/comment.nvim',
    version = 'master',
}})
require('Comment').setup()
-- vim.pack.add({{
--     src = 'https://github.com/folke/ts-comments.nvim',
--     version = 'stable',
-- }})
-- require("ts-comments").setup()

-- Auto bullet (lists)
vim.pack.add({{
    src = 'https://github.com/gaoDean/autolist.nvim',
    version = 'main',
}})
local al = require('autolist')
local list_patterns = {
    neorg_1 = "%-",
    neorg_2 = "%-%-",
    neorg_3 = "%-%-%-",
    neorg_4 = "%-%-%-%-",
    neorg_5 = "%-%-%-%-%-",
    unordered = "[-+*]", -- - + *
    digit = "%d+[.)]", -- 1. 2. 3.
    ascii = "%a[.)]", -- a) b) c)
    roman = "%u*[.)]", -- I. II. III.
    latex_item = "\\item",
}
al.setup {
    lists = {
        markdown = {
            list_patterns.unordered,
            list_patterns.digit,
            list_patterns.ascii,
            list_patterns.roman,
        },
        text = {
            list_patterns.unordered,
            list_patterns.digit,
            list_patterns.ascii,
            list_patterns.roman,
        },
        norg = {
            list_patterns.neorg_1,
            list_patterns.neorg_2,
            list_patterns.neorg_3,
            list_patterns.neorg_4,
            list_patterns.neorg_5,
        },
        tex = { list_patterns.latex_item },
        plaintex = { list_patterns.latex_item },
        [""] = {  -- Enable for unsaved plain buffers
            list_patterns.unordered,
            list_patterns.digit,
            list_patterns.ascii,
            list_patterns.roman,
        },
    },
}
vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "markdown",
        "text",
        "norg",
        "tex",
        "plaintex",
    },
    callback = function(event)
        vim.keymap.set("i", "<tab>", "<cmd>AutolistTab<cr>")
        vim.keymap.set("i", "<s-tab>", "<cmd>AutolistShiftTab<cr>")
        vim.keymap.set("i", "<CR>", "<CR><cmd>AutolistNewBullet<cr>")
        vim.keymap.set("n", "o", "o<cmd>AutolistNewBullet<cr>")
        vim.keymap.set("n", "O", "O<cmd>AutolistNewBulletBefore<cr>")
        vim.keymap.set("n", "<CR>", "<cmd>AutolistToggleCheckbox<cr><CR>")
        vim.keymap.set("n", "<leader>cp", al.cycle_prev_dr, { expr = true })
        vim.keymap.set("n", ">>", ">><cmd>AutolistRecalculate<cr>")
        vim.keymap.set("n", "<<", "<<<cmd>AutolistRecalculate<cr>")
        vim.keymap.set("n", "dd", "dd<cmd>AutolistRecalculate<cr>")
        vim.keymap.set("v", "d", "d<cmd>AutolistRecalculate<cr>")
    end,
})

-- Keybinding cheat sheet
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.clue',
    version = 'stable',
}})
local miniclue = require('mini.clue')
miniclue.setup {
    triggers = {
        -- Leader triggers
        { mode = { 'n', 'x' }, keys = '<Leader>' },
        -- `[` and `]` keys
        { mode = 'n', keys = '[' },
        { mode = 'n', keys = ']' },
        -- Built-in completion
        { mode = 'i', keys = '<C-x>' },
        -- `g` key
        { mode = { 'n', 'x' }, keys = 'g' },
        -- Marks
        { mode = { 'n', 'x' }, keys = "'" },
        { mode = { 'n', 'x' }, keys = '`' },
        -- Registers
        { mode = { 'n', 'x' }, keys = '"' },
        { mode = { 'i', 'c' }, keys = '<C-r>' },
        -- Window commands
        { mode = 'n', keys = '<C-w>' },
        -- `z` key
        { mode = { 'n', 'x' }, keys = 'z' },
    },
    clues = {
        -- todo Enhance this by adding descriptions for <Leader> mapping groups
        miniclue.gen_clues.square_brackets(),
        miniclue.gen_clues.builtin_completion(),
        miniclue.gen_clues.g(),
        miniclue.gen_clues.marks(),
        miniclue.gen_clues.registers(),
        miniclue.gen_clues.windows(),
        miniclue.gen_clues.z(),
    },
    window = {
        delay = 0,  -- milliseconds
    }
}

-- Select via indentation level
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.indentscope',
    version = 'stable',
}})
require('mini.indentscope').setup {
    draw = {
        -- Disable visual animation
        animation = require('mini.indentscope').gen_animation.none(),
        -- Disable drawing scope
        predicate = function(scope) return false end,
    },
    mappings = {
        -- Textobjects
        object_scope = 'ii',
        object_scope_with_border = 'ai',
        -- Motions (jump to respective border line; if not present - body line)
        goto_top = '[i',
        goto_bottom = ']i',
    },
}

-- Auto pairs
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

-- Surround selections
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.surround',
    version = 'stable',
}})
require('mini.surround').setup {
    mappings = {
        add = 'gsa', -- Add surrounding in Normal and Visual modes
        delete = 'gsd', -- Delete surrounding
        find = 'gsf', -- Find surrounding (to the right)
        find_left = 'gsF', -- Find surrounding (to the left)
        highlight = 'gsh', -- Highlight surrounding
        replace = 'gsr', -- Replace surrounding
    },
}

-- Spread arguments over lines, or consolidate to one line
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.splitjoin',
    version = 'stable',
}})
require('mini.splitjoin').setup {
    mappings = { toggle = 'gS', },
}

-- Fuzzy menus/selectors
vim.pack.add({
    {
        src = 'https://github.com/nvim-mini/mini.pick',
        version = 'stable',
    },
    {
        src = 'https://github.com/nvim-mini/mini.extra',
        version = 'stable',
    },

})
require('mini.extra').setup()
require('mini.pick').setup {
    mappings = {
        stop = '<Esc>',

        caret_left  = '<Left>',
        caret_right = '<Right>',
        move_start = '<Home>',

        -- choose            = '<CR>',
        choose            = '',
        choose_in_tabpage = '<CR>',
        choose_in_split   = '<C-Down>',
        choose_in_vsplit  = '<C-Right>',
        choose_marked     = '<C-CR>',

        delete_char       = '<BS>',
        delete_char_right = '<Del>',
        delete_left       = '<C-u>',
        delete_word       = '<C-w>',

        mark     = '<space>',
        mark_all = '<C-a>',
        refine_marked = '<M-Space>',

        toggle_preview = '<Tab>',
    },
}
vim.keymap.set(
    -- TODO use MiniExtra.pickers.git_files when in git repo
    {'n', 'v'},
    '<leader>f',
    '<cmd>Pick explorer cwd="."<CR>',
    { desc = "Files" }
)
vim.keymap.set(
    {'n', 'v'},
    '<leader>b',
    '<cmd>Pick buffers<CR>',
    { desc = "Buffers" }
)
vim.keymap.set(
    {'n', 'v'},
    '<leader>h',
    '<cmd>Pick help<CR>',
    { desc = "Help topics" }
)

-- Extend jump (f, F, t, T) to work on multiple lines
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.jump',
    version = 'stable',
}})
require('mini.jump').setup {
    -- Delay values (in ms)
    delay = {
        -- Delay between jump and highlighting all possible jumps
        highlight = 0,
        -- Delay between jump and automatic stop if idle (no jump is done)
        idle_stop = 4500,
    },
}

-- Text alignment
vim.pack.add({{
    src = 'https://github.com/nvim-mini/mini.align',
    version = 'stable',
}})
require('mini.align').setup {
    mappings = {
        start = 'ga',
        start_with_preview = 'gA',
    }
}

-- Hop/sneak/jump/leap navigation
vim.pack.add({{
    src = 'https://github.com/smoka7/hop.nvim',
    version = 'master',
}})
require('hop').setup {
    -- keys = 'etovxqpdygfblzhckisuran.;',
    keys = 'etovxqpdygfblzhckisuran',
    multi_windows = true,
}
vim.keymap.set({'n', 'v'}, 's', '<cmd>HopWord<CR>', { desc = 'Sneak' })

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
local tsto = require("nvim-treesitter-textobjects")
tsto.setup {
  select = {
    -- Automatically jump forward to textobj, similar to targets.vim
    lookahead = true,

    selection_modes = {
      ['@parameter.outer'] = 'v', -- charwise
      ['@function.outer'] = 'V', -- linewise
      ['@class.outer'] = '<c-v>', -- blockwise
    },
    include_surrounding_whitespace = false,
  },
}
-- You can use the capture groups defined in `textobjects.scm`
vim.keymap.set({ "x", "o" }, "am", function()
  tsto.select_textobject("@function.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "im", function()
  tsto.select_textobject("@function.inner", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ac", function()
  tsto.select_textobject("@class.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ic", function()
  tsto.select_textobject("@class.inner", "textobjects")
end)
-- You can also use captures from other query groups like `locals.scm`
-- vim.keymap.set({ "x", "o" }, "as", function()
--   tsto.select_textobject("@local.scope", "locals")
-- end)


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

-- True color (not needed for foot? TODO)
-- vim.opt.termguicolors = true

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

-- Prevent R indentation from being dumb (paren aligned)
vim.g.r_indent_align_args = 0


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

-- Delete empty lines within selection
vim.keymap.set(
    'v', 'gC',
    [[:g/^$/d<CR>]],
    { desc = "Condense (rm empty lines)" }
)

-- Visual select content that was just pasted
vim.keymap.set(
    {'n', 'v'}, '<leader>v',
    '`[v`]',
    { desc = "Select pasted" }
)

