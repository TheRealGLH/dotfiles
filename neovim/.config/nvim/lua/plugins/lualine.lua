local M = {}

function M.setup()
    local theme = require("plugins.lualine-theme")
    local config = {
        options = {
            theme = theme(),
            disabled_filetypes = {
                --'neo-tree',
                --'toggleterm',
                'alpha',
            },
            ignore_focus = {
                'neo-tree',
                'toggleterm',
                'netrw',
                'TelescopePrompt',
                'mason',
                'lazy',
            },
            globalstatus = true,
            always_show_tabline = false
        },
        sections = {
            lualine_a = { { 'mode', separator = { left = '' }, right_padding = 2 } },
            lualine_b = { 'diff',
                {
                    'branch',
                    separator = {
                        right = '',
                    },
                    padding = 2,
                }
            },
            lualine_c = {
                {
                    'filename',
                },
                {
                    function()
                        return require("nvim-treesitter").statusline({
                            indicator_size = 120,
                            type_patterns = { "filename", "class", "function", "method" },
                            separator = "  ",
                        })
                    end,
                },
            },
            lualine_x = {},
            lualine_y = {
                {
                    'diagnostics',
                    separator = {
                        left = '',
                    },
                }
            },
            lualine_z = {
                { 'location', separator = { left = '', right = '' }, left_padding = 2 },
            },
        }
    }
    require("lualine").setup(config)

    -- Rebuild the theme when the terminal flips between light and dark.
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("lualine-ansi-theme", { clear = true }),
        callback = function()
            config.options.theme = theme()
            require("lualine").setup(config)
        end,
    })
end

return M
