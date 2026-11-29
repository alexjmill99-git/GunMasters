local Done = script.Parent.Parent.Parent.Done
local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local StarterGui = game:GetService("StarterGui")
local TutorialRemote = game:GetService("ReplicatedStorage"):WaitForChild("Tutorial")

local TweenService = game:GetService("TweenService")
local Tutorial = script.Parent.Parent.Parent.Parent

local CurrentFrame = Tutorial.Shooting

local Camera = workspace.CurrentCamera

local Size = script.Parent.Parent.Size
local player = game.Players.LocalPlayer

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
		db = false
			if Done.Value then
				CurrentFrame.Visible = false
				Tutorial.Enabled = false
				
				Tutorial.Shooting.Visible = false
				Tutorial.Shop.Visible = true
				
				player:WaitForChild("PlayerGui"):WaitForChild("ScreenGui").Enabled = true
				player:WaitForChild("PlayerGui"):WaitForChild("Ad").Enabled = true
				
				StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
				StarterGui:SetCore("TopbarEnabled", true)
				
				TutorialRemote:FireServer()
				
				Camera.CameraType = Enum.CameraType.Custom
				Camera.CameraSubject = player.Character.Humanoid
				
				for i,v in pairs(Tutorial:GetDescendants()) do
					if v:IsA("BoolValue") then
						v.Value = false
					end
				end
			end
			wait(1)
		db = true
	end
end)