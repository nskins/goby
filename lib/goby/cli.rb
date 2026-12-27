# frozen_string_literal: true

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
        opts.banner = <<~BANNER
          Usage:
              goby [options]
              goby new <project-name>

          Commands:
              new <project-name>               Create a new project

          Options:
        BANNER

        opts.on('-v', '--version', 'Print the version') do
          puts "Goby v#{Goby::VERSION}"
          exit 0
        end
      end.parse!(argv)

      if argv.first == 'new'
        if argv.length != 2
          warn 'Usage: goby new <project-name>'
          exit 1
        end

        Scaffold.simple argv[1]
      else
        Scaffold.simple 'goby-project'
      end
    end
  end
end
