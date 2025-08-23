# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# db/seeds.rb
require "marcel"

puts "Seeding posts..."

Post.destroy_all

dir = Rails.root.join("public/sample_images")
paths = Dir.glob(dir.join("*")).shuffle  # シャッフル

paths.each_with_index do |path, i|
  post = Post.new(content: "サンプル投稿 #{i + 1}")

  file = File.open(path, "rb")
  begin
    post.image.attach(
      io: file,
      filename: File.basename(path),
      content_type: Marcel::MimeType.for(Pathname(path))
    )
    post.save!
  ensure
    file.close
  end
end

puts "Done!"


