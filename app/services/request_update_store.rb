class RequestUpdateStore < JsonStore
    def initialize
      super(filename: "request_updates.json")
    end

    def for_request(request_id)
      # Get all updates for this request
      where { |u| u["request_id"] == request_id }
        .sort_by { |u| u["created_at"] } # newest results first
        .reverse
    end

    # Alias for create method
    def add(attrs)
      create(attrs)
    end
  end