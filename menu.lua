--[[
    🔫 PRISON LIFE GUI v1.0
    Features: Aimbot, Silent Aim, ESP, TP, Speed, Fly, Auto-Arrest,
              God Mode, Noclip, Fullbright, FPS Boost, etc.
--]]

-- ============================================================
-- SERVICES
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ============================================================
-- CONFIG
-- ============================================================
local Config = {
    -- Aimbot
    AimbotEnabled = false,
    AimbotKey = Enum.KeyCode.E,
    AimbotFOV = 200,
    AimbotSmoothness = 0.3,
    AimPart = "Head",
    TeamCheck = false,
    WallCheck = false,
    
    -- Silent Aim
    SilentAim = false,
    SilentFOV = 200,
    
    -- ESP
    ESPEnabled = false,
    ESPTeamCheck = false,
    ESPBox = true,
    ESPName = true,
    ESPHealth = true,
    ESPDistance = true,
    ESPTracer = false,
    ESPDistanceMax = 2000,
    
    -- Misc
    Speed = 16,
    JumpPower = 50,
    Fly = false,
    FlySpeed = 50,
    Noclip = false,
    GodMode = false,
    Fullbright = false,
    FPSBoost = false,
    AutoArrest = false,
    
    -- TP
    TPWalk = false,
    TPWalkSpeed = 1,
}

-- ============================================================
-- NETTOYAGE
-- ============================================================
local oldGui = LocalPlayer.PlayerGui:FindFirstChild("PrisonLifeGUI")
if oldGui then oldGui:Destroy() end

-- ============================================================
-- CRÉATION GUI
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PrisonLifeGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Colors = {
    Main = Color3.fromRGB(20, 20, 25),
    Frame = Color3.fromRGB(30, 30, 38),
    Frame2 = Color3.fromRGB(40, 40, 50),
    Accent = Color3.fromRGB(100, 180, 255),
    Green = Color3.fromRGB(60, 220, 100),
    Red = Color3.fromRGB(220, 60, 60),
    Text = Color3.fromRGB(230, 230, 230),
    Sub = Color3.fromRGB(160, 160, 170),
}

-- Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 20, 0, 20)
ToggleBtn.BackgroundColor3 = Colors.Accent
ToggleBtn.Text = "🔫"
ToggleBtn.TextSize = 24
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 12)

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 520, 0, 600)
Main.Position = UDim2.new(0.5, -260, 0.5, -300)
Main.BackgroundColor3 = Colors.Main
Main.BorderSizePixel = 0
Main.Visible = false
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Colors.Accent
stroke.Thickness = 2

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Colors.Accent
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔫 PRISON LIFE GUI"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -45, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- TabBar
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 40)
TabBar.Position = UDim2.new(0, 10, 0, 60)
TabBar.BackgroundColor3 = Colors.Frame
TabBar.BorderSizePixel = 0
TabBar.Parent = Main
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 8)
local tl = Instance.new("UIListLayout", TabBar)
tl.FillDirection = Enum.FillDirection.Horizontal
tl.Padding = UDim.new(0, 4)
tl.HorizontalAlignment = Enum.HorizontalAlignment.Center
tl.VerticalAlignment = Enum.VerticalAlignment.Center

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -20, 1, -115)
Content.Position = UDim2.new(0, 10, 0, 105)
Content.BackgroundColor3 = Colors.Frame
Content.BorderSizePixel = 0
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, 0, 1, 0)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 4
Scroll.ScrollBarImageColor3 = Colors.Accent
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Content
local pad = Instance.new("UIPadding", Scroll)
pad.PaddingTop = UDim.new(0, 6)
pad.PaddingLeft = UDim.new(0, 6)
pad.PaddingRight = UDim.new(0, 6)
pad.PaddingBottom = UDim.new(0, 6)

-- ============================================================
-- UI HELPERS
-- ============================================================
local Tabs = {}

local function CreateTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 92, 0, 30)
    btn.BackgroundColor3 = Colors.Frame2
    btn.TextColor3 = Colors.Sub
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Text = name
    btn.BorderSizePixel = 0
    btn.Parent = TabBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, 0, 0, 0)
    page.AutomaticSize = Enum.AutomaticSize.Y
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Scroll
    local pl = Instance.new("UIListLayout", page)
    pl.Padding = UDim.new(0, 5)
    
    Tabs[name] = {Button = btn, Page = page}
    
    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do
            t.Page.Visible = false
            t.Button.BackgroundColor3 = Colors.Frame2
            TweenService:Create(t.Button, TweenInfo.new(0.15), {TextColor3 = Colors.Sub}):Play()
        end
        page.Visible = true
        btn.BackgroundColor3 = Colors.Accent
        TweenService:Create(btn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
    end)
    return page
