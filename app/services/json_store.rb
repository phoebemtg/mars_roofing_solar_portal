class JsonStore

    def initialize(filename:)
      @path = Rails.root.join("tmp", filename)
      FileUtils.mkdir_p(File.dirname(@path))
      File.write(@path, "[]") unless File.exist?(@path)
    end
  
    def all
      JSON.parse(File.read(@path))
    end
  
    def find(id)
      all.find { |r| r["id"] == id } #finds record via id
    end
  
    def create(attrs)
        records = all
        new_record = attrs.transform_keys(&:to_s).merge( #more generic so it can handle any attribute
          "id" => SecureRandom.uuid,
          "created_at" => Time.current.to_s,
          "updated_at" => Time.current.to_s
        )
        records.unshift(new_record)  # Adds to beginning of array
        save(records)
        new_record
      end
  
      def update(id, attrs)
        records = all
        record = records.find { |r| r["id"] == id }
        return unless record 
        
        # Iterate through each updated value
        attrs.each do |key, value|
          record[key.to_s] = value
        end
        
        record["updated_at"] = Time.current.to_s
        save(records)
        record
      end
    def where(&block)
      all.select(&block)
    end
  
    private
  
    def save(records)
      File.write(@path, JSON.pretty_generate(records))
    end
  end