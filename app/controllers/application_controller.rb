class ApplicationController < ActionController::API
  def list_data_good
    params.permit(:text)
    data =
      Mydata.where("text LIKE ?", "%#{params[:text]}%").order(:int1).limit(1000) # <- Good: limit the number of results
    lucky_number = 0
    data.each { |item| lucky_number += item.int2 % 7 }
    render json: { lucky_number: lucky_number }
  end

  def list_data_bad
    params.permit(:text)
    data = Mydata.where("text LIKE ?", "%#{params[:text]}%").order(:int1) # <- Bad: no limit on results
    lucky_number = 0
    data.each { |item| lucky_number += item.int2 % 7 }
    render json: { lucky_number: lucky_number }
  end
end
