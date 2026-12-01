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
    button_pressed = love.mouse.isDown(1)
    
end

function love.update(dt)
    fallspeed = fallspeed + 300 * dt
    bird.y = bird.y + fallspeed * dt

    if button_pressed == true then
        bird.y = bird.y - fallspeed * dt
    end
end

function love.draw()
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)
end
