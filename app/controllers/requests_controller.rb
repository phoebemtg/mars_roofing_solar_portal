class RequestsController < ApplicationController
  
  def create
    # Basic validation - normally would use model validations but keeping it simple with JSON storage
    if params[:customer_name].blank? || params[:customer_email].blank? || params[:description].blank?
      flash[:error] = "Please fill out all required fields (Name, Email, and Description)"
      redirect_to new_request_path
      return
    end

    # Mark urgent requests (like active leaks) so they can be prioritized
    severity = "standard"
    severity = "urgent" if params[:urgent] == "1"
    
    req = ServiceRequestStore.new.create(
      customer_name: params[:customer_name],
      customer_email: params[:customer_email],
      service_category: params[:service_category],
      service_type: params[:service_type],
      address: params[:address],
      issue_category: params[:issue_category],
      description: params[:description],
      availability: params[:availability],
      severity: severity
    )

    # Add initial confirmation message to the timeline
    RequestUpdateStore.new.create(
      request_id: req["id"],
      created_by: "system",
      visible_to_customer: true,
      message: "Request received."
    )
    
    redirect_to request_path(req["tracking_id"])
  end

  # Track request - redirects to show page
  def track
    if params[:tracking_id].present?
      redirect_to request_path(params[:tracking_id])
    else
      redirect_to root_path, alert: "Please enter a tracking ID"
    end
  end

  # Shows one service request and timeline with updates
  def show
    # Try to find by tracking ID first (MARS-XXXXXX), fall back to UUID for admin links
    @request = ServiceRequestStore.new.find_by_tracking_id(params[:id]) || ServiceRequestStore.new.find(params[:id])

    unless @request
      redirect_to root_path, alert: "Please enter a valid tracking ID in the format MARS-XXXXXX"
      return
    end

    @updates = RequestUpdateStore.new.for_request(@request["id"])
  end
end