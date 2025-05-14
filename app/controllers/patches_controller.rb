class PatchesController < ApplicationController
  before_action :authenticate_admin!, :set_patch,  only: %i[ edit update destroy show ]
  before_action :authenticate_admin!, only: [ :new, :create ]

  layout "home", only: [ :show ]

  def index
    @patches = Patch.all
  end

  def show
    @previous_patch = @patch.prev_item
    @next_patch = @patch.next_item
    @project = current_user.projects.find_by(patch_id: @patch.id)
  end

  def new
    @patch = Patch.new
  end

  def create
    @patch = Patch.new(patch_params)
    if @patch.save
      redirect_to @patch
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @patch.update(patch_params)
      redirect_to @patch
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @patch.destroy
    redirect_to user_root
  end

  def start_project
    @patch = Patch.find(params[:id])
    @project = current_user.projects.find_by(patch_id: @patch.id)

    if @project.nil?
      @project = current_user.projects.create!(patch: @patch)
    end

    redirect_to patch_path(@patch)
  end

  private
    def set_patch
      @patch = Patch.find(params[:id])
    end

    def patch_params
      params.expect(patch: [ :name, :image_url, :description ])
    end
end
