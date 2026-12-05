-- Apply the compatibility patch only when Navbuddy loads. Leave Lazy's checkout untouched.
return function(dir)
  local source = dir .. "/lua/nvim-navbuddy/init.lua"
  local patch = vim.fn.stdpath("config") .. "/patches/navbuddy-lsp.patch"
  local result = vim.system({ "patch", "--quiet", "--batch", "--forward", "--fuzz=0", "-o", "-", source, patch }, { text = true }):wait()
  assert(result.code == 0, "Navbuddy LSP patch no longer applies: " .. (result.stderr or ""))
  local navbuddy = assert(loadstring(result.stdout, "@" .. source))()
  package.loaded["nvim-navbuddy"] = navbuddy
  return navbuddy
end
