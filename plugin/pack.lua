local function get_plugin_names(predicate)
  return vim
    .iter(vim.pack.get(nil, { info = false }))
    :filter(predicate or function()
      return true
    end)
    :map(function(p)
      return p.spec.name
    end)
    :totable()
end

local function complete_plugins(arg_lead)
  return vim
    .iter(get_plugin_names())
    :filter(function(name)
      return vim.startswith(name, arg_lead)
    end)
    :totable()
end

vim.api.nvim_create_user_command('PackRm', function(opts)
  vim.pack.del(opts.fargs, { force = opts.bang })
end, {
  nargs = '+',
  bang = true,
  complete = complete_plugins,
  desc = 'Remove specified vim.pack plugins from disk',
})

vim.api.nvim_create_user_command('PackRmAll', function(opts)
  local names = get_plugin_names()
  if #names == 0 then
    vim.notify('No vim.pack plugins installed', vim.log.levels.INFO)
    return
  end

  if not opts.bang then
    local choice = vim.fn.confirm(
      ('Remove all %d vim.pack plugins from disk?'):format(#names),
      '&Yes\n&No',
      2,
      'Warning'
    )
    if choice ~= 1 then
      return
    end
  end

  vim.pack.del(names, { force = true })
end, {
  bang = true,
  desc = 'Remove all vim.pack plugins from disk',
})

vim.api.nvim_create_user_command('PackClean', function()
  local inactive = get_plugin_names(function(p)
    return not p.active
  end)
  if #inactive == 0 then
    vim.notify('No inactive vim.pack plugins to clean', vim.log.levels.INFO)
    return
  end

  vim.pack.del(inactive)
end, {
  desc = 'Remove inactive vim.pack plugins from disk',
})

vim.api.nvim_create_user_command('PackUpdate', function(opts)
  local names = #opts.fargs > 0 and opts.fargs or nil
  vim.pack.update(names, { force = opts.bang })
end, {
  nargs = '*',
  bang = true,
  complete = complete_plugins,
  desc = 'Update vim.pack plugins',
})
