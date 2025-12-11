class MembershipsController < ApplicationController
  before_action :require_user, except: [:show, :index]
  def index
  end

  def show
  end

  def new
  end

  def edit
  end
end