end

local function CreateToggle(parent, text, key, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -12, 0, 35)
    frame.BackgroundColor3 = Colors.Frame2
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -65, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Colors.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame
    
    local tgl = Instance.new("TextButton")
    tgl.Size = UDim2.new(0, 45, 0, 22)
    tgl.Position = UDim2.new(1, -57, 0.5, -11)
    tgl.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    tgl.Text = ""
    tgl.BorderSizePixel = 0
    tgl.Parent = frame
    Instance.new("UICorner", tgl).CornerRadius = UDim.new(0, 11)
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    knob.BorderSizePixel = 0
    knob.Parent = tgl
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 8)
    
    local state = Config[key] or false
    if state then
        tgl.BackgroundColor3 = Colors.Accent
        knob.Position = UDim2.new(1, -19, 0.5, -8)
    end
    
    tgl.MouseButton1Click:Connect(function()
        state = not state
        Config[key] = state
        if state then
            TweenService:Create(tgl, TweenInfo.new(0.15), {BackgroundColor3 = Colors.Accent}):Play()
            TweenService:Create(knob, TweenInfo.new(0.15), {Position = UDim2.new(1, -19, 0.5, -8)}):Play()
        else
            TweenService:Create(tgl, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(60,60,70)}):Play()
            TweenService:Create(knob, TweenInfo.new(0.15), {Position = UDim2.new(0, 3, 0.5, -8)}):Play()
        end
        if callback then callback(state) end
    end)
    return frame
end

local function CreateSlider(parent, text, min, max, default, key, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -12, 0, 55)
    frame.BackgroundColor3 = Colors.Frame2
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Position = UDim2.new(0, 10, 0, 5)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. default
    lbl.TextColor3 = Colors.Text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame
    
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 6)
    bar.Position = UDim2.new(0, 10, 0, 35)
    bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    bar.BorderSizePixel = 0
    bar.Parent = frame
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 3)
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Colors.Accent
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)
    
    local dragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max-min) * pos)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        lbl.Text = text .. ": " .. val
        Config[key] = val
        if callback then callback(val) end
    end
    
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    
    Config[key] = default
    return frame
end

local function CreateButton(parent, text, callback, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 35)
    btn.BackgroundColor3 = color or Colors.Accent
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function CreateLabel(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 0, 25)
    lbl.BackgroundColor3 = Colors.Frame2
    lbl.Text = text
    lbl.TextColor3 = Colors.Accent
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.BorderSizePixel = 0
    lbl.Parent = parent
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 6)
    return lbl
end

local function CreateTextBox(parent, placeholder, default, callback)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -12, 0, 32)
    box.BackgroundColor3 = Colors.Frame2
    box.TextColor3 = Colors.Text
    box.PlaceholderText = placeholder
    box.Text = default or ""
    box.Font = Enum.Font.Gotham
    box.TextSize = 13
    box.BorderSizePixel = 0
    box.Parent = parent
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    box.FocusLost:Connect(function()
        if callback then callback(box.Text) end
    end)
    return box
end

-- ============================================================
-- AIMBOT CORE
-- ============================================================
local function IsTeammate(player)
    return player.Team == LocalPlayer.Team
end

local function GetCharacter(player)
    if player == LocalPlayer then return nil end
    local char = player.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then return nil end
    return char
end

local function GetClosestTargetToScreen()
    local closest, dist = nil, Config.AimbotFOV
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if not Config.TeamCheck or not IsTeammate(player) then
                local char = GetCharacter(player)
                if char then
                    local part = char:FindFirstChild(Config.AimPart) or char:FindFirstChild("HumanoidRootPart")
                    if part then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                        if onScreen and screenPos.Z > 0 then
                            local mousePos = UserInputService:GetMouseLocation()
                            local d = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                            if d < dist then
                                closest, dist = part, d
                            end
                        end
                    end
                end
            end
        end
    end
    return closest
end

