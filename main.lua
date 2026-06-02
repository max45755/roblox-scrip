-- CHADOW ALL-IN-ONE MENU - BY CHADOW22
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local localPlayer = Players.LocalPlayer

-- Éviter les doublons de menus
if CoreGui:FindFirstChild("ChadowAllInOneMenu") then
    CoreGui.ChadowAllInOneMenu:Destroy()
end

-- Création du ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ChadowAllInOneMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- ==========================================
--  1. ÉCRAN DE CHARGEMENT (LOADING)
-- ==========================================
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Name = "LoadingFrame"
LoadingFrame.Size = UDim2.new(0, 200, 0, 80)
LoadingFrame.Position = UDim2.new(0.4, 0, 0.4, 0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Parent = ScreenGui

local LoadingCorner = Instance.new("UICorner")
LoadingCorner.CornerRadius = UDim.new(0, 8)
LoadingCorner.Parent = LoadingFrame

local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1, 0, 0, 40)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Loading Chadow Hub..."
LoadingText.TextColor3 = Color3.fromRGB(0, 255, 150)
LoadingText.TextSize = 14
LoadingText.Font = Enum.Font.SourceSansBold
LoadingText.Parent = LoadingFrame

local BarBackground = Instance.new("Frame")
BarBackground.Size = UDim2.new(0, 160, 0, 8)
BarBackground.Position = UDim2.new(0, 20, 0, 45)
BarBackground.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
BarBackground.BorderSizePixel = 0
BarBackground.Parent = LoadingFrame

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(0, 4)
BarCorner.Parent = BarBackground

local BarProgress = Instance.new("Frame")
BarProgress.Size = UDim2.new(0, 0, 1, 0)
BarProgress.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
BarProgress.BorderSizePixel = 0
BarProgress.Parent = BarBackground

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(0, 4)
ProgressCorner.Parent = BarProgress

-- Animation (3 secondes)
for i = 1, 100 do
    BarProgress.Size = UDim2.new(i / 100, 0, 1, 0)
    task.wait(0.03)
end
LoadingFrame:Destroy()

