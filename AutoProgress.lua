local loader = [==[
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local scripts = {
    [1176784616] = "https://raw.githubusercontent.com/Ceepizz/rya/refs/heads/main/TowerDefense",
    [10771053183] = "https://raw.githubusercontent.com/Ceepizz/rya/refs/heads/main/NetAFish",
    [10774788635] = "https://api.jnkie.com/api/v1/luascripts/public/0fed62179f654644d9345f67cf015e8e455c821817bd0524414c89adbfeb028d/download",
}

local url = scripts[game.GameId]
if not url then return end

local env = (getgenv and getgenv()) or shared or _G

if env.__MacroHubLoaderGame == game then
    return
end

env.__MacroHubLoaderGame = game

local QueueOnTeleport =
    queue_on_teleport
    or queueonteleport
    or (syn and syn.queue_on_teleport)

local template = %q

if type(QueueOnTeleport) == "function" then
    pcall(function()
        QueueOnTeleport(string.format(template, template))
    end)
end

pcall(function()
    local source = game:HttpGet(url)
    local run = assert(loadstring(source))
    run()
end)
]==]

loadstring(string.format(loader, loader))()
