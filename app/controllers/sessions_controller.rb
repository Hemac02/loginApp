class SessionsController < ApplicationController
  

  def create
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to dashboard_path, notice: "✅ Login successful!"
    else
      flash.now[:alert] = "❌ Invalid email or password"
      render :new, status: :unprocessable_entity
    end
  end
end
