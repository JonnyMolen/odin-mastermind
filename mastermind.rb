# Create array of colors
# Print out random set from these colors
# 
#
#

class Color
  #create array of colors
  COLORS = ["R","G", "B", "Y", "O", "P"]

  #takes 4 random arrays
  def make_code
    Array.new(1) { COLORS.sample(4) }
  end
end

# checks user guess against secret code
class Checker
  #exact match
  def exact
    
  end

  #close
  def similar
    
  end
end

code = Mastermind.new
p code.make_code