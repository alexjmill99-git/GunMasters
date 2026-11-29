local devs = {DevUsername1 = true, DevUsername2 = true}

local ownerTag = {TagText = "🕹OWNER", TagColor = Color3.fromRGB(42, 145, 255)}
local ownerTag2 = {TagText = "👑OWNER", TagColor = Color3.fromRGB(255, 0, 0)}

local devTag = {TagText = "Dev", TagColor = Color3.fromRGB(255, 87, 21)}

local VIPTag = {TagText = "VIP", TagColor = Color3.fromRGB(255, 206, 7)}

local FANTag = {TagText = "Fan", TagColor = Color3.fromRGB(43, 255, 43)}
local TESTERTag = {TagText = "Tester", TagColor = Color3.fromRGB(82, 255, 154)}

game:GetService("Players").PlayerAdded:Connect(function(player)
	local ChatService = require(game:GetService("ServerScriptService"):WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))
	
	repeat wait() until ChatService:GetSpeaker(player.Name)
	
	local speaker = ChatService:GetSpeaker(player.Name)
	
	if player.Name == "OwnerUsername1" then
		speaker:SetExtraData("NameColor", Color3.fromRGB(255, 255, 255))
		speaker:SetExtraData("Tags", {ownerTag})
	elseif player.Name == "OwnerUsername2" then
		speaker:SetExtraData("NameColor", Color3.fromRGB(255, 0, 0))
		speaker:SetExtraData("Tags", {ownerTag2})
	elseif devs[player.Name] then
		speaker:SetExtraData("Tags", {devTag})
	elseif player:WaitForChild("Gamepasses"):WaitForChild("VIP").Value then
		speaker:SetExtraData("Tags", {VIPTag})
	elseif player:GetRankInGroup(0) == 252 then
		speaker:SetExtraData("Tags", {TESTERTag})
	elseif player:GetRankInGroup(0) == 1 or player:GetRankInGroup(0) == 2 then
		speaker:SetExtraData("Tags", {FANTag})
	end
end)