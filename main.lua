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

    pipe = {}
    pipe.width = 54
    pipe.height = win_height
    pipe.size = pipe.width + pipe.height
    pipe.x = win_width - pipe.size

    space_height = 200
    space_y = love.math.random(0, win_height - space_height)
end

local function clamp(y, min, max)
    if y < min then
        return min
    elseif y > max then
        return max
    else
        return y
    end
end

local function movepipe()
    local movespeed = 0
    movespeed = movespeed + 10
    pipe.x = pipe.x - movespeed

    return pipe.x
end

function love.update(dt)
    movepipe()

    fallspeed = fallspeed + 600 * dt
    bird.y = bird.y + fallspeed * dt
    bird.y = clamp(bird.y, 0, win_height-bird.height)

    if love.keyboard.isDown("space") then
        fallspeed = -260
    end

end

function love.draw()
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)

    -- top pipe
    love.graphics.setColor(1,0,1)
    love.graphics.rectangle("fill", 700, 0, pipe.width, space_height)

    --bottom pipe
    love.graphics.rectangle("fill", 700, space_y+space_height, pipe.width, win_height - space_y - space_height)

end
