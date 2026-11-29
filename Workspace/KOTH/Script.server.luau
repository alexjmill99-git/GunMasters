local debounce = {}
local nextKing = {}

local currentKing

local module = require(game:GetService("ServerScriptService").DataSave)
local CollectionService = game:GetService("CollectionService")

local cylinder = script.Parent

local remote = game:GetService("ReplicatedStorage").AnimationRemote
local remote2 = game:GetService("ReplicatedStorage").GemRewardEvent

while true do
	wait(1)		
	
	for i,v in pairs(nextKing) do
		local plr = game.Players:GetPlayerByUserId(v)
		
		if plr == nil then
			table.remove(nextKing, i)
			debounce[v] = nil
		elseif plr:FindFirstChild("Safezone") then
			debounce[v] = nil
			table.remove(nextKing, i)
			
			if currentKing == i then
				currentKing = nil
			end
			
			if plr.Character:FindFirstChild("Crown") then
				plr.Character:FindFirstChild("Crown"):Destroy()
				if CollectionService:HasTag(plr.Character, "KOTH") then
					CollectionService:RemoveTag(plr.Character, "KOTH")
				end
			end
		end
	end	
	
    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and not Player:FindFirstChild("Safezone") then
		local Root = Player.Character.HumanoidRootPart
		local RootPos = Root.Position*Vector3.new(1, 0, 1)
		local CylinderPos = cylinder.Position*Vector3.new(1, 0, 1)
		local Dist = (RootPos - CylinderPos).Magnitude
		
		if Dist > 8.35 and debounce[Player.UserId] then
			debounce[Player.UserId] = nil
			
			if Player.UserId == nextKing[1] then
				currentKing = nil
				if Player.Character:FindFirstChild("Crown") then
					Player.Character:FindFirstChild("Crown"):Destroy()
					if CollectionService:HasTag(Player.Character, "KOTH") then
						CollectionService:RemoveTag(Player.Character, "KOTH")
					end
				end
			end
			
			for i,v in pairs(nextKing) do
				if v == Player.UserId then
					table.remove(nextKing,i)
				end
			end	
			
		elseif Dist <= 8.35 and not debounce[Player.UserId] then
			debounce[Player.UserId] = true		
			local playerFound = false
			
			for i,v in pairs(nextKing) do
				if v == Player.UserId then
					playerFound = true
				end
			end
			
			if not playerFound then
				table.insert(nextKing,#nextKing+1,Player.UserId)
			end
		end
        end
    end

	if nextKing[1] ~= nil then
		local Player = game.Players:GetPlayerByUserId(nextKing[1])
		
		if Player then		
			module.ChangeStat(1, Player, "KOTH", 1, "dailyMissionData", "Amount")	
		end
		
		if currentKing ~= nextKing[1] then
			local char = game.Players:GetPlayerByUserId(nextKing[1]).Character
			if char then
				local Crown = game:GetService("ReplicatedStorage"):WaitForChild("Crown"):Clone()
				Crown.Parent = char
								
				local BodyWeld = Instance.new("Weld")
				BodyWeld.Parent = Crown
				BodyWeld.Part0 = Crown
				BodyWeld.Part1 = char.Head
				
				Crown.Position = char.Head.Position + Vector3.new(0,2,0)
				
				CollectionService:AddTag(char, "KOTH")
				currentKing = nextKing[1]
			end
		end
	end
end



