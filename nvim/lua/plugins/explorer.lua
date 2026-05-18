-- Make <leader>e focus/open Snacks Explorer (same as <leader>E but always focuses)
-- <leader>E (uppercase) behavior: toggles Snacks Explorer
-- <leader>e (lowercase) behavior: opens/focuses Snacks Explorer without toggling closed
return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>e",
        function()
          Snacks.explorer({ focus = true })
        end,
        desc = "Explorer Snacks (Focus)",
      },
    },
  },
}
