# EspLibrary
```markdown
# EspLibrary

A lightweight ESP library for Roblox. Supports Highlight and Adornment styles, tracers, off-screen arrows, center dot, player/object filtering, and more.

## Installation

```lua
local ESPLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaofeng-QAQ/EspLibrary/refs/heads/main/source.luau"))()
```

Function List

```lua
-- Object operations
ESPLibrary:Add(Object, Text, Color) -- Add ESP to a BasePart or Model, returns the element table
ESPLibrary:AddObject(Object, Text, Color) -- Alias of Add, for non-player objects
ESPLibrary:Remove(Object) -- Remove ESP from an object and destroy its drawings
ESPLibrary:RemoveObject(Object) -- Alias of Remove
ESPLibrary:Update(Object, Text, Color) -- Update an existing ESP's text or color; pass nil to keep unchanged
ESPLibrary:Unload() -- Unload the library, remove all ESPs and disconnect all connections

-- Style / performance
ESPLibrary.Config.ESPStyle = "Highlight" | "Adornment" | "SphereAdornment" | "CylinderAdornment" -- Main ESP style
ESPLibrary.Config.Font = Enum.Font.RobotoCondensed -- Text font
ESPLibrary.Config.TextSize = 20 -- Text size
ESPLibrary.Config.RenderRate = 60 -- Refreshes per second
ESPLibrary.Config.Rainbow = false -- Rainbow coloring

-- Highlight style
ESPLibrary.Config.FillTransparency = 0.5 -- Fill transparency
ESPLibrary.Config.OutlineTransparency = 0 -- Outline transparency
ESPLibrary.Config.OutlineColor = Color3.fromRGB(255, 255, 255) -- Outline color, used when MatchColors is false
ESPLibrary.Config.MatchColors = true -- Whether outline matches fill color
ESPLibrary.Config.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop -- Highlight depth mode

-- Adornment style
ESPLibrary.Config.AdornmentColor = Color3.fromRGB(255, 255, 255) -- Adornment color
ESPLibrary.Config.AdornmentTransparency = 0.5 -- Adornment transparency
ESPLibrary.Config.UseElementColorForAdornment = true -- Adornment uses element color

-- Tracers
ESPLibrary.Config.Tracers = true -- Show tracers
ESPLibrary.Config.TracerAnchor = "Bottom" -- Tracer origin: "Top", "Bottom", "Center", "Mouse", "TopLeft", etc.
ESPLibrary.Config.TracerThickness = 2 -- Tracer thickness
ESPLibrary.Config.TracerTransparency = 0 -- Tracer transparency

-- Off-screen arrows
ESPLibrary.Config.Arrows = true -- Show off-screen arrows
ESPLibrary.Config.ArrowStyle = "Image" | "Triangle" -- Arrow style
ESPLibrary.Config.ArrowRadius = 0.35 -- Arrow radius relative to viewport height
ESPLibrary.Config.ArrowSize = 50 -- Image arrow size
ESPLibrary.Config.TriangleSize = 18 -- Triangle arrow size
ESPLibrary.Config.TriangleThickness = 1 -- Triangle arrow thickness
ESPLibrary.Config.TriangleFilled = true -- Triangle arrow filled
ESPLibrary.Config.TriangleTransparency = 0 -- Triangle arrow transparency
ESPLibrary.Config.TriangleAntiAliasing = false -- Triangle anti-aliasing

-- Text content
ESPLibrary.Config.ShowName = true -- Show name
ESPLibrary.Config.ShowHealth = false -- Show health
ESPLibrary.Config.ShowDistance = false -- Show distance
ESPLibrary.Config.DistanceSuffix = " studs" -- Distance suffix
ESPLibrary.Config.MaxDistance = 5000 -- Max distance to render, 0 = unlimited

-- Filters
ESPLibrary.Config.TeamCheck = false -- Skip teammates
ESPLibrary.Config.VisibleCheck = false -- Skip occluded targets
ESPLibrary.Config.AliveCheck = true -- Skip dead targets

-- Player / object split
ESPLibrary.Config.PlayersEnabled = true -- ESP for player characters
ESPLibrary.Config.ObjectsEnabled = true -- ESP for regular objects

-- Center dot
ESPLibrary.Config.ShowDot = false -- Show center dot, off by default
ESPLibrary.Config.DotSize = 8 -- Dot diameter in pixels
ESPLibrary.Config.DotOutline = true -- Dot outline
ESPLibrary.Config.DotOutlineColor = Color3.fromRGB(255, 255, 255) -- Dot outline color
ESPLibrary.Config.DotOutlineThickness = 1 -- Dot outline thickness
```

Example Usage

```lua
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
```
