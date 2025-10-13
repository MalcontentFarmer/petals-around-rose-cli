class Game
    PETAL_VALUES = {
    1 => 0,
    2 => 0,
    3 => 2,
    4 => 0,
    5 => 4,
    6 => 0
  }.freeze
  
  attr_accessor :dice

  def initialize(num_dice)
    @dice = Array.new(num_dice) {rand(1..6)}
  end

  def display_roll
    puts "You rolled:"
    print @dice.map { |die| "#{die}" }
  end

  def petals_count
    @dice.sum { |die| PETAL_VALUES[die] }
  end
end
