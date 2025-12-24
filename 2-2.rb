result = open('2.txt').read.chomp.split(',').flat_map do |nums|
  a,b = nums.split('-').map(&:to_i)
  (a..b).filter_map do |n|
    s = Math.log10(n).to_i.succ
    nn = n.to_s
    n if 1.upto(s/2).any? do |c|
      Regexp.new("^(#{nn[...c]})+$").match?(nn)
    end
  end
end.sum
pp result
