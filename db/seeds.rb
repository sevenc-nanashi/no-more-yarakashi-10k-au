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

puts "Seeding Mydata with 5,000,000 records. This may take a while..."
max_records = 5_000_000
batch_size = 100_000

Mydata.delete_all
(0...max_records / batch_size).each do |batch_index|
  records = []
  (0...batch_size).each do |i|
    records << {
      text: SecureRandom.hex(10),
      int1: batch_index * batch_size + i,
      int2: rand(1..1_000_000)
    }
  end
  Mydata.insert_all(records)
  puts "Inserted #{(batch_index + 1) * batch_size} / #{max_records} records..."
end
