local function assert_eq(actual, expected, msg)
  if actual ~= expected then
    error(string.format("%s: expected %s, got %s", msg, vim.inspect(expected), vim.inspect(actual)), 2)
  end
end

local function assert_true(cond, msg)
  if not cond then
    error("Assertion failed: " .. msg, 2)
  end
end

local function hl_hex(num)
  if not num then
    return nil
  end
  return string.format("#%06X", num)
end

local function rel_luminance(hex)
  local h = hex:gsub("#", "")
  local function chan(s)
    local v = tonumber(s, 16) / 255.0
    if v <= 0.03928 then
      return v / 12.92
    end
    return ((v + 0.055) / 1.055) ^ 2.4
  end
  local r, g, b = chan(h:sub(1, 2)), chan(h:sub(3, 4)), chan(h:sub(5, 6))
  return 0.2126 * r + 0.7152 * g + 0.0722 * b
end

local function contrast_ratio(hex1, hex2)
  local l1, l2 = rel_luminance(hex1), rel_luminance(hex2)
  if l1 < l2 then
    l1, l2 = l2, l1
  end
  return (l1 + 0.05) / (l2 + 0.05)
end

-- 1. Default colorscheme load
vim.cmd("colorscheme railscasts")
assert_eq(vim.g.colors_name, "railscasts", "colors_name")
assert_eq(vim.o.background, "dark", "background")

local railscasts = require("railscasts")
local c = railscasts.colors()

-- 2. Palette fidelity
local expected_palette = {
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
}

for k, hex in pairs(expected_palette) do
  assert_eq(c[k], hex, "palette." .. k)
end

-- 3. WCAG AA (>= 4.5:1) contrast check for all primary foreground & syntax colors on bg
local syntax_fgs = {
  "fg", "fg_dark", "fg_light", "fg_bright", "muted",
  "red", "yellow", "orange", "preproc", "green", "special", "cyan", "blue", "magenta",
  "bright_red", "bright_yellow", "bright_green", "bright_cyan", "bright_blue", "bright_magenta",
}
for _, name in ipairs(syntax_fgs) do
  local ratio = contrast_ratio(c[name], c.bg)
  assert_true(ratio >= 4.5, string.format("contrast ratio for %s (%s) on bg is %.2f (< 4.5)", name, c[name], ratio))
end

-- 4. Core highlight group checks
local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
assert_eq(hl_hex(normal.fg), "#E4E4E4", "Normal.fg")
assert_eq(hl_hex(normal.bg), "#121212", "Normal.bg")

local comment = vim.api.nvim_get_hl(0, { name = "Comment" })
assert_eq(hl_hex(comment.fg), "#AF875F", "Comment.fg")
assert_eq(comment.italic, true, "Comment.italic default")

local str = vim.api.nvim_get_hl(0, { name = "String" })
assert_eq(hl_hex(str.fg), "#87AF5F", "String.fg")

local func = vim.api.nvim_get_hl(0, { name = "Function" })
assert_eq(hl_hex(func.fg), "#FFC66D", "Function.fg")

local kw = vim.api.nvim_get_hl(0, { name = "Keyword" })
assert_eq(hl_hex(kw.fg), "#CC7833", "Keyword.fg")
assert_true(not kw.italic, "Keyword.italic default should be disabled")

local typ = vim.api.nvim_get_hl(0, { name = "Type" })
assert_eq(hl_hex(typ.fg), "#DF5F5F", "Type.fg")

local ts_sym = vim.api.nvim_get_hl(0, { name = "@string.special.symbol" })
assert_eq(hl_hex(ts_sym.fg), "#6D9CBE", "@string.special.symbol.fg")

local ts_member = vim.api.nvim_get_hl(0, { name = "@variable.member" })
assert_eq(hl_hex(ts_member.fg), "#DFDFFF", "@variable.member.fg")

local diag_err = vim.api.nvim_get_hl(0, { name = "DiagnosticError" })
assert_eq(hl_hex(diag_err.fg), "#DF5F5F", "DiagnosticError.fg")

local lsp_fn = vim.api.nvim_get_hl(0, { name = "@lsp.type.function" })
assert_eq(lsp_fn.link, "@function", "@lsp.type.function link")

local telescope = vim.api.nvim_get_hl(0, { name = "TelescopeSelection" })
assert_eq(hl_hex(telescope.bg), "#5F5F87", "TelescopeSelection.bg")

local gitsigns = vim.api.nvim_get_hl(0, { name = "GitSignsAdd" })
assert_eq(hl_hex(gitsigns.fg), "#87AF5F", "GitSignsAdd.fg")

local blink = vim.api.nvim_get_hl(0, { name = "BlinkCmpLabelMatch" })
assert_eq(hl_hex(blink.fg), "#FFDF5F", "BlinkCmpLabelMatch.fg")

-- 5. Terminal ANSI colors 0..15
local expected_ansi = {
  [0] = "#1C1C1C", [1] = "#DF5F5F", [2] = "#87AF5F", [3] = "#FFC66D",
  [4] = "#6D9CBE", [5] = "#B6B3EB", [6] = "#5FAFAF", [7] = "#E4E4E4",
  [8] = "#656565", [9] = "#FF875F", [10] = "#87D7AF", [11] = "#FFDF5F",
  [12] = "#87AFFF", [13] = "#DFDFFF", [14] = "#87D7D7", [15] = "#FFFFFF",
}
for i = 0, 15 do
  assert_eq(vim.g["terminal_color_" .. i], expected_ansi[i], "terminal_color_" .. i)
