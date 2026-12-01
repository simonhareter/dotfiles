require("mason").setup()

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
-- vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config({
    virtual_text = true,
})

-- LSP capabilities
local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities = vim.tbl_deep_extend(
    "force",
    capabilities,
    require("mini.completion").get_lsp_capabilities()
)

-- Disable snippet completions (no parameter placeholders)
capabilities.textDocument.completion.completionItem.snippetSupport = false

vim.lsp.config("*", {
    capabilities = capabilities,
})

-- Lua
vim.lsp.config("lua_ls", {
require("mason").setup()

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
-- vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config({
    virtual_text = true,
})

-- LSP capabilities
local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities = vim.tbl_deep_extend(
    "force",
    capabilities,
    require("mini.completion").get_lsp_capabilities()
)

-- Disable snippet completions (no parameter placeholders)
capabilities.textDocument.completion.completionItem.snippetSupport = false

vim.lsp.config("*", {
    capabilities = capabilities,
})

-- Lua
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
        },
    },
})

-- CSS
vim.lsp.config("cssls", {})

-- HTML
vim.lsp.config("html", {})

-- Tailwind CSS
vim.lsp.config("tailwindcss", {
    filetypes = {
        "javascript",
        "typescript",
        "vue",
        "html",
        "css",
    },
})

-- TypeScript
vim.lsp.config("ts_ls", {
    filetypes = {
        "javascript",
        "typescript",
        "vue",
    },
})

-- Vue
vim.lsp.config("vue_ls", {})

-- Biome
vim.lsp.config("biome", {
    workspace_required = false,
    capabilities = {
        documentFormattingProvider = true,
    },
    cmd = {
        vim.fn.stdpath("data") .. "/mason/bin/biome",
        "lsp-proxy",
    },
    filetypes = {
        "astro",
        "css",
        "graphql",
        "html",
        "javascript",
        "javascriptreact",
        "json",
        "jsonc",
        "svelte",
        "typescript",
        "typescriptreact",
        "vue",
    },
})

-- Enable language servers
vim.lsp.enable({
    "lua_ls",
    "marksman",
    "gopls",
    "rust_analyzer",
    "jdtls",
    "zls",
    "clangd",
    "html",
    "cssls",
    "vue_ls",
    "tailwindcss",
    "ts_ls",
    "dockerls",
    "docker_compose_language_service",
    "biome",
    "kotlin_lsp",
})
    settings =         "typescript",
        "vue",
    },
})

-- Vue
vim.lsp.config("vue_ls", {})

-- Biome
vim.lsp.config("biome", {
    workspace_required = false,
    capabilities = {
        documentFormattingProvider = true,
    },
    cmd = {
        vim.fn.stdpath("data") .. "/mason/bin/biome",
        "lsp-proxy",
    },
    filetypes = {
        "astro",
        "css",
        "graphql",
        "html",
        "javascript",
        "javascriptreact",
        "json",
        "jsonc",
        "svelte",
        "typescript",
        "typescriptreact",
        "vue",
    },
})

-- Enable language servers
vim.lsp.enable({
    "lua_ls",
    "marksman",
    "gopls",
    "rust_analyzer",
    "jdtls",
    "zls",
    "clangd",
    "html",
    "cssls",
    "vue_ls",
    "tailwindcss",
    "ts_ls",
    "dockerls",
    "docker_compose_language_service",
    "biome",
    "kotlin_lsp",
})

