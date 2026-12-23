class UserPreferencesController < ApplicationController
  before_action :authenticate_user!

  def edit
    @user = current_user
    @grape_types = Wine::GRAPE_TYPES
    @regions = Wine::REGIONS
  end

  def update
    @user = current_user
    
    if @user.update(user_preferences_params)
      redirect_to root_path, notice: 'Preferences updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_preferences_params
    permitted = params.require(:user).permit(
      :name, :location,
      preferences: [:max_price, :min_rating, { grape_types: [], regions: [], flavor_profile: [] }]
    )

    # Correção nº 6 (defeito 6a): grape_types/regions/flavor_profile
    # são LISTAS — declarados como escalares no permit, o Strong
    # Parameters os descartava em silêncio e o update substituía o
    # preferences inteiro só com os números: as caixas salvas
    # voltavam desmarcadas e a mensagem de sucesso mentia. Como
    # arrays, eles atravessam; e a string vazia que o campo oculto
    # dos checkboxes envia à frente dos marcados sai da lista —
    # desmarcar tudo salva lista vazia, como a tela promete.
    if permitted[:preferences]
      %w[grape_types regions flavor_profile].each do |chave|
        valor = permitted[:preferences][chave]
        permitted[:preferences][chave] = Array(valor).reject(&:blank?) if valor
      end
    end

    permitted
  end
end
