# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require "securerandom"

puts "Seeding Mydata with 1,000,000 records. This may take a while..."
# 1000000.times do
#   Mydata.find_or_create_by!(
#     text: SecureRandom.hex(10),
#     int1: rand(1..100000),
#     int2: rand(1..100000)
#   )
# end
Mydata.insert_all(
  Array.new(1_000_000) do
    {
      text: SecureRandom.hex(10),
      int1: rand(1..100_000),
      int2: rand(1..100_000),
      created_at: Time.now,
      updated_at: Time.now
    }
  end
)
