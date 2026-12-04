local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

-- Nightfall: the 0.3.0 look. Near-black slate, quiet hairlines and one blue
-- accent, made for the line-style chat and the icon rail.
local Builder = ns.ThemePresetsBuilder or require("Susurrus.UI.Theme.Presets.Builder")
local rgb = Builder.Rgb
local withAlpha = Builder.WithAlpha
local makeDividerRoles = Builder.MakeDividerRoles

local textSecondaryRgb = rgb(0.80, 0.85, 0.90)
local blueRgb = rgb(0.231, 0.545, 0.941)

local roles = {
  surface_primary = { 0.043, 0.055, 0.071, 0.96 },
  surface_secondary = { 0.031, 0.039, 0.051, 0.94 },
  surface_chrome = { 0.039, 0.047, 0.063, 0.96 },
  contact_hover = { 1.0, 1.0, 1.0, 0.05 },
  contact_selected = withAlpha(blueRgb, 0.16),
  contact_selected_hover = withAlpha(blueRgb, 0.22),
  contact_pinned = withAlpha(blueRgb, 0.05),
  bubble_in = { 0.09, 0.11, 0.14, 0.95 },
  bubble_out = { 0.10, 0.20, 0.34, 0.92 },
  bubble_system = { 0.07, 0.09, 0.12, 0.92 },
  input_bg = { 0.059, 0.075, 0.094, 1.0 },
  text_primary = { 0.94, 0.95, 0.97, 1.0 },
  text_soft = { 0.78, 0.82, 0.86, 1.0 },
  text_secondary = withAlpha(textSecondaryRgb, 0.62),
  text_emphasis = { 1.0, 1.0, 1.0, 1.0 },
  text_system = { 0.62, 0.66, 0.71, 1.0 },
  text_timestamp = withAlpha(textSecondaryRgb, 0.45),
  accent = withAlpha(blueRgb, 1.0),
  toggle_on = withAlpha(blueRgb, 1.0),
  button_fill_hover = withAlpha(blueRgb, 1.0),
  status_online = { 0.24, 0.81, 0.48, 1.0 },
  status_offline = { 0.42, 0.45, 0.50, 1.0 },
  status_away = { 0.90, 0.72, 0.20, 1.0 },
  status_dnd = { 1.0, 0.36, 0.36, 1.0 },
  scrollbar = { 1.0, 1.0, 1.0, 0.12 },
  scrollbar_hover = { 1.0, 1.0, 1.0, 0.28 },
  option_bg = { 0.059, 0.075, 0.094, 0.94 },
  toggle_off = { 0.16, 0.19, 0.23, 0.96 },
  composer_pane_border = { 1.0, 1.0, 1.0, 0.08 },
  window_border = { 1.0, 1.0, 1.0, 0.09 },
  danger_bg = { 0.45, 0.12, 0.12, 0.80 },
  danger_hover = { 0.55, 0.16, 0.16, 0.90 },
  action_icon = withAlpha(textSecondaryRgb, 0.50),
  toggle_icon_bg = { 0.059, 0.075, 0.094, 1.0 },
  toggle_icon_ring = withAlpha(blueRgb, 0.55),
  toggle_icon_glyph = { 0.94, 0.95, 0.97, 1.0 },
}

local dividers = makeDividerRoles(rgb(1.0, 1.0, 1.0), 0.07, 0.09, rgb(1.0, 1.0, 1.0), 0.14)
for k, v in pairs(dividers) do
  roles[k] = v
end

roles.text_bright = roles.text_emphasis

local data = { key = "nightfall", roles = roles }

ns.ThemePresetDataNightfall = data
return data
