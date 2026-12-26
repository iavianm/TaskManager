require 'test_helper'

class Api::V1::UsersControllerTest < ActionController::TestCase
  test 'should get show' do
    user = create(:user)
    sign_in(user)
    get :show, params: { id: user.id, format: :json }
    assert_response :success
  end

  test 'should get index' do
    sign_in(create(:user))
    get :index, params: { format: :json }
    assert_response :success
  end

  test 'should reject requests without sign in' do
    user = create(:user)

    get :index, params: { format: :json }
    assert_response :unauthorized

    get :show, params: { id: user.id, format: :json }
    assert_response :unauthorized
  end
end
