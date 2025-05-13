class PagesController < ApplicationController
  before_action :authenticate_user!, only: [ :intro, :scrapbook, :submit, :update ]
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
    @scrapbook_order = @user.scrapbook
    @previous_user = @user.prev_item
    @next_user = @user.next_item
  end

  def update
    @user = User.find(params[:id])
    if @user == current_user
      json_parsed_order = JSON.parse(params[:user][:scrapbook])
      @user.scrapbook = json_parsed_order
      if @user.update(user_params)
        redirect_to @user
      else
        render :user_root, status: :unprocessable_entity
      end
    else
      render :user_root, status: :unauthorized
    end
  end

  def submit
  end

  private
  def user_params
    params.expect(user: [ :scrapbook ])
  end
end
