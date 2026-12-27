# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'goby/version'

Gem::Specification.new do |spec|
  spec.name          = 'goby'
  spec.version       = Goby::VERSION
  spec.authors       = ['Nicholas Skinsacos']
  spec.email         = ['nskins@umich.edu']

  spec.summary       = 'Framework for creating text RPGs.'
  spec.homepage      = 'https://github.com/nskins/goby'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 4.0'

  spec.files = Dir['{exe}/**/*', '{lib}/**/*', '{res}/**/*', 'LICENSE', 'README.md']
  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency 'readline'

  spec.add_development_dependency 'rake', '~> 13.0'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'yard', '~> 0.9'
end
