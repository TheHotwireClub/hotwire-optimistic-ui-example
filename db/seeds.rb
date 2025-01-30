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
require "net/http"

20.times do
  seed = SecureRandom.alphanumeric(4)

  info = JSON.parse Net::HTTP.get URI("https://picsum.photos/seed/#{seed}/info")

  Photo.create(
    url: "https://picsum.photos/seed/#{seed}/400",
    author: info["author"],
    width: info["width"],
    height: info["height"]
  )
end
