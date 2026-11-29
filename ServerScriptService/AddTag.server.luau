local remote = game:GetService("ReplicatedStorage"):WaitForChild("AddTags")
local CollectionService = game:GetService("CollectionService")

remote.OnServerEvent:Connect(function(player, Tag)
	if not CollectionService:HasTag(player, Tag) then
	
	-- Sell
	
	-- Effects
	
	-- Music
	
	-- Stats
	
	-- Event
		CollectionService:AddTag(player, Tag)
	elseif CollectionService:HasTag(player, Tag) then
		CollectionService:RemoveTag(player, Tag)
	end
end)