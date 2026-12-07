require "PriorityQueue";
-- Parsing the input
graph = {}
f = io.open("smallPuzzle.txt")
line = f:read("*line")
while line do
    local sel = nil
    local connect = {}
    for l in line:gmatch("%d+") do
        if not sel then 
            sel = tonumber(l)
        else
            table.insert(connect, tonumber(l))
        end
    end
    if sel then graph[sel] = connect end
    line = f:read("*line")
end

--
-- Part 1
--

function findCorners(graph)
    local corners = {}
    for i,t in pairs(graph) do
        if #t == 2 then table.insert(corners, i) end
    end
    return corners
end

function contains(t, e)
    for _,ee in pairs(t) do 
        if e == ee then return true end
    end
    return false
end

function completeGraph(graph)
    for node,adj in pairs(graph) do
        for _,neigh in pairs(adj) do
            if not graph[neigh] then graph[neigh] = {} end
            if not contains(graph[neigh], node) then
                table.insert(graph[neigh], node)
            end
        end
    end
end
completeGraph(graph)

function BFS(graph,start)
    local level,seen = {},{}
    local toDo = {start}
    local i = 1
    level[start]= 0
    while toDo[i] do
        local curr = toDo[i]
        i = i + 1
        if not seen[curr] then
            seen[curr] = true
            local adj = graph[curr]
            for _,node in pairs(adj) do
                if (not level[node]) or level[node] > (level[curr] + 1) then
                    level[node] = level[curr] + 1
                end
                table.insert(toDo,node)
            end
        end
    end
    return level
end

function getDiagLength(dist,corners)
    local m = 0
    for _,c in pairs(corners) do
        if dist[c] > m then m = dist[c] end
    end
    return m
end

function getIntersection(table1, table2)
    local intersection = {}
    for _,e in pairs(table1) do
        if contains(table2,e) then 
            table.insert(intersection, e)
        end
    end
    return intersection
end

function getCenter(graph)
    local corners = findCorners(graph)
    local diags = {}
    for i,c in pairs(corners) do
        local dist = BFS(graph, c)
        local diagLength = getDiagLength(dist, corners)
        local diag = {}
        for i,d in pairs(dist) do
            if d == math.floor(diagLength/2) then table.insert(diag,i) end
        end
        diags[i] = diag
    end
    local gint = getIntersection(diags[1],diags[2])
    gint = getIntersection(gint,diags[3])
    gint = getIntersection(gint,diags[4])
    return gint[1]
end

print("Part 1 : "..getCenter(graph))

--
-- Part 2
--

--local coord = {} coord[1]={47,30} coord[2]={29,59} coord[3]={56,35}
local coord = {} coord[1]={11,20} coord[2]={10,22} coord[3]={12,20}

function findClosestCorner(dist, corners, corner)
    local dmin, min = 1000,1000
    for _,e in pairs(corners) do
        if dist[e] < dmin and e ~= corner then 
            min = e
            dmin = dist[e]
        end
    end
    return min,dmin
end

function makeSquareGrid(a)
    local grid = {}
    for x=0,(a-1) do
        local row = {}
        for y=0,(a-1) do
            row[y] = 0
        end 
        grid[x] = row
    end
    return grid
end

function findPath(start, target, graph)
    local dist = BFS(graph, start)
    local dtarget = dist[target]
    local dstart = dist[start]
    local dunit = (dstart-dtarget) / math.abs(dstart-dtarget)
    local curr = target
    local path = {}
    while dtarget ~= dstart do
        table.insert(path,curr)
        local adj = graph[curr]
        dtarget = dtarget + dunit
        for _,n in pairs(adj) do
            if dist[n] == dtarget then curr = n end
        end
    end
    table.insert(path, start)
    return path
end

function printArray(arr)
    for _,e in pairs(arr) do io.write(e.." ") end print()
end

function printDist(dist)
    for i,e in pairs(dist) do print(i,e) end
end

function buildGrid(graph)
    local corners = findCorners(graph)
    local dist = BFS(graph, corners[1])
    table.sort(corners, function(a,b) return dist[a] < dist[b] end)
    local starts,ends=findPath(corners[1],corners[2],graph),findPath(corners[3],corners[4],graph)   
    local grid = makeSquareGrid(#starts)
    for i=1,#starts do
        local path = findPath(starts[i], ends[i],graph)
        for j,n in pairs(path) do
            grid[i-1][j-1] = n
        end 
    end
    return grid
end


function findInGrid(grid, target)
    for i,t in pairs(grid) do
        for j,n in pairs(t) do
            if n == target then return {i,j} end
        end
    end
end

function d(p1,p2)
    return math.sqrt((p2[1]-p1[1])*(p2[1]-p1[1]) + (p2[2]-p1[2])*(p2[2]-p1[2]))
end

function getTriangleArea(A,B,C)
    local a,b,c = d(A,B), d(B,C),d(C,A)  
    print("a,b,c : ",a,b,c)
    local s = (a+b+c)/2
    print("s : ",s,s*(s-a)*(s-b)*(s-c))
    return math.sqrt(s*(s-a)*(s-b)*(s-c))
end

function getBarycentric(P,A,B,C)
    local lambda = {}
    local D = getTriangleArea(A,B,C)
    print(D)
    lambda[1] = getTriangleArea(P,B,C) / D
    lambda[2] = getTriangleArea(A,P,C) / D
    lambda[3] = getTriangleArea(A,B,P) / D
    return lambda
end

function getCoordinates(lambda, RA, RB, RC)
    local D = getTriangleArea(RA,RB,RC)
    local x = lambda[1] * RA[1] + lambda[2] * RB[1] + lambda[3] * RC[1]
    local y = lambda[1] * RA[2] + lambda[2] * RB[2] + lambda[3] * RC[2]
    return {x,y}
end

function solveP2(graph, target)
    local grid = buildGrid(graph)
    local pts = {}
    local realcoords = {}
    for p,c in pairs(coord) do table.insert(pts, p) table.insert(realcoords, c) end
    local triangle = {findInGrid(grid,pts[1]),findInGrid(grid,pts[2]),findInGrid(grid,pts[3])}
    local t = findInGrid(grid, target)
    local Bar = getBarycentric(t, triangle[1], triangle[2], triangle[3])
    return getCoordinates(Bar, realcoords[1], realcoords[2], realcoords[3])
end

res = solveP2(graph,7)
print("Part 2 : "..res[1]..","..res[2])