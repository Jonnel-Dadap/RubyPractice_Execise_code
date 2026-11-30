loop = [1, 2, 3, 4, 5, 6]

loop.each do |f| 
 puts f
end

def evennumber(n)
  if n.even?
    puts "This is even number!"
  else
    puts "This is Odd number!"
  end

end

  evennumber(20)
  evennumber(3)