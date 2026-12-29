-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28

-- or, changing the font size and color scheme.
config.font_size = 16
config.color_scheme = 'Gruvbox dark, hard (base16)'

-- On Windows, WezTerm opens cmd.exe by default: start Nushell instead.
if wezterm.target_triple:find 'windows' then
  config.default_prog = { 'nu.exe' }
end

-- Finally, return the configuration to wezterm:
return config