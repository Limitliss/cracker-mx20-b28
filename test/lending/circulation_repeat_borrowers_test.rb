require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_exactly_two_loans_qualify
    assert_equal [7], Circulation.repeat_borrowers([7, 7])
  end

  def test_results_are_unique_sorted_and_input_is_unchanged
    log = [9, 3, 9, 1, 3, 9, 0, 0].freeze
    assert_equal [0, 3, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 3, 9, 1, 3, 9, 0, 0], log
  end

  def test_empty_and_single_loan_borrowers_do_not_qualify
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([3, 1, 0])
  end
end
