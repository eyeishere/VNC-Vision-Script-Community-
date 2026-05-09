local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()
local player = game.Players.LocalPlayer
local playerName = player.Name
local playerId = player.UserId

local speedEnabled = false
local jumpEnabled = false
local flyEnabled = false
local noclipEnabled = false

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local espEnabled = false
local espObjects = {}
local function copyToClipboard(text)
    local success = pcall(function()
        if setclipboard then
            setclipboard(text)
        elseif toclipboard then
            toclipboard(text)
        elseif set_clipboard then
            set_clipboard(text)
        else
            error("No clipboard function")
        end
    end)
    
    if success then
        OrionLib:MakeNotification({
            Name = "VNC HUB",
            Content = "Copied: " .. text,
            Time = 2
        })
    else
        OrionLib:MakeNotification({
            Name = "VNC HUB",
            Content = "Failed to copy",
            Time = 2
        })
    end
end

OrionLib:MakeNotification({
	Name = "VNC HUB",
	Content = "This is VNC's universal script",
	Image = "rbxassetid://4483345998",
	Time = 5
})

OrionLib:MakeNotification({
	Name = "VNC HUB",
	Content = "HUB is in process",
	Image = "rbxassetid://4483345998",
	Time = 3
})

OrionLib:MakeNotification({
	Name = "VNC HUB",
	Content = "HUB ready",
	Image = "rbxassetid://4483345998",
	Time = 1
})

local Window = OrionLib:MakeWindow({
	Name = "VNC Vision Script Community", 
	HidePremium = false, 
	SaveConfig = true, 
	ConfigFolder = "OrionTest"
})

local InfoTab = Window:MakeTab({
	Name = "Info",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

local MainTab = Window:MakeTab({
	Name = "Main",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

local ScriptTab = Window:MakeTab({
	Name = "Script",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

-- InfoTab
InfoTab:AddParagraph("Script Name:", "VNC")
InfoTab:AddParagraph("Own Script:", "Eye")
InfoTab:AddParagraph("Executor:", identifyexecutor())
InfoTab:AddParagraph("Player Name:", playerName)
InfoTab:AddParagraph("Player Id:", playerId)
InfoTab:AddParagraph("Type:", "Universal")
InfoTab:AddParagraph("Credit:", "Own VNC Gelz, Dev Script Eye, Admin, Alfian, Admin Hi, Admin Hidd, Admin Dhir")
InfoTab:AddButton({
    Name = "Copy WhatsApp Link",
    Callback = function()
        copyToClipboard("https://whatsapp.com/channel/0029Vb5d1qULo4hl3SwB521S")
    end
})
InfoTab:AddButton({
    Name = "Copy Discord Link",
    Callback = function()
        copyToClipboard("https://discord.gg/your_discord_link_here")
    end
})
InfoTab:AddButton({
    Name = "Copy All Links",
    Callback = function()
        local allLinks = "WhatsApp: https://whatsapp.com/channel/0029Vb5d1qULo4hl3SwB521S\nDiscord: https://discord.gg/your_discord_link_here"
        copyToClipboard(allLinks)
    end
})

-- MainTab
-- Speed Boost
MainTab:AddParagraph("MainFunction", "This is still the developer adding a fun function")
MainTab:AddToggle({
    Name = "Speed Boost (100)",
    Default = false,
    Callback = function(value)
        speedEnabled = value
        if speedEnabled then
            humanoid.WalkSpeed = 100
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Speed ON - 100",
                Time = 1
            })
        else
            humanoid.WalkSpeed = 16
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Speed OFF - 16",
                Time = 1
            })
        end
    end
})

-- Super Jump
MainTab:AddToggle({
    Name = "Super Jump (100)",
    Default = false,
    Callback = function(value)
        jumpEnabled = value
        if jumpEnabled then
            humanoid.JumpPower = 100
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Jump ON - 100",
                Time = 1
            })
        else
            humanoid.JumpPower = 50
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Jump OFF - 50",
                Time = 1
            })
        end
    end
})

