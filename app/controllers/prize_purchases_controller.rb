class PrizePurchasesController < ApplicationController
  def create
    prize = Prize.find(params[:prize_id])
    # puts(params[:prize_id])
    # if prize == nil
    #   puts("this fucko doesnt exist")
    # else
    #   puts("he here!1")
    #   puts(prize)
    # end
    PrizePurchase.create!(user: current_user, prize: prize)
    PrizePurchase.new(current_user, prize).call
    redirect_to prizes_path, notice: "#{prize.name} purchased!"
    rescue => e
      redirect_back fallback_location: prizes_path, alert: e.message
  end
end
