require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_copy_satisfies_only_one_request
    requests = [7, 2, 7, 3, 7, 2].freeze
    stock = [7, 2, 7].freeze
    assert_equal [3, 7, 2], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 3, 7, 2], requests
    assert_equal [7, 2, 7], stock
  end

  def test_empty_and_sufficient_stock
    assert_equal [4, 4], Circulation.missing([4, 4], [])
    assert_equal [], Circulation.missing([], [4])
    assert_equal [], Circulation.missing([4, 4], [4, 4, 4])
  end
end
