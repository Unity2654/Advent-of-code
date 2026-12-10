--  Parsing the input
f = io.open("puzzle.txt")

line = f:read("*line")
i, j = line:find(" (%l+)")
seed = line:sub(i+1, j) 

line = f:read("*line")
i, j = line:find(" (%d+)")
start = tonumber(line:sub(i, j))

line = f:read("*line")
i, j = line:find(" (%d+)")
length = tonumber(line:sub(i, j))

--
-- Part 1
--
local p1 = seed

function loop(seed, expectedL)
    local l = #seed
    local step = 1
    while l < expectedL do
        local part = seed:sub(step, step+step-1)
        part = part:reverse()
        seed = seed..part
        l = l + #part
        step = step + 1
    end
    return seed
end

res = loop(p1, start+length)
print("Part 1 : "..res:sub(start, start+length-1))

--
--  Part 2 
--

start = start + 100000000000000
local p2 = seed

function round(n)
    return math.ceil(n)
end

function getStepLength(seed, step)
    return round((step*step + step)/2+#seed)
end

function solveStepLocation(seed, position)
    local delta = 1 + 8*position-8*#seed
    if delta < 0 then return 0 end
    local rdelta = math.sqrt(delta)
    local s1,s2 = (-1 + rdelta)/2,(- 1 - rdelta)/2
    if s1 >= 0 then return round(s1) end
    return round(s2)
end

function predictStepLocation(seed, position)
    local est = solveStepLocation(seed, position)
    if getStepLength(seed,est) < position then return est+1 end
    return est
end

function predictPreviousLocation(seed, position)
    local step = predictStepLocation(seed, position)
    if step == 0 then print() return position end
    local posS = position - getStepLength(seed, step-1)
    return 2*step-posS
end

function predictCharacter(seed, position)
    local step,pos = 1,position
    repeat
        pos =  predictPreviousLocation(seed, pos)
        step = predictStepLocation(seed,pos)
    until step==0
    return seed:sub(pos,pos)
end

function findPassWord(seed, start, length)
    local passwd = ""
    for i=start, (start+length-1) do
        local c = predictCharacter(seed,i)
        passwd = passwd..c
    end
    return passwd
end


print("Part 2 : "..findPassWord(seed,start, length))