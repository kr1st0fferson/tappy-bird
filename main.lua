function love.load()
    win_width = 800
    win_height = 600

    bird = {}
    bird.x = win_width/2
    bird.y = win_height/2
end

function love.update(dt)
end

function love.draw()
    love.graphics.rectangle("fill", bird.x, bird.y, 20, 20)
end