-- Fly (pake BodyVelocity)
local flying = false
local bodyVel = nil

local function fly()
    flying = true
    bodyVel = Instance.new("BodyVelocity")
    bodyVel.Velocity = Vector3.new(0, 0, 0)
    bodyVel.MaxForce = Vector3.new(10000, 10000, 10000)
    bodyVel.Parent = rootPart
    
    local player = game.Players.LocalPlayer
    local mouse = player:GetMouse()
    
    local function updateFly()
        if not flying or not bodyVel then return end
        local moveDirection = Vector3.new(
            (mouse.Hit.p - rootPart.Position).Unit.X,
            (mouse.Hit.p - rootPart.Position).Unit.Y,
            (mouse.Hit.p - rootPart.Position).Unit.Z
        )
        bodyVel.Velocity = moveDirection * 100
    end
    
    game:GetService("RunService").RenderStepped:Connect(function()
        if flying then
            updateFly()
        end
    end)
end

local function stopFly()
    flying = false
    if bodyVel then
        bodyVel:Destroy()
        bodyVel = nil
    end
end

MainTab:AddToggle({
    Name = "Fly (Mouse Direction)",
    Default = false,
    Callback = function(value)
        if value then
            fly()
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Fly ON - arahin pake mouse",
                Time = 1
            })
        else
            stopFly()
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Fly OFF",
                Time = 1
            })
        end
    end
})

-- NoClip
MainTab:AddToggle({
    Name = "NoClip",
    Default = false,
    Callback = function(value)
        noclipEnabled = value
        if noclipEnabled then
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "NoClip ON",
                Time = 1
            })
            game:GetService("RunService").Stepped:Connect(function()
                if noclipEnabled and character and character:FindFirstChild("HumanoidRootPart") then
                    for _, part in pairs(character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        else
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "NoClip OFF",
                Time = 1
            })
        end
    end
})

-- Teleport to Mouse (Button)
MainTab:AddButton({
    Name = "Teleport to Mouse",
    Callback = function()
        local mouse = player:GetMouse()
        if mouse and mouse.Hit then
            rootPart.CFrame = CFrame.new(mouse.Hit.X, mouse.Hit.Y + 3, mouse.Hit.Z)
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "Teleported to mouse",
                Time = 1
            })
        end
    end
})

-- Slider Gravity
MainTab:AddSlider({
    Name = "Gravity Control",
    Min = 0,
    Max = 200,
    Default = 196.2,
    Callback = function(value)
        game.Workspace.Gravity = value
        OrionLib:MakeNotification({
            Name = "VNC",
            Content = "Gravity: " .. value,
            Time = 1
        })
    end
})

-- Respawn Button
MainTab:AddButton({
    Name = "Respawn",
    Callback = function()
        character.Humanoid.Health = 0
        OrionLib:MakeNotification({
            Name = "VNC",
            Content = "Respawning...",
            Time = 1
        })
    end
})

-- Esp
local function getESPColor(player)
    if player.Team then
        if player.TeamColor == game.Players.LocalPlayer.TeamColor then
            return Color3.fromRGB(0, 255, 0) -- Hijau = satu tim
        else
            return Color3.fromRGB(255, 0, 0) -- Merah = musuh
        end
    end
    return Color3.fromRGB(255, 255, 0) -- Kuning = no team
end

local function getHealthColor(hp, maxHp)
    local percent = hp / maxHp
    if percent > 0.6 then
        return Color3.fromRGB(0, 255, 0) -- Hijau
    elseif percent > 0.3 then
        return Color3.fromRGB(255, 255, 0) -- Kuning
    else
        return Color3.fromRGB(255, 0, 0) -- Merah
    end
end

