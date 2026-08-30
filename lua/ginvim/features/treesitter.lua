local M = {}

function M.setup(config)
  require("ginvim.util.scheduler").now_if_args(function()
    local pack = require("ginvim.util.pack")
    pack.on_change("nvim-treesitter", { "update" }, vim.cmd.TSUpdate, "Update tree-sitter parsers")
    pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

    local missing = vim.tbl_filter(function(language)
      return #vim.api.nvim_get_runtime_file("parser/" .. language .. ".*", false) == 0
    end, config.treesitter.languages)
    if #missing > 0 then
      require("nvim-treesitter").install(missing)
    end

    local filetypes = vim.iter(config.treesitter.languages):map(vim.treesitter.language.get_filetypes):flatten():totable()
    require("ginvim.util.autocmd").create("FileType", filetypes, function(event)
      vim.treesitter.start(event.buf)
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo.foldmethod = "expr"
      if event.match == "php" then
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end, "Enable tree-sitter")
  end)
end

return M
