-- ⚠️ FPS Variables (new)
local fpsVisible = false
local lastUpdate = tick()
local frameCount = 0

-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local defaultJumpPower = 50
local defaultWalkSpeed = 16
humanoid.UseJumpPower = true
humanoid.JumpPower = defaultJumpPower
humanoid.WalkSpeed = defaultWalkSpeed

-- GUI Setup
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ControlUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Password Frame
local passwordFrame = Instance.new("Frame")
passwordFrame.Size = UDim2.new(0, 250, 0, 100)
passwordFrame.Position = UDim2.new(0.5, -125, 0.5, -50)
passwordFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
passwordFrame.BorderSizePixel = 0
passwordFrame.Parent = screenGui

local passwordBox = Instance.new("TextBox")
passwordBox.Size = UDim2.new(1, -20, 0, 30)
passwordBox.Position = UDim2.new(0, 10, 0, 10)
passwordBox.PlaceholderText = "Enter Password"
passwordBox.Text = ""
passwordBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
passwordBox.TextColor3 = Color3.new(1, 1, 1)
passwordBox.TextSize = 18
passwordBox.ClearTextOnFocus = false
passwordBox.Font = Enum.Font.SourceSans
passwordBox.Parent = passwordFrame

local submitButton = Instance.new("TextButton")
submitButton.Size = UDim2.new(1, -20, 0, 30)
submitButton.Position = UDim2.new(0, 10, 0, 50)
submitButton.Text = "Submit"
submitButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
submitButton.TextColor3 = Color3.new(1, 1, 1)
submitButton.TextSize = 18
submitButton.Font = Enum.Font.SourceSans
submitButton.Parent = passwordFrame

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 200, 0, 30)
mainFrame.Position = UDim2.new(0, 20, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Parent = screenGui

-- Drag Handle
local dragButton = Instance.new("TextButton")
dragButton.Size = UDim2.new(0, 40, 0, 30)
dragButton.Position = UDim2.new(0, 0, 0, 0)
dragButton.Text = "[--]"
dragButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
dragButton.TextColor3 = Color3.new(1, 1, 1)
dragButton.Font = Enum.Font.SourceSansBold
dragButton.TextSize = 18
dragButton.Parent = mainFrame

-- Toggle Button
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, -40, 0, 30)
toggleButton.Position = UDim2.new(0, 40, 0, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
toggleButton.Text = "▼ Controls"
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.Font = Enum.Font.SourceSans
toggleButton.TextSize = 18
toggleButton.TextXAlignment = Enum.TextXAlignment.Left
toggleButton.Parent = mainFrame

-- Content Frame
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 0, 270)
contentFrame.Position = UDim2.new(0, 0, 0, 30)
contentFrame.BackgroundTransparency = 1
contentFrame.Visible = false
contentFrame.Parent = mainFrame

-- Controls
local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.new(1, -20, 0, 30)
jumpBox.Position = UDim2.new(0, 10, 0, 0)
jumpBox.PlaceholderText = "Jump Height"
jumpBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
jumpBox.TextColor3 = Color3.new(1, 1, 1)
jumpBox.TextSize = 18
jumpBox.ClearTextOnFocus = false
jumpBox.Font = Enum.Font.SourceSans
jumpBox.Parent = contentFrame

local resetJump = Instance.new("TextButton")
resetJump.Size = UDim2.new(1, -20, 0, 30)
resetJump.Position = UDim2.new(0, 10, 0, 40)
resetJump.Text = "Reset Jump"
resetJump.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
resetJump.TextColor3 = Color3.new(1, 1, 1)
resetJump.TextSize = 18
resetJump.Font = Enum.Font.SourceSans
resetJump.Parent = contentFrame

local noclipButton = Instance.new("TextButton")
noclipButton.Size = UDim2.new(1, -20, 0, 30)
noclipButton.Position = UDim2.new(0, 10, 0, 80)
noclipButton.Text = "NoClip: OFF"
noclipButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
noclipButton.TextColor3 = Color3.new(1, 1, 1)
noclipButton.TextSize = 18
noclipButton.Font = Enum.Font.SourceSans
noclipButton.Parent = contentFrame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1, -20, 0, 30)
speedBox.Position = UDim2.new(0, 10, 0, 120)
speedBox.PlaceholderText = "Walk Speed"
speedBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
speedBox.TextColor3 = Color3.new(1, 1, 1)
speedBox.TextSize = 18
speedBox.ClearTextOnFocus = false
speedBox.Font = Enum.Font.SourceSans
speedBox.Visible = false
speedBox.Parent = contentFrame

local resetSpeed = Instance.new("TextButton")
resetSpeed.Size = UDim2.new(1, -20, 0, 30)
resetSpeed.Position = UDim2.new(0, 10, 0, 160)
resetSpeed.Text = "Reset Speed"
resetSpeed.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
resetSpeed.TextColor3 = Color3.new(1, 1, 1)
resetSpeed.TextSize = 18
resetSpeed.Font = Enum.Font.SourceSans
resetSpeed.Visible = false
resetSpeed.Parent = contentFrame

local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(1, -20, 0, 30)
flyButton.Position = UDim2.new(0, 10, 0, 200)
flyButton.Text = "Fly: OFF"
flyButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
flyButton.TextColor3 = Color3.new(1, 1, 1)
flyButton.TextSize = 18
flyButton.Font = Enum.Font.SourceSans
flyButton.Visible = false
flyButton.Parent = contentFrame

