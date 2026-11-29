local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local player = game:GetService("Players").LocalPlayer

while true do
	wait(1)
	local data = module.playerData.Stats.DailyReward
	
	local Seconds = os.time() - data
	local Minutes = Seconds/60
	local Hours = Minutes/60
	
	if Hours >= 24 or data == 0 then
		script.Parent.Text = "Claim Reward!"
	else
		local SecRemain = (60 - Seconds%60)
		local MinRemain = (60 - math.ceil(Minutes)%60)
		local HourRemain = (24 - math.ceil(Hours)%24)
	
		script.Parent.Text = "Next Reward: "..HourRemain..":"..MinRemain..":"..SecRemain
	end
end