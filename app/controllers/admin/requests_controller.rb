module Admin
    class RequestsController < ApplicationController
      def index
        store = ServiceRequestStore.new
        @requests = store.all

        # Apply filters if present
        @requests = @requests.select { |r| r["status"] == params[:status] } if params[:status].present?
        @requests = @requests.select { |r| r["service_category"] == params[:service_category] } if params[:service_category].present?
        @requests = @requests.select { |r| r["severity"] == params[:severity] } if params[:severity].present?

        # Calculate stats for dashboard
        all_requests = store.all
        @total_count = all_requests.count
        @pending_count = all_requests.count { |r| r["status"] == "submitted" || r["status"] == "triaged" }
        @in_progress_count = all_requests.count { |r| r["status"] == "scheduled" || r["status"] == "in_progress" }
        @completed_count = all_requests.count { |r| r["status"] == "completed" }
      end
  
      def show
        @request = ServiceRequestStore.new.find(params[:id])

        unless @request
          redirect_to admin_requests_path, alert: "Request not found"
          return
        end

        @updates = RequestUpdateStore.new.for_request(@request["id"])
      end
  
      def update
        req = ServiceRequestStore.new.find(params[:id])

        unless req
          redirect_to admin_requests_path, alert: "Request not found"
          return
        end

        # Update status
        ServiceRequestStore.new.update(req["id"], status: params[:status])

        # Add automatic status message
        msg = status_message(params[:status])
        RequestUpdateStore.new.add(
          request_id: req["id"],
          created_by: "system",
          visible_to_customer: true,
          message: msg
        )

        redirect_to admin_request_path(req["id"]), notice: "Status updated"
      end

      def destroy
        req = ServiceRequestStore.new.find(params[:id])

        unless req
          redirect_to admin_requests_path, alert: "Request not found"
          return
        end

        # Note: JsonStore doesn't have a delete method, so you'd need to add one
        # For now, just redirect with a notice
        redirect_to admin_requests_path, alert: "Delete functionality needs to be implemented in JsonStore"
      end

      private
      
      def status_message(status)
        messages = {
          "submitted" => "Your request has been received and is being reviewed.",
          "triaged" => "Your request has been triaged and assigned to our team.",
          "scheduled" => "A service appointment has been scheduled.",
          "in_progress" => "Our team is currently working on your request.",
          "completed" => "Your service request has been completed.",
          "cancelled" => "This request has been cancelled."
        }
        messages[status] || "Status updated."
      end
    end
  end