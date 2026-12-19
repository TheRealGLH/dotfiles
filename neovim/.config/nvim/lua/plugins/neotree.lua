local M = {}

function M.setup()
    vim.keymap.set('n', '<C-b>', ':Neotree toggle position=left<CR>')
    vim.keymap.set('n', '<C-M-b>', ':Neotree toggle position=right source=git_status<CR>')
    require('neo-tree').setup({
        hijack_netrw_behavior = "disabled",
        close_if_last_window = true,
        window = {
            position = "left",
            mappings = {
                ["<C-b>"] = "noop", -- This normally scrolls backward in previews.
            }
        }
    })
end

return M
