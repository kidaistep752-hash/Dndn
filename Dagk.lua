local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")

-- 0. ПЛАВНОЕ ПРИВЕТСТВИЕ @AntiFreakXD
local IntroGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
IntroGui.DisplayOrder = 10000
local IntroLabel = Instance.new("TextLabel", IntroGui)
IntroLabel.Size = UDim2.new(1, 0, 0, 50)
IntroLabel.Position = UDim2.new(0, 0, 0.3, 0)
IntroLabel.BackgroundTransparency = 1
IntroLabel.Font = Enum.Font.SourceSansBold
IntroLabel.Text = "сделал @AntiFreakXD"
IntroLabel.TextColor3 = Color3.fromRGB(180, 70, 255)
IntroLabel.TextSize = 35
IntroLabel.TextTransparency = 1
local IntroStroke = Instance.new("UIStroke", IntroLabel)
IntroStroke.Color = Color3.fromRGB(0,0,0)
IntroStroke.Thickness = 2
IntroStroke.Transparency = 1

TweenService:Create(IntroLabel, TweenInfo.new(1), {TextTransparency = 0}):Play()
TweenService:Create(IntroStroke, TweenInfo.new(1), {Transparency = 0}):Play()
task.delay(3, function()
    TweenService:Create(IntroLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
    TweenService:Create(IntroStroke, TweenInfo.new(1), {Transparency = 1}):Play()
    task.wait(1) IntroGui:Destroy()
end)

if LocalPlayer.PlayerGui:FindFirstChild("DarkPremiumMenu") then LocalPlayer.PlayerGui.DarkPremiumMenu:Destroy() end

local ScreenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
ScreenGui.Name = "DarkPremiumMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 9999

-- КНОПКА С ИКОНКОЙ ШЕСТЕРЕНКИ ⚙
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ToggleBtn.Position = UDim2.new(0.85, 0, 0.15, 0)
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Text = "⚙"
ToggleBtn.TextColor3 = Color3.fromRGB(180, 70, 255)
ToggleBtn.TextSize = 28
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 25)
Instance.new("UIStroke", ToggleBtn).Color = Color3.fromRGB(180, 70, 255)

-- ГЛАВНОЕ ОКНО
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.Position = UDim2.new(0.3, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 260, 0, 310)
MainFrame.Active = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(40, 20, 60)
MainStroke.Thickness = 1.5

-- ВЫСТУП ДЛЯ ПЕРЕМЕЩЕНИЯ (СЛЕВА СВЕРХУ)
local DragHandle = Instance.new("Frame", MainFrame)
DragHandle.Name = "DragHandle"
DragHandle.Size = UDim2.new(0, 35, 0, 15)
DragHandle.Position = UDim2.new(0, -5, 0, -10)
DragHandle.BackgroundColor3 = Color3.fromRGB(180, 70, 255)
Instance.new("UICorner", DragHandle).CornerRadius = UDim.new(0, 4)
local DragStroke = Instance.new("UIStroke", DragHandle)
DragStroke.Color = Color3.fromRGB(255, 255, 255)
DragStroke.Thickness = 1

-- Логика перетаскивания за выступ
local mainDragging, mainDragInput, mainDragStart, mainStartPos
DragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        mainDragging = true; mainDragStart = input.Position; mainStartPos = MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then mainDragging = false end end)
    end
end)
DragHandle.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then mainDragInput = input end end)
UserInputService.InputChanged:Connect(function(input)
    if input == mainDragInput and mainDragging then
        local delta = input.Position - mainDragStart
        MainFrame.Position = UDim2.new(mainStartPos.X.Scale, mainStartPos.X.Offset + delta.X, mainStartPos.Y.Scale, mainStartPos.Y.Offset + delta.Y)
    end
end)

-- Перетаскивание круглой кнопки ⚙
local btnDragging, btnDragInput, btnDragStart, btnStartPos
ToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        btnDragging = true; btnDragStart = input.Position; btnStartPos = ToggleBtn.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then btnDragging = false end end)
    end
end)
ToggleBtn.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then btnDragInput = input end end)
UserInputService.InputChanged:Connect(function(input)
    if input == btnDragInput and btnDragging then
        local delta = input.Position - btnDragStart
        ToggleBtn.Position = UDim2.new(btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X, btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y)
    end
end)

ToggleBtn.Activated:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

local TopLine = Instance.new("Frame", MainFrame)
TopLine.Size = UDim2.new(1, 0, 0, 3)
TopLine.BackgroundColor3 = Color3.fromRGB(180, 70, 255)
TopLine.BorderSizePixel = 0

