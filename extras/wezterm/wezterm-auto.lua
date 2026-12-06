-- WezTerm: switch the Shiki variant automatically by date and time.
-- Put shiki-*.toml in ~/.config/wezterm/colors/ and add the following to wezterm.lua.
local wezterm = require("wezterm")
local config = wezterm.config_builder()

local function shiki_now()
  local m = tonumber(os.date("%m"))
  local h = tonumber(os.date("%H"))
  local s = (m >= 3 and m <= 5) and "haru" or (m >= 6 and m <= 8) and "natsu"
         or (m >= 9 and m <= 11) and "aki" or "fuyu"
  local t = (h >= 19 or h < 5) and "yoru" or (h >= 16) and "yuu" or (h >= 10) and "hiru" or "asa"
  return "shiki-" .. s .. "-" .. t
end

config.color_scheme = shiki_now()

-- Follow changes in the time of day (the status updates every second by default)
wezterm.on("update-status", function(window, _)
  local want = shiki_now()
  local o = window:get_config_overrides() or {}
  if o.color_scheme ~= want then
    o.color_scheme = want
    window:set_config_overrides(o)
  end
end)

return config
