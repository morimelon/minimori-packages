Gem::Specification.new do |spec|
  spec.name = 'morimelon-redact-secrets'
  spec.version = '2.0.0'
  spec.summary = 'Remove common secret fields from nested log data.'
  spec.description = spec.summary + ' This gem targets Ruby 3.1 or newer and has no runtime dependencies.'
  spec.authors = ['morimelon']
  spec.homepage = 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-redact-secrets'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1'
  spec.files = Dir['lib/**/*.rb', 'bin/*', 'README.md']
  spec.require_paths = ['lib']
  spec.metadata = { 'github_repo' => 'ssh://github.com/morimelon/minimori-packages', 'documentation_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-redact-secrets#readme', 'source_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-redact-secrets' }
  spec.bindir = 'bin'
  spec.executables = ['morimelon-copy'] if spec.name == 'morimelon-copy-to-clipboard-cli'
end
