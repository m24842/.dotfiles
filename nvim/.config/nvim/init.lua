-- General settings
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftround = true
vim.opt.autoindent = true
vim.opt.scrolloff = 8
vim.opt.clipboard = "unnamedplus"
vim.g.clipboard = "osc52"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldopen:remove({ "hor", "search" })
vim.opt.number = true
vim.opt.updatetime = 400
vim.opt.guicursor:append("t-v:blinkon0")
vim.opt.mouse = 'a'
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Keymaps
vim.keymap.set("n", "<leader>/", ":let @+ = expand('%:p')<CR>", { desc = "Copy absolute file path" })
vim.keymap.set("n", "<Esc>", "<CMD>nohlsearch<CR>", { desc = "Clear search highlights" })
vim.keymap.set("n", "<leader>d", function() Snacks.dashboard() end, { desc = "Go to Dashboard" })
vim.keymap.set("n", "K", function()
    vim.lsp.buf.hover({ 
        border = "rounded",
        max_width = 80,
        max_height = 10,
    })
end, { desc = "Show docs" })
vim.keymap.set("n", "<D-S-L>", ":<C-u>call vm#commands#find_all(0, 1)<CR>", {
    desc = "VM: Select all word matches"
})
vim.keymap.set("n", "<C-S-L>", ":<C-u>call vm#commands#find_all(0, 1)<CR>", {
    desc = "VM: Select all word matches"
})
vim.keymap.set("x", "<D-S-L>", "<Plug>(VM-Visual-All)", {
    desc = "VM: Select all matches for visual selection"
})
vim.keymap.set("x", "<C-S-L>", "<Plug>(VM-Visual-All)", {
    desc = "VM: Select all matches for visual selection"
})
vim.keymap.set("n", "<leader>to", "<CMD>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tx", "<CMD>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", function()
    local count = vim.v.count1
    local current = vim.fn.tabpagenr()
    local total = vim.fn.tabpagenr("$")
    local target = ((current - 1 + count) % total) + 1
    vim.cmd("tabnext " .. target)
end, { desc = "Go to next tab" })
vim.keymap.set("n", "<leader>tp", function()
    vim.cmd("tabprevious " .. vim.v.count1)
end, { desc = "Go to previous tab" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })

