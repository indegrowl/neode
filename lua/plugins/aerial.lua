return {
	"stevearc/aerial.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>lo", "<cmd>AerialToggle!<cr>", desc = "LSP: toggle outline" },
	},
	opts = {},
}
