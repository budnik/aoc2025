require 'stringio'
nils = 0
open('1-1.txt').readlines.inject(100.times.to_a.rotate(50)) do |array, command|
    rotation = 
      command.chomp[1..].to_i.send(command[0] == 'R' ? :+@ : :-@ )

    nnnn, reminder = array.first.send(:+, rotation).divmod(100)
    nnnn += 1 if array.first.zero? && nnnn.negative?
    nnnn -= 1 if reminder.zero? && nnnn.negative?
    nnnn = 1 if array.first.send(:+, rotation).zero?

    nils += nnnn.abs
    
    puts "start_at: #{array.first} rotation #{command[0]}: #{rotation}, full_circles: #{nnnn} (#{nils}), zero: #{array.first.zero?}"
    #unless (0..100).include?(
    #  array.first.send((command[0] == 'R' ? :+ : :- ), command.chomp[1..].to_i)
    #)


  array.rotate(
    rotation
  )
end

pp nils
