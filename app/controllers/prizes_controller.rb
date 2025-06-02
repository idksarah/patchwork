class PrizesController < ApplicationController
  before_action :authenticate_admin!
  before_action :set_prize, only: %i[ edit update destroy show]
  def index
    @prizes = Prize.all
  end

  def show
    @prize = Prize.find(params[:id])
  end

  def new
    @prize = Prize.new
  end

  def create
    @prize = Prize.new(prize_params)
    if @prize.save
      redirect_to @prize
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @prize.update(prize_params)
      redirect_to @prize
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @prize.destroy
    redirect_back
  end

  private
  def set_prize
    @prize = Prize.find(params[:id])
  end
  def prize_params
    params.expect(prize: [ :name, :image_url, :description, :price, :remaining ])
  end
end
