-- JSON support configuration
-- The lazyvim.plugins.extras.lang.json import is in lua/config/lazy.lua
-- This file just ensures the fixjson formatter is installed

return {
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "fixjson",
      },
    },
  },
}