local function createESP(player)
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") or not player.Character:FindFirstChild("Humanoid") then
        return nil
    end
    
    local character = player.Character
    local rootPart = character.HumanoidRootPart
    local humanoid = character.Humanoid
    
    -- Box ESP (BillboardGui)
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "VNC_ESP_" .. player.UserId
    billboard.Adornee = rootPart
    billboard.Size = UDim2.new(0, 4, 0, 4.5)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = rootPart
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 0.5
    frame.BackgroundColor3 = getESPColor(player)
    frame.BorderSize = 1
    frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
    frame.Parent = billboard
    
    -- Nama player di atas box
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0.25, 0)
    nameLabel.Position = UDim2.new(0, 0, -1.2, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 12
    nameLabel.Parent = billboard
    
    -- Health Bar Background (abu-abu)
    local healthBarBg = Instance.new("Frame")
    healthBarBg.Size = UDim2.new(0.8, 0, 0.12, 0)
    healthBarBg.Position = UDim2.new(0.1, 0, 1.1, 0)
    healthBarBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    healthBarBg.BorderSize = 1
    healthBarBg.BorderColor3 = Color3.fromRGB(0, 0, 0)
    healthBarBg.Parent = billboard
    
    -- Health Bar (dinamis)
    local healthBar = Instance.new("Frame")
    healthBar.Size = UDim2.new(1, 0, 1, 0)
    healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    healthBar.BorderSize = 0
    healthBar.Parent = healthBarBg
    
    -- Teks persentase health
    local healthText = Instance.new("TextLabel")
    healthText.Size = UDim2.new(1, 0, 1, 0)
    healthText.Position = UDim2.new(0, 0, -0.3, 0)
    healthText.BackgroundTransparency = 1
    healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
    healthText.TextStrokeTransparency = 0
    healthText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    healthText.Font = Enum.Font.GothamBold
    healthText.TextSize = 9
    healthText.Text = "100%"
    healthText.Parent = healthBarBg
    
    -- Jarak
    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Size = UDim2.new(1, 0, 0.2, 0)
    distanceLabel.Position = UDim2.new(0, 0, 1.5, 0)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    distanceLabel.TextStrokeTransparency = 0
    distanceLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distanceLabel.Font = Enum.Font.GothamBold
    distanceLabel.TextSize = 10
    distanceLabel.Parent = billboard
    
    -- Update setiap frame
    local connection
    connection = game:GetService("RunService").RenderStepped:Connect(function()
        if not espEnabled or not billboard or not billboard.Parent or not player.Character or not player.Character:FindFirstChild("Humanoid") then
            if connection then connection:Disconnect() end
            return
        end
        
        -- Update jarak
        local myRoot = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if myRoot and rootPart and rootPart.Parent then
            local distance = (myRoot.Position - rootPart.Position).Magnitude
            distanceLabel.Text = math.floor(distance) .. "s"
        else
            distanceLabel.Text = "???s"
        end
        
        -- Update warna box
        if frame then
            frame.BackgroundColor3 = getESPColor(player)
        end
        
        -- Update health bar
        local currentHp = humanoid.Health
        local maxHp = humanoid.MaxHealth
        local hpPercent = math.max(0, currentHp / maxHp)
        
        healthBar.Size = UDim2.new(hpPercent, 0, 1, 0)
        healthBar.BackgroundColor3 = getHealthColor(currentHp, maxHp)
        healthText.Text = math.floor(currentHp) .. "/" .. math.floor(maxHp) .. " (" .. math.floor(hpPercent * 100) .. "%)"
        
        -- Sembunyikan ESP kalo player mati
        if humanoid.Health <= 0 then
            billboard.Enabled = false
        else
            billboard.Enabled = true
        end
    end)
    
    return {
        billboard = billboard,
        connection = connection
    }
end

local function clearESP()
    for _, espData in pairs(espObjects) do
        if espData.billboard then
            pcall(function() espData.billboard:Destroy() end)
        end
        if espData.connection then
            pcall(function() espData.connection:Disconnect() end)
        end
    end
    espObjects = {}
end

local function startESP()
    clearESP()
    
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            local espData = createESP(player)
            if espData then
                espObjects[player.UserId] = espData
            end
        end
    end
    
    game.Players.PlayerAdded:Connect(function(player)
        if espEnabled and player ~= game.Players.LocalPlayer then
            local espData = createESP(player)
            if espData then
                espObjects[player.UserId] = espData
            end
        end
    end)
    
    game.Players.PlayerRemoving:Connect(function(player)
        if espObjects[player.UserId] then
            if espObjects[player.UserId].billboard then
                pcall(function() espObjects[player.UserId].billboard:Destroy() end)
            end
            if espObjects[player.UserId].connection then
                pcall(function() espObjects[player.UserId].connection:Disconnect() end)
            end
            espObjects[player.UserId] = nil
        end
    end)
end

MainTab:AddToggle({
    Name = "ESP + Health Bar",
    Default = false,
    Callback = function(value)
        espEnabled = value
        if espEnabled then
            startESP()
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "ESP + Health Bar ON",
                Time = 2
            })
        else
            clearESP()
            OrionLib:MakeNotification({
                Name = "VNC",
                Content = "ESP OFF",
                Time = 1
            })
        end
    end
})

