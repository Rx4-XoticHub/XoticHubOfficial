local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/GreenDeno/Venyx-UI-Library/main/source.lua"))()
local venyx = library.new("Vanish Studio (v.0.0.0.5)| Arsenal", 5013109572)

local page = venyx:addPage("Main", 5012544693)
local cool1 = page:addSection("HitBox Expander")
local cool2 = page:addSection("Guns")
local cool3 = page:addSection("Adjust Guns")

local hitboxEnabled = false
local noCollisionEnabled = false
local hitbox_original_properties = {}
local hitboxSize = 21
local hitboxTransparency = 6
local teamCheck = "Team"

local defaultBodyParts = {
    "UpperTorso",
    "Head",
    "HumanoidRootPart"
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Utility Functions
local function savedPart(player, part)
    if not hitbox_original_properties[player] then
        hitbox_original_properties[player] = {}
    end

    if not hitbox_original_properties[player][part.Name] then
        hitbox_original_properties[player][part.Name] = {
            CanCollide = part.CanCollide,
            Transparency = part.Transparency,
            Size = part.Size
        }
    end
end

local function restoredPart(player)
    if hitbox_original_properties[player] then
        for partName, properties in pairs(hitbox_original_properties[player]) do
            local part = player.Character and player.Character:FindFirstChild(partName)
            if part and part:IsA("BasePart") then
                part.CanCollide = properties.CanCollide
                part.Transparency = properties.Transparency
                part.Size = properties.Size
            end
        end
    end
end

local function findClosestPart(player, partName)
    if not player.Character then return nil end
    for _, part in ipairs(player.Character:GetChildren()) do
        if part:IsA("BasePart") and part.Name:lower():match(partName:lower()) then
            return part
        end
    end
    return nil
end

-- Hitbox Logic
local function extendHitbox(player)
    for _, partName in ipairs(defaultBodyParts) do
        local part = player.Character and 
            (player.Character:FindFirstChild(partName) or findClosestPart(player, partName))

        if part and part:IsA("BasePart") then
            savedPart(player, part)

            part.CanCollide = not noCollisionEnabled
            part.Transparency = math.clamp(hitboxTransparency / 10, 0, 1)
            part.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
        end
    end
end

local function isEnemy(player)
    if teamCheck == "FFA" or teamCheck == "Everyone" then
        return true
    end
    return player.Team ~= LocalPlayer.Team
end

local function updateHitboxes()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            if isEnemy(player) then
                extendHitbox(player)
            else
                restoredPart(player)
            end
        end
    end
end

local function checkForDeadPlayers()
    for player, _ in pairs(hitbox_original_properties) do
        if not player.Parent or not player.Character then
            restoredPart(player)
            hitbox_original_properties[player] = nil
        end
    end
end

-- Player Connections
local function onPlayerAdded(player)
    player.CharacterAdded:Connect(function()
        task.wait(0.2)
        if hitboxEnabled then
            updateHitboxes()
        end
    end)

    player.CharacterRemoving:Connect(function()
        restoredPart(player)
        hitbox_original_properties[player] = nil
    end)
end

Players.PlayerAdded:Connect(onPlayerAdded)

for _, player in ipairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end

-- UI Controls

cool1:addToggle("Enable Hitbox", false, function(value)
    hitboxEnabled = value

    if not value then
        for _, player in ipairs(Players:GetPlayers()) do
            restoredPart(player)
        end
        hitbox_original_properties = {}
    else
        coroutine.wrap(function()
            while hitboxEnabled do
                updateHitboxes()
                checkForDeadPlayers()
                task.wait(0.1)
            end
        end)()
    end
end)

cool1:addSlider("Hitbox Size", 21, 1, 25, function(value)
    hitboxSize = value
    if hitboxEnabled then
        updateHitboxes()
    end
end)

cool1:addSlider("Transparency", 6, 0, 10, function(value)
    hitboxTransparency = value
    if hitboxEnabled then
        updateHitboxes()
    end
end)

cool1:addToggle("Disable Collision", false, function(value)
    noCollisionEnabled = value
    if hitboxEnabled then
        updateHitboxes()
    end
end)
-------Section 2------
------- Section 2 (Guns) ------

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local steppedConnection
local settingsInfinite = false

-- Toggle 1
cool2:addToggle("Infinite Magazine/Ammo - 1", false, function(value)
    if ReplicatedStorage:FindFirstChild("wkspc") 
    and ReplicatedStorage.wkspc:FindFirstChild("CurrentCurse") then
        
        ReplicatedStorage.wkspc.CurrentCurse.Value = value and "Infinite Ammo" or ""
    end
end)

-- Toggle 2
cool2:addToggle("Infinite Magazine/Ammo - 2", false, function(value)

    settingsInfinite = value

    -- Disconnect old connection if it exists
    if steppedConnection then
        steppedConnection:Disconnect()
        steppedConnection = nil
    end

    if settingsInfinite then
        steppedConnection = RunService.Stepped:Connect(function()
            pcall(function()
                local playerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
                if playerGui 
                and playerGui:FindFirstChild("GUI")
                and playerGui.GUI:FindFirstChild("Client") then
                    
                    local vars = playerGui.GUI.Client:FindFirstChild("Variables")
                    if vars then
                        if vars:FindFirstChild("ammocount") then
                            vars.ammocount.Value = 99
                        end
                        if vars:FindFirstChild("ammocount2") then
                            vars.ammocount2.Value = 99
                        end
                    end
                end
            end)
        end)
    end
end)

-------Section 3-------
-- Make sure this exists somewhere above
local originalValues = originalValues or {
    Recoil = {},
    Spread = {}
}

-- No Recoil (structure fixed)
cool3:addToggle("No Recoil", false, function(value)

    local weaponsFolder = ReplicatedStorage:FindFirstChild("Weapons")
    if not weaponsFolder then return end

    for _, v in ipairs(weaponsFolder:GetDescendants()) do
        if v.Name == "RecoilControl" or v.Name == "Recoil" then
            
            if value then
                if not originalValues.Recoil[v] then
                    originalValues.Recoil[v] = v.Value
                end
                v.Value = 0
            else
                if originalValues.Recoil[v] then
                    v.Value = originalValues.Recoil[v]
                end
            end

        end
    end

end)


-- No Spread (structure fixed)
cool3:addToggle("No Spread", false, function(value)

    local weaponsFolder = ReplicatedStorage:FindFirstChild("Weapons")
    if not weaponsFolder then return end

    for _, v in ipairs(weaponsFolder:GetDescendants()) do
        if v.Name == "MaxSpread" 
        or v.Name == "Spread" 
        or v.Name == "SpreadControl" then

            if value then
                if not originalValues.Spread[v] then
                    originalValues.Spread[v] = v.Value
                end
                v.Value = 0
            else
                if originalValues.Spread[v] then
                    v.Value = originalValues.Spread[v]
                end
            end

        end
    end

end)

----------------------------
---------2nd Tab------------
----------------------------
local legit = venyx:addPage("Visuals", 5012544693)
local cool1 = legit:addSection("Name")
local cool2 = legit:addSection("HighLights")
local cool3 = legit:addSection("Skeleton")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local TOGGLE_ENABLED = false
local NameESPColor = Color3.fromRGB(10, 10, 10)

-- Enemy check
local function isEnemy(player)
	if not LocalPlayer.Team or not player.Team then
		return true
	end
	return player.Team ~= LocalPlayer.Team
end

-- Create Billboard
local function createBillboard(player, character)
	if player == LocalPlayer then return end

	local hrp = character:WaitForChild("HumanoidRootPart", 5)
	if not hrp then return end

	if character:FindFirstChild(player.Name .. "_Tag") then return end

	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Name = player.Name .. "_Tag"
	billboardGui.Adornee = hrp
	billboardGui.Parent = character
	billboardGui.AlwaysOnTop = true
	billboardGui.Size = UDim2.new(8, 0, 5, 0)
	billboardGui.StudsOffset = Vector3.new(0, 3, 0)
	billboardGui.Enabled = TOGGLE_ENABLED and isEnemy(player)

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "NameLabel"
	nameLabel.Parent = billboardGui
	nameLabel.BackgroundTransparency = 1
	nameLabel.Size = UDim2.new(1, 0, 1, 0)
	nameLabel.TextScaled = true
	nameLabel.Text = player.Name
	nameLabel.Font = Enum.Font.SourceSansBold
	nameLabel.TextColor3 = NameESPColor
	nameLabel.TextStrokeTransparency = 0
end

-- Setup player
local function setupPlayer(player)
	if player == LocalPlayer then return end

	player.CharacterAdded:Connect(function(character)
		createBillboard(player, character)
	end)

	if player.Character then
		createBillboard(player, player.Character)
	end
end

-- Existing players
for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

-- New players
Players.PlayerAdded:Connect(setupPlayer)

-- 🔥 TOGGLE
cool1:addToggle("EnableNameESP", false, function(value)
	TOGGLE_ENABLED = value

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local tag = player.Character:FindFirstChild(player.Name .. "_Tag")
			if tag then
				tag.Enabled = value and isEnemy(player)
			end
		end
	end
end)

-- Refresh when team changes
LocalPlayer:GetPropertyChangedSignal("Team"):Connect(function()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local tag = player.Character:FindFirstChild(player.Name .. "_Tag")
			if tag then
				tag.Enabled = TOGGLE_ENABLED and isEnemy(player)
			end
		end
	end
end)

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local highlights = {}
local HighlightsEnabled = false
local HighlightColor = Color3.fromRGB(255, 255, 0)

local function addHighlightToCharacter(character, player)
	if not HighlightsEnabled then return end
	if player == localPlayer then return end
	if highlights[player] then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "PlayerHighlight"
	highlight.FillColor = HighlightColor
	highlight.OutlineColor = HighlightColor
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.Adornee = character
	highlight.Parent = character

	highlights[player] = highlight
end

local function removeHighlight(player)
	if highlights[player] then
		highlights[player]:Destroy()
		highlights[player] = nil
	end
end

local function onCharacterAdded(character, player)
	if player == localPlayer then return end
	
	addHighlightToCharacter(character, player)

	local humanoid = character:WaitForChild("Humanoid", 5)
	if humanoid then
		humanoid.Died:Connect(function()
			removeHighlight(player)
		end)
	end
end

local function onPlayerAdded(player)
	if player == localPlayer then return end
	
	player.CharacterAdded:Connect(function(character)
		onCharacterAdded(character, player)
	end)

	if player.Character then
		onCharacterAdded(player.Character, player)
	end
end

local function onPlayerRemoving(player)
	removeHighlight(player)
end

-- Existing players
for _, player in ipairs(Players:GetPlayers()) do
	onPlayerAdded(player)
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)

