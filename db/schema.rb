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

ActiveRecord::Schema[8.0].define(version: 17) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "abilities", force: :cascade do |t|
    t.string "name", null: false
    t.integer "action_cost", default: 1, null: false
    t.integer "chapter", null: false
    t.text "description"
    t.string "ability_type"
    t.string "keywords", default: [], array: true
    t.string "area_effect"
    t.integer "area_size"
    t.string "attack_type"
    t.string "damage_formula"
    t.text "attack_effect"
    t.text "miss_effect"
    t.text "effect"
    t.text "collide_effect"
    t.text "heroic_effect"
    t.text "talent_1"
    t.text "talent_2"
    t.string "mastery_name"
    t.text "mastery_effect"
    t.text "trigger_condition"
    t.text "stance_effect"
    t.text "aura_effect"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "range"
  end

  create_table "bond_gear", force: :cascade do |t|
    t.bigint "bond_id", null: false
    t.string "name", null: false
    t.text "description"
    t.string "gear_type"
    t.text "contents", default: [], array: true
    t.text "special_properties"
    t.boolean "is_custom", default: false
    t.integer "custom_item_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bond_id"], name: "index_bond_gear_on_bond_id"
  end

  create_table "bond_powers", force: :cascade do |t|
    t.bigint "bond_id", null: false
    t.string "name", null: false
    t.text "description"
    t.integer "chapter", default: 1, null: false
    t.string "power_type"
    t.integer "uses_per_session"
    t.text "activation_condition"
    t.text "effect_description"
    t.text "chapter_progression", default: [], array: true
    t.text "special_mechanics"
    t.boolean "is_gambit", default: false
    t.integer "gambit_requirement"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bond_id"], name: "index_bond_powers_on_bond_id"
  end

  create_table "bonds", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "primary_action_bonus", null: false
    t.string "secondary_action_bonus", null: false
    t.text "ideals", default: [], array: true
    t.text "second_wind_description"
    t.text "special_ability_description"
    t.integer "base_effort", default: 3
    t.integer "base_strain", default: 5
    t.integer "burden_4_segments", default: 4
    t.integer "burden_6_segments", default: 6
    t.integer "burden_10_segments", default: 10
    t.integer "ambition_4_segments", default: 4
    t.integer "ambition_6_segments", default: 6
    t.integer "ambition_10_segments", default: 10
    t.integer "xp_target", default: 15
    t.text "end_of_session_rules", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "character_bonds", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.bigint "bond_id", null: false
    t.integer "chapter", default: 1
    t.integer "current_xp", default: 0
    t.integer "current_effort", default: 3
    t.integer "current_strain", default: 0
    t.integer "burden_4_progress", default: 0
    t.integer "burden_6_progress", default: 0
    t.integer "burden_10_progress", default: 0
    t.integer "ambition_4_progress", default: 0
    t.integer "ambition_6_progress", default: 0
    t.integer "ambition_10_progress", default: 0
    t.text "action_ratings", default: "{}"
    t.text "unlocked_powers", default: [], array: true
    t.text "active_gear"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bond_id"], name: "index_character_bonds_on_bond_id"
    t.index ["character_id"], name: "index_character_bonds_on_character_id"
  end

  create_table "characters", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "kin_id", null: false
    t.bigint "culture_id", null: false
    t.bigint "job_id", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["culture_id"], name: "index_characters_on_culture_id"
    t.index ["job_id"], name: "index_characters_on_job_id"
    t.index ["kin_id"], name: "index_characters_on_kin_id"
  end

  create_table "cultures", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "strong_values", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "group_abilities", force: :cascade do |t|
    t.bigint "group_id", null: false
    t.bigint "ability_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_id"], name: "index_group_abilities_on_ability_id"
    t.index ["group_id", "ability_id"], name: "index_group_abilities_on_group_id_and_ability_id", unique: true
    t.index ["group_id"], name: "index_group_abilities_on_group_id"
  end

  create_table "group_traits", force: :cascade do |t|
    t.bigint "group_id", null: false
    t.bigint "trait_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id", "trait_id"], name: "index_group_traits_on_group_id_and_trait_id", unique: true
    t.index ["group_id"], name: "index_group_traits_on_group_id"
    t.index ["trait_id"], name: "index_group_traits_on_trait_id"
  end

  create_table "groups", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "complexity", null: false
    t.text "strengths_description"
    t.text "weaknesses_description"
    t.string "strengths", default: [], array: true
    t.string "weaknesses", default: [], array: true
    t.string "special_mechanics", default: [], array: true
    t.text "gambit_description"
    t.integer "vit"
    t.integer "hp"
    t.integer "defense"
    t.integer "speed"
    t.integer "dash"
    t.integer "fray_damage"
    t.string "damage_die"
    t.integer "basic_attack_range"
    t.jsonb "class_traits", default: {}
    t.string "keywords", default: [], array: true
    t.string "core_abilities", default: [], array: true
    t.string "status_specializations", default: [], array: true
    t.jsonb "status_rules", default: {}
    t.string "other_effects", default: [], array: true
    t.jsonb "effect_rules", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "job_abilities", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.bigint "ability_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_id"], name: "index_job_abilities_on_ability_id"
    t.index ["job_id"], name: "index_job_abilities_on_job_id"
  end

  create_table "job_traits", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.bigint "trait_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["job_id"], name: "index_job_traits_on_job_id"
    t.index ["trait_id"], name: "index_job_traits_on_trait_id"
  end

  create_table "jobs", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "group_id", null: false
    t.text "description"
    t.string "subtitle"
    t.integer "chapter", null: false
    t.text "playstyle_description"
    t.text "relevant_rules"
    t.string "limit_break_name"
    t.text "limit_break_description"
    t.text "limit_break_effect"
    t.string "ultimate_name"
    t.text "ultimate_description"
    t.text "ultimate_effect"
    t.jsonb "job_traits", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_jobs_on_group_id"
  end

  create_table "kins", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "traits", force: :cascade do |t|
    t.string "name", null: false
    t.string "trait_type", null: false
    t.text "description"
    t.string "effects", default: [], array: true
    t.text "activation_condition"
    t.text "benefit_description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "bond_gear", "bonds"
  add_foreign_key "bond_powers", "bonds"
  add_foreign_key "character_bonds", "bonds"
  add_foreign_key "character_bonds", "characters"
  add_foreign_key "characters", "cultures"
  add_foreign_key "characters", "jobs"
  add_foreign_key "characters", "kins"
  add_foreign_key "group_abilities", "abilities"
  add_foreign_key "group_abilities", "groups"
  add_foreign_key "group_traits", "groups"
  add_foreign_key "group_traits", "traits"
  add_foreign_key "job_abilities", "abilities"
  add_foreign_key "job_abilities", "jobs"
  add_foreign_key "job_traits", "jobs"
  add_foreign_key "job_traits", "traits"
  add_foreign_key "jobs", "groups"
end
