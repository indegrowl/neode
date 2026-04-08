return {
	"kylechui/nvim-surround",
	version = "*",
	event = "BufReadPost",
	-- Default keymaps (no override needed):
	--   ys{motion}{char}   add surround    e.g. ysiw"
	--   cs{old}{new}       change surround e.g. cs"'
	--   ds{char}           delete surround e.g. ds"
	--   S{char}            surround visual selection
	opts = {},
}
