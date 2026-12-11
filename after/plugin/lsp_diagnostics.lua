local function set_diagnostics(enabled)
  vim.diagnostic.enable(enabled)
  vim.notify('Diagnostics ' .. (enabled and 'on' or 'off'), vim.log.levels.INFO)
end

vim.api.nvim_create_user_command('ToggleDiag', function()
  set_diagnostics(not vim.diagnostic.is_enabled())
end, { force = true })

vim.api.nvim_create_user_command('ToggleDiagOn', function()
  set_diagnostics(true)
end, { force = true })

vim.api.nvim_create_user_command('ToggleDiagOff', function()
  set_diagnostics(false)
end, { force = true })

vim.api.nvim_create_user_command('ToggleDiagDefault', function()
  set_diagnostics(true)
end, { force = true })
