def get_user_input()
  puts "How many degrees out is it?"
  temperature_number = gets.chomp
  puts "In Fahrenheit, Celsius, or Kelvin?"
  temperature_sig = gets.chomp
  {temperature_sig.to_sym => temperature_number.to_f}
end

temperature = get_user_input 

def celsius_conversion(temperature)
  case temperature
  when :fahrenheit
    temperature = 
  when :celsius
    temperature =
  when :kelvin
    "No conversion needed"
  else "Oops, something messed up"
  end
end

def fahrenheit_conversion(temperature)
  case temperature
  when :fahrenheit
    temperature = 
  when :celsius
    temperature =
  when :kelvin
    "No conversion needed"
  else "Oops, something messed up"
  end
end

def kelvin_conversion(temperature)
  case temperature
  when :fahrenheit
    temperature = 
  when :celsius
    temperature =
  when :kelvin
    "No conversion needed"
  else "Oops, something messed up"
  end
end
