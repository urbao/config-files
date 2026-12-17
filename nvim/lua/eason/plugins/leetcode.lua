local leet_arg = "leetcode.nvim"

return {
  "kawre/leetcode.nvim",
  build = ":TSUpdate html",
  lazy = leet_arg ~= vim.fn.argv(0, -1),
  cmd = "Leet",
  dependencies = {
    "nvim-telescope/telescope.nvim",
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    arg = leet_arg,
    lang = "c", -- "cpp" | "python3" | "c" | "java" | "rust" | etc.
    cn = {
      enabled = false, -- set to true if using leetcode.cn
      translator = true,
      translate_problems = true,
    },
    storage = {
      home = vim.fn.stdpath("data") .. "/leetcode",
      cache = vim.fn.stdpath("cache") .. "/leetcode",
    },
    plugins = {
      non_standalone = true, -- allows opening :Leet in an active session with open buffers
    },
    logging = true,
    injector = {},
    cache = {
      update_interval = 60 * 60 * 24 * 7,
    },
    console = {
      open_on_runcode = true,
      dir = "row",
      size = {
        width = "90%",
        height = "75%",
      },
      result = {
        size = "60%",
      },
      testcase = {
        virt_text = true,
        size = "40%",
      },
    },
    description = {
      position = "left",
      width = "40%",
      show_stats = true,
    },
  },
  keys = {
    { "<leader>lm", "<cmd>Leet<cr>", desc = "LeetCode Menu" },
    { "<leader>le", "<cmd>Leet exit<cr>", desc = "LeetCode Exit" },
    { "<leader>lr", "<cmd>Leet run<cr>", desc = "LeetCode Run" },
    { "<leader>ls", "<cmd>Leet submit<cr>", desc = "LeetCode Submit" },
    { "<leader>li", "<cmd>Leet info<cr>", desc = "LeetCode Info" },
    { "<leader>ld", "<cmd>Leet daily<cr>", desc = "LeetCode Daily" },
    { "<leader>ll", "<cmd>Leet list<cr>", desc = "LeetCode List" },
    { "<leader>lt", "<cmd>Leet tabs<cr>", desc = "LeetCode Tabs" },
    { "<leader>lc", "<cmd>Leet console<cr>", desc = "LeetCode Console" },
    { "<leader>ly", "<cmd>Leet yank<cr>", desc = "LeetCode Yank Solution" },
    { "<leader>lo", "<cmd>Leet open<cr>", desc = "LeetCode Open in Browser" },
    { "<leader>lp", "<cmd>Leet lang<cr>", desc = "LeetCode Change Language" },
  },
}
