local Head = script.Parent.Parent.Parent.Parent.Parent
local Humanoid = Head.Parent.Humanoid
local dead = false

suffix_list = { "", "K", "M", "B", "T" }

function format(num, idp)
    idp = idp or 0
    
    local exponent = math.log10(math.max(1, math.abs(num)))
    local lower = exponent%3
    local suffix_idx = math.floor(exponent/3) + 1
    local suffix = suffix_list[suffix_idx] or "e+" .. math.floor(exponent)
    
    return math.floor(num / 10^(exponent-lower-idp))/(10^idp) .. suffix
end

Humanoid.HealthChanged:Connect(function(newHP)
	local num = format(newHP, 2)
	
	if newHP > 1 and not dead then
		script.Parent:TweenSize(UDim2.new(newHP/Humanoid.MaxHealth,0,1,0), Enum.EasingDirection.In, Enum.EasingStyle.Linear, .1, true)
		script.Parent.Parent.Parent.Number.Text = num.." / 2.5K"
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
		script.Parent.Parent.Parent.Number.Text = "2.5K / 2.5K"
		dead = false
	end
end)