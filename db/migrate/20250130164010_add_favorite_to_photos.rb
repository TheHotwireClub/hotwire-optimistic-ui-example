class AddFavoriteToPhotos < ActiveRecord::Migration[8.0]
  def change
    add_column :photos, :favorite, :boolean, null: false, default: false
  end
end
