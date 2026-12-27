
-- ZOX HUB MOBILE
-- Coloque em StarterPlayerScripts
-- LocalScript | Roblox Studio

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local gui = Instance.new("ScreenGui")
gui.Name = "ZOX_HUB"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(230, 230)
panel.Position = UDim2.new(0.5, -115, 0.4, 0)
panel.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
panel.Active = true
panel.Draggable = true
panel.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
title.Text = "ZOX HUB 🔥"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 22
title.Parent = panel

local function createButton(name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 42)
    b.Position = UDim2.fromOffset(10, y)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 16
    b.Text = name
    b.Parent = panel
    return b
end

local espButton = createButton("ESP: OFF", 55)
local aimButton = createButton("AIM TRAINING: OFF", 105)
local closeButton = createButton("FECHAR", 155)

local espEnabled = false
local aimEnabled = false
local highlights = {}

espButton.Activated:Connect(function()
    espEnabled = not espEnabled
    espButton.Text = espEnabled and "ESP: ON" or "ESP: OFF"
end)

aimButton.Activated:Connect(function()
    aimEnabled = not aimEnabled
    aimButton.Text = aimEnabled
        and "AIM TRAINING: ON"
        or "AIM TRAINING: OFF"
end)

closeButton.Activated:Connect(function()
    panel.Visible = false
end)

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(65, 50)
openButton.Position = UDim2.new(0, 10, 0.7, 0)
openButton.Text = "ZOX"
openButton.TextSize = 18
openButton.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
openButton.TextColor3 = Color3.new(1,1,1)
openButton.Parent = gui

openButton.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

RunService.RenderStepped:Connect(function()
    for _, target in ipairs(workspace:GetChildren()) do
        if target:IsA("Model")
        and target:GetAttribute("TrainingTarget") == true then

            if espEnabled then
                if not highlights[target] then
                    local h = Instance.new("Highlight")
                    h.Adornee = target
                    h.FillColor = Color3.fromRGB(0, 170, 255)
                    h.Parent = target
                    highlights[target] = h
                end
                highlights[target].Enabled = true
            elseif highlights[target] then
                highlights[target].Enabled = false
            end
        end
    end
end)

print("ZOX HUB carregado com sucesso!")
