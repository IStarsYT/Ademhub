--// Servisler
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser") -- ƏLAVƏ OLUNDU

--// GUI Oluştur
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "AdemHub"
gui.ResetOnSpawn = false

--// Ana Frame
local MainFrame = Instance.new("Frame", gui)
MainFrame.Size = UDim2.new(0, 260, 0, 420)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 1
MainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.Active = true

--// Başlık (AdemHub)
local Title = Instance.new("TextButton", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "AdemHub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 22
Title.AutoButtonColor = false
Title.ZIndex = 2

--// X Düyməsi (Silmək üçün)
local CloseBtn = Instance.new("TextButton", Title)
CloseBtn.Size = UDim2.new(0, 30, 1, 0)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

--// K Düyməsi (Gizlətmək üçün)
UserInputService.InputBegan:Connect(function(input, gpe)
	if not gpe and input.KeyCode == Enum.KeyCode.K then
		MainFrame.Visible = not MainFrame.Visible
	end
end)

--// Sürüklenebilirlik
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

--// KODUN QALAN HİSSƏSİ (Orijinal funksiyalar)
local buttonsToToggle = {}

--// Auto Click
local AutoClickBtn = Instance.new("TextButton", MainFrame)
AutoClickBtn.Size = UDim2.new(1, -20, 0, 40)
AutoClickBtn.Position = UDim2.new(0, 10, 0, 40)
AutoClickBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AutoClickBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoClickBtn.Text = "Auto Click: OFF"
AutoClickBtn.Font = Enum.Font.SourceSansBold
AutoClickBtn.TextSize = 20
table.insert(buttonsToToggle, AutoClickBtn)

local autoClick = false
AutoClickBtn.MouseButton1Click:Connect(function()
	autoClick = not autoClick
	AutoClickBtn.Text = "Auto Click: " .. (autoClick and "ON" or "OFF")
end)

task.spawn(function()
	while true do
		task.wait(0)
		if autoClick then
			local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
			if tool and tool.Activate then pcall(function() tool:Activate() end) end
		end
	end
end)

--// Open Buy GUI
local TPBuyBtn = Instance.new("TextButton", MainFrame)
TPBuyBtn.Size = UDim2.new(1, -20, 0, 40)
TPBuyBtn.Position = UDim2.new(0, 10, 0, 90)
TPBuyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TPBuyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TPBuyBtn.Text = "Open Buy GUI"
TPBuyBtn.Font = Enum.Font.SourceSansBold
TPBuyBtn.TextSize = 20
table.insert(buttonsToToggle, TPBuyBtn)

TPBuyBtn.MouseButton1Click:Connect(function()
	local gui = LocalPlayer:FindFirstChild("PlayerGui")
	if gui and gui:FindFirstChild("Main_Gui") and gui.Main_Gui:FindFirstChild("UpgradeMenu_Frame") then
		gui.Main_Gui.UpgradeMenu_Frame.Visible = true
	end
end)

--// Auto Sell
local AutoSellBtn = Instance.new("TextButton", MainFrame)
AutoSellBtn.Size = UDim2.new(1, -20, 0, 40)
AutoSellBtn.Position = UDim2.new(0, 10, 0, 140)
AutoSellBtn.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
AutoSellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoSellBtn.Text = "Auto Sell: OFF"
AutoSellBtn.Font = Enum.Font.SourceSansBold
AutoSellBtn.TextSize = 20
table.insert(buttonsToToggle, AutoSellBtn)

local autoSell = false
AutoSellBtn.MouseButton1Click:Connect(function()
	autoSell = not autoSell
	AutoSellBtn.Text = "Auto Sell: " .. (autoSell and "ON" or "OFF")
end)

task.spawn(function()
	while true do
		task.wait(0.7)
		if autoSell then
			local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
			local hrp = char:FindFirstChild("HumanoidRootPart")
			local target = workspace:FindFirstChild("EffectStorage")
			if target and target:FindFirstChild("Mark01") and hrp then
				hrp.CFrame = hrp.CFrame + Vector3.new(0, 0, 30)
				task.wait(0.5)
				hrp.CFrame = target.Mark01.CFrame + Vector3.new(0, 5, 0)
			end
		end
	end
end)

--// Bring Sell Part
local BringSellBtn = Instance.new("TextButton", MainFrame)
BringSellBtn.Size = UDim2.new(1, -20, 0, 40)
BringSellBtn.Position = UDim2.new(0, 10, 0, 290)
BringSellBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
BringSellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BringSellBtn.Text = "Bring Sell Part: OFF"
BringSellBtn.Font = Enum.Font.SourceSansBold
BringSellBtn.TextSize = 20
table.insert(buttonsToToggle, BringSellBtn)

local bringSell = false
local originalCFrame = nil
BringSellBtn.MouseButton1Click:Connect(function()
	bringSell = not bringSell
	BringSellBtn.Text = "Bring Sell Part: " .. (bringSell and "ON" or "OFF")
	local detector = workspace:FindFirstChild("EffectStorage") and workspace.EffectStorage:FindFirstChild("Mark01") and workspace.EffectStorage.Mark01:FindFirstChild("Detector")
	if detector then if originalCFrame == nil then originalCFrame = detector.CFrame end if not bringSell then detector.CFrame = originalCFrame end end
end)

task.spawn(function()
	while true do
		task.wait(2.5)
		if bringSell then
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local detector = workspace:FindFirstChild("EffectStorage") and workspace.EffectStorage:FindFirstChild("Mark01") and workspace.EffectStorage.Mark01:FindFirstChild("Detector")
			if hrp and detector then detector.CFrame = hrp.CFrame + Vector3.new(0, 5, 0) end
		end
	end
end)

--// Boss Area Teleporter
local BossBtn = Instance.new("TextButton", MainFrame)
BossBtn.Size = UDim2.new(1, -20, 0, 40)
BossBtn.Position = UDim2.new(0, 10, 0, 190)
BossBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
BossBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BossBtn.Text = "Boss Area Teleporter"
BossBtn.Font = Enum.Font.SourceSansBold
BossBtn.TextSize = 20
table.insert(buttonsToToggle, BossBtn)

--// Boss Paneli (Qara)
local BossFrame = Instance.new("Frame", gui)
BossFrame.Size = UDim2.new(0, 260, 0, 350)
BossFrame.Position = UDim2.new(0.35, 0, 0.1, 0)
BossFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BossFrame.Visible = false
BossBtn.MouseButton1Click:Connect(function() BossFrame.Visible = not BossFrame.Visible end)

local Scroll = Instance.new("ScrollingFrame", BossFrame)
Scroll.Size = UDim2.new(1, 0, 1, 0)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 600)
Scroll.BackgroundTransparency = 1

