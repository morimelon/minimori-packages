Gem::Specification.new do |spec|
  spec.name = 'morimelon-git-repo-info'
  spec.version = '2.0.0'
  spec.summary = 'Extract a GitHub owner and repository from a Git remote URL.'
  spec.description = spec.summary + ' This gem targets Ruby 3.1 or newer and has no runtime dependencies.'
  spec.authors = ['morimelon']
  spec.homepage = 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-git-repo-info'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1'
  spec.files = Dir['lib/**/*.rb', 'bin/*', 'README.md']
  spec.require_paths = ['lib']
  spec.metadata = { 'github_repo' => 'ssh://github.com/morimelon/minimori-packages', 'documentation_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-git-repo-info#readme', 'source_uri' => 'https://github.com/morimelon/minimori-packages/tree/main/packages/rubygems/morimelon-git-repo-info' }
  spec.bindir = 'bin'
  spec.executables = ['morimelon-copy'] if spec.name == 'morimelon-copy-to-clipboard-cli'
end
