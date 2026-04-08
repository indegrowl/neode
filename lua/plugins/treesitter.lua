return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		require("nvim-treesitter").setup({
			ensure_installed = {
				"rust",
				"toml",
				"lua",
				"bash",
				"markdown",
				"markdown_inline",
				"beancount",
			},
			highlight = { enable = true },
			indent = { enable = false }, -- 9.6: no
			-- folding not configured (9.7: no)
		})
	end,
}
