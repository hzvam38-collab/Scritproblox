local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "DarkESP"
Gui.ResetOnSpawn = false
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(240, 160)
Frame.Position = UDim2.new(0.5, -120, 0.5, -80)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = Gui

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "DARK ESP"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0.85, 0, 0, 45)
Button.Position = UDim2.new(0.075, 0, 0, 65)
Button.BackgroundColor3 = Color3.fromRGB(130, 45, 220)
Button.Text = "ESP: OFF"
Button.TextColor3 = Color3.new(1,1,1)
Button.TextSize = 18
Button.Font = Enum.Font.GothamBold
Button.Parent = Frame

Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 8)

local enabled = false

local function updatePlayer(player)
    if player == LocalPlayer then return end

    local character = player.Character
    if not character then return end

    local old = character:FindFirstChild("DarkESPHighlight")

    if enabled then
        if not old then
            local highlight = Instance.new("Highlight")
            highlight.Name = "DarkESPHighlight"
            highlight.FillColor = Color3.fromRGB(150, 50, 255)
            highlight.OutlineColor = Color3.fromRGB(255,255,255)
            highlight.Parent = character
        end
    elseif old then
        old:Destroy()
    end
end

Button.MouseButton1Click:Connect(function()
    enabled = not enabled
    Button.Text = enabled and "ESP: ON" or "ESP: OFF"
    
    for _, player in ipairs(Players:GetPlayers()) do
        updatePlayer(player)
    end
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)
        updatePlayer(player)
    end)
end)

for _, player in ipairs(Players:GetPlayers()) do
    player.CharacterAdded:Connect(function()
        task.wait(1)
        updatePlayer(player)
    end)
end
