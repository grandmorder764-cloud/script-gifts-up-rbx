-- Gifts UP Auto-Opener (только Green Shop)
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- ===== НАСТРОЙКИ =====
local CASE_NAME = "Green Shop"   -- точное название кейса (можно изменить)
local CLICK_DELAY = 0.5          -- задержка между кликами (сек)
-- =====================

local active = false
local autoClickCoroutine = nil

-- Функция поиска кнопки открытия конкретного кейса
local function findGreenShopButton()
    for _, v in ipairs(player.PlayerGui:GetDescendants()) do
        if v:IsA("TextButton") or v:IsA("ImageButton") then
            local text = (v.Text or v.Name or ""):lower()
            if text:find(CASE_NAME:lower()) then
                if v.Visible and v.Active then
                    return v
                end
            end
        end
    end
    return nil
end

-- Создание GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoOpenerGUI"
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 360, 0, 220)
mainFrame.Position = UDim2.new(0.5, -180, 0.5, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 58, 47)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = mainFrame

-- Тень
local shadow = Instance.new("Frame")
shadow.Size = UDim2.new(1, 4, 1, 4)
shadow.Position = UDim2.new(0, -2, 0, -2)
shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadow.BackgroundTransparency = 0.6
shadow.BorderSizePixel = 0
shadow.ZIndex = 0
shadow.Parent = mainFrame
local shadowCorner = Instance.new("UICorner")
shadowCorner.CornerRadius = UDim.new(0, 18)
shadowCorner.Parent = shadow

local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, 0)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "AUTO-OPENER: GREEN SHOP"
title.TextColor3 = Color3.fromRGB(210, 235, 210)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = content

-- Кнопка старт/стоп
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0.5, 0, 0, 50)
toggleButton.Position = UDim2.new(0.25, 0, 0.6, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(52, 94, 65)
toggleButton.Text = "▶ СТАРТ"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.BorderSizePixel = 0
toggleButton.Parent = content

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 12)
btnCorner.Parent = toggleButton

-- Кнопка закрытия
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 32, 0, 32)
closeButton.Position = UDim2.new(1, -40, 0, 12)
closeButton.BackgroundColor3 = Color3.fromRGB(80, 50, 50)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.BorderSizePixel = 0
closeButton.Parent = content
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 16)
closeCorner.Parent = closeButton

-- Статус
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0, 30)
statusLabel.Position = UDim2.new(0, 0, 1, -45)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Остановлен"
statusLabel.TextColor3 = Color3.fromRGB(200, 220, 200)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = content

-- Декоративная линия
local line = Instance.new("Frame")
line.Size = UDim2.new(0.8, 0, 0, 2)
line.Position = UDim2.new(0.1, 0, 0.45, 0)
line.BackgroundColor3 = Color3.fromRGB(100, 150, 100)
line.BackgroundTransparency = 0.5
line.BorderSizePixel = 0
line.Parent = content
local lineCorner = Instance.new("UICorner")
lineCorner.CornerRadius = UDim.new(0, 1)
lineCorner.Parent = line

-- Цикл автокликера
local function autoClickLoop()
    while active and RunService.RenderStepped do
        local button = findGreenShopButton()
        if button then
            button:Click()
            statusLabel.Text = "✓ Открыт Green Shop"
            wait(CLICK_DELAY)
        else
            statusLabel.Text = "⚠ Кнопка Green Shop не найдена"
            wait(1)
        end
    end
    statusLabel.Text = "Остановлен"
end

-- Обработчик кнопки старт/стоп
local function toggleAuto()
    active = not active
    if active then
        toggleButton.Text = "⏸ СТОП"
        toggleButton.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
        statusLabel.Text = "Работает..."
        if autoClickCoroutine then
            coroutine.close(autoClickCoroutine)
        end
        autoClickCoroutine = coroutine.create(autoClickLoop)
        coroutine.resume(autoClickCoroutine)
    else
        toggleButton.Text = "▶ СТАРТ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(52, 94, 65)
        statusLabel.Text = "Остановлен"
        if autoClickCoroutine then
            coroutine.close(autoClickCoroutine)
            autoClickCoroutine = nil
        end
    end
end

toggleButton.MouseButton1Click:Connect(toggleAuto)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Анимация появления
mainFrame.BackgroundTransparency = 1
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
local appearTween = TweenService:Create(mainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 360, 0, 220),
    Position = UDim2.new(0.5, -180, 0.5, -110),
    BackgroundTransparency = 0.05
})
appearTween:Play()

-- Анимация наведения на кнопки
local function addHoverEffect(button, hoverColor, normalColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = hoverColor
        }):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = normalColor
        }):Play()
    end)
end

addHoverEffect(toggleButton, Color3.fromRGB(80, 130, 90), Color3.fromRGB(52, 94, 65))
addHoverEffect(closeButton, Color3.fromRGB(120, 70, 70), Color3.fromRGB(80, 50, 50))

-- Перетаскивание окна
local dragging = false
local dragStart
local startPos

mainFrame.InputBegan:Connect(function(input)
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

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

print("Скрипт загружен. Нажмите СТАРТ для автооткрытия кейсов Green Shop.")
