Gem::Specification.new do |spec|
  spec.name = 'morimelon-once-async'
  spec.version = '1.1.0'
  spec.summary = 'Run a callable once across threads and share its result.'
  spec.description = spec.summary + ' This gem targets Ruby 3.1 or newer and has no runtime dependencies.'
  spec.authors = ['morimelon']
  spec.homepage = 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-once-async'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1'
  spec.files = Dir['lib/**/*.rb', 'bin/*', 'README.md']
  spec.require_paths = ['lib']
  spec.metadata = { 'github_repo' => 'ssh://github.com/morimelon/minimori-packages', 'documentation_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-once-async#readme', 'source_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-once-async' }
  spec.bindir = 'bin'
  spec.executables = ['morimelon-copy'] if spec.name == 'morimelon-copy-to-clipboard-cli'
end
