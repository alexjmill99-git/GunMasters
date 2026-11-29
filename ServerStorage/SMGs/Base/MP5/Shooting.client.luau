local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage").SMGRemote
local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")

local shots = 48

local toolName = script.Parent.Name
local actuallyRandom = Random.new()

local mouse = player:GetMouse()

local shooting = false
local buttonHeld = false
local reloading = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
local Ammo = script.Parent:WaitForChild("Ammo")
local TextLabel = gui.TextLabel
local Camera = workspace.CurrentCamera
local Animations = script.Parent:WaitForChild("Animations")

local character = player.Character or player.CharacterAdded:Wait()

local hum = character:WaitForChild("Humanoid")

local IdleAnim = hum:LoadAnimation(Animations.Idle)
local ReloadAnim = hum:LoadAnimation(Animations.Reload)
local ShootAnim = hum:LoadAnimation(Animations.Shoot)
local DrawAnim = hum:LoadAnimation(Animations.Draw)

local stopped = false
local animDone = false


tool.Equipped:Connect(function(mouse)
	DrawAnim:Play()
	DrawAnim:AdjustSpeed(2)
	stopped = false
	
	TextLabel.Text = Ammo.Value.." / 48"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true
end)

DrawAnim.Stopped:Connect(function()
	if tool.Equipped and not stopped then
		IdleAnim:Play()
		stopped = true
		animDone = true
	end
end)

tool.Unequipped:Connect(function()
	stopped = true
	animDone = false
	DrawAnim:Stop()
	IdleAnim:Stop()
	ReloadAnim:Stop()
	ShootAnim:Stop()
	
	mouse.Icon = ""
	gui.Visible = false
	
	shooting = false
	buttonHeld = false
end)

mouse.Button1Down:Connect(function()
	if tool.Parent == player.Character then
    buttonHeld = true
    if (not shooting) and (Ammo.Value > 0) and not reloading and animDone then
        shooting = true

		local seed = actuallyRandom:NextInteger(1, 1000000)
		local rand = Random.new(seed)
		
        while buttonHeld and (Ammo.Value > 0) do
			
			ShootAnim:Play()
			mouse.TargetFilter = workspace.IgnoreFolder
            local mouse2 = mouse.Hit.p

			local ignore = {player.Character}
	
			for _, Otherplayer in pairs(game.Players:GetPlayers()) do
			    if Otherplayer.Character then
			        for _, hat in pairs(Otherplayer.Character:GetChildren()) do
			            if hat:IsA("Accoutrement") or hat:IsA("Accessory") then
			                table.insert(ignore, hat)
			            end
			        end
			    end
			
				if player:FindFirstChild("Safezone") then
					if Otherplayer.Name ~= player.Name then
						table.insert(ignore, player.Character)
					end
				end
			end
				
			if player:FindFirstChild("Safezone") then
				for _, Otherplayer in pairs(game.Players:GetPlayers()) do
					if Otherplayer.Name ~= player.Name then
						table.insert(ignore, Otherplayer.Character)
					end
				end
			end	
			
			for i,v in pairs(workspace:FindFirstChild("IgnoreFolder"):GetChildren()) do
				table.insert(ignore, v)
			end

			local Spread = 2
			local X,Y = rand:NextNumber(-Spread, Spread), rand:NextNumber(-Spread, Spread)
			
			local BulletCFrame = CFrame.new(tool.Tip.Position, mouse2) * CFrame.Angles(math.rad(X), math.rad(Y), 0)
			
			local ray = Ray.new(BulletCFrame.Position, BulletCFrame.LookVector * 300)
			local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

			local beam = Instance.new("Part")
			beam.BrickColor = BrickColor.new("Institutional white")
			beam.FormFactor = "Custom"
			beam.Material = "Neon"
			beam.Transparency = 0.25
			beam.Anchored = true
			beam.Locked = true
			beam.CanCollide = false
			beam.Parent = workspace
			
			local distance = (tool.Tip.CFrame.p - position).magnitude
			beam.Size = Vector3.new(0.05, 0.05, distance)
			beam.CFrame = BulletCFrame * CFrame.new(0, 0, -distance / 2)

--			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(1),0,0)
				
			remote:FireServer(mouse2, tool, BulletCFrame)

			game:GetService("Debris"):AddItem(beam, .05)
            wait(1/8)

			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 48"
        end
        shooting = false
    end
	end
end)

mouse.Button1Up:Connect(function()
	if tool.Parent == player.Character then
	    buttonHeld = false
	end
end)

Ammo.Changed:Connect(function()
	if Ammo.Value == 0 then
		reloading = true
		reloadRemote:FireServer(tool, "MAC-10")
		ReloadAnim:Play()
		wait(1.4)
		Ammo.Value = shots
		reloading = false
		reloadRemote:FireServer(tool, "MAC-10")
		TextLabel.Text = Ammo.Value.." / 48"
	end
end)