-- ========== 1. AIMBOT (Auto Aim) ==========
local aimbotEnabled = false
local aimbotPart = "Head"

local function getClosestPlayer()
    local success, result = pcall(function()
        local localPlayer = game.Players.LocalPlayer
        local localChar = localPlayer.Character
        if not localChar then return nil end
        
        local localRoot = localChar:FindFirstChild("HumanoidRootPart")
        if not localRoot then return nil end
        
        local closestPlayer = nil
        local closestDistance = 1000
        
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= localPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
                local targetRoot = player.Character:FindFirstChild(aimbotPart)
                if targetRoot then
                    local distance = (localRoot.Position - targetRoot.Position).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestPlayer = player
                    end
                end
            end
        end
        return closestPlayer
    end)
    if success then return result else return nil end
end

local aimbotDropdown = nil
MainTab:AddToggle({
    Name = "Aimbot (Auto Aim ke Musuh)",
    Default = false,
    Callback = function(value)
        aimbotEnabled = value
        if aimbotEnabled then
            if not aimbotDropdown then
                aimbotDropdown = MainTab:AddDropdown({
                    Name = "Aimbot Target",
                    Default = "Head",
                    Options = {"Head", "HumanoidRootPart"},
                    Callback = function(Value)
                        aimbotPart = Value
                    end
                })
            end
            OrionLib:MakeNotification({Name = "VNC", Content = "Aimbot ON", Time = 1})
        else
            OrionLib:MakeNotification({Name = "VNC", Content = "Aimbot OFF", Time = 1})
        end
    end
})

local mouse = game.Players.LocalPlayer:GetMouse()
local runService = game:GetService("RunService")

runService.RenderStepped:Connect(function()
    if aimbotEnabled then
        local success, target = pcall(getClosestPlayer)
        if success and target and target.Character and target.Character:FindFirstChild(aimbotPart) then
            local targetPos = target.Character[aimbotPart].Position
            local localPos = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if localPos then
                local lookAt = CFrame.new(localPos.Position, targetPos)
                pcall(function() mouse.Hit = lookAt end)
            end
        end
    end
end)

-- ========== 2. SILENT AIM ==========
local silentAimEnabled = false

