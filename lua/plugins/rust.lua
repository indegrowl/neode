-- Floating terminal helper for cargo commands (§16)
local function cargo_float(cmd)
	local buf = vim.api.nvim_create_buf(false, true)
	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local row = math.floor((vim.o.lines - height) / 2)
	local col = math.floor((vim.o.columns - width) / 2)
	vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = row,
		col = col,
		style = "minimal",
		border = "rounded",
	})
	vim.fn.termopen(cmd)
	-- press q in terminal-normal mode to close
	vim.keymap.set("t", "q", "<C-\\><C-n>:q!<CR>", { buffer = buf, noremap = true })
	vim.cmd("startinsert")
end

return {
	"mrcjkb/rustaceanvim",
	version = "^5",
	ft = { "rust" },

	-- init runs BEFORE the plugin loads — required for vim.g.rustaceanvim
	init = function()
		local lsp = require("config.lsp")

		-- codelldb paths (installed by mason-tool-installer)
		local extension_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/"
		local codelldb_path = extension_path .. "adapter/codelldb"
		local liblldb_path = extension_path .. "lldb/lib/liblldb.so" -- Linux

		vim.g.rustaceanvim = {
			-- DAP adapter (§14.2)
			dap = {
				adapter = require("rustaceanvim.config").get_codelldb_adapter(codelldb_path, liblldb_path),
			},

			tools = {
				-- Inlay hints off by default (§7.1), toggled with <leader>rh
				inlay_hints = { auto = false },
			},

			server = {
				on_attach = function(client, bufnr)
					-- Shared LSP keymaps (§10)
					lsp.on_attach(client, bufnr)

					local map = function(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
					end

					-- §12 — Rust-specific keymaps
					map("<leader>rm", function()
						vim.cmd.RustLsp("expandMacro")
					end, "Rust: expand macro")
					map("<leader>rC", function()
						vim.cmd.RustLsp("openCargo")
					end, "Rust: open Cargo.toml")
					map("<leader>rr", function()
						vim.cmd.RustLsp("runnables")
					end, "Rust: runnables")
					map("<leader>rd", function()
						vim.cmd.RustLsp("debuggables")
					end, "Rust: debuggables")
					map("<leader>re", function()
						vim.cmd.RustLsp("explainError")
					end, "Rust: explain error")
					-- 12.7: toggle inlay hints (off by default, §7.1)
					map("<leader>rh", function()
						local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
						vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
					end, "Rust: toggle inlay hints")

					-- §16 — Cargo keymaps (set once on first Rust file attach)
					if not vim.g._cargo_keymaps_set then
						vim.g._cargo_keymaps_set = true
						vim.keymap.set("n", "<leader>cb", function()
							cargo_float("cargo build")
						end, { desc = "Cargo: build" })
						vim.keymap.set("n", "<leader>cr", function()
							local file = vim.fn.expand("%:p")
							local examples_dir = vim.fn.expand("~/cp/examples/")
							if vim.startswith(file, examples_dir) then
								local stem = vim.fn.fnamemodify(file, ":t:r")
								cargo_float("cd " .. vim.fn.expand("~/cp") .. " && cargo run --example " .. stem)
							else
								cargo_float("cargo run")
							end
						end, { desc = "Cargo: run" })
						vim.keymap.set("n", "<leader>cc", function()
							cargo_float("cargo check")
						end, { desc = "Cargo: check" })
						vim.keymap.set("n", "<leader>cl", function()
							cargo_float("cargo clippy")
						end, { desc = "Cargo: clippy" })
					end
				end,

				settings = {
					["rust-analyzer"] = {
						-- §5.1: use clippy; §5.2: manual only (disable auto check-on-save)
						check = { command = "clippy" },
						checkOnSave = false,
						-- §19.1: proc macros enabled
						procMacro = { enable = true },
						-- §7 — inlay hint types (hints start disabled via tools.inlay_hints.auto=false)
						inlayHints = {
							parameterHints = { enable = false }, -- 7.2: no
							typeHints = { enable = true }, -- 7.3: yes
							chainingHints = { enable = true }, -- 7.4: yes
							closureReturnTypeHints = { enable = "always" }, -- 7.5: yes
						},
					},
				},
			},
		}
	end,
}
