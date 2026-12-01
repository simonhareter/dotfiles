vim.pack.add({
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/rafamadriz/friendly-snippets",
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/nvim-lualine/lualine.nvim",
    'https://github.com/nvim-tree/nvim-web-devicons',
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/mfussenegger/nvim-jdtls",
})

-- mini files ----
local MiniFiles = require("mini.files")
MiniFiles.setup({
    mappings = {
        go_in = "<CR>",
        go_in_plus = "L",
        go_out = "_",
        go_out_plus = "H",
    },
})

---- mini notify ----
require("mini.notify").setup({
})

--- mini cmdline completion ---
require("mini.cmdline").setup({
    autocorrect = { enable = false }
})

--- mini surround ---
require("mini.surround").setup()
-- Default Keymaps
-- | `sa` | Add surrounding or Direct with 'saiw' |
-- | `sd` | Delete surrounding |
-- | `sr` | Replace surrounding |
-- | `sf` | Find surrounding (right) |
-- | `sF` | Find surrounding (left) |
-- | `sh` | Highlight surrounding |
-- | `sn` | Update n_lines |
-- | `l` / `n` | as suffix for prev/next |


-- keymaps
vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
vim.keymap.set("n", "<leader>ps", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end,
    { desc = "Grep word/Search word" })
vim.keymap.set("n", "<leader>vh", function() MiniPick.builtin.help() end, { desc = "Mini Help" })

vim.keymap.set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Picker Diagnostics" })
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = 'Search keymaps' })

--- mini completions ---
require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
    }
})

--- mini snippets ---
local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = {
        MiniSnippets.gen_loader.from_lang(), -- loads friendly-snippets
    },
})
MiniSnippets.start_lsp_server({ match = false })

--- mini diff and fugitive ---
local MiniDiff = require("mini.diff")
MiniDiff.setup({
    source = MiniDiff.gen_source.git({ index = false }),
})

vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive Full Page New Tab" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff split", })


-- lualine
vim.opt.showmode = false
require("lualine").setup({
    options = {
        icons_enabled = true,
        theme = 'auto',
    }
})

require("nvim-autopairs").setup()


-- Java
vim.lsp.config("jdtls", {
    root_dir = function(bufnr, on_dir)
        local filename = vim.api.nvim_buf_get_name(bufnr)

        local root = vim.fs.root(filename, {
            "pom.xml",
            "build.gradle",
            "build.gradle.kts",
            "settings.gradle",
            "settings.gradle.kts",
            "gradlew",
            "mvnw",
            ".git",
        })

        if root then
          on_dir(root)
          return
        end

        -- Standalone Java file: use its own path as a synthetic root.
        local scratch_root = vim.fn.stdpath("cache")
            .. "/java-scratch/"
            .. vim.fn.sha256(filename)

        on_dir(scratch_root)
    end,

    settings = {
        java = {

            -- 1. Gradle / build sync (IMPORTANT)
            configuration = {
                updateBuildConfiguration = "automatic",
            },

            -- 2. Import handling (this is what you want for "auto-import")
            import = {
                gradle = {
                    enabled = true,
                },
                maven = {
                    enabled = true,
                },
            },

            -- 3. Completion (needed for import suggestions)
            completion = {
                favoriteStaticMembers = {},
                importOrder = {},
            },

            -- 4. Run JDTLS on correct JDK (optional but recommended)
            runtimes = {
                -- example (adjust path if needed)
                {
                    name = "JavaSE-26",
                    path = "/home/linuxbrew/.linuxbrew/opt/openjdk"
                }
            },
        },
    },

    handlers = {
        -- suppress "publish diagnostics / validation documents" spam
        ["language/status"] = function() end,

        -- optional: also silence progress messages
        ["$/progress"] = function() end,
    },
})
vim.lsp.enable("jdtls")
