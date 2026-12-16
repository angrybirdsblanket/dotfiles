local home = vim.loop.os_homedir()

return {
  {
    'andweeb/presence.nvim',
    event = 'VeryLazy',
    config = function()
      require('presence').setup({
        workspace_text = function(filename)
          local path = vim.fn.expand("%:p")
          if path:match("^" .. home .. "/dotfiles/[^/]+/") then
            return "configuring"
          elseif path:match("^" .. home .. "/dotfiles/") then
            return "configuring"
          elseif path:match("^" .. home .. "/GameDev/[^/]+/") then
            return "Game Dev-ing"
          end
          local cwd = vim.fn.getcwd()
          return ("Editing %s"):format(vim.fn.fnamemodify(cwd, ":t"))
        end,
      })
    end,
  },
}

