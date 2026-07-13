--// Servisleri Təhlükəsiz Çağırma
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")  -- Speed üçün əlavə edildi

local VirtualUser = nil
pcall(function() VirtualUser = game:GetService("VirtualUser") end)

local VirtualInputManager = nil
pcall(function() VirtualInputManager = game:GetService("VirtualInputManager") end)

--// GUI üçün Bloklanmayan Ən Təhlükəsiz Yeri Tapmaq
local parentGui = nil
if gethui then
    pcall(function() parentGui = gethui() end)
end
if not parentGui then
    pcall(function() parentGui = LocalPlayer:WaitForChild("PlayerGui", 5) end)
end
if not parentGui then
    pcall(function() parentGui = game:GetService("CoreGui") end)
end

--// ScreenGui Yaradılması
local gui = Instance.new("ScreenGui")
gui.Name = "AdemHub"
gui.ResetOnSpawn = false
gui.Parent = parentGui

--// Ana Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 260, 0, 520)  -- Speed üçün hündürlük artırıldı
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 1
MainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.Active = true
MainFrame.Parent = gui

--// Başlıq (AdemHub)
local Title = Instance.new("TextButton")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "AdemHub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 22
Title.AutoButtonColor = false
Title.ZIndex = 2
Title.Parent = MainFrame

--// X Düyməsi
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(0, 30, 1, 0)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.ZIndex = 3
CloseBtn.Parent = Title
CloseBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

--// K Düyməsi ilə Gizlət/Aç
UserInputService.InputBegan:Connect(function(input, gpe)
	if not gpe and input.KeyCode == Enum.KeyCode.K then
		MainFrame.Visible = not MainFrame.Visible
	end
end)

--// Sürükləmə Sistemi
local dragging = false
local dragStartPos = nil
local dragMouseStartPos = nil

Title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragMouseStartPos = input.Position
		dragStartPos = MainFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragMouseStartPos
		MainFrame.Position = UDim2.new(
			dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X,
			dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

------------------------------------------------------------------------
--// FUNKSİYA DÜYMƏLƏRİ
------------------------------------------------------------------------

--// Auto Click
local AutoClickBtn = Instance.new("TextButton")
AutoClickBtn.Size = UDim2.new(1, -20, 0, 40)
AutoClickBtn.Position = UDim2.new(0, 10, 0, 40)
AutoClickBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AutoClickBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoClickBtn.Text = "Auto Click: OFF"
AutoClickBtn.Font = Enum.Font.SourceSansBold
AutoClickBtn.TextSize = 20
AutoClickBtn.Parent = MainFrame

local autoClick = false
AutoClickBtn.MouseButton1Click:Connect(function()
	autoClick = not autoClick
	AutoClickBtn.Text = "Auto Click: " .. (autoClick and "ON" or "OFF")
end)

task.spawn(function()
	while task.wait(0) do
		if autoClick then
			local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
			if tool and tool.Activate then pcall(function() tool:Activate() end) end
		end
	end
end)

--// Open Buy GUI
local TPBuyBtn = Instance.new("TextButton")
TPBuyBtn.Size = UDim2.new(1, -20, 0, 40)
TPBuyBtn.Position = UDim2.new(0, 10, 0, 90)
TPBuyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TPBuyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TPBuyBtn.Text = "Open Buy GUI"
TPBuyBtn.Font = Enum.Font.SourceSansBold
TPBuyBtn.TextSize = 20
TPBuyBtn.Parent = MainFrame

TPBuyBtn.MouseButton1Click:Connect(function()
	local pgui = LocalPlayer:FindFirstChild("PlayerGui")
	if pgui and pgui:FindFirstChild("Main_Gui") and pgui.Main_Gui:FindFirstChild("UpgradeMenu_Frame") then
		pgui.Main_Gui.UpgradeMenu_Frame.Visible = true
	end
end)

--// Auto Sell
local AutoSellBtn = Instance.new("TextButton")
AutoSellBtn.Size = UDim2.new(1, -20, 0, 40)
AutoSellBtn.Position = UDim2.new(0, 10, 0, 140)
AutoSellBtn.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
AutoSellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoSellBtn.Text = "Auto Sell: OFF"
AutoSellBtn.Font = Enum.Font.SourceSansBold
AutoSellBtn.TextSize = 20
AutoSellBtn.Parent = MainFrame

local autoSell = false
AutoSellBtn.MouseButton1Click:Connect(function()
	autoSell = not autoSell
	AutoSellBtn.Text = "Auto Sell: " .. (autoSell and "ON" or "OFF")
end)

task.spawn(function()
	while task.wait(0.7) do
		if autoSell then
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local target = workspace:FindFirstChild("EffectStorage")
			if target and target:FindFirstChild("Mark01") and hrp then
				hrp.CFrame = hrp.CFrame + Vector3.new(0, 0, 30)
				task.wait(0.5)
				hrp.CFrame = target.Mark01.CFrame + Vector3.new(0, 5, 0)
			end
		end
	end
end)

--// Boss Area Teleporter
local BossBtn = Instance.new("TextButton")
BossBtn.Size = UDim2.new(1, -20, 0, 40)
BossBtn.Position = UDim2.new(0, 10, 0, 190)
BossBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
BossBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BossBtn.Text = "Boss Area Teleporter"
BossBtn.Font = Enum.Font.SourceSansBold
BossBtn.TextSize = 20
BossBtn.Parent = MainFrame

-- Boss Paneli
local BossFrame = Instance.new("Frame")
BossFrame.Size = UDim2.new(0, 260, 0, 350)
BossFrame.Position = UDim2.new(0.35, 0, 0.1, 0)
BossFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BossFrame.BorderSizePixel = 1
BossFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
BossFrame.Visible = false
BossFrame.Parent = gui

BossBtn.MouseButton1Click:Connect(function() BossFrame.Visible = not BossFrame.Visible end)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, 0, 1, 0)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 600)
Scroll.BackgroundTransparency = 1
Scroll.Parent = BossFrame

