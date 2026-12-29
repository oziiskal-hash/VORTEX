
--[[
    VORTEX LOADER V1
    Forest Edition
    Standalone Roblox GUI
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("VORTEX_LOADER")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "VORTEX_LOADER"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 190)
main.Position = UDim2.new(0.5, -170, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(12, 20, 15)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(45, 180, 85)
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "VORTEX"
title.TextColor3 = Color3.fromRGB(90, 255, 130)
title.TextSize = 34
title.Font = Enum.Font.GothamBlack
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 22)
subtitle.Position = UDim2.new(0, 0, 0, 48)
subtitle.BackgroundTransparency = 1
subtitle.Text = "FOREST LOADER V1"
subtitle.TextColor3 = Color3.fromRGB(190, 210, 190)
subtitle.TextSize = 12
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 25)
status.Position = UDim2.new(0, 15, 0, 95)
status.BackgroundTransparency = 1
status.Text = "INITIALIZING..."
status.TextColor3 = Color3.fromRGB(100, 255, 140)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = main

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, -40, 0, 8)
barBg.Position = UDim2.new(0, 20, 0, 130)
barBg.BackgroundColor3 = Color3.fromRGB(35, 48, 38)
barBg.BorderSizePixel = 0
barBg.Parent = main

Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Color3.fromRGB(60, 255, 110)
bar.BorderSizePixel = 0
bar.Parent = barBg

Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 0, 155)
footer.BackgroundTransparency = 1
footer.Text = "POWERED BY VORTEX"
footer.TextColor3 = Color3.fromRGB(100, 120, 105)
footer.TextSize = 10
footer.Font = Enum.Font.Gotham
footer.Parent = main

for i = 1, 100 do
    bar.Size = UDim2.new(i / 100, 0, 1, 0)

    if i < 35 then
        status.Text = "INITIALIZING..."
    elseif i < 75 then
        status.Text = "LOADING COMPONENTS..."
    else
        status.Text = "FINALIZING..."
    end

    task.wait(0.025)
end

status.Text = "LOADING COMPLETED"
status.TextColor3 = Color3.fromRGB(90, 255, 130)

task.wait(1.5)

TweenService:Create(
    main,
    TweenInfo.new(0.5),
    {BackgroundTransparency = 1}
):Play()

task.wait(0.6)
gui:Destroy()
