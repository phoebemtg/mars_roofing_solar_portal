module Admin::RequestsHelper
  def status_badge_class(status)
    case status
    when "submitted"
      "px-3 py-1 text-xs font-semibold rounded-full bg-blue-100 text-blue-800"
    when "triaged"
      "px-3 py-1 text-xs font-semibold rounded-full bg-yellow-100 text-yellow-800"
    when "scheduled"
      "px-3 py-1 text-xs font-semibold rounded-full bg-purple-100 text-purple-800"
    when "in_progress"
      "px-3 py-1 text-xs font-semibold rounded-full bg-orange-100 text-orange-800"
    when "completed"
      "px-3 py-1 text-xs font-semibold rounded-full bg-green-100 text-green-800"
    else
      "px-3 py-1 text-xs font-semibold rounded-full bg-gray-100 text-gray-800"
    end
  end
end