local remote = game:GetService("ReplicatedStorage"):WaitForChild("GUIControl")
local Library = game:GetService("ReplicatedStorage"):WaitForChild("PetLibrary")
local PetFinished = game:GetService("ReplicatedStorage"):WaitForChild("EggFinished")

local Player = game:GetService("Players").LocalPlayer
local tweenService = game:GetService("TweenService")

local image = script.Parent.HatchingFrame.Legendary
local Flash = script.Parent.HatchingFrame.Flash
local LightningFrame = script.Parent.HatchingFrame.Lightning
local SniperFrame = script.Parent.HatchingFrame.Sniper
local ExplosionFrame = script.Parent.HatchingFrame.Explosion
local PetName = script.Parent.HatchingFrame.PetName
local PetRarity = script.Parent.HatchingFrame.Rarity

local colorTable = {
		Common = Color3.fromRGB(255,255,255),
		Uncommon = Color3.fromRGB(255, 255, 105),
		Rare = Color3.fromRGB(21, 64, 255),
		Epic = Color3.fromRGB(197, 21, 255),
		Legendary = Color3.fromRGB(255, 129, 26)
		}


local SoundService = game:GetService("SoundService")
local GUI = script.Parent.HatchingFrame

local tweenInfo = TweenInfo.new(
	10,
	Enum.EasingStyle.Linear,
	Enum.EasingDirection.Out,
	0,
	false,
	0)

local tweenInfo2 = TweenInfo.new(
	.2,
	Enum.EasingStyle.Linear,
	Enum.EasingDirection.Out,
	0,
	false,
	0)

local goal = {Rotation = 360}

local tween = tweenService:Create(image, tweenInfo, goal)

local function explode()
	SoundService.PetShot:Play()
	
	local goal = {Size = UDim2.new(.8,0,1,0)}
	local tweenInfo = TweenInfo.new(
		.1,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out,
		0,
		false,
		0)
	
	local tween = tweenService:Create(ExplosionFrame, tweenInfo, goal)
	tween:Play()
end

local function Sniper(x)
	local goal = {Position = x}
	local tweenInfo = TweenInfo.new(
		1,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out,
		0,
		false,
		0)
	
	local tween = tweenService:Create(SniperFrame, tweenInfo, goal)
	tween:Play()
end

local function flash(x)
	local tween2 = tweenService:Create(Flash, tweenInfo2, {BackgroundTransparency = x})
	tween2:Play()
end

local function CloneTween()
	local Star = game:GetService("ReplicatedStorage").Bullet:Clone()
	Star.Position = UDim2.new(math.random(2,8)/10,0,math.random(-10,-1)/10,0)
	Star.Rotation = math.random(0,360)
	Star.Parent = script.Parent.HatchingFrame.BulletDump


	local goal = {Position = UDim2.new(Star.Position.X.Scale + math.random(-3,3)/10,0,1.2,0)}
	local tweenInfo = TweenInfo.new(
		2,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out,
		0,
		false,
		0)
	
	local tweenInfo2 = TweenInfo.new(
		1,
		Enum.EasingStyle.Linear,
		Enum.EasingDirection.In,
		-1,
		false,
		0)
	
	local spintween = tweenService:Create(Star, tweenInfo2, {Rotation = Star.Rotation + 360})
	local tween = tweenService:Create(Star, tweenInfo, goal)
	tween:Play()
	spintween:Play()
end

local function Curve(GUI, x)
	local function Spin(GUI)
		GUI.Rotation = math.random(0,360)
		
		local tweenInfo2 = TweenInfo.new(
			.5,
			Enum.EasingStyle.Linear,
			Enum.EasingDirection.In,
			-1,
			false,
			0)
		
		local spintween = tweenService:Create(GUI, tweenInfo2, {Rotation = GUI.Rotation + 360})
		spintween:Play()
	end

	local p0 = UDim2.new(0.482, 0,0.35, 0)
	local p1
	local p2
	
	if x > 0 then
		 p1 = UDim2.new(0.482, 0,0.458, 0) + UDim2.new(x,0,math.random(-1000,400)/1000,0)
		 p2 = p1 + UDim2.new(.1,0,1.3,0)
	else
		 p1 = UDim2.new(0.482, 0,0.458, 0) + UDim2.new(x,0,math.random(-1000,400)/1000,0)
		 p2 = p1 + UDim2.new(-.1,0,1.3,0)
	end
	
	Spin(GUI)
	
	for t = 0, 1, 0.02 do
	    local mid1 = p0:Lerp(p1, t)
	    local mid2 = p1:Lerp(p2, t)
	    local point = mid1:Lerp(mid2, t)
	   	GUI.Position = (point)
	    wait()
	end
	
	GUI:Destroy()