local BossIsland = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Boss_Island")
if BossIsland then
	for i = 1, 15 do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -10, 0, 30)
		btn.Position = UDim2.new(0, 5, 0, (i-1)*35)
		btn.Text = "Teleport to Area "..i
		btn.Parent = Scroll
		btn.MouseButton1Click:Connect(function() 
			local area = BossIsland:FindFirstChild(i < 10 and "Area0"..i or "Area"..tostring(i))
			if area then
				local floor = area:FindFirstChild((i == 4 and "Floor05") or (i == 5 and "Floor04") or ("Floor"..(i < 10 and "0"..i or i)))
				if floor then 
                    for _, obj in pairs(floor:GetDescendants()) do 
                        if obj:IsA("BasePart") then 
                            LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 5, 0) 
                            break 
                        end 
                    end 
                end 
			end
		end)
	end
end

--// Auto Kill Bosses
local AutoKillBossBtn = Instance.new("TextButton")
AutoKillBossBtn.Size = UDim2.new(1, -20, 0, 40)
AutoKillBossBtn.Position = UDim2.new(0, 10, 0, 240)
AutoKillBossBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
AutoKillBossBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoKillBossBtn.Text = "Auto Kill Bosses"
AutoKillBossBtn.Font = Enum.Font.SourceSansBold
AutoKillBossBtn.TextSize = 20
AutoKillBossBtn.Parent = MainFrame

local AutoKillBossPanel = Instance.new("ScrollingFrame")
AutoKillBossPanel.Size = UDim2.new(1, -20, 0, 110)
AutoKillBossPanel.Position = UDim2.new(0, 10, 0, 335)
AutoKillBossPanel.Visible = false
AutoKillBossPanel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
AutoKillBossPanel.Parent = MainFrame
AutoKillBossBtn.MouseButton1Click:Connect(function() AutoKillBossPanel.Visible = not AutoKillBossPanel.Visible end)

