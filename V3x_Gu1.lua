-- Made by V3x --

local ACCENT = Color3.fromRGB(128, 101, 255)
local ACCENT_HOVER = Color3.fromRGB(161, 140, 255)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "V3x Gu1"
screenGui.Enabled = true
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainOutline = Instance.new("UIStroke")
mainOutline.Color = ACCENT
mainOutline.Thickness = 2
mainOutline.Transparency = 0.08
mainOutline.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 12)
topBarCorner.Parent = topBar

local topBarFix = Instance.new("Frame")
topBarFix.Size = UDim2.new(1, 0, 0, 20)
topBarFix.Position = UDim2.new(0, 0, 0.5, 0)
topBarFix.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
topBarFix.BorderSizePixel = 0
topBarFix.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0.7, 0, 1, 0)
titleLabel.Position = UDim2.new(0.15, 0, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "V3x Gu1"
titleLabel.TextColor3 = ACCENT_HOVER
titleLabel.TextSize = 22
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = topBar

local closeButton = Instance.new("ImageButton")
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Position = UDim2.new(0.95, -10, 0.5, -10)
closeButton.BackgroundTransparency = 1
closeButton.Image = "rbxassetid://6031094678"
closeButton.ImageColor3 = ACCENT
closeButton.Parent = topBar

local minimizeButton = Instance.new("ImageButton")
minimizeButton.Size = UDim2.new(0, 20, 0, 20)
minimizeButton.Position = UDim2.new(0.88, -10, 0.5, -10)
minimizeButton.BackgroundTransparency = 1
minimizeButton.Image = "rbxassetid://6031068420"
minimizeButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.Parent = topBar

local sideBar = Instance.new("Frame")
sideBar.Size = UDim2.new(0, 100, 1, -40)
sideBar.Position = UDim2.new(0, 0, 0, 40)
sideBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
sideBar.BorderSizePixel = 0
sideBar.Parent = mainFrame

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -100, 1, -40)
contentFrame.Position = UDim2.new(0, 100, 0, 40)
contentFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
contentFrame.BorderSizePixel = 0
contentFrame.ClipsDescendants = true
contentFrame.Parent = mainFrame

local pages = {"Combat", "Movement", "Server", "Utility", "Secret"}
local pageFrames = {}
local pageButtons = {}
local pageButtonsVisible = true

for i, pageName in ipairs(pages) do
    local pageButton = Instance.new("TextButton")
    pageButton.Size = UDim2.new(1, 0, 0, 40)
    pageButton.Position = UDim2.new(0, 0, 0, (i-1) * 45)
    pageButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    pageButton.BorderSizePixel = 0
    pageButton.Text = pageName
    pageButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    pageButton.TextSize = 16
    pageButton.Font = Enum.Font.GothamSemibold
    pageButton.Parent = sideBar
    
    local pageIndicator = Instance.new("Frame")
    pageIndicator.Size = UDim2.new(0, 4, 1, 0)
    pageIndicator.BackgroundColor3 = ACCENT
    pageIndicator.BorderSizePixel = 0
    pageIndicator.Visible = i == 1
    pageIndicator.Parent = pageButton
    
    local pageFrame = Instance.new("ScrollingFrame")
    pageFrame.Size = UDim2.new(1, 0, 1, 0)
    pageFrame.BackgroundTransparency = 1
    pageFrame.BorderSizePixel = 0
    pageFrame.ScrollBarThickness = 4
    pageFrame.ScrollBarImageColor3 = ACCENT
    pageFrame.Visible = i == 1
    pageFrame.Parent = contentFrame
    
    local pageLayout = Instance.new("UIGridLayout")
    pageLayout.CellSize = UDim2.new(0, 140, 0, 35)
    pageLayout.CellPadding = UDim2.new(0, 10, 0, 10)
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pageLayout.Parent = pageFrame
    
    local pagePadding = Instance.new("UIPadding")
    pagePadding.PaddingLeft = UDim.new(0, 10)
    pagePadding.PaddingTop = UDim.new(0, 10)
    pagePadding.PaddingRight = UDim.new(0, 10)
    pagePadding.PaddingBottom = UDim.new(0, 10)
    pagePadding.Parent = pageFrame
    
    table.insert(pageFrames, pageFrame)
    table.insert(pageButtons, {button = pageButton, indicator = pageIndicator})
end

local function switchPage(index)
    for i, data in ipairs(pageButtons) do
        data.indicator.Visible = i == index
        data.button.TextColor3 = i == index and ACCENT_HOVER or Color3.fromRGB(200, 200, 200)
    end
    
    for i, frame in ipairs(pageFrames) do
        frame.Visible = i == index
    end
end

for i, data in ipairs(pageButtons) do
    data.button.MouseButton1Click:Connect(function()
        switchPage(i)
    end)
end

-- Red buttons identify features that are empty, reference missing functions,
-- require server authority/remotes, or otherwise cannot work in this client GUI.
local unavailableButtons = {
    ["Insta KO"] = "Requires server authority",
    ["Fire Punch"] = "Client-side touch effects cannot reliably damage other players",
    ["Ban Hammer"] = "Clients cannot ban other players",
    ["Throw"] = "Other-player physics requires server authority",
    ["Boom Punch"] = "Client explosions cannot damage other players",
    ["Nuke Fist"] = "Client explosions cannot damage other players",
    ["Crash"] = "Server-crashing action is unavailable",
    ["Lag"] = "Server-disrupting action is unavailable",
    ["Anchor All"] = "Client-only; cannot change server-owned parts",
    ["Bouncy"] = "Uses an unsupported BasePart.Elasticity property",
    ["Delete All"] = "Client-only; cannot delete server-owned parts",
    ["God"] = "Client health changes do not grant server-side god mode",
    ["Spawn Parts"] = "Function was missing from the original script",
    ["Click Del"] = "Function was missing from the original script",
    ["Dizzy"] = "Function is empty in the original script",
    ["Flip"] = "Function is empty in the original script",
    ["x100 Clones"] = "Function is empty in the original script",
}

