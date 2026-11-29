local TweenService = game:GetService("TweenService")
local remote = game:GetService("ReplicatedStorage"):WaitForChild("AnimationRemote")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave")) 

local part = script.Parent
local OriginalPosition = script.Parent.OriginalPosition
part.Position = Vector3.new(script.Parent.Position.X, script.Parent.Position.Y, script.Parent.Position.Z)
 
local tweenInfo = TweenInfo.new(
	3, -- Time
	Enum.EasingStyle.Quad, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	true, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)

local tweenInfo2 = TweenInfo.new(
	3, -- Time
	Enum.EasingStyle.Linear, -- EasingStyle
	Enum.EasingDirection.In, -- EasingDirection
	-1, -- RepeatCount (when less than zero the tween will loop indefinitely)
	false, -- Reverses (tween will reverse once reaching it's goal)
	0 -- DelayTime
)

local tweenSpin = TweenService:Create(part, tweenInfo2, {Orientation = Vector3.new(script.Parent.Orientation.X, script.Parent.Orientation.Y + 360, script.Parent.Orientation.Z)})

local tween = TweenService:Create(part, tweenInfo, {Position = Vector3.new(script.Parent.Position.X, script.Parent.Position.Y + 2, script.Parent.Position.Z)})

tweenSpin:Play()
tween:Play()

local debounce = false

script.Parent.Touched:Connect(function(part)
	local humanoid = part.Parent:FindFirstChild("Humanoid")
	
	if humanoid and not debounce then
		debounce = true
		local player = game:GetService("Players"):GetPlayerFromCharacter(part.Parent)
		
		if player.Stats.Money.Value >= 5000 then -- Gives percentage for higher tier players
			player.Stats.Money.Value = player.Stats.Money.Value + (math.floor(player.Stats.Money.Value * .001))
			remote:FireClient(player, math.floor(player.Stats.Money.Value * .001))
			module.ChangeStat(1, player, "MoneyEarned", math.floor(player.Stats.Money.Value * .001), "dailyMissionData", "Amount")
		else -- Beginners get a flat amount
			player.Stats.Money.Value = player.Stats.Money.Value + 5
			remote:FireClient(player, 5)
			module.ChangeStat(1, player, "MoneyEarned", 5, "dailyMissionData", "Amount")
		end
		
		module.ChangeStat(1, player, "CoinsCollected", 1, "dailyMissionData", "Amount")
		
		local clone = script.Parent:Clone()
		clone.Position = OriginalPosition.Value + Vector3.new(math.random(-3,3),0,math.random(-3,3))
		script.Parent.CanCollide = false
		
		for i = 0,1,.1 do
			script.Parent.Transparency = i
			wait(.05)
		end
		
		script.Parent:Destroy()
		wait(10)
		clone.Parent = workspace
	end
end)