class OwnersController < ApplicationController
	before_action :set_owner, only: [:show, :edit, :update, :destroy]
	def index
		@owners = Owner.includes(:pets).all 
	end

	def show
		@owner = Owner.find(params[:id])
		@pets = @owner.pets
	end

	def new
    	@owner = Owner.new
  	end

  	def create
    	@owner = Owner.new(owner_params)
    	if @owner.save
			flash[:notice] = "The owner has been created correctly"
      		redirect_to @owner
    	else
      		render :new, status: :unprocessable_entity
    	end
  	end

  	def edit
  	end

  	def update
    	if @owner.update(owner_params)
			flash[:notice] = "The owner has been created correctly"
      		redirect_to @owner
    	else
      		render :edit, status: :unprocessable_entity
    	end
  	end

  	def destroy
    	@owner.destroy
		flash[:notice] = "The owner has been deleted correctly"
    	redirect_to owners_url
  	end

  	private
  	def set_owner
    	@owner = Owner.find(params[:id])
  	end

  	def owner_params
    	params.require(:owner).permit(:first_name, :last_name, :email, :phone, :address)
  	end
end