local function createButton(text, parent)
    local button = Instance.new("TextButton")
    local unavailable = unavailableButtons[text] ~= nil
    button.BackgroundColor3 = unavailable and Color3.fromRGB(105, 35, 35) or Color3.fromRGB(45, 45, 45)
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = unavailable and Color3.fromRGB(255, 190, 190) or Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamSemibold
    button.Parent = parent

    if unavailable then
        button:SetAttribute("UnavailableReason", unavailableButtons[text])
        button.AutoButtonColor = false
        button.Active = false
        button.Selectable = false
    end

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button

    button.MouseEnter:Connect(function()
        local color = unavailable and Color3.fromRGB(135, 45, 45) or Color3.fromRGB(60, 60, 60)
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)

    button.MouseLeave:Connect(function()
        local color = unavailable and Color3.fromRGB(105, 35, 35) or Color3.fromRGB(45, 45, 45)
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)

    return button
end

local function createToggleButton(text, parent, callback)
    local button = createButton(text, parent)
    local enabled = false
    button.Text = text .. " [OFF]"
    button.MouseButton1Click:Connect(function()
        enabled = callback()
        button.Text = text .. (enabled and " [ON]" or " [OFF]")
    end)
    return button
end

local icon = Instance.new("ImageButton")
icon.Size = UDim2.new(0, 50, 0, 50)
icon.Position = UDim2.new(0, 10, 0, 10)
icon.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
icon.Image = "rbxassetid://6026568198"
icon.ImageColor3 = ACCENT
icon.Visible = false
icon.Parent = screenGui

local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(1, 0)
iconCorner.Parent = icon

closeButton.MouseButton1Click:Connect(function()
    mainFrame:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true)
    task.wait(0.5)
    mainFrame.Visible = false
    icon.Visible = true
end)

minimizeButton.MouseButton1Click:Connect(function()
    mainFrame:TweenSize(UDim2.new(0, 400, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true)
end)

icon.MouseButton1Click:Connect(function()
    icon.Visible = false
    mainFrame.Visible = true
    mainFrame:TweenSize(UDim2.new(0, 400, 0, 300), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true)
end)

local UserInputService = game:GetService("UserInputService")
local dragging
local dragInput
local dragStart
local startPos

local function updateDrag(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateDrag(input)
    end
end)

local function killAll()
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.Health = 0
        end
    end
end

local function flingAll()
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.Velocity = Vector3.new(0, 500, 0)
        end
    end
end

local function instantKO()
    local players = game.Players:GetPlayers()
    if #players >= 2 and players[2].Character then
        players[2].Character:BreakJoints()
    end
end

local function firePunch()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        local fireEffect = Instance.new("Fire")
        fireEffect.Heat = 25
        fireEffect.Size = 10
        fireEffect.Parent = hrp
        
        local touchedConnection
        touchedConnection = hrp.Touched:Connect(function(hit)
            local hitPlayer = game.Players:GetPlayerFromCharacter(hit.Parent)
            if hitPlayer and hitPlayer ~= player then
                hit.Parent:BreakJoints()
                local explosion = Instance.new("Explosion")
                explosion.Position = hit.Position
                explosion.BlastPressure = 0
                explosion.BlastRadius = 5
                explosion.Parent = workspace
            end
        end)
        
        task.delay(5, function()
            if fireEffect and fireEffect.Parent then
                fireEffect:Destroy()
            end
            if touchedConnection then
                touchedConnection:Disconnect()
            end
        end)
    end
end

local function banHammer()
    local player = game.Players.LocalPlayer
    if player.Character then
        local hammer = Instance.new("Part")
        hammer.Name = "BanHammer"
        hammer.Size = Vector3.new(2, 5, 2)
        hammer.BrickColor = BrickColor.new("Really red")
        hammer.Material = Enum.Material.Neon
        hammer.CanCollide = false
        
        local weld = Instance.new("Weld")
        weld.Part0 = player.Character.RightHand
        weld.Part1 = hammer
        weld.C0 = CFrame.new(0, 0, 2) * CFrame.Angles(0, 0, math.rad(90))
        weld.Parent = hammer
        
        hammer.Parent = player.Character
        
        local touchedConnection
        touchedConnection = hammer.Touched:Connect(function(hit)
            local hitPlayer = game.Players:GetPlayerFromCharacter(hit.Parent)
            if hitPlayer and hitPlayer ~= player then
                hitPlayer:Kick("You have been banned by the Ban Hammer!")
            end
        end)
        
        task.delay(10, function()
            if hammer and hammer.Parent then
                hammer:Destroy()
            end
            if touchedConnection then
                touchedConnection:Disconnect()
            end
        end)
    end
end

local function slamGround()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        local humanoid = player.Character:FindFirstChild("Humanoid")
        
        humanoid.PlatformStand = true
        hrp.Velocity = Vector3.new(0, 100, 0)
        
        task.delay(0.5, function()
            hrp.Velocity = Vector3.new(0, -200, 0)
            
            task.delay(0.5, function()
                local shockwave = Instance.new("Part")
                shockwave.Shape = Enum.PartType.Cylinder
                shockwave.Size = Vector3.new(0.5, 10, 10)
                shockwave.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, 0, math.rad(90))
                shockwave.Anchored = true
                shockwave.CanCollide = false
                shockwave.Material = Enum.Material.Neon
                shockwave.BrickColor = BrickColor.new("Bright blue")
                shockwave.Transparency = 0.5
                shockwave.Parent = workspace
                
                for _, otherPlayer in pairs(game.Players:GetPlayers()) do
                    if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local distance = (otherPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                        if distance < 20 then
                            otherPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 50, 0)
                        end
                    end
                end
                
                humanoid.PlatformStand = false
                
                for i = 1, 10 do
                    shockwave.Size = Vector3.new(0.5, 10 + i*5, 10 + i*5)
                    shockwave.Transparency = 0.5 + (i/20)
                    task.wait(0.05)
                end
                
                shockwave:Destroy()
            end)
        end)
    end
end

local laserEyesEnabled = false
local laserEyesConnection = nil
local laserEyesParts = {}

