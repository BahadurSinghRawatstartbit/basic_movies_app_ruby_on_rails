class PagesController < ApplicationController
  before_action :require_user, except: [ :index ,:home]

  def home
    @customers=Customer.paginate(page: params[:page], per_page: 2)
    @movies=Movie.paginate(page: params[:page], per_page: 2)
    @users=User.paginate(page: params[:page], per_page: 2)
    # redirect_to customers_path if logged_in?
  end
  def index
    # @customers=Customer.all
    # @movies=Movie.all
    # @users=User.all
    @customers=Customer.paginate(page: params[:page], per_page: 2)
    @movies=Movie.paginate(page: params[:page], per_page: 2)
    @users=User.paginate(page: params[:page], per_page: 2)
  end

  def about
  end
end