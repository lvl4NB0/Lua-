local RANGE = {{1, 10}, {1, 100}, {1, 1000}}

function Init()
    math.randomseed(os.time())
    Attempts = 0

    print("choose difficulty:")
    print("1: Easy (1~10)")
    print("2: Medium (1~100)")
    print("3: Hard (1~1000)")

    Difficulty = tonumber(io.read())

    MaxRange = RANGE[Difficulty][2]
    Answer = math.random(1, MaxRange)

    print("guess the number from 1 to" .. MaxRange)

    local max_MaxAttempts = Difficulty == 1 and 10 or Difficulty == 2 and 20 or 30
    MaxAttempts = math.random(5, max_MaxAttempts)
    print(MaxAttempts .. " attempts allowed")
    Main()
end
-- I shouldn't callback Init() recursively, but I won't maintain this code for long, so I don't care.
function AskRetry()
    io.write("Do you want to play again? (y/n): ")
    local playAgain = io.read()
    print()
    if playAgain:lower() == "y" then
        Init()
        return true
    else
        print("Thanks for playing!")
        return false
    end
end

function Main()
    while true do
        if Attempts >= MaxAttempts then
            print("game over! the number was " .. Answer)
            if not AskRetry() then
                break
            end
        end

        io.write("guess the number: ")
        local guess = tonumber(io.read())
        Attempts = Attempts + 1

        if guess < Answer then
            print("Too low! Try again.")
        elseif guess > Answer then
            print("Too high! Try again.")
        else
            print("Congratulations! You guessed the number in " .. Attempts .. "/" .. MaxAttempts .. " attempts.")
            if not AskRetry() then
                break
            end
        end
        print("Attempts left: " .. (MaxAttempts - Attempts))
    end
end

Init()