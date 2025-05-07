class PagesController < ApplicationController
  before_action :authenticate_user!, only: [ :intro, :scrapbook, :submit ]
  def home
  end

  def intro
  end

  def scrapbook
  end

  def submit
  end
end