local function stopLaserEyes()
    laserEyesEnabled = false
    if laserEyesConnection then laserEyesConnection:Disconnect(); laserEyesConnection = nil end
    for _, part in ipairs(laserEyesParts) do
        if part and part.Parent then part:Destroy() end
    end
    table.clear(laserEyesParts)
end

local function laserEyes()
    if laserEyesEnabled then
        stopLaserEyes()
        return false
    end

    local player = game.Players.LocalPlayer
    local character = player.Character
    local head = character and character:FindFirstChild("Head")
    if not head then return false end

    laserEyesEnabled = true
    local leftEye = Instance.new("Part")
    leftEye.Size = Vector3.new(0.2, 0.2, 0.2)
    leftEye.BrickColor = BrickColor.new("Really red")
    leftEye.Material = Enum.Material.Neon
    leftEye.CanCollide = false
    leftEye.Anchored = true
    leftEye.Parent = workspace
    local rightEye = leftEye:Clone()
    rightEye.Parent = workspace
    laserEyesParts = {leftEye, rightEye}

    local mouse = player:GetMouse()
    laserEyesConnection = game:GetService("RunService").RenderStepped:Connect(function()
        if not laserEyesEnabled or player.Character ~= character or not head.Parent then
            stopLaserEyes()
            return
        end
        local leftEyePos = head.CFrame * CFrame.new(-0.2, 0.2, -0.5)
        local rightEyePos = head.CFrame * CFrame.new(0.2, 0.2, -0.5)
        leftEye.CFrame = leftEyePos
        rightEye.CFrame = rightEyePos

        local ray = Ray.new(head.Position, (mouse.Hit.p - head.Position).Unit * 100)
        local hit, position = workspace:FindPartOnRay(ray, character)
        if hit then
            local hitPlayer = game.Players:GetPlayerFromCharacter(hit.Parent)
            local targetHumanoid = hitPlayer and hit.Parent:FindFirstChildOfClass("Humanoid")
            if targetHumanoid then targetHumanoid.Health -= 10 end
        end

        local leftBeam = Instance.new("Part")
        leftBeam.Size = Vector3.new(0.2, 0.2, (position - leftEyePos.Position).Magnitude)
        leftBeam.CFrame = CFrame.new(leftEyePos.Position, position) * CFrame.new(0, 0, -leftBeam.Size.Z/2)
        leftBeam.BrickColor = BrickColor.new("Really red")
        leftBeam.Material = Enum.Material.Neon
        leftBeam.CanCollide = false
        leftBeam.Anchored = true
        leftBeam.Parent = workspace
        local rightBeam = leftBeam:Clone()
        rightBeam.CFrame = CFrame.new(rightEyePos.Position, position) * CFrame.new(0, 0, -rightBeam.Size.Z/2)
        rightBeam.Parent = workspace
        task.delay(0.1, function()
            if leftBeam.Parent then leftBeam:Destroy() end
            if rightBeam.Parent then rightBeam:Destroy() end
        end)
    end)
    return true
end

local function throwPlayer()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        
        local closestPlayer
        local closestDistance = math.huge
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local distance = (otherPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                if distance < closestDistance and distance < 10 then
                    closestPlayer = otherPlayer
                    closestDistance = distance
                end
            end
        end
        
        if closestPlayer then
            local targetHrp = closestPlayer.Character.HumanoidRootPart
            local targetHumanoid = closestPlayer.Character:FindFirstChildOfClass("Humanoid")
            
            targetHumanoid.PlatformStand = true
            
            local weld = Instance.new("Weld")
            weld.Part0 = hrp
            weld.Part1 = targetHrp
            weld.C0 = CFrame.new(0, 0, -2)
            weld.Parent = hrp
            
            task.delay(2, function()
                weld:Destroy()
                targetHrp.Velocity = hrp.CFrame.LookVector * 200
                targetHumanoid.PlatformStand = false
            end)
        end
    end
end

local function explodePunch()
    local player = game.Players.LocalPlayer
    if player.Character then
        local rightHand = player.Character:FindFirstChild("RightHand")
        if rightHand then
            local glow = Instance.new("PointLight")
            glow.Color = Color3.new(1, 0.5, 0)
            glow.Range = 8
            glow.Brightness = 5
            glow.Parent = rightHand
            
            local touchConnection
            touchConnection = rightHand.Touched:Connect(function(hit)
                local hitPlayer = game.Players:GetPlayerFromCharacter(hit.Parent)
                if hitPlayer and hitPlayer ~= player then
                    local explosion = Instance.new("Explosion")
                    explosion.Position = hit.Position
                    explosion.BlastRadius = 10
                    explosion.BlastPressure = 500000
                    explosion.Parent = workspace
                    
                    touchConnection:Disconnect()
                    glow:Destroy()
                end
            end)
            
            task.delay(10, function()
                if touchConnection then
                    touchConnection:Disconnect()
                end
                if glow and glow.Parent then
                    glow:Destroy()
                end
            end)
        end
    end
end

local function nukeFist()
    local player = game.Players.LocalPlayer
    if player.Character then
        local rightHand = player.Character:FindFirstChild("RightHand")
        if rightHand then
            local charging = true
            local size = 1
            
            local nukeBall = Instance.new("Part")
            nukeBall.Shape = Enum.PartType.Ball
            nukeBall.Size = Vector3.new(size, size, size)
            nukeBall.BrickColor = BrickColor.new("New Yeller")
            nukeBall.Material = Enum.Material.Neon
            nukeBall.CanCollide = false
            nukeBall.Anchored = true
            nukeBall.Parent = workspace
            
            local chargeConnection
            chargeConnection = game:GetService("RunService").Heartbeat:Connect(function()
                if charging and size < 10 then
                    size = size + 0.1
                    nukeBall.Size = Vector3.new(size, size, size)
                end
                nukeBall.CFrame = rightHand.CFrame
            end)
            
            local releaseConnection
            releaseConnection = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    charging = false
                    chargeConnection:Disconnect()
                    releaseConnection:Disconnect()
                    
                    local direction = (player:GetMouse().Hit.p - rightHand.Position).Unit
                    local velocity = 100
                    
                    nukeBall.Anchored = false
                    nukeBall.Velocity = direction * velocity
                    
                    local touchConnection
                    touchConnection = nukeBall.Touched:Connect(function(hit)
                        touchConnection:Disconnect()
                        
                        local explosion = Instance.new("Explosion")
                        explosion.Position = nukeBall.Position
                        explosion.BlastRadius = size * 5
                        explosion.BlastPressure = 1000000
                        explosion.Parent = workspace
                        
                        nukeBall:Destroy()
                        
                        local mushroom = Instance.new("Part")
                        mushroom.Shape = Enum.PartType.Ball
                        mushroom.Size = Vector3.new(size * 2, size * 4, size * 2)
                        mushroom.Position = explosion.Position + Vector3.new(0, size * 2, 0)
                        mushroom.BrickColor = BrickColor.new("Really red")
                        mushroom.Material = Enum.Material.Neon
                        mushroom.Anchored = true
                        mushroom.CanCollide = false
                        mushroom.Parent = workspace
                        
                        for i = 1, 20 do
                            mushroom.Size = mushroom.Size + Vector3.new(size/2, size, size/2)
                            mushroom.Position = mushroom.Position + Vector3.new(0, size/4, 0)
                            mushroom.Transparency = i/20
                            task.wait(0.1)
                        end
                        
                        mushroom:Destroy()
                    end)
                    
                    task.delay(5, function()
                        if nukeBall and nukeBall.Parent then
                            nukeBall:Destroy()
                        end
                        if touchConnection then
                            touchConnection:Disconnect()
                        end
                    end)
                end
            end)
            
            task.delay(15, function()
                if chargeConnection then
                    chargeConnection:Disconnect()
                end
                if releaseConnection then
                    releaseConnection:Disconnect()
                end
                if nukeBall and nukeBall.Parent then
                    nukeBall:Destroy()
                end
            end)
        end
    end
