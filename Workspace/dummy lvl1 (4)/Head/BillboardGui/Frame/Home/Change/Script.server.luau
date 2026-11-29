local Head = script.Parent.Parent.Parent.Parent.Parent
local Humanoid = Head.Parent.Humanoid
local dead = false

Humanoid.HealthChanged:Connect(function(newHP)
	if newHP > 1 and not dead then
		script.Parent:TweenSize(UDim2.new(newHP/Humanoid.MaxHealth,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
		script.Parent.Parent.Parent.Number.Text = newHP.." / "..Humanoid.MaxHealth
	elseif newHP < 0 and not dead then
		dead = true
		Humanoid.Health = 0
		script.Parent:TweenSize(UDim2.new(0/Humanoid.MaxHealth,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
		
		for i = 3,1,-1 do
			script.Parent.Parent.Parent.Number.Text = "Respawning in "..i
			wait(1)
		end
		
		script.Parent:TweenSize(UDim2.new(1,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
		Humanoid.Health = Humanoid.MaxHealth
		script.Parent.Parent.Parent.Number.Text = Humanoid.MaxHealth.." / "..Humanoid.MaxHealth
		dead = false
	end
end)

