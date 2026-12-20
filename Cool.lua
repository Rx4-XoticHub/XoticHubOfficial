task.spawn(function()
    for Index, Connection in pairs(getconnections(game:GetService("ScriptContext").Error)) do
    
        Connection:Disable()
    end
    while task.wait(1) do
        for Index, Connection in pairs(getconnections(game:GetService("ScriptContext").Error)) do
        
            Connection:Disable()
        end
    end
end)


local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i77lhm/Libraries/refs/heads/main/Utopia/Library.lua"))()

local Window = Library:Window({
    Name = "C H A D R E Y.X Y Z",
    GradientTitle = {
        Enabled = true,
        Start = Color3.fromRGB(255, 255, 255),
        Middle = Color3.fromRGB(0, 251, 255),
        End = Color3.fromRGB(50, 135, 168),
        Speed = 1
    }
})

local Watermark = Library:Watermark("C H A D R E Y.X Y Z | B E T A V1 ", {"77974153657891", Color3.fromRGB(149, 255, 139)})
local KeybindList = Library:KeybindList()

--Watermark:SetVisibility(false)
--KeybindList:SetVisibility(false)


local CombatTab = Window:Page({Name = "Combat", Columns = 2  })
local VisualsTab = Window:Page({Name = "Visuals", Columns = 2  })
local SettingsTab = Window:Page({Name = "Settings", Columns = 2 })



local HeadExpanderSection = CombatTab:Section({ Name = "Head Expander", Side = 1 })
local BodyExpander = CombatTab:Section({ Name = "Body Expander", Side = 1 })
local SilentAimSection     = CombatTab:Section({ Name = "Silent Aim",     Side = 1 })
local AimbotSection     = CombatTab:Section({ Name = "Aim Assist",     Side = 2 })
local GunModsSection       = CombatTab:Section({ Name = "Gun Mods",       Side = 2 })
local LocalPlayerSection   = CombatTab:Section({ Name = "Local Chams",   Side = 2 })
local PlayerMovement = CombatTab:Section({ Name = "Player Movement", Side = 2 })
local Bring = CombatTab:Section({ Name = "Bring Loot", Side = 2 })


local lootCFrames = {}

workspace.Loot.DescendantAdded:Connect(function(obj)
    if obj:IsA("CFrameValue") then
        lootCFrames[obj.Name] = obj.Value
    end
end)

workspace.Loot.DescendantRemoving:Connect(function(obj)
    if obj:IsA("CFrameValue") then
        lootCFrames[obj.Name] = nil
    end
end)

local function BringAllLoot()
    local character = game.Players.LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local cf = root.CFrame
    for name in next, lootCFrames do
        lootCFrames[name] = cf
    end
end

local Button = Bring:Button({
    Name = "Bring All Loot",
    Risky = true,
    Callback = BringAllLoot
})


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer

-- ================== VARIABLES ==================
local aimbotEnabled = false
local holding = false
local smoothingFactor = 0.5
local FOVRadius = 150
local FovEnabled = false
local FovColor = Color3.fromRGB(0, 255, 0)
local selectedHitPart = "Head"
local speed = 2200

-- ================== FOV CIRCLE ==================
local outlineCircle = Drawing.new("Circle")
outlineCircle.Thickness = 4
outlineCircle.NumSides = 100
outlineCircle.Filled = false
outlineCircle.Color = Color3.fromRGB(0,0,0)
outlineCircle.Visible = false

local mainCircle = Drawing.new("Circle")
mainCircle.Thickness = 2
mainCircle.NumSides = 100
mainCircle.Filled = false
mainCircle.Color = FovColor
mainCircle.Visible = false

-- ================== FUNCTIONS ==================
local function is_in_fov(screen_pos)
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    return (screenCenter - Vector2.new(screen_pos.X, screen_pos.Y)).Magnitude <= FOVRadius
end

local function getTargetPart(character)
    if not character then return nil end
    local part = character:FindFirstChild(selectedHitPart)
    if part and part:IsA("BasePart") then
        return part
    end
    return nil
end

local function predict(pos, vel)
    local dist = (pos - Camera.CFrame.Position).Magnitude
    if dist < 1 then return pos end
    local time = dist / speed
    return pos + vel * time + Vector3.new(0, 50 * time^2, 0)
end

local function getSpeed()
    local char = LP.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            local bulletSpeedValue = tool:FindFirstChild("BulletSpeed") or tool:FindFirstChild("Speed")
            if bulletSpeedValue and bulletSpeedValue:IsA("NumberValue") then
                return bulletSpeedValue.Value
            end
        end
    end
    return 2200
end

local function getClosestPlayer()
    local closestDist = math.huge
    local targetPlayer = nil
    local viewportSize = Camera.ViewportSize

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LP and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local part = getTargetPart(player.Character)
            if part then
                local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen and screenPos.Z > 0 and is_in_fov(screenPos) then
                    local center = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist < closestDist then
                        closestDist = dist
                        targetPlayer = player
                    end
                end
            end
        end
    end
    return targetPlayer
end

local function moveMouseTowards(targetPos)
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local dx = targetPos.X - screenCenter.X
    local dy = targetPos.Y - screenCenter.Y
    local moveX = dx * smoothingFactor
    local moveY = dy * smoothingFactor
    if mousemoverel then
        mousemoverel(moveX, moveY)
    end
end

-- ================== INPUT ==================
UIS.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        holding = true
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        holding = false
    end
end)

-- ================== RENDER LOOP ==================
RunService.RenderStepped:Connect(function()
    speed = getSpeed()

    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    -- FOV
    if FovEnabled then
        outlineCircle.Position = screenCenter
        outlineCircle.Radius = FOVRadius
        outlineCircle.Visible = true

        mainCircle.Position = screenCenter
        mainCircle.Radius = FOVRadius
        mainCircle.Color = FovColor
        mainCircle.Visible = true
    else
        outlineCircle.Visible = false
        mainCircle.Visible = false
    end

    -- AIMBOT
    if aimbotEnabled and holding then
        local target = getClosestPlayer()
        if target and target.Character then
            local part = getTargetPart(target.Character)
            if part then
                local futurePos = predict(part.Position, part.Velocity or Vector3.new())
                local screenPos, onScreen = Camera:WorldToViewportPoint(futurePos)
                if onScreen and screenPos.Z > 0 then
                    moveMouseTowards(Vector2.new(screenPos.X, screenPos.Y))
                end
            end
        end
    end
end)

-- ================== UI ELEMENTS ==================

local AimbotToggle = AimbotSection:Toggle({
    Name = "AimBot(Hold RightClick)",
    Default = false,
    Flag = "EnableAimbot",
    Callback = function(state)
        aimbotEnabled = state
    end
})

local SensitivitySlider = AimbotSection:Slider({
    Name = "Sensitivity",
    Flag = "Sensitivity",
    Min = 0.1,
    Max = 2,
    Suffix = "(Sensitivity)",
    Default = 0.5,
    Decimals = 1,
    Callback = function(val)
        smoothingFactor = val
    end
})



local InfiniteJumpEnabled = false
local JumpPower = 50
local HoldingSpace = false

PlayerMovement:Toggle({
    Name = "Infinite Jump (Don't Spam)",
    Flag = "InfiniteJump_Enabled",
    Default = false,
    Callback = function(state)
        InfiniteJumpEnabled = state
    end
})

PlayerMovement:Slider({
    Name = "Jump Power",
    Flag = "InfiniteJump_Power",
    Min = 10,
    Max = 100,
    Suffix = "(Power)",
    Default = 50,
    Decimals = 1,
    Callback = function(value)
        JumpPower = value
    end
})

game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Space then
        HoldingSpace = true
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Space then
        HoldingSpace = false
    end
end)

game:GetService("RunService").RenderStepped:Connect(function()
    local character = game.Players.LocalPlayer.Character
    if InfiniteJumpEnabled and HoldingSpace and character then
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, JumpPower, hrp.Velocity.Z)
        end
    end
end)

game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid", 5)
    if humanoid then
        humanoid.JumpPower = JumpPower
    end
end)

if game.Players.LocalPlayer.Character then
    local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.JumpPower = JumpPower
    end
end


