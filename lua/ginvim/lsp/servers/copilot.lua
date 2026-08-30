return {
  root_dir = function(buffer, callback)
    local filename = vim.fs.basename(vim.api.nvim_buf_get_name(buffer))
    local disabled = vim.iter({ "env", "conf", "local", "private" }):any(function(pattern)
      return filename:match(pattern) ~= nil
    end)
    if disabled then
      return
    end

    local root = vim.fs.root(buffer, { ".git" })
    if root then
      callback(root)
    end
  end,
  on_attach = function(_, buffer)
    local comment = vim.api.nvim_get_hl(0, { name = "Comment" })
    vim.api.nvim_set_hl(0, "ComplHint", vim.tbl_extend("force", comment, { underline = true }))
    local more = vim.api.nvim_get_hl(0, { name = "MoreMsg" })
    vim.api.nvim_set_hl(0, "ComplHintMore", vim.tbl_extend("force", more, { underline = true }))

    vim.lsp.inline_completion.enable(true, { bufnr = buffer })
    vim.keymap.set("i", "<C-e>", function()
      vim.lsp.inline_completion.get()
      if vim.fn.pumvisible() then
        return "<C-e>"
      end
    end, { silent = true, expr = true, buffer = buffer })
    vim.keymap.set("i", "<C-f>", function()
      vim.lsp.inline_completion.select()
    end, { silent = true, buffer = buffer })
    vim.keymap.set("i", "<C-b>", function()
      vim.lsp.inline_completion.select({ count = -vim.v.count1 })
    end, { silent = true, buffer = buffer })
  end,
}
