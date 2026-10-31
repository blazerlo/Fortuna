--// Loader 
local SCRIPT_MAP = {
    [292439477]        = "https://raw.githubusercontent.com/blazerlo/Fortuna/refs/heads/main/main/PhantomForces.lua",
    [114234929420007] = "https://raw.githubusercontent.com/blazerlo/Fortuna/refs/heads/main/main/bloxstrike.lua",
}

local url = SCRIPT_MAP[game.PlaceId]
if not url then
    return
end

local ok, source = pcall(function()
    return game:HttpGet(url, true)
end)

if not ok or type(source) ~= "string" or #source == 0 then
    return
end

local chunk, err = loadstring(source, "@" .. url)
if not chunk then
    return
end

pcall(chunk)
