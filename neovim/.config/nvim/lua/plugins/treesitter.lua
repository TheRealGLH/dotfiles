local M = {}

function M.setup()
    pcall(vim.cmd, "packadd nvim-treesitter")

    local ok, treesitter = pcall(require, "nvim-treesitter")
    if not ok then
        vim.schedule(function()
            vim.notify("nvim-treesitter is not available yet; skipping treesitter setup", vim.log.levels.WARN)
        end)
        return
    end

    treesitter.setup({})

    treesitter.install({
        "vue",
        "javascript",
        "typescript",
        "html",
        "css",
    }):wait(300000)

    -- Approximate previous highlight behavior by starting treesitter for regular file buffers.
    vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
            pcall(vim.treesitter.start, args.buf)
        end,
    })
end

return M
