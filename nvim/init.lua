
local opt = vim.opt

-- Leader = Space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Options
opt.number = true -- absolute line numbers
vim.wo.relativenumber = true -- cursor-centered line numbers
opt.cursorline = true -- highlight line with cursor
opt.scrolloff = 10 -- cursor stops N lines from the end

opt.signcolumn = "yes" -- reserves left col so that text doesn't shift when diagnostics appear
opt.wrap = false

opt.expandtab = true
opt.shiftwidth = 4 -- width of 1 indent level
opt.tabstop = 4 -- display width of an existing tab char
opt.softtabstop = 4 -- cols moved by Tab and Backspace while typing

opt.ignorecase = true
opt.smartcase = true -- case-sensitive search only when search contains a capital
opt.hlsearch = true -- highlight searches

opt.splitright = true
opt.splitbelow = true

opt.clipboard = "unnamedplus" -- needs wl-clipboard on Wayland
opt.mouse = "" -- disable mouse support

opt.laststatus = 3 -- one statusline for the whole window layout
opt.showmode = false -- the mode is shown in the bar instead

opt.undofile = true       -- undo history persists after closing the file
opt.confirm = true        -- prompts to save instead of failing on :q with unsaved changes
opt.inccommand = "split"  -- previews :s substitutions live in a split

local map = vim.keymap.set

-- Keymaps
map("n", "<C-e>", "<cmd>Explore<CR>", { desc = "Open file explorer" })
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Themes with 'habamax' fallback
vim.pack.add({"https://github.com/sainnhe/gruvbox-material.git"})
local ok = pcall(vim.cmd, "colorscheme gruvbox-material")
if not ok then vim.cmd("colorscheme habamax") end

-- Completion (blink.cmp): first item preselected, Enter accepts
vim.pack.add({
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
    keymap = { preset = "enter" },
    completion = {
        list = { selection = { preselect = true, auto_insert = false } },
        documentation = { auto_show = true },
    },
    sources = { default = { "lsp", "path", "buffer" } },
})

-- LSP
-- Tell every server what blink supports (snippets, resolve, etc.). Must come before enable().
vim.lsp.config("*", {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("rust_analyzer", {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", "rust-project.json", ".git" },
    settings = {
        ["rust-analyzer"] = {
            checkOnSave = true, -- runs check on every save
            check = {
                command = "clippy",
                allTargets = false, -- skip tests, examples and benches
            },
            cargo = { allFeatures = true },
            procMacro = { enable = true },
            completion = {
                autoimport = { enable = true },
                callable = { snippets = "fill_arguments" },
                postfix = { enable = true },
            },
        },
    },
})

vim.lsp.enable("rust_analyzer")
vim.lsp.enable("csharp_ls")

vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
    float = { border = "rounded" },
})

local function diagnostic_colors()
    local hl = vim.api.nvim_set_hl
    hl(0, "DiagnosticVirtualTextError", { fg = "#ff6b6b", italic = true })
    hl(0, "DiagnosticVirtualTextWarn",  { fg = "#e0af68", italic = true })
    hl(0, "DiagnosticVirtualTextInfo",  { fg = "#7dcfff" })
    hl(0, "DiagnosticVirtualTextHint",  { fg = "#9ece6a" })
end

diagnostic_colors()

-- Reapply colors if the colorscheme changes later
vim.api.nvim_create_autocmd("ColorScheme", { callback = diagnostic_colors })

-- Runs only in buffers where a server has attached
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Go to definition" })
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { buffer = ev.buf, desc = "Line diagnostics" })
    end,
})

-- Autopairs
vim.pack.add({ "https://github.com/windwp/nvim-autopairs" })
require("nvim-autopairs").setup({})

vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })
require("lualine").setup({
    options = {
        theme = "auto", -- follows your colorscheme
        globalstatus = true, -- one bar for the whole layout
        section_separators = "",
        component_separators = "|",
    },
    sections = {
        lualine_a = { "mode" }, -- NORMAL, INSERT, ...
        lualine_b = { { "filename", path = 1 } }, -- path relative to the current directory
        lualine_c = { "diff" }, -- added / modified / removed lines vs git
        lualine_x = { "diagnostics" }, -- LSP errors, warnings, info, hints
        lualine_y = { "filetype" }, -- rust, markdown, ...
        lualine_z = {
            function() -- cursor position as a percent of the file
                return math.floor(vim.fn.line(".") / vim.fn.line("$") * 100) .. "%%"
            end,
        },
    },
})

-- Runs :TSUpdate after nvim-treesitter is installed or updated, so parsers match the plugin.
-- Must be defined before vim.pack.add.
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local d = ev.data
        if d.spec.name == "nvim-treesitter" and (d.kind == "install" or d.kind == "update") then
            if not d.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })

-- Parsers are installed in the background and only built once
require("nvim-treesitter").install({
    "rust", "toml", "markdown", "markdown_inline", "lua", "vim", "vimdoc",
})

-- Highlighting is not automatic on the main branch; pcall skips filetypes without a parser
vim.api.nvim_create_autocmd("FileType", {
    callback = function() pcall(vim.treesitter.start) end,
})

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim", -- helper library Telescope requires
    { src = "https://github.com/nvim-telescope/telescope.nvim", version = "master" },
})

local builtin = require("telescope.builtin")
map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
map("n", "<leader>fg", builtin.live_grep, { desc = "Search text in project" })
map("n", "<leader>fb", builtin.buffers, { desc = "Open buffers" })

vim.pack.add({ "https://github.com/kylechui/nvim-surround" })
require("nvim-surround").setup({})

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Briefly highlights yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function() vim.hl.hl_op({highgroup ='Visual', timeout = 200}) end,
})

-- Restores the cursor to the position stored in the '"' mark when a file is opened
vim.api.nvim_create_autocmd("BufReadPost", {
    group = augroup,
    callback = function(ev)
        local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Format .rs files on save
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.rs",
    callback = function() vim.lsp.buf.format({ async = false }) end,
})

-- Spellcheck
local spell_dir = vim.fn.stdpath("config") .. "/spell"
local name = vim.bo.filetype == "rust" and "rust" or "en"

vim.fn.mkdir(spell_dir, "p")
-- Rebuilds the compiled dictionary at startup if needed
local add = spell_dir .. "/en.utf-8.add"
if vim.fn.filereadable(add) == 1
    and vim.fn.getftime(add) > vim.fn.getftime(add .. ".spl") then
    vim.cmd("silent mkspell! " .. vim.fn.fnameescape(add))
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "text", "gitcommit", "rust" },
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = "en_us"
        vim.opt_local.spelloptions:append("camel") -- check CamelCase parts separately
        vim.opt_local.spellfile = spell_dir .. "/" .. name .. ".utf-8.add"
    end,
})

-- Commands (normal mode, cursor on the word)
-- 'zg' add to the dictionary
-- 'zug' undo add to the dictionary
-- 'zw' mark as misspelled
-- 'z=' suggest corrections
-- ']s' / '[s' next / previous mispelling


-- Disable arrowkeys
-- See https://mailslurp.com/blog/vim-hard-mode/
local hardmode = false
if hardmode then
    -- Show an error message if a disabled key is pressed
    local msg = [[<cmd>echohl Error | echo "KEY DISABLED" | echohl None<CR>]]

    -- Disable arrow keys in insert mode with a styled message
    vim.api.nvim_set_keymap('i', '<Up>', '<C-o>' .. msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('i', '<Down>', '<C-o>' .. msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('i', '<Left>', '<C-o>' .. msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('i', '<Right>', '<C-o>' .. msg, { noremap = true, silent = false })

    -- Disable arrow keys in normal mode with a styled message
    vim.api.nvim_set_keymap('n', '<Up>', msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('n', '<Down>', msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('n', '<Left>', msg, { noremap = true, silent = false })
    vim.api.nvim_set_keymap('n', '<Right>', msg, { noremap = true, silent = false })
end
