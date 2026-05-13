require "test_helper"

class ShopsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email_address: "test@example.com", password: "Password123!")
    sign_in_as(@user)
  end

  test "should redirect to login if not authenticated" do
    sign_out
    get new_shop_url
    assert_response :redirect
    assert_redirected_to new_session_url
  end

  test "should display new shop form" do
    get new_shop_url
    assert_response :success
  end

  test "should create shop" do
    assert_difference("Shop.count") do
      post shops_url, params: {
        shop: {
          name: "Batman Comics",
          description: "Best Batman comics",
          address: "123 Main St",
          whatsapp: "11999999999",
          instagram: "@batman"
        }
      }
    end

    assert_redirected_to shop_url(Shop.last)
    assert_equal "Batman Comics", Shop.last.name
    assert_equal @user, Shop.last.user
  end

  test "should not create shop with invalid params" do
    assert_no_difference("Shop.count") do
      post shops_url, params: {
        shop: { name: "" }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should display shop" do
    shop = @user.shops.create!(name: "Marvel", slug: "marvel")
    get shop_url(shop)
    assert_response :success
  end

  test "should display edit form for shop owner" do
    shop = @user.shops.create!(name: "DC", slug: "dc")
    get edit_shop_url(shop)
    assert_response :success
  end

  test "should not allow edit if not owner" do
    other_user = User.create!(email_address: "other@example.com", password: "Password123!")
    shop = other_user.shops.create!(name: "Indie", slug: "indie")
    
    get edit_shop_url(shop)
    assert_redirected_to root_path
  end

  test "should update shop" do
    shop = @user.shops.create!(name: "Original", slug: "original")
    
    patch shop_url(shop), params: {
      shop: { name: "Updated Name" }
    }

    assert_redirected_to shop_url(shop)
    assert_equal "Updated Name", shop.reload.name
  end
end
