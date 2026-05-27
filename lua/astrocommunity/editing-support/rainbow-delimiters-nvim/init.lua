return {
  {
    "HiPhish/rainbow-delimiters.nvim",
    submodules = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<Leader>u("] = {
                function()
                  local bufnr = vim.api.nvim_get_current_buf()
                  require("rainbow-delimiters").toggle(bufnr)
                  require("astrocore").notify(
                    string.format(
                      "Buffer rainbow delimeters %s",
                      require("rainbow-delimiters").is_enabled(bufnr) and "on" or "off"
                    )
                  )
                end,
                desc = "Toggle rainbow delimeters (buffer)",
              },
              ["<Leader>uR"] = {
                function()
                  local rd = require "rainbow-delimiters"
                  local current_buf = vim.api.nvim_get_current_buf()
                  local was_enabled = rd.is_enabled(current_buf)
                  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if vim.api.nvim_buf_is_loaded(buf) and rd.is_enabled(buf) == was_enabled then
                      rd.toggle(buf)
                    end
                  end
                  require("astrocore").notify(
                    string.format("Global rainbow delimeters %s", not was_enabled and "on" or "off")
                  )
                end,
                desc = "Toggle rainbow delimeters (global)",
              },
            },
          },
        },
      },
    },
    specs = {
      {
        "catppuccin",
        optional = true,
        ---@type CatppuccinOptions
        opts = { integrations = { rainbow_delimiters = true } },
      },
    },
    event = "User AstroFile",
    main = "rainbow-delimiters.setup",
    opts = {
      condition = function(bufnr)
        local buf_utils = require "astrocore.buffer"
        return buf_utils.is_valid(bufnr) and not buf_utils.is_large(bufnr)
      end,
    },
  },
}