-- 🔥 TOGGLE
cool2:addToggle("HighlightsEnabled", false, function(val)
	HighlightsEnabled = val
	
	for _, player in pairs(Players:GetPlayers()) do
		if player ~= localPlayer then
			if val then
				if player.Character then
					addHighlightToCharacter(player.Character, player)
				end
			else
				removeHighlight(player)
			end
		end
	end
end)

-- 🎨 COLOR PICKER
cool2:addColorPicker("Highlight Color", HighlightColor, function(color)
	HighlightColor = color
	
	-- Update existing highlights instantly
	for _, highlight in pairs(highlights) do
		highlight.FillColor = HighlightColor
		highlight.OutlineColor = HighlightColor
	end
end)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local SkeletonEnabled = false
local SkeletonColor = Color3.fromRGB(255, 0, 0)

local Skeletons = {}

-- Enemy check
local function isEnemy(player)
	if not LocalPlayer.Team or not player.Team then
		return true
	end
	return player.Team ~= LocalPlayer.Team
end

-- Create skeleton for player
local function createSkeleton(player)
	if player == LocalPlayer then return end
	if Skeletons[player] then return end
	
	local lines = {}
	
	for i = 1, 6 do
		local line = Drawing.new("Line")
		line.Thickness = 2
		line.Transparency = 1
		line.Visible = false
		line.Color = SkeletonColor
		table.insert(lines, line)
	end
	
	Skeletons[player] = lines
	
	player.AncestryChanged:Connect(function(_, parent)
		if not parent and Skeletons[player] then
			for _, l in pairs(Skeletons[player]) do
				l:Remove()
			end
			Skeletons[player] = nil
		end
	end)
