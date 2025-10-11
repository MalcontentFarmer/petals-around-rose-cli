require "minitest/autorun"
require "./dice"

class TestDice < Minitest::Test
  def test_initial_value_in_range
    dice = Dice.new
    assert_includes((1..6), dice.value)
    return
  end

  def test_roll_returns_number_in_range
    dice = Dice.new
    200.times do
      result = dice.roll
      assert_includes((1..6), result)
    end
    return
  end
end
