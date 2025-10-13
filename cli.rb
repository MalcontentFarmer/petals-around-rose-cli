require "./app"

puts "Welcome to Petals Around the Rose!"
puts "How many dice would you like to roll? (Ex. 5)"

input = gets.chomp
num_dice = input.empty? ? 5 : input.to_i
num_dice = 5 if num_dice < 1 || num_dice > 10

game = Game.new(num_dice)
game.display_roll

puts "How many petals around the rose?"
guess = gets.to_i

answer = game.petals_count

if guess == answer
  puts "Correct! There are #{answer} petals around the rose."
else
  puts "Incorrect. There are #{answer} petals around the rose."
end