local walkingSpeed = 16
local runningSpeed = 20
local walkEnabled = false
local runEnabled = false
local isRunning = false

PlayerMovement:Toggle({
    Name = "Walking Speed",
    Flag = "WalkingSpeed_Enabled",
    Default = false,
    Callback = function(state)
        walkEnabled = state
    end
})

PlayerMovement:Slider({
    Name = "Walking Speed",
    Flag = "WalkingSpeed_Value",
    Min = 16,
    Max = 21,
    Suffix = "(Speed)",
    Default = 16,
    Decimals = 1,
    Callback = function(val)
        walkingSpeed = val
    end
})

PlayerMovement:Toggle({
    Name = "Running Speed (Hold Shift)",
    Flag = "RunningSpeed_Enabled",
    Default = false,
    Callback = function(state)
        runEnabled = state
    end
})

PlayerMovement:Slider({
    Name = "Running Speed",
    Flag = "RunningSpeed_Value",
    Min = 20,
    Max = 30,
    Suffix = "(Speed)",
    Default = 20,
    Decimals = 1,
    Callback = function(val)
        runningSpeed = val
    end
})


game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.LeftShift then
        isRunning = true
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.LeftShift then
        isRunning = false
    end
end)


game:GetService("RunService").Heartbeat:Connect(function()
    local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if runEnabled and isRunning then
            hum.WalkSpeed = runningSpeed
        elseif walkEnabled then
            hum.WalkSpeed = walkingSpeed
        end
    end
end)


game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid")
    task.wait(0.2)
    if runEnabled and isRunning then
        hum.WalkSpeed = runningSpeed
    elseif walkEnabled then
        hum.WalkSpeed = walkingSpeed
    end
end)


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer


local gunChamsEnabled = false
local chamColor = Color3.fromRGB(250, 250, 250)
local chamMaterial = Enum.Material.Plastic

local function ApplyGunChams(tool)
    if not tool then return end
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("BasePart") or obj:IsA("MeshPart") then
            obj.Material = chamMaterial
            obj.Color = chamColor
        end
    end
end

RunService.RenderStepped:Connect(function()
    if gunChamsEnabled and LocalPlayer.Character then
        local equipped = LocalPlayer.Character:FindFirstChild("Equipped")
        if equipped then
            ApplyGunChams(equipped)
        end
    end
end)


local Chams = LocalPlayerSection:Toggle({
    Name = "Gun Chams",
    Flag = "Visuals/GunChams",
    Default = false,
    Callback = function(state)
        gunChamsEnabled = state
    end
})


Chams:Colorpicker({
    Name = "Gun Chams Color",
    Flag = "Visuals/GunChamsColor",
    Default = Color3.fromRGB(250, 250, 250),
    Callback = function(c)
        chamColor = c
    end
})


LocalPlayerSection:Dropdown({
    Name = "Equipped Item Material",
    Flag = "Visuals/GunChamsMaterial",
    Items = {"Default", "ForceField", "Plastic", "SmoothPlastic", "Glass", "Neon"},
    Default = "Plastic",
    Callback = function(val)
        if val == "Default" then
            chamMaterial = Enum.Material.Plastic
        elseif val == "ForceField" then
            chamMaterial = Enum.Material.ForceField
        elseif val == "Plastic" then
            chamMaterial = Enum.Material.Plastic
        elseif val == "SmoothPlastic" then
            chamMaterial = Enum.Material.SmoothPlastic
        elseif val == "Glass" then
            chamMaterial = Enum.Material.Glass
        elseif val == "Neon" then
            chamMaterial = Enum.Material.Neon
        end
    end
})

local enabled = false
local color = Color3.fromRGB(255, 255, 255)
local material = Enum.Material.ForceField

local function applyChams(char)
    task.wait(0)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            part.Color = color
            part.Material = material
        end
    end
end

local function clearChams(char)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            part.Color = Color3.fromRGB(255, 255, 255)
            part.Material = Enum.Material.Plastic
        end
    end
end


local Self = LocalPlayerSection:Toggle({
    Name = "Self Chams",
    Flag = "SelfChams",
    Default = false,
    Callback = function(state)
        enabled = state
        local char = LocalPlayer.Character
        if char then
            if enabled then
                applyChams(char)
            else
                clearChams(char)
            end
        end
    end
})

Self:Colorpicker({
    Name = "Chams Color",
    Flag = "ChamsColor",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(c)
        color = c
        if enabled and LocalPlayer.Character then
            applyChams(LocalPlayer.Character)
        end
    end
})

LocalPlayerSection:Dropdown({
    Name = "Chams Material",
    Flag = "ChamsMaterial",
    Items = { "ForceField", "Plastic", "Glass" },
    Default = "ForceField",
    Callback = function(val)
        if val == "ForceField" then
            material = Enum.Material.ForceField
        elseif val == "Plastic" then
            material = Enum.Material.Plastic
        elseif val == "Glass" then
            material = Enum.Material.Glass
        end

        if enabled and LocalPlayer.Character then
            applyChams(LocalPlayer.Character)
        end
    end
})

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0)
    if enabled then
        applyChams(char)
    end
end)


local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ExpansionSize = Vector3.new(10, 10, 10)
local Transparency = 0.5
local OriginalSizes = {}

local function expandHead(char)
    if char.Parent == LocalPlayer then return end

    local head = char:FindFirstChild("Head")
    if head and head:IsA("BasePart") then
        if not OriginalSizes[head] then
            OriginalSizes[head] = head.Size
        end
        head.Size = ExpansionSize
        head.Transparency = Transparency
        head.Material = Enum.Material.Neon
    end
end

local function onPlayer(plr)
    if plr == LocalPlayer then return end
    if plr.Character then
        expandHead(plr.Character)
    end
    plr.CharacterAdded:Connect(function(char)
        char:WaitForChild("Head")
        expandHead(char)
    end)
end

local HeadExpandEnabled = false
local Connections = {}

local function enableExpander()
    for _, plr in ipairs(Players:GetPlayers()) do
        onPlayer(plr)
    end
    Connections["PlayerAdded"] = Players.PlayerAdded:Connect(onPlayer)
end

local function disableExpander()
    if Connections["PlayerAdded"] then
        Connections["PlayerAdded"]:Disconnect()
        Connections["PlayerAdded"] = nil
    end
    for head, size in pairs(OriginalSizes) do
        if head and head.Parent then
            head.Size = size
            head.Transparency = 0
            head.Material = Enum.Material.Plastic
        end
    end
    OriginalSizes = {}
end

HeadExpanderSection:Toggle({
    Name = "Enlarges Head",
    Flag = "EnableHeadExpander",
    Default = false,
    Tooltip = "Enlarges All Players Head",
    Risky = false,
    Callback = function(Value)
        HeadExpandEnabled = Value
        if Value then
            enableExpander()
        else
            disableExpander()
        end
    end
})

HeadExpanderSection:Slider({
    Name = "Size Mult",
    Flag = "HeadSizeSlider",
    Min = 2,
    Max = 40,
    Default = 10,
    Decimals = 1,
    Suffix = "(%)",
    Callback = function(Value)
        ExpansionSize = Vector3.new(Value, Value, Value)
        if HeadExpandEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                    expandHead(plr.Character)
                end
            end
        end
    end
})

HeadExpanderSection:Slider({
    Name = "Head Transparency",
    Flag = "HeadTransparencySlider",
    Min = 0.5,
    Max = 1,
    Default = 0.5,
    Decimals = 0.1,
    Suffix = "(%)",
    Callback = function(Value)
        Transparency = Value
        if HeadExpandEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                    expandHead(plr.Character)
                end
            end
        end
    end
})

HeadExpanderSection:Button({
    Name = "Reset Enlarges Head",
    Risky = true,
    Callback = function()
        for head, size in pairs(OriginalSizes) do
            if head and head.Parent then
                head.Size = size
                head.Transparency = 0
                head.Material = Enum.Material.Plastic
            end
        end
        OriginalSizes = {}
        
    end
})


local mt = getrawmetatable(game)
setreadonly(mt, false)

local oldIndex = mt.__index
local oldNamecall = mt.__namecall

