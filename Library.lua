-- Change this value on GitHub: 1 = macrohub.lua, 2 = macrohubv3.lua.
local selectedVersion = 1

local versions = {
    [1] = "https://raw.githubusercontent.com/Ceepizz/rya/refs/heads/main/macrohub.lua",
    [2] = "https://raw.githubusercontent.com/Ceepizz/rya/refs/heads/main/macrohubv3.lua"
}

local url = assert(versions[selectedVersion], "Unsupported Macro Hub library version")
local source = game:HttpGet(url .. "?cache=" .. tostring(os.time()))
local library = assert(loadstring(source))()
assert(type(library) == "table" and type(library.Window) == "function", "Invalid Macro Hub UI library")
return library
