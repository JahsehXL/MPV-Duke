-- Windows treats Python's Scripts and mpv's scripts as the same name.
-- Keep automatic discovery limited to the portable configuration directory.
local utils = require 'mp.utils'
local dir = mp.command_native({'expand-path', '~~home/scripts'})
local names = assert(utils.readdir(dir, 'normal'))
table.sort(names)
for _, name in ipairs(names) do
    if name:sub(1, 1) ~= '.' then
        mp.commandv('load-script', utils.join_path(dir, name))
    end
end