mt.__index = newcclosure(function(self, key)
    if key == "Size" and OriginalSizes[self] then
        return OriginalSizes[self]
    end
    return oldIndex(self, key)
end)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if method == "Size" and OriginalSizes[self] then
        return OriginalSizes[self]
    end

    return oldNamecall(self, unpack(args))
end)

setreadonly(mt, true)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local BodyExpansionSize = Vector3.new(10, 10, 10)
local BodyTransparency = 0.5
local OriginalBodySizes = {}

local function expandBody(char)
    if char.Parent == LocalPlayer then return end

    local torso = char:FindFirstChild("UpperTorso")
    local lowerTorso = char:FindFirstChild("LowerTorso")
    local leftLeg = char:FindFirstChild("LeftLeg")
    local rightLeg = char:FindFirstChild("RightLeg")
    local leftArm = char:FindFirstChild("LeftArm")
    local rightArm = char:FindFirstChild("RightArm")
    
    local bodyParts = {torso, lowerTorso, leftLeg, rightLeg, leftArm, rightArm}

    for _, part in ipairs(bodyParts) do
        if part and part:IsA("BasePart") then
            if not OriginalBodySizes[part] then
                OriginalBodySizes[part] = part.Size
            end
            part.Size = BodyExpansionSize
            part.Transparency = BodyTransparency
            part.Material = Enum.Material.Neon
        end
    end
end

local function onPlayer(plr)
    if plr == LocalPlayer then return end
    if plr.Character then
        expandBody(plr.Character)
    end
    plr.CharacterAdded:Connect(function(char)
        char:WaitForChild("UpperTorso")
        expandBody(char)
    end)
end

local BodyExpanderEnabled = false
local Connections = {}

local function enableBodyExpander()
    for _, plr in ipairs(Players:GetPlayers()) do
        onPlayer(plr)
    end
    Connections["PlayerAdded"] = Players.PlayerAdded:Connect(onPlayer)
end

local function disableBodyExpander()
    if Connections["PlayerAdded"] then
        Connections["PlayerAdded"]:Disconnect()
        Connections["PlayerAdded"] = nil
    end
    for part, size in pairs(OriginalBodySizes) do
        if part and part.Parent then
            part.Size = size
            part.Transparency = 0
            part.Material = Enum.Material.Plastic
        end
    end
    OriginalBodySizes = {}
end

BodyExpander:Toggle({
    Name = "Enlarge Body",
    Flag = "EnableBodyExpander",
    Default = false,
    Tooltip = "Enlarges All Players' Body Parts",
    Risky = false,
    Callback = function(Value)
        BodyExpanderEnabled = Value
        if Value then
            enableBodyExpander()
        else
            disableBodyExpander()
        end
    end
})

BodyExpander:Slider({
    Name = "Size Mult",
    Flag = "BodySizeSlider",
    Min = 2,
    Max = 40,
    Default = 10,
    Decimals = 1,
    Suffix = "(%)",
    Callback = function(Value)
        BodyExpansionSize = Vector3.new(Value, Value, Value)
        if BodyExpanderEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    expandBody(plr.Character)
                end
            end
        end
    end
})

BodyExpander:Slider({
    Name = "Body Transparency",
    Flag = "BodyTransparencySlider",
    Min = 0.5,
    Max = 1,
    Default = 0.5,
    Decimals = 0.1,
    Suffix = "(%)",
    Callback = function(Value)
        BodyTransparency = Value
        if BodyExpanderEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    expandBody(plr.Character)
                end
            end
        end
    end
})

BodyExpander:Button({
    Name = "Reset Body Expansion",
    Risky = true,
    Callback = function()
        for part, size in pairs(OriginalBodySizes) do
            if part and part.Parent then
                part.Size = size
                part.Transparency = 0
                part.Material = Enum.Material.Plastic
            end
        end
        OriginalBodySizes = {}
    end
})

local mt = getrawmetatable(game)
setreadonly(mt, false)

local oldIndex = mt.__index
local oldNamecall = mt.__namecall

mt.__index = newcclosure(function(self, key)
    if (key == "Size" or key == "Transparency") and OriginalBodySizes[self] then
        return OriginalBodySizes[self]
    end
    return oldIndex(self, key)
end)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if method == "Size" and OriginalBodySizes[self] then
        return OriginalBodySizes[self]
    end

    return oldNamecall(self, unpack(args))
end)

setreadonly(mt, true)

local SilentAimEnabled = false
local SnapLineEnabled = false
local FovEnabled = false
local HitChance = 100
local MaxDistance = 1000
local TargetHitbox = "Head"
local FOVRadius = 150

local SnapLineColor = Color3.fromRGB(1, 1, 1)
local FovColor = Color3.fromRGB(1, 1, 1)

local PredictionX = 0
local PredictionY = 0

local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local snapLineOutline = Drawing.new("Line")
snapLineOutline.Thickness = 5
snapLineOutline.Color = Color3.fromRGB(0, 0, 0)
snapLineOutline.Transparency = 1
snapLineOutline.Visible = false

local snapLine = Drawing.new("Line")
snapLine.Thickness = 2
snapLine.Transparency = 1
snapLine.Visible = false

local outlineCircle = Drawing.new("Circle")
outlineCircle.Thickness = 3
outlineCircle.NumSides = 100
outlineCircle.Transparency = 1
outlineCircle.Filled = false
outlineCircle.Color = Color3.fromRGB(0, 0, 0)
outlineCircle.Visible = false

local mainCircle = Drawing.new("Circle")
mainCircle.Thickness = 2
mainCircle.NumSides = 100
mainCircle.Transparency = 1
mainCircle.Filled = false
mainCircle.Visible = false

local function is_in_fov(screen_pos, radius)
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    return (screenCenter - Vector2.new(screen_pos.X, screen_pos.Y)).Magnitude <= radius
end

local function get_closest_player()
    local closest_distance = MaxDistance
    local closest_player = nil
    local closest_screen_pos = nil

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild(TargetHitbox) then
            local part = player.Character[TargetHitbox]
            local pos, on_screen = Camera:WorldToViewportPoint(part.Position)
            if on_screen and is_in_fov(pos, FOVRadius) then
                local distance = (Camera.CFrame.Position - part.Position).Magnitude
                if distance < closest_distance then
                    closest_distance = distance
                    closest_player = player.Character
                    closest_screen_pos = pos
                end
            end
        end
    end
    return closest_player, closest_screen_pos
end

local old_fire
local function silent_aim()
    local framework
    for _, v in pairs(getgc(true)) do
        if typeof(v) == "table" and rawget(v, "Fire") and typeof(v.Fire) == "function" then
            framework = v
            break
        end
    end

    if not framework then
        warn("Silent Aim framework not found")
        return
    end

    old_fire = hookfunction(framework.Fire, function(weapon_data, character_data, arg3, gun_data, origin, direction, ...)
        if SilentAimEnabled and math.random(0, 100) <= HitChance then
            local target = get_closest_player()
            if target and target:FindFirstChild(TargetHitbox) then
                local part = target[TargetHitbox]
                local predicted_position = part.Position

                local velocity = part.Velocity
                local prediction_offset = Vector3.new(PredictionX, PredictionY, 0)

                predicted_position = predicted_position + (velocity * 0.1) + prediction_offset

                
                direction = (predicted_position - origin).Unit
            end
        end
        return old_fire(weapon_data, character_data, arg3, gun_data, origin, direction, ...)
    end)
end
silent_aim()

RunService.RenderStepped:Connect(function()
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    if FovEnabled then
        outlineCircle.Position = screenCenter
        outlineCircle.Radius = FOVRadius
        outlineCircle.Visible = true

        mainCircle.Position = screenCenter
        mainCircle.Radius = FOVRadius
        mainCircle.Color = FovColor
        mainCircle.Visible = true
    else
        outlineCircle.Visible = false
        mainCircle.Visible = false
    end

    local target, pos = get_closest_player()
    if SnapLineEnabled and target and pos then
        local from = screenCenter
        local to = Vector2.new(pos.X, pos.Y)

        snapLineOutline.From = from
        snapLineOutline.To = to
        snapLineOutline.Visible = true

        snapLine.From = from
        snapLine.To = to
        snapLine.Color = SnapLineColor
        snapLine.Visible = true
    else
        snapLine.Visible = false
        snapLineOutline.Visible = false
    end
end)

