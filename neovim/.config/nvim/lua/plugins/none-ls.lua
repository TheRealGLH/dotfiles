local M = {}

function M.setup()
    local null_ls = require("null-ls")
    null_ls.setup({
        sources = {
            --require("none-ls.diagnostics.eslint_d"),
            null_ls.builtins.formatting.stylua,
            null_ls.builtins.formatting.prettier,
        }
    })
end

return M
