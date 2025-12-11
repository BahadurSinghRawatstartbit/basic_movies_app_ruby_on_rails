require "test_helper"

class RentalmoviesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get rentalmovies_index_url
    assert_response :success
  end

  test "should get show" do
    get rentalmovies_show_url
    assert_response :success
  end

  test "should get new" do
    get rentalmovies_new_url
    assert_response :success
  end

  test "should get edit" do
    get rentalmovies_edit_url
    assert_response :success
  end
end
