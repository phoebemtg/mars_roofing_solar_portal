class RequestUpdateStore < JsonStore
    def initialize
      super(filename: "request_updates.json")
    end

    def for_request(request_id)
      where { |u| u["request_id"] == request_id }
        .sort_by { |u| u["created_at"] }
        .reverse  # newest first
    end

    # Convenience method - just calls create
    def add(attrs)
      create(attrs)
    end
  end