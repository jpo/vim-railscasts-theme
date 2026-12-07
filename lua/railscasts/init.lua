local config = require("railscasts.config")
local palette = require("railscasts.palette")
local theme = require("railscasts.theme")
local util = require("railscasts.util")

local M = {}

---@param opts? RailscastsConfig
function M.setup(opts)
  config.setup(opts)
end

---Return the resolved Railscasts palette table for the active configuration.
---@param opts? RailscastsConfig
---@return table
function M.colors(opts)
  return palette.setup(config.extend(opts))
end

---@param opts? RailscastsConfig
function M.load(opts)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "railscasts"

  local active_config = config.extend(opts)
  local colors = palette.setup(active_config)
  local highlights = theme.build(colors, active_config)

  util.apply_highlights(highlights)

  if active_config.terminal_colors then
    theme.apply_terminal(colors)
  end
end

return M
