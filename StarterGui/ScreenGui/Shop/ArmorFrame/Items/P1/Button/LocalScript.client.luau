local module = require(game:GetService("ReplicatedStorage").LocalModule)
local moduleValues = require(game:GetService("ReplicatedStorage").ItemValues)

local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local Value = "ArmorUpgrade1"
local Level = "Level 1"
local PrecisionBefore = moduleValues.items[Value]["Max"]
local CostBefore = moduleValues.items[Value]["Cost"]

suffix_list = { "", "K", "M", "B", "T" }

--- string number.format(number num, number idp = 0)
-- formats a number and leaves `idp` decimal places in the resulting mantissa and uses `suffix_list` for suffixes
function format(num, idp)
    idp = idp or 0
    
    local exponent = math.log10(math.max(1, math.abs(num)))
    local lower = exponent%3
    local suffix_idx = math.floor(exponent/3) + 1
    local suffix = suffix_list[suffix_idx] or "e+" .. math.floor(exponent)
    
    return math.floor(num / 10^(exponent-lower-idp))/(10^idp) .. suffix
end

local Precision = format(PrecisionBefore, 4).." Max HP"
local Cost = format(CostBefore, 4).." Cost"

local db = true


script.Parent.MouseEnter:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(57, 255, 35)
	Hover:Play()
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(255, 255, 255)
end)

script.Parent.MouseButton1Down:Connect(function()
	if db == true then
	db = false
	Click:Play()
	
	local owned = module.playerData["ArmorMenu"][Value]
	
	local details = script.Parent.Parent.Parent.Parent.Details
	details.Level.Text = Level
	details.Amount.Text = Precision
	details.Cost.Text = Cost
	details.Item.Value = Value

	if owned then
		details.Purchase.Visible = false
		details.Owned.Visible = true
	else
		details.Owned.Visible = false
		details.Purchase.Visible = true
	end
	
		wait(.5)
		db = true
	end
end)
