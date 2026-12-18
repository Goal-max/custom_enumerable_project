module Enumerable
  # Your code goes here
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?

    if self.class == Array
      self.each_with_index do |element, index|
        yield(element, index)
      end
    elsif self.class == Hash
      self.each_with_index do |key, index|
        yield(key, index)
      end
    end
  end

  def my_select
    return to_enum(:my_select) unless block_given?

    self.select do |element|
      yield(element)
    end
  end

  def my_all?
    self.all? do |element|
      yield(element)
    end
  end

  def my_any?
    self.any? do |element|
      yield(element)
    end
  end

  def my_none?
    self.none? do |element|
      yield(element)
    end
  end

  def my_count
    return self.count unless block_given?

    self.count do |element|
    :qa
      yield(element)
    end
  end

  def my_map
    return to_enum(:my_map) unless block_given?

    self.map do |element|
      yield(element)
    end
  end

  def my_inject(initial = 0)
    accumulator = initial
    self.each do |element|
      accumulator = yield(accumulator, element)
    end
    accumulator
  end
end

# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  # Define my_each here
  def my_each
    return to_enum(:my_each) unless block_given?
    self.each do |element|
      yield(element)
    end
  end
end
