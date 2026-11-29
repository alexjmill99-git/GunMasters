local player = game:GetService("Players").LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local Humanoid = char:WaitForChild("Humanoid")

local HealthNumber = player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui").HealthBar.Number
local Change = player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui").HealthBar.FrameBase.Frame

local MaxHP = Humanoid.MaxHealth
local percent = MaxHP/MaxHP * 100

Change:TweenSize(UDim2.new(percent/100,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
HealthNumber.Text = MaxHP.." / "..MaxHP

Humanoid.Died:Connect(function()
	wait(5)
	
	local MaxHP = Humanoid.MaxHealth
	local percent = MaxHP/MaxHP * 100
	
	Change:TweenSize(UDim2.new(percent/100,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
	Change.BackgroundColor3 = Color3.fromRGB(60, 255, 109)
	HealthNumber.Text = MaxHP.." / "..MaxHP
end)

Humanoid.HealthChanged:Connect(function(newHP)
	local MaxHP = Humanoid.MaxHealth
	
	local percent = newHP/MaxHP * 100
	
	newHP = math.floor(newHP)
	
	Change:TweenSize(UDim2.new(percent/100,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
	HealthNumber.Text = newHP.." / "..Humanoid.MaxHealth
	
	if percent > 80 then
		Change.BackgroundColor3 = Color3.fromRGB(60, 255, 109)
	elseif percent < 80 and percent > 20 then
		Change.BackgroundColor3 = Color3.fromRGB(255, 202, 79)
	elseif percent < 80 and percent < 20 and newHP ~= 0 then
		Change.BackgroundColor3 = Color3.fromRGB(255, 55, 58)
	end
end)