local SilentAim = SilentAimSection:Toggle({
    Name = "Silent Aim",
    Flag = "SilentAimToggle",
    Default = false,
    Callback = function(val)
        SilentAimEnabled = val
    end
})

local Snapline = SilentAimSection:Toggle({
    Name = "Snap Line",
    Flag = "SnapLineToggle",
    Default = false,
    Callback = function(val)
        SnapLineEnabled = val
    end
})

Snapline:Colorpicker({
    Name = "Snap Line Color",
    Flag = "SnapLineColor",
    Default = Color3.fromRGB(1, 1, 1),
    Callback = function(c)
        SnapLineColor = c
    end
})

SilentAimSection:Slider({
    Name = "Prediction X",
    Flag = "PredictionXSlider",
    Min = -50,
    Max = 50,
    Default = 0,
    Suffix = "(%)",
    Decimals = 1,
    Callback = function(val)
        PredictionX = val
    end
})

SilentAimSection:Slider({
    Name = "Prediction Y",
    Flag = "PredictionYSlider",
    Min = -50,
    Max = 50,
    Default = 0,
    Suffix = "(%)",
    Decimals = 1,
    Callback = function(val)
        PredictionY = val
    end
})


SilentAimSection:Slider({
    Name = "Hit Chance",
    Flag = "HitChanceSlider",
    Min = 1,
    Max = 100,
    Default = 100,
    Suffix = "(%)",
    Decimals = 1,
    Callback = function(val)
        HitChance = val
    end
})

SilentAimSection:Slider({
    Name = "Max Distance",
    Flag = "MaxDistanceSlider",
    Min = 100,
    Max = 2000,
    Default = 1000,
    Suffix = "(m)",
    Decimals = 1,
    Callback = function(val)
        MaxDistance = val
    end
})

SilentAimSection:Dropdown({
    Name = "Target Part",
    Flag = "TargetHitboxList",
    Items = { "Head", "Torso", "HumanoidRootPart" },
    Default = "Head",
    Callback = function(val)
        TargetHitbox = val
    end
})

local showfov = SilentAimSection:Toggle({
    Name = "Show FOV",
    Flag = "EnableFOV",
    Default = false,
    Callback = function(val)
        FovEnabled = val
    end
})

showfov:Colorpicker({
    Name = "FOV Color",
    Flag = "FovColor",
    Default = Color3.fromRGB(1, 1, 1),
    Callback = function(c)
        FovColor = c
    end
})

SilentAimSection:Slider({
    Name = "FOV Radius",
    Flag = "FOVRadiusSlider",
    Min = 50,
    Max = 500,
    Default = 150,
    Decimals = 1,
    Callback = function(val)
        FOVRadius = val
    end
})

GunModsSection:Button({
    Name = "No Recoil",
    Risky = true,
    Callback = function()
        local str = 'KickUpCameraInfluence'
        local str2 = 'ShiftGunInfluence'
        local str3 = 'ShiftCameraInfluence'
        local str4 = 'RaiseInfluence'
        local str5 = 'KickUpSpeed'

        for i, v in pairs(getgc(true)) do
            if type(v) == 'table' and rawget(v, str) then
                setreadonly(v, false)
                v[str] = 0
                v[str2] = 0
                v[str3] = 0
                v[str4] = 0
                v[str5] = 10000000
            end
        end
    end
})

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer

local Firearm = nil
task.spawn(function()
    setthreadidentity(2)
    Firearm = require(ReplicatedStorage.Client.Abstracts.ItemInitializers.Firearm)
end)

repeat task.wait() until Firearm

local Framework = require(ReplicatedFirst:WaitForChild("Framework"))
Framework:WaitForLoaded()

local Animators = Framework.Classes.Animators
local Firearms = Framework.Classes.Firearm

local AnimatedReload = getupvalue(Firearm, 7)

setupvalue(Firearm, 7, function(...)
    if Window.Flags["AR2/InstantReload"] then
        local Args = {...}
        for Index = 0, Args[3].LoopCount do
            Args[4]("Commit", "Load")
        end
        Args[4]("Commit", "End")
        return true
    end

    return AnimatedReload(...)
end)

local InstantReloadToggle = GunModsSection:Toggle({
    Name = "Instant Reload",
    Default = false,
    Risky = true,
    Flag = "AR2/InstantReload",
    Callback = function(state)
    end
})



local WorldSection = VisualsTab:Section({Name = "World", Side = 2 })

local Lighting = game:GetService("Lighting")

local TechnologyEnabled = false
local SelectedTechnology = "Voxel"

local TechnologyToggle = WorldSection:Toggle({
    Name = "Custom Technology",
    Default = false,
    Flag = "Visuals/TechnologyEnabled",
    Callback = function(Value)
        TechnologyEnabled = Value
        if Value then
            pcall(function()
                Lighting.Technology = Enum.Technology[SelectedTechnology]
            end)
        else
            pcall(function()
                Lighting.Technology = Enum.Technology.Future
            end)
        end
    end
})

local TechnologyDropdown = WorldSection:Dropdown({
    Name = "Technology Mode",
    Flag = "Visuals/Technology",
    Items = { "Voxel", "ShadowMap", "Legacy", "Compatibility", "Future" },
    Default = "Voxel",
    Callback = function(val)
        SelectedTechnology = val
        if TechnologyEnabled then
            pcall(function()
                Lighting.Technology = Enum.Technology[val]
            end)
        end
    end
})

local Lighting = game:GetService("Lighting")

local Socolo = {}

