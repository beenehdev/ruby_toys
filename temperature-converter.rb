def convert_temperature()

  puts "How many degrees out is it?"
  temperature_number = gets.chomp

  puts "In FAHRENHEIT, CELSIUS, or KELVIN?"
  temperature_sig = gets.chomp

  {temperature_sig.upcase.to_sym => temperature_number.to_f}
end

def choose_conversion(temp)
  puts "What would you like to convert to? \nFAHRENHEIT, CELSIUS, or KELVIN?"
  conversion_selection = gets.chomp.upcase
  
  case conversion_selection
  when "FAHRENHEIT"
    to_fahrenheit(temp)
  when "CELSIUS"
    to_celsius(temp)
  when "KELVIN"
    to_kelvin(temp)
  end
end

def to_celsius(temp)
  
  case temperature_type = temp.keys.first
  when :FAHRENHEIT
    temperature = temp[temperature_type] * 9/5.0 + 32
  when :KELVIN
    temperature = temp[temperature_type] + 273.15
  when :CELSIUS
    puts "No conversion needed. Ignoramus."
  else 
    puts "Oops, something messed up"
  end
  
  temperature
end

def to_fahrenheit(temp)
  
  case temperature_type = temp.keys.first
  when :CELSIUS
    temperature = temp[temperature_type] * 9/5.0 + 32
  when :KELVIN
    temperature = (temp[temperature_type] + 459.67) * 5/9
  when :FAHRENHEIT
    puts "No conversion needed. Fool."
  else 
    puts "Oops, something messed up"
  end
  
  temperature
end

def to_kelvin(temp)
  
  case temperature_type = temp.keys.first
  when :FAHRENHEIT
    temperature = (temp[temperature_type] + 459.67) * 5/9.0
  when :CELSIUS
    temperature = temp[temperature_type] + 273.15
  when :KELVIN
    puts "No conversion needed. Idiot."
  else 
    puts "Oops, something messed up."
  end
  
  temperature
end

temperature = convert_temperature

puts temperature

choose_conversion(temperature)

puts temperature