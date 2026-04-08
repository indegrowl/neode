return {
	{
		"williamboman/mason.nvim",
		build = ":MasonUpdate",
		opts = {},
	},
	{
		-- Auto-installs rust-analyzer and codelldb so you don't need :MasonInstall manually
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				"rust-analyzer",
				"codelldb",
			},
		},
	},
}
