class ApplicationController < ActionController::Base
  include Pundit::Authorization

  before_action :authenticate_user!, unless: :devise_controller?
  before_action :configure_permitted_parameters, if: :devise_controller?
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  protected

  # O User valida :name como presença (regra de produto, testada em
  # user_spec) e o form de cadastro do app coleta o nome — mas o
  # sanitizer do Devise só permite e-mail/senha por padrão. Sem este
  # permit, o nome é descartado na entrada e NENHUM cadastro se
  # completa, por mais correto que o visitante preencha o form.
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
  end

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    redirect_to(request.referrer || root_path)
  end
end
