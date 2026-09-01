vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.java",
    callback = function()
        local filepath = vim.fn.expand("%:p")
        local filename = vim.fn.expand("%:t:r")

        -- Find src/main/java and take everything after it as package
        local package = filepath:match("src/main/java/(.*)/")

        if package then
            package = package:gsub("/", ".")
        else
            package = ""
        end

        local lines = {}

        if package ~= "" then
            table.insert(lines, "package " .. package .. ";")
            table.insert(lines, "")
        end

        table.insert(lines, "public class " .. filename .. " {")
        table.insert(lines, "")
        table.insert(lines, "}")

        vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
    end,
})

vim.api.nvim_create_autocmd("BufFilePost", {
    pattern = "*.java",
    callback = function()
        local filename = vim.fn.expand("%:t:r")

        local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

        for i, line in ipairs(lines) do
            if line:match("^public class ") then
                lines[i] = "public class " .. filename .. " {"
                vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
                break
            end
        end
    end,
})
