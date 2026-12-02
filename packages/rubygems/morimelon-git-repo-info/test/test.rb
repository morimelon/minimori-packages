require 'minitest/autorun'
require 'morimelon/git_repo_info'

class PackageTest < Minitest::Test
  EXPECTED = { owner: 'morimelon', repo: 'minimori-packages' }.freeze

  def test_parses_every_github_remote_form
    [
      'git@github.com:morimelon/minimori-packages.git',
      'git@github.com:morimelon/minimori-packages',
      'https://github.com/morimelon/minimori-packages',
      'https://github.com/morimelon/minimori-packages.git',
      'https://github.com/morimelon/minimori-packages/',
      'HTTPS://GitHub.com/morimelon/minimori-packages',
      'ssh://git@github.com/morimelon/minimori-packages.git',
      'git://github.com/morimelon/minimori-packages.git'
    ].each { |remote| assert_equal EXPECTED, Morimelon::GitRepoInfo.parse(remote), remote }
  end

  def test_keeps_dots_in_repository_names
    assert_equal({ owner: 'a', repo: 'my.site' }, Morimelon::GitRepoInfo.parse('https://github.com/a/my.site.git'))
  end

  def test_rejects_other_hosts_and_malformed_remotes
    ['https://gitlab.com/a/b', 'https://github.com/only-owner', 'https://github.com/a/b/c', 'not a url', 'http://github.com/a/b', nil].each do |remote|
      assert_raises(ArgumentError, remote.inspect) { Morimelon::GitRepoInfo.parse(remote) }
    end
  end
end
