local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local Main = script.Parent.Parent.Parent

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	script.Parent.Parent.Parent.Open.Value = false
	Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, 1, false)
end)