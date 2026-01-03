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
end.sort_by!(&:first)

a = [ranges.first]
ranges.each_with_index do |r, i|
  if a[-1].include? r.first

    a[-1] = [a[-1].min, r.min].min .. [a[-1].max, r.max].max
  else
    a.push r
  end
end

pp a.map(&:size).sum
