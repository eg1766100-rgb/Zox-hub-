-- ZOX HUB MOBILE V2.0
-- Interface visual

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ZOX_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 240)
panel.Position = UDim2.new(0.5, -130, 0.5, -120)
panel.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
panel.Active = true
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius =
    UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 140, 255)
stroke.Thickness = 2
stroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 45)
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(10, 0)
title.Text = "⚡ ZOX HUB"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = panel

local function makeButton(name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.85, 0, 0, 38)
    b.Position = UDim2.new(0.075, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(15, 75, 150)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = panel

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 8)

    return b
end

local training = makeButton("AIM TRAINING: OFF", 60)
local settings = makeButton("CONFIGURAÇÕES", 108)
local close = makeButton("FECHAR HUB", 156)

local active = false

training.Activated:Connect(function()
    active = not active
    training.Text = active and
        "AIM TRAINING: ON" or
        "AIM TRAINING: OFF"
end)

settings.Activated:Connect(function()
    settings.Text = "ZOX HUB V2.0"
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Arrastar no celular
local dragging = false
local dragStart, startPos

panel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("ZOX HUB V2.0 carregado!")
