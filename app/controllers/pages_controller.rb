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
      if validate_scrapbook_params(json_parsed_order)
        @user.scrapbook = json_parsed_order
        if @user.update(user_params)
          redirect_to @user
        else
          redirect_to user_root_path, status: :unprocessable_entity
        end
      else
        redirect_to user_root_path, status: :unprocessable_entity
      end
    else
      redirect_to user_root_path, status: :unauthorized
    end
  end

  def submit
  end

  private
  def user_params
    params.expect(user: [ :scrapbook ])
  end

  def validate_scrapbook_params(params)
    params.values.flatten.all? { | value | value.split("_")[0] === "component" && true if Float(value.split("_")[1]) rescue false }
    # to do: check values are unique
  end
end
