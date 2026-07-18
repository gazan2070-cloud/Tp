-- good Executor Hub: High Jump, Invisibility, Teleport
-- Совместимость: Любой эксплойт (Synapse X, Krnl, etc.)
-- Автоинжект в игру. Не требует прав супер-админа, работает на клиенте.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "goodHub"
Gui.ResetOnSpawn = false
Gui.Parent = game.CoreGui or LocalPlayer:WaitForChild("PlayerGui")

-- Главная кнопка открытия/закрытия
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0, 10, 0.5, -25)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30,30,30)
ToggleButton.TextColor3 = Color3.new(1,1,1)
ToggleButton.Text = "GOOD"
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 14
ToggleButton.Parent = Gui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 400)
MainFrame.Position = UDim2.new(0, 70, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(40,40,40)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = Gui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,30)
Title.BackgroundColor3 = Color3.fromRGB(20,20,20)
Title.TextColor3 = Color3.fromRGB(0,255,100)
Title.Text = "good Hub"
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20
Title.Parent = MainFrame

-- Кнопки
local HighJumpButton = Instance.new("TextButton")
HighJumpButton.Size = UDim2.new(1, -20, 0, 40)
HighJumpButton.Position = UDim2.new(0,10,0,40)
HighJumpButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
HighJumpButton.TextColor3 = Color3.new(1,1,1)
HighJumpButton.Text = "Высокий прыжок: ВЫКЛ"
HighJumpButton.Font = Enum.Font.SourceSansBold
HighJumpButton.TextSize = 16
HighJumpButton.Parent = MainFrame

-- Слайдер высоты прыжка (появляется при включении)
local JumpSliderFrame = Instance.new("Frame")
JumpSliderFrame.Size = UDim2.new(1, -20, 0, 50)
JumpSliderFrame.Position = UDim2.new(0,10,0,90)
JumpSliderFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
JumpSliderFrame.Visible = false
JumpSliderFrame.Parent = MainFrame

local JumpSlider = Instance.new("TextBox")
JumpSlider.Size = UDim2.new(0,60,0,20)
JumpSlider.Position = UDim2.new(0,5,0,15)
JumpSlider.BackgroundColor3 = Color3.fromRGB(80,80,80)
JumpSlider.TextColor3 = Color3.new(1,1,1)
JumpSlider.Text = "100"
JumpSlider.Font = Enum.Font.SourceSans
JumpSlider.TextSize = 14
JumpSlider.Parent = JumpSliderFrame

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(1, -70, 0, 20)
SliderLabel.Position = UDim2.new(0,70,0,0)
SliderLabel.BackgroundTransparency = 1
SliderLabel.TextColor3 = Color3.new(1,1,1)
SliderLabel.Text = "Высота (50-300)"
SliderLabel.Font = Enum.Font.SourceSans
SliderLabel.TextSize = 14
SliderLabel.Parent = JumpSliderFrame

local ApplyJumpButton = Instance.new("TextButton")
ApplyJumpButton.Size = UDim2.new(1,0,0,25)
ApplyJumpButton.Position = UDim2.new(0,0,0,25)
ApplyJumpButton.BackgroundColor3 = Color3.fromRGB(0,150,100)
ApplyJumpButton.TextColor3 = Color3.new(1,1,1)
ApplyJumpButton.Text = "Применить"
ApplyJumpButton.Font = Enum.Font.SourceSansBold
ApplyJumpButton.TextSize = 14
ApplyJumpButton.Parent = JumpSliderFrame

local InvisButton = Instance.new("TextButton")
InvisButton.Size = UDim2.new(1, -20, 0, 40)
InvisButton.Position = UDim2.new(0,10,0,150)
InvisButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
InvisButton.TextColor3 = Color3.new(1,1,1)
InvisButton.Text = "Невидимость: ВЫКЛ"
InvisButton.Font = Enum.Font.SourceSansBold
InvisButton.TextSize = 16
InvisButton.Parent = MainFrame

local TeleportButton = Instance.new("TextButton")
TeleportButton.Size = UDim2.new(1, -20, 0, 40)
TeleportButton.Position = UDim2.new(0,10,0,200)
TeleportButton.BackgroundColor3 = Color3.fromRGB(60,60,60)
TeleportButton.TextColor3 = Color3.new(1,1,1)
TeleportButton.Text = "Телепорт: ВЫКЛ"
TeleportButton.Font = Enum.Font.SourceSansBold
TeleportButton.TextSize = 16
TeleportButton.Parent = MainFrame

-- Кнопка "Нажми для телепорта" (появляется при активации телепорта)
local TeleportReadyButton = Instance.new("TextButton")
TeleportReadyButton.Size = UDim2.new(1, -20, 0, 40)
TeleportReadyButton.Position = UDim2.new(0,10,0,250)
TeleportReadyButton.BackgroundColor3 = Color3.fromRGB(180,100,0)
TeleportReadyButton.TextColor3 = Color3.new(1,1,1)
TeleportReadyButton.Text = "Нажми, чтобы выбрать точку"
TeleportReadyButton.Font = Enum.Font.SourceSansBold
TeleportReadyButton.TextSize = 14
TeleportReadyButton.Visible = false
TeleportReadyButton.Parent = MainFrame

