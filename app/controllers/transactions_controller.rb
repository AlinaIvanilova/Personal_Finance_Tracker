class TransactionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_categories, only: [:new, :create]
  before_action :set_transaction, only: [:destroy]

  def index
    @transactions = current_user.transactions.includes(:category).order(date: :desc)
    @today_sum = @transactions.where(date: Date.today).sum(:amount)
    @week_sum  = @transactions.where(date: Date.today.beginning_of_week..Date.today.end_of_week).sum(:amount)
    @month_sum = @transactions.where(date: Date.today.beginning_of_month..Date.today.end_of_month).sum(:amount)
  end

  def new
    @transaction = Transaction.new
  end

  def create
    @transaction = current_user.transactions.build(transaction_params)
    if @transaction.save
      redirect_to transactions_path, notice: "Transaction added!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @transaction.destroy
    redirect_to transactions_path, notice: "Transaction deleted!"
  end

  private

  def set_transaction
    @transaction = current_user.transactions.find(params[:id])
  end

  def set_categories
    @categories = current_user.categories
  end

  def transaction_params
    params.require(:transaction).permit(:amount, :category_id, :description, :date)
  end
end