-- Heal Button
local healButton = Instance.new("TextButton")
healButton.Size = UDim2.new(1, -20, 0, 30)
healButton.Position = UDim2.new(0, 10, 0, 240)
healButton.Text = "Heal (Visual)"
healButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
healButton.TextColor3 = Color3.new(1, 1, 1)
healButton.TextSize = 18
healButton.Font = Enum.Font.SourceSans
healButton.Visible = false
healButton.Parent = contentFrame

local showFPSButton = Instance.new("TextButton")
showFPSButton.Size = UDim2.new(1, -20, 0, 30)
showFPSButton.Position = UDim2.new(0, 10, 0, 280)
showFPSButton.Text = "Show FPS"
showFPSButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
showFPSButton.TextColor3 = Color3.new(1, 1, 1)
showFPSButton.TextSize = 18
showFPSButton.Font = Enum.Font.SourceSans
showFPSButton.Visible = false
showFPSButton.Parent = contentFrame

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 150, 0, 30)
fpsLabel.Position = UDim2.new(1, -160, 0, 10)
fpsLabel.AnchorPoint = Vector2.new(0, 0)
fpsLabel.BackgroundTransparency = 0.5
fpsLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
fpsLabel.TextColor3 = Color3.new(1, 1, 1)
fpsLabel.TextSize = 18
fpsLabel.Font = Enum.Font.SourceSans
fpsLabel.Text = "FPS: 0"
fpsLabel.Visible = false
fpsLabel.Parent = screenGui

-- ✅ Password Logic
submitButton.MouseButton1Click:Connect(function()
    local pwd = passwordBox.Text
    if pwd == "RJRT" or pwd == "Admin123" or pwd == "c00lkidd" then
        mainFrame.Visible = true
        passwordFrame:Destroy()

        if pwd == "Admin123" or pwd == "c00lkidd" then
            speedBox.Visible = true
            resetSpeed.Visible = true
            showFPSButton.Visible = true
            flyButton.Visible = true

            if pwd == "c00lkidd" then
                toggleButton.Text = "▼ c00lkidd GUI"
                healButton.Visible = true
                -- 🔴 Red Theme
                mainFrame.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                dragButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
                toggleButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
                jumpBox.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
                resetJump.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                noclipButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                speedBox.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
                resetSpeed.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                flyButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                healButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                showFPSButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            else
                toggleButton.Text = "▼ Debugging"
            end
        end
    else
        passwordBox.Text = ""
        passwordBox.PlaceholderText = "Incorrect! Try again."
    end
end)

-- Heal Button Logic (Visual only)
healButton.MouseButton1Click:Connect(function()
    if humanoid then
        humanoid.Health = 100
    end
end)

-- Expand/Collapse
local expanded = false
toggleButton.MouseButton1Click:Connect(function()
    expanded = not expanded
    contentFrame.Visible = expanded
    mainFrame.Size = expanded and UDim2.new(0, 200, 0, 340) or UDim2.new(0, 200, 0, 30)
    toggleButton.Text = (expanded and toggleButton.Text:gsub("▼", "▲") or toggleButton.Text:gsub("▲", "▼"))
end)

-- Fly
local flying = false
flyButton.MouseButton1Click:Connect(function()
    flying = not flying
    flyButton.Text = "Fly: " .. (flying and "ON" or "OFF")
    if not flying and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Running)
    end
end)

-- FPS Count
RunService.RenderStepped:Connect(function()
    if character and humanoid and humanoid.RootPart then
        if flying then
            local cam = workspace.CurrentCamera
            local dir = cam.CFrame.LookVector
            humanoid:ChangeState(Enum.HumanoidStateType.Physics)
            humanoid.RootPart.Velocity = dir * 50
        else
            humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end
    end

    if fpsVisible then
        frameCount += 1
        local now = tick()
        if now - lastUpdate >= 1 then
            fpsLabel.Text = "FPS: " .. frameCount
            frameCount = 0
            lastUpdate = now
        end
    end
end)

showFPSButton.MouseButton1Click:Connect(function()
    fpsVisible = not fpsVisible
    fpsLabel.Visible = fpsVisible
    showFPSButton.Text = fpsVisible and "Hide FPS" or "Show FPS"
end)

-- Jump
jumpBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local height = tonumber(jumpBox.Text)
        if height and height > 0 then
            humanoid.JumpPower = height
        end
    end
end)

resetJump.MouseButton1Click:Connect(function()
    humanoid.JumpPower = defaultJumpPower
    jumpBox.Text = ""
end)

-- NoClip
local noclip = false
noclipButton.MouseButton1Click:Connect(function()
    noclip = not noclip
    noclipButton.Text = "NoClip: " .. (noclip and "ON" or "OFF")
end)

RunService.Stepped:Connect(function()
    if noclip and character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Speed
speedBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local spd = tonumber(speedBox.Text)
        if spd and spd > 0 then
            humanoid.WalkSpeed = spd
        end
    end
end)

resetSpeed.MouseButton1Click:Connect(function()
    humanoid.WalkSpeed = defaultWalkSpeed
    speedBox.Text = ""
end)

-- On Respawn
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = character:WaitForChild("Humanoid")
    humanoid.UseJumpPower = true
    humanoid.JumpPower = defaultJumpPower
    humanoid.WalkSpeed = defaultWalkSpeed
end)

-- GUI Dragging
local dragging = false
local dragStart, startPos

local function beginDrag(input)
    dragging = true
    dragStart = input.Position
    startPos = mainFrame.Position
    input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
            dragging = false
        end
    end)
end

local function doDrag(input)
    if dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end

dragButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        beginDrag(input)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        doDrag(input)
    end
end)
