local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage"):WaitForChild("ShotgunRemote")
local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")

local shots = 12
local Ammo = script.Parent:WaitForChild("Ammo")

local actuallyRandom = Random.new()

local toolName = script.Parent.Name
local mouse = player:GetMouse()
local reloading = false
local shootingDebounce = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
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
	
	TextLabel.Text = Ammo.Value.." / 12"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true
	stopped = false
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
	IdleAnim:Stop()
	ReloadAnim:Stop()
	ShootAnim:Stop()
	DrawAnim:Stop()
	
	mouse.Icon = ""
	gui.Visible = false
end)

mouse.Button1Down:Connect(function()
	if tool.Parent == player.Character then
    if (Ammo.Value > 0) and not reloading and not shootingDebounce and animDone then
			shootingDebounce = true
			ShootAnim:Play()
			local seed = actuallyRandom:NextInteger(1, 1000000)
			local rand = Random.new(seed)
			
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
			
			for i = 1,8 do
				
				local Spread = 2
				local X,Y = rand:NextNumber(-Spread, Spread), rand:NextNumber(-Spread, Spread)
				
				local BulletCFrame = CFrame.new(tool.Tip.Position, mouse2) * CFrame.Angles(math.rad(X), math.rad(Y), 0)
				 
				-- New
				local ray = Ray.new(BulletCFrame.Position, BulletCFrame.LookVector * 300)
				local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)
				
				local beam = Instance.new("Part")
				beam.BrickColor = BrickColor.new("White")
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
				
				game:GetService("Debris"):AddItem(beam, .05)
			end
			
			remote:FireServer(mouse2, tool, seed)
			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(3),0,0)
			
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 12"
            wait(1)
			shootingDebounce = false
		end
    end
end)


Ammo.Changed:Connect(function()
	if Ammo.Value == 0 then
		reloading = true
		reloadRemote:FireServer(tool, "Remington")
		ReloadAnim:Play()
		wait(1.2)
		Ammo.Value = shots
		reloading = false
		reloadRemote:FireServer(tool, "Remington")
		TextLabel.Text = Ammo.Value.." / 12"
	end
end)




