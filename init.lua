local path = vim.fn.system("luarocks path --bin")
local rock_path = string.match(path, "export LUA_PATH='([^']*)'")
local rock_cpath = string.match(path, "export LUA_CPATH='([^']*)'")

if rock_path then
  package.path = package.path .. ";" .. rock_path
end

if rock_cpath then
  package.cpath = package.cpath .. ";" .. rock_cpath
end
require("config.basic")
require("config.keymap")
require("config.lazy")
require("plugins.vague")
