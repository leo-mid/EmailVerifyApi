require "test_helper"

class AcceptedEmailTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end

  test "belongs to guild" do
    assert_equal :guild, accepted_emails(:one).class.reflect_on_association(:guild).name
  end
end
