require_relative 'lib/my_enumerables'
require 'debug'

p [1, 2, 3].my_each_with_index
hash = { a: 'apple', b: 'banana'}

hash.my_each_with_index do |key, index|
  puts "key is #{key}"
  puts "index is #{index}"
end

def print(method)
  p method.to_s
  puts 
end

print(:my_select)
hash.my_select do |key, value|
  p value if key == :a
end

print(:my_all?)
hash.my_all? do |key, value|
  p value if key.class == Symbol 
end

print(:my_any?)
hash.my_any? do |key, value|
  value == 'banana'
end

print(:my_none?)
hash.my_none? do |key, value|
  value == 'banana'
end

print(:my_count)
hash.my_count do |key, value|
   value == 'banana'
end

print(:my_map)
hash.my_map do |k, v|
  k.to_s + v
end

print(:my_inject)
hash.my_inject([0]) do |accumulator, k, v|
  accumulator.push(k, v)
end

print(:my_each)
hash.my_each do |k, v|
  p "#{k} and #{v}"
end