MainTab:AddToggle({
    Name = "Silent Aim (Peluru Ngikut Target)",
    Default = false,
    Callback = function(value)
        silentAimEnabled = value
        if pcall(function() return getrenv().Raycast end) then
            if silentAimEnabled then
                local oldRaycast = getrenv().Raycast
                getrenv().Raycast = function(origin, direction, ...)
                    if silentAimEnabled then
                        local target = getClosestPlayer()
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            direction = (target.Character.HumanoidRootPart.Position - origin)
                        end
                    end
                    return oldRaycast(origin, direction, ...)
                end
                OrionLib:MakeNotification({Name = "VNC", Content = "Silent Aim ON", Time = 1})
            else
                pcall(function()
                    getrenv().Raycast = oldRaycast
                end)
                OrionLib:MakeNotification({Name = "VNC", Content = "Silent Aim OFF", Time = 1})
            end
        else
            OrionLib:MakeNotification({Name = "VNC", Content = "Silent Aim: Executor not support", Time = 2})
        end
    end
})

-- ========== 3. TRIGGER BOT ==========
local triggerBotEnabled = false

MainTab:AddToggle({
    Name = "Trigger Bot (Auto Tembak)",
    Default = false,
    Callback = function(value)
        triggerBotEnabled = value
        OrionLib:MakeNotification({Name = "VNC", Content = triggerBotEnabled and "Trigger Bot ON" or "Trigger Bot OFF", Time = 1})
    end
})

mouse.Button1Down:Connect(function()
    if triggerBotEnabled then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Humanoid") and target.Character.Humanoid.Health > 0 then
            pcall(function()
                -- Coba fire weapon
                local tool = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Remote") then
                    tool.Remote:FireServer(target)
                end
            end)
        end
    end
end)

-- ========== 6. CHAT SPAMMER ==========
local spammerEnabled = false
local spamMessage = "VNC Hub by Eye"
local spamLoop = nil

MainTab:AddTextBox({
    Name = "Set Spam Message",
    Default = "Type your message",
    Callback = function(text)
        if text and text ~= "" then
            spamMessage = text
            OrionLib:MakeNotification({Name = "VNC", Content = "Spam message: " .. spamMessage, Time = 1})
        end
    end
})

MainTab:AddToggle({
    Name = "Chat Spammer",
    Default = false,
    Callback = function(value)
        spammerEnabled = value
        if spammerEnabled then
            spamLoop = spawn(function()
                while spammerEnabled do
                    pcall(function()
                        local replicated = game:GetService("ReplicatedStorage")
                        local chatEvent = replicated:FindFirstChild("DefaultChatSystemChatEvents")
                        if chatEvent then
                            local sayRequest = chatEvent:FindFirstChild("SayMessageRequest")
                            if sayRequest then
                                sayRequest:FireServer(spamMessage, "All")
                            end
                        end
                    end)
                    wait(2)
                end
            end)
            OrionLib:MakeNotification({Name = "VNC", Content = "Chat Spammer ON", Time = 1})
        else
            if spamLoop then coroutine.close(spamLoop) end
            OrionLib:MakeNotification({Name = "VNC", Content = "Chat Spammer OFF", Time = 1})
        end
    end
})

-- ========== 7. BTOOLS PLUS ==========
MainTab:AddButton({
    Name = "Spawn Btools Plus",
    Callback = function()
        pcall(function()
            local backpack = game.Players.LocalPlayer.Backpack
            local binTypes = {Enum.BinType.BuildTool, Enum.BinType.GrabTool, Enum.BinType.CopyTool, Enum.BinType.BuildTool}
            for _, binType in pairs(binTypes) do
                local btool = Instance.new("HopperBin")
                btool.BinType = binType
                btool.Parent = backpack
            end
            OrionLib:MakeNotification({Name = "VNC", Content = "Btools Plus Spawned", Time = 1})
        end)
    end
})

-- ========== 8. ANTI AFK ==========
local antiAFKEnabled = false
local afkConnection = nil