end

local infiniteJumpEnabled = false
local infiniteJumpConnection = nil

local function infiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled

    if infiniteJumpEnabled then
        if infiniteJumpConnection then
            infiniteJumpConnection:Disconnect()
        end

        infiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
            local character = game.Players.LocalPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    elseif infiniteJumpConnection then
        infiniteJumpConnection:Disconnect()
        infiniteJumpConnection = nil
    end
end

-- Toggleable local flight. WASD follows the camera; Space rises; Ctrl descends.
local flyEnabled = false
local flyConnection, flyBodyVelocity, flyBodyGyro, flyCharacter

local function stopFly()
    flyEnabled = false
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro = nil end

    local character = game.Players.LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.PlatformStand = false
        humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

local function flyMode()
    if flyEnabled then
        stopFly()
        return
    end

    local player = game.Players.LocalPlayer
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then
        warn("Fly could not start: character or HumanoidRootPart is missing.")
        return
    end

    flyEnabled = true
    flyCharacter = character

    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.Name = "V3xFlyVelocity"
    flyBodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    flyBodyVelocity.P = 1e4
    flyBodyVelocity.Velocity = Vector3.zero
    flyBodyVelocity.Parent = root

    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.Name = "V3xFlyGyro"
    flyBodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    flyBodyGyro.P = 1e4
    flyBodyGyro.CFrame = workspace.CurrentCamera.CFrame
    flyBodyGyro.Parent = root

    flyConnection = game:GetService("RunService").RenderStepped:Connect(function()
        if not flyEnabled or player.Character ~= flyCharacter or not root.Parent then
            stopFly()
            return
        end

        local camera = workspace.CurrentCamera
        if not camera then return end

        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
            move -= Vector3.yAxis
        end

        flyBodyVelocity.Velocity = move.Magnitude > 0 and move.Unit * 65 or Vector3.zero
        flyBodyGyro.CFrame = camera.CFrame
        humanoid.PlatformStand = true
    end)
end

-- Freecam controls the camera only: WASD, Space/Ctrl, Shift to move faster, mouse to aim.
local freecamEnabled = false
local freecamConnection = nil
local freecamPosition = nil
local freecamYaw, freecamPitch = 0, 0
local freecamOldCameraType, freecamOldCameraSubject
local freecamOldMouseBehavior, freecamOldMouseIconEnabled

local function stopFreecam()
    freecamEnabled = false
    if freecamConnection then
        freecamConnection:Disconnect()
        freecamConnection = nil
    end

    local camera = workspace.CurrentCamera
    if camera then
        camera.CameraType = freecamOldCameraType or Enum.CameraType.Custom
        if freecamOldCameraSubject then camera.CameraSubject = freecamOldCameraSubject end
    end

    UserInputService.MouseBehavior = freecamOldMouseBehavior or Enum.MouseBehavior.Default
    if freecamOldMouseIconEnabled ~= nil then
        UserInputService.MouseIconEnabled = freecamOldMouseIconEnabled
    end
end

local function freecam()
    if freecamEnabled then
        stopFreecam()
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then
        warn("Freecam could not start: CurrentCamera is missing.")
        return
    end

    freecamEnabled = true
    freecamPosition = camera.CFrame.Position
    local look = camera.CFrame.LookVector
    freecamYaw = math.atan2(-look.X, -look.Z)
    freecamPitch = math.asin(math.clamp(look.Y, -1, 1))

    freecamOldCameraType = camera.CameraType
    freecamOldCameraSubject = camera.CameraSubject
    freecamOldMouseBehavior = UserInputService.MouseBehavior
    freecamOldMouseIconEnabled = UserInputService.MouseIconEnabled

    camera.CameraType = Enum.CameraType.Scriptable
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    UserInputService.MouseIconEnabled = false

    freecamConnection = game:GetService("RunService").RenderStepped:Connect(function(dt)
        if not freecamEnabled or not workspace.CurrentCamera then
            stopFreecam()
            return
        end

        local delta = UserInputService:GetMouseDelta()
        freecamYaw -= delta.X * 0.0025
        freecamPitch = math.clamp(freecamPitch - delta.Y * 0.0025, math.rad(-89), math.rad(89))
        local rotation = CFrame.fromOrientation(freecamPitch, freecamYaw, 0)
        local move = Vector3.zero

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= rotation.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= rotation.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
            move -= Vector3.yAxis
        end

        local speed = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 100 or 35
        if move.Magnitude > 0 then freecamPosition += move.Unit * speed * dt end
        workspace.CurrentCamera.CFrame = CFrame.new(freecamPosition) * rotation
    end)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function()
    if flyEnabled then stopFly() end
