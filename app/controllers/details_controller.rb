class DetailsController < ApplicationController
	def new
		@detail = Detail.new
	end

	def index
    	@details = Detail.all
  	end

	def create
		@detail = Detail.new(detail_params)
		if @detail.save
			RankCalculatorJob.perform_later(@detail.id)
			redirect_to details_path
		else
			render :new
		end
	end

	def detail_params
		params.require(:detail).permit(:name, :age, :email)
	end
end
