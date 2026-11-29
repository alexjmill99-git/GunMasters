local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Shop = script.Parent.Parent.Parent
local Size = script.Parent.Parent.Size

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	Shop.ArmorFrame.Visible = false
	Shop.GunFrame.Visible = false	
	Shop.PrecisionFrame.Visible = true
end)