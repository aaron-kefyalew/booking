class BookingManager
  def initialize
    @bookings = [] # stores all bookings
  end

  # Add a booking to the system
  def add_booking(booking)
    @bookings << booking
  end

  # Return only active bookings
  def active_bookings
    @bookings.select { |b| b.status == "active" }
  end

  # Return available resources from a list
  def available_resources(resources)
    resources.select { |r| r.available? }
  end
end