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

    pipe1X = win_width
    pipe2X = win_width + 200

    space_height = 100

    function newSpaceY()
       local space_y = love.math.random(0, win_height-space_height)
       return space_y
    end
    
    pipe1SpaceY = newSpaceY()
    pipe2SpaceY = newSpaceY()
    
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
    function movePipe(x)
        x = x + 110 * dt

        if x + pipe.width < 0 then
            x = win_width
            return x
        end 

        return x
    end

    pipe1X = movePipe(pipe1X)
    pipe2X = movePipe(pipe2X)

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


    local function makepipe(x, spaceY)
        love.graphics.setColor(1,0,1)
        love.graphics.rectangle("fill", x, 0, pipe.width, spaceY)
        love.graphics.rectangle("fill", x, spaceY+space_height, pipe.width, win_height - spaceY - space_height)
    end

    pipe1 = makepipe(pipe1X, pipe1SpaceY)
    pipe2 = makepipe(pipe2X, pipe2SpaceY)


    love.graphics.setColor(1,0,0)
    love.graphics.print("i hate coding")
end