end

-- 6. Configuration options (transparent, dim_inactive, styles, callbacks)
railscasts.setup({
  transparent = true,
  dim_inactive = true,
  styles = {
    comments = { italic = false },
    keywords = { italic = true },
  },
  on_colors = function(colors)
    colors.custom_test_gold = "#FFDF5F"
  end,
  on_highlights = function(highlights, colors)
    highlights.RailscastsCustomTest = { fg = colors.custom_test_gold, bold = true }
  end,
})
vim.cmd("colorscheme railscasts")

local normal_tr = vim.api.nvim_get_hl(0, { name = "Normal" })
assert_eq(normal_tr.bg, nil, "Normal.bg when transparent=true")

local comment_no_it = vim.api.nvim_get_hl(0, { name = "Comment" })
assert_true(not comment_no_it.italic, "Comment.italic when disabled")

local kw_it = vim.api.nvim_get_hl(0, { name = "Keyword" })
assert_eq(kw_it.italic, true, "Keyword.italic when enabled")

local custom_hl = vim.api.nvim_get_hl(0, { name = "RailscastsCustomTest" })
assert_eq(hl_hex(custom_hl.fg), "#FFDF5F", "on_highlights custom group fg")
assert_eq(custom_hl.bold, true, "on_highlights custom group bold")

-- Reset setup for remaining checks
railscasts.setup({ transparent = false, dim_inactive = true })
vim.cmd("colorscheme railscasts")
local normal_nc = vim.api.nvim_get_hl(0, { name = "NormalNC" })
assert_eq(hl_hex(normal_nc.bg), "#0D0D0D", "NormalNC.bg when dim_inactive=true")

-- 7. Vimscript g:railscasts_* globals bridge in Neovim
require("railscasts.config").options = nil
vim.g.railscasts_transparent = 1
vim.g.railscasts_italic_comments = 0
vim.cmd("colorscheme railscasts")
assert_eq(vim.api.nvim_get_hl(0, { name = "Normal" }).bg, nil, "g:railscasts_transparent bridge")
assert_true(not vim.api.nvim_get_hl(0, { name = "Comment" }).italic, "g:railscasts_italic_comments bridge")
vim.g.railscasts_transparent = nil
vim.g.railscasts_italic_comments = nil
require("railscasts.config").options = nil
vim.cmd("colorscheme railscasts")

-- 8. Lualine theme
package.loaded["lualine.themes.railscasts"] = nil
local lualine_theme = require("lualine.themes.railscasts")
for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
  assert_true(type(lualine_theme[mode]) == "table", "lualine mode " .. mode)
  assert_true(type(lualine_theme[mode].a) == "table", "lualine mode " .. mode .. ".a")
  assert_true(type(lualine_theme[mode].b) == "table", "lualine mode " .. mode .. ".b")
  assert_true(type(lualine_theme[mode].c) == "table", "lualine mode " .. mode .. ".c")
end
assert_eq(lualine_theme.normal.a.bg, "#FFC66D", "lualine normal.a.bg")

-- 9. Palette parity check between lua/railscasts/palette.lua and colors/railscasts.vim
local vim_file = io.open("colors/railscasts.vim", "r")
assert_true(vim_file ~= nil, "open colors/railscasts.vim")
local vim_src = vim_file:read("*a")
vim_file:close()

local parity_checks = {
  accent = c.accent,
  selection = c.selection,
  muted = c.muted,
  bg = c.bg,
  bg_dark = c.bg_dark,
  bg_darker = c.bg_darker,
  bg_light = c.bg_light,
  fg = c.fg,
  fg_dark = c.fg_dark,
  fg_light = c.fg_light,
  fg_bright = c.fg_bright,
  red = c.red,
  yellow = c.yellow,
  orange = c.orange,
  preproc = c.preproc,
  green = c.green,
  special = c.special,
  cyan = c.cyan,
  blue = c.blue,
  magenta = c.magenta,
  brown = c.brown,
  bright_red = c.bright_red,
  bright_yellow = c.bright_yellow,
  bright_green = c.bright_green,
  bright_cyan = c.bright_cyan,
  bright_blue = c.bright_blue,
  bright_magenta = c.bright_magenta,
  bg_search = c.bg_search,
  border = c.border,
  gutter = c.gutter,
  indent_guide = c.indent_guide,
  indent_guide_active = c.indent_guide_active,
  bg_fold = c.bg_fold,
  diff_add = c.diff.add,
  diff_delete = c.diff.delete,
  diff_change = c.diff.change,
  diff_text = c.diff.text,
}

for key, expected_hex in pairs(parity_checks) do
  local pattern = "'" .. key .. "':%s*%['(#[0-9A-Fa-f]+)'"
  local found = vim_src:match(pattern)
  assert_eq(found, expected_hex, "colors/railscasts.vim parity for " .. key)
end

print("ALL NEOVIM TESTS PASSED")
