# frozen_string_literal: true

require 'goby'

RSpec.describe do
  let(:player) { Player.new }

  # Success for each of these tests mean
  # that run_driver exits without error.
  context 'run driver' do
    it "should exit on 'quit'" do
      __stdin("quit\n") { run_driver(player) }
    end

    it 'should accept various commands in a looping fashion' do
      __stdin("w\ne\ns\nn\nquit\n") { run_driver(player) }
    end

    it 'should move immediately when arrow keys are pressed without Enter' do
      original_stdin = $stdin
      begin
        {
          "\e[A" => C[0, 1],
          "\e[B" => C[2, 1],
          "\e[C" => C[1, 2],
          "\e[D" => C[1, 0]
        }.each do |sequence, expected_coords|
          map = Map.new(tiles: Array.new(3) { Array.new(3) { Tile.new } })
          arrow_player = Player.new(location: Location.new(map, C[1, 1]))
          $stdin = StringIO.new("#{sequence}quit\n")
          run_driver(arrow_player)
          expect(arrow_player.location.coords).to eq expected_coords
        end
      ensure
        $stdin = original_stdin
      end
    end

    it 'should exit cleanly on EOF' do
      original_stdin = $stdin
      begin
        $stdin = StringIO.new('')
        expect { run_driver(player) }.not_to raise_error
      ensure
        $stdin = original_stdin
      end
    end
  end
end