end

-- Setup players
local function setupPlayer(player)
	if player == LocalPlayer then return end
	createSkeleton(player)
end

for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

Players.PlayerAdded:Connect(setupPlayer)

-- Render loop
RunService.RenderStepped:Connect(function()
	for player, lines in pairs(Skeletons) do
		
		if not SkeletonEnabled then
			for _, l in pairs(lines) do l.Visible = false end
			continue
		end
		
		if not player.Character or not isEnemy(player) then
			for _, l in pairs(lines) do l.Visible = false end
			continue
		end
		
		local char = player.Character
		local head = char:FindFirstChild("Head")
		local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
		local root = char:FindFirstChild("HumanoidRootPart")
		local la = char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm")
		local ra = char:FindFirstChild("RightUpperArm") or char:FindFirstChild("Right Arm")
		local ll = char:FindFirstChild("LeftUpperLeg") or char:FindFirstChild("Left Leg")
		local rl = char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg")
		
		if not (head and torso and root) then
			for _, l in pairs(lines) do l.Visible = false end
			continue
		end
		
		local function toScreen(part)
			local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
			return Vector2.new(pos.X, pos.Y), onScreen
		end
		
		local hPos, hOn = toScreen(head)
		local tPos, tOn = toScreen(torso)
		local rPos, rOn = toScreen(root)
		
		if not (hOn and tOn and rOn) then
			for _, l in pairs(lines) do l.Visible = false end
			continue
		end
		
		-- Update color live
		for _, l in pairs(lines) do
			l.Color = SkeletonColor
		end
		
		-- Spine
		lines[1].From = hPos
		lines[1].To = tPos
		lines[1].Visible = true
		
		lines[2].From = tPos
		lines[2].To = rPos
		lines[2].Visible = true
		
		-- Arms
		if la then
			local laPos, laOn = toScreen(la)
			lines[3].Visible = laOn
			if laOn then
				lines[3].From = tPos
				lines[3].To = laPos
			end
		end
		
		if ra then
			local raPos, raOn = toScreen(ra)
			lines[4].Visible = raOn
			if raOn then
				lines[4].From = tPos
				lines[4].To = raPos
			end
		end
		
		-- Legs
		if ll then
			local llPos, llOn = toScreen(ll)
			lines[5].Visible = llOn
			if llOn then
				lines[5].From = rPos
				lines[5].To = llPos
			end
		end
		
		if rl then
			local rlPos, rlOn = toScreen(rl)
			lines[6].Visible = rlOn
			if rlOn then
				lines[6].From = rPos
				lines[6].To = rlPos
			end
		end
	end
end)

