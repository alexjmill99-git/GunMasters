local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local rs = game:GetService("ReplicatedStorage")
local remote = rs:WaitForChild("CodeEvent")
local codeBox = script.Parent.Parent.Parent.Panel.PanelHere.TextBox
local validCode = false

local plr = game.Players.LocalPlayer
local alert = script.Parent.Parent.Parent.Panel.ChangeThis
local Size = script.Parent.Parent.Size



local codeAndGear = {
	["ExampleCode"] = "Gems"
}

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if codeBox.Text ~= "Type Your Code Here!" then
		local textEntered = codeBox.Text
		for key, value in pairs (codeAndGear) do
			if textEntered:lower() == key:lower() and not module.playerData["Misc"]["Code3"] then
				remote:FireServer(value)
				textEntered = ""
				alert.Text = "Success!"
				wait(.5)
				alert.Text = "You have been given 10,000 gems!"
				wait(.5)
			elseif textEntered:lower() == key:lower() and module.playerData["Misc"]["Code3"] then
				textEntered = ""
				alert.Text = "You cannot use this twice!"
				wait(.5)
			elseif textEntered:lower() ~= key:lower() then
				textEntered = ""
				alert.Text = "Incorrect code!"
				wait(.5)
			end
		end

		wait(1)
		alert.Text = "Type your code in the box above!"
	end
end)