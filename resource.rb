class Resource
  attr_reader :id, :name, :category

  def initialize(id:, name:, category:)
    @id = id
    @name = name
    @category = category
    @current_booking = nil 
  end

  # Check if resource is free
  def available?
    @current_booking.nil?
  end

  # Assign a booking to this resource
  def assign_booking(booking)
    @current_booking = booking
  end

  # Remove booking (when cancelled)
  def clear_booking
    @current_booking = nil
  end
end