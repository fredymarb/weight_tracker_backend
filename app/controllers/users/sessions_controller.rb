# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  respond_to :json

  # POST /resource/sign_in
  def create
    user = User.find_for_authentication(email: params[:email])

    if user&.valid_password?(params[:password])
      sign_in(user)
      render json: { user: user }
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end

  # DELETE /resource/sign_out
  def destroy
    sign_out(current_user)
    head :no_content
  end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end
end
