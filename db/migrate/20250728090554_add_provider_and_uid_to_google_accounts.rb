class AddProviderAndUidToGoogleAccounts < ActiveRecord::Migration[8.0]
  def change
    add_column :google_accounts, :provider, :string
    add_column :google_accounts, :uid, :string
  end
end
