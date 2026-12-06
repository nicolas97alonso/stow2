-- 🗂️ File Explorer: neo-tree
return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  -- neo-tree's README: it lazy-loads itself, and `nvim <dir>` has to hijack netrw
  -- before a buffer exists. As with any non-lazy plugin, the keymap is set in
  -- `init` rather than through lazy's `keys` trigger.
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  init = function()
    vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file explorer" })
  end,
  opts = {
    close_if_last_window = true,
    window = {
      width = 30,
      mappings = {
        -- Default is toggle_node, which swallows <leader> inside the tree.
        ["<space>"] = "none",
      },
    },
    filesystem = {
      hijack_netrw_behavior = "open_current",
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
      filtered_items = {
        hide_dotfiles = false,
        never_show = { ".DS_Store" },
      },
    },
  },
}
