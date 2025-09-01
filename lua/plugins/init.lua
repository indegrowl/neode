return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    lazy = false,
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "rust",
        "toml",
        "wgsl",
        "wgsl_bevy",
      },
      textobjects = {
        select = {
          enable = true,
          -- Automatically jump forward to textobj, similar to targets.vim
          lookahead = true,
          keymaps = {
            -- You can use the capture groups defined in textobjects.scm
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
            ["al"] = "@loop.outer",
            ["il"] = "@loop.inner",
            ["aa"] = "@parameter.outer",
            ["ia"] = "@parameter.inner",
            ["ab"] = "@block.outer",
            ["ib"] = "@block.inner",
          },
        },
      },
      goto_next_start = {
        ["]m"] = "@function.outer",
        ["]]"] = { query = "@class.outer", desc = "Next class start" },
        --
        -- You can use regex matching (i.e. lua pattern) and/or pass a list in a "query" key to group multiple queries.
        ["]o"] = "@loop.*",
        -- ["]o"] = { query = { "@loop.inner", "@loop.outer" } }
        --
        -- You can pass a query group to use query from `queries/<lang>/<query_group>.scm file in your runtime path.
        -- Below example nvim-treesitter's `locals.scm` and `folds.scm`. They also provide highlights.scm and indent.scm.
        ["]s"] = { query = "@local.scope", query_group = "locals", desc = "Next scope" },
        ["]z"] = { query = "@fold", query_group = "folds", desc = "Next fold" },
      },
      goto_next_end = {
        ["]M"] = "@function.outer",
        ["]["] = "@class.outer",
      },
      goto_previous_start = {
        ["[m"] = "@function.outer",
        ["[["] = "@class.outer",
      },
      goto_previous_end = {
        ["[M"] = "@function.outer",
        ["[]"] = "@class.outer",
      },
      swap_next = {
        ["<leader>a"] = "@parameter.inner",
      },
      swap_previous = {
        ["<leader>A"] = "@parameter.inner",
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)

      -- Define the keys you want to use for these text objects
      local textobjects = {
        { key = "f", obj = "af", desc = "around function" },
        { key = "if", obj = "if", desc = "inner function" },
        { key = "c", obj = "ac", desc = "around class" },
        { key = "ic", obj = "ic", desc = "inner class" },
        { key = "l", obj = "al", desc = "around loop" },
        { key = "il", obj = "il", desc = "inner loop" },
        { key = "a", obj = "aa", desc = "around argument" },
        { key = "ia", obj = "ia", desc = "inner argument" },
        { key = "b", obj = "ab", desc = "around block" },
        { key = "ib", obj = "ib", desc = "inner block" },
        -- Keymaps for the new text objects
        { key = "/", obj = "a/", desc = "around comment" },
        { key = "s", obj = "as", desc = "around statement" },
        { key = "is", obj = "is", desc = "inner statement" },
        { key = "cond", obj = "acond", desc = "around conditional" },
        { key = "icond", obj = "icond", desc = "inner conditional" },
      }

      -- Loop through and create keymaps for operator-pending and visual modes
      for _, textobj in ipairs(textobjects) do
        vim.keymap.set({ "o", "v" }, textobj.key, textobj.obj, { desc = "Select " .. textobj.desc })
      end
    end,
  },
}
