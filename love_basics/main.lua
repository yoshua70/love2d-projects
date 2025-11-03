_G.love = require('love')

function love.load()
    _G.quartcircle = math.pi / 4
    -- love.graphics.setBackgroundColor(0.1, 0.1, 1)
    _G.pacman = {}
    pacman.x = 250
    pacman.y = 200
    pacman.eat = true
    pacman.speed = 300
    pacman.angle1 = quartcircle
    pacman.angle2 = 7 * quartcircle
    pacman.radius = 30
    pacman.direction = 'right'
    pacman.previous_direction = 'right'

    _G.food = {}
    food.x = 500
    food.y = 200
    food.eaten = false
end

function love.update(dt)
    if pacman.x > food.x + 20 then
        pacman.eat = false
        food.eaten = true
    end

    -- Update angle1 and angle2
    -- From the documentation :
    -- "The arc is drawn counter clockwise if the starting angle is
    -- numerically bigger than the final angle. The arc is drawn clockwise
    -- if the final angle is numerically bigger than the starting angle."
    if pacman.direction ~= pacman.previous_direction then
        if pacman.direction == 'left' then
            pacman.angle1 = 11 * quartcircle
            pacman.angle2 = 5 * quartcircle
        elseif pacman.direction == 'right' then
            pacman.angle1 = quartcircle
            pacman.angle2 = 7 * quartcircle
        elseif pacman.direction == 'up' then
            pacman.angle1 = -quartcircle
            pacman.angle2 = 5 * quartcircle
        elseif pacman.direction == 'down' then
            pacman.angle1 = 9 * quartcircle
            pacman.angle2 = 3 * quartcircle
        end
    end

    -- if love.keyboard.isDown('down') then
    --     pacman.angle1 = pacman.angle1 + math.pi
    --     pacman.angle2 = pacman.angle2 + math.pi
    -- elseif love.keyboard.isDown('up') then
    --     pacman.angle1 = pacman.angle1 - math.pi
    --     pacman.angle2 = pacman.angle2 - math.pi
    -- end

    pacman.previous_direction = pacman.direction
    if love.keyboard.isDown('right') then
        pacman.x = pacman.x + (pacman.speed * dt)
        pacman.direction = 'right'
    end
    if love.keyboard.isDown('left') then
        pacman.x = pacman.x - (pacman.speed * dt)
        pacman.direction = 'left'
    end
    if love.keyboard.isDown('up') then
        pacman.y = pacman.y - (pacman.speed * dt)
        pacman.direction = 'up'
    end
    if love.keyboard.isDown('down') then
        pacman.y = pacman.y + (pacman.speed * dt)
        pacman.direction = 'down'
    end
end

function love.draw()
    if not food.eaten then
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle('fill', food.x, food.y, 20, 20)
    end
    love.graphics.setColor(1, 0.7, 0.5)
    love.graphics.arc('fill', pacman.x, pacman.y, pacman.radius, pacman.angle1, pacman.angle2)
end
