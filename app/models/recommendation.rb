class Recommendation < ApplicationRecord
  belongs_to :user
  belongs_to :wine

  validates :user_id, :wine_id, presence: true
  validates :user_id, uniqueness: { scope: :wine_id }
  validates :score, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  scope :recent, -> { order(created_at: :desc) }
  scope :top_scored, -> { order(score: :desc) }
  scope :by_user, ->(user) { where(user: user) }

  def self.generate_for_user(user)
    prefs = user.preferences || {}
    max_price = prefs['max_price'].presence&.to_f
    min_rating = prefs['min_rating'].presence&.to_f
    grape_types = Array(prefs['grape_types']).reject(&:blank?)
    regions = Array(prefs['regions']).reject(&:blank?)

    # Correção nº 6 (defeito 6b): max_price e min_rating são
    # FILTROS duros — vinho acima do preço ou abaixo da nota NÃO
    # entra na lista. Antes o motor pontuava o catálogo inteiro
    # por cosseno e devolvia o top-10 ignorando os limites salvos
    # (medido ao vivo: 7 de 10 acima do preço e 7 de 10 abaixo da
    # nota, com os limites gravados). Se menos de 10 vinhos
    # passarem, a lista mostra os que passam — contagem honesta,
    # nunca completa com violadores.
    wines = Wine.all
    wines = wines.select { |wine| wine.price <= max_price } if max_price
    wines = wines.select { |wine| wine.rating >= min_rating } if min_rating

    user_vector = user_preference_vector(user)

    scored = wines.map do |wine|
      score = calculate_similarity(user_vector, wine.to_vector) * 100
      # Uvas e regiões preferidas são sinal na pontuação: o vinho
      # que casa com a preferência do usuário sobe no ranking.
      score += 10 if grape_types.include?(wine.grape_type)
      score += 10 if regions.include?(wine.region)
      { wine: wine, score: [[score, 0].max, 100].min.round(2) }
    end

    # Desempate determinístico pelo id: a mesma conta, com as
    # mesmas preferências, gera a mesma lista.
    chosen = scored.sort_by { |r| [-r[:score], r[:wine].id] }.first(10)

    # Correção nº 6 (defeito 6c): gerar SUBSTITUI a lista do
    # usuário pela computação das preferências atuais. O
    # find_or_create_by antigo fazia a regeneração manter a lista
    # velha para sempre (medido ao vivo: regenerou, nada mudou).
    transaction do
      where(user: user).delete_all
      chosen.each_with_index do |rec, index|
        create!(
          user: user,
          wine: rec[:wine],
          score: rec[:score],
          rank: index + 1,
          generated_at: Time.current,
          reason: generate_reason(user, rec[:wine])
        )
      end
    end
  end

  private

  def self.user_preference_vector(user)
    prefs = user.preferences || {}
    [
      (prefs['max_price'].to_f / 500),
      (prefs['min_rating'].to_f / 5),
      0.5,
      0.5,
      0.5
    ]
  end

  def self.calculate_similarity(vec1, vec2)
    return 0 if vec1.empty? || vec2.empty?

    dot_product = vec1.zip(vec2).map { |a, b| a * b }.sum
    mag1 = Math.sqrt(vec1.map { |x| x ** 2 }.sum)
    mag2 = Math.sqrt(vec2.map { |x| x ** 2 }.sum)

    return 0 if mag1 == 0 || mag2 == 0
    dot_product / (mag1 * mag2)
  end

  def self.generate_reason(user, wine)
    prefs = user.preferences || {}
    reasons = []

    # Todo porquê tem de ser VERDADEIRO: as cláusulas leem as
    # listas limpas (sem a string vazia dos campos ocultos) e a de
    # preço só existe com max_price salvo — e, com os filtros duros
    # da geração, todo vinho listado está dentro do preço e da nota
    # por construção.
    reasons << "Matches your preferred grape type" if Array(prefs['grape_types']).reject(&:blank?).include?(wine.grape_type)
    reasons << "In your preferred region" if Array(prefs['regions']).reject(&:blank?).include?(wine.region)
    reasons << "Within your price range" if prefs['max_price'].present? && wine.price <= prefs['max_price'].to_f
    reasons << "Highly rated wine" if wine.rating >= 4.0

    reasons.any? ? reasons.join(", ") : "Recommended based on your preferences"
  end
end
