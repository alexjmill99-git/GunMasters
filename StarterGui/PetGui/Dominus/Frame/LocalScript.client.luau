local Comp = script.Parent:WaitForChild("Computer")
local Phone = script.Parent:WaitForChild("Phone")
local UserInputService = game:GetService("UserInputService")

if (UserInputService.KeyboardEnabled) then
	Comp.Visible = true
	Phone.ImageButton.LocalScript.Disabled = true
elseif (UserInputService.TouchEnabled) then
	Phone.Visible = true
	Comp.TextButton.LocalScript.Disabled = true
end
