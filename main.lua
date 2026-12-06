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
    pipe.x = win_width

    space_height = 100
    space_y = love.math.random(0, win_height-space_height)
    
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
    pipe.x = pipe.x - 110 * dt

    if pipe.x + pipe.width < 0 then
        pipe.x = win_width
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


    local function makepipe()
        love.graphics.setColor(1,0,1)
        love.graphics.rectangle("fill", pipe.x, 0, pipe.width, space_y)
        love.graphics.rectangle("fill", pipe.x, space_y+space_height, pipe.width, win_height - space_y - space_height)
    end

    pipe1 = makepipe()

    love.graphics.setColor(1,0,0)
    love.graphics.print("i hate coding")
end
