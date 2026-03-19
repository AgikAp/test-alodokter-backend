class UnauthorizedError < StandardError

  def initialize(message = "Unauthorized")
    super(message)
  end
end