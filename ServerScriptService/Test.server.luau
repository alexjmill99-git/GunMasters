local DataStoreService = game:GetService("DataStoreService")

local Store = DataStoreService:GetDataStore("Test56")

local Val = Store:RemoveAsync("Player_"..0)

--Val.Stats.Money = 0

print(Val)

-- ban

local DataStoreService = game:GetService("DataStoreService")

local Store = DataStoreService:GetOrderedDataStore("MoneyData3")

local Val = Store:RemoveAsync("ExampleUsername2")

print(Val)

local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))

local playerUserId = "Player_" .. 0


-- Get data and unban/ban

local DataStoreService = game:GetService("DataStoreService")

local playerData = DataStoreService:GetDataStore("Test56")

local data = playerData:GetAsync("Player_".. 0)

print(data)

data["Misc"]["Banned"] = true

print(data)

playerData:SetAsync("Player_".. 0, data)



