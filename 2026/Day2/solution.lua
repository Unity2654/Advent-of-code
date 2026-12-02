-- Parsing the input file
f = io.open("puzzle.txt")
waypoints = {}
text = f:read("*all")

for c in text:gmatch("%a") do
    table.insert(waypoints,c)
end

--
-- Part 1
--

wpValues = {}
wp = "roygbv"
N = 0
for c in wp:gmatch(".") do
    wpValues[c] = N
    N = N+1
end

function computeDistance(waypoints)
    local D = 0
    local current = "r"
    for _,w in pairs(waypoints) do
        vcurr = wpValues[current]
        vcalc = wpValues[w]
        D = D + vcalc - vcurr
        if vcalc <= vcurr then
            D = D + N
        end
        current = w
    end
    return D
end

print("Part 1 : "..computeDistance(waypoints))

--
-- Part 2
--

wpValues["r"] = N

table.sort(waypoints, function(a,b) return wpValues[b] < wpValues[a] end)
for _,v in pairs(waypoints) do
    io.write(v)
end
print()

print("Part 2 : "..computeDistance(waypoints))
