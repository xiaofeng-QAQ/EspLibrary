local ESPLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaofeng-QAQ/EspLibrary/refs/heads/main/source.luau"))()
local Character = game.Players.LocalPlayer.Character

ESPLibrary.Config.TextSize = 22
ESPLibrary.Config.ShowDistance = true
ESPLibrary.Config.ShowDot = true
ESPLibrary.Config.Tracers = true
ESPLibrary.Config.TracerAnchor = "Bottom"
ESPLibrary.Config.ESPStyle = "Highlight"

ESPLibrary:Add(Character, Character.Name, Color3.fromRGB(0, 255, 0))

task.wait(5)

ESPLibrary:Update(Character, Character.Name .. " [Removing Soon]", Color3.fromRGB(255, 0, 0))

task.wait(5)

ESPLibrary:Remove(Character)

local crate = workspace:FindFirstChild("Crate")
if crate then
    ESPLibrary:AddObject(crate, "Crate", Color3.fromRGB(80, 255, 80))
    task.wait(5)
    ESPLibrary:RemoveObject(crate)
end

for _, plr in ipairs(game.Players:GetPlayers()) do
    if plr ~= game.Players.LocalPlayer and plr.Character then
        ESPLibrary:Add(plr.Character, plr.DisplayName, Color3.fromRGB(255, 80, 80))
    end
end

task.wait(5)

ESPLibrary:Unload()
