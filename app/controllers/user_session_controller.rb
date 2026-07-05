class UserSessionsController < ApplicationController
  def new
    # ログインフォームを表示
  end

  def create
    # ログイン処理
    user = User.find_by(email: params[:user_session][:email])
    
    if user && user.authenticate(params[:user_session][:password])
      session[:user_id] = user.id
      redirect_to top_page_url, flash: { success: 'ログインしました' }
    else
      flash.now[:danger] = 'メールアドレスまたはパスワードが正しくありません'
      render :new
    end
  end

  def destroy
    # ログアウト処理
    session.delete(:user_id)
    redirect_to root_path, notice: 'ログアウトしました'
  end
end