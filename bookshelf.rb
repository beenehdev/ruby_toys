class Book
  attr_accessor :genre
  attr_reader :title, :author, :year, 

  def initialize(title, author, year, genre)
    self.class.instances += 1
    @number = self.class.instances

    @title = title
    @author = author
    @year = year
    @genre = genre
  end

  def classic?
    date <= 1950
  end

  def read
    puts "You open up to a random page in #{@title}.. Wow! Those certainly are words!"
  end

end