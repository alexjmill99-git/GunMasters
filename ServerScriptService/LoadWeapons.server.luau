local folder = game:GetService("ServerStorage").Test



game.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(char)
		wait(5)
		for i,v in pairs(folder:GetChildren()) do
			print("ok")
			local clone = v:Clone()
			clone.Parent = player.Backpack
		end	
	end)
end)



local DataStoreService = game:GetService("DataStoreService")

local playerData = DataStoreService:GetDataStore("Test56")

local KillsData = DataStoreService:GetOrderedDataStore("KillsData2")
local MoneyData = DataStoreService:GetOrderedDataStore("MoneyData3")
local GemsData = DataStoreService:GetOrderedDataStore("GemsData2")

KillsData:RemoveAsync("ExampleUsername1")
MoneyData:RemoveAsync("ExampleUsername1")
GemsData:RemoveAsync("ExampleUsername1")

playerData:RemoveAsync("Player_0")

