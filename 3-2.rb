require 'stringio'

res = open('3.txt').readlines.map!(&:chomp).compact.map do |line|
  l = line.chars
  r = []


  -12.upto(-1).inject(line.chars) do |chars, i|
    chars[1+chars.index(chars[..i].max.tap(&r.method(:push)))..]
  end
  pp r.reduce(:+).to_i
end.sum
pp res