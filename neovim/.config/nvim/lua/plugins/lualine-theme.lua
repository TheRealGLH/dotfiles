-- Lualine theme built from ANSI palette indices (see colors/terminal.lua).
-- Mode blocks put a contrasting fg on a coloured bg; the middle section is transparent.
return function()
  local dark = vim.o.background == "dark"
  local on = dark and 0 or 15          -- text on coloured blocks
  local b = dark and { fg = 15, bg = 8 } or { fg = 0, bg = 7 }
  local c = { fg = "NONE", bg = "NONE" }

  local function mode(color)
    return { a = { fg = on, bg = color, gui = "bold" }, b = b, c = c }
  end

  return {
    normal   = mode(4),
    insert   = mode(2),
    visual   = mode(5),
    replace  = mode(1),
    command  = mode(dark and 3 or 9),
    terminal = mode(dark and 6 or 12),
    inactive = { a = { fg = 8, bg = "NONE" }, b = { fg = 8, bg = "NONE" }, c = { fg = 8, bg = "NONE" } },
  }
end
