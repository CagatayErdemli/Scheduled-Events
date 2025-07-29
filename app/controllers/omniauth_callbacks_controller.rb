class OmniauthCallbacksController < ApplicationController
  def google_oauth2
    # Kullanıcının bu Google hesabı daha önce bağlanmış mı kontrol ediyoruz
    google_account = Current.user.google_accounts
      .where(provider: auth.provider, uid: auth.uid)
      .first_or_initialize

    # Güncel bilgileri kaydet
    google_account.update(
      name: auth.info.name,
      email: auth.info.email,
      image: auth.info.image,
      token: auth.credentials.token,
      refresh_token: auth.credentials.refresh_token,
      uid: auth.uid,
      provider: auth.provider
    )

    redirect_to google_accounts_path, notice: "Successfully connected your Google account!"
  end

  private

  def auth
    request.env["omniauth.auth"]
  end
end
