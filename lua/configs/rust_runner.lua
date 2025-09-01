-- ~/.config/nvim/lua/custom/telescope.lua

local actions = require "telescope.actions"
local pickers = require "telescope.pickers"
local finders = require "telescope.finders"
local conf = require("telescope.config").values

-- Custom runner for Rust projects
local function rust_runner()
  local cargo_commands = {
    { "run", "cargo run", "🚀 Run the binary" },
    { "build", "cargo build", "🔧 Build the project" },
    { "build --release", "cargo build --release", "📦 Build for release" },
    { "test", "cargo test", "🧪 Run tests" },
    { "check", "cargo check", "👀 Check the project for errors" },
    { "clippy", "cargo clippy", "📎 Lint with Clippy" },
    { "clean", "cargo clean", "🧹 Clean build artifacts" },
    { "doc", "cargo doc --open", "📖 Build and open documentation" },
  }

  local opts = {
    -- Optional: your preferred theme
    theme = "dropdown",
  }

  pickers
    .new(opts, {
      prompt_title = "🦀 Rust Cargo Runner",
      finder = finders.new_table {
        results = cargo_commands,
        -- This formats how each entry is displayed
        entry_maker = function(entry)
          return {
            value = entry[2], -- The actual command, e.g., "cargo run"
            display = string.format("%-15s %s", entry[1], entry[3]), -- e.g., "run            🚀 Run the binary"
            ordinal = entry[1], -- Text used for sorting and filtering, e.g., "run"
          }
        end,
      },
      sorter = conf.generic_sorter(opts),
      attach_mappings = function(prompt_bufnr, map)
        actions.select_default:replace(function()
          actions.close(prompt_bufnr)
          local selection = require("telescope.actions.state").get_selected_entry()
          -- Executes the selected command in a new terminal window
          vim.cmd("term " .. selection.value)
        end)
        return true
      end,
    })
    :find()
end

-- Return the function so it can be required elsewhere
return {
  rust_runner = rust_runner,
}