MainTab:AddToggle({
    Name = "Anti AFK",
    Default = false,
    Callback = function(value)
        antiAFKEnabled = value
        if antiAFKEnabled then
            pcall(function()
                afkConnection = game:GetService("Players").LocalPlayer.Idled:Connect(function()
                    if antiAFKEnabled then
                        local vu = game:GetService("VirtualUser")
                        vu:CaptureController()
                        vu:ClickButton2(Vector2.new())
                    end
                end)
            end)
            OrionLib:MakeNotification({Name = "VNC", Content = "Anti AFK ON", Time = 1})
        else
            if afkConnection then afkConnection:Disconnect() end
            OrionLib:MakeNotification({Name = "VNC", Content = "Anti AFK OFF", Time = 1})
        end
    end
})

-- ========== 9. FLING ==========
local flingTarget = ""

MainTab:AddTextBox({
    Name = "Fling Target Username",
    Default = "Type username",
    Callback = function(text)
        flingTarget = text
        OrionLib:MakeNotification({Name = "VNC", Content = "Target: " .. flingTarget, Time = 1})
    end
})

MainTab:AddButton({
    Name = "FLING Target!",
    Callback = function()
        pcall(function()
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.Name == flingTarget and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local targetRoot = player.Character.HumanoidRootPart
                    local myRoot = game.Players.LocalPlayer.Character.HumanoidRootPart
                    if myRoot then
                        local direction = (targetRoot.Position - myRoot.Position).Unit
                        targetRoot.Velocity = direction * 1000
                        OrionLib:MakeNotification({Name = "VNC", Content = "Flinged " .. flingTarget, Time = 1})
                    end
                    break
                end
            end
        end)
    end
})

-- ========== 10. ANIMATION CHANGER ==========
MainTab:AddTextBox({
    Name = "Animation ID",
    Default = "rbxassetid://507766756",
    Callback = function(text)
        pcall(function()
            local humanoid = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
            if humanoid then
                local anim = Instance.new("Animation")
                anim.AnimationId = text
                local track = humanoid:LoadAnimation(anim)
                track:Play()
                OrionLib:MakeNotification({Name = "VNC", Content = "Animation changed", Time = 1})
            end
        end)
    end
})

-- ========== 11. HITBOX EXPANDER ==========
local hitboxEnabled = false

MainTab:AddToggle({
    Name = "Hitbox Expander (x3)",
    Default = false,
    Callback = function(value)
        hitboxEnabled = value
        pcall(function()
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= game.Players.LocalPlayer and player.Character then
                    for _, part in pairs(player.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            if hitboxEnabled then
                                part.Size = part.Size * 3
                            else
                                part.Size = part.Size / 3
                            end
                        end
                    end
                end
            end
        end)
        OrionLib:MakeNotification({Name = "VNC", Content = hitboxEnabled and "Hitbox x3 ON" or "Hitbox OFF", Time = 1})
    end
})

-- ========== 12. GUN MODIFIER ==========
MainTab:AddButton({
    Name = "Infinite Ammo",
    Callback = function()
        pcall(function()
            local tool = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool and tool:FindFirstChild("Ammo") then
                tool.Ammo.Value = 9999
                OrionLib:MakeNotification({Name = "VNC", Content = "Infinite Ammo", Time = 1})
            else
                OrionLib:MakeNotification({Name = "VNC", Content = "No weapon found", Time = 1})
            end
        end)
    end
})

MainTab:AddButton({
    Name = "No Recoil",
    Callback = function()
        pcall(function()
            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false
            OrionLib:MakeNotification({Name = "VNC", Content = "No Recoil ON", Time = 1})
        end)
    end
})

-- ========== 13. SERVER LINKER ==========
MainTab:AddTextBox({
    Name = "User ID to Server Link",
    Default = "Enter User ID",
    Callback = function(text)
        local userId = tonumber(text)
        if userId then
            pcall(function()
                game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, userId)
                OrionLib:MakeNotification({Name = "VNC", Content = "Linking to server...", Time = 1})
            end)
        end
    end
})

OrionLib:Init()