local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local remote = game:GetService("ReplicatedStorage"):WaitForChild("ShopRemote")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("Tutorial")

local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextGui")
local Purchase = script.Parent.Parent
local GunFrame = script.Parent.Parent.Parent.Parent

local Equipped = script.Parent.Parent.Parent.Equipped
local Robux = script.Parent.Parent.Parent.Robux
local Size = script.Parent.Parent.Size

local db = true

local function warning()
	local Warning = script.Parent.Parent.Parent.Parent.Parent.Parent.Warning
	Warning.TextLabel.Text = "Not enough money!"
	Warning.Visible = true
					
	local tweenInfo1 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	local tween1 = game:GetService("TweenService"):Create(Warning, tweenInfo1, {Position = UDim2.new(0.4,0,Warning.Position.Y.Scale,0)})
	
	local tweenInfo2 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	local tween2 = game:GetService("TweenService"):Create(Warning, tweenInfo2, {Position = UDim2.new(-2,0,Warning.Position.Y.Scale,0)})
					
	tween1.Completed:Connect(function()
		wait(.75)
		tween2:Play()
	end)
					
	tween1:Play()
					
	tween2.Completed:Connect(function()
		Warning.Visible = false
		Warning.Position = UDim2.new(1.5,0,0.7,0)		
	end)
end

local function tutorial()
	if not module.playerData.Misc.Tutorial3 then
		GunFrame.Tutorial.Visible = false
		GunFrame.Tutorial.LocalScript.Disabled = true
		GunFrame.Tutorial2.Visible = false
		GunFrame.Tutorial2.LocalScript.Disabled = true
		remote2:FireServer("Pistols")
	end
end

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	local GunType = script.Parent.Parent.Parent.GunType
	local Gun = script.Parent.Parent.Parent.Gun
	local Upgrade = script.Parent.Parent.Parent.Upgrade
	
	if GunType.Value ~= "" and Gun.Value ~= "" and Upgrade.Value ~= "" then
		local owned = module.playerData["Guns"][GunType.Value][Gun.Value][Upgrade.Value]
		local money = module.playerData["Stats"].Money
		local GunCost = itemTable.items[GunType.Value][Gun.Value][Upgrade.Value].Cost
	
		if db and (not owned) then
			db = false
				if (money >= GunCost) then
					remote:FireServer(GunType.Value,Gun.Value,Upgrade.Value)
					wait(.2)
				else
					warning()
					wait(1.25)
				end
			db = true
		end
	end
end)

unlockRemote.OnClientEvent:Connect(function()
	local GunType = script.Parent.Parent.Parent.GunType
	local ItemsFrame = script.Parent.Parent.Parent.Parent[GunType.Value]
	local unlock = script.Parent.Parent.Parent.Unlock
	
	local match = unlock.Value:match("%d+$")
	local numb = match + 1
	
	unlock.Value = ""
	Purchase.Visible = false
	Robux.Visible = false
	Equipped.Visible = true
	
	if GunType.Value == "Pistols" then		
		if numb < 25 then
			tutorial()
			ItemsFrame:FindFirstChild("P"..numb).Ambient = Color3.fromRGB(200,200,200)
			ItemsFrame:FindFirstChild("P"..numb).LightColor = Color3.fromRGB(200,200,200)
			ItemsFrame:FindFirstChild("P"..numb):FindFirstChild("Button").Visible = true
		end
	else
		if numb < 26 then
			ItemsFrame:FindFirstChild("P"..numb).Ambient = Color3.fromRGB(200,200,200)
			ItemsFrame:FindFirstChild("P"..numb).LightColor = Color3.fromRGB(200,200,200)
			ItemsFrame:FindFirstChild("P"..numb):FindFirstChild("Button").Visible = true
		end
	end
end)