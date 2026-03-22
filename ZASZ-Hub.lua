if getgenv().ZASZ_LOADED then return end
getgenv().ZASZ_LOADED = true
-- ZASZ HUB V17 HYBRID SYSTEM

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- 🌐 GAME DETECTION
local PlaceId = game.PlaceId

-- 📦 SUPPORTED GAMES
local GameScripts = {
	[2753915549] = "https://yourlink/bloxfruit.lua",
	[4442272183] = "https://yourlink/arsenal.lua"
}

-- 🔄 LOAD GAME-SPECIFIC SCRIPT
if GameScripts[PlaceId] then
	pcall(function()
		loadstring(game:HttpGet(GameScripts[PlaceId]))()
	end)
end

-- 🧠 UNIVERSAL SETTINGS
local S = {
	Fly=false,
	Speed=false,
	Jump=false,
	ESP=false,
	Aim=false
}

-- SAFE WRAPPER
local function safe(f) pcall(f) end

-- 🧊 GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,320,0,260)
main.Position = UDim2.new(0.3,0,0.3,0)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.Active=true main.Draggable=true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,30)
title.Text = "ZASZ HUB V17 HYBRID"
title.TextColor3 = Color3.fromRGB(255,255,0)
title.BackgroundTransparency = 1

local function Btn(txt,y,cb)
	local b=Instance.new("TextButton",main)
	b.Size=UDim2.new(1,-20,0,30)
	b.Position=UDim2.new(0,10,0,y)
	b.Text=txt
	b.BackgroundColor3=Color3.fromRGB(40,40,40)
	b.TextColor3=Color3.fromRGB(255,255,255)
	b.MouseButton1Click:Connect(cb)
end

Btn("Fly",40,function() S.Fly=not S.Fly end)
Btn("Speed",80,function() S.Speed=not S.Speed end)
Btn("Jump",120,function() S.Jump=not S.Jump end)
Btn("ESP",160,function() S.ESP=not S.ESP end)
Btn("Aim",200,function() S.Aim=not S.Aim end)

-- ⚡ SYSTEM LOOP
local bv

RunService.RenderStepped:Connect(function()
	local char = LP.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then return end

	-- ✈️ FLY
	if S.Fly then
		safe(function()
			if not bv then
				bv = Instance.new("BodyVelocity", hrp)
				bv.MaxForce = Vector3.new(1,1,1)*999999
			end
			bv.Velocity = Camera.CFrame.LookVector * 70
		end)
	else
		if bv then bv:Destroy() bv=nil end
	end

	-- 🧍 SPEED / JUMP
	safe(function()
		hum.WalkSpeed = S.Speed and 80 or 16
		hum.JumpPower = S.Jump and 80 or 50
	end)

	-- 👁️ ESP
	if S.ESP then
		safe(function()
			for _,p in pairs(Players:GetPlayers()) do
				if p~=LP and p.Character and not p.Character:FindFirstChild("HYB_ESP") then
					local h = Instance.new("Highlight", p.Character)
					h.Name = "HYB_ESP"
					h.FillColor = Color3.fromRGB(255,0,0)
				end
			end
		end)
	end

	-- 🎯 AIM (simple universal)
	if S.Aim then
		safe(function()
			for _,p in pairs(Players:GetPlayers()) do
				if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					Camera.CFrame = Camera.CFrame:Lerp(
						CFrame.new(Camera.CFrame.Position, p.Character.HumanoidRootPart.Position),
						0.05
					)
					break
				end
			end
		end)
	end
end)