-- Toggle
cool3:addToggle("SkeletonESP", false, function(value)
	SkeletonEnabled = value
end)

-- 🎨 Color Picker
cool3:addColorPicker("Skeleton Color", Color3.fromRGB(255, 0, 0), function(color)
	SkeletonColor = color
end)

--==========================--
--=======3rd tab============--
--==========================--
local legith = venyx:addPage("Movement", 5012544693)
local cool1 = legith:addSection("Jump")
local cool2 = legith:addSection("Fly")
local cool3 = legith:addSection("Speed")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

local InfiniteJumpEnabled = false
local JumpPower = 50
local HoldingSpace = false

-- Track space key
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.Space then
		HoldingSpace = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.Space then
		HoldingSpace = false
	end
end)

-- Infinite jump loop
RunService.RenderStepped:Connect(function()
	if not InfiniteJumpEnabled then return end
	
	local character = LocalPlayer.Character
	if HoldingSpace and character then
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Velocity = Vector3.new(
				hrp.Velocity.X,
				JumpPower,
				hrp.Velocity.Z
			)
		end
	end
end)

-- Apply JumpPower on spawn
local function setupCharacter(char)
	local humanoid = char:WaitForChild("Humanoid", 5)
	if humanoid then
		humanoid.JumpPower = JumpPower
	end
end

LocalPlayer.CharacterAdded:Connect(setupCharacter)

if LocalPlayer.Character then
	setupCharacter(LocalPlayer.Character)
end

-- 🔥 TOGGLE
cool1:addToggle("InfiniteJump", false, function(value)
	InfiniteJumpEnabled = value
end)

-- 🔥 SLIDER (controls JumpPower)
cool1:addSlider("Jump Power", 50, 0, 150, function(value)
	JumpPower = value
	
	-- Update humanoid instantly
	if LocalPlayer.Character then
		local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.JumpPower = JumpPower
		end
	end
end)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local torso = char:WaitForChild("LowerTorso")

-- Remove old Core if it exists
if workspace:FindFirstChild("Core") then
	workspace.Core:Destroy()
end

