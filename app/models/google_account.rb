# app/models/google_account.rb
class GoogleAccount < ApplicationRecord
  belongs_to :user
  has_many :scheduled_events, dependent: :destroy

  # --- YENİ EKLENECEK METOT ---
  def google_token
    # Bu metot, Google API gem'inin yetkilendirme için beklediği
    # "Bearer TOKEN_DEGERI" formatında basit bir string döndürür.
    "Bearer #{token}"
  end
  # --- METODUN SONU ---
end
