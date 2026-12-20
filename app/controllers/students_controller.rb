class StudentsController < ApplicationController
  before_action :set_student, only: %i[ show edit update destroy ]

def index
  if params[:filter_name].present?
    @students = Student.where("name LIKE ?", "%#{params[:filter_name]}%")
  else
    @students = Student.all
  end

  sort_col = %w[name email].include?(params[:sort]) ? params[:sort] : "name"
  sort_dir = %w[asc desc].include?(params[:dir]) ? params[:dir] : "asc"
  @students = @students.order("#{sort_col} #{sort_dir}")

  page = params[:page]&.to_i || 1
  per_page = 5
  @students = @students.offset((page -1)*per_page).limit(per_page)
end


  def show
  end

  def new
    @student = Student.new
  end

  def edit
  end

  def create
    @student = Student.new(student_params)
    if @student.save
  flash[:notice] = "Student saved successfully!"
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to students_path }
  end

    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("student_form", partial: "form", locals: { student: @student })
        end
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    if @student.update(student_params)
  flash[:notice] = "Student updated successfully!"
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to students_path }
  end

    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("student_form", partial: "form", locals: { student: @student })
        end
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

 def destroy
  @student.destroy
  flash[:notice] = "Student deleted."
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to students_path }
  end
end

  private

  def set_student
    @student = Student.find(params[:id])
  end

 def student_params
  params.require(:student).permit(:name, :email, study_group_ids: [])
end
end
