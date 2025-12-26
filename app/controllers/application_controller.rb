class ApplicationController < ActionController::API
  def list_data_good
    params.permit(:text)
    data =
      Mydata.where("text LIKE ?", "%#{params[:text]}%").order(:int1).limit(1000) # <- Good: limit the number of results
    render json: data
  end

  def list_data_bad
    params.permit(:text)
    data = Mydata.where("text LIKE ?", "%#{params[:text]}%").order(:int1)
    # ^-- Bad: no limit on results, lead to performance issues
    render json: data
  end
end
