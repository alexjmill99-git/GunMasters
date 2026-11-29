local remoteSell = game:GetService("ReplicatedStorage").SellRemote
local player = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")
 

remoteSell.OnClientEvent:Connect(function()
	if not CollectionService:HasTag(player, "Sell") then
		script.Parent.Visible = true
	end
end)