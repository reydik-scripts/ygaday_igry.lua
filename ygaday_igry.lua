-- Guess My Game: Instant Reveal (ESP for Game Icon & Name)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Защита от дублей меню
if game:GetService("CoreGui"):FindFirstChild("GuessRevealGui") then
    game:GetService("CoreGui"):FindFirstChild("GuessRevealGui"):Destroy()
end

-- Создание меню
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GuessRevealGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 100)
MainFrame.Position = UDim2.new(0, 20, 0.5, -50) 
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "Guess My Game: Reveal"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

local btnToggle = Instance.new("TextButton")
btnToggle.Size = UDim2.new(1, -20, 0, 35)
btnToggle.Position = UDim2.new(0, 10, 0, 35)
btnToggle.BackgroundColor3 = Color3.fromRGB(50, 150, 50) 
btnToggle.Text = "Показать игру [ВКЛ]"
btnToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
btnToggle.Font = Enum.Font.GothamBold
btnToggle.TextSize = 12
btnToggle.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = btnToggle

-- Функция включения видимости
local isRevealed = false
local connections = {}

local function revealAll()
    isRevealed = true
    btnToggle.Text = "Скрыть игру [ВЫКЛ]"
    btnToggle.BackgroundColor3 = Color3.fromRGB(150, 50, 50)

    -- Проходимся по всем объектам в игре и ищем скрытые картинки и текст
    for _, obj in ipairs(game:GetDescendants()) do
        if obj:IsA("ImageLabel") and obj.Name == "CharacterImage" then
            obj.Visible = true
        elseif obj:IsA("TextLabel") and (string.find(string.lower(obj.Name), "name") or string.find(string.lower(obj.Name), "game")) then
            -- Делаем видимыми текстовые поля, которые могут содержать название игры
            obj.Visible = true
            obj.TextTransparency = 0
        end
    end
end

local function hideAll()
    isRevealed = false
    btnToggle.Text = "Показать игру [ВКЛ]"
    btnToggle.BackgroundColor3 = Color3.fromRGB(50, 150, 50)

    -- Возвращаем всё как было (на всякий случай)
    for _, obj in ipairs(game:GetDescendants()) do
        if obj:IsA("ImageLabel") and obj.Name == "CharacterImage" then
            -- Не трогаем, если игра сама их показывает
        elseif obj:IsA("TextLabel") and (string.find(string.lower(obj.Name), "name") or string.find(string.lower(obj.Name), "game")) then
            -- Тоже не трогаем, чтобы не сломать интерфейс
        end
    end
end

-- Обработчик кнопки
btnToggle.MouseButton1Click:Connect(function()
    if not isRevealed then
        revealAll()
    else
        hideAll()
    end
end)

-- Автоматическое обновление (если появятся новые скрытые элементы в следующем раунде)
game.DescendantAdded:Connect(function(obj)
    if isRevealed then
        if obj:IsA("ImageLabel") and obj.Name == "CharacterImage" then
            obj.Visible = true
        elseif obj:IsA("TextLabel") and (string.find(string.lower(obj.Name), "name") or string.find(string.lower(obj.Name), "game")) then
            obj.Visible = true
            obj.TextTransparency = 0
        end
    end
end)

-- Инициализация при запуске
revealAll()