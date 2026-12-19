module Enumerable
  # Your code goes here
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?

    if self.class == Array
      binding.b
      self.each_with_index do |element, index|
        yield(element, index)
      end
    else 
      self.each_with_index do |key, index|
        yield(key[0], index)
      end
    end
  end

  def my_select
    return to_enum(:my_select) unless block_given?

    if self.class == Array
      self.select do |element|
        yield(element)
      end
    else 
      self.select do |key, value|
        yield(key, value)
      end
    end
  end

  def my_all?
    return to_enum(:my_all) unless block_given?

    if self.class == Array
      self.all? do |element|
        yield(element)
      end
    else
      self.all? do |key, value|
        yield(key, value)
      end
    end
  end

  def my_any?
    return to_enum(:my_any?) unless block_given?

    if self.class == Array 
      self.any? do |element|
        yield(element)
      end
    else 
      self.any? do |key, value|
        p yield(key, value)
      end
    end
  end

  def my_none?
    return to_enum(:my_none?) unless block_given?

    if self.class == Array
      self.none? do |element|
        yield(element)
      end
    else
      self.none? do |key, value|
        p yield(key, value)
      end
    end
  end

  def my_count
    return self.count unless block_given?

    if self.class == Array
      self.count do |element|
        yield(element)
      end
    else
      p (self.count do |key, value|
        yield(key, value)
      end)
    end
  end

  def my_map
    return to_enum(:my_map) unless block_given?

    if self.class == Array
      self.map do |element|
        yield(element)
      end
    else 
      p (self.map do |key, value|
        yield(key, value)
      end)
    end
  end

  def my_inject(initial = 0)
    return to_enum(:my_inject) unless block_given?

    if self.class == Array
    accumulator = initial
      self.each do |element|
        accumulator = yield(accumulator, element)
      end
    accumulator
    else
      accumulator = initial
      self.each do |key, value|
        accumulator = yield(accumulator, key, value)
      end
      p accumulator
    end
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

class Hash
  def my_each
    return to_enum(:my_each) unless block_given?

    self.each do |k, v|
      yield(k, v)
    end
  end
end
