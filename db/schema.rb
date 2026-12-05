# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_06_22_000200) do
  create_table "feed_posts", force: :cascade do |t|
    t.integer "social_profile_id", null: false
    t.string "content_type", default: "post", null: false
    t.string "title", null: false
    t.text "body"
    t.string "media_url"
    t.string "source_url"
    t.datetime "published_at", null: false
    t.integer "engagement_score", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["social_profile_id"], name: "index_feed_posts_on_social_profile_id"
  end

  create_table "social_profiles", force: :cascade do |t|
    t.string "platform", null: false
    t.string "handle", null: false
    t.string "display_name", null: false
    t.string "avatar_url"
    t.string "profile_url"
    t.boolean "followed", default: true, null: false
    t.string "category", default: "friend", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "feed_posts", "social_profiles"
end
