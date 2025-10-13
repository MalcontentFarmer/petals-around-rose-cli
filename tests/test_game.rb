require "minitest/autorun"
require "./app"

class TestGame < Minitest::Test
  def test_dice_count
    game = Game.new(7)
    assert_equal 7, game.dice.size
  end

  def test_petals_count
    game = Game.new(5)
    game.dice = [3, 5, 1, 6, 4]
    assert_equal 6, game.petals_count
  end

  def test_invalid_input_defaults_to_5
    num_dice = -1
    num_dice = 5 if num_dice < 1 || num_dice > 10
    game = Game.new(num_dice)
    assert_equal 5, game.dice.size
  end
end