end)

local speedBoostEnabled = false
local speedOriginalWalkSpeed = nil
local function speedBoost()
    local player = game.Players.LocalPlayer
    local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return speedBoostEnabled end
    if speedBoostEnabled then
        humanoid.WalkSpeed = speedOriginalWalkSpeed or 16
        speedOriginalWalkSpeed = nil
        speedBoostEnabled = false
    else
        speedOriginalWalkSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = 100
        speedBoostEnabled = true
    end
    return speedBoostEnabled
end

local function superJump()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.JumpPower = 150
    end
end

local function teleportForward()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        hrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -50)
    end
end

local function teleportToLobby()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
    end
end

local function invisible()
    local player = game.Players.LocalPlayer
    if player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Transparency = 1
            end
        end
    end
end

local function visible()
    local player = game.Players.LocalPlayer
    if player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Transparency = 0
            end
        end
    end
end

local function teleportToPlayer()
    local player = game.Players.LocalPlayer
    local targetPlayer = nil
    
    local players = game.Players:GetPlayers()
    for i, p in ipairs(players) do
        if p ~= player then
            targetPlayer = p
            break
        end
    end
    
    if targetPlayer and player.Character and targetPlayer.Character then
        if player.Character:FindFirstChild("HumanoidRootPart") and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
        end
    end
end

-- Noclip / free-fly movement (controlled by the existing GUI button)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local noclipEnabled = false
local noclipConnection = nil
local flySpeed = 60
local activeCharacter = nil
local activeHumanoid = nil
local activeRoot = nil
local previousPlatformStand = false
local previousAnchored = false

local function getCharacterParts()
    local character = player.Character
    if not character then return nil, nil, nil end
    return character, character:FindFirstChildOfClass("Humanoid"), character:FindFirstChild("HumanoidRootPart")
end

local function stopNoclip()
    noclipEnabled = false

    if noclipConnection then
        noclipConnection:Disconnect()
        noclipConnection = nil
    end

    if activeHumanoid and activeHumanoid.Parent then
        activeHumanoid.PlatformStand = previousPlatformStand
    end
    if activeRoot and activeRoot.Parent then
        activeRoot.Anchored = previousAnchored
    end

    activeCharacter = nil
    activeHumanoid = nil
    activeRoot = nil
    return false
end

local function noclip()
    if noclipEnabled then
        return stopNoclip()
    end

    local character, humanoid, root = getCharacterParts()
    if not character or not humanoid or not root then
        return false
    end

    noclipEnabled = true
    activeCharacter = character
    activeHumanoid = humanoid
    activeRoot = root
    previousPlatformStand = humanoid.PlatformStand
    previousAnchored = root.Anchored

    humanoid.PlatformStand = true
    root.Anchored = true

    noclipConnection = RunService.RenderStepped:Connect(function(deltaTime)
        if not noclipEnabled then return end

        -- Keep the current character references valid after respawns.
        if player.Character ~= activeCharacter or not activeCharacter.Parent then
            stopNoclip()
            return
        end

        local camera = workspace.CurrentCamera
        if not camera or not activeRoot or not activeRoot.Parent then return end

        local movement = Vector3.zero
        local cameraForward = camera.CFrame.LookVector
        local cameraRight = camera.CFrame.RightVector

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            movement += cameraForward
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            movement -= cameraForward
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            movement -= cameraRight
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            movement += cameraRight
        end

        if movement.Magnitude > 0 then
            activeRoot.CFrame = activeRoot.CFrame + movement.Unit * (flySpeed * deltaTime)
        end
    end)

    return true
end

local function destroyServer()
    for i = 1, 10 do
        for _, player in pairs(game.Players:GetPlayers()) do
            for j = 1, 100 do
                game.ReplicatedStorage.RemoteEvent:FireServer("Crash", player, workspace)
            end
        end
    end
end

local function lagServer()
    while true do
        workspace:Clone()
        task.wait(0.00000001)
    end
end

local function nukeMap()
    local explosion = Instance.new("Explosion")
    explosion.BlastRadius = 100
    explosion.BlastPressure = 500000
    explosion.Position = workspace.CurrentCamera.CFrame.Position
    explosion.Parent = workspace
    
    for i = 1, 20 do
        local newExplosion = explosion:Clone()
        newExplosion.Position = workspace.CurrentCamera.CFrame.Position + Vector3.new(math.random(-50, 50), math.random(-50, 50), math.random(-50, 50))
        newExplosion.Parent = workspace
        task.wait(0.1)
    end
end

local function explodeEverything()
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and not part:IsDescendantOf(game.Players.LocalPlayer.Character) then
            local explosion = Instance.new("Explosion")
            explosion.Position = part.Position
            explosion.BlastRadius = 5
            explosion.Parent = workspace
            task.wait(0.01)
        end
    end
end

