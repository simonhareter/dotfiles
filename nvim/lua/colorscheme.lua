vim.pack.add({
    "https://github.com/metalelf0/black-metal-theme-neovim",
})


require("black-metal").setup({
    theme = "dark-funeral",
    transparent = true,
    plugin = {
        lualine = {
            -- Bold lualine_a sections
            bold = true,
            -- Don't set section/component backgrounds. Recommended to not set
            -- section/component separators.
            plain = false,
        }
    },
    colors = {
        bg = "#15151F",
        normal = "#15151F",
        line = "#15151F",
    },
})
require("black-metal").load()

