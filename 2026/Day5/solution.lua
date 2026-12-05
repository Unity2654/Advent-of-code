-- Button functions
function single(A)
    return function(input) if input ==  0 then return A else return tonumber(input..A) end end
end

function times(A)
    return function(input) return A * input end
end

function divide(A)
    return function(input) return math.floor(input / A) end
end

function arrow(A,B)
    return function(input)
        local i = ""..input
        local r = ""
        for e in i:gmatch(".") do 
            if tonumber(e) == A then r = r..B 
            else r = r..e end
        end
        return tonumber(r)
    end
end

function oct()
    return function(input) 
        if input == 0 then return 0 end
        local x = input
        local r = ""
        while x > 0 do 
            r = (x%8)..r
            x =  math.floor(x/8) 
        end
        return tonumber(r) 
    end
end

function bksp()
    return function(input) 
        local a = input..""
        a = a:sub(1,#a-1)
        if #a == 0 then return 0 end
        return tonumber(a)
    end 
end

-- Parsing the input 
buttons = {}
f = io.open("puzzle.txt")
text = f:read("*all")
for P in text:gmatch("%[%d%]") do for A in P:gmatch("%d") do table.insert(buttons,single(tonumber(A))) end end
for P in text:gmatch("%[%*%d%]") do for A in P:gmatch("%d") do table.insert(buttons,times(tonumber(A))) end end
for P in text:gmatch("%[/%d%]") do for A in P:gmatch("%d") do table.insert(buttons,divide(tonumber(A))) end end
for P in text:gmatch("%[%d%->%d%]") do 
    local A,B
    for E in P:gmatch("%d") do if not A then A = tonumber(E) else B = tonumber(E) end end
    table.insert(buttons,arrow(A, B)) 
end
for _ in text:gmatch("%[oct%]") do table.insert(buttons, oct()) end
for _ in text:gmatch("%[bksp%]") do table.insert(buttons, bksp()) end

--
-- Part 1
--

function getAllNumbersCapped(depth, number, maxdepth, resultset)
    if depth == maxdepth then return {} end
    for i,b in pairs(buttons) do
        local n = b(number)
        resultset[n] = 1
        getAllNumbersCapped(depth+1, n, maxdepth, resultset)
    end
end 

function sum(result)
    local r = 0
    for e,_ in pairs(result) do r = r + e end
    return r
end 

local res = {}
getAllNumbersCapped(0,0,3,res)
print("Part 1 : "..sum(res))

--
-- Part 2
--

function getAllNumbers(number, resultset)
    for _,b in pairs(buttons) do
        local n = b(number)
        if not resultset[n] and #(n.."") <= 4 then 
            resultset[n] = 1
            getAllNumbers(n, resultset) 
        end
    end
end 

local res = {}
getAllNumbers(0,res)
print("Part 2 : "..sum(res))