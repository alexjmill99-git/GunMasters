local player = game.Players.LocalPlayer

local Precision = player:WaitForChild("leaderstats").Precision

local MaxPrec = player.Stats.MaxPrecision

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

local MaxPrecision1 = format(MaxPrec.Value, 2)
local Precision1 = format(Precision.Value, 2)
script.Parent.Text = Precision1.." / "..MaxPrecision1

Precision.Changed:Connect(function()
	local MaxPrecision1 = format(MaxPrec.Value, 2)
	local Precision1 = format(Precision.Value, 2)
	script.Parent.Text = Precision1.." / "..MaxPrecision1
end)

MaxPrec.Changed:Connect(function()
	local MaxPrecision1 = format(MaxPrec.Value, 2)
	local Precision1 = format(Precision.Value, 2)
	script.Parent.Text = Precision1.." / "..MaxPrecision1
end)



-- 