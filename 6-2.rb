require 'stringio'

FILE = StringIO.new(
'123 328  51 64 
 45 64  387 23 
  6 98  215 314
*   +   *   +')

FILE = open('6.txt')

lines = FILE.readlines

ops = lines.last.scan /\S/
result = lines[...-1]
  .map!(&:chomp)
  .map{|l| l.chars}
  .transpose
  .chunk{ |l| l.all?{_1 == ' '} }
  .to_a
  .filter_map do |spacer, data|
    next if spacer
    data.map{_1.join.to_i}
  end.map.with_index do |data, index|
    data.reduce(ops[index])
  end

  pp result.sum
