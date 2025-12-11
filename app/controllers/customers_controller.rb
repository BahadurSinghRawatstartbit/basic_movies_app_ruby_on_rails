class CustomersController < ApplicationController
  before_action :set_customer, only: [:show, :edit, :update, :destroy]
  before_action :require_user, except: [:show, :index]
  # before_action :require_same_user, only: [:edit, :update, :destroy]
  def index
    # byebug
    @customers = Customer.paginate(page: params[:page], per_page: 4)
    @memberships = Membership.all

  end

  def show
  end

  def new
    @customer = Customer.new
    # byebug

  end


  def create
  params[:customer][:dob] = Date.parse(params[:customer][:dob]) rescue nil

  @customer = Customer.new(customer_params)

  if @customer.save
    redirect_to @customer, notice: "Customer created successfully"
  else
    render :new
  end
  end

  # def create
  #   # byebug
  #   if(params[:customer]["dob"] = Date.parse(params[:customer]["dob"]).class == String)
  #     params[:customer]["dob"] = Date.parse(params[:customer]["dob"])
  #   end


      # @customer = Customer.new(customer_params)
      
      # if @customer.save
      #   flash[:notice] = "customer  created successfully!"
      #   redirect_to @customer
      # else
      #   flash.now[:alert] = "Please correct the errors below."
      #   render :new
      # end
    
    
  # end

  def edit
  end
  def update
    if @customer.update(customer_params)
      flash[:notice] = "Customer updated successfully!"
      redirect_to @customer
    else
      flash.now[:alert] = "Please correct the errors below."
      render :edit
    end
  end
  def customer_params

    params.require(:customer).permit(:name,:membership_id,:dob)
  end
  def destroy
    @customer = Customer.find(params[:id])
    @customer.destroy
    flash[:notice] = "customer deleted!"
    redirect_to customers_path

  end
  def set_customer
    @customer = Customer.find(params[:id])
  end
  # def require_same_user
  #   if current_user != @article.user
  #     flash[:alert] = "You can only edit or delete your own article"
  #     redirect_to @article
  #   end
  # end


end