function applySkybox(theme)
    
    Socolo.SkyboxBk = "rbxasset://textures/sky/sky512_bk.tex"
    Socolo.SkyboxDn = "rbxasset://textures/sky/sky512_dn.tex"
    Socolo.SkyboxFt = "rbxasset://textures/sky/sky512_ft.tex"
    Socolo.SkyboxLf = "rbxasset://textures/sky/sky512_lf.tex"
    Socolo.SkyboxRt = "rbxasset://textures/sky/sky512_rt.tex"
    Socolo.SkyboxUp = "rbxasset://textures/sky/sky512_up.tex"
    Socolo.StarCount = nil

    if theme == "Sponge Bob" then
        Socolo.SkyboxBk = "http://www.roblox.com/asset/?id=7633178166"
        Socolo.SkyboxDn = "http://www.roblox.com/asset/?id=7633178166"
        Socolo.SkyboxFt = "http://www.roblox.com/asset/?id=7633178166"
        Socolo.SkyboxLf = "http://www.roblox.com/asset/?id=7633178166"
        Socolo.SkyboxRt = "http://www.roblox.com/asset/?id=7633178166"
        Socolo.SkyboxUp = "http://www.roblox.com/asset/?id=7633178166"

    elseif theme == "Vaporwave" then
        Socolo.SkyboxBk = "rbxassetid://1417494030"
        Socolo.SkyboxDn = "rbxassetid://1417494146"
        Socolo.SkyboxFt = "rbxassetid://1417494253"
        Socolo.SkyboxLf = "rbxassetid://1417494402"
        Socolo.SkyboxRt = "rbxassetid://1417494499"
        Socolo.SkyboxUp = "rbxassetid://1417494643"

    elseif theme == "Clouds" then
        Socolo.SkyboxBk = "rbxassetid://570557514"
        Socolo.SkyboxDn = "rbxassetid://570557775"
        Socolo.SkyboxFt = "rbxassetid://570557559"
        Socolo.SkyboxLf = "rbxassetid://570557620"
        Socolo.SkyboxRt = "rbxassetid://570557672"
        Socolo.SkyboxUp = "rbxassetid://570557727"

    elseif theme == "Twilight" then
        Socolo.SkyboxBk = "rbxassetid://264908339"
        Socolo.SkyboxDn = "rbxassetid://264907909"
        Socolo.SkyboxFt = "rbxassetid://264909420"
        Socolo.SkyboxLf = "rbxassetid://264909758"
        Socolo.SkyboxRt = "rbxassetid://264908886"
        Socolo.SkyboxUp = "rbxassetid://264907379"

    elseif theme == "Chill" then
        Socolo.SkyboxBk = "rbxassetid://5084575798"
        Socolo.SkyboxDn = "rbxassetid://5084575916"
        Socolo.SkyboxFt = "rbxassetid://5103949679"
        Socolo.SkyboxLf = "rbxassetid://5103948542"
        Socolo.SkyboxRt = "rbxassetid://5103948784"
        Socolo.SkyboxUp = "rbxassetid://5084576400"

    elseif theme == "Minecraft" then
        Socolo.SkyboxBk = "rbxassetid://1876545003"
        Socolo.SkyboxDn = "rbxassetid://1876544331"
        Socolo.SkyboxFt = "rbxassetid://1876542941"
        Socolo.SkyboxLf = "rbxassetid://1876543392"
        Socolo.SkyboxRt = "rbxassetid://1876543764"
        Socolo.SkyboxUp = "rbxassetid://1876544642"

    elseif theme == "Among Us" then
        Socolo.SkyboxBk = "rbxassetid://5752463190"
        Socolo.SkyboxDn = "rbxassetid://5872485020"
        Socolo.SkyboxFt = "rbxassetid://5752463190"
        Socolo.SkyboxLf = "rbxassetid://5752463190"
        Socolo.SkyboxRt = "rbxassetid://5752463190"
        Socolo.SkyboxUp = "rbxassetid://5752463190"

    elseif theme == "Redshift" then
        Socolo.SkyboxBk = "rbxassetid://401664839"
        Socolo.SkyboxDn = "rbxassetid://401664862"
        Socolo.SkyboxFt = "rbxassetid://401664960"
        Socolo.SkyboxLf = "rbxassetid://401664881"
        Socolo.SkyboxRt = "rbxassetid://401664901"
        Socolo.SkyboxUp = "rbxassetid://401664936"

    elseif theme == "Aesthetic Night" then
        Socolo.SkyboxBk = "rbxassetid://1045964490"
        Socolo.SkyboxDn = "rbxassetid://1045964368"
        Socolo.SkyboxFt = "rbxassetid://1045964655"
        Socolo.SkyboxLf = "rbxassetid://1045964655"
        Socolo.SkyboxRt = "rbxassetid://1045964655"
        Socolo.SkyboxUp = "rbxassetid://1045962969"

    elseif theme == "Neptune" then
        Socolo.SkyboxBk = "rbxassetid://218955819"
        Socolo.SkyboxDn = "rbxassetid://218953419"
        Socolo.SkyboxFt = "rbxassetid://218954524"
        Socolo.SkyboxLf = "rbxassetid://218958493"
        Socolo.SkyboxRt = "rbxassetid://218957134"
        Socolo.SkyboxUp = "rbxassetid://218950090"
        Socolo.StarCount = 5000

    elseif theme == "Galaxy" then
        Socolo.SkyboxBk = "http://www.roblox.com/asset/?id=159454299"
        Socolo.SkyboxDn = "http://www.roblox.com/asset/?id=159454296"
        Socolo.SkyboxFt = "http://www.roblox.com/asset/?id=159454293"
        Socolo.SkyboxLf = "http://www.roblox.com/asset/?id=159454286"
        Socolo.SkyboxRt = "http://www.roblox.com/asset/?id=159454300"
        Socolo.SkyboxUp = "http://www.roblox.com/asset/?id=159454288"
        Socolo.StarCount = 5000
    end

    
    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then
        oldSky:Destroy()
    end

    
    local sky = Instance.new("Sky")
    sky.Name = "CustomSkybox"
    sky.SkyboxBk = Socolo.SkyboxBk
    sky.SkyboxDn = Socolo.SkyboxDn
    sky.SkyboxFt = Socolo.SkyboxFt
    sky.SkyboxLf = Socolo.SkyboxLf
    sky.SkyboxRt = Socolo.SkyboxRt
    sky.SkyboxUp = Socolo.SkyboxUp
    sky.Parent = Lighting
end


local worldToggle = WorldSection:Toggle({
    Name = "Custom Sky",
    Default = false,
    Flag = "CustomSkyEnabled",
    Callback = function(Value)
        if Value then
            local selectedTheme = Library.Flags["CustomSkyTheme"] or "Default"
            applySkybox(selectedTheme)
        else
            applySkybox("Default")
        end
    end
})

WorldSection:Dropdown({
    Name = "Select Sky ",
    Flag = "CustomSkyTheme",
    Items = {
        "Default",
        "Sponge Bob",
        "Vaporwave",
        "Clouds",
        "Twilight",
        "Chill",
        "Minecraft",
        "Among Us",
        "Redshift",
        "Aesthetic Night",
        "Neptune",
        "Galaxy",
    },
    Default = "Default",
    Callback = function(val)
        if Library.Flags["CustomSkyEnabled"] then
            applySkybox(val)
        end
    end
})

local Lighting = game:GetService("Lighting")

local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect")
if not cc then
    cc = Instance.new("ColorCorrectionEffect")
    cc.Name = "World_SaturationEffect"
    cc.Parent = Lighting
end

local customSaturation = 1
local satEnabled = false

local CustomSaturationToggle = WorldSection:Toggle({
    Name = "Custom Saturation",
    Flag = "World_CustomSaturation",
    Default = false,
    Callback = function(Value)
        satEnabled = Value
        if satEnabled then
            cc.Saturation = customSaturation
            cc.Enabled = true
        else
            cc.Enabled = false
        end
    end
})

local SaturationSlider = WorldSection:Slider({
    Name = "Saturation",
    Flag = "World_SaturationValue",
    Min = 0,
    Max = 3,
    Suffix = "(x)",
    Default = 1,
    Decimal = 0.1,
    Callback = function(Value)
        customSaturation = Value
        if satEnabled then
            cc.Saturation = customSaturation
        end
    end
})

local RunService = game:GetService("RunService")
local timeConnection
local customTime = 12

local CustomTimeToggle = WorldSection:Toggle({
    Name = "Custom Time",
    Flag = "World_CustomTime",
    Default = false,
    Callback = function(Value)
        if Value then
            if timeConnection then timeConnection:Disconnect() end
            timeConnection = RunService.RenderStepped:Connect(function()
                Lighting.ClockTime = customTime
            end)
        else
            if timeConnection then
                timeConnection:Disconnect()
                timeConnection = nil
            end
        end
    end
})

local CustomTimeSlider = WorldSection:Slider({
    Name = "Custom Time",
    Flag = "World_CustomTimeValue",
    Min = 0,
    Max = 24,
    Suffix = "(hr)",
    Default = 12,
    Decimal = 1,
    Callback = function(Value)
        customTime = Value
    end
})

local FullBrightToggle = WorldSection:Toggle({
    Name = "Full Bright",
    Flag = "FullBrightToggle",
    Default = false,
    Callback = function(Value)
        local Lighting = game:GetService("Lighting")
        _G.FullBrightEnabled = Value

        if not _G.FullBrightExecuted then
            _G.FullBrightExecuted = true

            _G.NormalLightingSettings = {
                Brightness = Lighting.Brightness,
                ClockTime = Lighting.ClockTime,
                FogEnd = Lighting.FogEnd,
                GlobalShadows = Lighting.GlobalShadows,
                Ambient = Lighting.Ambient,
                OutdoorAmbient = Lighting.OutdoorAmbient,
                ColorShift_Bottom = Lighting.ColorShift_Bottom,
                ColorShift_Top = Lighting.ColorShift_Top
            }

            local function applyFullBright()
                Lighting.Brightness = 2
                Lighting.ClockTime = 12
                Lighting.FogEnd = 1e6
                Lighting.GlobalShadows = false
                Lighting.Ambient = Color3.new(1, 1, 1)
                Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                Lighting.ColorShift_Top = Color3.new(0, 0, 0)
                Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            end

            local function restoreLighting()
                for prop, value in pairs(_G.NormalLightingSettings) do
                    Lighting[prop] = value
                end
            end

            for _, prop in ipairs({
                "Brightness", "ClockTime", "FogEnd", "GlobalShadows", "Ambient",
                "OutdoorAmbient", "ColorShift_Top", "ColorShift_Bottom"
            }) do
                Lighting:GetPropertyChangedSignal(prop):Connect(function()
                    if _G.FullBrightEnabled then
                        applyFullBright()
                    end
                end)
            end

            task.spawn(function()
                while true do
                    task.wait(1)
                    if _G.FullBrightEnabled then
                        applyFullBright()
                    end
                end
            end)
        end

        if _G.FullBrightEnabled then
            Lighting.Brightness = 2
            Lighting.ClockTime = 12
            Lighting.FogEnd = 1e6
            Lighting.GlobalShadows = false
            Lighting.Ambient = Color3.new(1, 1, 1)
            Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
            Lighting.ColorShift_Top = Color3.new(0, 0, 0)
            Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
        else
            for prop, value in pairs(_G.NormalLightingSettings) do
                Lighting[prop] = value
            end
        end
    end
})

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local noFogConnection
local AmbientEnabled = false
local AmbientColor = Color3.fromRGB(198, 92, 92)

