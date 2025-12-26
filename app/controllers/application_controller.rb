class ApplicationController < ActionController::API
  def list_data
    params.permit(:text, :limit)
    data = Mydata.where("text LIKE ?", "%#{params[:text]}%")
      .order(:int1)
      .limit(params[:limit] || 100)
    render json: data
  end
end
