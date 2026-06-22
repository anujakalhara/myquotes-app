class HomeController < ApplicationController
  def index
    @quotes = Quote.includes(:philosopher, :categories).where(is_public: true).take(10)
  end
  def uquotes
  @quotes = Quote.includes(:philosopher, :categories).where(user_id: session[:user_id])
  end

end
