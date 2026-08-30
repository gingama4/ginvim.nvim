local M = {}

local function filter(locations)
  local seen, result = {}, {}
  for _, location in ipairs(locations) do
    seen[location.filename] = seen[location.filename] or {}
    if not seen[location.filename][location.lnum] then
      table.insert(result, location)
      seen[location.filename][location.lnum] = true
    end
  end
  return result
end

function M.open()
  vim.lsp.buf.definition({
    on_list = function(args)
      local items = filter(args.items)
      if #items > 1 then
        vim.fn.setqflist({}, " ", { title = "LSP locations", items = items })
        vim.cmd("botright copen")
      elseif items[1] then
        local location = items[1]
        local buffer = location.bufnr or vim.fn.bufadd(location.filename)
        vim.bo[buffer].buflisted = true
        vim.api.nvim_win_set_buf(0, buffer)
        vim.api.nvim_win_set_cursor(0, { location.lnum, location.col - 1 })
        vim.cmd("normal! zv")
      end
    end,
  })
end

return M