local NoFogToggle = WorldSection:Toggle({
    Name = "No Fog",
    Flag = "World_NoFog",
    Default = false,
    Callback = function(Value)
        if Value then
            if noFogConnection then
                noFogConnection:Disconnect()
                noFogConnection = nil
            end

            noFogConnection = RunService.RenderStepped:Connect(function()
                Lighting.FogStart = 1e6
                Lighting.FogEnd = 1e6

                local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
                if atmosphere then
                    atmosphere.Density = 0
                    atmosphere.Haze = 0
                    atmosphere.Glare = 0
                    atmosphere.Offset = 0
                end
            end)
        else
            if noFogConnection then
                noFogConnection:Disconnect()
                noFogConnection = nil
            end
            Lighting.FogStart = 0
            Lighting.FogEnd = 1000
        end
    end
})


local NoShadowsToggle = WorldSection:Toggle({
    Name = "No Shadows",
    Flag = "World_NoShadows",
    Default = false,
    Callback = function(Value)
        Lighting.GlobalShadows = not Value
    end
})


local CustomAmbient = WorldSection:Toggle({
    Name = "Custom Ambient",
    Flag = "World_CustomAmbient",
    Default = false,
    Callback = function(Value)
        AmbientEnabled = Value
        if AmbientEnabled then
            RunService:BindToRenderStep("CustomAmbient", 1, function()
                Lighting.Ambient = AmbientColor
            end)
        else
            RunService:UnbindFromRenderStep("CustomAmbient")
            Lighting.Ambient = Color3.new(1, 1, 1)
        end
    end
})

CustomAmbient:Colorpicker({
    Name = "Ambient Color",
    Flag = "World_AmbientColor",
    Default = AmbientColor,
    Callback = function(Color)
        AmbientColor = Color
        if AmbientEnabled then
            Lighting.Ambient = AmbientColor
        end
    end
})

local HumanSection = VisualsTab:Section({Name = "Humans", Side = 1 })
local Owners = VisualsTab:Section({Name = "Owners", Side = 2 })


local Input = Owners:Textbox({
    Name = "Chadrey",
    Flag = "Chadrey",
    Default = "Chadrey",
    Placeholder = "Placeholder",
    Callback = function(Value)

    end
})


local Settings = {
    Enabled = false,
    Names = false,
    Name_Color = Color3.fromRGB(255,255,255),
    Boxes = false,
    Box_Type = "Corner",
    Box_Color = Color3.fromRGB(255,255,255),
    Healthbar = false,
    Health_High = Color3.fromRGB(0,255,0),
    Health_Low = Color3.fromRGB(255,0,0),
    Distance = false,
    Distance_Color = Color3.fromRGB(255,255,255),
    Weapon = false,
    Weapon_Color = Color3.fromRGB(255,255,255),
    Max_Distance = 1000,
}

-- // FIX: prevent nil call error
local function update_elements() end

-- // UI SECTION FORMATTED ---------------------------------------------------

local EnabledToggle = HumanSection:Toggle({
    Name = "Enabled",
    Default = false,
    Flag = "Enabled",
    Callback = function(Value)
        Settings.Enabled = Value
        update_elements()
    end
})


local BoxesToggle = HumanSection:Toggle({
    Name = "Boxes",
    Default = false,
    Flag = "Boxes",
    Callback = function(Value)
        Settings.Boxes = Value
        update_elements()
    end
})

BoxesToggle:Colorpicker({
    Name = "Box Color",
    Flag = "Box_Color",
    Callback = function(Color)
        Settings.Box_Color = Color
        update_elements()
    end
})

local HealthbarToggle = HumanSection:Toggle({
    Name = "Healthbar",
    Default = false,
    Flag = "Healthbar",
    Callback = function(Value)
        Settings.Healthbar = Value
        update_elements()
    end
})

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local connections = {}

local Storage = Instance.new("Folder")
Storage.Name = "Highlight_Storage"
Storage.Parent = CoreGui

local FillColor = Color3.fromRGB(175, 25, 255)
local OutlineColor = Color3.fromRGB(255, 255, 255)
local FillTransparencySlider = 10
local OutlineTransparencySlider = 10
local ChamsEnabled = false

local function ToTransparency(val)
    return math.clamp(val / 20, 0, 1)
end

local function UpdateHighlight(h)
    h.FillColor = FillColor
    h.OutlineColor = OutlineColor
    h.FillTransparency = ToTransparency(FillTransparencySlider)
    h.OutlineTransparency = ToTransparency(OutlineTransparencySlider)
end

local function Highlight(plr)
    if plr == lp then return end

    if Storage:FindFirstChild(plr.Name) then
        Storage[plr.Name]:Destroy()
    end

    local h = Instance.new("Highlight")
    h.Name = plr.Name
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Enabled = ChamsEnabled
    h.Parent = Storage

    local function ApplyToCharacter(char)
        h.Adornee = char
        UpdateHighlight(h)
    end

    if plr.Character then
        ApplyToCharacter(plr.Character)
    end

    connections[plr] = plr.CharacterAdded:Connect(ApplyToCharacter)
end

Players.PlayerAdded:Connect(Highlight)
for _, plr in ipairs(Players:GetPlayers()) do
    Highlight(plr)
end

Players.PlayerRemoving:Connect(function(plr)
    if Storage:FindFirstChild(plr.Name) then
        Storage[plr.Name]:Destroy()
    end
    if connections[plr] then
        connections[plr]:Disconnect()
        connections[plr] = nil
    end
end)



local Chams = HumanSection:Toggle({
    Name = "Chams",
    Flag = "chams_toggle",
    Default = false,
    Callback = function(state)
        ChamsEnabled = state
        for _, h in ipairs(Storage:GetChildren()) do
            h.Enabled = ChamsEnabled
        end
    end
})

Chams:Colorpicker({
    Name = "Chams Fill Color",
    Flag = "chams_fill_color",
    Default = FillColor,
    Callback = function(color)
        FillColor = color
        for _, h in ipairs(Storage:GetChildren()) do
            h.FillColor = FillColor
        end
    end
})

Chams:Colorpicker({
    Name = "Chams Outline Color",
    Flag = "chams_outline_color",
    Default = OutlineColor,
    Callback = function(color)
        OutlineColor = color
        for _, h in ipairs(Storage:GetChildren()) do
            h.OutlineColor = OutlineColor
        end
    end
})

HumanSection:Slider({
    Name = "Fill Transparency",
    Flag = "fill_transparency",
    Min = 0,
    Max = 20,
    Suffix = "(Transparency)",
    Default = FillTransparencySlider,
    Decimals = 1,
    Callback = function(val)
        FillTransparencySlider = val
        for _, h in ipairs(Storage:GetChildren()) do
            h.FillTransparency = ToTransparency(val)
        end
    end
})

HumanSection:Slider({
    Name = "Outline Transparency",
    Flag = "outline_transparency",
    Min = 0,
    Max = 20,
    Suffix = "(Transparency)",
    Default = OutlineTransparencySlider,
    Decimals = 1,
    Callback = function(val)
        OutlineTransparencySlider = val
        for _, h in ipairs(Storage:GetChildren()) do
            h.OutlineTransparency = ToTransparency(val)
        end
    end
})

local NamesToggle = HumanSection:Toggle({
    Name = "Names",
    Default = false,
    Flag = "Names",
    Callback = function(Value)
        Settings.Names = Value
        update_elements()
    end
})
NamesToggle:Colorpicker({
    Name = "Name Color",
    Flag = "Name_Color",
    Callback = function(Color)
        Settings.Name_Color = Color
        update_elements()
    end
})

