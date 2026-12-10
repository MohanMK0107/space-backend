class OtpMailer < ApplicationMailer
  def send_otp_email(email, otp)
    @otp = otp
    mail(
      to: email, 
      from: Rails.application.credentials.dig(:gmail, :email), 
      subject: "Your Verification Code"
    )
  end
end
