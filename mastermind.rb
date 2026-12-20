# Create array of colors
# Print out random set from these colors


class Color
  #create array of colors
  COLORS = ["R","G", "B", "Y", "O", "P"]

  #takes 4 random colors
  def make_code
    Array.new(4) { COLORS.sample }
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
class Player_guess
  def input
    loop do
      puts "Please enter a 4 letter code (R,G,B,O,P,Y): "
      #gets user input and upcases it
      player_input = gets.chomp.upcase
      #plits into array
      player_input = player_input.chars
      #check if input is valid
      if player_input.length == 4 && player_input.all? {|color| Color::COLORS.include?(color)}
        return player_input
      else
        puts "Please input 4 of the selected colors: "
      end
    end
  end
end

#game class
class Game
  def game_function
      color = Color.new
      player_guess = Player_guess.new
      checker = Checker.new
      secret = color.make_code

      12.times do |i|
        puts "Guess #{i + 1} out of 12"        
        guess = player_guess.input
        correct = checker.exact(guess, secret)
        almost = checker.similar(guess, secret)

        if correct == 4
          puts "Congratulations, you win!"
          return
        end

        puts "You have #{correct} correct"
        puts "You have #{almost} similar"
      end

      puts "You are out of Guesses, you lose"
      puts "The secret message was #{secret.join}"
  end
end


Game.new.game_function