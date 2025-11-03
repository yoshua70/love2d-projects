local function Pet(name)
    return {
        name = name or 'Charlie',
        status = 'hungry',
        health = 100,

        speak = function(self)
            print(self.name .. ' is saying meow')
        end,
        feed = function(self)
            print(self.name .. ' is eating')
        end,
    }
end

local function Dog(name)
    local dog = Pet(name)

    dog.status = 'full'
    dog.loyalty = 10

    dog.speak = function(self)
        print(self.name .. ' is saying woof')
    end

    return dog
end

local dog = Dog('Volt')
print(dog.name, dog.status, dog.loyalty, dog.health)
dog:speak()
dog:feed()
