function love.load()
    win_width = 500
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

    x = win_width
    x2 = win_width - 190

    space_height = 100
    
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
    x = x - 100 * dt
    x2 = x2 - 100 * dt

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

    local function makepipe(value, space_y)
        love.graphics.setColor(1,0,1)
        love.graphics.rectangle("fill", value, 0, pipe.width, space_y)
        love.graphics.rectangle("fill", value, space_y+space_height, pipe.width, win_height - space_y - space_height)
    end

    pipe1 = makepipe(x, 100)
    pipe2 = makepipe(x2, 10)
    

end
