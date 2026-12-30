local function SelectLibraryURL(configText)
    local versions = {
        [1] = "https://raw.githubusercontent.com/Ceepizz/rya/main/macrohub.lua",
        [2] = "https://raw.githubusercontent.com/Ceepizz/rya/main/macrohubv3.lua"
    }

    return versions[tonumber(configText)] or versions[1]
end
