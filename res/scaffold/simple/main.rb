# frozen_string_literal: true

require 'goby'

include Goby

require_relative 'map/farm'

# Set this to true in order to use BGM.
Music.set_playback(false)

# By default, we've included no music files.
# The Music module also includes a function
# to change the music-playing program.

# Clear the terminal.
system('clear')

# Allow the player to load an existing game.
if File.exist?('player.yaml')
  input = player_input prompt: 'Load the saved file?: '
  player = load_game('player.yaml') if input.is_positive?
end

# No load? Create a new player.
if player.nil?
  # A Location specifies the Map and (y,x) coordinates of a Player.
  home = Location.new(Farm.new, C[1, 1])

  # Use the Player constructor to set the
  # location, stats, gold, inventory, and more.
  player = Player.new(location: home)

end

run_driver(player)
