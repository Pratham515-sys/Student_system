require "csv"

class StudentsController < ApplicationController
  before_action :set_student, only: %i[ show edit update destroy ]

  # GET /students or /students.json
  def index
    @query = params[:q].to_s.strip
    @status = params[:status].to_s
    @students = Student.all
    @students = @students.where("name LIKE :q OR roll_no LIKE :q OR course LIKE :q OR email LIKE :q", q: "%#{Student.sanitize_sql_like(@query)}%") if @query.present?
    @students = @students.where(status: @status) if %w[active inactive graduated].include?(@status)
    @students = @students.order(:name)
    @total_count = @students.count
    @page = [ params[:page].to_i, 1 ].max
    @per_page = 20
    @students = @students.offset((@page - 1) * @per_page).limit(@per_page)
    @student_count = Student.count
    @active_count = Student.where(status: "active").count
    @course_count = Student.distinct.count(:course)
  end

  def export
    send_data students_csv(Student.order(:name)), filename: "students-#{Date.current}.csv", type: "text/csv; charset=utf-8"
  end

  # GET /students/1 or /students/1.json
  def show
  end

  # GET /students/new
  def new
    @student = Student.new
  end

  # GET /students/1/edit
  def edit
  end

  # POST /students or /students.json
  def create
    @student = Student.new(student_params)

    respond_to do |format|
      if @student.save
        format.html { redirect_to @student, notice: "Student was successfully created." }
        format.json { render :show, status: :created, location: @student }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /students/1 or /students/1.json
  def update
    respond_to do |format|
      if @student.update(student_params)
        format.html { redirect_to @student, notice: "Student was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @student }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /students/1 or /students/1.json
  def destroy
    @student.destroy!

    respond_to do |format|
      format.html { redirect_to students_path, notice: "Student was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_student
      @student = Student.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def student_params
      params.expect(student: [ :roll_no, :name, :age, :course, :email, :phone, :status ])
    end

    def students_csv(students)
      CSV.generate(headers: true) do |csv|
        csv << %w[roll_no name age course email phone status]
        students.each do |student|
          row = student.attributes.values_at("roll_no", "name", "age", "course", "email", "phone", "status")
          csv << row.map { |value| spreadsheet_safe(value) }
        end
      end
    end

    def spreadsheet_safe(value)
      return value unless value.is_a?(String) && value.match?(/\A[\u0000-\u0020]*[=+\-@]/)

      "'#{value}"
    end
end
