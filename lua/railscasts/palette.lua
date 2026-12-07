local util = require("railscasts.util")

local M = {}

---Core dark Railscasts palette.
M.base = {
  accent = "#FFC66D",
  selection = "#5F5F87",
  muted = "#AF875F",

  bg = "#121212",
  bg_dark = "#0D0D0D",
  bg_darker = "#080808",
  bg_light = "#1C1C1C",

  fg = "#E4E4E4",
  fg_dark = "#A8A8A8",
  fg_light = "#D0D0D0",
  fg_bright = "#FFFFFF",

  red = "#DF5F5F",
  yellow = "#FFC66D",
  orange = "#CC7833",
  preproc = "#FF8700",
  green = "#87AF5F",
  special = "#5FAF5F",
  cyan = "#5FAFAF",
  blue = "#6D9CBE",
  magenta = "#B6B3EB",
  brown = "#876A4E",

  bright_red = "#FF875F",
  bright_yellow = "#FFDF5F",
  bright_green = "#87D7AF",
  bright_cyan = "#87D7D7",
  bright_blue = "#87AFFF",
  bright_magenta = "#DFDFFF",

  cursor = "#FFFFFF",
  selection_fg = "#FFFFFF",
  selection_bg = "#5F5F87",

  none = "NONE",
}

---Build the complete semantic color table for a given config.
---@param config RailscastsConfig
---@return table
function M.setup(config)
  local c = vim.deepcopy(M.base)

  -- Descriptive aliases for user on_colors convenience
  c.background = c.bg
  c.dark_background = c.bg_dark
  c.darker_background = c.bg_darker
  c.lighter_background = c.bg_light
  c.foreground = c.fg
  c.dark_foreground = c.fg_dark
  c.light_foreground = c.fg_light
  c.bright_foreground = c.fg_bright

  -- Subtle derived UI surfaces blended strictly from the base palette
  c.bg_highlight = c.bg_light
  c.bg_visual = c.selection
  c.bg_search = util.blend(c.accent, c.bg, 0.28)
  c.bg_incsearch = c.accent
  c.bg_statusline = c.bg_dark
  c.bg_popup = c.bg_dark
  c.bg_sidebar = config.styles.sidebars == "transparent" and c.none
    or config.styles.sidebars == "dark" and c.bg_dark
    or c.bg
  c.bg_float = config.styles.floats == "transparent" and c.none
    or config.styles.floats == "dark" and c.bg_dark
    or c.bg

  c.border = util.blend(c.brown, c.bg, 0.55)
  c.border_highlight = c.accent
  c.gutter = util.blend(c.fg_dark, c.bg, 0.55)
  c.indent_guide = util.blend(c.fg_dark, c.bg, 0.22)
  c.indent_guide_active = util.blend(c.accent, c.bg, 0.50)
  c.bg_fold = util.blend(c.bg_light, c.bg, 0.85)

  -- Semantic git & diff tones
  c.git = {
    add = c.green,
    change = c.blue,
    delete = c.red,
    ignore = c.fg_dark,
  }

  c.diff = {
    add = util.blend(c.green, c.bg, 0.16),
    delete = util.blend(c.red, c.bg, 0.16),
    change = util.blend(c.blue, c.bg, 0.14),
    text = util.blend(c.accent, c.bg, 0.28),
  }

  -- Semantic diagnostic colors and soft virtual-text backgrounds
  c.error = c.red
  c.warning = c.yellow
  c.info = c.blue
  c.hint = c.bright_green
  c.ok = c.green

  c.diag_bg = {
    error = util.blend(c.error, c.bg, 0.12),
    warning = util.blend(c.warning, c.bg, 0.12),
    info = util.blend(c.info, c.bg, 0.12),
    hint = util.blend(c.hint, c.bg, 0.12),
    ok = util.blend(c.ok, c.bg, 0.12),
  }

  -- ANSI terminal colors 0..15 harmonized with the Railscasts palette
  c.terminal = {
    [0] = c.bg_light,
    [1] = c.red,
    [2] = c.green,
    [3] = c.yellow,
    [4] = c.blue,
    [5] = c.magenta,
    [6] = c.cyan,
    [7] = c.fg,
    [8] = c.gutter,
    [9] = c.bright_red,
    [10] = c.bright_green,
    [11] = c.bright_yellow,
    [12] = c.bright_blue,
    [13] = c.bright_magenta,
    [14] = c.bright_cyan,
    [15] = c.fg_bright,
  }

  if config.on_colors then
    config.on_colors(c)
  end

  return c
end

return M
