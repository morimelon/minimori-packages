require 'minitest/autorun'
require 'morimelon/redact_secrets'

class PackageTest < Minitest::Test
  def test_redacts_sensitive_keys_and_bearer_tokens
    assert_equal '[REDACTED]', Morimelon::RedactSecrets.call({ 'api_key' => 'abc' })['api_key']
    assert_equal 'Bearer [REDACTED]', Morimelon::RedactSecrets.call('Bearer abc')
    input = { user: 'ada', password: 'hunter2', headers: { 'Authorization' => 'Bearer abc' }, note: 'sent bearer xyz ok', list: [{ accessToken: 't' }] }
    expected = { user: 'ada', password: '[REDACTED]', headers: { 'Authorization' => '[REDACTED]' }, note: 'sent Bearer [REDACTED] ok', list: [{ accessToken: '[REDACTED]' }] }
    assert_equal expected, Morimelon::RedactSecrets.call(input)
  end

  def test_does_not_modify_the_input
    input = { password: 'x', nested: ['Bearer y'] }
    Morimelon::RedactSecrets.call(input)
    assert_equal({ password: 'x', nested: ['Bearer y'] }, input)
  end

  def test_marks_cycles_but_not_shared_references
    loop_hash = { name: 'a' }
    loop_hash[:self] = loop_hash
    assert_equal({ name: 'a', self: '[Circular]' }, Morimelon::RedactSecrets.call(loop_hash))
    shared = { v: 1 }
    assert_equal [{ v: 1 }, { v: 1 }], Morimelon::RedactSecrets.call([shared, shared])
  end

  def test_passes_other_values_through
    object = Object.new
    assert_same object, Morimelon::RedactSecrets.call(object)
    assert_equal 5, Morimelon::RedactSecrets.call(5)
  end
end