-- Create Core part and weld to LowerTorso
local Core = Instance.new("Part")
Core.Name = "Core"
Core.Size = Vector3.new(0.05,0.05,0.05)
Core.Anchored = false
Core.CanCollide = false
Core.Parent = workspace

local Weld = Instance.new("Weld")
Weld.Part0 = Core
Weld.Part1 = torso
Weld.C0 = CFrame.new(0,0,0)
Weld.Parent = Core

-- Fly variables
local flying = false
local speed = 10
local keys = {w=false, a=false, s=false, d=false}
local pos, gyro

-- Input detection
UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.W then keys.w = true
	elseif input.KeyCode == Enum.KeyCode.A then keys.a = true
	elseif input.KeyCode == Enum.KeyCode.S then keys.s = true
	elseif input.KeyCode == Enum.KeyCode.D then keys.d = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.W then keys.w = false
	elseif input.KeyCode == Enum.KeyCode.A then keys.a = false
	elseif input.KeyCode == Enum.KeyCode.S then keys.s = false
	elseif input.KeyCode == Enum.KeyCode.D then keys.d = false
	end
end)

-- Fly loop
local function flyLoop()
	pos = Instance.new("BodyPosition")
	pos.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
	pos.Position = torso.Position
	pos.Parent = torso
	pos.Name = "FlyPos"

	gyro = Instance.new("BodyGyro")
	gyro.MaxTorque = Vector3.new(9e9,9e9,9e9)
	gyro.CFrame = torso.CFrame
	gyro.Parent = torso

	char.Humanoid.PlatformStand = true

	RunService:BindToRenderStep("FlyStep", 301, function()
		if not flying or not torso or not char.Humanoid then
			-- cleanup
			if pos then pos:Destroy() end
			if gyro then gyro:Destroy() end 
			RunService:UnbindFromRenderStep("FlyStep")
			char.Humanoid.PlatformStand = false
			return
		end

		local camCF = workspace.CurrentCamera.CFrame
		local moveDir = Vector3.new()

		if keys.w then moveDir = moveDir + camCF.LookVector end
		if keys.s then moveDir = moveDir - camCF.LookVector end
		if keys.a then moveDir = moveDir - camCF.RightVector end
		if keys.d then moveDir = moveDir + camCF.RightVector end

		if moveDir.Magnitude > 0 then
			moveDir = moveDir.Unit * speed
		end

		pos.Position = torso.Position + moveDir
		gyro.CFrame = CFrame.new(torso.Position, torso.Position + camCF.LookVector)
	end)
end

-- =========================
-- UI TOGGLE
-- =========================
cool2:addToggle("Fly", false, function(value)
	flying = value
	if flying then
		flyLoop()
		print("Fly Enabled")
	else
		print("Fly Disabled")
	end
end)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local speedEnabled = false
local selectedSpeed = 16
local defaultSpeed = 16

LocalPlayer.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid")

    if speedEnabled then
        humanoid.WalkSpeed = selectedSpeed
    else
        humanoid.WalkSpeed = defaultSpeed
    end
end)

cool3:addToggle("Speed", nil, function(enabled)
    speedEnabled = enabled

    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        if enabled then
            LocalPlayer.Character.Humanoid.WalkSpeed = selectedSpeed
        else
            LocalPlayer.Character.Humanoid.WalkSpeed = defaultSpeed
        end
    end
end)

cool3:addSlider("WalkSpeed", 16, 16, 100, function(value)
    selectedSpeed = value

    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = value
    end
end)


--==========================--
--=======4th tab============--
--==========================--
local pages = venyx:addPage("Settings", 5012544693)
local cool1 = pages:addSection("Adjust GamePlay")
local cool2 = pages:addSection("KeyBind")
local cool3 = pages:addSection("Credits")

local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local originalMaterials = {}
local originalProperties = {}

local originalLighting = {
	GlobalShadows = Lighting.GlobalShadows,
	FogEnd = Lighting.FogEnd,
	Brightness = Lighting.Brightness
}

local originalTerrain = {
	WaterWaveSize = Workspace.Terrain.WaterWaveSize,
	WaterWaveSpeed = Workspace.Terrain.WaterWaveSpeed,
	WaterReflectance = Workspace.Terrain.WaterReflectance,
	WaterTransparency = Workspace.Terrain.WaterTransparency
}

