class ReviewsController < ApplicationController
  def index
    @reviews = Review.order(visited_on: :desc, created_at: :desc)
  end

  def show
    @review = Review.find(params[:id])
  end

  def new
    @review = Review.new
  end

  def create
    @review = Review.new(review_params)

    if @review.save
      redirect_to @review, notice: "Review saved."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review).permit(
      :name, :location, :visited_on, :overall_rating, :would_return,
      :best_thing, :worst_thing, :roll_with_it_notes, :tiktok_hook,
      *Review::RATING_FIELDS,
      *Review::PRICE_PAIRS.flatten,
      ordering_method: []
    )
  end
end
