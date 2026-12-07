local M = {}

---@class RailscastsStyles
---@field comments? table
---@field keywords? table
---@field functions? table
---@field variables? table
---@field types? table
---@field strings? table
---@field sidebars? "dark"|"transparent"|"normal"
---@field floats? "dark"|"transparent"|"normal"

---@class RailscastsConfig
---@field transparent? boolean
---@field terminal_colors? boolean
---@field dim_inactive? boolean
---@field styles? RailscastsStyles
---@field on_colors? fun(colors: table)
---@field on_highlights? fun(highlights: table, colors: table)

---@type RailscastsConfig
M.defaults = {
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
    types = {},
    strings = {},
    sidebars = "dark",
    floats = "dark",
  },
  on_colors = function() end,
  on_highlights = function() end,
}

---@type RailscastsConfig|nil
M.options = nil

---@param val any
---@return boolean|nil
local function to_bool(val)
  if val == nil then
    return nil
  end
  if type(val) == "boolean" then
    return val
  end
  if type(val) == "number" then
    return val ~= 0
  end
  return nil
end

---Read optional Vimscript g:railscasts_* globals as baseline overrides.
---@return RailscastsConfig
local function from_vim_globals()
  local g = vim.g
  local opts = { styles = {} }

  local transparent = to_bool(g.railscasts_transparent)
  if transparent ~= nil then
    opts.transparent = transparent
  end

  local dim_inactive = to_bool(g.railscasts_dim_inactive)
  if dim_inactive ~= nil then
    opts.dim_inactive = dim_inactive
  end

  local terminal_colors = to_bool(g.railscasts_terminal_colors)
  if terminal_colors ~= nil then
    opts.terminal_colors = terminal_colors
  end

  local italic_comments = to_bool(g.railscasts_italic_comments)
  if italic_comments ~= nil then
    opts.styles.comments = { italic = italic_comments }
  end

  local italic_keywords = to_bool(g.railscasts_italic_keywords)
  if italic_keywords ~= nil then
    opts.styles.keywords = { italic = italic_keywords }
  end

  return opts
end

---@param options? RailscastsConfig
---@return RailscastsConfig
function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, from_vim_globals(), options or {})
  return M.options
end

---@param options? RailscastsConfig
---@return RailscastsConfig
function M.extend(options)
  local base = M.options or M.setup()
  if not options then
    return base
  end
  return vim.tbl_deep_extend("force", {}, base, options)
end

return M
