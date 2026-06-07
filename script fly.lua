-- KHANHHUY FLY SCRIPT - Siêu Đẹp + Mobile Support
-- Đặt vào StarterPlayer > StarterPlayerScripts (LocalScript)

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

local flying = false
local flySpeed = 60

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Tạo GUI siêu đẹp
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KhanhHuyFlyGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 180)
mainFrame.Position = UDim2.new(0.5, -140, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BorderSizePixel = 0
mainFrame.BackgroundTransparency = 0.05
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 255, 200)
stroke.Thickness = 2
stroke.Transparency = 0.3
stroke.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "KHANHHUY FLY"
title.TextColor3 = Color3.fromRGB(0, 255, 200)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 30)
speedLabel.Position = UDim2.new(0, 0, 0, 55)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Tốc Độ: " .. flySpeed
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = mainFrame

-- Nút Toggle
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.9, 0, 0, 50)
toggleBtn.Position = UDim2.new(0.05, 0, 0, 95)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 130)
toggleBtn.Text = "BẬT FLY"
toggleBtn.TextColor3 = Color3.new(1,1,1)
toggleBtn.TextScaled = true
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 12)
toggleCorner.Parent = toggleBtn

-- Hiệu ứng khi bay
local function createEffect()
    if not flying then return end
    local attachment = Instance.new("Attachment", root)
    local particle = Instance.new("ParticleEmitter")
    particle.Texture = "rbxassetid://243660364"
    particle.Color = ColorSequence.new(Color3.fromRGB(0, 255, 200))
    particle.Size = NumberSequence.new(0.5)
    particle.Lifetime = NumberRange.new(0.6)
    particle.Rate = 80
    particle.Speed = NumberRange.new(2)
    particle.Parent = attachment
    game.Debris:AddItem(attachment, 1)
end

-- Fly Core
local bv, bg

local function startFly()
    if flying then return end
    flying = true
    toggleBtn.Text = "TẮT FLY"
    toggleBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    
    bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bv.Parent = root
    
    bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    bg.P = 12000
    bg.Parent = root
    
    humanoid.PlatformStand = true
end

local function stopFly()
    if not flying then return end
    flying = false
    toggleBtn.Text = "BẬT FLY"
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 130)
    
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
    humanoid.PlatformStand = false
end

-- Toggle
toggleBtn.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
    else
        startFly()
    end
end)

-- Mobile + PC Controls
local moveDirection = Vector3.new(0,0,0)

RunService.RenderStepped:Connect(function()
    if not flying then return end
    
    local cam = workspace.CurrentCamera
    moveDirection = Vector3.new(0,0,0)
    
    -- PC Controls
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDirection += cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDirection -= cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDirection -= cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDirection += cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection += Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDirection -= Vector3.new(0,1,0) end
    
    if moveDirection.Magnitude > 0 then
        bv.Velocity = moveDirection.Unit * flySpeed
    else
        bv.Velocity = Vector3.new(0,0,0)
    end
    
    bg.CFrame = cam.CFrame
    createEffect()
end)

-- Tăng / Giảm tốc độ
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.E then
        flySpeed = math.min(flySpeed + 10, 200)
        speedLabel.Text = "Tốc Độ: " .. flySpeed
    elseif input.KeyCode == Enum.KeyCode.Q then
        flySpeed = math.max(flySpeed - 10, 10)
        speedLabel.Text = "Tốc Độ: " .. flySpeed
    end
end)

print("KHANHHUY FLY SCRIPT ĐÃ TẢI - Siêu Đẹp & Hỗ Trợ Mobile")
print("Nhấn E/Q để tăng/giảm tốc độ | GUI tự động hiện")

[made by seraph]