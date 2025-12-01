#!/usr/bin/env ruby
position = 50
count = 0
count2 = 0

File.readlines('input.txt', chomp: true).each do |line|
  direction = line[0] == 'R' ? 1 : -1
  steps = line[1..-1].to_i

  count2 += (steps + position * direction % 100) / 100
  position = (position + direction * steps) % 100
  count += 1 if position == 0
end
puts "Part 1 answer: #{count}"
puts "Part 2 answer: #{count2}"