local function anchorChaos()
    while true do
        for _, part in pairs(workspace:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Anchored = not part.Anchored
            end
        end
        task.wait(0.5)
    end
end

local function rainParts()
    for i = 1, 100 do
        local part = Instance.new("Part")
        part.Size = Vector3.new(math.random(1, 5), math.random(1, 5), math.random(1, 5))
        part.Position = Vector3.new(math.random(-100, 100), 500, math.random(-100, 100))
        part.Velocity = Vector3.new(math.random(-50, 50), math.random(-200, -100), math.random(-50, 50))
        part.Material = Enum.Material.Neon
        part.BrickColor = BrickColor.random()
        part.Parent = workspace
        task.wait(0.05)
    end
end

local function bounceEverything()
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and not part.Anchored then
            part.Velocity = Vector3.new(math.random(-50, 50), math.random(50, 100), math.random(-50, 50))
            part.Elasticity = 1
        end
    end
end

local spinWorldEnabled = false
local spinWorldConnection = nil
local spinWorldParts = {}
local function spinWorld()
    if spinWorldEnabled then
        spinWorldEnabled = false
        if spinWorldConnection then spinWorldConnection:Disconnect(); spinWorldConnection = nil end
        for part, originalPos in pairs(spinWorldParts) do
            if part and part.Parent then part.Position = originalPos end
        end
        table.clear(spinWorldParts)
        return false
    end

    local camera = workspace.CurrentCamera
    if not camera then return false end
    spinWorldEnabled = true
    local center = camera.CFrame.Position
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and not part:IsDescendantOf(game.Players.LocalPlayer.Character) then
            spinWorldParts[part] = part.Position
        end
    end
    spinWorldConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not spinWorldEnabled then return end
        local angle = tick() % (math.pi * 2)
        for part, originalPos in pairs(spinWorldParts) do
            if part and part.Parent then
                local distance = (originalPos - center).Magnitude
                part.Position = center + Vector3.new(math.cos(angle) * distance, originalPos.Y - center.Y, math.sin(angle) * distance)
            end
        end
    end)
    return true
end

local function deleteAllParts()
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") then
            part:Destroy()
        end
    end
end

local function breakGravity()
    workspace.Gravity = 0
end

local function godMode()
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.MaxHealth = math.huge
        player.Character.Humanoid.Health = math.huge
    end
end

local function esp()
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local highlight = Instance.new("Highlight")
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
                highlight.FillTransparency = 0.5
                highlight.OutlineTransparency = 0
                highlight.Parent = player.Character
                
                local billboard = Instance.new("BillboardGui")
                billboard.Size = UDim2.new(0, 200, 0, 50)
                billboard.StudsOffset = Vector3.new(0, 3, 0)
                billboard.Adornee = player.Character.HumanoidRootPart
                billboard.AlwaysOnTop = true
                billboard.Parent = player.Character.HumanoidRootPart
                
                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(1, 0, 1, 0)
                nameLabel.BackgroundTransparency = 1
                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
                nameLabel.Text = player.Name
                nameLabel.TextScaled = true
                nameLabel.Parent = billboard
            end
        end
    end
end

local function tpTool()
    local tool = Instance.new("Tool")
    tool.Name = "Teleport Tool"
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    
    tool.Activated:Connect(function()
        local player = game.Players.LocalPlayer
        local mouse = player:GetMouse()
        
        if mouse.Target then
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid then
                player.Character:SetPrimaryPartCFrame(CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)))
            end
        end
    end)
    
    tool.Parent = game.Players.LocalPlayer.Backpack
end

local function adminChat()
    local player = game.Players.LocalPlayer
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "AdminChatGui"
    gui.Parent = player.PlayerGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 200)
    frame.Position = UDim2.new(0.5, -150, 0.5, -100)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    
    local chatBox = Instance.new("TextBox")
    chatBox.Size = UDim2.new(1, -20, 0, 30)
    chatBox.Position = UDim2.new(0, 10, 1, -40)
    chatBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    chatBox.BorderSizePixel = 0
    chatBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    chatBox.PlaceholderText = "Enter admin command..."
    chatBox.Text = ""
    chatBox.Parent = frame
    
    chatBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            local message = "[ADMIN] " .. player.Name .. ": " .. chatBox.Text
            game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
            chatBox.Text = ""
        end
    end)
end

