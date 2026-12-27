# frozen_string_literal: true

# Provides additional methods for Array.
class Array
  # Returns true iff the array is not empty.
  def nonempty?
    !empty?
  end
end

# Provides additional methods for Integer.
class Integer
  # Returns true if the integer is a positive number.
  def positive?
    self > 0
  end

  # Returns true if the integer is not a positive number.
  def nonpositive?
    self <= 0
  end

  # Returns true if the integer is a negative number.
  def negative?
    self < 0
  end

  # Returns true if the integer is not a negative number.
  def nonnegative?
    self >= 0
  end
end

# Provides additional methods for String.
class String
  # Set of all known positive responses.
  POSITIVE_RESPONSES = Set.new %w[ok okay sure y ye yeah yes]
  # Set of all known negative responses.
  NEGATIVE_RESPONSES = Set.new %w[n nah no nope]

  # Returns true iff the string is affirmative/positive.
  def is_positive?
    POSITIVE_RESPONSES.include?(self)
  end

  # Returns true iff the string is negatory/negative.
  def is_negative?
    NEGATIVE_RESPONSES.include?(self)
  end
end
