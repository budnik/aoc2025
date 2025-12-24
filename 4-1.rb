# require 'stringio'

# lines =StringIO.new('..@@.@@@@.
# @@@.@.@.@@
# @@@@@.@.@@
# @.@@@@..@.
# @@.@@@@.@@
# .@@@@@@@.@
# .@.@.@.@@@
# @.@@@.@@@@
# .@@@@@@@@.
# @.@.@@@.@.')


lines = open('4.txt').readlines.map!(&:chomp).compact

lines.define_singleton_method(:neibours) do |x, y|
  deltas = [-1, 0, 1].product([-1, 0, 1]) - [[0, 0]]
  deltas.filter_map do |dx, dy|
    nx, ny = x + dx, y + dy
    next if nx.negative? || ny.negative?
    self.fetch(ny, [])[nx]
  end.compact
end

count = 0
lines.each.with_index do |line, y|
  line.chomp.chars.each_with_index do |char, x|
    if char == ?@ && lines.neibours(x, y).count(?@) < 4
      count += 1
    end
  end
end

pp count