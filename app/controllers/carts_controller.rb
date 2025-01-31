class CartsController < ApplicationController
  def update
    session[:cart_items] ||= []
    session[:cart_items] << Photo.find(params[:photo_id])
    session[:cart_items].uniq!

    # simulate slow response
    sleep 0.5

    # enable refreshing in the same browser
    render turbo_stream: turbo_stream.refresh(request_id: nil)
  end
end
