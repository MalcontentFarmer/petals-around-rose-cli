class Dice
  attr_accessor :value
  
  def initialize
    roll
  end

  def roll
    @value = rand(1..6)
  end
end
