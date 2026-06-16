class WaitingListsController < ApplicationController
  def new
    @waiting_list = WaitingList.new
  end

  def create
    email = params[:waiting_list][:email].to_s.strip.downcase
    WaitingList.find_or_create_by(email: email) do |w|
      w.name = params[:waiting_list][:name]
    end
    redirect_to thank_you_path
  end

  def thank_you
  end
end
