require_relative 'lib/my_enumerables'
require 'debug'

p [1, 2, 3].my_each_with_index
hash = { a: 'apple', b: 'banana'}
p hash.my_each_with_index

binding.b
p({ a: 'apple', b: 'banana' }.class)
