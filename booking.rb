require_relative "errors"
require_relative "constants"

class Booking
  attr_reader :user, :resource, :status, :created_at

  def initialize(user:, resource:)
    # Only specific roles can book
    unless Constants::ROLES.include?(user.role)
      raise BookingError, "User role not allowed to book"
    end

    # Prevent double booking
    unless resource.available?
      raise BookingError, "Resource is already booked"
    end

    @user = user
    @resource = resource
    @status = Constants::STATUS_ACTIVE
    @created_at = Time.now

    # Link booking to resource
    resource.assign_booking(self)
  end

  # Cancel booking
  def cancel
    
    # Prevent cancelling twice
    if @status == Constants::STATUS_CANCELLED
      raise BookingError, "Booking already cancelled"
    end

    @status = Constants::STATUS_CANCELLED

    # free the resource
    resource.clear_booking
  end
end