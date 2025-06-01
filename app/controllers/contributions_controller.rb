class ContributionsController < ApplicationController
  def create
    @contribution = Contribution.new(contribution_params)
    @contribution.user = current_user
    @contribution.project_id = params[:project_id]
    @contribution.content = content
  end

  def update
    @contribution = Contribution.find(params[:id])
    if @contribution.update(contribution_params)
      redirect_back fallback_location: root_path, notice: "contribution updated!"
    else
      render :edit, status: unprocessable_entity
    end
  end

  def show
    @contribution = Contribution.find(params[:id])
  end

  # private
  def contribution_params
    params.require(:contribution).permit(:user_id, :project_id, :content)
  end
end
