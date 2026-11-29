local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage"):WaitForChild("BattleRoyaleRemote")
local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")
local UserInputService = game:GetService("UserInputService")

local shots = 6
local Ammo = script.Parent:WaitForChild("Ammo")

local toolName = script.Parent.Name
local mouse = player:GetMouse()
local reloading = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
local TextLabel = gui.TextLabel
local Camera = workspace.CurrentCamera
local Animations = script.Parent:WaitForChild("Animations")

local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

local IdleAnim = hum:LoadAnimation(Animations.Idle)
local ReloadAnim = hum:LoadAnimation(Animations.Reload)
local ShootAnim = hum:LoadAnimation(Animations.Shoot)

tool.Equipped:Connect(function(mouse)
	IdleAnim:Play()
	TextLabel.Text = Ammo.Value.." / 6"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true
end)

tool.Unequipped:Connect(function()
	IdleAnim:Stop()
	ShootAnim:Stop()
	mouse.Icon = ""
	gui.Visible = false
end)

local shootingDB = false

mouse.Button1Down:Connect(function()
	local mobile = UserInputService.TouchEnabled
	
	
	if tool.Parent == player.Character then
    if (Ammo.Value > 0) and not reloading and not shootingDB and not mobile then
			shootingDB = true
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
			end
			 
			local ray = Ray.new(tool.Tip.CFrame.Position, (mouse2 - tool.Tip.CFrame.Position).unit * 300)
			local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)

			local beam = Instance.new("Part")
			beam.BrickColor = BrickColor.new("Gold")
			beam.FormFactor = "Custom"
			beam.Material = "Neon"
			beam.Transparency = 0.25
			beam.Anchored = true
			beam.Locked = true
			beam.CanCollide = false
			beam.Parent = workspace

			remote:FireServer(mouse2, tool)

			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(1),0,0)
			
			local distance = (tool.Tip.CFrame.p - position).magnitude
			beam.Size = Vector3.new(0.05, 0.05, distance)
			beam.CFrame = CFrame.new(tool.Tip.CFrame.p, position) * CFrame.new(0, 0, -distance / 2)
					 
			game:GetService("Debris"):AddItem(beam, .05)
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 6"
            wait(1)
			shootingDB = false
		end
    end
end)

local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local camera = workspace.CurrentCamera

UserInputService.TouchTapInWorld:Connect(function(pos, IsGUI)
	if tool.Parent == player.Character then
    	if (Ammo.Value > 0) and not reloading and not shootingDB and not IsGUI then
			shootingDB = true
			ShootAnim:Play()
		
			module.MobileBR(pos, tool)
			
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 6"
            wait(1/2)
			shootingDB = false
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
		TextLabel.Text = Ammo.Value.." / 6"
	end
end)
