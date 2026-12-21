

-- PIZZA LOAD | SILVER EDITION
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "PizzaLoad"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local silver = Color3.fromRGB(185, 190, 200)
local dark = Color3.fromRGB(25, 27, 32)
local panel = Color3.fromRGB(39, 42, 49)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = dark
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = silver
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 48)
title.Position = UDim2.fromOffset(14, 4)
title.BackgroundTransparency = 1
title.Text = "PIZZA LOAD | SILVER"
title.TextColor3 = silver
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -43, 0, 9)
close.Text = "×"
close.TextSize = 25
close.TextColor3 = silver
close.BackgroundColor3 = panel
close.Parent = main

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

local tabs = {"Main", "Movement", "Animations", "Settings"}
local selected = "Main"

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 105)
content.Size = UDim2.new(1, -24, 1, -118)
content.BackgroundTransparency = 1
content.Parent = main

local tabBar = Instance.new("Frame")
tabBar.Position = UDim2.fromOffset(10, 55)
tabBar.Size = UDim2.new(1, -20, 0, 42)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 5)
tabLayout.Parent = tabBar

local function clearContent()
    for _, v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
end

local function addButton(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = panel
    button.TextColor3 = silver
    button.Text = name .. "  |  OFF"
    button.TextSize = 15
    button.Font = Enum.Font.GothamSemibold
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(function()
        local active = button:GetAttribute("Active") or false
        active = not active
        button:SetAttribute("Active", active)
        button.Text = name .. (active and "  |  ON" or "  |  OFF")
    end)
end

local function showTab(tab)
    selected = tab
    clearContent()

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.Parent = content

    local options = {
        Main = {"Ragdoll", "Bang Face", "Bang Bang"},
        Movement = {"Fly", "Speed", "Jump", "Noclip"},
        Animations = {"Dance", "Funny Face", "Player Interaction"},
        Settings = {"Premium", "Silver", "Free"}
    }

    for _, name in ipairs(options[tab]) do
        addButton(name)
    end
end

for _, tab in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(73, 38)
    b.BackgroundColor3 = panel
    b.TextColor3 = silver
    b.Text = tab
    b.TextSize = 11
    b.Parent = tabBar

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 7)

    b.MouseButton1Click:Connect(function()
        showTab(tab)
    end)
end

-- Drag support
local dragging, dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

showTab("Main")