local NavFrame = Instance.new("Frame", MainFrame)
NavFrame.Size = UDim2.new(1, 0, 0, 35)
NavFrame.Position = UDim2.new(0, 0, 0, 5)
NavFrame.BackgroundTransparency = 1

local Tabs = {"Player", "Game", "Visual", "Other"}
local TabButtons, Pages = {}, {}

local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.Size = UDim2.new(1, -10, 1, -50)
ContentFrame.Position = UDim2.new(0, 5, 0, 45)
ContentFrame.BackgroundTransparency = 1

for i, tabName in ipairs(Tabs) do
    local TabBtn = Instance.new("TextButton", NavFrame)
    TabBtn.Size = UDim2.new(0.25, 0, 1, 0)
    TabBtn.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
    TabBtn.BackgroundTransparency = 1
    TabBtn.Font = Enum.Font.SourceSansBold
    TabBtn.Text = tabName
    TabBtn.TextSize = 14
    TabBtn.TextColor3 = i == 1 and Color3.fromRGB(180, 70, 255) or Color3.fromRGB(120, 120, 120)
    TabButtons[tabName] = TabBtn

    local Page = Instance.new("ScrollingFrame", ContentFrame)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.CanvasSize = UDim2.new(0, 0, 0, 500)
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Color3.fromRGB(180, 70, 255)
    Page.Visible = i == 1
    Pages[tabName] = Page

    local layout = Instance.new("UIListLayout", Page)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 6)

    TabBtn.Activated:Connect(function()
        for t, btn in pairs(TabButtons) do btn.TextColor3 = Color3.fromRGB(120, 120, 120); Pages[t].Visible = false end
        TabBtn.TextColor3 = Color3.fromRGB(180, 70, 255)
        Page.Visible = true
    end)
end

-- Переменные состояний для системных циклов
flyEnabled, godEnabled, spinEnabled, noclipEnabled, espEnabled, pursueEnabled, speedEnabled, clickerEnabled = false, false, false, false, false, false, false, false
flySpeed, walkSpeedVal, clickCPS, spinPower = 50, 16, 10, 1
espColor = Color3.fromRGB(255, 255, 255)
selectedTargetName, clickMode = "", "Инструмент"
clickX, clickY = 0, 0
originalPosition = nil

function createMobileButton(page, name, order, callback)
    local Btn = Instance.new("TextButton", page)
    Btn.Size = UDim2.new(1, -8, 0, 35)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Btn.Font = Enum.Font.SourceSansBold
    Btn.Text = name .. " : OFF"
    Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    Btn.TextSize = 14
    Btn.LayoutOrder = order
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    local bStroke = Instance.new("UIStroke", Btn)
    bStroke.Color = Color3.fromRGB(45, 45, 45)

    local enabled = false
    Btn.Activated:Connect(function()
        enabled = not enabled
        Btn.Text = name .. (enabled and " : ON" or " : OFF")
        Btn.BackgroundColor3 = enabled and Color3.fromRGB(45, 15, 75) or Color3.fromRGB(25, 25, 25)
        Btn.TextColor3 = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
        bStroke.Color = enabled and Color3.fromRGB(180, 70, 255) or Color3.fromRGB(45, 45, 45)
        callback(enabled)
    end)
    return Btn
end

