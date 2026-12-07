local railscasts = require("railscasts")
local config = require("railscasts.config")

local c = railscasts.colors()
local opts = config.extend()
local bg_c = opts.transparent and c.none or c.bg_dark

return {
  normal = {
    a = { bg = c.accent, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  insert = {
    a = { bg = c.green, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  visual = {
    a = { bg = c.magenta, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  replace = {
    a = { bg = c.red, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  command = {
    a = { bg = c.orange, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  terminal = {
    a = { bg = c.cyan, fg = c.bg_darker, gui = "bold" },
    b = { bg = c.bg_light, fg = c.fg },
    c = { bg = bg_c, fg = c.fg_light },
  },
  inactive = {
    a = { bg = c.bg_darker, fg = c.fg_dark },
    b = { bg = c.bg_darker, fg = c.fg_dark },
    c = { bg = opts.transparent and c.none or c.bg_darker, fg = c.fg_dark },
  },
}
