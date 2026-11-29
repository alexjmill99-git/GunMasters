local Event = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage"):WaitForChild("OpenAllRemote")

local CollectionService = game:GetService("CollectionService")

remote.OnClientEvent:Connect(function()
	if not CollectionService:HasTag(player, "Event") then
		local char = player.Character or player.CharacterAdded:Wait()
		
		if char.Humanoid and char.Humanoid.Health > 0 then
			Event.Visible = true
		
			for i=20,0,-1 do
				Event.Frame.JoinFrame.Change.Text = "Starting in "..i.." seconds"
				wait(1)
			end
			
			Event.Visible = false
		end
	end
end)