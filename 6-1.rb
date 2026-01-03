require 'stringio'

FILE = StringIO.new '123 328  51 64 
 45 64  387 23 
  6 98  215 314
*   +   *   +'

FILE = open('6.txt')

matrix = FILE.readlines.map(&:split)

pp matrix
  .transpose
  .map{ |ops| *operands, op = ops; operands.map(&:to_i).reduce(&op.to_sym)}
  .sum
