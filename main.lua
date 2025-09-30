local Config = require("config")
local Grid = require("grid")

local grid
local running = true
local tick = 0

function love.load()
    love.window.setMode(Config.cols * Config.cellSize, Config.rows * Config.cellSize)
    love.window.setTitle("Jeu de la Vie en Lua")
    math.randomseed(os.time())

    grid = Grid.new()
    grid:randomize(0.2)
end

function love.update(dt)
    if running then
        tick = tick + dt
        if tick >= Config.tickRate then
            tick = tick - Config.tickRate
            grid:step()
        end
    end
end

function love.draw()
    grid:draw()
    love.graphics.print("Espace: pause/reprendre | R: reset | Clic gauche: toggle cellule", 5, 5)
end

function love.keypressed(key)
    if key == "space" then
        running = not running
    elseif key == "r" then
        grid = Grid.new()
        grid:randomize(0.2)
    elseif key == "escape" then
        love.event.quit()
    end
end

function love.mousepressed(x, y, button)
    if button == 1 then
        grid:toggleCell(x, y)
    end
end