-- Banana Blueberry color palette
-- Ported from an iTerm2 theme. Dark theme with deep purple background and vibrant colors.

local M = {}

M.colors = {
	-- Terminal / ANSI colors
	black          = "#17141f",  -- ansi 0
	red            = "#ff6b7f",  -- ansi 1
	green          = "#00bd9c",  -- ansi 2
	yellow         = "#e6c62f",  -- ansi 3
	blue           = "#22e8df",  -- ansi 4
	magenta        = "#dc396a",  -- ansi 5
	cyan           = "#56b6c2",  -- ansi 6
	white          = "#f1f1f1",  -- ansi 7

	bright_black   = "#495162",  -- ansi 8
	bright_red     = "#fe9ea1",  -- ansi 9
	bright_green   = "#98c379",  -- ansi 10
	bright_yellow  = "#f9e46b",  -- ansi 11
	bright_blue    = "#91fff4",  -- ansi 12
	bright_magenta = "#da70d6",  -- ansi 13
	bright_cyan    = "#bcf3ff",  -- ansi 14
	bright_white   = "#ffffff",  -- ansi 15

	-- Semantic colors
	bg             = "#191323",  -- background
	fg             = "#cccccc",  -- foreground
	bold           = "#00bbc3",  -- bold / teal accent
	cursor_bg      = "#e07d13",  -- cursor
	cursor_fg      = "#ffffff",  -- cursor text
	selection_bg   = "#220525",  -- selection
	selection_fg   = "#f4f4f4",  -- selected text
	link           = "#f89233",  -- link / url / orange accent

	-- Derived UI colors
	bg_light       = "#241d30",  -- slightly lighter bg for UI elements
	bg_lighter     = "#2e2640",  -- even lighter bg for floats/popups
	bg_visual      = "#3a2850",  -- visual selection
	bg_cursorline  = "#211a2e",  -- subtle cursorline
	comment        = "#695d80",  -- muted purple-grey for comments
	line_nr        = "#4a3f5e",  -- line numbers
	line_nr_cur    = "#e6c62f",  -- current line number
	non_text       = "#3a3050",  -- non-text characters
	border         = "#4a3f5e",  -- window borders
	error          = "#ff6b7f",  -- red
	warn           = "#e6c62f",  -- yellow
	info           = "#56b6c2",  -- cyan
	hint           = "#00bbc3",  -- teal
	added          = "#00bd9c",  -- green
	changed        = "#e6c62f",  -- yellow
	removed        = "#ff6b7f",  -- red
}

return M