cool1:addToggle("Anti Lag", false, function(state)

	if state then
		-- ENABLE ANTI LAG
		
		for _, obj in ipairs(Workspace:GetDescendants()) do

			if obj:IsA("BasePart") and not obj.Parent:FindFirstChild("Humanoid") then
				originalMaterials[obj] = obj.Material
				originalProperties[obj] = {
					Reflectance = obj.Reflectance,
					CastShadow = obj.CastShadow
				}

				obj.Material = Enum.Material.SmoothPlastic
				obj.Reflectance = 0
				obj.CastShadow = false
			end

			if obj:IsA("Decal") or obj:IsA("Texture")
			or obj:IsA("ParticleEmitter")
			or obj:IsA("Trail")
			or obj:IsA("Explosion")
			or obj:IsA("Fire")
			or obj:IsA("Smoke")
			or obj:IsA("Sparkles") then
				obj:Destroy()
			end
		end

		Lighting.GlobalShadows = false
		Lighting.FogEnd = 9e9
		Lighting.Brightness = 2

		Workspace.Terrain.WaterWaveSize = 0
		Workspace.Terrain.WaterWaveSpeed = 0
		Workspace.Terrain.WaterReflectance = 0
		Workspace.Terrain.WaterTransparency = 0

	else
		-- RESTORE

		for part, material in pairs(originalMaterials) do
			if part and part:IsA("BasePart") then
				part.Material = material
				if originalProperties[part] then
					part.Reflectance = originalProperties[part].Reflectance
					part.CastShadow = originalProperties[part].CastShadow
				end
			end
		end

		originalMaterials = {}
		originalProperties = {}

		Lighting.GlobalShadows = originalLighting.GlobalShadows
		Lighting.FogEnd = originalLighting.FogEnd
		Lighting.Brightness = originalLighting.Brightness

		Workspace.Terrain.WaterWaveSize = originalTerrain.WaterWaveSize
		Workspace.Terrain.WaterWaveSpeed = originalTerrain.WaterWaveSpeed
		Workspace.Terrain.WaterReflectance = originalTerrain.WaterReflectance
		Workspace.Terrain.WaterTransparency = originalTerrain.WaterTransparency
	end

end)

local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

-- Anti Lag Storage
local originalMaterials = {}
local originalProperties = {}
local originalLighting = {
	GlobalShadows = Lighting.GlobalShadows,
	FogEnd = Lighting.FogEnd,
	Brightness = Lighting.Brightness
}
local originalTerrain = {
	WaterWaveSize = Workspace.Terrain.WaterWaveSize,
	WaterWaveSpeed = Workspace.Terrain.WaterWaveSpeed,
	WaterReflectance = Workspace.Terrain.WaterReflectance,
	WaterTransparency = Workspace.Terrain.WaterTransparency
}

-- =================
-- FULL BRIGHT TOGGLE
-- =================
local fullBrightOriginals = {
	TimeOfDay = Lighting.TimeOfDay,
	ClockTime = Lighting.ClockTime,
	Brightness = Lighting.Brightness,
	GlobalShadows = Lighting.GlobalShadows
}

cool1:addToggle("Full Bright", false, function(state)
	if state then
		-- Enable Full Bright
		Lighting.ClockTime = 14
		Lighting.Brightness = 2
		Lighting.GlobalShadows = false
	else
		-- Restore original
		Lighting.ClockTime = fullBrightOriginals.ClockTime
		Lighting.Brightness = fullBrightOriginals.Brightness
		Lighting.GlobalShadows = fullBrightOriginals.GlobalShadows
	end
end)

cool2:addKeybind("Toggle Keybind", Enum.KeyCode.End, function()
print("Activated Keybind")
venyx:toggle()
end, function()
print("Changed Keybind")
end)

cool3:addButton("Credits To All: Vanish Studio", function()
print("CreditsToVanishStudio")
end)

cool3:addButton("OWNER: Vanish Studio", function()
print("OwnerOfTheCommunity")
end)

cool3:addButton("Dev: @atoms_unbreakable, @gregory909, function()
print("OwnerOfTheScripts")
end)

cool3:addButton("UI: Venyx UI Lib", function()
print("OwnerOfTheUI")
end)

cool3:addButton("Obfuscutor: Junkie", function()
print("OwnerTheObfuscutor")
end)
