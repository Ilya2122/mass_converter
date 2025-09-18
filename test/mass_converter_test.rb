require "mass_converter"
require "minitest/autorun"


class MassConverterTest < Minitest::Test
  def test_grams_to_kilograms
    assert_in_delta 1.0, MassConverter::Converter.convert(1000, from: "g", to: "kg"), 0.0001
  end

  def test_kilograms_to_pounds
    assert_in_delta 2.20462, MassConverter::Converter.convert(1, from: "kg", to: "lb"), 0.0001
  end
end