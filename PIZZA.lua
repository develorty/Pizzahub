
--================================
--       PIZZA SILVER 🍕
--       FREE EDITION
--================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PIZZA_SILVER"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(280, 410)
main.Position = UDim2.new(0.5, -140, 0.5, -205)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local border = Instance.new("UIStroke")
border.Color = Color3.fromRGB(190, 190, 200)
border.Thickness = 2
border.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 50)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "🍕 PIZZA SILVER"
title.TextColor3 = Color3.fromRGB(230, 190, 90)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -40, 0, 12)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(130, 45, 45)
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = main

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -20, 1, -70)
list.Position = UDim2.fromOffset(10, 60)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 4
list.CanvasSize = UDim2.fromOffset(0, 390)
list.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = list

local function addButton(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(65, 67, 75)
    button.TextColor3 = Color3.fromRGB(245, 245, 245)
    button.Text = name
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Parent = list

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

    button.MouseButton1Click:Connect(function()
        print("PIZZA SILVER: " .. name)
    end)
end

addButton("🪽 Fly")
addButton("👤 Player List")
addButton("⚡ Speed")
addButton("👁️ Spectate")
addButton("✨ Golden Drink")
addButton("💃 Emotes")
addButton("💥 Bang")
addButton("🌀 Fling")
addButton("⚙️ Settings")

print("PIZZA SILVER Loaded!")

