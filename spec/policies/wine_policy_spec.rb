require 'rails_helper'

RSpec.describe WinePolicy do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:admin_user) { create(:user) } # You can mark users as admin if you add that field
  let(:wine) { create(:wine, user: user) }
  let(:other_wine) { create(:wine, user: other_user) }

  subject { described_class }

  describe 'permissions' do
    permissions :show? do
      it 'allows anyone to view wines' do
        expect(subject).to permit(user, wine)
        expect(subject).to permit(other_user, wine)
        expect(subject).to permit(nil, wine)
      end
    end

    permissions :index? do
      it 'allows anyone to view wine list' do
        expect(subject).to permit(user, Wine)
        expect(subject).to permit(nil, Wine)
      end
    end

    permissions :create? do
      it 'allows authenticated users to create wines' do
        expect(subject).to permit(user, Wine.new)
      end

      it 'denies unauthenticated users from creating wines' do
        expect(subject).not_to permit(nil, Wine.new)
      end
    end

    permissions :update? do
      it 'allows wine owner to update' do
        expect(subject).to permit(user, wine)
      end

      it 'denies other users from updating' do
        expect(subject).not_to permit(other_user, wine)
      end

      it 'denies unauthenticated users' do
        expect(subject).not_to permit(nil, wine)
      end
    end

    permissions :destroy? do
      it 'allows wine owner to delete' do
        expect(subject).to permit(user, wine)
      end

      it 'denies other users from deleting' do
        expect(subject).not_to permit(other_user, wine)
      end

      it 'denies unauthenticated users' do
        expect(subject).not_to permit(nil, wine)
      end
    end
  end
end
