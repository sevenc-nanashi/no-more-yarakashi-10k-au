class ApplicationController < ActionController::API
  def list_data_good
    params.permit(:text, :limit)
    limited = [params[:limit]&.to_i || 100, 1000].min
    data =
      Mydata
        .where("text LIKE ?", "%#{params[:text]}%")
        .order(:int1)
        .limit(limited) # <- Good: limit is capped at 1000
    render json: data
  end

  def list_data_bad
    params.permit(:text, :limit)
    unlimited = params[:limit]&.to_i || 1000
    data =
      Mydata
        .where("text LIKE '%#{params[:text]}%'")
        .order(:int1)
        .limit(unlimited) # <- Bad: No limit cap, potential for very large responses
    render json: data
  end
end
