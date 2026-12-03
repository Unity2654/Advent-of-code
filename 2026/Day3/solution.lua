-- Parsing the input
grid = {}
f = io.open("puzzle.txt")
line = f:read("*line")
while line do
    l = {}
    for e in line:gmatch(".") do
        if e == "." or e == "#" then
            table.insert(l,e)
        end
    end
    table.insert(grid, l)
    line = f:read("*line")
end

--
-- Part 1
--

function findLine(start, g, direction)
    local curr = {start[1]+direction[1], start[2]+direction[2]}
    local res = {}
    while g[curr[1]] and g[curr[1]][curr[2]] do
        if g[curr[1]][curr[2]] == "#" then
            table.insert(res,{curr[1],curr[2]})
        end
        curr = {curr[1]+direction[1], curr[2]+direction[2]}
    end
    return res
end

function countSquares(start, g)
    local squares = 0

    -- Iterating down, then right
    for i=start[1],#g do
        for j=start[2],#g[1] do
            if g[i][j] == "#" then
                local trees = findLine({i,j}, g, {0,1})
                for _,t in pairs(trees) do
                    local d = t[2] - j
                    if g[i + d] and g[i+d][j] == "#"
                    and g[i+d] and g[i+d][t[2]] == "#" then
                        squares = squares + 1
                    end
                end
            end
        end
    end
    return squares
end

print("Part 1 : "..countSquares({1,1}, grid))


--
-- Part 2
--

function enumPossiblePairs(g)
    local possPairs = {}
    for i=1,#g do
        for j=1,#g[1] do
            for ii=1,#g do
                for jj=1,#g do
                    if ii > i and jj >= j and g[i][j] == "#" and g[ii][jj] == "#" then
                        table.insert(possPairs, {{i,j},{ii,jj}})
                    end
                end
            end
        end
    end
    return possPairs
end

function isRotatedSquare(g, v1, v2)
    local dx = v2[1] - v1[1]
    local dy = v2[2] - v1[2]
    return g[v1[1]-dy] and g[v1[1]-dy][v1[2]+dx] == "#" and g[v2[1]-dy] and g[v2[1]-dy][v2[2]+dx] == "#"
end

function countSquaresRotated(start,g)
    local squares = 0
    local possPairs = enumPossiblePairs(g)
    for _,p in pairs(possPairs) do
        if isRotatedSquare(g,p[1],p[2]) then
            squares = squares + 1
        end
    end
    return squares
end

print("Part 2 : "..countSquaresRotated({1,1}, grid))
