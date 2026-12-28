# frozen_string_literal: true

require 'readline'
require 'yaml'

# Collection of classes, modules, and functions that make
# up the Goby framework.
module Goby
  # Stores a pair of values as a couple.
  class C
    # Syntactic sugar to create a couple using C[a, b]
    #
    # @param [Object] first the first object in the pair.
    # @param [Object] second the second object in the pair.
    def self.[](first, second)
      C.new(first, second)
    end

    # @param [Object] first the first object in the pair.
    # @param [Object] second the second object in the pair.
    def initialize(first, second)
      @first = first
      @second = second
    end

    # @param [C] rhs the couple on the right.
    def ==(other)
      (@first == other.first) && (@second == other.second)
    end

    attr_accessor :first, :second
  end

  # The combination of a map and y-x coordinates,
  # which determine a specific position/location on the map.
  class Location
    # Location constructor.
    #
    # @param [Map] map the map component.
    # @param [C(Integer, Integer)] coords a pair of y-x coordinates.
    def initialize(map, coords)
      @map = map
      @coords = coords
    end

    attr_reader :map, :coords
  end

  # Escape sequences recognized as arrow-key presses.
  ARROW_KEY_SEQUENCES = [
    "\e[A", "\e[B", "\e[C", "\e[D",
    "\eOA", "\eOB", "\eOC", "\eOD"
  ].freeze

  # Reads a line of input character by character.
  # Arrow-key escape sequences are returned immediately without waiting for Enter.
  # Returns nil on EOF (or Ctrl-D with an empty buffer).
  #
  # @param [IO] io the input stream to read from.
  # @param [Boolean] echo mark true to echo typed characters to stdout.
  # @return [String, nil] the entered line, an arrow-key escape sequence, or nil on EOF.
  def read_chars_with_arrows(io, echo: false)
    buffer = +''

    loop do
      char = io.getc
      return nil if char.nil?

      case char
      when "\r", "\n"
        print "\r\n" if echo
        return buffer
      when "\u007F", "\b"
        next if buffer.empty?

        buffer.chop!
        print "\b \b" if echo
      when "\e"
        sequence = +char
        2.times do
          next_char = io.getc
          break if next_char.nil?

          sequence << next_char
        end
        return sequence if ARROW_KEY_SEQUENCES.include?(sequence)
      when "\u0003"
        raise Interrupt
      when "\u0004"
        return buffer.empty? ? nil : buffer
      else
        buffer << char
        print char if echo
      end
    end
  end

  # Reads input with arrow-key support, printing the prompt first.
  # Uses raw mode on a real terminal so arrow keys are received without Enter;
  # falls back to reading characters directly from the stream otherwise.
  #
  # @param [String] prompt the prompt displayed before reading input.
  # @return [String, nil] the entered line, arrow-key escape sequence, or nil on EOF.
  def read_input_with_arrows(prompt = '')
    print prompt
    $stdout.flush

    if $stdin.respond_to?(:tty?) && $stdin.tty?
      require 'io/console'
      $stdin.raw do |io|
        read_chars_with_arrows(io, echo: true)
      end
    else
      read_chars_with_arrows($stdin)
    end
  end

  # Simple player input script.
  #
  # @param [Boolean] lowercase mark true if response should be returned lowercase.
  # @param [String] prompt the prompt for the user to input information.
  # @param [Boolean] doublespace mark false if extra space should not be printed after input.
  # @param [Boolean] arrows mark true to enable immediate arrow-key input without Enter.
  def player_input(lowercase: true, prompt: '', doublespace: true, arrows: false)
    # When using Readline, rspec actually prompts the user for input, freezing the tests.
    if arrows
      input = read_input_with_arrows(prompt)
      return nil if input.nil?
    elsif ENV['TEST'] == 'rspec'
      print prompt
      input = $stdin.gets.chomp
    else
      input = Readline.readline(prompt, false)
    end
    puts "\n" if doublespace

    is_arrow = ARROW_KEY_SEQUENCES.include?(input)
    if !is_arrow && (input.size > 1) && (input != Readline::HISTORY.to_a[-1])
      Readline::HISTORY.push(input)
    end

    (is_arrow || !lowercase) ? input : input.downcase
  end

  # Prints text as if it were being typed.
  #
  # @param [String] message the message to type out.
  def type(message)
    # Amount of time to sleep between printing character.
    time = ENV['TEST'] ? 0 : 0.015

    # Sleep between printing of each char.
    message.split('').each do |i|
      sleep(time) if time.nonzero?
      print i
    end
  end

  # Serializes the player object into a YAML file and saves it
  #
  # @param [Player] player the player object to be saved.
  # @param [String] filename the name under which to save the file.
  def save_game(player, filename)
    # Set 'moved' to true so we see minimap on game load.
    player.moved = true
    player_data = YAML.dump(player)
    player.moved = false

    File.open(filename, 'w') do |file|
      file.puts player_data
    end
    print "Successfully saved the game!\n\n"
    nil
  end

  # Reads and check the save file and parses into the player object
  #
  # @param [String] filename the file containing the save data.
  # @return [Player] the player corresponding to the save data.
  def load_game(filename)
    YAML.unsafe_load_file(filename)
  rescue StandardError
    nil
  end
end