end

local function bulletSpray()
	for i = 1,50 do
		local GUI = game:GetService("ReplicatedStorage").Bullet:Clone()
		GUI.Position = UDim2.new(0.482, 0,0.35, 0)
		GUI.Parent = script.Parent.HatchingFrame.BulletDump
		
		local xLeft = math.random(-500,0)/1000
		local xRight = math.random(0,500)/1000
		
		local function IsEven(num)
		  return i % 2 == 0
		end
		
		if IsEven(i) then
			spawn(function()
				Curve(GUI, xLeft)
			end)
		else
			spawn(function()
				Curve(GUI, xRight)
			end)
		end
	end
end

local function TweenCoord(Obj,coord)
	local TS = game:GetService("TweenService")
	local TI = TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut)
	local properties = {
		CFrame = coord
	}
	local Tween = TS:Create(Obj,TI,properties)
	Tween:Play()
end

local function Legendary(GUIPet, Viewport, Camera, PetPos)
	GUI.Legendary.Visible = true
	
	local BulletDump = Instance.new("Frame")
	BulletDump.Name = "BulletDump"
	BulletDump.Size = UDim2.new(1,0,1,0)
	BulletDump.BackgroundTransparency = 1
	BulletDump.Parent = script.Parent.HatchingFrame
	
	tween:Play()
	
	PetName.Visible = true
	PetRarity.Visible = true
	
	GUIPet.Parent = Viewport
	Camera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.75),PetPos)
	
	bulletSpray()
	
--	LightningFrame.Visible = true
--	wait(.2)
--	LightningFrame.Lightning2.Visible = true
--	SoundService.Lightning:Play()
--	wait(.5)
--	LightningFrame.Lightning2.Visible = false
	wait(2.5)
--	wait(.1)
--	LightningFrame.Lightning2.Visible = true
--	SoundService.Lightning:Play()
--	wait(.5)
--	LightningFrame.Lightning2.Visible = false
--	wait(2.5)
--	SoundService.Lightning:Stop()
	
--	SoundService.Legendary:Play()
--	wait(2.5)
	
	GUI.Legendary.Visible = false
--	LightningFrame.Visible = false
	PetName.Visible = false
	PetRarity.Visible = false
	BulletDump:Destroy()
	tween:Cancel()
	GUI.Legendary.Rotation = 0
	wait(.1)
	Viewport:TweenPosition(UDim2.new(Viewport.Position.X.Scale,0,1.5,0),Enum.EasingDirection.Out,Enum.EasingStyle.Quad,1)
	SoundService.Lightning:Stop()
	wait(.5)
	Viewport:Destroy()
	GUI.Visible = false
	
	PetFinished:FireServer()
end

local function Common(GUIPet, Viewport, Camera, PetPos, Egg)
	SoundService.AfterEffect:Play()
	GUI.Background.Visible = true
	
	local BulletDump = Instance.new("Frame")
	BulletDump.Name = "BulletDump"
	BulletDump.Size = UDim2.new(1,0,1,0)
	BulletDump.BackgroundTransparency = 1
	BulletDump.Parent = script.Parent.HatchingFrame
	
	PetName.Visible = true
	PetRarity.Visible = true
	
	GUIPet.Parent = Viewport
	
	Camera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.75),PetPos)
	
	for i = 1,75 do
		wait()
		CloneTween()
	end
	
	wait(1.75)
	
	BulletDump:Destroy()
	PetName.Visible = false
	PetRarity.Visible = false
	GUI.Background.Visible = false
	Viewport:TweenPosition(UDim2.new(Viewport.Position.X.Scale,0,1.5,0),Enum.EasingDirection.Out,Enum.EasingStyle.Quad,1)
	wait(.5)
	Viewport:Destroy()
	GUI.Visible = false
	
	PetFinished:FireServer()
