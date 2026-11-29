local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local remote2 = game:GetService("ReplicatedStorage").GemRewardEvent

local CollectionService = game:GetService("CollectionService")

local BottomPoint = workspace.IgnoreFolder:WaitForChild("Flag1Bottom").Position.Y
local TopPoint = workspace.IgnoreFolder:WaitForChild("Flag1Top").Position.Y

local Area = workspace.IgnoreFolder:WaitForChild("Flag1Area")

local bottomLeft = Area.Position - (Area.Size/2)
local topRight = Area.Position + (Area.Size/2)

local Flag = script.Parent.Flag
local SurfaceGui = script.Parent.Flag.SurfaceGui
local BillBoard = script.Parent.Flag.BillboardGui
local Picture = SurfaceGui.ImageLabel
local OwnerTitle = BillBoard.Frame.PlayerName
local RewardText = BillBoard.Frame.Reward

local FlagPlayer = nil
local FlagOwner = nil
local debounce = false

local function GetPlayersNearFlag(FlagPos)
    local Players = {}

    local Reg = Region3.new(bottomLeft, topRight)
    local WhiteList = {}

    for _, Player in pairs(game.Players:GetPlayers()) do
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and not Player:FindFirstChild("Safezone") then
            table.insert(WhiteList, Player.Character.HumanoidRootPart)
        end
    end
    
    local Characters = workspace:FindPartsInRegion3WithWhiteList(Reg, WhiteList)

    for _, RootPart in pairs(Characters) do
        table.insert(Players, game.Players:GetPlayerFromCharacter(RootPart.Parent))
    end

    return Players
end


spawn(function()
	while true do
	    wait(0.1)
	    local Players = GetPlayersNearFlag(script.Parent.Pole.Position)
	
	    if #Players == 1 then 
	        if Flag.Position.Y > BottomPoint and FlagPlayer ~= Players[1] then  -- Flag Above bottom, and not capturer, lower
				FlagOwner = nil
				SurfaceGui.Enabled = false
				BillBoard.Enabled = false
	            Flag.CFrame = Flag.CFrame - Vector3.new(0, .2, 0)
	        elseif Flag.Position.Y < TopPoint then	
				FlagOwner = nil							-- Flag Bellow top, we raise
				SurfaceGui.Enabled = false
				BillBoard.Enabled = false
	            FlagPlayer = Players[1]
	            Flag.CFrame = Flag.CFrame + Vector3.new(0, .2, 0)
	        else
				FlagOwner = FlagPlayer
				SurfaceGui.Enabled = true
				BillBoard.Enabled = true
				
				local player = game:GetService("Players")[FlagOwner.Name]
				local userId = player.UserId
				local content, isReady = game:GetService("Players"):GetUserThumbnailAsync(userId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420)
				
				Picture.Image = content
				OwnerTitle.Text = FlagOwner.Name
	        end
	    end
	end
end)

while true do
	wait(1)
	if FlagOwner ~= nil and not debounce then
		debounce = true
		
		for i = 15,0,-1 do
			RewardText.Text = "Rewarding in "..i.." seconds!"
			wait(1)
		end
		
		local player
		
		if FlagOwner ~= nil and game:GetService("Players"):FindFirstChild(FlagOwner.Name) and not CollectionService:HasTag(game:GetService("Players"):FindFirstChild(FlagOwner.Name), "PVP") then
			player = game:GetService("Players")[FlagOwner.Name]
			
			local multiplier = player.Stats.PetMultiplier.Value
			local money = math.ceil(30 * multiplier)
			
			player.Stats.Gems.Value = player.Stats.Gems.Value + money
			
			remote2:FireClient(player, money)
			
			module.ChangeStat(1, player, "FlagsTaken", 1, "dailyMissionData", "Amount")
		else			
			Flag.Position = Vector3.new(-68.911, 123.848, 339.233)
			SurfaceGui.Enabled = false
			BillBoard.Enabled = false
			FlagOwner = nil
			FlagPlayer = nil
		end
		
		debounce = false
	end
end