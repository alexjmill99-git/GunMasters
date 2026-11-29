local Done = script.Parent.Parent.Parent.Done
local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local TweenService = game:GetService("TweenService")
local Tutorial = script.Parent.Parent.Parent.Parent
local CurrentFrame = Tutorial.Shop
local NextFrame = Tutorial.Sell

local Size = script.Parent.Parent.Size
local player = game.Players.LocalPlayer

local Camera = workspace.CurrentCamera
local NextCam = workspace.Tutorial.SellCam

local db = true

local goal = {CFrame = NextCam.CFrame}

local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)

local tween = TweenService:Create(Camera, tweenInfo, goal)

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
				tween:Play()
				wait(1)
				CurrentFrame.Visible = false
				NextFrame.Visible = true
				for i = 3,1,-1 do
					NextFrame.Next.TextButton.Text = i
					wait(1)
				end
				NextFrame.Done.Value = true
				NextFrame.Next.TextButton.Text = "Next"
			end
			wait(1)
		db = true
	end
end)