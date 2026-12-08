-- Parsing the input
ulocations = {}
locations = {}
movement = {}
between = {}

f = io.open("puzzle.txt")
line = f:read("*line")
while line do
    for L,X,Y in line:gmatch("(%u+) is at (%d+),(%d+)") do
        locations[L] = {tonumber(X),tonumber(Y)}
    end
    for L,A,B in line:gmatch("(%u+) is between (%u+) and (%u+)") do
        between[L] = {A,B}
        table.insert(ulocations, L)
    end
    for L,X,Y,A in line:gmatch("(%u+) is ([%+%-]%d+),([%+%-]%d+) from (%u+)") do
        movement[L] = {X,Y,A}
        table.insert(ulocations, L)
    end

    line = f:read("*line")
end 

-- 
-- Part 1
--

function solve(location)
    local dep = {}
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
                    if not dep[a] then  
                        i = i+1
                        toDo[i] = a
                    end
                    if not dep[b] then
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

function solveAll(t)
    for _,e in pairs(t) do
        solve(e)
    end
end

function getAmplitude(locations)
    local minX,minY,maxX,maxY
    for _,l in pairs(locations) do
        local x,y = l[1],l[2]
        if not minX or x < minX then minX = x end
        if not maxX or x > maxX then maxX = x end
        if not minY or y < minY then minY = y end
        if not maxY or y > maxY then maxY = y end
    end 
    return minX,minY,maxX,maxY
end

solveAll(ulocations)
a,b,c,d = getAmplitude(locations)
print(a,b,c,d)

--res = solve("X")
--print("Part 2 : "..math.floor(res[1])..","..math.floor(res[2]))
