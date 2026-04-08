return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	opts = {
		formatters_by_ft = {
			rust = { "rustfmt" }, -- edition read from Cargo.toml automatically (4.4)
		},
		format_on_save = { -- 4.2: always
			timeout_ms = 3000,
		},
	},
}
