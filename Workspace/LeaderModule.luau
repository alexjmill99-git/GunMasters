local module = {}

local Queue = {}

local marshDS = game:GetService("DataStoreService"):GetOrderedDataStore("MarshUpdateOne")

local chocoDS = game:GetService("DataStoreService"):GetOrderedDataStore("ChocoUpdateOne")

local crackerDS = game:GetService("DataStoreService"):GetOrderedDataStore("CrackerUpdateOne")

local smoreDS = game:GetService("DataStoreService"):GetOrderedDataStore("SmoresUpdateOne")

local resetDS = game:GetService("DataStoreService"):GetOrderedDataStore("ResetUpdateOne")

-- Marshmallow
local function saveMarshLeaderData(player)
		local Request = function()
   			 marshDS:SetAsync(player.Name, player.Inventory.Marshmallows.Value)
		end
		module.AddRequest(Request)
end

-- Chocolate
local function saveChocoLeaderData(player)
		local Request = function()
   			 chocoDS:SetAsync(player.Name, player.Inventory.Chocolate.Value)
		end
		module.AddRequest(Request)
end

-- Graham
local function saveCrackerLeaderData(player)
		local Request = function()
   			 crackerDS:SetAsync(player.Name, player.Inventory["Graham Crackers"].Value)
		end
		module.AddRequest(Request)
end

-- S'mores
local function saveSmoresLeaderData(player)
		local Request = function()
   			 smoreDS:SetAsync(player.Name, player.leaderstats["S'mores"].Value)
		end
		module.AddRequest(Request)
end

-- Resets
local function saveResetLeaderData(player)
		local Request = function()
   			 resetDS:SetAsync(player.Name, player.leaderstats.Resets.Value)
		end
		module.AddRequest(Request)
end

local function autoSave()
	while wait(330) do
		for _, player in pairs(game.Players:GetPlayers()) do
			saveMarshLeaderData(player)
			saveChocoLeaderData(player)
			saveCrackerLeaderData(player)
			saveSmoresLeaderData(player)
			saveResetLeaderData(player)
		end
	end
end


local function DataProcess()
	while true do
    wait(6)
	    if Queue[1] then
	        local NextRequest = Queue[1]
	        table.remove(Queue, 1)
	        local Success, Result = pcall(function()
	            NextRequest()
	        end)
	    end
	end
end

function module.AddRequest(Request)
    table.insert(Queue, Request)
end

spawn(DataProcess)

spawn(autoSave)

return module
