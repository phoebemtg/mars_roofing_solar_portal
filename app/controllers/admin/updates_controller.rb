module Admin
    class UpdatesController < ApplicationController
      def create
        req = ServiceRequestStore.new.find(params[:request_id])

        unless req
          redirect_to admin_requests_path, alert: "Request not found"
          return
        end

        RequestUpdateStore.new.add(
          request_id: req["id"],
          created_by: "admin",
          visible_to_customer: true,
          message: params[:message].strip
        )

        redirect_to admin_request_path(req["id"]), notice: "Message sent"
      end
    end
  end