require "./dice"

class Game
  attr_accessor :dice

  def initialize
    @dice = Array.new(5) {Dice.new}
  end

  def roll_dice
    @dice.each do |die|
      die.roll
    end
  end

  def display_roll
    @dice.map { |die| "#{die.value}" }
  end

  def petals_count
    @dice.sum { |die| [3, 5].include?(die.value) ? 2 : 0}
  end
end