local BossIsland = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Boss_Island")
if BossIsland then
	for i = 1, 15 do
		local btn = Instance.new("TextButton", Scroll)
		btn.Size = UDim2.new(1, -10, 0, 30)
		btn.Position = UDim2.new(0, 5, 0, (i-1)*35)
		btn.Text = "Teleport to Area "..i
		btn.MouseButton1Click:Connect(function() 
			-- Sənin orijinal teleport kodun
			local area = BossIsland:FindFirstChild(i < 10 and "Area0"..i or "Area"..tostring(i))
			if area then
				local floor = area:FindFirstChild((i == 4 and "Floor05") or (i == 5 and "Floor04") or ("Floor"..(i < 10 and "0"..i or i)))
				if floor then for _, obj in pairs(floor:GetDescendants()) do if obj:IsA("BasePart") then LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 5, 0) break end end end
			end
		end)
	end
end

--// Fast Animations
local FastAnimBtn = Instance.new("TextButton", MainFrame)
FastAnimBtn.Size = UDim2.new(1, -20, 0, 40)
FastAnimBtn.Position = UDim2.new(0, 10, 0, 340)
FastAnimBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 90)
FastAnimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FastAnimBtn.Text = "Fast Animations: OFF"
FastAnimBtn.Font = Enum.Font.SourceSansBold
FastAnimBtn.TextSize = 20
table.insert(buttonsToToggle, FastAnimBtn)

local fastAnim = false
FastAnimBtn.MouseButton1Click:Connect(function() 
    fastAnim = not fastAnim
    FastAnimBtn.Text = "Fast Animations: " .. (fastAnim and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        task.wait(0)
        if fastAnim then
            local char = LocalPlayer.Character
            if char then
                for _, track in pairs(char:FindFirstChildOfClass("Humanoid"):GetPlayingAnimationTracks()) do
                    if track.Speed ~= 2 then pcall(function() track:AdjustSpeed(2) end) end
                end
            end
        end
    end
end)

--// Auto Kill Bosses
local AutoKillBossBtn = Instance.new("TextButton", MainFrame)
AutoKillBossBtn.Size = UDim2.new(1, -20, 0, 40)
AutoKillBossBtn.Position = UDim2.new(0, 10, 0, 240)
AutoKillBossBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
AutoKillBossBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoKillBossBtn.Text = "Auto Kill Bosses"
table.insert(buttonsToToggle, AutoKillBossBtn)

local AutoKillBossPanel = Instance.new("ScrollingFrame", MainFrame)
AutoKillBossPanel.Size = UDim2.new(1, -20, 0, 110)
AutoKillBossPanel.Position = UDim2.new(0, 10, 0, 335)
AutoKillBossPanel.Visible = false
AutoKillBossPanel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
AutoKillBossBtn.MouseButton1Click:Connect(function() AutoKillBossPanel.Visible = not AutoKillBossPanel.Visible end)

--// ANTI-AFK ƏLAVƏSİ (Sənin koduna toxunulmadan)
local AntiAFKBtn = Instance.new("TextButton", MainFrame)
AntiAFKBtn.Size = UDim2.new(1, -20, 0, 30)
AntiAFKBtn.Position = UDim2.new(0, 10, 0, 380)
AntiAFKBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
AntiAFKBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AntiAFKBtn.Text = "Anti-AFK: OFF"
AntiAFKBtn.Font = Enum.Font.SourceSansBold
AntiAFKBtn.TextSize = 18
local antiAFK = false
AntiAFKBtn.MouseButton1Click:Connect(function()
    antiAFK = not antiAFK
    AntiAFKBtn.Text = "Anti-AFK: " .. (antiAFK and "ON" or "OFF")
end)

LocalPlayer.Idled:Connect(function()
    if antiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0,0))
    end
end)
