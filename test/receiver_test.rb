# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_delivers_complete_records_before_the_partial_suffix
    delivered = []
    receiver = Receiver.new { |id| delivered << id }

    receiver.receive(%({"id":"a"}\n{"id":"b"}\n{"id":))
    assert_equal %w[a b], delivered

    receiver.receive(%("c"}\n{"id":"d"}\n))
    receiver.receive('')
    assert_equal %w[a b c d], delivered
  end
end
