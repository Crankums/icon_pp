# ICON RPG Bonds Seed File
# This file populates the database with all 12 bond archetypes and their powers

puts "Seeding ICON RPG Bonds..."

# I. The Pathfinder
pathfinder = Bond.find_or_create_by!(name: "Pathfinder") do |bond|
  bond.description = "Master of exploration and survival. The Pathfinder is at home in the wilderness and can navigate any terrain with ease."
  bond.primary_action_bonus = "Traverse"
  bond.secondary_action_bonus = "Sense"
  bond.ideals = [
    "I addressed challenges with exploration, survival, or navigation",
    "I expressed my heritage, background, or beliefs through my actions",
    "I discovered something new about the world or myself"
  ]
  bond.second_wind_description = "Regain all effort when you discover a new location or path"
  bond.special_ability_description = "You can always find food and water in the wilderness, and you can track anything that leaves a trail"
  bond.base_effort = 3
  bond.base_strain = 5
  bond.end_of_session_rules = [
    "Did you fulfill at least one of your Ideals? 1 xp. Two or more? 2 xp",
    "Was your character challenged or tested, through exploration or otherwise? 1 xp. Multiple times? 2 xp",
    "Accomplished an ambition (group or personal) - 1-3 xp",
    "Invoked Burdens at least once - 1 xp"
  ]
end

# Pathfinder Powers
puts "Creating Pathfinder powers..."

# Chapter 1 Powers
saddleborn = BondPower.find_or_create_by!(name: "Saddleborn", bond: pathfinder) do |power|
  power.description = "Get a knack for riding or piloting"
  power.chapter = 1
  power.power_type = "passive"
  power.chapter_progression = [
    "Animals or Vehicles",
    "Monsters", 
    "An entire herd of animals or monsters"
  ]
  power.effect_description = "You gain expertise in controlling and working with various mounts and vehicles"
end

windrider = BondPower.find_or_create_by!(name: "Windrider", bond: pathfinder) do |power|
  power.description = "When you push yourself to take a traverse or sneak action, you also get increased effect and choose one of the following for the action per chapter"
  power.chapter = 1
  power.power_type = "triggered"
  power.activation_condition = "When pushing a traverse or sneak action"
  power.chapter_progression = [
    "You don't touch the ground",
    "You don't make a sound",
    "You can't be touched while moving"
  ]
  power.effect_description = "Enhanced movement abilities that make you nearly untouchable"
end

dabbler = BondPower.find_or_create_by!(name: "Dabbler", bond: pathfinder) do |power|
  power.description = "Get +1 point to put in any action rating. At the start of an interlude, you must swap this point around to a new action. It can't take any rating higher than 1+ the chapter number"
  power.chapter = 1
  power.power_type = "passive"
  power.effect_description = "Flexible skill development that adapts to your current needs"
end

freesoul = BondPower.find_or_create_by!(name: "Freesoul", bond: pathfinder) do |power|
  power.description = "You can escape from any restraint, grab, shackle, hold, or prison cell without rolling, appropriate to chapter. You can conceal this ability if you wish"
  power.chapter = 1
  power.power_type = "passive"
  power.effect_description = "Master of escape and evasion"
end

lay_burdens = BondPower.find_or_create_by!(name: "Lay Burdens", bond: pathfinder) do |power|
  power.description = "1/session, When you enter a populated location, untick 1 segment on all burdens, and you may push your next action for free"
  power.chapter = 1
  power.power_type = "session"
  power.uses_per_session = 1
  power.activation_condition = "When entering a populated location"
  power.effect_description = "Your travels help you find peace and clarity"
end

# Chapter 2 Powers
airfeel = BondPower.find_or_create_by!(name: "Airfeel", bond: pathfinder) do |power|
  power.description = "When you camp or start an expedition, you can ask any of the following questions about the next day or so of travel and get a truthful yes or no answer from the GM. Get increased effect when next acting on the answers"
  power.chapter = 2
  power.power_type = "passive"
  power.activation_condition = "When camping or starting an expedition"
  power.effect_description = "Intuitive understanding of what lies ahead"
end

colortongue = BondPower.find_or_create_by!(name: "Colortongue", bond: pathfinder) do |power|
  power.description = "You can understand and speak all languages and read all scripts. When you interact with a living creature that doesn't speak language, you can understand its intents and feelings and get a knack to interact with it socially"
  power.chapter = 2
  power.power_type = "passive"
  power.chapter_progression = [
    "Living creatures that don't speak language",
    "Non-living creatures, such as magical constructs or the undead",
    "Any form of communication"
  ]
  power.effect_description = "Universal translator and communicator"
end

horizon_sweeper = BondPower.find_or_create_by!(name: "Horizon Sweeper", bond: pathfinder) do |power|
  power.description = "Your sense actions have increased effect and aren't affected by certain conditions"
  power.chapter = 2
  power.power_type = "passive"
  power.chapter_progression = [
    "Darkness or time of day",
    "Weather or visibility",
    "Distance of any kind"
  ]
  power.effect_description = "Enhanced perception that transcends environmental limitations"
end

# Chapter 3 Powers
memory_of_sole = BondPower.find_or_create_by!(name: "Memory of the Sole", bond: pathfinder) do |power|
  power.description = "Name a location you last set up camp or spent an interlude. The GM will determine the difficulty of the journey there by answering questions. When the next scene starts, you and up to ten other willing people can choose to be safely there if you take 2 strain for each 'yes' answer"
  power.chapter = 3
  power.power_type = "session"
  power.uses_per_session = 1
  power.activation_condition = "At the start of a scene"
  power.effect_description = "Instant travel to previously visited locations"
