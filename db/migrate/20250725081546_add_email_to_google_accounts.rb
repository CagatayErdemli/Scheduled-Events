class AddEmailToGoogleAccounts < ActiveRecord::Migration[8.0]
  def change
    add_column :google_accounts, :email, :string
  end
end
