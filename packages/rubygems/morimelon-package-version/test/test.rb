require 'minitest/autorun'
require 'morimelon/package_version'

class PackageTest < Minitest::Test
  def test_returns_installed_version
    assert_match(/\A\d/, Morimelon::PackageVersion.of('minitest'))
    assert_equal Gem::Specification.find_by_name('minitest').version.to_s, Morimelon::PackageVersion.of('minitest')
  end

  def test_raises_for_missing_gems
    assert_raises(Gem::LoadError) { Morimelon::PackageVersion.of('morimelon-no-such-gem') }
  end

  def test_rejects_invalid_names
    assert_raises(ArgumentError) { Morimelon::PackageVersion.of('') }
    assert_raises(ArgumentError) { Morimelon::PackageVersion.of(nil) }
    assert_raises(ArgumentError) { Morimelon::PackageVersion.of(:minitest) }
  end
end
