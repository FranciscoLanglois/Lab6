class AppointmentsController < ApplicationController
	def index
		@appointments = Appointment.includes(:pet, :vet).all 
	end
	def show
		@appointment = Appointment.find(params[:id])
		@pet = @appointment.pet
		@vet = @appointment.vet
		@treatments = @appointment.treatments
	end

	def new
		@appointment = Appointment.new
	end

	def create
		@appointment = Appointment.new(appointment_params)
		if @appointment.save
			flash[:notice] = "The appointment has been created correctly"
			redirect_to appointment_path(@appointment)
		else
			render :new, status: :unprocessable_entity
		end
	end

	def update
		if @appointment.update(appointment_params)
			flash[:notice] = "The appointment has been created correctly"
			redirect_to appointment_path(@appointment)
		else
			render :edit, status: :unprocessable_entity
		end
	end

	def destroy
		@appointment.destroy
		flash[:notice] = "The appointment has been deleted correctly"
		redirect_to appointments_path
	end

	private
	def set_appointment
		@appointment = appointment.find(params[:id])
	end

	def appointment_params
		params.require(:appointment).permit(:pet_id, :vet_id, :date, :reason, :status)
	end
end