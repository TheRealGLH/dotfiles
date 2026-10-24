local M = {}

function M.setup()
    require('dracula').setup {
        transparent_bg = true,

        overrides = {
            StatusLine = { bg = "none" },
            MatchParen = { fg = "#FF5555", bg = "#44475A"},
        }
    }
    vim.cmd.colorscheme "dracula"
    vim.cmd [[
    highlight MatchParen gui=bold
    highlight MatchParen cterm=bold
  ]]
end

return M
