class RequestsController < ApplicationController
  
  def create
    # requests are either marked as regular or urgent (for actively leaking roofs) so that they can be prioritized
    severity = "standard"
    severity = "urgent" if params[:urgent] == "1"
    
    req = ServiceRequestStore.new.create(
      customer_name: params[:customer_name],
      customer_email: params[:customer_email],
      service_category: params[:service_category],
      service_type: params[:service_type],
      address: params[:address],
      issue_category: params[:issue_category], #dependent on service category
      description: params[:description],
      availability: params[:availability],
      severity: severity
    )

    # add confirmation message to timeline
    RequestUpdateStore.new.add(
      request_id: req["id"],
      created_by: "system",
      visible_to_customer: true,
      message: "Request received."
    )
    
    redirect_to request_path(req["tracking_id"])
  end

  # Shows one service request and timeline with updates
  def show

    # finds request using tracking id (MARS-XXXXXX) or alternatively the UUID
    @request = ServiceRequestStore.new.find_by_tracking_id(params[:id]) || ServiceRequestStore.new.find(params[:id])

    unless @request
      @tracking_id = params[:id]
      return render :not_found
    end

    @updates = RequestUpdateStore.new.for_request(@request["id"])
  end
end