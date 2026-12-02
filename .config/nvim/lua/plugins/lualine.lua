-- 12-hour clock in the right-most section. Extends LazyVim's status line (and the
-- transparent theme from lualine-transparent.lua) instead of replacing it.
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.sections.lualine_z = {
      {
        function()
          return os.date("%I:%M %p")
        end,
        icon = "",
      },
    }
  end,
}
