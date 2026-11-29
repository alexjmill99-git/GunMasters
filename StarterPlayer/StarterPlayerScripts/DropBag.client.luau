local remote = game:GetService("ReplicatedStorage"):WaitForChild("DropRemote")

local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("Drop2Remote")

local player = game:GetService("Players").LocalPlayer

local db = false


remote.OnClientEvent:Connect(function(plr)
	local dropValue = math.ceil(player.Stats.MaxPrecision.Value*.1)
	
	if dropValue > 2000 then
		dropValue = 2000
	end
	
	local Cash = game:GetService("ReplicatedStorage").Bag:Clone()
	Cash.Parent = workspace
	Cash.CFrame = CFrame.new(plr.Character.HumanoidRootPart.Position) + Vector3.new(3,2,0)
	Cash.Money.Frame.TextLabel.Text = dropValue
	
	Cash.Touched:Connect(function(part)
		local hum = part.Parent:FindFirstChild("Humanoid")
		if hum and hum.Health > 0 and (part.Parent.Name == player.Name) and (db == false) then
			db = true
			game:GetService("SoundService").Money:Play()
			remote2:FireServer()
			Cash:Destroy()
			db = false
		end
	end)
end)