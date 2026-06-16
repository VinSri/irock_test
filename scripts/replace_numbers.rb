def replace_numbers(str)
  str.gsub(/\d+/, "NUMBER")
end

puts replace_numbers("abc 123 def 345 6")
