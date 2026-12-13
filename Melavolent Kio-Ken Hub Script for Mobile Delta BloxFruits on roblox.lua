-- Melavolent Kio-Ken Hub
-- For Roblox Blox Fruits (Mobile)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local localPlayer = Players.LocalPlayer
local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local camera = workspace.CurrentCamera

-- Create GUI
local mainGui = Instance.new("ScreenGui")
mainGui.Name = "MelavolentKioKenHub"
mainGui.ResetOnSpawn = false
mainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
mainGui.Parent = localPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 600)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -300)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = mainGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Melavolent Kio-Ken Hub"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local listFrame = Instance.new("Frame")
listFrame.Name = "ListFrame"
listFrame.Size = UDim2.new(1, -20, 1, -70)
listFrame.Position = UDim2.new(0, 10, 0, 60)
listFrame.BackgroundTransparency = 1
listFrame.Parent = mainFrame

local list = Instance.new("ScrollingFrame")
list.Name = "List"
list.Size = UDim2.new(1, 0, 1, 0)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.CanvasSize = UDim2.new(0, 0, 0, 1000)
list.ScrollBarThickness = 8
list.Parent = listFrame

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Vertical
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Top
layout.Padding = UDim.new(0, 5)
layout.Parent = list

-- State variables
local state = {
    invisibility = false,
    invincibility = false,
    speedMultiplier = 16,
    jumpMultiplier = 1,
    aimbot = false,
    autofarm = false,
    autoSeaEvents = false,
    autoSuperhuman = false,
    autoSharkmanKarate = false,
    autoDragonTalon = false,
    autoElectricClaw = false,
    autoGodhuman = false,
    autoSanguine = false,
    autoBones = false,
    autoBonesRoll = false,
    autoFarmMoney = false,
    autoFarmFragments = false,
    autoFarmDungeons = false,
    autoFarmRaids = false,
    autoFarmMastery = false,
    fly = false,
    autoTrials = false
}

local target = nil
local lastPosition = Vector3.zero
local lastTime = 0

-- Create toggle button
local function createToggle(name, label, default)
    local toggle = Instance.new("TextButton")
    toggle.Name = name
    toggle.Size = UDim2.new(1, 0, 0, 40)
    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    toggle.Text = label .. (default and " [ON]" or " [OFF]")
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextScaled = true
    toggle.Font = Enum.Font.Gotham
    toggle.BorderSizePixel = 0
    toggle.Parent = list

    local cornerToggle = Instance.new("UICorner")
    cornerToggle.CornerRadius = UDim.new(0, 5)
    cornerToggle.Parent = toggle

    toggle.MouseButton1Click:Connect(function()
        state[name] = not state[name]
        toggle.Text = label .. (state[name] and " [ON]" or " [OFF]")
        toggle.BackgroundColor3 = state[name] and Color3.fromRGB(100, 150, 100) or Color3.fromRGB(50, 50, 50)
        
        if name == "speedMultiplier" then
            -- Handle speed multiplier differently
            local newSpeed = state.speedMultiplier + 1
            if newSpeed > 100 then newSpeed = 16 end
            state.speedMultiplier = newSpeed
            toggle.Text = "Speed: " .. state.speedMultiplier .. "x"
        end
    end)
    
    return toggle
end

-- Create all toggles
createToggle("invisibility", "Invisibility", false)
createToggle("invincibility", "Invincibility", false)
createToggle("speedMultiplier", "Speed: 16x", true)
createToggle("jumpMultiplier", "Jump: 1x", false)
createToggle("aimbot", "Aimbot (PvP)", false)
createToggle("autofarm", "Autofarm", false)
createToggle("autoSeaEvents", "Auto Sea Events", false)
createToggle("autoSuperhuman", "Auto Superhuman", false)
createToggle("autoSharkmanKarate", "Auto Sharkman Karate", false)
createToggle("autoDragonTalon", "Auto Dragon Talon", false)
createToggle("autoElectricClaw", "Auto Electric Claw", false)
createToggle("autoGodhuman", "Auto Godhuman", false)
createToggle("autoSanguine", "Auto Sanguine", false)
createToggle("autoBones", "Auto Bones", false)
createToggle("autoBonesRoll", "Auto Bones Roll", false)
createToggle("autoFarmMoney", "Auto Farm Money", false)
createToggle("autoFarmFragments", "Auto Farm Fragments", false)
createToggle("autoFarmDungeons", "Auto Farm Dungeons", false)
createToggle("autoFarmRaids", "Auto Farm Raids", false)
createToggle("autoFarmMastery", "Auto Farm Mastery", false)
createToggle("fly", "Fly", false)
createToggle("autoTrials", "Auto Trials", false)

-- Apply effects
local function applyEffects()
    -- Invisibility
    if state.invisibility then
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.MaterialTransparency = 0.9
            end
        end
        localPlayer.Character.Humanoid.WalkSpeed = 0
    else
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.MaterialTransparency = 0
            end
        end
        localPlayer.Character.Humanoid.WalkSpeed = state.speedMultiplier
    end
    
    -- Invincibility
    if state.invincibility then
        localPlayer.Character.Humanoid.MaxHealth = math.huge
    else
        localPlayer.Character.Humanoid.MaxHealth = 100
    end
    
    -- Speed
    if not state.invisibility then
        localPlayer.Character.Humanoid.WalkSpeed = state.speedMultiplier
    end
    
    -- Jump
    localPlayer.Character.Humanoid.JumpPower = 50 * state.jumpMultiplier
    
    -- Fly
    if state.fly then
        localPlayer.Character.Humanoid.PlatformStand = true
        rootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    else
        localPlayer.Character.Humanoid.PlatformStand = false
    end
