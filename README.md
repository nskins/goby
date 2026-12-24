# Goby [![CI](https://github.com/nskins/goby/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/nskins/goby/actions/workflows/ci.yml) [![Coverage Status](https://coveralls.io/repos/github/nskins/goby/badge.svg?branch=master)](https://coveralls.io/github/nskins/goby?branch=master)

Goby is a Ruby framework for creating [CLI-based](https://en.wikipedia.org/wiki/Command-line_interface) [role-playing games](https://en.wikipedia.org/wiki/Role-playing_video_game). Goby comes with out-of-the-box support for 2D map development, background music, monster battles, customizable items & map events, stats, equipment, and so much more. With thorough testing and documentation, it's even easy to expand upon the framework for special, unique features. If you are looking to create the next classic command-line RPG, then look no further!

Goby will always be free and open source software. If you have any questions, please contact nskins@umich.edu.

## Example Games

Interested to see what you can do with Goby? Look no further!

- [Ayara](https://github.com/nskins/ayara): an exploration-based RPG that takes place in a city.
- [Ostrichland](https://github.com/gintavang/Ostrichland): the precursor to the Goby framework!

## Getting Started

In order to start using Goby in your application, follow these instructions:

Add this line to your application's Gemfile:

```ruby
gem 'goby'
```

And then execute:

```sh
bundle install
```

Or install it yourself as:

```sh
gem install goby
```

## Contributing

Thank you for your interest in contributing! Please read our [guidelines](https://github.com/nskins/goby/blob/master/CONTRIBUTING.md) before sending a pull request.

## Development Setup

To contribute to Goby and/or run the test suite, you will need:

- **Ruby 4.0.10**
- **Bundler 4.0.20** (`gem install bundler -v 4.0.20`)
- On Debian/Ubuntu, the system libraries needed to build Ruby's native extensions:

```sh
sudo apt-get update
sudo apt-get install -y libreadline-dev libssl-dev zlib1g-dev libffi-dev libyaml-dev
```

If you manage Ruby with a version manager such as `asdf` or `rbenv`, make sure these libraries are installed **before** building Ruby. In particular, the `readline` extension is compiled into Ruby at build time. If the test suite fails with:

```text
cannot load such file -- readline (LoadError)
```

the installed Ruby was built without readline support. Install the system libraries with the above command and then reinstall Ruby. For example, with `asdf`:

```sh
asdf uninstall ruby 4.0.10
asdf install ruby 4.0.10
```

If the following line works, then readline support is enabled.

```sh
ruby -e 'require "readline"; puts "readline OK"'
```

Finally, install the project's development and test dependencies:

```sh
gem install bundler -v 4.0.20
bundle install
```

Run the test suite:

```sh
bundle exec rspec
```

Background music playback defaults to the external `timidity` program, but it is disabled by default and is not required to run the test suite.

## Documentation

We use [YARD](https://github.com/lsegal/yard) for documentation. In order to generate the documentation (which will be stored in the doc/ directory), run the following command in the project's root directory:

    $ yardoc
