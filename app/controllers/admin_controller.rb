class AdminController < ApplicationController
  before_action :require_login

  def index
    @users = User.all
    @trips = Trip.all
    @expenses = Expense.all
  end
end
