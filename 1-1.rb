nils = 0
open('1-1.txt').readlines
  .inject(100.times.to_a.rotate(50)) {  
    _1.rotate(_2.chomp[1..].to_i.send((_2[0] == 'R' ? :+@ : :-@ ))).tap{ |code| nils += 1 if code.first.zero? }
  }

pp nils
