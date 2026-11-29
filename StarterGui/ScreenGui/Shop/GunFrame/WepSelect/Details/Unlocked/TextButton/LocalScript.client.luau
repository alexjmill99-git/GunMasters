local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local Gun = script.Parent.Parent.Parent.Gun
local Shop = script.Parent.Parent.Parent.Parent.Parent
local remote = game:GetService("ReplicatedStorage"):WaitForChild("Tutorial")

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	Shop.WepSelect.Visible = false
	Shop.Back.Visible = true
	Shop[Gun.Value].Visible = true
	Shop.Details.Visible = true
	if not module.playerData.Misc.Tutorial2 then
		Shop.WepSelect.Tutorial.Visible = false
		Shop.WepSelect.Tutorial.LocalScript.Disabled = true
		Shop.WepSelect.Tutorial2.Visible = false
		Shop.WepSelect.Tutorial2.LocalScript.Disabled = true
		remote:FireServer("Guns")
	end
	
	if not module.playerData.Misc.Tutorial3 then
		Shop.Tutorial.Visible = true
		Shop.Tutorial.LocalScript.Disabled = false
		Shop.Tutorial2.Visible = true
		Shop.Tutorial2.LocalScript.Disabled = false
	end
end)