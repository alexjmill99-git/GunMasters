local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local UserInputService = game:GetService("UserInputService")

local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local remote = game:GetService("ReplicatedStorage"):WaitForChild("SniperRemote")          -- Tab out
local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")

local shots = 8
local Ammo = script.Parent:WaitForChild("Ammo")

local toolName = script.Parent.Name
local mouse = player:GetMouse()
local reloading = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
local snipergui = player.PlayerGui:WaitForChild("Scope").ScopeButton

local shootgui = player.PlayerGui:WaitForChild("Scope").ShootButton
local scope = player.PlayerGui:WaitForChild("Scope").Scope

local TextLabel = gui.TextLabel

local Camera = workspace.CurrentCamera
local Animations = script.Parent:WaitForChild("Animations")

local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

local IdleAnim = hum:LoadAnimation(Animations.Idle)
local ReloadAnim = hum:LoadAnimation(Animations.Reload)
local ShootAnim = hum:LoadAnimation(Animations.Shoot)
local DrawAnim = hum:LoadAnimation(Animations.Draw)

local shootingDB = false
local zoomed = false
local offset 

local stopped = false
local animDone = false

tool.Equipped:Connect(function(mouse)
	DrawAnim:Play()
	stopped = false
	
	TextLabel.Text = Ammo.Value.." / 8"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true
	
	if UserInputService.TouchEnabled then
		snipergui.Visible = true
	else
		gui.Help.Visible = true
	end
	
	-- Check whether on mobile or PC, then enable that UI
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

	zoomed = false
	shootingDB = false
	
	IdleAnim:Stop()
	ReloadAnim:Stop()
	ShootAnim:Stop()
	DrawAnim:Stop()
	
	mouse.Icon = ""
	snipergui.Visible = false
	gui.Visible = false
	shootgui.Visible = false
	gui.Help.Visible = false
	
	Camera.FieldOfView = 70	
	player.CameraMode = Enum.CameraMode.Classic
	player.CameraMinZoomDistance = offset
	player.CameraMinZoomDistance = .5
	scope.Visible = false
	UserInputService.MouseDeltaSensitivity = 1
	
	-- Turn off both guide/button
	-- Turn off sniper scope, back to third person, FOV back to normal
end)

mouse.Button1Down:Connect(function()
	local mobile = UserInputService.TouchEnabled

	if tool.Parent == player.Character and not mobile then
    	if (Ammo.Value > 0) and not reloading and not shootingDB and animDone then
			shootingDB = true
			ShootAnim:Play()
			ShootAnim:AdjustSpeed(1.2)
			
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
			 
			local ray = Ray.new(tool.Tip.CFrame.Position, (mouse2 - tool.Tip.CFrame.Position).unit * 800)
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

			remote:FireServer(mouse2, tool)

--			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(1),0,0)
			
			local distance = (tool.Tip.CFrame.p - position).magnitude
			beam.Size = Vector3.new(0.05, 0.05, distance)
			beam.CFrame = CFrame.new(tool.Tip.CFrame.p, position) * CFrame.new(0, 0, -distance / 2)
					 
			game:GetService("Debris"):AddItem(beam, .05)
			
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 8"
            wait(1)
			shootingDB = false
		end
    end
end)

UserInputService.TouchTapInWorld:Connect(function(pos, IsGUI)
	if tool.Parent == player.Character then
    	if (Ammo.Value > 0) and not reloading and not shootingDB and not IsGUI and animDone and not zoomed then
			shootingDB = true
			ShootAnim:Play()
			ShootAnim:AdjustSpeed(1.2)
		
			module.MobileSniper(pos, tool)
			
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 8"
            wait(1)
			shootingDB = false
		end
	end
end)

Ammo.Changed:Connect(function()
	if Ammo.Value == 0 then
		reloading = true
		reloadRemote:FireServer(tool, "MAC-10")
		ReloadAnim:Play()
		ReloadAnim:AdjustSpeed(1.5)
		wait(1.5)
		Ammo.Value = shots
		reloading = false
		reloadRemote:FireServer(tool, "MAC-10")
		TextLabel.Text = Ammo.Value.." / 8"
	end
end)

UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.X and tool.Parent == player.Character then
		local head = player.Character.Head
		
		if not zoomed then
			zoomed = true
			offset = (Camera.CFrame.Position - head.Position).Magnitude
			player.CameraMode = Enum.CameraMode.LockFirstPerson
			Camera.FieldOfView = 10
			scope.Visible = true
			mouse.Icon = "rbxassetid://4813306869"
			UserInputService.MouseDeltaSensitivity = .1
		else
			zoomed = false
			Camera.FieldOfView = 70	
			player.CameraMode = Enum.CameraMode.Classic
			player.CameraMinZoomDistance = offset
			player.CameraMinZoomDistance = .5
			scope.Visible = false
			mouse.Icon = "rbxassetid://3982173194"
			UserInputService.MouseDeltaSensitivity = 1
		end
	end
end)

snipergui.TextButton.MouseButton1Down:Connect(function()
	if tool.Parent == player.Character then
		local head = player.Character.Head
		
		if not zoomed then
			zoomed = true
			offset = (Camera.CFrame.Position - head.Position).Magnitude
			player.CameraMode = Enum.CameraMode.LockFirstPerson
			Camera.FieldOfView = 10
			scope.Visible = true
			shootgui.Visible = true
			UserInputService.MouseDeltaSensitivity = .1
		else
			zoomed = false
			Camera.FieldOfView = 70	
			player.CameraMode = Enum.CameraMode.Classic
			player.CameraMinZoomDistance = offset
			player.CameraMinZoomDistance = .5
			scope.Visible = false
			shootgui.Visible = false
			UserInputService.MouseDeltaSensitivity = 1
		end
	end
end)


shootgui.TextButton.MouseButton1Down:Connect(function()
	if tool.Parent == player.Character then
    	if (Ammo.Value > 0) and not reloading and not shootingDB and animDone and zoomed then
			shootingDB = true
			ShootAnim:Play()
			ShootAnim:AdjustSpeed(1.2)
			
			local X = Camera.ViewportSize.X/2
			local Y = Camera.ViewportSize.Y/2
		
			module.MobileSniperButton(X, Y, tool)
			
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 8"
            wait(1)
			shootingDB = false
		end
	end
end)