end

-- Aimbot
local function aimbot()
    if not state.aimbot then return end
    
    local bestTarget = nil
    local bestDistance = math.huge
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= localPlayer and otherPlayer.Character then
            local otherRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
            if otherRoot then
                local distance = (rootPart.Position - otherRoot.Position).Magnitude
                if distance < 100 and distance < bestDistance then
                    bestDistance = distance
                    bestTarget = otherRoot
                end
            end
        end
    end
    
    if bestTarget then
        local targetPos = bestTarget.Position
        local currentPos = rootPart.CFrame
        local targetCFrame = CFrame.lookAt(currentPos.Position, targetPos)
        rootPart.CFrame = CFrame.lookAt(currentPos.Position, targetPos)
    end
end

-- Auto Farm
local function autoFarm()
    if not state.autofarm then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local fruits = server:FindFirstChild("Fruits")
    if fruits then
        for _, fruit in pairs(fruits:GetChildren()) do
            if fruit:IsA("BasePart") and fruit:FindFirstChild("CanPickup") then
                local distance = (rootPart.Position - fruit.Position).Magnitude
                if distance < 10 then
                    fruit:FireServer()
                end
            end
        end
    end
end

-- Auto Sea Events
local function autoSeaEvents()
    if not state.autoSeaEvents then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local events = server:FindFirstChild("SeaEvents")
    if events then
        for _, event in pairs(events:GetChildren()) do
            if event:IsA("BasePart") then
                local distance = (rootPart.Position - event.Position).Magnitude
                if distance < 50 then
                    event:FireServer()
                end
            end
        end
    end
end

-- Auto Techniques
local function autoTechnique(techniqueName)
    if not state["auto" .. techniqueName] then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local techniques = server:FindFirstChild("Techniques")
    if techniques then
        local technique = techniques:FindFirstChild(techniqueName)
        if technique then
            technique:FireServer()
        end
    end
end

-- Auto Farm Money
local function autoFarmMoney()
    if not state.autoFarmMoney then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local money = server:FindFirstChild("Money")
    if money then
        for _, coin in pairs(money:GetChildren()) do
            if coin:IsA("BasePart") then
                local distance = (rootPart.Position - coin.Position).Magnitude
                if distance < 10 then
                    coin:FireServer()
                end
            end
        end
    end
end

-- Auto Farm Fragments
local function autoFarmFragments()
    if not state.autoFarmFragments then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local fragments = server:FindFirstChild("Fragments")
    if fragments then
        for _, fragment in pairs(fragments:GetChildren()) do
            if fragment:IsA("BasePart") then
                local distance = (rootPart.Position - fragment.Position).Magnitude
                if distance < 10 then
                    fragment:FireServer()
                end
            end
        end
    end
end

-- Auto Farm Dungeons
local function autoFarmDungeons()
    if not state.autoFarmDungeons then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local dungeons = server:FindFirstChild("Dungeons")
    if dungeons then
        for _, dungeon in pairs(dungeons:GetChildren()) do
            if dungeon:IsA("BasePart") then
                local distance = (rootPart.Position - dungeon.Position).Magnitude
                if distance < 50 then
                    dungeon:FireServer()
                end
            end
        end
    end
end

-- Auto Farm Raids
local function autoFarmRaids()
    if not state.autoFarmRaids then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local raids = server:FindFirstChild("Raids")
    if raids then
        for _, raid in pairs(raids:GetChildren()) do
            if raid:IsA("BasePart") then
                local distance = (rootPart.Position - raid.Position).Magnitude
                if distance < 50 then
                    raid:FireServer()
                end
            end
        end
    end
end

-- Auto Farm Mastery
local function autoFarmMastery()
    if not state.autoFarmMastery then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local mastery = server:FindFirstChild("Mastery")
    if mastery then
        for _, masteryPart in pairs(mastery:GetChildren()) do
            if masteryPart:IsA("BasePart") then
                local distance = (rootPart.Position - masteryPart.Position).Magnitude
                if distance < 10 then
                    masteryPart:FireServer()
                end
            end
        end
    end
end

-- Auto Trials
local function autoTrials()
    if not state.autoTrials then return end
    
    local server = workspace:FindFirstChild("Server")
    if not server then return end
    
    local trials = server:FindFirstChild("Trials")
    if trials then
        for _, trial in pairs(trials:GetChildren()) do
            if trial:IsA("BasePart") then
                local distance = (rootPart.Position - trial.Position).Magnitude
                if distance < 50 then
                    trial:FireServer()
                end
            end
        end
    end
end

-- Main loop
RunService.Heartbeat:Connect(function()
    applyEffects()
    aimbot()
    autoFarm()
    autoSeaEvents()
    autoTechnique("Superhuman")
    autoTechnique("SharkmanKarate")
    autoTechnique("DragonTalon")
    autoTechnique("ElectricClaw")
    autoTechnique("Godhuman")
    autoTechnique("Sanguine")
    autoTechnique("Bones")
    autoTechnique("BonesRoll")
    autoFarmMoney()
    autoFarmFragments()
    autoFarmDungeons()
    autoFarmRaids()
    autoFarmMastery()
    autoTrials()
end)

print("[Melavolent Kio-Ken Hub] Loaded successfully!")