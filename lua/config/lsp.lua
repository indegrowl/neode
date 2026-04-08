-- Diagnostics display (§6)
vim.diagnostic.config({
	virtual_text = {
		severity = { min = vim.diagnostic.severity.WARN }, -- errors + warnings only (6.1)
	},
	signs = {
		text = { -- nerd font icons (6.3)
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰌵 ",
		},
	},
	underline = {
		severity = { min = vim.diagnostic.severity.WARN },
	},
	update_in_insert = false,
	float = { border = "rounded", source = true }, -- styled floats (17.2)
})

-- Styled LSP hover / signature windows (17.2)
vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" })

-- Shared on_attach — set on every LSP-attached buffer
local M = {}

M.on_attach = function(_, bufnr)
	local map = function(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
	end

	-- §10 — Navigation (vim-style, no leader)
	map("n", "gd", vim.lsp.buf.definition, "LSP: go to definition")
	map("n", "gD", vim.lsp.buf.declaration, "LSP: go to declaration")
	map("n", "gi", vim.lsp.buf.implementation, "LSP: go to implementation")
	map("n", "gy", vim.lsp.buf.type_definition, "LSP: go to type definition")
	map("n", "K", vim.lsp.buf.hover, "LSP: hover docs")
	map("n", "]d", vim.diagnostic.goto_next, "LSP: next diagnostic")
	map("n", "[d", vim.diagnostic.goto_prev, "LSP: prev diagnostic")

	-- §10 — References / symbols via Telescope
	map("n", "gr", "<cmd>Telescope lsp_references<cr>", "LSP: find references")
	map("n", "<leader>lW", "<cmd>Telescope lsp_workspace_symbols<cr>", "LSP: workspace symbols")
	map("n", "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", "LSP: document symbols")

	-- §10 — Leader actions
	map("n", "<leader>lr", vim.lsp.buf.rename, "LSP: rename symbol")
	map("n", "<leader>la", vim.lsp.buf.code_action, "LSP: code action")
	map("n", "<leader>lf", function()
		-- prefer conform when available, fall back to LSP
		local ok, conform = pcall(require, "conform")
		if ok then
			conform.format({ bufnr = bufnr, async = true })
		else
			vim.lsp.buf.format({ async = true })
		end
	end, "LSP: format buffer")
	map("n", "<leader>le", vim.diagnostic.open_float, "LSP: show diagnostic float")
	map("n", "<leader>lq", vim.diagnostic.setqflist, "LSP: diagnostics → quickfix")
end

return M
