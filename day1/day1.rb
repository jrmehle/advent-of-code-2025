puts "Day 1"

zero_dial_count = 0
dial = (0..99).to_a
# rotate to initial position
dial = dial.rotate(50)

File.foreach("input_test.txt") do |line|
  if !line.empty?
    sign = line.start_with?("L") ? -1 : 1
    clicks = line.tr("LR", '').to_i

    rotation = sign * clicks
    dial = dial.rotate(rotation)
    puts dial.first
    zero_dial_count += 1 if dial.first.zero?
  end
end

puts zero_dial_count
