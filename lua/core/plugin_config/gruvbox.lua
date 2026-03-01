vim.o.termguicolors = true

local function is_dark_mode()
  local handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
  local result = handle:read("*a")
  handle:close()
  return result:match("Dark") ~= nil
end

local last_bg = nil

local function update_gruvbox()
  local bg = is_dark_mode() and "dark" or "light"
  if bg ~= last_bg then
    vim.o.background = bg
    vim.cmd("colorscheme gruvbox")
    last_bg = bg
  end
end

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    update_gruvbox()
  end
})

local timer = vim.loop.new_timer()
timer:start(0, 5000, vim.schedule_wrap(function()
  update_gruvbox()
end))



-- vim.o.background = is_dark_mode() and "dark" or "light"

-- vim.cmd [[ colorscheme gruvbox ]]
