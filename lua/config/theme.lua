-- This helps with easier changing of my theme.

-- Accent per theme, the same colour as the active tmux tab.
local ACCENTS = {
  gruvbox = "#d8a657",
  ["gruvbox-light"] = "#b16286",
  catppuccin = "#f4dbd6",
}

local M = {}

local function trim(s)
  return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function read_theme_name()
  local path = vim.fn.expand("~/.dotfiles/theme/current")
  local file = io.open(path, "r")

  if not file then
    return "catppuccin"
  end

  local content = file:read("*l") or ""
  file:close()

  local name = trim(content)
  if name == "gruvbox" then
    return "gruvbox"
  end
  if name == "gruvbox-light" then
    return "gruvbox-light"
  end

  return "catppuccin"
end

M.name = read_theme_name()

function M.nvim_colorscheme()
  if M.name == "gruvbox" or M.name == "gruvbox-light" then
    return "gruvbox-material"
  end

  return "catppuccin-macchiato"
end

function M.lualine_theme()
  if M.name == "gruvbox" or M.name == "gruvbox-light" then
    return "gruvbox-material"
  end

  return "catppuccin-macchiato"
end

function M.nvim_background()
  if M.name == "gruvbox-light" then
    return "light"
  end

  return "dark"
end

--- Return the accent colour of the current theme as a hex string.
function M.accent()
  return ACCENTS[M.name]
end

return M
