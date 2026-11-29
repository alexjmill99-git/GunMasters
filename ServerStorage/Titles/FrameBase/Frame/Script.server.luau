local Humanoid = script.Parent.Parent.Parent.Parent.Parent:WaitForChild("Humanoid")
local Change = script.Parent

Humanoid.HealthChanged:Connect(function(newHP)
	local MaxHP = Humanoid.MaxHealth
	
	local percent = newHP/MaxHP * 100
	
	newHP = math.floor(newHP)
	
	Change:TweenSize(UDim2.new(percent/100,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
	
	if percent > 80 then
		Change.BackgroundColor3 = Color3.fromRGB(60, 255, 109)
	elseif percent < 80 and percent > 20 then
		Change.BackgroundColor3 = Color3.fromRGB(255, 202, 79)
	elseif percent < 80 and percent < 20 and newHP ~= 0 then
		Change.BackgroundColor3 = Color3.fromRGB(255, 55, 58)
	end
end)