end

lightspeed = BondPower.find_or_create_by!(name: "Lightspeed", bond: pathfinder) do |power|
  power.description = "1/session - Your next traverse action has superpowered effect"
  power.chapter = 3
  power.power_type = "session"
  power.uses_per_session = 1
  power.activation_condition = "Before making a traverse action"
  power.effect_description = "Momentary burst of incredible speed"
end

gambit_of_gaia = BondPower.find_or_create_by!(name: "Gambit of Gaia", bond: pathfinder) do |power|
  power.description = "Take a power from another Bond"
  power.chapter = 3
  power.power_type = "gambit"
  power.is_gambit = true
  power.gambit_requirement = 4
  power.effect_description = "Master of adaptation, able to learn from any source"
end

# Pathfinder Gear
puts "Creating Pathfinder gear..."

adventurer_kit = BondGear.find_or_create_by!(name: "Adventurer's Kit", bond: pathfinder) do |gear|
  gear.description = "Basic survival equipment for any journey"
  gear.gear_type = "adventurer"
  gear.contents = [
    "Lantern", "pack", "bedroll", "rope", "flint and tinder", 
    "journal", "rations", "cooking pot", "knife", "canvas tent"
  ]
  gear.is_custom = false
end

explorer_kit = BondGear.find_or_create_by!(name: "Explorer's Kit", bond: pathfinder) do |gear|
  gear.description = "Specialized equipment for deep exploration"
  gear.gear_type = "specialized"
  gear.contents = [
    "Waterproof cloak", "extendable walking pole (3 to 10 ft)", "compass", 
    "flask", "three empty bottles", "chalk", "6 depth stones", 
    "abyss stone (glows when monsters are nearby)"
  ]
  gear.is_custom = false
end

custom_kit = BondGear.find_or_create_by!(name: "Custom Kit", bond: pathfinder) do |gear|
  gear.description = "Personalized equipment chosen by the player"
  gear.gear_type = "custom"
  gear.contents = []
  gear.is_custom = true
  gear.custom_item_count = 3
end

puts "Created Pathfinder bond with #{pathfinder.bond_powers.count} powers and #{pathfinder.bond_gear.count} gear kits"

# II. The Seeker
seeker = Bond.find_or_create_by!(name: "Seeker") do |bond|
  bond.description = "Uncover forbidden knowledge, untangle people, teeter on the edge of sanity. The Seeker wants answers - about the world, about magic, about monsters, about themselves - all of it."
  bond.primary_action_bonus = "Study"
  bond.secondary_action_bonus = "Sense"
  bond.ideals = [
    "I addressed challenges with investigation, intuition, or recklessness",
    "I expressed my heritage, background, or beliefs through my actions",
    "I questioned my own understanding of the world"
  ]
  bond.second_wind_description = "Regain all effort when you discover something hidden, forbidden, or secret"
  bond.special_ability_description = "When exhausted, you get +1d on study and sense actions and can aid in those actions without spending effort"
  bond.base_effort = 3
  bond.base_strain = 5
  bond.end_of_session_rules = [
    "Did you fulfill at least one of your Ideals? 1 xp. Two or more? 2 xp",
    "Was your character challenged or tested, through investigation or otherwise? 1 xp. Multiple times? 2 xp",
    "Accomplished an ambition (group or personal) - 1-3 xp",
    "Invoked Burdens at least once - 1 xp"
  ]
end

# Seeker Powers
puts "Creating Seeker powers..."

# Chapter 1 Powers
heartsight = BondPower.find_or_create_by!(name: "Heartsight", bond: seeker) do |power|
  power.description = "1/session - Close your eyes. You can view a location for 1 minute, anywhere"
  power.chapter = 1
  power.power_type = "session"
  power.uses_per_session = 1
  power.activation_condition = "Close your eyes and concentrate"
  power.chapter_progression = [
    "Close by, within shouting distance",
    "Within a few miles",
    "Anywhere in Arden Eld"
  ]
  power.effect_description = "Remote viewing ability that transcends distance"
end

library_organ = BondPower.find_or_create_by!(name: "Library Organ", bond: seeker) do |power|
  power.description = "1/session - Get +1d on study and sense for the rest of the scene, but all other actions are at 0d. At chapter III, also increase all effect from study and sense"
  power.chapter = 1
  power.power_type = "session"
  power.uses_per_session = 1
  power.activation_condition = "At the start of a scene"
  power.effect_description = "Intense focus on knowledge and perception"
end

argus = BondPower.find_or_create_by!(name: "Argus", bond: seeker) do |power|
  power.description = "You get a knack for sensing hidden things"
  power.chapter = 1
  power.power_type = "passive"
  power.chapter_progression = [
    "Hidden objects, paths, tracks, or traps",
    "Hidden people, monsters, or ambushes",
    "Invisible or metaphysical objects or forces, such as the flow of magic"
  ]
  power.effect_description = "Enhanced perception that reveals the hidden"
end

# Continue with more Seeker powers...
puts "Created Seeker bond with #{seeker.bond_powers.count} powers"

puts "Bonds seeding completed!"
puts "Created #{Bond.count} bonds: #{Bond.pluck(:name).join(', ')}"
puts "Created #{BondPower.count} bond powers"
puts "Created #{BondGear.count} gear kits"

