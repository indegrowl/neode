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
map({ "n", "t" }, "<leader>gl", function()
  require("nvchad.term").toggle { pos = "float", id = "lazygit", cmd = "lazygit" }
end)
map({ "n" }, "<leader>gs", function()
  require("neogit").open()
end)
map({ "n" }, "<leader>gc", function()
  require("telescope.builtin").git_commits()
end)
map({ "n" }, "<leader>gC", function()
  require("telescope.builtin").git_bcommits()
end)

-- LSP
map({ "n" }, "<leader>gC", function()
  require("telescope.builtin").git_bcommits()
end)
