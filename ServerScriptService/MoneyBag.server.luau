local remote = game:GetService("ReplicatedStorage").Drop2Remote

local counter = {}
local threshold = 3

remote.OnServerEvent:Connect(function(player)
	if not counter[player] then
	    counter[player] = 0
    end
        
    counter[player] = counter[player] + 1

    if counter[player] > threshold + 3 then
        warn("Coin Flood detected!")
    else
		local dropValue = math.ceil(player.Stats.MaxPrecision.Value*.1)
		
		if dropValue > 2000 then
			dropValue = 2000
		end
		
		local check = player.leaderstats.Precision.Value + dropValue
		
		if check < player.Stats.MaxPrecision.Value then
			player.leaderstats.Precision.Value = player.leaderstats.Precision.Value + dropValue
		else
			player.leaderstats.Precision.Value = player.Stats.MaxPrecision.Value
		end
	end
end)


while true do 
   wait(1)
   for i,v in pairs(counter) do
      if v > 0 then
         counter[i] = math.max(0, v - 3)
      end
   end    
end