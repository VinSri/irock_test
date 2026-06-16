def digit_sum(n)
  while n >= 10
    n = n.to_s.chars.sum(&:to_i)
  end
  n
end

print "Enter a positive number: "
input = gets.chomp.to_i
puts digit_sum(input)
