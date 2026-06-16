require "rails_helper"

RSpec.describe WaitingList, type: :model do
  it "is valid with  an email and name" do
    expect(WaitingList.new(email: "test@example.com", name: "John Doe")).to be_valid
  end

  it "is invalid without  an email" do
    expect(WaitingList.new(name: "John Doe")).not_to be_valid
  end

  it "is invalid with a duplicate email" do
    WaitingList.create!(email: "test@example.com", name: "John Doe")
    duplicate = WaitingList.new(email: "test@example.com", name: "Jane")
    expect(duplicate).not_to be_valid
  end

  it "is invalid with a duplicate email regardless of case" do
    WaitingList.create!(email: "test@example.com", name: "John Doe")
    duplicate = WaitingList.new(email: "TEST@EXAMPLE.COM", name: "Jane")
    expect(duplicate).not_to be_valid
  end
end
