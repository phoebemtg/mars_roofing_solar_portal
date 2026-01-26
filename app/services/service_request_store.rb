class ServiceRequestStore < JsonStore
    def initialize
      super(filename: "service_requests.json")
    end
  
    def find_by_tracking(tracking_number)
      all.find { |r| r["tracking_number"]&.upcase == tracking_number.upcase }
    end

    def find_by_tracking_id(tracking_id)
      all.find { |r| r["tracking_id"]&.upcase == tracking_id.upcase }
    end

    def create(attrs)
      # Generate unique tracking ID
      tracking_id = loop do
        num = "MARS-#{rand(100000..999999)}"
        break num unless find_by_tracking_id(num)
      end

      super(attrs.merge(
        tracking_id: tracking_id,
        status: "submitted"
      ))
    end
  end