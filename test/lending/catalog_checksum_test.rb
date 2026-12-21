require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_weights_start_with_one_and_include_check_digit
    # Weighted sum is 100 with weights 1, 3; reversed weights yield 130
    # for the invalid check digit 9 instead of the valid check digit 7.
    assert Catalog.checksum?('9780306406157'.freeze)
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_only_the_valid_check_digit_is_accepted
    valid = (0..9).select { |digit| Catalog.checksum?("978030640615#{digit}") }
    assert_equal [7], valid
  end
end
