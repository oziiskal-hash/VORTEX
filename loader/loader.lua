-- VORTEX LOADER V1
-- Standalone visual loading screen for Roblox Studio.
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("VORTEX_LOADER")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "VORTEX_LOADER"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(360, 205)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.BackgroundColor3 = Color3.fromRGB(5, 10, 24)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 145, 255)
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 62)
title.Position = UDim2.fromOffset(12, 22)
title.BackgroundTransparency = 1
title.Text = "VORTEX"
title.TextColor3 = Color3.fromRGB(100, 205, 255)
title.TextSize = 38
title.Font = Enum.Font.GothamBlack
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 24)
subtitle.Position = UDim2.fromOffset(12, 80)
subtitle.BackgroundTransparency = 1
subtitle.Text = "LOADER V1"
subtitle.TextColor3 = Color3.fromRGB(235, 245, 255)
subtitle.TextSize = 14
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -32, 0, 24)
status.Position = UDim2.fromOffset(16, 119)
status.BackgroundTransparency = 1
status.Text = "Initializing..."
status.TextColor3 = Color3.fromRGB(160, 210, 255)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.Parent = main

local track = Instance.new("Frame")
track.Size = UDim2.new(1, -48, 0, 9)
track.Position = UDim2.fromOffset(24, 153)
track.BackgroundColor3 = Color3.fromRGB(25, 39, 62)
track.BorderSizePixel = 0
track.Parent = main
Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.Size = UDim2.fromScale(0, 1)
fill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
fill.BorderSizePixel = 0
fill.Parent = track
Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

TweenService:Create(fill, TweenInfo.new(2.5, Enum.EasingStyle.Quad), {
    Size = UDim2.fromScale(1, 1)
}):Play()

task.wait(2.6)
status.Text = "Loading completed"
task.wait(0.8)

TweenService:Create(main, TweenInfo.new(0.35), {
    BackgroundTransparency = 1
}):Play()
task.wait(0.4)
gui:Destroy()
