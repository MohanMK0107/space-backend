module Api
class AuthController < ApplicationController
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      access_token = generate_access_token(user)
      refresh_token = generate_refresh_token(user)
      render json: { access_token: access_token, refresh_token: refresh_token }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  def refresh
    refresh_token = RefreshToken.find_by(token_digest: Digest::SHA256.hexdigest(params[:refresh_token]))
    if refresh_token && !refresh_token.revoked_at && refresh_token.expires_at > Time.current
      user = refresh_token.user
      access_token = generate_access_token(user)
      render json: { access_token: access_token }, status: :ok
    else
      render json: { error: "Invalid or expired refresh token" }, status: :unauthorized
    end
  end

  def signup
    data = signup_params
    email = data[:email]
    user_exist = User.find_by(email: email)
    email_verified = EmailVerification.find_by(user_id: user_exist.id).verified if user_exist
    if user_exist && email_verified
      render json: { status: 400, message: "User already exists" }
    end

    if user_exist
      otp = user_exist.email_verification.generate_otp!
    else
      # Rails.logger.info "Creating new user with data: #{data.inspect}"
      user = User.create!(data)
      # Rails.logger.info "User created: #{user.inspect}"
      verification = user.build_email_verification
      otp = verification.generate_otp!
      OtpMailer.send_otp_email(email, otp).deliver_now
      render json: { status: 200, message: "OTP sent to email" }

    end
  end

  def verify_otp
    otp = params[:otp]
    email = params[:email]
    user = User.find_by(email: email)
    if user.nil?
      render json: { status: 404, message: "User not found" , success:false }
    end
    email_verification = user.email_verification
    otp_verification = email_verification.verify_otp(otp)
    if otp_verification
      render json:{ status: 200, message: "OTP verified successfully", success:true }
    else
      render json:{ status: 400, message: "Invalid or expired OTP", success:false }
    end
  end

  private

  def signup_params
    params.require(:data).permit(:first_name, :last_name, :email, :password)
  end

  def generate_access_token(user)
    payload = { user_id: user.id, exp: 24.hours.from_now.to_i }
    JWT.encode(payload, Rails.application.secrets.secret_key_base)
  end

  def generate_refresh_token(user)
    token = SecureRandom.hex(64)
    RefreshToken.create!(
      user_id: user.id,
      token_digest: Digest::SHA256.hexdigest(token),
      expires_at: 30.days.from_now
    )
    token
  end
end
end
