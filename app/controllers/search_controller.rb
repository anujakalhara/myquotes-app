class SearchController < ApplicationController
  def index
    quote_query = params[:quote_query]  
    if quote_query.present?
      
      @results = Quote.joins(:categories)   #search quotes by category name
                      .where("categories.name LIKE ?", "%#{quote_query}%")
                      .distinct

      unless logged_in? && is_administrator?    #filter serach results accoding to quotes privacy settings
        if logged_in?
          @results = @results.where("quotes.is_public = ? OR quotes.user_id = ?", true, current_user.id)
        else
         
          @results = @results.where(is_public: true)
        end
      end
    end
  end
end

