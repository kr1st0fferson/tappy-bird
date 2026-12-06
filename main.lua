function love.load()
    win_width = 600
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
    pipe2X = pipe1X + 200
    pipe3X = pipe2X + 200

    space_height = 100

    function newSpaceY()        -- in the love.load because we only need it to run once
        local min = 90
        local spaceY = love.math.random(min, win_height-space_height-min)
        return spaceY
    end

    pipe1SpaceY = newSpaceY()
    pipe2SpaceY = newSpaceY()
    pipe3SpaceY = newSpaceY()

    score = 0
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
    local function movePipe(x, pipeSpaceY)
        x = x - 110 * dt

        if x + pipe.width < 0 then
            x = win_width               -- resets the x position so that it loops
            pipeSpaceY = newSpaceY()    -- makes a new SpaceY value 
        end 

        return x, pipeSpaceY
    end

    pipe1X, pipe1SpaceY = movePipe(pipe1X, pipe1SpaceY)
    pipe2X, pipe2SpaceY = movePipe(pipe2X, pipe2SpaceY)
    pipe3X, pipe3SpaceY = movePipe(pipe3X, pipe3SpaceY)

    fallspeed = fallspeed + 600 * dt
    bird.y = bird.y + fallspeed * dt
    bird.y = clamp(bird.y, 0, win_height-bird.height)

    if love.keyboard.isDown("space") then
        fallspeed = -200
    end

    function collision(pipeX, pipeSpaceY)
        if bird.x < (pipeX + pipe.width)
        and (bird.x + bird.width) > pipeX
        and
        (
            bird.y < pipeSpaceY 
            or (bird.y + bird.height) > (pipeSpaceY + space_height)
        )
        then
            love.load()
        end
    end

    collision(pipe1X, pipe1SpaceY)
    collision(pipe2X, pipe2SpaceY)
    collision(pipe3X, pipe3SpaceY)

    function scoreSystem()
        local count = 0

        if bird.x > pipe1X + pipe.width and count == 0 then
            score = score + 1
            count = count + 1
        end

        if bird.x > pipe2X + pipe.width and count == 1 then
            score = score + 1
            count = count + 1
        end

        if bird.x > pipe3X + pipe.width and count == 2 then
            score = score + 1
            count = 0
        end
        return score
    end

    scoreSystem()

end

function love.draw()
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)

    local function makepipe(x, spaceY)
        love.graphics.setColor(1,0,1)
        love.graphics.rectangle("fill", x, 0, pipe.width, spaceY)
        love.graphics.rectangle("fill", x, spaceY+space_height, pipe.width, win_height - spaceY - space_height)
    end

    pipe1 = makepipe(pipe1X, pipe1SpaceY)
    pipe2 = makepipe(pipe2X, pipe2SpaceY)
    pipe3 = makepipe(pipe3X, pipe3SpaceY)


    love.graphics.setColor(1,0,0)
    love.graphics.print(score)
end
