local pack = require("ginvim.util.pack")

vim.api.nvim_create_user_command("GinPackUpdate", function()
  pack.remove_unused()
  vim.pack.update()
end, { desc = "Update packages" })

vim.api.nvim_create_user_command("GinPackSync", function()
  pack.remove_unused()
  vim.pack.update(nil, { target = "lockfile" })
end, { desc = "Sync packages with the lockfile" })
