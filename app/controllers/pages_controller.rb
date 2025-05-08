class PagesController < ApplicationController
  before_action :authenticate_user!, only: [ :intro, :scrapbook, :submit ]
  def home
    render layout: "home"
  end

  def intro
  end

  def scrapbook
    if params[:id] && params[:id] != "my"
      @user = User.find(params[:id])
    else
      @user = User.find(current_user.id)
    end
    @previous_user = @user.prev_scrapbook
    @next_user = @user.next_scrapbook
  end

  def submit
  end
end