-- ==========================================
--  2. FENÊTRE PRINCIPALE (HAUTEMENT COMPACTE)
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 190, 0, 360) -- Taille optimisée pour 8 boutons
MainFrame.Position = UDim2.new(0.1, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Titre principal
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
Title.BorderSizePixel = 0
Title.Text = "CHADOW HUB V3 ⚡"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.TextSize = 12
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = Title

-- Fonction de création des boutons compacts
local function createButton(text, yPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 160, 0, 26) -- Boutons légèrement plus fins
    btn.Position = UDim2.new(0, 15, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    btn.Text = text .. " : OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 11
    btn.Font = Enum.Font.SourceSansBold
    btn.BorderSizePixel = 0
    btn.Parent = MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = btn
    
    return btn
end

-- Alignement vertical des 8 boutons (Espacement serré de 33 pixels)
local BtnInfJump   = createButton("Infinite Jump", 45)
local BtnNoclip    = createButton("Noclip", 78)
local BtnSpeed     = createButton("Super Speed", 111)
local BtnJump      = createButton("Super Jump", 144)
local BtnGravity   = createButton("Low Gravity", 177)
local BtnGhost     = createButton("Ghost Mode", 210)
local BtnFreecam   = createButton("Freecam", 243)
local BtnDisco     = createButton("Disco Mode", 276)
local BtnNight     = createButton("Night Mode", 309)

-- Signature Créateur
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, 0, 0, 20)
Credits.Position = UDim2.new(0, 0, 1, -20)
Credits.BackgroundTransparency = 1
Credits.Text = "Created by Chadow22"
Credits.TextColor3 = Color3.fromRGB(100, 100, 100)
Credits.TextSize = 10
Credits.Font = Enum.Font.SourceSansItalic
Credits.Parent = MainFrame

-- ==========================================
--  3. SCRIPTING DES COMPORTEMENTS
-- ==========================================

-- Fonctions de mise à jour visuelle des boutons
local function toggleVisual(btn, state, text)
    btn.BackgroundColor3 = state and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    btn.Text = text .. " : " .. (state and "ON" or "OFF")
end

-- 1. Infinite Jump
local infJump = false
UserInputService.JumpRequest:Connect(function()
    if infJump and localPlayer.Character then
        local hum = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
BtnInfJump.MouseButton1Click:Connect(function()
    infJump = not infJump
    toggleVisual(BtnInfJump, infJump, "Infinite Jump")
end)

-- 2. Noclip
local noclip = false
RunService.Stepped:Connect(function()
    if noclip and localPlayer.Character then
        for _, p in ipairs(localPlayer.Character:GetChildren()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)
BtnNoclip.MouseButton1Click:Connect(function()
    noclip = not noclip
    toggleVisual(BtnNoclip, noclip, "Noclip")
    if not noclip and localPlayer.Character then
        for _, p in ipairs(localPlayer.Character:GetChildren()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.CanCollide = true end
        end
    end
end)

-- 3. Super Speed
local speed = false
BtnSpeed.MouseButton1Click:Connect(function()
    speed = not speed
    toggleVisual(BtnSpeed, speed, "Super Speed")
    local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = speed and 45 or 16 end
end)

-- 4. Super Jump
local sJump = false
BtnJump.MouseButton1Click:Connect(function()
    sJump = not sJump
    toggleVisual(BtnJump, sJump, "Super Jump")
    local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = sJump and 100 or 50 end
end)

-- 5. Low Gravity
local grav = false
BtnGravity.MouseButton1Click:Connect(function()
    grav = not grav
    toggleVisual(BtnGravity, grav, "Low Gravity")
    Workspace.Gravity = grav and 35 or 196.2
end)

-- 6. Ghost Mode
local ghost = false
BtnGhost.MouseButton1Click:Connect(function()
    ghost = not ghost
    toggleVisual(BtnGhost, ghost, "Ghost Mode")
    if localPlayer.Character then
        for _, p in ipairs(localPlayer.Character:GetChildren()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                p.LocalTransparencyModifier = ghost and 0.8 or 0
            end
        end
    end
end)

-- 7. Freecam
local freecam = false
BtnFreecam.MouseButton1Click:Connect(function()
    freecam = not freecam
    toggleVisual(BtnFreecam, freecam, "Freecam")
    Workspace.CurrentCamera.CameraType = freecam and Enum.CameraType.Scriptable or Enum.CameraType.Custom
end)

-- 8. Disco Mode
local disco = false
task.spawn(function()
    while true do
        if disco and localPlayer.Character then
            for _, p in ipairs(localPlayer.Character:GetChildren()) do
                if p:IsA("BasePart") then
                    p.BrickColor = BrickColor.random()
                    p.Material = Enum.Material.Neon
                end
            end
        end
        task.wait(0.1)
    end
end)
BtnDisco.MouseButton1Click:Connect(function()
    disco = not disco
    toggleVisual(BtnDisco, disco, "Disco Mode")
    if not disco and localPlayer.Character then
        for _, p in ipairs(localPlayer.Character:GetChildren()) do
            if p:IsA("BasePart") then p.Material = Enum.Material.Plastic end
        end
    end
end)

-- 9. Night Mode
local night = false
BtnNight.MouseButton1Click:Connect(function()
    night = not night
    toggleVisual(BtnNight, night, "Night Mode")
    Lighting.ClockTime = night and 0 or 14
end)

-- Anti-Reset Handler (Garde la vitesse et les sauts actifs après un respawn)
localPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    local hum = char:WaitForChild("Humanoid")
    if speed then hum.WalkSpeed = 45 end
    if sJump then hum.JumpPower = 100 end
end)
