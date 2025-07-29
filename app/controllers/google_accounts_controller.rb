class GoogleAccountsController < ApplicationController
  before_action :require_user_logged_in!
  before_action :set_google_account, only: [ :show, :destroy ]

  def index
    @google_accounts = Current.user.google_accounts
  end

    def show
    end
  def destroy
    @google_account.destroy
    redirect_to google_accounts_path, notice: "Google hesabı bağlantısı başarıyla kaldırıldı."
  end
  private

  def set_google_account
    @google_account=Current.user.google_accounts.find(params[:id])
  end
end
