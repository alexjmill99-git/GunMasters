local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local StarterGui = game:GetService("StarterGui")

local Size = script.Parent.Parent.Size
local player = game.Players.LocalPlayer

local gui = script.Parent.Parent.Parent.Parent
local Camera = workspace.CurrentCamera
local db = true

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if db then
		local tutorial = module.playerData.Misc.Tutorial
		local tutorial2 = module.playerData.Misc.Tutorial2
		local tutorial3 = module.playerData.Misc.Tutorial3
		
		gui.Enabled = false
		if tutorial then
			script.Parent.Parent.Parent.Stop.Value = true
			
			player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui").Enabled = true
			player:WaitForChild("PlayerGui"):WaitForChild("Ad").Enabled = true
			
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
--			StarterGui:SetCore("TopbarEnabled", true)
			
			if not tutorial2 then
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial").LocalScript.Disabled = false
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial2").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial2").LocalScript.Disabled = false
			end
			
			if not tutorial3 and tutorial2 then
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial").LocalScript.Disabled = false
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial2").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial2").LocalScript.Disabled = false
			end
			
			Camera.CameraType = Enum.CameraType.Custom
			Camera.CameraSubject = player.Character.Humanoid
		else
			script.Parent.Parent.Parent.Stop.Value = true
			Camera.CFrame = workspace:WaitForChild("Tutorial").ShopCam.CFrame
			player:WaitForChild("PlayerGui"):WaitForChild("Tutorial").Enabled = true
			
			if not tutorial2 then
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial").LocalScript.Disabled = false
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial2").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("WepSelect"):WaitForChild("Tutorial2").LocalScript.Disabled = false
			end
			
			if not tutorial3 and tutorial2 then
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial").LocalScript.Disabled = false
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial2").Visible = true
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("GunFrame"):WaitForChild("Tutorial2").LocalScript.Disabled = false
			end
			
			for i = 3,1,-1 do
				player:WaitForChild("PlayerGui"):WaitForChild("Tutorial").Shop.Next.TextButton.Text = i
				wait(1)
			end
			player:WaitForChild("PlayerGui"):WaitForChild("Tutorial").Shop.Next.TextButton.Text = "Next"
			player:WaitForChild("PlayerGui"):WaitForChild("Tutorial").Shop.Done.Value = true
		end
		wait(10)
		db = true
	end
end)

