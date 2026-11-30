local FormatNumber = {}

local SUFFIXES = {"", "K", "M", "B", "T", "Qa", "Qi"}

function FormatNumber.Format(val: number): string
    if not val or val == 0 then return "0" end
    if val < 0 then return "-" .. FormatNumber.Format(-val) end
    if val < 1000 then return string.format("%d", math.floor(val)) end

    local exp = math.floor(math.log10(val) / 3)
    if exp > #SUFFIXES - 1 then exp = #SUFFIXES - 1 end

    local scaled = val / (10 ^ (exp * 3))
    if scaled >= 100 then
        return string.format("%.0f%s", scaled, SUFFIXES[exp + 1])
    elseif scaled >= 10 then
        return string.format("%.1f%s", scaled, SUFFIXES[exp + 1])
    else
        return string.format("%.2f%s", scaled, SUFFIXES[exp + 1])
    end
end

function FormatNumber.FormatWithCommas(amount: number): string
    local formatted = tostring(math.floor(amount))
    while true do  
        local k
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if k == 0 then break end
    end
    return formatted
end

return FormatNumber