-- Terminal keymaps
vim.keymap.set("t", "<D-k>", [[<C-l>]], { noremap = true, silent = true, desc = "Clear terminal" })
vim.keymap.set("t", "<C-S-Up>", function() vim.cmd("resize +2") end, { desc = "Increase terminal height" })
vim.keymap.set("t", "<C-S-Down>", function() vim.cmd("resize -2") end, { desc = "Decrease terminal height" })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { silent = true, desc = "Exit terminal mode" })

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
vim.env.SNACKS_KITTY = "true"
require("lazy").setup({
    spec = {
        {
            "rose-pine/neovim",
            name = "rose-pine",
            priority = 1001,
            opts = {
                highlight_groups = {
                    SnacksDashboardHeader = { fg = "love", bold = true },
                    SnacksDashboardKey  = { fg = "love", bold = true },
                    SnacksDashboardFooter = { fg = "love", bold = true },
                },
            },
            config = function(_, opts)
                require("rose-pine").setup(opts)
                vim.cmd("colorscheme rose-pine")
            end
        },
        {
            "folke/snacks.nvim",
            priority = 1000,
            lazy = false,
            opts = {
                bigfile = { enabled = true },
                dashboard = {
                    enabled = true,
                    preset = {
                        header = [[
                                                                   
      ████ ██████           █████      ██                 btw
     ███████████             █████                            
     █████████ ███████████████████ ███   ███████████  
    █████████  ███    █████████████ █████ ██████████████  
   █████████ ██████████ █████████ █████ █████ ████ █████  
 ███████████ ███    ███ █████████ █████ █████ ████ █████ 
██████  █████████████████████ ████ █████ █████ ████ ██████]],
                        keys = {
                            { icon = "", key = "c", desc = "config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})", hidden = true },
                            { icon = "", key = "L", desc= "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil, hidden = true },
                            { icon = "", key = "q", desc = "quit", action = ":qa", hidden = true  },
                        },
                    },
                    sections = {
                        { section = "header" },
                        {
                            align = "center",
                            padding = 1,
                            text = {
                                { "  Update ", hl = "@property" },
                                { "  Sessions ", hl = "@variable.builtin" },
                                { "  Last Session ", hl = "@property" },
                                { "  Files ", hl = "@variable.builtin" },
                                { "  Recent ", hl = "@property" },
                            },
                        },
                        {
                            text = {
                                { "󰏓 ", hl = "@variable.builtin" },
                                { "Projects", hl = "@variable.builtin" },
                            },
                        },
                        { section = "projects", indent = 2, padding = 1 },
                        {
                            text = {
                                { " ", hl = "@variable.builtin" },
                                { "Recent Files", hl = "@variable.builtin" },
                            },
                        },
                        { section = "recent_files", indent = 2, padding = 1 },
                        { section = "startup", icon = " ", padding = 1 },
                        { section = "keys" },
                    },
                },
                explorer = {
                    replace_netrw = true,
                    trash = true,
                },
                picker = {
                    enabled = true,
                    exclude = {
                        "**/.venv/**",
                        "**/__pycache__/**",
                        "**/.git/**",
                        "**/.DS_Store",
                    },
                    sources = {
                        explorer = {
                            hidden = true,
                            ignored = true,
                            exclude = {
                                "**/__pycache__",
                                "**/.git",
                                "**/.DS_Store",
                            },
                        },
                        files = {
                            hidden = true,
                            ignored = true,
                        },
                        grep = {
                            hidden = true,
                            ignored = true,
                        },
                        lsp_symbols = {
                            filter = {
                                systemverilog = {
                                    "Class",
                                    "Constructor",
                                    "Enum",
                                    "Field",
                                    "Function",
                                    "Interface",
                                    "Method",
                                    "Module",
                                    "Namespace",
                                    "Package",
                                    "Property",
                                    "Struct",
                                    "Trait",
                                    "Variable",
                                },
                            },
                        },
                    }
                },
                image = { enabled = true, backend = "kitty" },
                indent = { enabled = true },
                input = { enabled = true },
                notifier = { enabled = true },
                quickfile = { enabled = true },
                scope = { enabled = true },
                scroll = { enabled = true },
                statuscolumn = { enabled = true },
                words = { enabled = true },
            },
            keys = {
                -- Workspace navigation
                { "<D-/>", function() Snacks.explorer() end, desc = "File Explorer" },
                { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Search" },
                { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
                { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
                { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
                { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
                { "<leader>fg", function() Snacks.picker.grep() end, desc = "Live Grep" },

                -- Buffer navigation
                { "<leader>fl", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
                { "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "Document Symbols" },
                { "<leader>sr", function() Snacks.picker.lsp_references() end, desc = "References" },
                { "<leader>st", function() Snacks.picker.treesitter() end, desc = "Treesitter Symbols" },
                { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
                { "<leader>.", function() Snacks.scratch() end, desc = "Scratch Buffer" },

                -- Git
                { "<leader>gg", function() Snacks.lazygit() end, desc = "LazyGit" },
                { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
                { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
            },
        },
        {
            "nvim-treesitter/nvim-treesitter",
            branch = "main",
            lazy = false,
            build = ":TSUpdate",
            config = function()
                require("nvim-treesitter").setup()

                require("nvim-treesitter").install({
                    "bash",
                    "c",
                    "cpp",
                    "css",
                    "dockerfile",
                    "go",
                    "html",
                    "javascript",
                    "json",
                    "lua",
                    "markdown",
                    "python",
                    "rust",
                    "sql",
                    "toml",
                    "typescript",
                    "systemverilog",
                    "vim",
                })

                vim.api.nvim_create_autocmd("FileType", {
                    callback = function()
                        pcall(vim.treesitter.start)
                    end,
                })
            end,
        },
        {
            "windwp/nvim-autopairs",
            event = "InsertEnter",
            config = true
        },
        {
            "folke/which-key.nvim",
            event = "VeryLazy",
            opts = {},
            keys = {
                {
                    "<leader>?",
                    function()
                        require("which-key").show({ global = false })
                    end,
                    desc = "Buffer Local Keymaps (which-key)",
                },
            },
        },
        {
            "akinsho/toggleterm.nvim",
            version = "*",
            config = true,
            opts = {
                size = 14,
                open_mapping = [[<D-\>]],
                hide_numbers = true,
                shade_terminals = true,
                shading_factor = 50,
                start_in_insert = true,
                insert_mappings = true,
                terminal_mappings = true,
                persist_size = true,
                direction = "horizontal",
                close_on_exit = true,
                shell = vim.o.shell,
                autochdir = true,
            },
        },
        {
            "williamboman/mason.nvim",
            config = true
        },
        {
            "neovim/nvim-lspconfig",
            dependencies = { "williamboman/mason-lspconfig.nvim", "saghen/blink.cmp" },
            config = function()
                vim.api.nvim_create_autocmd("LspAttach", {
                    callback = function(args)
                        local opts = { buffer = args.buf, silent = true }

                        opts.desc = "Go to Definition"
                        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                        
                        opts.desc = "Go to Declaration"
                        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
                    end,
                })

                vim.lsp.config("*", {
                    capabilities = require("blink.cmp").get_lsp_capabilities(),
                })

                vim.lsp.config("basedpyright", {
                    cmd_env = {
                        NODE_OPTIONS = "--max-old-space-size=8192"
                    },
                    root_markers = {
                        ".git",
                    },
                    settings = {
                        basedpyright = {
                            analysis = {
                                useLibraryCodeForTypes = true,
                                diagnosticMode = "openFilesOnly",
                                exclude = {
                                    "**/node_modules",
                                    "**/__pycache__",
                                    "**/.venv",
                                    "**/venv",
                                    "**/build",
                                    "**/dist",
                                    "**/.git",
                                },
                            }
                        }
                    }
                })

                vim.lsp.config("lua_ls", {})
                vim.lsp.config("ts_ls", {})
                vim.lsp.config("clangd", {})
                vim.lsp.config("slang_server", {})

                require("mason-lspconfig").setup({
                    ensure_installed = {
                        "lua_ls",
                        "basedpyright",
                        "ts_ls",
                        "clangd",
                        "slang_server",
                    },
                })

                vim.lsp.enable({
                    "lua_ls",
                    "basedpyright",
                    "ts_ls",
                    "clangd",
                    "slang_server",
                })
            end
        },
        {
            "zbirenbaum/copilot.lua",
            cmd = "Copilot",
            event = "InsertEnter",
            opts = {
                suggestion = {
                    enabled = true,
                    auto_trigger = true,
                    debounce = 75,
                    keymap = {
                        accept = false,
                        next = false,
                        prev = false,
                        dismiss = false,
                    },
                },
                panel = { enabled = false },
                server_opts_overrides = {
                    trace = "off",
                    settings = {
                        advanced = {
                            indexingEnabled = false, 
                        }
                    }
                }
            },
            config = function(_, opts)
                require("copilot").setup(opts)
                local suggestion = require("copilot.suggestion")
                local map = function(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { silent = true, desc = "Copilot: " .. desc })
                end
                map("i", "<D-l>", function() suggestion.accept() end, "Accept")
                map("i", "<M-l>", function() suggestion.accept() end, "Accept")
                map("i", "<M-]>", function() suggestion.next() end, "Next")
                map("i", "<M-[>", function() suggestion.prev() end, "Prev")
                map("i", "<C-]>", function() suggestion.dismiss() end, "Dismiss")
            end,
        },
        { 
            "mg979/vim-visual-multi", 
            branch = "master",
            init = function()
                vim.g.VM_leader = ","
                vim.g.VM_show_warnings = 0
            end
        },
        {
            "saghen/blink.cmp",
            version = "*",
            opts = {
                keymap = { preset = "default" },
                sources = {
                    default = { "lsp", "path", "snippets" },
                },
                completion = {
                    menu = { border = "rounded" },
                    documentation = { auto_show = true, window = { border = "rounded" } },
                },
                signature = { enabled = true, window = { border = "rounded" } },
            },
        },
        {
            "amitds1997/remote-nvim.nvim",
            version = "*",
            dependencies = {
                "nvim-lua/plenary.nvim",
                "MunifTanjim/nui.nvim",
                "nvim-telescope/telescope.nvim",
            },
            keys = {
                { "<leader>rs", "<CMD>RemoteStart<CR>", desc = "RemoteStart" },
                { "<leader>rS", ":RemoteStop ", desc = "RemoteStop" },
                { "<leader>rc", ":RemoteConfigDel ", desc = "RemoteConfigDel" },
                { "<leader>rC", ":RemoteCleanup ", desc = "RemoteCleanup" },
            },
            opts = {
                client_callback = function(port, _)
                    local cmd = ("ghostty -e nvim --remote-ui --server localhost:%s"):format(port)
                    vim.fn.jobstart(cmd, {
                        detach = true,
                        on_exit = function(job_id, exit_code, event_type)
                            print("Client", job_id, "exited with code", exit_code, "Event type:", event_type)
                        end,
                    })
                end,
            },
        },
        {
            "folke/flash.nvim",
            event = "VeryLazy",
            ---@type Flash.Config
            opts = {},
            keys = {
                { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
                { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
                { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
                { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
                { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
            },
        },
        {
            "christoomey/vim-tmux-navigator",
            cmd = {
                "TmuxNavigateLeft",
                "TmuxNavigateDown",
                "TmuxNavigateUp",
                "TmuxNavigateRight",
                "TmuxNavigatePrevious",
                "TmuxNavigatorProcessList",
            },
            keys = {
                { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
                { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
                { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
                { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
                { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
            },
        },
        {
            "hudson-trading/slang-server.nvim",
        },
    },
    checker = { enabled = true },
})

-- Treesitter buffer autocommand
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        pcall(vim.treesitter.start)
    end,
})

-- Diagnostic filter
vim.diagnostic.config({
    virtual_text = false,
    severity_sort = true,
    underline = {
        severity = vim.diagnostic.severity.ERROR,
    },
    signs = {
        severity = vim.diagnostic.severity.ERROR,
    },
})

-- Auto refresh file changes
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
    pattern = "*",
    command = [[if mode() !~ '\v[vV^V]' && getcmdwintype() == '' | checktime | endif]],
})

-- Visual Multi scroll toggle
vim.api.nvim_create_autocmd("User", {
    pattern = "visual_multi_start",
    callback = function()
        vim.g.snacks_scroll = false
    end,
})
vim.api.nvim_create_autocmd("User", {
    pattern = "visual_multi_exit",
    callback = function()
        vim.g.snacks_scroll = true
    end,
})

-- Force image re-render on buffer switch
vim.api.nvim_create_autocmd("BufWinEnter", {
    pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
    callback = function(args)
        vim.schedule(function()
            if vim.api.nvim_buf_is_valid(args.buf) then
                vim.bo[args.buf].bufhidden = "unload"
            end
        end)
    end,
})
