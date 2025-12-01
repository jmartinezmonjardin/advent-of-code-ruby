#!/usr/bin/env ruby
position = 50
count = 0
count2 = 0

File.readlines('input.txt', chomp: true).each do |line|
  from = position
  direction = line[0]
  steps = line[1..-1].to_i
  
  if steps >= 100
    count2 += steps / 100
    steps = steps % 100
  end

  if direction == 'L'
    position -= steps
    position = 100 - position.abs if position < 0
    count2 += 1 if from < position && from != 0 && position != 0
  elsif direction == 'R'
    position += steps
    position = position - 100 if position >= 100
    count2 += 1 if from > position && from != 0 && position != 0
  end

  # puts "Moved from #{from} to #{position} (#{direction}#{steps})"
  count += 1 if position == 0
end
puts "Part 1 answer: #{count}"
puts "Part 2 answer: #{count} + #{count2} = #{count + count2}"
