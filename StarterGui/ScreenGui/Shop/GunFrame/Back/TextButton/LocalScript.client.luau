local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local Back = script.Parent.Parent
local WepSelect = script.Parent.Parent.Parent.WepSelect
local GunFrame = script.Parent.Parent.Parent

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	WepSelect.Visible = true
	for i,v in pairs(GunFrame:GetChildren()) do
		if (v.Name ~= "WepSelect") and (v.Name ~= "Background") then
			v.Visible = false
		end
	end
end)