--// Bring Sell Part
local BringSellBtn = Instance.new("TextButton")
BringSellBtn.Size = UDim2.new(1, -20, 0, 40)
BringSellBtn.Position = UDim2.new(0, 10, 0, 290)
BringSellBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
BringSellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BringSellBtn.Text = "Bring Sell Part: OFF"
BringSellBtn.Font = Enum.Font.SourceSansBold
BringSellBtn.TextSize = 20
BringSellBtn.Parent = MainFrame

local bringSell = false
local originalCFrame = nil
BringSellBtn.MouseButton1Click:Connect(function()
	bringSell = not bringSell
	BringSellBtn.Text = "Bring Sell Part: " .. (bringSell and "ON" or "OFF")
	local detector = workspace:FindFirstChild("EffectStorage") and workspace.EffectStorage:FindFirstChild("Mark01") and workspace.EffectStorage.Mark01:FindFirstChild("Detector")
	if detector then 
        if originalCFrame == nil then originalCFrame = detector.CFrame end 
        if not bringSell then detector.CFrame = originalCFrame end 
    end
end)

task.spawn(function()
	while task.wait(2.5) do
		if bringSell then
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local detector = workspace:FindFirstChild("EffectStorage") and workspace.EffectStorage:FindFirstChild("Mark01") and workspace.EffectStorage.Mark01:FindFirstChild("Detector")
			if hrp and detector then detector.CFrame = hrp.CFrame + Vector3.new(0, 5, 0) end
		end
	end
end)

--// Fast Animations
local FastAnimBtn = Instance.new("TextButton")
FastAnimBtn.Size = UDim2.new(1, -20, 0, 40)
FastAnimBtn.Position = UDim2.new(0, 10, 0, 340)
FastAnimBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 90)
FastAnimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FastAnimBtn.Text = "Fast Animations: OFF"
FastAnimBtn.Font = Enum.Font.SourceSansBold
FastAnimBtn.TextSize = 20
FastAnimBtn.Parent = MainFrame

local fastAnim = false
FastAnimBtn.MouseButton1Click:Connect(function() 
    fastAnim = not fastAnim
    FastAnimBtn.Text = "Fast Animations: " .. (fastAnim and "ON" or "OFF")
end)

task.spawn(function()
    while task.wait(0) do
        if fastAnim then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                for _, track in pairs(hum:GetPlayingAnimationTracks()) do
                    if track.Speed ~= 2 then pcall(function() track:AdjustSpeed(2) end) end
                end
            end
        end
    end
end)

--// ANTI-AFK
local AntiAFKBtn = Instance.new("TextButton")
AntiAFKBtn.Size = UDim2.new(1, -20, 0, 30)
AntiAFKBtn.Position = UDim2.new(0, 10, 0, 380)
AntiAFKBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
AntiAFKBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AntiAFKBtn.Text = "Anti-AFK: OFF"
AntiAFKBtn.Font = Enum.Font.SourceSansBold
AntiAFKBtn.TextSize = 18
AntiAFKBtn.Parent = MainFrame

local antiAFK = false
AntiAFKBtn.MouseButton1Click:Connect(function()
    antiAFK = not antiAFK
    AntiAFKBtn.Text = "Anti-AFK: " .. (antiAFK and "ON" or "OFF")
end)

if VirtualUser then
    LocalPlayer.Idled:Connect(function()
        if antiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new(0,0))
            end)
        end
    end)
end

------------------------------------------------------------------------
--// 3 -> 1 SLOT SWAPPER
------------------------------------------------------------------------
local SlotSwapBtn = Instance.new("TextButton")
SlotSwapBtn.Size = UDim2.new(1, -20, 0, 35)
SlotSwapBtn.Position = UDim2.new(0, 10, 0, 415)
SlotSwapBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SlotSwapBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SlotSwapBtn.Text = "Slot Swap: OFF"
SlotSwapBtn.Font = Enum.Font.SourceSansBold
SlotSwapBtn.TextSize = 18
SlotSwapBtn.Parent = MainFrame

local slotSwap = false
SlotSwapBtn.MouseButton1Click:Connect(function()
    slotSwap = not slotSwap
    SlotSwapBtn.Text = "Slot Swap: " .. (slotSwap and "ON" or "OFF")
    if slotSwap then
        SlotSwapBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
    else
        SlotSwapBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end
end)