function createDropdownSlider(page, name, order, defaultVal, maxVal, callback)
    local Container = Instance.new("Frame", page)
    Container.Size = UDim2.new(1, -8, 0, 35)
    Container.BackgroundTransparency = 1
    Container.ClipsDescendants = true
    Container.LayoutOrder = order

    local Header = Instance.new("Frame", Container)
    Header.Size = UDim2.new(1, 0, 0, 35)
    Header.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", Header).Color = Color3.fromRGB(45, 45, 45)

    local Arrow = Instance.new("TextButton", Header)
    Arrow.Size = UDim2.new(0, 30, 1, 0)
    Arrow.BackgroundTransparency = 1
    Arrow.Font = Enum.Font.SourceSansBold
    Arrow.Text = "▶"
    Arrow.TextColor3 = Color3.fromRGB(180, 70, 255)
    Arrow.TextSize = 14

    local MainBtn = Instance.new("TextButton", Header)
    MainBtn.Size = UDim2.new(1, -75, 1, 0)
    MainBtn.Position = UDim2.new(0, 30, 0, 0)
    MainBtn.BackgroundTransparency = 1
    MainBtn.Font = Enum.Font.SourceSansBold
    MainBtn.Text = name .. " : OFF"
    MainBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    MainBtn.TextSize = 14
    MainBtn.TextXAlignment = Enum.TextXAlignment.Left

    local ValueInput = Instance.new("TextBox", Header)
    ValueInput.Size = UDim2.new(0, 40, 0, 25)
    ValueInput.Position = UDim2.new(1, -45, 0, 5)
    ValueInput.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    ValueInput.Font = Enum.Font.SourceSansBold
    ValueInput.Text = tostring(defaultVal)
    ValueInput.TextColor3 = Color3.fromRGB(180, 70, 255)
    ValueInput.TextSize = 14
    Instance.new("UICorner", ValueInput).CornerRadius = UDim.new(0, 4)

    local DropPanel = Instance.new("Frame", Container)
    DropPanel.Size = UDim2.new(1, 0, 0, 40)
    DropPanel.Position = UDim2.new(0, 0, 0, 35)
    DropPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)

    local SliderBack = Instance.new("Frame", DropPanel)
    SliderBack.Size = UDim2.new(1, -20, 0, 6)
    SliderBack.Position = UDim2.new(0, 10, 0, 17)
    SliderBack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    SliderBack.BorderSizePixel = 0

    local SliderFill = Instance.new("Frame", SliderBack)
    SliderFill.Size = UDim2.new(defaultVal/maxVal, 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(180, 70, 255)
    SliderFill.BorderSizePixel = 0

    local isEnabled, isOpen = false, false
    
    local function updateValue(newVal)
        newVal = math.clamp(math.round(newVal), 1, maxVal)
        ValueInput.Text = tostring(newVal)
        SliderFill.Size = UDim2.new(newVal/maxVal, 0, 1, 0)
        callback(isEnabled, newVal)
    end

    Arrow.Activated:Connect(function()
        isOpen = not isOpen
        Arrow.Text = isOpen and "▼" or "▶"
        Container.Size = UDim2.new(1, -8, 0, isOpen and 75 or 35)
    end)

    MainBtn.Activated:Connect(function()
        isEnabled = not isEnabled
        MainBtn.Text = name .. (isEnabled and " : ON" or " : OFF")
        MainBtn.TextColor3 = isEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
        Header.BackgroundColor3 = isEnabled and Color3.fromRGB(45, 15, 75) or Color3.fromRGB(25, 25, 25)
        callback(isEnabled, tonumber(ValueInput.Text) or defaultVal)
    end)

    ValueInput.FocusLost:Connect(function() updateValue(tonumber(ValueInput.Text) or defaultVal) end)

    local dragging = false
    SliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            local pct = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
            updateValue(pct * maxVal)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local pct = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
            updateValue(pct * maxVal)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

local PlayerPage = Pages["Player"]

createMobileButton(PlayerPage, "Режим бога", 1, function(state) godEnabled = state end)

-- КРУТИЛКА С ТРЕМЯ РЕЖИМАМИ СКОРОСТИ
local SpinContainer = Instance.new("Frame", PlayerPage)
SpinContainer.Size = UDim2.new(1, -8, 0, 35)
SpinContainer.BackgroundTransparency = 1
SpinContainer.ClipsDescendants = true
SpinContainer.LayoutOrder = 2

local SHeader = Instance.new("Frame", SpinContainer)
SHeader.Size = UDim2.new(1, 0, 0, 35)
SHeader.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Instance.new("UICorner", SHeader).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", SHeader).Color = Color3.fromRGB(45, 45, 45)

local SArrow = Instance.new("TextButton", SHeader)
SArrow.Size = UDim2.new(0, 30, 1, 0)
SArrow.BackgroundTransparency = 1
SArrow.Font = Enum.Font.SourceSansBold
SArrow.Text = "▶"
SArrow.TextColor3 = Color3.fromRGB(180, 70, 255)
SArrow.TextSize = 14

local SMainBtn = Instance.new("TextButton", SHeader)
SMainBtn.Size = UDim2.new(1, -115, 1, 0)
SMainBtn.Position = UDim2.new(0, 30, 0, 0)
SMainBtn.BackgroundTransparency = 1
SMainBtn.Font = Enum.Font.SourceSansBold
SMainBtn.Text = "Крутилка : OFF"
SMainBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
SMainBtn.TextSize = 14
SMainBtn.TextXAlignment = Enum.TextXAlignment.Left

local SpeedLabel = Instance.new("TextButton", SHeader)
SpeedLabel.Size = UDim2.new(0, 75, 1, 0)
SpeedLabel.Position = UDim2.new(1, -80, 0, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Font = Enum.Font.SourceSansBold
SpeedLabel.Text = "Быстро"
SpeedLabel.TextColor3 = Color3.fromRGB(180, 70, 255)
SpeedLabel.TextSize = 13
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Right

local SDrop = Instance.new("Frame", SpinContainer)
SDrop.Size = UDim2.new(1, 0, 0, 30)
SDrop.Position = UDim2.new(0, 0, 0, 35)
SDrop.BackgroundTransparency = 1
Instance.new("UIListLayout", SDrop).FillDirection = Enum.FillDirection.Horizontal

local function updateSpin()
    local char = LocalPlayer.Character
    local torso = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
    if spinEnabled and torso and torso:FindFirstChild("PushSpin") then
        local spd = spinPower == 1 and 60 or (spinPower == 2 and 150 or 300)
        torso.PushSpin.AngularVelocity = Vector3.new(0, spd, 0)
    end
end

local function makeModeBtn(txt, pwr)
    local b = Instance.new("TextButton", SDrop)
    b.Size = UDim2.new(0.33, 0, 1, 0)
    b.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    b.Font = Enum.Font.SourceSansBold
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(180, 180, 180)
    b.TextSize = 11
    b.Activated:Connect(function()
        spinPower = pwr
        SpeedLabel.Text = txt
        updateSpin()
    end)
end
makeModeBtn("Быстро", 1)
makeModeBtn("Супер быстро", 2)
makeModeBtn("Мега быстро", 3)

local sOpen = false
SArrow.Activated:Connect(function()
    sOpen = not sOpen
    SArrow.Text = sOpen and "▼" or "▶"
    SpinContainer.Size = UDim2.new(1, -8, 0, sOpen and 65 or 35)
end)

SMainBtn.Activated:Connect(function()
    spinEnabled = not spinEnabled
    SMainBtn.Text = "Крутилка : " .. (spinEnabled and "ON" or "OFF")
    SMainBtn.TextColor3 = spinEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
    SHeader.BackgroundColor3 = spinEnabled and Color3.fromRGB(45, 15, 75) or Color3.fromRGB(25, 25, 25)
    
    local char = LocalPlayer.Character
    local torso = char and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
    if spinEnabled and torso then
        local sv = Instance.new("AngularVelocity", torso)
        sv.Name = "PushSpin"
        sv.MaxTorque = math.huge
        local att = Instance.new("Attachment", torso)
        att.Name = "PushAttach"
        sv.Attachment0 = att
        updateSpin()
    elseif torso then
        if torso:FindFirstChild("PushSpin") then torso.PushSpin:Destroy() end
        if torso:FindFirstChild("PushAttach") then torso.PushAttach:Destroy() end
    end
end)

createMobileButton(PlayerPage, "Ноуклип", 3, function(state) noclipEnabled = state end)

createDropdownSlider(PlayerPage, "Полет", 4, 50, 150, function(state, speed)
    flyEnabled = state; flySpeed = speed
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root or not hum then return end
    if flyEnabled then
        hum:ChangeState(Enum.HumanoidStateType.Physics)
        local bg = Instance.new("BodyGyro", root) bg.Name = "FlyGyro"
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        local bv = Instance.new("BodyVelocity", root) bv.Name = "FlyVelocity"
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
    else
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        if root:FindFirstChild("FlyGyro") then root.FlyGyro:Destroy() end
        if root:FindFirstChild("FlyVelocity") then root.FlyVelocity:Destroy() end
    end
end)

createDropdownSlider(PlayerPage, "Скорость игрока", 5, 16, 120, function(state, speed)
    speedEnabled = state; walkSpeedVal = speed
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum and not speedEnabled then hum.WalkSpeed = 16 end
end)

local tpBtn = Instance.new("TextButton", PlayerPage)
tpBtn.Size = UDim2.new(1, -8, 0, 35)
tpBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
tpBtn.Font = Enum.Font.SourceSansBold
tpBtn.Text = "ТП к ближайшему"
tpBtn.TextColor3 = Color3.fromRGB(180, 70, 255)
tpBtn.TextSize = 14
tpBtn.LayoutOrder = 6
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)
tpBtn.Activated:Connect(function()
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local closest, minDist = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (myRoot.Position - p.Character.HumanoidRootPart.Position).Magnitude
            if dist < minDist then minDist = dist; closest = p.Character.HumanoidRootPart end
        end
    end
    if closest then myRoot.CFrame = closest.CFrame + Vector3.new(0, 2, 0) end
end)
