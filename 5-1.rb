require 'stringio'
FILE= StringIO.new '3-5
10-14
16-20
12-18

1
5
8
11
17
32'
FILE=open('5.txt')

ranges, ingredients = FILE.read.split(/\n\n/)

ranges = ranges.each_line.map do |line|
  Range.new *line.chomp.split(?-).map(&:to_i)
end

fresh = ingredients.each_line.select do |i|
  ranges.any? {|r| r.include? i.to_i }
end


pp fresh.count


