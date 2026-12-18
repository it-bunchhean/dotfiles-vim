-- Lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

-- Leader must be set BEFORE lazy loads plugins
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

vim.keymap.set('n', 'H', '^', { noremap = true, silent = true })
vim.keymap.set('n', 'L', '$', { noremap = true, silent = true })

-- Disable netrw early (required by nvim-tree)
vim.g.loaded_netrw       = 1
vim.g.loaded_netrwPlugin = 1

-- Plugins
require("lazy").setup({

    -- Colorscheme: luna.nvim
    {
        "wtfox/luna.nvim",
        lazy     = false,
        priority = 1000,
    },

    -- Java / Kotlin: IntelliJ LSP (experimental, needs Neovim 0.11+)
    -- Must NOT be lazy-loaded by filetype, it imports the project at startup.
    {
        "JetBrains/intellij-lsp.nvim",
        lazy         = false,
        dependencies = { "mfussenegger/nvim-dap" }, -- optional: run & debug
        opts = {
            accept_eula = true,  -- read EULA.txt in the downloaded bundle first
            -- default_sdk = "/path/to/jdk-21", -- JDK for projects that don't configure one

            -- nvim-cmp handles completion, so turn off the plugin's own menu/<CR> handling
            autotrigger             = false,
            word_triggers           = false,
            enter_accepts_completion = false,

            -- keep your luna colorscheme instead of the bundled islands-dark
            colorscheme = false,
        },
    },

    -- Go LSP + tooling (go.nvim pulls in nvim-lspconfig itself)
    {
        "ray-x/go.nvim",
        dependencies = {
            "ray-x/guihua.lua",
            "neovim/nvim-lspconfig",
            "nvim-treesitter/nvim-treesitter",
        },
        ft    = { "go", "gomod", "gowork", "gotmpl" },
        build = ':lua require("go.install").update_all_sync()',
        config = function()
            require("go").setup({
                lsp_cfg      = true,
                lsp_gofumpt  = true,
                lsp_on_attach = function(client, bufnr)
                    local opts = { silent = true, buffer = bufnr }
                    vim.keymap.set("n", "<leader>gr", "<cmd>GoRun<CR>",        opts)
                    vim.keymap.set("n", "<leader>gt", "<cmd>GoTest<CR>",       opts)
                    vim.keymap.set("n", "<leader>gi", "<cmd>GoImports<CR>",    opts)
                    vim.keymap.set("n", "<leader>gf", "<cmd>GoFmt<CR>",        opts)
                    vim.keymap.set("n", "<leader>ga", "<cmd>GoAlt<CR>",        opts)
                    vim.keymap.set("n", "<leader>gc", "<cmd>GoCoverage<CR>",   opts)
                    vim.keymap.set("n", "<leader>ge", "<cmd>GoIfErr<CR>",      opts)
                    vim.keymap.set("n", "<leader>gS", "<cmd>GoFillStruct<CR>", opts)
                end,
                lsp_codelens            = true,
                lsp_document_formatting = true,
                lsp_inlay_hints         = { enable = false },
                diagnostic = {
                    hdlr             = true,
                    underline        = true,
                    virtual_text     = { space = 2 },
                    signs            = true,
                    update_in_insert = false,
                },
            })
        end,
    },

    -- Auto close brackets / braces / quotes
    {
        "windwp/nvim-autopairs",
        event        = "InsertEnter",
        dependencies = { "hrsh7th/nvim-cmp" },
        config = function()
            require("nvim-autopairs").setup({
                check_ts         = true,
                ts_config        = {
                    lua  = { "string" },
                    go   = { "string" },
                    java = { "string" },
                },
                disable_filetype = { "TelescopePrompt", "vim" },
                fast_wrap        = {
                    map            = "<M-e>",
                    chars          = { "{", "[", "(", '"', "'" },
                    pattern        = [=[[%'%"%>%]%)%}%,]]=],
                    end_key        = "$",
                    keys           = "qwertyuiopzxcvbnmasdfghjkl",
                    check_comma    = true,
                    highlight      = "Search",
                    highlight_grey = "Comment",
                },
            })

            local cmp_autopairs = require("nvim-autopairs.completion.cmp")
            local ok_cmp, cmp   = pcall(require, "cmp")
            if ok_cmp then
                cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
            end
        end,
    },

    -- Autocomplete
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp     = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"]     = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"]      = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- File Explorer
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            require("nvim-tree").setup({
                hijack_cursor       = true,
                update_focused_file = { enable = true },
                view                = { width = 60, side = "left" },
                renderer = {
                    icons = {
                        show = {
                            file         = true,
                            folder       = true,
                            folder_arrow = true,
                            git          = true,
                        },
                    },
                },
            })
        end,
    },

    -- Telescope
    {
        "nvim-telescope/telescope.nvim",
        branch       = "0.1.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        config = function()
            local telescope = require("telescope")
            local actions   = require("telescope.actions")

            telescope.setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<C-k>"] = actions.move_selection_previous,
                            ["<C-j>"] = actions.move_selection_next,
                            ["<C-n>"] = actions.send_selected_to_qflist + actions.open_qflist,
                            ["<Esc>"] = actions.close,
                        },
                    },

                    file_ignore_patterns = {
                        "node_modules",
                        ".git/",
                        "target/",
                    },

                    path_display = { "truncate" },

                    preview = {
                        treesitter = false,
                    },
                },
            })

            pcall(telescope.load_extension, "fzf")
        end,
    },

})