task.spawn(function()
    while true do
        if slotSwap then
            local character = LocalPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            
            if character and humanoid then
                if VirtualInputManager then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Three, false, game)
                        task.wait(0.01)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Three, false, game)
                    end)
                    
                    task.wait(0.02) 
                    
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                        task.wait(0.01)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                    end)
                else
                    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
                    if backpack then
                        local tools = {}
                        for _, item in ipairs(backpack:GetChildren()) do
                            if item:IsA("Tool") then table.insert(tools, item) end
                        end
                        for _, item in ipairs(character:GetChildren()) do
                            if item:IsA("Tool") then table.insert(tools, 1, item) end
                        end
                        
                        if tools[3] then pcall(function() humanoid:EquipTool(tools[3]) end) end
                        task.wait(0.05)
                        if tools[1] then pcall(function() humanoid:EquipTool(tools[1]) end) end
                    end
                end
            end
            task.wait(2)
        else
            task.wait(0.2)
        end
    end
end)

------------------------------------------------------------------------
--// SPEED CHANGER (Ən Sürətli Versiya)
------------------------------------------------------------------------
local SpeedFrame = Instance.new("Frame")
SpeedFrame.Name = "SpeedFrame"
SpeedFrame.Size = UDim2.new(1, -20, 0, 50)
SpeedFrame.Position = UDim2.new(0, 10, 0, 455)
SpeedFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SpeedFrame.BorderSizePixel = 1
SpeedFrame.BorderColor3 = Color3.fromRGB(80, 80, 80)
SpeedFrame.Parent = MainFrame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1, 0, 0, 20)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed Changer (1-1000)"
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Font = Enum.Font.SourceSansBold
SpeedLabel.TextSize = 16
SpeedLabel.Parent = SpeedFrame

local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0.48, 0, 0, 25)
SpeedBox.Position = UDim2.new(0, 0, 0, 22)
SpeedBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.Text = "100"
SpeedBox.Font = Enum.Font.SourceSans
SpeedBox.TextSize = 18
SpeedBox.ClearTextOnFocus = false
SpeedBox.Parent = SpeedFrame

local SpeedToggleBtn = Instance.new("TextButton")
SpeedToggleBtn.Size = UDim2.new(0.48, 0, 0, 25)
SpeedToggleBtn.Position = UDim2.new(0.52, 0, 0, 22)
SpeedToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SpeedToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedToggleBtn.Text = "Speed: OFF"
SpeedToggleBtn.Font = Enum.Font.SourceSansBold
SpeedToggleBtn.TextSize = 18
SpeedToggleBtn.Parent = SpeedFrame

local customSpeedEnabled = false
local currentSpeed = 100

local function applySpeed(humanoid)
    if humanoid and customSpeedEnabled then
        humanoid.WalkSpeed = currentSpeed
    end
end

SpeedBox.FocusLost:Connect(function()
    local num = tonumber(SpeedBox.Text)
    if num then
        currentSpeed = math.clamp(num, 1, 1000)
    end
    SpeedBox.Text = tostring(currentSpeed)
end)

SpeedToggleBtn.MouseButton1Click:Connect(function()
    customSpeedEnabled = not customSpeedEnabled
    SpeedToggleBtn.Text = "Speed: " .. (customSpeedEnabled and "ON" or "OFF")
    SpeedToggleBtn.BackgroundColor3 = customSpeedEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(30, 30, 30)
    
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then applySpeed(hum) end
end)

-- Çox sürətli Heartbeat loop
local heartbeatConn = RunService.Heartbeat:Connect(function()
    if customSpeedEnabled then
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = currentSpeed
            end
        end
    end
end)

-- Character respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.3)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum and customSpeedEnabled then
        hum.WalkSpeed = currentSpeed
    end
end)

-- GUI bağlananda təmizlə
gui.Destroying:Connect(function()
    if heartbeatConn then heartbeatConn:Disconnect() end
end)
