-- Parsing the input
numbers = {}
f = io.open("puzzle.txt")
line = f:read("*line")
while(line) do
    table.insert(numbers, tonumber(line))
    line = f:read("*line")
end

-- Part 1
groups = {}
for _,n in pairs(numbers) do
    if groups[n] then
        groups[n] = groups[n] + 1
    else
        groups[n] = 1
    end
end

data = {}
for i,n in pairs(groups) do
    table.insert(data, {i,n})
end

table.sort(data, function(a,b) return a[2] > b[2] end)
result = data[1][1] * data[2][1] * data[3][1]
print("Part 1 : ".. result)

-- Part 2
table.sort(data, function(a,b) return a[2] < b[2] end)
result = data[1][1] * data[2][1] * data[3][1]
print("Part 2 : ".. result)
