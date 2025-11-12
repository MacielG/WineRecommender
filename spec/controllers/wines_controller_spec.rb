require 'rails_helper'

RSpec.describe WinesController, type: :controller do
  let(:user) { create(:user) }
  let(:wine) { create(:wine) }

  describe 'GET #index' do
    it 'returns a success response' do
      get :index
      expect(response).to be_successful
    end

    it 'assigns wines to @wines' do
      create_list(:wine, 5)
      get :index
      expect(assigns(:wines)).not_to be_nil
    end

    it 'filters wines by grape_type' do
      grape = "Cabernet Sauvignon"
      create(:wine, grape_type: grape)
      create(:wine, grape_type: "Merlot")
      
      get :index, params: { grape_type: grape }
      expect(assigns(:wines).all? { |w| w.grape_type == grape }).to be_truthy
    end
  end

  describe 'GET #show' do
    it 'returns a success response' do
      get :show, params: { id: wine.id }
      expect(response).to be_successful
    end

    it 'assigns wine to @wine' do
      get :show, params: { id: wine.id }
      expect(assigns(:wine)).to eq(wine)
    end
  end

  describe 'GET #new' do
    it 'requires user to be signed in' do
      get :new
      expect(response).to redirect_to(new_user_session_path)
    end

    context 'when user is signed in' do
      before { sign_in user }

      it 'returns a success response' do
        get :new
        expect(response).to be_successful
      end

      it 'assigns a new wine to @wine' do
        get :new
        expect(assigns(:wine)).to be_a_new(Wine)
      end
    end
  end

  describe 'POST #create' do
    context 'when user is signed in' do
      before { sign_in user }

      context 'with valid parameters' do
        let(:valid_attributes) do
          {
            name: 'Test Wine',
            grape_type: 'Cabernet Sauvignon',
            region: 'Bordeaux',
            price: 50,
            rating: 4.5,
            description: 'A great wine'
          }
        end

        it 'creates a new wine' do
          expect {
            post :create, params: { wine: valid_attributes }
          }.to change(Wine, :count).by(1)
        end

        it 'redirects to the created wine' do
          post :create, params: { wine: valid_attributes }
          expect(response).to redirect_to(Wine.last)
        end
      end

      context 'with invalid parameters' do
        let(:invalid_attributes) do
          {
            name: nil,
            grape_type: 'Cabernet',
            price: -10
          }
        end

        it 'does not create a new wine' do
          expect {
            post :create, params: { wine: invalid_attributes }
          }.not_to change(Wine, :count)
        end

        it 'renders the new template' do
          post :create, params: { wine: invalid_attributes }
          expect(response).to render_template(:new)
        end
      end
    end
  end
end
