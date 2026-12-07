local M = {}

---@param hex string
---@return number, number, number
local function hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

---@param r number
---@param g number
---@param b number
---@return string
local function rgb_to_hex(r, g, b)
  local clamp = function(v)
    return math.floor(math.min(math.max(0, v), 255) + 0.5)
  end
  return string.format("#%02X%02X%02X", clamp(r), clamp(g), clamp(b))
end

---Blend foreground hex color over background hex color by alpha (0.0 = bg, 1.0 = fg).
---@param fg string
---@param bg string
---@param alpha number
---@return string
function M.blend(fg, bg, alpha)
  local fr, fg_c, fb = hex_to_rgb(fg)
  local br, bg_c, bb = hex_to_rgb(bg)
  return rgb_to_hex(
    alpha * fr + (1 - alpha) * br,
    alpha * fg_c + (1 - alpha) * bg_c,
    alpha * fb + (1 - alpha) * bb
  )
end

---Convert a Vim highlight style table or string into nvim_set_hl flags.
---@param style table|string|nil
---@return table
function M.resolve_style(style)
  if type(style) == "table" then
    return vim.deepcopy(style)
  end
  if type(style) == "string" and style ~= "" and style ~= "NONE" then
    local out = {}
    for flag in style:gmatch("[^,]+") do
      out[vim.trim(flag)] = true
    end
    return out
  end
  return {}
end

---Merge a base highlight definition with optional style table.
---@param base table
---@param style table|string|nil
---@return table
function M.with_style(base, style)
  local spec = vim.deepcopy(base)
  for k, v in pairs(M.resolve_style(style)) do
    spec[k] = v
  end
  return spec
end

---Apply a table of highlight definitions.
---@param groups table<string, table>
function M.apply_highlights(groups)
  for group, spec in pairs(groups) do
    local hl = vim.deepcopy(spec)
    if hl.style then
      for k, v in pairs(M.resolve_style(hl.style)) do
        hl[k] = v
      end
      hl.style = nil
    end
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return M
