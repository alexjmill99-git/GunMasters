local gui = game:GetService("ReplicatedStorage"):WaitForChild("GemReward")
local plr = game:GetService("Players").LocalPlayer
local Rand = Random.new()
local remote = game:GetService("ReplicatedStorage").GemRewardEvent



local sound = game:GetService("SoundService"):WaitForChild("Cash")
local player = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")

suffix_list = { "", "K", "M", "B", "T" }

--- string number.format(number num, number idp = 0)
-- formats a number and leaves `idp` decimal places in the resulting mantissa and uses `suffix_list` for suffixes
function format(num, idp)
    idp = idp or 0
    
    local exponent = math.log10(math.max(1, math.abs(num)))
    local lower = exponent%3
    local suffix_idx = math.floor(exponent/3) + 1
    local suffix = suffix_list[suffix_idx] or "e+" .. math.floor(exponent)
    
    return math.floor(num / 10^(exponent-lower-idp))/(10^idp) .. suffix
end


remote.OnClientEvent:Connect(function(numbers)
	if not CollectionService:HasTag(player, "Stats") then
		local RewardGui = Instance.new("ScreenGui")
		RewardGui.Parent = plr.PlayerGui
		sound:Play()
		local div = numbers/10
		local money = format(div, 1)
		for i=1,10 do
			wait(.1)
			local new = gui:Clone()
			new.TextLabel.Text = "+ "..money
			new.Position = UDim2.new(Rand:NextNumber(0.1,.8),0,Rand:NextNumber(1,1.3),0)
			new.Rotation = Rand:NextNumber(-20,20)
			new.Parent = RewardGui
			new:TweenPosition(UDim2.new(new.Position.X.Scale, 0, -.2, 0),Enum.EasingDirection.Out,Enum.EasingStyle.Linear,1)
		end
		wait(1.2)
		RewardGui:Destroy()
	end
end)