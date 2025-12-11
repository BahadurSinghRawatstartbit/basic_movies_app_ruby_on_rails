class RentalmoviesController < ApplicationController
  before_action :set_rent , only: [:show,:edit,:update, :destroy]
  before_action :require_user, except: [:show, :index]
  def index
    # @movies=Movie.all
    # @customers=Customer.all
    # @rentalmovies=Rentalmovie.all
    @rentalmovies = Rentalmovie.includes(:movie, :customer).all
    
  end

  def show
  end

  def new
    @rentalmovies=Rentalmovie.new
    @movies=Movie.all
    @customers=Customer.all
  end

  def edit
  end
  def create
    @rentalmovie=Rentalmovie.new(rent_params)
    if @rentalmovie.save
      flash[:notice] = "Movie Created for rent successfully!"
      redirect_to @rentalmovie 
    else
      render :new
    end
  end
  def rent_params
    params.require(:rentalmovie).permit(:movie_id ,:customer_id)
  end
  def destroy
    @rentalmovie=Rentalmovie.find(params[:id])
    @rentalmovie.destroy
    flash[:notice]="Rental Movie deleted"
    redirect_to :rentalmovies
  end
  def set_rent
    @rentalmovie=Rentalmovie.find(params[:id])
  end
  
end
