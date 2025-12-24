
r = open('3.txt').readlines.map!(&:chomp).map do |l|
  l = l.chars
  first = l[0...-1].max
  last = l[l.index(first).succ..].max

  (first+last).to_i
end.sum
pp r