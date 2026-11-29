local ChatService = require(game:GetService("ServerScriptService"):WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))

local ChatBot = ChatService:AddSpeaker("🔔SYSTEM")
ChatBot:JoinChannel("All")

ChatBot:SetExtraData("NameColor", Color3.fromRGB(255, 184, 19))
ChatBot:SetExtraData("ChatColor", Color3.fromRGB(255, 255, 255))

while true do
	wait(600)
	ChatBot:SayMessage("If you enjoy the game make sure to upvote and favorite!", "All")
	wait(600)
	ChatBot:SayMessage("Warning: This game is in early development. Be aware that you may encounter bugs/lag. Report any findings with the feedback button.", "All")
	wait(600)
	ChatBot:SayMessage("Upvote the game, and join our group 'YourGroupName' for rewards!", "All")
end