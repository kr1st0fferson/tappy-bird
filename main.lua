function love.load()
    win_width = 800
    win_height = 600

    bird = {}
    bird.x = win_width/2 - bird.size
    bird.y = win_height/2 - bird.size
    bird.width = 20
    bird.height = 20
    bird.size = bird.width + bird.height
end

function love.update(dt)
end

function love.draw()
    love.graphics.rectangle("fill", bird.x, bird.y, bird.width, bird.height)
end