-- General settings
vim.opt.nu             = true
vim.opt.number = true
vim.opt.tabstop        = 4
vim.opt.softtabstop    = 4
vim.opt.shiftwidth     = 4
vim.opt.expandtab      = true
vim.opt.smartindent    = true
vim.opt.wrap           = false
vim.opt.swapfile       = false
vim.opt.backup         = false
vim.opt.undodir        = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile       = true
vim.opt.hlsearch       = false
vim.opt.termguicolors  = true
vim.opt.scrolloff      = 8
vim.opt.signcolumn     = "yes"
vim.opt.isfname:append("@-@")
vim.opt.updatetime     = 50
vim.opt.ignorecase     = true
vim.opt.smartcase      = true
vim.opt.autowriteall   = true
vim.opt.clipboard      = "unnamedplus"
vim.opt.background     = "dark"
vim.cmd.colorscheme("luna")

-- LSP on_attach keymaps (global)
-- Neovim 0.11 already provides: grn (rename), gra (code action), gri, grr, K, [d / ]d
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local opts = { buffer = ev.buf, silent = true }
        vim.keymap.set("n", "gd",         vim.lsp.buf.definition,     opts)
        vim.keymap.set("n", "gD",         vim.lsp.buf.declaration,    opts)
        vim.keymap.set("n", "gi",         vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,         opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action,    opts)
        vim.keymap.set("n", "<leader>f",  vim.lsp.buf.format,         opts)
        -- was <leader>d; moved because intellij-lsp uses <leader>d* for debugging
        vim.keymap.set("n", "gl",         vim.diagnostic.open_float,  opts)
    end,
})

-- Keymaps
local keymap = vim.keymap

keymap.set("i", "jk",        "<Esc>")
keymap.set("n", "<leader>w", ":w<CR>")
keymap.set("n", "<leader>q", ":q<CR>")
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

-- Telescope keymaps
local tel_ok, builtin = pcall(require, "telescope.builtin")
if tel_ok then
    keymap.set("n", "<leader>ff", builtin.find_files)
    keymap.set("n", "<leader>fg", builtin.live_grep)
    keymap.set("n", "<leader>fb", builtin.buffers)
    keymap.set("n", "<leader>fh", builtin.help_tags)
    keymap.set("n", "<leader>fr", builtin.oldfiles)
end

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function() vim.highlight.on_yank() end,
})

-- Go: real tabs (gofmt/gofumpt standard)
vim.api.nvim_create_autocmd("FileType", {
    pattern  = "go",
    callback = function()
        vim.opt_local.expandtab  = false
        vim.opt_local.tabstop    = 4
        vim.opt_local.shiftwidth = 4
    end,
})
