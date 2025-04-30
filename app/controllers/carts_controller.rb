class CartsController < ApplicationController
  def update
    session[:cart_items] ||= []
    session[:cart_items] << Photo.find(params[:photo_id])
    session[:cart_items].uniq! { _1["id"] }

    # simulate slow response
    sleep 0.5
  end
end
