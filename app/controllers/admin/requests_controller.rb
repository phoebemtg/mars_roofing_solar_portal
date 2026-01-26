module Admin
    class RequestsController < ApplicationController
      def index
        store = ServiceRequestStore.new
        @requests = store.all
  
        @requests = @requests.select {|r| r["status"] == params[:status]} if params[:status].present?
        @requests = @requests.select {|r| r["service_category"] == params[:service_category]} if params[:service_category].present?
        @requests = @requests.select {|r| r["service_type"] == params[:service_type]} if params[:service_type].present?
        @requests = @requests.select {|r| r["severity"] == params[:severity]} if params[:severity].present?
      end
  
      def show
        @request = ServiceRequestStore.new.find(params[:id])
        unless @request
          redirect_to root_path, alert: "Request not found"
        end
        @updates = RequestUpdateStore.new.for_request(@request["id"])
      end
  
      def update
        req = ServiceRequestStore.new.find(params[:id])
        unless req
          redirect_to root_path, alert: "Request not found"
        end
  
        # update status
        ServiceRequestStore.new.update(req["id"], status: params[:status])
  
        # saves and adds message update (visible by customer)
        msg = status_message(params[:status])
        RequestUpdateStore.new.create(request_id: req["id"],created_by: "admin",visible_to_customer: true, message: msg)
        redirect_to admin_request_path(req["id"])
      end
      
      private
      
      def status_message(status)
        messages = {
          "submitted" => "We have received your request.",
          "triaged" => "Your request has been triaged and assigned to a crew.",
          "scheduled" => "A visit has been scheduled.",
          "in_progress" => "The work is in progress.",
          "completed" => "The job has been completed.",
          "cancelled" => "The request was cancelled."
        }
        messages[status] || "Status updated."
      end
    end
  end