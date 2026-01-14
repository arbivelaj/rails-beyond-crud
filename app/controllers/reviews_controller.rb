class ReviewsController < ApplicationController
  def new
    @review = Review.new
    @restaurant = Restaurant.find(params[:restaurant_id])
    # we need a new empty review and we also need the restaurnt for which the review is being created
  end

  def create
    # create a new review with the content from the form
    @review = Review.new(review_params)
    # find the restaurant which has been reviewed
    @restaurant = Restaurant.find(params[:restaurant_id])
    # associate the review to the restaurant
    @review.restaurant = @restaurant # assign the restaurant id to ther review
    # save the review
    if @review.save
      redirect_to @restaurant
      # redirect_to restaurant_path(@restaurant)
    else
      ###
    end
    # redirect to the show page of the restaurant
  end

  private

  def review_params
    params.require(:review).permit(:content)
  end
end
