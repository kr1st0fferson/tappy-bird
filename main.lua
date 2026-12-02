function love.load()
    win_width = 800
    win_height = 600

    bird = {}
    bird.width = 20
    bird.height = 20
    bird.size = bird.width + bird.height
    bird.x = win_width/2 - bird.size
    bird.y = win_height/2 - bird.size
    
    fallspeed = 0

    pipe = {}
    pipe.width = 50
    pipe.height = win_height

    

    
    
end

function love.update(dt)
    fallspeed = fallspeed + 600 * dt
    bird.y = bird.y + fallspeed * dt

    if love.keyboard.isDown("space") then
        fallspeed = -260
    end
end

function love.draw()
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)

    love.graphics.setColor(1,0,1)
    love.graphics.rectangle("fill", 760, 0, pipe.width, pipe.height)

end
