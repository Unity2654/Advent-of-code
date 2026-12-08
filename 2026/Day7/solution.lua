require("System")
-- Parsing the input
locations = {}
movement = {}
between = {}

function addToSubArray(t, index, element)
    if not t[index] then t[index] = {} end
    table.insert(t[index],element)
end

f = io.open("smallPuzzle.txt")
line = f:read("*line")
while line do
    for L,X,Y in line:gmatch("(%u+) is at (%d+),(%d+)") do
        locations[L] = {tonumber(X),tonumber(Y)}
    end
    for L,A,B in line:gmatch("(%u+) is between (%u+) and (%u+)") do
        between[L] = {A,B}
    end
    for L,X,Y,A in line:gmatch("(%u+) is ([%+%-]%d+),([%+%-]%d+) from (%u+)") do
        movement[L] = {X,Y,A}
    end
    line = f:read("*line")
end 

-- 
-- Part 1
--

function solve(location)
    local toDo = {location}
    local i = 1
    while i > 0 do
        local curr = toDo[i]
        if locations[curr] then
            i = i-1
        else
            if movement[curr] then
                local m = movement[curr][3]
                if not locations[m] then
                    i = i+1
                    toDo[i] = m
                else
                    local X,Y = movement[curr][1],movement[curr][2]
                    local XX,YY = locations[m][1],locations[m][2]
                    locations[curr] = {X+XX, Y+YY}
                    i = i-1
                end
            else if between[curr] then
                local a,b = between[curr][1],between[curr][2]
                if locations[a] and locations[b] then
                    local X,Y = locations[a][1], locations[a][2]
                    local XX,YY = locations[b][1], locations[b][2]
                    locations[curr] = {(X+XX)/2, (Y+YY)/2}
                else
                    if not locations[a] then  
                        i = i+1
                        toDo[i] = a
                    end
                    if not locations[b] then
                        i = i+1
                        toDo[i] = b
                    end
                end 
            else
                return nil
            end end
        end
    end
    return locations[location]
end 

local res = solve("SHOVEL")
print("Part 1 : "..math.floor(res[1])..","..math.floor(res[2]))

--
-- Part 2
--