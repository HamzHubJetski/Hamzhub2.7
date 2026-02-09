-- HamzHub Blox Fruits v2.6.1
-- Floating UI + Full Fix | Mobile Safe

if not game:IsLoaded() then game.Loaded:Wait() end

-- SERVICES
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")
local RunS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer
repeat task.wait() until LP.Character
local Char = LP.Character
local HRP = Char:WaitForChild("HumanoidRootPart")
local Hum = Char:WaitForChild("Humanoid")

local CommF = RS:WaitForChild("Remotes"):WaitForChild("CommF_")
local function Safe(f) pcall(f) end

-- ================= FLAGS =================
local Flags = {
	AutoFarm=false,
	AutoBoss=false,
	AutoSpin=false,
	AutoStore=false,
	AutoTPFruit=false,
	AutoBuso=false
}

-- ================= UI =================
local Library = loadstring(game:HttpGet(
"https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

local Window = Library.CreateLib("HamzHub BF v2.6.1", "DarkTheme")

-- ===== FLOATING BUTTON =====
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "HamzFloating"

local Btn = Instance.new("TextButton", ScreenGui)
Btn.Size = UDim2.new(0,50,0,50)
Btn.Position = UDim2.new(0,20,0.5,0)
Btn.Text = "≡"
Btn.BackgroundColor3 = Color3.fromRGB(200,50,50)
Btn.TextScaled = true
Btn.Draggable = true
Btn.Active = true

local UIVisible = true
Btn.MouseButton1Click:Connect(function()
	UIVisible = not UIVisible
	for _,v in pairs(game.CoreGui:GetChildren()) do
		if v.Name:find("Kavo") then
			v.Enabled = UIVisible
		end
	end
end)

-- ================= HELPERS =================
local function EquipWeapon()
	for _,t in pairs(LP.Backpack:GetChildren()) do
		if t:IsA("Tool") then
			Hum:EquipTool(t)
			return true
		end
	end
	return false
end

local function Attack()
	VIM:SendMouseButtonEvent(0,0,0,true,game,1)
	VIM:SendMouseButtonEvent(0,0,0,false,game,1)
end

-- ================= AUTO FARM (SAFE) =================
task.spawn(function()
	while true do task.wait(0.3)
		if Flags.AutoFarm then
			Safe(function()
				for _,mob in pairs(workspace.Enemies:GetChildren()) do
					if mob:FindFirstChild("HumanoidRootPart")
					and mob:FindFirstChild("Humanoid")
					and mob.Humanoid.Health > 0 then

						EquipWeapon()

						repeat
							RunS.Heartbeat:Wait()
							HRP.CFrame =
								mob.HumanoidRootPart.CFrame * CFrame.new(0,6,6)
							Attack()
						until mob.Humanoid.Health <= 0 or not Flags.AutoFarm
					end
				end
			end)
		end
	end
end)

-- ================= AUTO BOSS =================
local BossList = {
	"Vice Admiral","Warden","Chief Warden",
	"Saber Expert","Thunder God",
	"Magma Admiral","Tide Keeper"
}

task.spawn(function()
	while true do task.wait(1)
		if Flags.AutoBoss then
			Safe(function()
				for _,mob in pairs(workspace.Enemies:GetChildren()) do
					if table.find(BossList,mob.Name)
					and mob:FindFirstChild("HumanoidRootPart")
					and mob.Humanoid.Health > 0 then

						EquipWeapon()
						repeat
							RunS.Heartbeat:Wait()
							HRP.CFrame =
								mob.HumanoidRootPart.CFrame * CFrame.new(0,8,8)
							Attack()
						until mob.Humanoid.Health <= 0 or not Flags.AutoBoss
					end
				end
			end)
		end
	end
end)

-- ================= AUTO SPIN FRUIT (FIX) =================
task.spawn(function()
	while true do task.wait(90)
		if Flags.AutoSpin then
			Safe(function()
				CommF:InvokeServer("Cousin","Buy")
			end)
		end
	end
end)

-- ================= AUTO STORE FRUIT =================
task.spawn(function()
	while true do task.wait(5)
		if Flags.AutoStore then
			Safe(function()
				for _,t in pairs(LP.Backpack:GetChildren()) do
					if t:IsA("Tool") and t.Name:find("Fruit") then
						CommF:InvokeServer("StoreFruit",t.Name)
					end
				end
			end)
		end
	end
end)

-- ================= AUTO TP FRUIT (FIX PATH) =================
task.spawn(function()
	while true do task.wait(2)
		if Flags.AutoTPFruit then
			Safe(function()
				if workspace:FindFirstChild("Fruits") then
					for _,f in pairs(workspace.Fruits:GetChildren()) do
						if f:FindFirstChild("Handle") then
							HRP.CFrame = f.Handle.CFrame
						end
					end
				end
			end)
		end
	end
end)

-- ================= AUTO BUSO =================
task.spawn(function()
	while true do task.wait(10)
		if Flags.AutoBuso then
			Safe(function()
				CommF:InvokeServer("Buso")
			end)
		end
	end
end)

-- ================= UI TOGGLES =================
local FarmTab = Window:NewTab("Farm")
local FarmSec = FarmTab:NewSection("Main")
FarmSec:NewToggle("Auto Farm (Safe)", "", function(v) Flags.AutoFarm=v end)
FarmSec:NewToggle("Auto Boss", "", function(v) Flags.AutoBoss=v end)
FarmSec:NewToggle("Auto Buso", "", function(v) Flags.AutoBuso=v end)

local FruitTab = Window:NewTab("Fruit")
local FruitSec = FruitTab:NewSection("Fruit")
FruitSec:NewToggle("Auto Spin Fruit", "", function(v) Flags.AutoSpin=v end)
FruitSec:NewToggle("Auto Store Fruit", "", function(v) Flags.AutoStore=v end)
FruitSec:NewToggle("Auto TP Fruit", "", function(v) Flags.AutoTPFruit=v end)

print("HamzHub v2.6.1 Loaded | FULL FIX")
