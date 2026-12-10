class EmailVerification < ApplicationRecord
  belongs_to :user, class_name: 'User', foreign_key: 'user_id'
  def generate_otp!
    otp = SecureRandom.random_number(900000) + 100000 # Generate a 6-digit OTP

    update!(
      otp_digest: BCrypt::Password.create(otp.to_s),
      expires_at: 5.minutes.from_now,
      attempts: 0,
      verified: false,
      verified_at: nil,
      last_sent_at: Time.current
    )
    otp
  end

  def verify_otp(otp)
    return false if verified || expires_at < Time.current || attempts >= 3

    if BCrypt::Password.new(otp_digest) == otp.to_s
      update!(verified: true, verified_at: Time.current)
      true
    else
      increment!(:attempts)
      false
    end
  end
end
