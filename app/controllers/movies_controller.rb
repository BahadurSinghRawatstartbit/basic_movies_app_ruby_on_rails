class MoviesController < ApplicationController
  before_action :set_movie , only: [:show,:edit,:update, :destroy]
  before_action :require_user, except: [:show, :index]
  def index
    # @movies = Movie.all
    @movies=Movie.paginate(page: params[:page], per_page: 4)
    @geners = Genre.all
  end
# @movies=Movie.paginate(page: params[:page], per_page: 5)
  def show
  end

  def new
    
    @movie=Movie.new
  end

  def edit
  end
  def update
    if @movie.update(movie_parms)
      flash[:notice] = "movie updated successfully!"
      redirect_to @movie
    else
      flash.now[:alert] = "Please correct the errors below."
      render :edit
    end
  end
  def destroy
    @movie = Movie.find(params[:id])
    @movie.destroy
    flash[:notice] = "movie deleted!"
    redirect_to customers_path
  end
  def create
    
    @movie=Movie.new(movie_parms)

    if @movie.save
      flash[:notice] = "Movies Created successfully!"
      redirect_to @movie 
    else
      render :new
    end
  end
  def movie_parms
    params.require(:movie).permit(:name, :director, :released_year, :genre_id)
  end
  def set_movie
    @movie=Movie.find(params[:id])
  end
end