local DistanceToggle = HumanSection:Toggle({
    Name = "Distance",
    Default = false,
    Flag = "Distance",
    Callback = function(Value)
        Settings.Distance = Value
        update_elements()
    end
})
DistanceToggle:Colorpicker({
    Name = "Distance Color",
    Flag = "Distance_Color",
    Callback = function(Color)
        Settings.Distance_Color = Color
        update_elements()
    end
})

local MapESPToggle = HumanSection:Toggle({
    Name = "Map ESP",
    Default = false,
    Flag = "map_esp",
    Tooltip = "Enables godview on the map",
    Callback = function(State)
        if State then
            local interfaceMap = require(game:GetService("ReplicatedFirst").Framework).Interface.Map
            interfaceMap:EnableGodview()
        end
    end
})

local MaxDistanceSlider = HumanSection:Slider({
    Name = "Max Distance",
    Flag = "Max_Distance",
    Min = 0,
    Max = 10000,
    Suffix = "(m)",
    Default = 1000,
    Decimal = 1,
    Callback = function(Value)
        Settings.Max_Distance = Value
        update_elements()
    end
})

-- // ESP DRAWING LOGIC ---------------------------------------------------

local Drawing = Drawing
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local cornerDrawings = {}
local outlineDrawings = {}

local function createBoxESP(player)
    if cornerDrawings[player] or outlineDrawings[player] then return end

    local corners, outlines = {}, {}
    for i = 1, 8 do
        local c = Drawing.new("Line")
        c.Thickness, c.ZIndex, c.Visible = 1, 2, false
        table.insert(corners, c)

        local o = Drawing.new("Line")
        o.Thickness, o.ZIndex, o.Visible = 3, 1, false
        table.insert(outlines, o)
    end

    cornerDrawings[player] = corners
    outlineDrawings[player] = outlines

    RunService.RenderStepped:Connect(function()
        if not Settings.Enabled or not Settings.Boxes then
            for i = 1, 8 do
                corners[i].Visible = false
                outlines[i].Visible = false
            end
            return
        end

        local char = player.Character
        if not char then
            for i = 1, 8 do
                corners[i].Visible = false
                outlines[i].Visible = false
            end
            return
        end

        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChild("Humanoid")
        if hrp and hum then
            local camera = workspace.CurrentCamera
            local charPos = hrp.Position
            local cameraPos = camera.CFrame.Position
            local distance = (cameraPos - charPos).Magnitude
            local pos, onScreen = camera:WorldToViewportPoint(charPos)

            if hum.Health > 0 and onScreen and distance <= Settings.Max_Distance then
                local scale = 1 / (pos.Z * math.tan(math.rad(camera.FieldOfView / 2)) * 2) * 100
                local w, h = 40 * scale, 60 * scale
                local x, y = pos.X - w / 2, pos.Y - h / 2
                local lw, lh = w * 0.3, h * 0.3

                if Settings.Box_Type == "Corner" then
                    corners[1].From = Vector2.new(x, y)
                    corners[1].To = Vector2.new(x + lw, y)
                    corners[2].From = Vector2.new(x, y)
                    corners[2].To = Vector2.new(x, y + lh)

                    corners[3].From = Vector2.new(x + w, y)
                    corners[3].To = Vector2.new(x + w - lw, y)
                    corners[4].From = Vector2.new(x + w, y)
                    corners[4].To = Vector2.new(x + w, y + lh)

                    corners[5].From = Vector2.new(x, y + h)
                    corners[5].To = Vector2.new(x + lw, y + h)
                    corners[6].From = Vector2.new(x, y + h)
                    corners[6].To = Vector2.new(x, y + h - lh)

                    corners[7].From = Vector2.new(x + w, y + h)
                    corners[7].To = Vector2.new(x + w - lw, y + h)
                    corners[8].From = Vector2.new(x + w, y + h)
                    corners[8].To = Vector2.new(x + w, y + h - lh)
                else
                    corners[1].From = Vector2.new(x, y)
                    corners[1].To = Vector2.new(x + w, y)
                    corners[2].From = Vector2.new(x + w, y)
                    corners[2].To = Vector2.new(x + w, y + h)
                    corners[3].From = Vector2.new(x + w, y + h)
                    corners[3].To = Vector2.new(x, y + h)
                    corners[4].From = Vector2.new(x, y + h)
                    corners[4].To = Vector2.new(x, y)
                end

                for i = 1, 8 do
                    corners[i].Color = Settings.Box_Color
                    corners[i].Visible = true
                    outlines[i].From = corners[i].From
                    outlines[i].To = corners[i].To
                    outlines[i].Color = Color3.new(0, 0, 0)
                    outlines[i].Visible = true
                end
            else
                for i = 1, 8 do
                    corners[i].Visible = false
                    outlines[i].Visible = false
                end
            end
        else
            for i = 1, 8 do
                corners[i].Visible = false
                outlines[i].Visible = false
            end
        end
    end)
end

local function CreateHealthESP(player)
    local outline = Drawing.new("Square")
    outline.Thickness = 1
    outline.Color = Color3.new(0, 0, 0)
    outline.Filled = false
    outline.Visible = false

    local bar = Drawing.new("Square")
    bar.Filled = true
    bar.Color = Settings.Health_High
    bar.Visible = false

    RunService.RenderStepped:Connect(function()
        if not Settings.Enabled or not Settings.Healthbar then
            bar.Visible = false
            outline.Visible = false
            return
        end

        if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
            bar.Visible = false
            outline.Visible = false
            return
        end

        local hum = player.Character:FindFirstChild("Humanoid")
        if not hum then
            bar.Visible = false
            outline.Visible = false
            return
        end

        local camera = workspace.CurrentCamera
        local pos, vis = camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
        local distance = (camera.CFrame.Position - player.Character.HumanoidRootPart.Position).Magnitude

        if vis and hum.Health > 0 and distance <= Settings.Max_Distance then
            local scale = 1 / (pos.Z * math.tan(math.rad(camera.FieldOfView / 2)) * 2) * 100
            local h = math.floor(60 * scale)
            local x, y = math.floor(pos.X - 20 * scale - 8), math.floor(pos.Y - h / 2)

            outline.Size = Vector2.new(4, h)
            outline.Position = Vector2.new(x - 1, y - 1)
            outline.Visible = true

            local hpPerc = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            local barFill = math.floor(h * hpPerc)

            bar.Color = Settings.Health_Low:Lerp(Settings.Health_High, hpPerc)

            bar.Size = Vector2.new(2, barFill)
            bar.Position = Vector2.new(x, y + h - barFill)
            bar.Visible = true
        else
            bar.Visible = false
            outline.Visible = false
        end
    end)
end

local function CreateNameESP(player)
    local name = Drawing.new("Text")
    name.Center = true
    name.Outline = true
    name.Visible = false
    name.Font = 2
    name.Size = 13
    name.Color = Settings.Name_Color

    RunService.RenderStepped:Connect(function()
        if not Settings.Enabled or not Settings.Names then
            name.Visible = false
            return
        end

        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            local camera = workspace.CurrentCamera
            local pos, visible = camera:WorldToViewportPoint(hrp.Position)
            local distance = (camera.CFrame.Position - hrp.Position).Magnitude

            if visible and distance <= Settings.Max_Distance then
                local scale = 1 / (pos.Z * math.tan(math.rad(camera.FieldOfView / 2)) * 2) * 100
                local h = 60 * scale
                name.Text = player.Name
                name.Position = Vector2.new(pos.X, pos.Y - h / 2 - 15)
                name.Color = Settings.Name_Color
                name.Visible = true
            else
                name.Visible = false
            end
        else
            name.Visible = false
        end
    end)
end

