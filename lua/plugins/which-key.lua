return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		delay = 1000, -- only when you pause intentionally (0.2)
		-- 0.3: all prefixes — which-key v3 shows for any prefix by default
		spec = {
			{ "<leader>f", group = "Find" }, -- existing telescope
			{ "<leader>l", group = "LSP" },
			{ "<leader>r", group = "Rust" },
			{ "<leader>d", group = "Debug" },
			{ "<leader>c", group = "Cargo" },
			{ "<leader>t", group = "Test" },
		},
	},
}
