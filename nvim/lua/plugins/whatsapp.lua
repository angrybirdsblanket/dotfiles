return {
  "dwmkerr/whatsapp.nvim",
  lazy = false,
  build = "make build",
  config = function(plugin)
    local dist = plugin.dir .. "/dist"
    vim.opt.rtp:append(dist)

    -- Manually source plugin/ files inside dist/ so :WhatsApp is registered
    for _, file in ipairs(vim.fn.glob(dist .. "/plugin/*.{lua,vim}", false, true)) do
      vim.cmd.source(file)
    end

    require("whatsapp").setup()
    vim.keymap.set({ "n", "v" }, "<leader>wa", "<cmd>WhatsApp<CR>", { desc = "Open WhatsApp" })
  end,
}