local function CreateDistanceESP(player)
    local dist = Drawing.new("Text")
    dist.Center = true
    dist.Outline = true
    dist.Visible = false
    dist.Font = 2
    dist.Size = 13
    dist.Color = Settings.Distance_Color

    RunService.RenderStepped:Connect(function()
        if not Settings.Enabled or not Settings.Distance then
            dist.Visible = false
            return
        end

        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            local camera = workspace.CurrentCamera
            local pos, visible = camera:WorldToViewportPoint(hrp.Position)
            local distanceValue = (camera.CFrame.Position - hrp.Position).Magnitude

            if visible and distanceValue <= Settings.Max_Distance then
                local scale = 1 / (pos.Z * math.tan(math.rad(camera.FieldOfView / 2)) * 2) * 100
                local h = 60 * scale
                dist.Text = tostring(math.floor(distanceValue)) .. "m"
                dist.Position = Vector2.new(pos.X, pos.Y + h / 2 + 13)
                dist.Color = Settings.Distance_Color
                dist.Visible = true
            else
                dist.Visible = false
            end
        else
            dist.Visible = false
        end
    end)
end

local function CreateFullESP(player)
    if player == LocalPlayer then return end
    createBoxESP(player)
    CreateHealthESP(player)
    CreateNameESP(player)
    CreateDistanceESP(player)
end

for _, player in ipairs(Players:GetPlayers()) do
    CreateFullESP(player)
    player.CharacterAdded:Connect(function()
        wait(1)
        CreateFullESP(player)
    end)
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        wait(1)
        CreateFullESP(player)
    end)
    if player.Character then
        wait(1)
        CreateFullESP(player)
    end
end)


local ThemesSection = SettingsTab:Section({ Name = "Settings", Side = 1 })

do
    for Index, Value in Library.Theme do 
        Library.ThemeColorpickers[Index] = ThemesSection:Label(Index, "Left"):Colorpicker({
            Name = Index,
            Flag = "Theme" .. Index,
            Default = Value,
            Callback = function(Value)
                Library.Theme[Index] = Value
                Library:ChangeTheme(Index, Value)
            end
        })
    end

    ThemesSection:Dropdown({Name = "Themes list", Items = {"Default", "Bitchbot", "Onetap", "Aqua"}, Default = "Default", Callback = function(Value)
        local ThemeData = Library.Themes[Value]

        if not ThemeData then 
            return
        end

        for Index, Value in Library.Theme do 
            Library.Theme[Index] = ThemeData[Index]
            Library:ChangeTheme(Index, ThemeData[Index])

            Library.ThemeColorpickers[Index]:Set(ThemeData[Index])
        end

        task.wait(0.3)

        Library:Thread(function() -- i do this because sometimes the themes dont update
            for Index, Value in Library.Theme do 
                Library.Theme[Index] = Library.Flags["Theme"..Index].Color
                Library:ChangeTheme(Index, Library.Flags["Theme"..Index].Color)
            end    
        end)
    end})

    local ThemeName
    local SelectedTheme 

    local ThemesListbox = ThemesSection:Listbox({
        Name = "Themes List",
        Flag = "Themes List",
        Items = { },
        Multi = false,
        Default = nil,
        Callback = function(Value)
            SelectedTheme = Value
        end
    })

    ThemesSection:Textbox({
        Name = "Name",
        Flag = "Theme Name",
        Default = "",
        Placeholder = ". . .",
        Callback = function(Value)
            ThemeName = Value
        end
    })

    ThemesSection:Button({
        Name = "Save Theme",
        Callback = function()
            if ThemeName == "" then 
                return
            end

            if not isfile(Library.Folders.Themes .. "/" .. ThemeName .. ".json") then
                writefile(Library.Folders.Themes .. "/" .. ThemeName .. ".json", Library:GetTheme())

                Library:RefreshThemeList(ThemesListbox)
            else
                Library:Notification("Theme '" .. ThemeName .. ".json' already exists", 3, Color3.fromRGB(255, 0, 0))
                return
            end
        end
    }):SubButton({
        Name = "Load Theme",
        Callback = function()
            if SelectedTheme then
                Library:LoadTheme(readfile(Library.Folders.Themes .. "/" .. SelectedTheme))
            end
        end
    })

    ThemesSection:Button({
        Name = "Refresh Themes",
        Callback = function()
            Library:RefreshThemeList(ThemesListbox)
        end
    })

    Library:RefreshThemeList(ThemesListbox)
end

local ConfigsSection = SettingsTab:Section({  Name = "Configs", Side = 2 })

do 
    local ConfigName 
    local SelectedConfig 

    local ConfigsListbox = ConfigsSection:Listbox({
        Name = "Configs list",
        Flag = "Configs List",
        Items = { },
        Multi = false,
        Default = nil,
        Callback = function(Value)
            SelectedConfig = Value
        end
    })

    ConfigsSection:Textbox({
        Name = "Name",
        Flag = "Config Name",
        Default = "",
        Placeholder = ". . .",
        Callback = function(Value)
            ConfigName = Value
        end
    })

    ConfigsSection:Button({
        Name = "Load Config",
        Callback = function()
            if SelectedConfig then
                Library:LoadConfig(readfile(Library.Folders.Configs .. "/" .. SelectedConfig))
            end

            Library:Thread(function()
                task.wait(0.1)

                for Index, Value in Library.Theme do 
                    Library.Theme[Index] = Library.Flags["Theme"..Index].Color
                    Library:ChangeTheme(Index, Library.Flags["Theme"..Index].Color)
                end    
            end)
        end
    }):SubButton({
        Name = "Save Config",
        Callback = function()
            if SelectedConfig then
                Library:SaveConfig(SelectedConfig)
            end
        end
    })

    ConfigsSection:Button({
        Name = "Create Config",
        Callback = function()
            if ConfigName == "" then 
                return
            end

            if not isfile(Library.Folders.Configs .. "/" .. ConfigName .. ".json") then
                writefile(Library.Folders.Configs .. "/" .. ConfigName .. ".json", Library:GetConfig())

                Library:RefreshConfigsList(ConfigsListbox)
            else
                Library:Notification("Config '" .. ConfigName .. ".json' already exists", 3, Color3.fromRGB(255, 0, 0))
                return
            end
        end
    }):SubButton({
        Name = "Delete Config",
        Callback = function()
            if SelectedConfig then
                Library:DeleteConfig(SelectedConfig)

                Library:RefreshConfigsList(ConfigsListbox)
            end
        end
    })

    ConfigsSection:Button({
        Name = "Refresh Configs",
        Callback = function()
            Library:RefreshConfigsList(ConfigsListbox)
        end
    })

    Library:RefreshConfigsList(ConfigsListbox)

    ConfigsSection:Label("Menu Keybind", "Left"):Keybind({Name = "Menu Keybind", Flag = "Menu Keybind", Default = Enum.KeyCode.RightControl, Mode = "Toggle", Callback = function(Value)
        Library.MenuKeybind = Library.Flags["Menu Keybind"].Key
    end})

    ConfigsSection:Toggle({Name = "Watermark", Flag = "Watermark", Default = false, Callback = function(Value)
        Watermark:SetVisibility(Value)
    end})

    ConfigsSection:Toggle({Name = "Keybind List", Flag = "Keybind List", Default = false, Callback = function(Value)
        KeybindList:SetVisibility(Value)
    end})

    ConfigsSection:Dropdown({Name = "Style", Flag = "Tweening Style", Default = "Exponential", Items = {"Linear", "Sine", "Quad", "Cubic", "Quart", "Quint", "Exponential", "Circular", "Back", "Elastic", "Bounce"}, Callback = function(Value)
        Library.Tween.Style = Enum.EasingStyle[Value]
    end})

    ConfigsSection:Dropdown({Name = "Direction", Flag = "Tweening Direction", Default = "Out", Items = {"In", "Out", "InOut"}, Callback = function(Value)
        Library.Tween.Direction = Enum.EasingDirection[Value]
    end})

    ConfigsSection:Slider({Name = "Tweening Time", Min = 0, Max = 5, Default = 0.25, Decimals = 0.01, Flag = "Tweening Time", Callback = function(Value)
        Library.Tween.Time = Value
    end})

    ConfigsSection:Button({Name = "Click to Join Discord It Notify", Callback = function()
        Library:Notification("https://discord.gg/RF23aMgf", 5, Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255)))
    end})

    ConfigsSection:Button({Name = "Unload UI", Callback = function()
        Library:Unload()
    end})
end

Library:Notification("Loaded library in " .. string.format("%.4f", os.clock() - LoadingTick) .. " seconds", 5, Color3.fromRGB(0, 255, 0), {"135757045959142", Color3.fromRGB(149, 255, 139)})
