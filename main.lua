function love.load()
    win_width = 800
    win_height = 600

    bird = {}
    bird.width = 20
    bird.height = 20
    bird.size = bird.width + bird.height
    bird.x = win_width/2 - bird.size
    bird.y = 200
    
    fallspeed = 0

    pipe1 = {}
    pipe1.width = 54
    pipe1.height = win_height
    pipe1.x = win_width

    space_y = 100
    space_height = love.math.random(0, win_height- space_y)

end

local function clamp(value, min, max)
    if value < min then
        return min
    elseif value > max then
        return max
    else
        return value
    end
end


function love.update(dt)
    local movespeed

    movespeed = 0
    movespeed = movespeed + 10100 * dt
    pipe1.x = pipe1.x - movespeed * dt

    if pipe1.x + pipe1.width < 0 then 
        pipe1.x = win_width - pipe1.width
        space_height = love.math.random(0, win_height- space_y)
    end
    
    fallspeed = fallspeed + 600 * dt
    bird.y = bird.y + fallspeed * dt
    bird.y = clamp(bird.y, 0, win_height-bird.height)

    if love.keyboard.isDown("space") then
        fallspeed = -200
    end

end

function love.draw()
    -- bird
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)

    -- top pipe
    love.graphics.setColor(1,0,1)
    love.graphics.rectangle("fill", pipe1.x, 0, pipe1.width, space_height)

    --bottom pipe
    love.graphics.rectangle("fill", pipe1.x, space_y+space_height, pipe1.width, win_height - space_height - space_y)

end
