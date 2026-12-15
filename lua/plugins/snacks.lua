math.randomseed(os.time())

--- set your banner here:
local BANNER_FILE = "infinite-gaming"
local BANNER_PATH = string.gsub(debug.getinfo(1).source, "snacks.lua", "banners/" .. BANNER_FILE .. ".txt")
BANNER_PATH = string.gsub(BANNER_PATH, "@", "")

local HEADER = {}
for line in io.lines(BANNER_PATH) do
  table.insert(HEADER, line)
end

table.insert(HEADER, "\n")

--- NOTE: if not using splashes you should comment out this section

-- must determine absolute file path, can use this file to do that
local SPLASHES_PATH = string.gsub(debug.getinfo(1).source, "snacks.lua", "splashes.txt")
SPLASHES_PATH = string.gsub(SPLASHES_PATH, "@", "")

local SPLASHES = {}
for line in io.lines(SPLASHES_PATH) do
  local formatted = string.gsub(line, "\\n", "\n")
  table.insert(SPLASHES, formatted)
end

--- this will set a random splash on load
local SPLASH = SPLASHES[math.random(#SPLASHES)]

--- or comment that out and set the splash here (good for checking formatting)
-- local SPLASH = SPLASHES[#SPLASHES]

table.insert(HEADER, SPLASH)

--- NOTE: that's it you can stop commenting out now.

---@type LazySpec
return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = table.concat(HEADER, "\n"),
        },
      },
    },
  },
}
