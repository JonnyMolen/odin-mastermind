# Create array of colors
# Print out random set from these colors


class Computer
  #create array of colors
  COLORS = ["R","G", "B", "Y", "O", "P"]

  #creates known empty array
  def initialize
    @known = Array.new(4)
  end

  #update remember cpu
  def remember(exact_spots)
    @known = exact_spots
  end

  #takes 4 random colors
  def make_code
    Array.new(4) { COLORS.sample }
  end

  #make guess
  def make_guess
    guess = []
    @known.each do |color|
      if color
        guess << color
      else
        #guesses one random color
        guess << COLORS.sample
      end
    end
    return guess
  end
end

# checks user guess against secret code
class Checker
  #exact match
  def exact (guess, secret)
    count = 0
    #loop through each color of the guess
    guess.each_with_index do |color, i| 
    if secret[i] == guess[i]
      count += 1
    end
  end
      return count
  end

  #exact spots
  def exact_spots(guess, secret)
    exactspots = []
      guess.each_with_index do | color, i|
        if secret[i] == guess[i]
          exactspots << color
        else
          exactspots << nil
        end
      end
    return exactspots
  end

  #close
  def similar (guess, secret)
    count = 0
    leftover_secret = []
    leftover_guess = []
    #loop through each color of the guess
    guess.each_with_index do |color, i| 
      if secret[i] != guess[i]
        leftover_secret << secret[i]
        leftover_guess << color
      end
    end
    
    #loop through the leftover guess
    leftover_guess.each do |color|
      if leftover_secret.include?(color)
        count += 1
        spot = leftover_secret.index(color)
        leftover_secret.delete_at(spot)
      end  
    end
    return count 
  end
end

#gets player guess
class Player
  def make_guess
    loop do
      puts "Please enter a 4 letter code (R,G,B,O,P,Y): "
      #gets user input and upcases it
      player_input = gets.chomp.upcase
      #plits into array
      player_input = player_input.chars
      #check if input is valid
      if player_input.length == 4 && player_input.all? {|color| Computer::COLORS.include?(color)}
        return player_input
      else
        puts "Please input 4 of the selected colors: "
      end
    end
  end

  #lets the player type a secret code, using the same checks as make_guess
  def make_code
      make_guess
  end
end

#game class
class Game
  #game function method
  def game_function
      cpu = Computer.new
      player = Player.new
      checker = Checker.new
      answer = ""

    loop do
      puts "Choose who is the Maker (User, or CPU): "
      answer = gets.chomp.downcase
      if answer == "user" || answer == "cpu"
        break
      else
        puts "Please select User or CPU"
      end
    end

      if answer == "user"
        maker = player
        guesser = cpu

      else 
        maker = cpu
        guesser = player
      end

      secret = maker.make_code

      12.times do |i|  
        puts "Guess #{i + 1} out of 12"        
        guess = guesser.make_guess
        puts "Guess: #{guess.join}"
        correct = checker.exact(guess, secret)
        almost = checker.similar(guess, secret)
        spots = checker.exact_spots(guess, secret)

        if answer == "user"
          cpu.remember(spots)
        end

        if correct == 4
          puts "The code has been cracked!"
          return
        end

        puts "You have #{correct} correct"
        puts "You have #{almost} similar"
      end

      puts "The code was not able to be cracked"
      puts "The secret message was #{secret.join}"
  end
end


Game.new.game_function