-- Состояния
local highJumpEnabled = false
local invisEnabled = false
local teleportEnabled = false
local teleportReady = false
local defaultJumpPower = 50

-- Функции
local function setInvisibility(state)
local char = LocalPlayer.Character
if not char then return end
local hrp = char:FindFirstChild("HumanoidRootPart")
if state then
-- Сохраняем позицию
local pos = hrp and hrp.CFrame
-- Телепорт за "корту" (далеко под карту) на миг
if hrp then
hrp.CFrame = CFrame.new(0, -500, 0)   -- глубоко под землю
end
wait(0.15)
-- Возвращаемся и делаем невидимкой
if pos and hrp then
hrp.CFrame = pos
end
-- Прозрачность всех частей
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") and part.Transparency < 1 then
part.Transparency = 1
end
if part:IsA("Decal") then
part.Transparency = 1
end
end
-- Отключаем коллизии и физику
if hrp then
hrp.Anchored = false
hrp.CanCollide = false
end
else
-- Возвращаем видимость
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") and part.Transparency > 0 then
part.Transparency = 0
end
if part:IsA("Decal") then
part.Transparency = 0
end
end
local hrp = char:FindFirstChild("HumanoidRootPart")
if hrp then
hrp.CanCollide = true
end
end
end

local function teleportCharacter(targetPos)
local char = LocalPlayer.Character
if not char or not char:FindFirstChild("HumanoidRootPart") then return end
char:MoveTo(targetPos.Position)
end

-- Логика High Jump
HighJumpButton.MouseButton1Click:Connect(function()
highJumpEnabled = not highJumpEnabled
if highJumpEnabled then
HighJumpButton.Text = "Высокий прыжок: ВКЛ"
JumpSliderFrame.Visible = true
-- Применить текущее значение слайдера
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
if hum then
local val = tonumber(JumpSlider.Text) or 100
val = math.clamp(val, 50, 300)
hum.JumpPower = val
end
else
HighJumpButton.Text = "Высокий прыжок: ВЫКЛ"
JumpSliderFrame.Visible = false
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
if hum then
hum.JumpPower = defaultJumpPower
end
end
end)

ApplyJumpButton.MouseButton1Click:Connect(function()
if not highJumpEnabled then return end
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
if hum then
local val = tonumber(JumpSlider.Text) or 100
val = math.clamp(val, 50, 300)
JumpSlider.Text = tostring(val)
hum.JumpPower = val
end
end)

-- Invisibility toggle
InvisButton.MouseButton1Click:Connect(function()
invisEnabled = not invisEnabled
if invisEnabled then
InvisButton.Text = "Невидимость: ВКЛ"
setInvisibility(true)
else
InvisButton.Text = "Невидимость: ВЫКЛ"
setInvisibility(false)
end
end)

-- Teleport toggle
TeleportButton.MouseButton1Click:Connect(function()
teleportEnabled = not teleportEnabled
if teleportEnabled then
TeleportButton.Text = "Телепорт: ВКЛ"
TeleportReadyButton.Visible = true
teleportReady = false
TeleportReadyButton.Text = "Нажми, чтобы выбрать точку"
else
TeleportButton.Text = "Телепорт: ВЫКЛ"
TeleportReadyButton.Visible = false
teleportReady = false
end
end)

-- Кнопка готовности к телепорту
TeleportReadyButton.MouseButton1Click:Connect(function()
if not teleportEnabled then return end
teleportReady = true
TeleportReadyButton.Text = "Нажми на ЭКРАН для телепорта"
-- Подсветим кнопку
TeleportReadyButton.BackgroundColor3 = Color3.fromRGB(0,200,0)
end)

-- Обработка тача на телефоне
UIS.TouchTapInWorld:Connect(function(pos, processed)
if processed then return end  -- не обрабатываем, если уже обработано GUI
if teleportEnabled and teleportReady then
-- Проверяем, что позиция не над GUI (упрощённо)
teleportCharacter(pos)
teleportReady = false
TeleportReadyButton.Text = "Нажми, чтобы выбрать точку"
TeleportReadyButton.BackgroundColor3 = Color3.fromRGB(180,100,0)
end
end)

-- Открытие/закрытие меню
ToggleButton.MouseButton1Click:Connect(function()
MainFrame.Visible = not MainFrame.Visible
end)

-- Защита от сброса при респавне
LocalPlayer.CharacterAdded:Connect(function(char)
wait(0.5)
if highJumpEnabled then
local hum = char:FindFirstChild("Humanoid")
if hum then
hum.JumpPower = tonumber(JumpSlider.Text) or 100
end
end
if invisEnabled then
setInvisibility(true)
end
end)

-- Инициализация дефолтного JumpPower
LocalPlayer.CharacterAdded:Wait()
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
if hum then
defaultJumpPower = hum.JumpPower
end

print("[good] Hub загружен. Приятного использования.")

```
