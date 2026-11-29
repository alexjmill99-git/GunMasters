local remote = game:GetService("ReplicatedStorage"):WaitForChild("PVPRemote")
local CollectionService = game:GetService("CollectionService")

remote.OnServerEvent:Connect(function(player, toggle)
	if toggle == "ON" and CollectionService:HasTag(player, "PVP") then
		-- Setting PVP to active
		CollectionService:RemoveTag(player, "PVP")
	elseif toggle == "OFF" and not CollectionService:HasTag(player, "PVP") then
		CollectionService:AddTag(player, "PVP")
		
		if CollectionService:HasTag(player.Character, "KOTH") then
			CollectionService:RemoveTag(player.Character, "KOTH")
		end
		
		if player.Character and player.Character:FindFirstChild("Crown") then
			player.Character.Crown:Destroy()
		end
		
	end
end)