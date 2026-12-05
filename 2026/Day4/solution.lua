-- Reading the input
codes = {}
code = ""
f = io.open("puzzle.txt")
line = f:read("*line")
while line do
    table.insert(codes, line)
    for c in line:gmatch(".") do
        if c ~= "\n" and c~="\r" then 
            code = code .. c
        end
    end
    line = f:read("*line")
end

--
-- Part 1
--

function slice(seq, n)
    local slices = {}
    local i = 1
    local islice = {}
    while i <= #seq do
        table.insert(islice, seq:sub(i,i))
        if i%n == 0 then
            table.insert(slices, islice)
            islice = {}
        end
        i = i + 1
    end
    if #islice > 0 then table.insert(slices, islice) end
    return slices
end

function checkslice(seq, n)
    local slices  = slice(seq,n)
    local state = {}
    for _,sl in pairs(slices) do
        for i,c in pairs(sl) do
            if c and c ~= "?" then
                if state[i] then
                    if state[i] ~= c then return false end
                else
                    state[i] = c
                end
            end
        end
    end
    return true
end

function findSequenceBound(seq)
    for i=1,#seq do
        if checkslice(seq, i) then return i end
    end
    return nil
end

function findSequencesSum(codes)
    local res = 0
    for _,seq in pairs(codes) do
        res = res + findSequenceBound(seq)
    end
    return res
end

print("Part 1 : "..findSequencesSum(codes))

--
--  Part 2
--

print("Part 2 : "..findSequenceBound(code))