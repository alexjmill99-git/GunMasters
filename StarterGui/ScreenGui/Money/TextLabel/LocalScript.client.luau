local player = game.Players.LocalPlayer

local Money = player:WaitForChild("Stats").Money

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

local Money2 = format(Money.Value, 2)
script.Parent.Text = Money2

Money.Changed:Connect(function()
	local Money2 = format(Money.Value, 2)
	script.Parent.Text = Money2
end)