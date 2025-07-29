class PasswordMailer < ApplicationMailer
  def reset
    @token=params[:user].signed_id(purpose: "passwor_reset", expires_in: 15.minutes)

    mail to: params[:user].email
  end
end