local function GetClosestTargetToCamera()
    local closest, dist = nil, math.huge
    local camPos = Camera.CFrame.Position
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if not Config.TeamCheck or not IsTeammate(player) then
                local char = GetCharacter(player)
                if char then
                    local part = char:FindFirstChild(Config.AimPart) or char:FindFirstChild("HumanoidRootPart")
                    if part then
                        local d = (part.Position - camPos).Magnitude
                        if d < dist then
                            closest, dist = part, d
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- Aimbot smooth
local aimTarget = nil
RunService.RenderStepped:Connect(function()
    if Config.AimbotEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = GetClosestTargetToScreen()
        if target then
            local camCF = Camera.CFrame
            local newCF = CFrame.new(camCF.Position, target.Position)
            Camera.CFrame = camCF:Lerp(newCF, Config.AimbotSmoothness)
        end
    end
end)

-- ============================================================
-- SILENT AIM
-- ============================================================
local oldNamecall
local mt = getrawmetatable(game)
setreadonly(mt, false)
oldNamecall = mt.__namecall
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if Config.SilentAim and method == "Fire" then
        local args = {...}
        local target = GetClosestTargetToCamera()
        if target then
            -- Modifie la direction du projectile
            if type(args[1]) == "CFrame" then
                args[1] = CFrame.new(args[1].Position, target.Position)
            end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)

-- ============================================================
-- ESP
-- ============================================================
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "ESPPlayers"
ESPFolder.Parent = ScreenGui

local ESPCache = {}

local function CreateESP(player)
    local esp = {}
    
    local highlight = Instance.new("Highlight")
    highlight.Name = player.Name
    highlight.FillColor = player.Team == LocalPlayer.Team and Colors.Green or Colors.Red
    highlight.FillTransparency = 0.6
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.OutlineTransparency = 0
    highlight.Parent = ESPFolder
    
    local bb = Instance.new("BillboardGui")
    bb.Name = "NameESP"
    bb.Size = UDim2.new(0, 200, 0, 50)
    bb.AlwaysOnTop = true
    bb.Parent = ESPFolder
    
    local nameLbl = Instance.new("TextLabel", bb)
    nameLbl.Size = UDim2.new(1, 0, 0, 20)
    nameLbl.Position = UDim2.new(0, 0, 0, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = player.Name
    nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLbl.TextStrokeTransparency = 0
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 13
    
    local healthLbl = Instance.new("TextLabel", bb)
    healthLbl.Size = UDim2.new(1, 0, 0, 15)
    healthLbl.Position = UDim2.new(0, 0, 0, 20)
    healthLbl.BackgroundTransparency = 1
    healthLbl.Text = "HP: 100"
    healthLbl.TextColor3 = Colors.Green
    healthLbl.TextStrokeTransparency = 0
    healthLbl.Font = Enum.Font.Gotham
    healthLbl.TextSize = 11
    
    local distLbl = Instance.new("TextLabel", bb)
    distLbl.Size = UDim2.new(1, 0, 0, 15)
    distLbl.Position = UDim2.new(0, 0, 0, 35)
    distLbl.BackgroundTransparency = 1
    distLbl.Text = "0m"
    distLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    distLbl.TextStrokeTransparency = 0
    distLbl.Font = Enum.Font.Gotham
    distLbl.TextSize = 10
    
    local tracer = Instance.new("LineHandleAdornment")
    tracer.Name = "Tracer"
    tracer.Thickness = 2
    tracer.Color3 = Color3.fromRGB(255, 80, 80)
    tracer.Adornee = nil
    tracer.AlwaysOnTop = true
    tracer.Length = 0
    tracer.Transparency = 1
    tracer.Parent = ESPFolder
    
    esp.Highlight = highlight
    esp.Billboard = bb
    esp.NameLabel = nameLbl
    esp.HealthLabel = healthLbl
    esp.DistLabel = distLbl
    esp.Tracer = tracer
    esp.Player = player
    
    return esp
end

local function UpdateESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local esp = ESPCache[player]
            if not esp then
                esp = CreateESP(player)
                ESPCache[player] = esp
            end
            
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            
            if Config.ESPEnabled and hrp and hum and hum.Health > 0 then
                if Config.ESPTeamCheck and IsTeammate(player) then
                    esp.Billboard.Enabled = false
                    esp.Highlight.Enabled = false
            
