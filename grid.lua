local Config = require("config")

local Grid = {}
Grid.__index = Grid

function Grid.new()
    local self = setmetatable({}, Grid)
    self.rows, self.cols = Config.rows, Config.cols
    self.cells = {}
    for r = 1, self.rows do
        self.cells[r] = {}
        for c = 1, self.cols do
            self.cells[r][c] = 0
        end
    end
    return self
end

function Grid:randomize(prob)
    prob = prob or 0.2
    for r = 1, self.rows do
        for c = 1, self.cols do
            self.cells[r][c] = (math.random() < prob) and 1 or 0
        end
    end
end

function Grid:countNeighbors(r, c)
    local n = 0
    for dr = -1, 1 do
        for dc = -1, 1 do
            if not (dr == 0 and dc == 0) then
                local rr, cc = r + dr, c + dc
                if rr >= 1 and rr <= self.rows and cc >= 1 and cc <= self.cols then
                    n = n + self.cells[rr][cc]
                end
            end
        end
    end
    return n
end

function Grid:step()
    local newCells = {}
    for r = 1, self.rows do
        newCells[r] = {}
        for c = 1, self.cols do
            local neighbors = self:countNeighbors(r, c)
            if self.cells[r][c] == 1 then
                newCells[r][c] = (neighbors == 2 or neighbors == 3) and 1 or 0
            else
                newCells[r][c] = (neighbors == 3) and 1 or 0
            end
        end
    end
    self.cells = newCells
end

function Grid:toggleCell(x, y)
    local c = math.floor(x / Config.cellSize) + 1
    local r = math.floor(y / Config.cellSize) + 1
    if r >= 1 and r <= self.rows and c >= 1 and c <= self.cols then
        self.cells[r][c] = 1 - self.cells[r][c]
    end
end

function Grid:draw()
    for r = 1, self.rows do
        for c = 1, self.cols do
            if self.cells[r][c] == 1 then
                love.graphics.rectangle("fill",
                    (c-1)*Config.cellSize,
                    (r-1)*Config.cellSize,
                    Config.cellSize-1,
                    Config.cellSize-1)
            end
        end
    end
end

return Grid