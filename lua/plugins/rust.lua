return {
  {
    "mrcjkb/rustaceanvim",
    version = "^4", -- Recommended
    ft = { "rust" },
    config = function()
      local extension_path = os.getenv('HOME') .. "/.local/share/nvim/mason/packages/codelldb".. "/extension/"
      local codelldb_path = extension_path .. "adapter/codelldb"
      -- local liblldb_path = extension_path.. "lldb/lib/liblldb.dylib"
	-- If you are on Linux, replace the line above with the line below:
	local liblldb_path = extension_path .. "lldb/lib/liblldb.so"
      local cfg = require('rustaceanvim.config')
      vim.g.rustaceanvim = {
        dap = {
          adapter = cfg.get_codelldb_adapter(codelldb_path, liblldb_path),
        },
        -- Plugin configuration
        tools = {},
        -- LSP configuration
        server = {
          on_attach = function(client, bufnr)
            -- General LSP settings and keybindings
            -- Enable completion triggered by <c-x><c-o>
            vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")

            -- Mappings.
            -- See `:help vim.lsp.*` for documentation on any of the below functions
            local bufopts = { noremap = true, silent = true, buffer = bufnr }

            -- Helper function for toggle notifications
            local function notify_toggle(option, value)
              if value then
                vim.notify("Diagnostic " .. option .. " enabled", vim.log.levels.INFO)
              else
                vim.notify("Diagnostic " .. option .. " disabled", vim.log.levels.WARN)
              end
            end

            -- Toggle virtual text (end-of-line diagnostics)
            local function toggle_virtual_text()
              local config = vim.diagnostic.config()
              config.virtual_text = not config.virtual_text
              vim.diagnostic.config(config)
              notify_toggle("virtual text", config.virtual_text)
            end

            -- Toggle diagnostic signs in the gutter
            local function toggle_signs()
              local config = vim.diagnostic.config()
              config.signs = not config.signs
              vim.diagnostic.config(config)
              notify_toggle("signs", config.signs)
            end

            -- Toggle underlining for diagnostics
            local function toggle_underline()
              local config = vim.diagnostic.config()
              config.underline = not config.underline
              vim.diagnostic.config(config)
              notify_toggle("underline", config.underline)
            end

            local function toggle_inlay_hints()
              local is_enabled = vim.lsp.inlay_hint.is_enabled(bufnr)
              vim.lsp.inlay_hint.enable(bufnr, not is_enabled)
              if not is_enabled then
                vim.notify("Inlay hints enabled", vim.log.levels.INFO)
              else
                vim.notify("Inlay hints disabled", vim.log.levels.WARN)
              end
            end

            local map = vim.keymap.set
            -- Keymaps for toggling UI elements
            map("n", "<leader>udv", toggle_virtual_text, { buffer = bufnr, desc = "Toggle Virtual Text" })
            map("n", "<leader>uds", toggle_signs, { buffer = bufnr, desc = "Toggle Signs" })
            map("n", "<leader>udi", toggle_inlay_hints, { buffer = bufnr, desc = "Toggle Inlay Hints" })
            map("n", "<leader>udu", toggle_underline, { buffer = bufnr, desc = "Toggle Underline" })
            map("n", "<leader>ld", vim.diagnostic.open_float, { buffer = bufnr, desc = "Line Diagnostics" })

            -- Go to ...
            map("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", bufopts)
            map("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", bufopts)
            map("n", "gy", "<cmd>lua vim.lsp.buf.type_definition()<CR>", bufopts)
            map("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", bufopts)
            map("n", "gR", "<cmd>lua vim.lsp.buf.references()<CR>", bufopts)

            -- Peek ...
            map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", bufopts)
            map("i", "<C-p>", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature Help" })
            map("n", "<leader>pd", "<cmd>lua vim.lsp.buf.peek_definition()<CR>", bufopts)
            map("n", "<leader>pi", "<cmd>lua vim.lsp.buf.peek_implementation()<CR>", bufopts)

            -- References and Symbols
            map("n", "<leader>fds", "<cmd>lua vim.lsp.buf.document_symbol()<CR>", bufopts)
            map("n", "<leader>fws", "<cmd>lua vim.lsp.buf.workspace_symbol('')<CR>", bufopts)

            -- Rust-analyzer specific command for workspace symbols including dependencies
            -- We can prompt the user for a query
            map("n", "<leader>lwsa", function()
              local query = vim.fn.input "Workspace Symbols (incl. dependencies): "
              if query ~= "" then
                vim.lsp.buf.execute_command {
                  command = "rust-analyzer.workspace.symbol.dependencies",
                  arguments = { query },
                }
              end
            end, bufopts)

            -- Call Hierarchy
            map("n", "<leader>lci", "<cmd>lua vim.lsp.buf.incoming_calls()<CR>", bufopts)
            map("n", "<leader>lco", "<cmd>lua vim.lsp.buf.outgoing_calls()<CR>", bufopts)

            -- Type Hierarchy
            map("n", "<leader>lth", "<cmd>lua require('rustaceanvim.type_hierarchy').type_hierarchy()<CR>", bufopts)

            -- Other useful mappings
            map("n", "gr", "<cmd>lua vim.lsp.buf.rename()<CR>", bufopts)
            map("n", "<leader>la", "<cmd>lua vim.lsp.buf.code_action()<CR>", bufopts)
            map("n", "<leader>lf", "<cmd>lua vim.lsp.buf.format({ async = true })<CR>", bufopts)
          end,
          settings = {
            ["rust-analyzer"] = {
              check = {
                command = "clippy",
                inlayHints = {
                  typeHints = { enable = true },
                  chainingHints = { enable = true },
                  parameterHints = { enable = true },
                },
              },
            },
          },
        },
      }
    end,
  },

  {
    "mfussenegger/nvim-dap",
    -- Place inside the config function of your lazy.nvim spec for "mfussenegger/nvim-dap"
    config = function()
      local dap = require "dap"
      local dap_view = require "dap-view"

      -- Session Control
      vim.keymap.set("n", "<Leader>dc", dap.continue, { desc = "DAP: Continue" })
      vim.keymap.set("n", "<Leader>dx", function()
        dap.disconnect()
        dap_view.close()
      end, { desc = "DAP: Disconnect & Close UI" })
      vim.keymap.set("n", "<Leader>dC", dap.run_to_cursor, { desc = "DAP: Run to Cursor" })
      vim.keymap.set("n", "<Leader>dt", dap.terminate, { desc = "DAP: Terminate" })

      -- Stepping
      vim.keymap.set("n", "<Leader>dj", dap.step_over, { desc = "DAP: Step Over" })
      vim.keymap.set("n", "<Leader>dk", dap.step_into, { desc = "DAP: Step Into" })
      vim.keymap.set("n", "<Leader>do", dap.step_out, { desc = "DAP: Step Out" })

      -- Breakpoints
      vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
      vim.keymap.set("n", "<Leader>dB", function()
        dap.set_breakpoint(vim.fn.input "Breakpoint condition: ")
      end, { desc = "DAP: Set Conditional Breakpoint" })

      -- UI Toggles (On-Demand)
      vim.keymap.set("n", "<Leader>du", dap_view.toggle, { desc = "DAP: Toggle UI (dap-view)" })
      vim.keymap.set("n", "<Leader>ds", function()
        local widgets = require "dap.ui.widgets"
        widgets.centered_float(widgets.scopes)
      end, { desc = "DAP: View Scopes (float)" })
      vim.keymap.set("n", "<Leader>dr", dap.repl.open, { desc = "DAP: Open REPL" })
    end,
    -- In your lazy.nvim spec for nvim-dap
    dependencies = {
      {
        "igorlfs/nvim-dap-view",
        config = function()
          require("dap-view").setup {
            auto_toggle = false, -- This is the key setting (and the default)
            -- Other customization for icons, etc. can go here
          }
        end,
      },
      --... other dependencies like virtual-text
    },
  },
  {
    "williamboman/mason.nvim",
    -- Ensure Mason is configured according to its documentation.
  },
}
