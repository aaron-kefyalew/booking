require_relative "user"
require_relative "resource"
require_relative "booking"
require_relative "booking_manager"

# Create manager
manager = BookingManager.new

# Create users
user1 = User.new(id: 1, name: "aaron", role: "student")
user2 = User.new(id: 2, name: "nigus", role: "assistant")
user3 = User.new(id: 3, name: "kal", role: "guest") # invalid role

# Create resources
microscope = Resource.new(id: 1, name: "Microscope", category: "lab")
router = Resource.new(id: 2, name: "Router", category: "electronics")
switch = Resource.new(id: 3, name: "Switch", category: "electronics")
printer = Resource.new(id: 4, name: "Printer", category: "office")

resources = [microscope, router, switch, printer]

# Valid booking
booking1 = Booking.new(user: user1, resource: microscope)
manager.add_booking(booking1)
puts "Booking 1 created"

# Try invalid role
begin
  Booking.new(user: user3, resource: router)
rescue => e
  puts "Error: #{e.message}"
end

# Try double booking
begin
  Booking.new(user: user2, resource: microscope)
rescue => e
  puts "Error: #{e.message}"
end

# Show active bookings
puts "\nActive bookings:"
manager.active_bookings.each do |b|
  puts "#{b.user.name} booked #{b.resource.name}"
end

# Cancel booking
booking1.cancel
puts "\nBooking cancelled"

# Show available resources
puts "\nAvailable resources:"
manager.available_resources(resources).each do |r|
  puts r.name
end
