– LeaveGameUI LocalScript
– Place this in StarterPlayerScripts or StarterGui

local Players = game:GetService(“Players”)
local TeleportService = game:GetService(“TeleportService”)

local player = Players.LocalPlayer

– Create ScreenGui
local screenGui = Instance.new(“ScreenGui”)
screenGui.Name = “LeaveGameUI”
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player.PlayerGui

– Background Frame
local frame = Instance.new(“Frame”)
frame.Size = UDim2.new(0, 160, 0, 55)
frame.Position = UDim2.new(0.5, -80, 0, 20) – top center
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.BorderSizePixel = 0
frame.Parent = screenGui

– Rounded corners
local corner = Instance.new(“UICorner”)
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

– Drop shadow (fake, using a slightly larger frame behind)
local shadow = Instance.new(“Frame”)
shadow.Size = UDim2.new(1, 6, 1, 6)
shadow.Position = UDim2.new(0, -3, 0, 3)
shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadow.BackgroundTransparency = 0.5
shadow.BorderSizePixel = 0
shadow.ZIndex = frame.ZIndex - 1
shadow.Parent = frame
local shadowCorner = Instance.new(“UICorner”)
shadowCorner.CornerRadius = UDim.new(0, 12)
shadowCorner.Parent = shadow

– Leave Button
local button = Instance.new(“TextButton”)
button.Size = UDim2.new(1, -16, 1, -16)
button.Position = UDim2.new(0, 8, 0, 8)
button.BackgroundColor3 = Color3.fromRGB(210, 45, 45)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 16
button.Text = “🚪  Leave Game”
button.BorderSizePixel = 0
button.AutoButtonColor = false
button.Parent = frame

local btnCorner = Instance.new(“UICorner”)
btnCorner.CornerRadius = UDim.new(0, 7)
btnCorner.Parent = button

– Hover effect
button.MouseEnter:Connect(function()
button.BackgroundColor3 = Color3.fromRGB(235, 60, 60)
end)

button.MouseLeave:Connect(function()
button.BackgroundColor3 = Color3.fromRGB(210, 45, 45)
end)

– Click: Leave game instantly
button.MouseButton1Click:Connect(function()
button.Text = “Leaving…”
button.BackgroundColor3 = Color3.fromRGB(150, 30, 30)

```
-- Kick the player immediately (fastest method)
-- TeleportService to a place would also work but kick is instant
Players.LocalPlayer:Kick("You left the game.")
```

end)