--	SoundService.AfterEffect:Stop()
end

remote.OnClientEvent:Connect(function(Section, PetChosen, EggName, Rarity)
	if Section == "Section1" then
		local Warning = script.Parent.Warning
		Warning.TextLabel.Text = "Max inventory!"
		Warning.Visible = true
						
		local tweenInfo1 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local tween1 = game:GetService("TweenService"):Create(Warning, tweenInfo1, {Position = UDim2.new(0.4,0,Warning.Position.Y.Scale,0)})
		local tweenInfo2 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local tween2 = game:GetService("TweenService"):Create(Warning, tweenInfo2, {Position = UDim2.new(-2,0,Warning.Position.Y.Scale,0)})
						
		tween1.Completed:Connect(function()
			wait(.75)
			tween2:Play()
		end)
						
		tween1:Play()
						
		tween2.Completed:Connect(function()
			Warning.Visible = false
			Warning.Position = UDim2.new(1.5,0,0.7,0)		
		end)
	elseif Section == "Section2" then
			local coord
--			Rarity = "Legendary"
	
			PetName.Text = PetChosen
			PetRarity.Text = Rarity
			PetRarity.TextColor3 = colorTable[Rarity]
			
			GUI.Visible = true
			local GUIPet = Library:WaitForChild(PetChosen):Clone()
			local PetPos = GUIPet.PrimaryPart.Position
			
			local Viewport = Instance.new("ViewportFrame")
			Viewport.Name = "Viewport"
			Viewport.Size = UDim2.new(1,0,1,0)
			Viewport.BackgroundTransparency = 1
			Viewport.ZIndex = 2
			
			local Camera = Instance.new("Camera")
			Camera.Parent = Viewport
			Viewport.CurrentCamera = Camera
			
			local Egg = workspace.Eggs[EggName]:WaitForChild("Egg"):Clone()
			local EggPos = Egg.PrimaryPart.Position
			
			Egg.Parent = Viewport
			
			Camera.CFrame = CFrame.new(Vector3.new(EggPos.X,EggPos.Y,EggPos.Z+Egg.PrimaryPart.Size.X+7),EggPos)
			
			coord = Camera.CFrame
			
			Viewport.Parent = GUI
			
			wait(1)
			
			for i = 1,5 do
				SoundService.EggShake:Play()
				TweenCoord(Camera,coord*CFrame.Angles(0,0,.2))
				wait(.1)
				TweenCoord(Camera,coord*CFrame.Angles(0,0,-.2))
				wait(.1)
			end
			
			TweenCoord(Camera,coord)
			
			SniperFrame.Visible = true
			Sniper(UDim2.new(0.6,0,0.3,0))
			wait(1)
			Sniper(UDim2.new(0.4,0,0.35,0))
			wait(1)
			Sniper(UDim2.new(0.5,0,0.5,0))
			wait(1)
			ExplosionFrame.Visible = true
			explode()
			wait(.1)
			SniperFrame.Visible = false
			ExplosionFrame.Visible = false
			-- Explosion here
			
			Egg:Destroy()
			
			flash(0)
			wait(.2)
			flash(1)
			
			if Rarity == "Legendary" then
				Legendary(GUIPet, Viewport, Camera, PetPos, Rarity, Egg)
			else
				Common(GUIPet, Viewport, Camera, PetPos, Rarity, Egg)
			end
			
	elseif Section == "Section3" then
		local Warning = script.Parent.Warning
		Warning.TextLabel.Text = "Not enough Gems!"
		Warning.Visible = true
						
		local tweenInfo1 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local tween1 = game:GetService("TweenService"):Create(Warning, tweenInfo1, {Position = UDim2.new(0.4,0,Warning.Position.Y.Scale,0)})
		
		local tweenInfo2 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local tween2 = game:GetService("TweenService"):Create(Warning, tweenInfo2, {Position = UDim2.new(-2,0,Warning.Position.Y.Scale,0)})
						
		tween1.Completed:Connect(function()
			wait(.75)
			tween2:Play()
		end)
						
		tween1:Play()
						
		tween2.Completed:Connect(function()
			Warning.Visible = false
			Warning.Position = UDim2.new(1.5,0,0.7,0)		
		end)
	end
end)