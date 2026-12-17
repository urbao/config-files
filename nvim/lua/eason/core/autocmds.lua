local augroup = vim.api.nvim_create_augroup("eason_wrap_and_colorcolumn", { clear = true })

local ignore_ft = {
  alpha = true,
  NvimTree = true,
  TelescopePrompt = true,
  lazy = true,
  mason = true,
  help = true,
  qf = true,
  trouble = true,
  noice = true,
  notify = true,
}

vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
  group = augroup,
  callback = function(ev)
    local buftype = vim.bo[ev.buf].buftype
    local ft = vim.bo[ev.buf].filetype

    if ft == "gitcommit" then
      -- Git commit: hard wrap at 72 chars, hint line at 72, visual wrap & spell check
      vim.opt_local.textwidth = 72
      vim.opt_local.formatoptions:append("t")
      vim.opt_local.wrap = true
      vim.opt_local.spell = true
    elseif buftype ~= "" or ignore_ft[ft] then
      -- Hide hint line and spell check in UI / special buffers
      vim.opt_local.colorcolumn = ""
      vim.opt_local.spell = false
    else
      -- Regular code files: hard wrap at 80 chars, hint line at 80, visual wrap
      vim.opt_local.textwidth = 80
      vim.opt_local.formatoptions:append("tc")
      vim.opt_local.wrap = true
      vim.opt_local.spell = false
    end
  end,
})
