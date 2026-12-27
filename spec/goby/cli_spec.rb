# frozen_string_literal: true

require 'goby/cli'

EXIT_SUCCESS = 0
EXIT_FAILURE = 1

RSpec.describe CLI do
  describe '.run' do
    ['-v', '--version'].each do |flag|
      it "prints the version and exits successfully with #{flag}" do
        expect(Scaffold).not_to receive(:simple)

        expect do
          expect { CLI.run([flag]) }.to raise_error(SystemExit) do |error|
            expect(error.status).to eq(EXIT_SUCCESS)
          end
        end.to output("Goby v#{Goby::VERSION}\n").to_stdout
      end
    end

    it 'scaffolds the default project without flags' do
      expect(Scaffold).to receive(:simple).with('goby-project')

      CLI.run([])
    end

    it 'scaffolds a named project with new' do
      expect(Scaffold).to receive(:simple).with('my-project')

      CLI.run(%w[new my-project])
    end

    it 'prints a usage error and exits unsuccessfully when new has no project name' do
      expect(Scaffold).not_to receive(:simple)

      expect do
        expect { CLI.run(['new']) }.to raise_error(SystemExit) do |error|
          expect(error.status).to eq(EXIT_FAILURE)
        end
      end.to output("Usage: goby new <project-name>\n").to_stderr
    end

    it 'prints a usage error and exits unsuccessfully when new has extra arguments' do
      expect(Scaffold).not_to receive(:simple)

      expect do
        expect { CLI.run(%w[new my-project extra]) }.to raise_error(SystemExit) do |error|
          expect(error.status).to eq(EXIT_FAILURE)
        end
      end.to output("Usage: goby new <project-name>\n").to_stderr
    end

    it 'prints usage information and exits successfully with --help' do
      expect(Scaffold).not_to receive(:simple)

      expect do
        expect { CLI.run(['--help']) }.to raise_error(SystemExit) do |error|
          expect(error.status).to eq(EXIT_SUCCESS)
        end
      end.to output(/goby new <project-name>/).to_stdout
    end
  end
end
