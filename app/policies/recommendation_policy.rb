class RecommendationPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present? && record.user_id == user.id
  end

  def create?
    user.present?
  end

  def update?
    false
  end

  def destroy?
    user.present? && record.user_id == user.id
  end
end