local function clonePlayer()
    local player = game.Players.LocalPlayer
    if player.Character then
        local clone = player.Character:Clone()
        clone.Parent = workspace
        
        for _, part in pairs(clone:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Anchored = true
                part.CanCollide = false
            end
        end
    end
end

local function viewOthers()
    local player = game.Players.LocalPlayer
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "ViewOthersGui"
    gui.Parent = player.PlayerGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 250, 0, 300)
    frame.Position = UDim2.new(0.85, 0, 0.5, -150)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame.BorderSizePixel = 0
    frame.Active = true
    frame.Draggable = true
    frame.Parent = gui
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Text = "Player Viewer"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 18
    title.Parent = frame
    
    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, -20, 1, -40)
    scrollFrame.Position = UDim2.new(0, 10, 0, 35)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.ScrollBarThickness = 6
    scrollFrame.Parent = frame
    
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.Parent = scrollFrame
    
    local function updatePlayerList()
        for _, child in pairs(scrollFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player then
                local button = Instance.new("TextButton")
                button.Size = UDim2.new(1, -5, 0, 30)
                button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                button.TextColor3 = Color3.fromRGB(255, 255, 255)
                button.Text = plr.Name
                button.Font = Enum.Font.SourceSans
                button.TextSize = 16
                button.Parent = scrollFrame
                
                button.MouseButton1Click:Connect(function()
                    workspace.CurrentCamera.CameraSubject = plr.Character.Humanoid
                end)
            end
        end
        
        local resetButton = Instance.new("TextButton")
        resetButton.Size = UDim2.new(1, -5, 0, 30)
        resetButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        resetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        resetButton.Text = "Reset View"
        resetButton.Font = Enum.Font.SourceSansBold
        resetButton.TextSize = 16
        resetButton.Parent = scrollFrame
        
        resetButton.MouseButton1Click:Connect(function()
            workspace.CurrentCamera.CameraSubject = player.Character.Humanoid
        end)
    end
    
    updatePlayerList()
    game.Players.PlayerAdded:Connect(updatePlayerList)
    game.Players.PlayerRemoving:Connect(updatePlayerList)
end

local function nameChanger()
    local player = game.Players.LocalPlayer
    
    local names = {
        "Bob",
        "Admin",
        "ROBLOX",
        "Builderman",
        "System",
        "Moderator",
        "32",
        "1x1x1x1",
		"pizza",
		"sybau",
		"Mark",
		"Omni Man",
		"salt",
		"sean",
		"6321376722763527",
		"ERROR",
		"error",
		"Warning",
		"Capture",
		"Scripter",
		
    }
    
    local function changeName()
        local randomName = names[math.random(1, #names)]
        
        if player.Character and player.Character:FindFirstChild("Head") and player.Character.Head:FindFirstChild("NameTag") then
            player.Character.Head.NameTag.TextLabel.Text = randomName
        else
            local billboard = Instance.new("BillboardGui")
            billboard.Name = "NameTag"
            billboard.Size = UDim2.new(0, 200, 0, 50)
            billboard.StudsOffset = Vector3.new(0, 2, 0)
            billboard.Adornee = player.Character.Head
            billboard.Parent = player.Character.Head
            
            local nameLabel = Instance.new("TextLabel")
            nameLabel.Size = UDim2.new(1, 0, 1, 0)
            nameLabel.BackgroundTransparency = 1
            nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            nameLabel.Text = randomName
            nameLabel.TextScaled = true
            nameLabel.Parent = billboard
        end
    end
    
    changeName()
end

local function c00lkidRises()
    local player = game.Players.LocalPlayer
    
    if player.Character then
        player.Character.Archivable = true
        
        local effects = {}
        for i = 1, 10 do
            local effect = Instance.new("Part")
            effect.Size = Vector3.new(1, 1, 1)
            effect.Transparency = 0.5
            effect.CanCollide = false
            effect.Anchored = true
            effect.BrickColor = BrickColor.new("Really black")
            effect.Material = Enum.Material.Neon
            effect.Parent = workspace
            table.insert(effects, effect)
        end
        
        spawn(function()
            while true do
                for i, effect in ipairs(effects) do
                    local angle = tick() * 2 + (i * math.pi/5)
                    local pos = player.Character.HumanoidRootPart.Position
                    effect.Position = pos + Vector3.new(math.cos(angle) * 3, math.sin(angle * 2) * 2, math.sin(angle) * 3)
                end
                task.wait(0.01)
            end
        end)
    end
end

local glitchEnabled = false
local glitchConnection = nil
local glitchOriginals = {}
local function glitchMode()
    local player = game.Players.LocalPlayer
    if glitchEnabled then
        glitchEnabled = false
        if glitchConnection then glitchConnection:Disconnect(); glitchConnection = nil end
        for part, original in pairs(glitchOriginals) do
            if part and part.Parent then part.Color = original.Color; part.Transparency = original.Transparency end
        end
        table.clear(glitchOriginals)
        return false
    end
    local character = player.Character
    if not character then return false end
    glitchEnabled = true
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            glitchOriginals[part] = {Color = part.Color, Transparency = part.Transparency}
        end
    end
    glitchConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not glitchEnabled or player.Character ~= character then
            glitchMode()
            return
        end
        for part in pairs(glitchOriginals) do
            if part and part.Parent then
                part.Transparency = math.random()
                part.Color = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
            end
        end
    end)
    return true
end

local function spawnCloneArmy()
    local player = game.Players.LocalPlayer
    
    if player.Character then
        for i = 1, 10 do
            local clone = player.Character:Clone()
            clone.Parent = workspace
            
            local hrp = clone:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(
                    math.random(-10, 10),
                    0,
                    math.random(-10, 10)
                )
            end
            
            local humanoid = clone:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.DisplayName = player.Name .. " Clone #" .. i
            end
        end
    end
end

local rainbowEnabled = false
local rainbowOriginalColors = {}
local rainbowConnection = nil

local function rainbowChaos()
    local player = game:GetService("Players").LocalPlayer

    -- Toggle OFF: restore only parts that still belong to the same character.
    if rainbowEnabled then
        rainbowEnabled = false
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        for part, originalColor in pairs(rainbowOriginalColors) do
            if part and part:IsA("BasePart") then
                part.Color = originalColor
            end
        end
        table.clear(rainbowOriginalColors)
        return false
    end

    local targetCharacter = player.Character
    if not targetCharacter or not targetCharacter:IsA("Model") then
        return false
    end

    -- Build a whitelist from this player's character only. No workspace scan.
    local characterParts = {}
    for _, descendant in ipairs(targetCharacter:GetDescendants()) do
        if descendant:IsA("BasePart")
            and descendant.Name ~= "HumanoidRootPart"
            and descendant:IsDescendantOf(targetCharacter) then
            characterParts[#characterParts + 1] = descendant
            rainbowOriginalColors[descendant] = descendant.Color
        end
    end

    if #characterParts == 0 then
        table.clear(rainbowOriginalColors)
        return false
    end

    rainbowEnabled = true
    local RunService = game:GetService("RunService")
    local hue = 0
    rainbowConnection = RunService.RenderStepped:Connect(function(dt)
        -- Stop if the player respawns; never retarget the map or another model.
        if not rainbowEnabled or player.Character ~= targetCharacter then
            rainbowChaos()
            return
        end

        hue = (hue + dt * 0.35) % 1
        local color = Color3.fromHSV(hue, 1, 1)
        for _, part in ipairs(characterParts) do
            if part and part.Parent and part:IsA("BasePart")
                and part:IsDescendantOf(targetCharacter) then
                part.Color = color
            end
        end
    end)
    return true
end

local function jumpscareLoL()
    local player = game.Players.LocalPlayer
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "JumpscareGui"
    gui.Parent = player.PlayerGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    
    local image = Instance.new("ImageLabel")
    image.Size = UDim2.new(0.7, 0, 0.7, 0)
    image.Position = UDim2.new(0.15, 0, 0.15, 0)
    image.BackgroundTransparency = 1
    image.Image = "rbxassetid://6828711"
    image.Parent = frame
    
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://5567523008"
    sound.Volume = 10
    sound.Parent = gui
    sound:Play()
    
    task.wait(3)
    gui:Destroy()
end

local function scriptErrorFlood()
    for i = 1, 50 do
        spawn(function()
            local errorMessage = "Script Error: " .. tostring(i) .. " - Critical system failure detected"
            warn(errorMessage)
            
            local player = game.Players.LocalPlayer
            if player and player.PlayerGui then
                local notification = Instance.new("ScreenGui")
                notification.Name = "ErrorNotification" .. i
                notification.Parent = player.PlayerGui
                
                local frame = Instance.new("Frame")
                frame.Size = UDim2.new(0, 300, 0, 50)
                frame.Position = UDim2.new(0.5, -150, 0.1 + (i * 0.02), 0)
                frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                frame.BorderSizePixel = 0
                frame.Parent = notification
                
                local text = Instance.new("TextLabel")
                text.Size = UDim2.new(1, 0, 1, 0)
                text.BackgroundTransparency = 1
                text.TextColor3 = Color3.fromRGB(255, 255, 255)
                text.Text = errorMessage
                text.Font = Enum.Font.SourceSansBold
                text.TextSize = 14
                text.Parent = frame
                
                task.wait(5)
                notification:Destroy()
            end
        end)
        task.wait(0.1)
    end
end

local function weirdMusic()
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://6942391979"
    sound.Volume = 1
    sound.Looped = true
    sound.Parent = workspace
    sound:Play()
end

local function dizzyEffect() end
local function worldFlip() end
local function cloneYourselfX100() end

-- Safe placeholders for callbacks that were referenced but never implemented.
-- Their corresponding buttons are tinted red above.
local function partSpawner()
    warn("Spawn Parts is unavailable: the original script did not define it.")
end

local function clickDestroy()
    warn("Click Del is unavailable: the original script did not define it.")
end

for i, pageName in ipairs(pages) do
    if pageName == "Combat" then
        -- Combat stuff
        createButton("Kill All", pageFrames[i]).MouseButton1Click:Connect(killAll)
        createButton("Fling All", pageFrames[i]).MouseButton1Click:Connect(flingAll)
        createButton("Insta KO", pageFrames[i]).MouseButton1Click:Connect(instantKO)
        createButton("Fire Punch", pageFrames[i]).MouseButton1Click:Connect(firePunch)
        createButton("Ban Hammer", pageFrames[i]).MouseButton1Click:Connect(banHammer)
        createButton("Slam", pageFrames[i]).MouseButton1Click:Connect(slamGround)
        createToggleButton("Laser Eyes", pageFrames[i], laserEyes)
        createButton("Throw", pageFrames[i]).MouseButton1Click:Connect(throwPlayer)
        createButton("Boom Punch", pageFrames[i]).MouseButton1Click:Connect(explodePunch)
        createButton("Nuke Fist", pageFrames[i]).MouseButton1Click:Connect(nukeFist)
    elseif pageName == "Movement" then
        -- Movement abilities
        createButton("Inf Jump", pageFrames[i]).MouseButton1Click:Connect(infiniteJump)
        createButton("Freecam", pageFrames[i]).MouseButton1Click:Connect(freecam)
        createButton("Fly", pageFrames[i]).MouseButton1Click:Connect(flyMode)
        createToggleButton("Speed", pageFrames[i], speedBoost)
        createButton("High Jump", pageFrames[i]).MouseButton1Click:Connect(superJump)
        createButton("TP Forward", pageFrames[i]).MouseButton1Click:Connect(teleportForward)
        createButton("To Lobby", pageFrames[i]).MouseButton1Click:Connect(teleportToLobby)
        createButton("Invis", pageFrames[i]).MouseButton1Click:Connect(invisible)
        createButton("Visible", pageFrames[i]).MouseButton1Click:Connect(visible)
        createButton("TP to Player", pageFrames[i]).MouseButton1Click:Connect(teleportToPlayer)
        createToggleButton("Noclip", pageFrames[i], noclip)
    elseif pageName == "Server" then
        -- Server trolling
        createButton("Crash", pageFrames[i]).MouseButton1Click:Connect(destroyServer)
        createButton("Lag", pageFrames[i]).MouseButton1Click:Connect(lagServer)
        createButton("Nuke", pageFrames[i]).MouseButton1Click:Connect(nukeMap)
        createButton("Boom All", pageFrames[i]).MouseButton1Click:Connect(explodeEverything)
        createButton("Anchor All", pageFrames[i]).MouseButton1Click:Connect(anchorChaos)
        createButton("Part Rain", pageFrames[i]).MouseButton1Click:Connect(rainParts)
        createButton("Bouncy", pageFrames[i]).MouseButton1Click:Connect(bounceEverything)
        createToggleButton("Spin All", pageFrames[i], spinWorld)
        createButton("Delete All", pageFrames[i]).MouseButton1Click:Connect(deleteAllParts)
        createButton("No Gravity", pageFrames[i]).MouseButton1Click:Connect(breakGravity)
    elseif pageName == "Utility" then
        -- Useful tools
        createButton("God", pageFrames[i]).MouseButton1Click:Connect(godMode)
        createButton("ESP", pageFrames[i]).MouseButton1Click:Connect(esp)
        createButton("TP Tool", pageFrames[i]).MouseButton1Click:Connect(tpTool)
        createButton("Clone", pageFrames[i]).MouseButton1Click:Connect(clonePlayer)
        createButton("Spectate", pageFrames[i]).MouseButton1Click:Connect(viewOthers)
        createButton("Spawn Parts", pageFrames[i]).MouseButton1Click:Connect(partSpawner)
        createButton("Click Del", pageFrames[i]).MouseButton1Click:Connect(clickDestroy)
        createButton("Change Name", pageFrames[i]).MouseButton1Click:Connect(nameChanger)
    elseif pageName == "Secret" then
        -- Hidden features
        createToggleButton("Glitch", pageFrames[i], glitchMode)
        createButton("Army", pageFrames[i]).MouseButton1Click:Connect(spawnCloneArmy)
        createToggleButton("Rainbow", pageFrames[i], rainbowChaos)
        createButton("BOO!", pageFrames[i]).MouseButton1Click:Connect(jumpscareLoL)
        createButton("Error Flood", pageFrames[i]).MouseButton1Click:Connect(scriptErrorFlood)
        createButton("Dizzy", pageFrames[i]).MouseButton1Click:Connect(dizzyEffect)
        createButton("Flip", pageFrames[i]).MouseButton1Click:Connect(worldFlip)
        createButton("x100 Clones", pageFrames[i]).MouseButton1Click:Connect(cloneYourselfX100)
    end
end
