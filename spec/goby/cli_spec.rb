require 'goby/cli'

EXIT_SUCCESS = 0

RSpec.describe CLI do

  describe ".run" do

    ['-v', '--version'].each do |flag|
      it "prints the version and exits successfully with #{flag}" do
        expect(Scaffold).not_to receive(:simple)

        expect {
          expect { CLI.run([flag]) }.to raise_error(SystemExit) do |error|
            expect(error.status).to eq(EXIT_SUCCESS)
          end
        }.to output("Goby v#{Goby::VERSION}\n").to_stdout
      end
    end

    it "scaffolds the default project without flags" do
      expect(Scaffold).to receive(:simple).with("goby-project")

      CLI.run([])
    end

  end

end
