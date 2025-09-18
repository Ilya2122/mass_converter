# frozen_string_literal: true

require_relative "mass_converter/version"

module MassConverter
  class Converter
    UNITS = {
      "g"  => 1.0,
      "kg" => 1000.0,
      "lb" => 453.59237,
      "oz" => 28.3495231
    }

    def self.convert(value, from:, to:)
      raise ArgumentError, "Unknown unit" unless UNITS[from] && UNITS[to]
      grams = value * UNITS[from]  # сначала в граммы
      grams / UNITS[to]            # потом в нужную единицу
    end
  end
end
