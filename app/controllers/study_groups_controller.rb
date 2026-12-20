class StudyGroupsController < ApplicationController
  before_action :set_study_group, :only => [:show, :edit, :update, :destroy]

def index
  if params[:filter_title].present?
    @study_groups = StudyGroup.where("title LIKE ?","%#{params[:filter_title]}%")
  else
    @study_groups = StudyGroup.all
  end

  sort_col = %w[title].include?(params[:sort]) ? params[:sort] : "title"
  sort_dir = %w[asc desc].include?(params[:dir]) ? params[:dir] : "asc"
  @study_groups = @study_groups.order("#{sort_col} #{sort_dir}")

  page = params[:page]&.to_i ||1
  per_page =5
  @study_groups = @study_groups.offset((page-1)*per_page).limit(per_page)
end


  def show
  end

  def new
    @study_group = StudyGroup.new
  end

  def create
    @study_group = StudyGroup.new(study_group_params)
   if @study_group.save
  flash[:notice] = "Group saved successfully!"
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to study_groups_path }
  end

    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("group_form", partial: "form", locals: { study_group: @study_group })
        end
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
   if @study_group.update(study_group_params)
  flash[:notice] = "Group updated successfully!"
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to study_groups_path }
  end

    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("group_form", partial: "form", locals: { study_group: @study_group })
        end
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

 def destroy
  @study_group.destroy
  flash[:notice] = "Group deleted."
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to study_groups_path }
  end
end


  private

  def set_study_group
    @study_group = StudyGroup.find(params[:id])
  end

  def study_group_params
    params.require(:study_group).permit(:title, :description, student_ids: [])
  end
end
