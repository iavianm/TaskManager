require 'test_helper'
require 'minitest/mock'

class SidekiqWebTest < ActionDispatch::IntegrationTest
  test 'should be hidden from guests' do
    assert_raises(ActionController::RoutingError) { get '/admin/sidekiq' }
  end

  test 'should be hidden from developers' do
    log_in(create(:developer))
    assert_raises(ActionController::RoutingError) { get '/admin/sidekiq' }
  end

  test 'should route admins to sidekiq' do
    admin = create(:admin)
    log_in(admin)

    Sidekiq::Web.stub(:call, [200, {}, ['sidekiq']]) { get '/admin/sidekiq' }

    assert_response :success
    assert_equal 'sidekiq', response.body
  end

  private

  def log_in(user)
    post session_path, params: { session_form: { email: user.email, password: user.password } }
    assert_redirected_to board_path
  end
end
