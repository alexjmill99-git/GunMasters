local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = UDim2.new(0.071, 0, 0.105, 0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = UDim2.new(0.065, 0, 0.092, 0)
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	local Main = script.Parent.Parent.Parent
	script.Parent.Parent.Parent.Open.Value = false
	Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, 1, false)
end)