-- Competitive programming helpers
-- Primary workspace: ~/cp  (Cargo workspace, problems in examples/)

local CP_DIR = vim.fn.expand("~/cp")
local EXAMPLES = CP_DIR .. "/examples"
local TEMPLATE = EXAMPLES .. "/template.rs"

-- :CPNew <name>  — copy template → examples/<name>.rs and open it
vim.api.nvim_create_user_command("CPNew", function(opts)
	local name = opts.args
	local dest = EXAMPLES .. "/" .. name .. ".rs"
	if vim.loop.fs_stat(dest) then
		vim.notify("CP: file already exists — opening " .. name .. ".rs", vim.log.levels.WARN)
	else
		vim.fn.system({ "cp", TEMPLATE, dest })
	end
	vim.cmd("edit " .. dest)
end, { nargs = 1, desc = "CP: new problem from template" })

-- <leader>cn  — prompt for problem name, then call :CPNew
vim.keymap.set("n", "<leader>cn", function()
	vim.ui.input({ prompt = "Problem name: " }, function(name)
		if name and name ~= "" then
			vim.cmd("CPNew " .. name)
		end
	end)
end, { desc = "CP: new problem" })

return {}
