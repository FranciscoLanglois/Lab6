class TreatmentsController < ApplicationRecord
    before_action :set_appointment

    def new
        @treatment = @appointment.treatments.build
    end

    def edit
        @treatment = @appointment.treatments.find(params[:id])
    end

    def create
        @treatment = @appointment.treatments.build(treatment_params)
        if @treatment.save
            flash[:notice] = "The treatment has been created correctly"
            redirect_to appointment_path(@appointment)
        else
            render :new, status: :unprocessable_entity
        end
    end

    def update
        @treatment = @appointment.treatments.find(params[:id])
        if @treatment.update(treatment_params)
            flash[:notice] = "The treatment has been created correctly"
            redirect_to appointment_path(@appointment)
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @treatment = @appointment.treatments.find(params[:id])
        @treatment.destroy
        flash[:notice] = "The treatment has been deleted correctly"
        redirect_to appointment_path(@appointment)
    end

    private
    def set_treatment
        @appointment = treatment.find(params[:treatment_id])
    end

    def treatment_params
        params.require(:treatment).permit(:appointment, :name, :medication, :desage, :notes, :administered_ad)
    end
end