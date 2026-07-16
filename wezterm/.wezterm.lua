local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = 'Tokyo Night'
config.font_size = 12.0
config.enable_tab_bar = true

if wezterm.target_triple:find('windows') then
  config.font = wezterm.font 'Cascadia Code'
  config.default_prog = { 'pwsh.exe' }
elseif wezterm.target_triple:find('apple') then
  config.font = wezterm.font 'JetBrains Mono'
  config.font_size = 13.0
else
  config.font = wezterm.font 'JetBrains Mono'
end

return config
