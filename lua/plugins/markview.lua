-- Markdown rendering. Headings show as coloured text without the tinted block
-- that markview draws by default. H1 uses the theme accent: red there reads as an error.

local theme = require("config.theme")

local HEADING_1_HL = "MarkviewHeading1Accent"

--- Return the name of the block-free highlight group for a heading level.
local function plain_heading_hl(level)
  return ("MarkviewHeading%dPlain"):format(level)
end

--- Define the heading highlight groups. `:colorscheme` clears them, so call it again after each change.
local function set_heading_hls()
  vim.api.nvim_set_hl(0, HEADING_1_HL, { fg = theme.accent(), bold = true })
  -- Raw H1 text while markview does not render (insert mode, cursor line): treesitter and regex syntax.
  vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", { link = HEADING_1_HL })
  vim.api.nvim_set_hl(0, "markdownH1", { link = HEADING_1_HL })
  for level = 2, 6 do
    -- markview's Fg group holds only the text colour, so no background is drawn.
    vim.api.nvim_set_hl(0, plain_heading_hl(level), { link = ("MarkviewPalette%dFg"):format(level) })
  end
end

--- Keep markview's palette 1 (errors, cautions, unchecked boxes) red: by default it copies the H1 colour.
local function keep_palette_1_red()
  local highlights = require("markview.highlights")
  -- markview keeps this override and applies it again on each ColorScheme.
  highlights.setup({
    ["1"] = function()
      return highlights.create_pallete(1, { "DiagnosticError" }, "#D20F39", "#F38BA8")
    end,
  })
end

--- Return the markview heading options that point each level at its group.
local function heading_opts()
  local headings = { heading_1 = { hl = HEADING_1_HL, sign_hl = HEADING_1_HL } }
  for level = 2, 6 do
    headings["heading_" .. level] = { hl = plain_heading_hl(level) }
  end
  return headings
end

return {
  "OXY2DEV/markview.nvim",
  lazy = false,
  opts = {
    markdown = { headings = heading_opts() },
  },
  config = function(_, opts)
    set_heading_hls()
    keep_palette_1_red()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_heading_hls })
    require("markview").setup(opts)
  end,
}
