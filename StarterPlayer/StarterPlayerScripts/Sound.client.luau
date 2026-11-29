local remoteSound = game:GetService("ReplicatedStorage"):WaitForChild("SoundRemote")
local player = game:GetService("Players").LocalPlayer
local mouse = player:GetMouse()
local CollectionService = game:GetService("CollectionService")
local remoteShooting = game:GetService("ReplicatedStorage"):WaitForChild("ShootingSound")

remoteSound.OnClientEvent:Connect(function(value)
	if value == "Normal" then
		game:GetService("SoundService").Hit:Play()
		mouse.Icon = "rbxassetid://3982180707"
		wait(.2)
		for i,v in pairs(player.Character:GetChildren()) do
			if v:IsA("Tool") then
				mouse.Icon = "rbxassetid://3982173194"
			else
				mouse.Icon = ""
			end
		end
	elseif value == "Headshot" then
		game:GetService("SoundService").Headshot:Play()
		mouse.Icon = "rbxassetid://3982181081"
		wait(.2)
		for i,v in pairs(player.Character:GetChildren()) do
			if v:IsA("Tool") then
				mouse.Icon = "rbxassetid://3982173194"
			else
				mouse.Icon = ""
			end
		end
	elseif value == "Shop" then
		game:GetService("SoundService").ShopBell:Play()
	end	
end)

CollectionService:GetInstanceAddedSignal("Music"):Connect(function(player)
	game:GetService("SoundService").Music:Pause()
end)

CollectionService:GetInstanceRemovedSignal("Music"):Connect(function(player)
	game:GetService("SoundService").Music:Play()
end)

CollectionService:GetInstanceAddedSignal("Effects"):Connect(function(player)
	for i,v in pairs(game:GetService("SoundService"):GetChildren()) do
		if v.Name ~= "Music" then
			v.Volume = 0
		end
	end
end)

CollectionService:GetInstanceRemovedSignal("Effects"):Connect(function(player)
	for i,v in pairs(game:GetService("SoundService"):GetChildren()) do
		if v.Name ~= "Music" then
			v.Volume = 0.3
		end
	end
end)

remoteShooting.OnClientEvent:Connect(function(sound)
	if not CollectionService:HasTag(player, "Effects") then
--		print(tool.Parent)
--		
--        local sound = Instance.new("Sound")
--        sound.SoundId = "rbxassetid://3849458490"
--        sound.MaxDistance = 400
--        sound.EmitterSize = 2
--        sound.Volume = 0.5
--        sound.Parent = tool.Handle
		sound:Play()

	end
end)