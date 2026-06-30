class CreateSocialProfiles < ActiveRecord::Migration[7.1]
  def change
    create_table :social_profiles do |t|
      t.string :platform, null: false
      t.string :handle, null: false
      t.string :display_name, null: false
      t.string :avatar_url
      t.string :profile_url
      t.boolean :followed, null: false, default: true
      t.string :category, null: false, default: "friend"

      t.timestamps
    end
  end
end
