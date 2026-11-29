--SETUP
local webhook = "YOUR_DISCORD_WEBHOOK_URL"

--Variables
local filteringFunction = game.ReplicatedStorage.FilteringFunction

--Services
local HTTP = game:GetService("HttpService")
local CHAT = game:GetService("Chat")

function filteringFunction.OnServerInvoke(player, msg)
	if msg == "Type feedback/bug report here" ~= true then
		local payload = HTTP:JSONEncode({
			content = CHAT:FilterStringForBroadcast(msg,player),
			username = player.Name.." - (#"..player.UserId..")"
		})
		
		HTTP:PostAsync(webhook, payload)
		return "Feedback recieved!"
	else
		return "You sent the default message. Try again!"
	end
end