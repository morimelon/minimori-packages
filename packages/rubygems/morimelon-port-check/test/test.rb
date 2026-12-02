require 'minitest/autorun'
require 'socket'
require 'morimelon/port_check'

class PackageTest < Minitest::Test
  def test_reports_free_and_used_ports
    assert Morimelon::PortCheck.available?(0)
    server = TCPServer.new('127.0.0.1', 0)
    port = server.addr[1]
    refute Morimelon::PortCheck.available?(port)
  ensure
    server&.close
  end

  def test_next_free_skips_used_ports
    server = TCPServer.new('127.0.0.1', 0)
    port = server.addr[1]
    found = Morimelon::PortCheck.next_free(port, limit: 20)
    assert found.nil? || found > port
  ensure
    server&.close
  end

  def test_rejects_invalid_arguments
    assert_raises(ArgumentError) { Morimelon::PortCheck.available?(65_536) }
    assert_raises(ArgumentError) { Morimelon::PortCheck.available?('80') }
    assert_raises(ArgumentError) { Morimelon::PortCheck.next_free(0) }
    assert_raises(ArgumentError) { Morimelon::PortCheck.next_free(3000, limit: 0) }
  end
end
