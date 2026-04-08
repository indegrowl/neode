return {
	"numToStr/Comment.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "BufReadPost",
	-- Default keymaps (no override needed):
	--   gcc        toggle line comment
	--   gc{motion} toggle over motion (e.g. gcip, gc3j)
	--   gc         toggle selection (visual)
	--   gbc        toggle block comment on line
	--   gb{motion} toggle block comment over motion
	opts = {},
}
