require 'optparse'
require 'goby/version'
require 'goby/scaffold'

module Goby

  # Command-line interface for the goby executable.
  module CLI

    # Runs the goby command-line interface.
    #
    # @param [Array<String>] argv the command-line arguments.
    def self.run(argv = ARGV)
      OptionParser.new do |opts|
        opts.on('-v', '--version', 'Print the version') do
          puts "Goby v#{Goby::VERSION}"
          exit 0
        end
      end.parse!(argv)

      Scaffold.simple "goby-project"
    end

  end

end
