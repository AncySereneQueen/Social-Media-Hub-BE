class CreateFeedPosts < ActiveRecord::Migration[7.1]
  def change
    create_table :feed_posts do |t|
      t.references :social_profile, null: false, foreign_key: true
      t.string :content_type, null: false, default: "post"
      t.string :title, null: false
      t.text :body
      t.string :media_url
      t.string :source_url
      t.datetime :published_at, null: false
      t.integer :engagement_score, null: false, default: 0

      t.timestamps
    end
  end
end
