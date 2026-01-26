module Admin
    class UpdatesController < ApplicationController
      def create
        req = ServiceRequestStore.new.find(params[:request_id])
        #ensures the request exists
        unless req
          return redirect_to admin_requests_path, alert: "Request not found"
        end
  
        RequestUpdateStore.new.create(request_id: req["id"], created_by: "admin", visible_to_customer: true, message: params[:message].strip)
        redirect_to admin_request_path(req["id"]), notice: "Updated"
      end
    end
  end