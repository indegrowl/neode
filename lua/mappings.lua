require "nvchad.mappings"
local map = vim.keymap.set

-- Tabs
map("n", "<leader>b", function() end)
map("n", "<leader>b<", function()
  require("nvchad.tabufline").move_buf(-1)
end, {
  desc = "Move buffer to left",
})
map("n", "<leader>b>", function()
  require("nvchad.tabufline").move_buf(1)
end, { desc = "Move buffer to right" })

-- Terminal
map({ "t" }, "<C-[>", "<C-\\><C-n>")
map({ "n", "t" }, "\\", function()
  require("nvchad.term").toggle { pos = "float", id = "primary" }
end)
map({ "n", "t" }, "|", function()
  require("nvchad.term").toggle { pos = "float", id = "primary" }
end)

map({ "n", "t" }, "<leader>:1", function()
  require("nvchad.term").toggle { pos = "float", id = "1" }
end)
map({ "n", "t" }, "<leader>:2", function()
  require("nvchad.term").toggle { pos = "float", id = "2" }
end)
map({ "n", "t" }, "<leader>:3", function()
  require("nvchad.term").toggle { pos = "float", id = "3" }
end)
map({ "n", "t" }, "<leader>:v", function()
  require("nvchad.term").toggle { pos = "vsp", id = "v" }
end)
map({ "n", "t" }, "<leader>:h", function()
  require("nvchad.term").toggle { pos = "sp", id = "h" }
end)

-- Git
map({ "n" }, "<leader>gs", function()
  require("neogit").open()
end)
map({ "n" }, "<leader>gc", function()
  require("telescope.builtin").git_commits()
end)
map({ "n" }, "<leader>gC", function()
  require("telescope.builtin").git_bcommits()
end)
map({ "n" }, "<leader>fm", "<cmd>Telescope marks<CR>", { desc = "Mark: Find marks" })

-- LSP
local telescope = require "telescope.builtin"
map("n", "<leader>lr", telescope.lsp_references, { desc = "Find References" })
map("n", "<leader>ls", telescope.lsp_document_symbols, { desc = "Document Symbols" })
map("n", "<leader>lS", telescope.lsp_workspace_symbols, { desc = "Workspace Symbols" })
map("n", "<leader>li", telescope.lsp_incoming_calls, { desc = "Incoming Calls" })
map("n", "<leader>lo", telescope.lsp_outgoing_calls, { desc = "Outgoing Calls" })

map("n", "<leader>le", vim.diagnostic.open_float, { desc = "List buffer diagnostics" })
map("n", "<leader>lq", function()
  vim.diagnostic.setqflist { open = true }
end, { desc = "List workspace diagnostics" })

-- Go to next diagnostic in the current buffer
map({ "n" }, "]d", vim.diagnostic.goto_next, { desc = "Diagnostic: Next" })

-- Go to previous diagnostic in the current buffer
map({ "n" }, "[d", vim.diagnostic.goto_prev, { desc = "Diagnostic: Previous" })

-- Open a list of all diagnostics in the current buffer
map({ "n" }, "<leader>ld", vim.diagnostic.open_float, { desc = "Diagnostic: List (Buffer)" })

-- Open a list of all diagnostics in the workspace
map({ "n" }, "<leader>lw", function()
  vim.diagnostic.setqflist { open = true }
end, { desc = "Diagnostic: List (Workspace)" })

-- Go to the location of the last edit
map({ "n" }, "gl", "`.", { desc = "Jump: Go to last edit" })

-- Make sure to require the plugins at the top of your config
local cmp = require "cmp"
local luasnip = require "luasnip"

-- Set options for keymaps
local opts = { noremap = true, silent = true }

-- Keymaps for completion
map("i", "<C-k>", function()
  cmp.select_prev_item()
end, opts)
map("i", "<C-j>", function()
  cmp.select_next_item()
end, opts)
map("i", "<C-Space>", function()
  cmp.complete()
end, opts)
map("i", "<C-e>", function()
  cmp.abort()
end, opts)

-- Keymap for Tab: confirms completion, expands/jumps snippet, or inserts a tab
map({ "i", "s" }, "<Tab>", function()
  if cmp.visible() then
    -- If the completion menu is visible, confirm the selection
    cmp.confirm { select = true }
  else
    -- Otherwise, insert a literal tab character
    vim.api.nvim_feedkeys(vim.fn.nr2char(9), "n", true)
  end
end, opts)

map({ "i", "s" }, "<C-l>", function()
  if require("luasnip").jumpable(1) then
    require("luasnip").jump(1)
  end
end)

map({ "i", "s" }, "<C-h>", function()
  if require("luasnip").jumpable(-1) then
    require("luasnip").jump(-1)
  end
end)

-- Run the test/binary under the cursor, or list all available tasks
map({ "n" }, "<leader>rr", function()
  require("configs.rust_runner").rust_runner()
end, { desc = "Run Rust commands" })
