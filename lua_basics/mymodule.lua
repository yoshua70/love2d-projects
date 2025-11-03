local M = {
    sum = function(x, y)
        print(x, y)
        return x + y
    end,
    say_hello = function(name)
        print('Hello, ' .. name .. ' !\n')
    end,
}

return M
