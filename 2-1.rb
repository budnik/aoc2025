result = open('2.txt').read.chomp.split(',').flat_map do |nums|
  a,b = nums.split('-').map(&:to_i)
  (a..b).filter_map do |n|
    next if (s = Math.log10(n).to_i.succ).odd?
    n if n.to_s[...s/2] == n.to_s[s/2..]
  end
end.sum
pp result
