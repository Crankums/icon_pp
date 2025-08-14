# ICON RPG Bond System

## Overview

The **Bond System** is ICON RPG's narrative character development framework that operates **completely separately** from the tactical combat system. While tactical combat uses **Jobs, Groups, Abilities, and Traits**, narrative play uses **Bonds, Powers, and Character Development**.

## System Architecture

### **Complete Separation of Concerns**
- **Tactical Combat Mode**: Uses Job abilities, traits, and mechanical stats
- **Narrative Play Mode**: Uses Bond powers, action ratings, and character development
- **No Overlap**: The two systems never interfere with each other

### **Core Components**

#### 1. **Bond** (Character Archetype)
- **12 Unique Archetypes**: Pathfinder, Seeker, Mighty, Wolf, Harlequin, Highborn, Mender, Brave, Broker, Elder, Outsider, Dreamer
- **Action Bonuses**: +2 to two specific actions (e.g., Pathfinder gets +2 Traverse, +2 Sense)
- **Ideals**: Character goals that provide XP when fulfilled
- **Second Wind**: How the character recovers effort
- **Special Ability**: Unique passive benefit

#### 2. **BondPower** (Character Abilities)
- **Chapter Progression**: Powers unlock at Chapters 1, 2, and 3
- **Power Types**: Session (limited uses), Passive (always active), Triggered (specific conditions)
- **Gambit Powers**: Special abilities requiring multiple unlocked powers
- **Chapter Scaling**: Effects improve with character advancement

#### 3. **BondGear** (Equipment Kits)
- **Adventurer Kit**: Basic survival equipment
- **Specialized Kits**: Bond-specific equipment packages
- **Custom Kit**: Player-chosen items (varies by bond)

#### 4. **CharacterBond** (Character Progress)
- **Chapter Advancement**: Progress through Chapters 1-3
- **Action Ratings**: Skill development in 10 core actions
- **Burdens & Ambitions**: Character development clocks
- **XP & Effort**: Resource management for narrative actions

## Core Actions

### **The 10 Action Types**
1. **Sneak** - Stealth, deception, subtlety
2. **Traverse** - Movement, travel, navigation
3. **Sense** - Perception, awareness, intuition
4. **Study** - Investigation, research, learning
5. **Charm** - Social influence, persuasion, seduction
6. **Command** - Leadership, authority, intimidation
7. **Tinker** - Crafting, repair, technical work
8. **Excel** - Performance, artistry, skill demonstration
9. **Smash** - Violence, destruction, force
10. **Endure** - Resilience, resistance, survival

### **Action Rating System**
- **Base Rating**: 0-4 (player assigned)
- **Bond Bonus**: +2 to two actions from bond choice
- **Final Rating**: Base + Bond Bonus
- **Usage**: Roll dice equal to rating (e.g., rating 3 = roll 3d6)

## Character Development

### **Chapter Progression**
- **Chapter 1**: Start with 4 powers, XP target: 15
- **Chapter 2**: Unlock after 15 XP, gain access to Chapter 2 powers
- **Chapter 3**: Unlock after 30 XP, gain access to Chapter 3 powers

### **XP Sources**
1. **Fulfilling Ideals**: 1-2 XP per session
2. **Facing Challenges**: 1-2 XP per session
3. **Accomplishing Ambitions**: 1-3 XP per session
4. **Invoking Burdens**: 1 XP per session

### **Resource Management**
- **Effort**: Limited resource for leading actions and using powers
- **Strain**: Consequence of failed actions or power usage
- **Burdens**: Character flaws that provide narrative hooks
- **Ambitions**: Character goals that drive story progression

## Bond Archetypes

### **I. The Pathfinder**
- **Theme**: Exploration, survival, navigation
- **Bonuses**: +2 Traverse, +2 Sense
- **Key Powers**: Saddleborn, Windrider, Memory of the Sole
- **Playstyle**: Wilderness expert, always finds the way

### **II. The Seeker**
- **Theme**: Investigation, forbidden knowledge, truth
- **Bonuses**: +2 Study, +2 Sense
- **Key Powers**: Heartsight, Library Organ, Terrible Truth
- **Playstyle**: Uncoverer of secrets, driven by curiosity

### **III. The Mighty**
- **Theme**: Strength, protection, leadership
- **Bonuses**: +2 Smash, +2 Endure
- **Key Powers**: True Grit, Volcanic, Make Total Destroy
- **Playstyle**: Unstoppable force, protector of the weak

### **IV. The Wolf**
- **Theme**: Solitude, survival, precision
- **Bonuses**: +2 Excel, +2 Sneak
- **Key Powers**: Clarity, Go for a Walk, Lurk
- **Playstyle**: Lone wolf, master of precision

### **V. The Harlequin**
- **Theme**: Deception, performance, trickery
- **Bonuses**: +2 Sneak, +2 Charm
- **Key Powers**: Mirrormask, Mercurio, The Big Show
- **Playstyle**: Master of disguise, social manipulator

### **VI. The Highborn**
- **Theme**: Privilege, education, social status
- **Bonuses**: +2 Charm, +2 Study
- **Key Powers**: Rarefied, Private Tutor, Perfect Grace
- **Playstyle**: Noble background, educated elite

### **VII. The Mender**
- **Theme**: Healing, support, community
- **Bonuses**: +2 Tinker, +2 Charm
- **Key Powers**: Divine Luck, Mender, Heart Forge
- **Playstyle**: Healer, community builder

### **VIII. The Brave**
- **Theme**: Courage, teamwork, perseverance
- **Bonuses**: +2 Endure, +2 Command
- **Key Powers**: Strike the Road, The Sun, Brave Destiny
- **Playstyle**: Inspirational leader, never gives up

### **IX. The Broker**
- **Theme**: Manipulation, planning, influence
- **Bonuses**: +2 Command, +2 Tinker
- **Key Powers**: Contingency, Beg Borrow or Steal, Golden Hand
- **Playstyle**: Master planner, string puller

### **X. The Elder**
- **Theme**: Wisdom, experience, mentorship
- **Bonuses**: +2 Endure, +2 Excel
- **Key Powers**: Parable, Been Around, The Mountain
- **Playstyle**: Wise mentor, experienced guide

### **XI. The Outsider**
- **Theme**: Uniqueness, foreign perspective, adaptation
- **Bonuses**: +2 Sense, +2 Traverse
- **Key Powers**: Xenoclash, Gaia Compass, The Wave
- **Playstyle**: Fish out of water, brings unique perspective

### **XII. The Dreamer**
- **Theme**: Optimism, creativity, trust
- **Bonuses**: +2 Sneak, +2 Smash
- **Key Powers**: Improvise, Bright Eyed, The Lobster
- **Playstyle**: Eternal optimist, creative problem solver

## Database Schema

### **Tables**
- **`bonds`**: Core bond archetypes and mechanics
- **`bond_powers`**: Individual abilities for each bond
- **`bond_gear`**: Equipment packages for each bond
- **`character_bonds`**: Character progress and bond relationships

### **Key Fields**
- **Action Ratings**: JSONB field storing skill ratings
- **Chapter Progression**: Array field for power scaling
- **Burdens/Ambitions**: Progress tracking for character development
- **Power Types**: Categorization for different ability types

## Integration with Existing System

### **Character Model**
- **Tactical Side**: Links to Job (combat abilities)
- **Narrative Side**: Links to Bond (character development)
- **No Conflicts**: Each system operates independently

### **Session Management**
- **Tactical Sessions**: Use Job abilities and traits
- **Narrative Sessions**: Use Bond powers and action ratings
- **Mixed Sessions**: Can switch between modes as needed

## Design Philosophy

### **Why This Separation Works**
1. **Clean Mechanics**: No confusion between combat and narrative abilities
2. **Character Growth**: Rich development outside of combat
3. **Flexible Storytelling**: Players can develop characters without mechanical constraints
4. **System Purity**: Each mode serves its own purpose perfectly

### **Narrative vs. Tactical**
- **Narrative Mode**: Character development, social interaction, exploration
- **Tactical Mode**: Combat, mechanical challenges, strategic gameplay
- **Seamless Transition**: Can switch between modes as the story demands

## Usage Examples

### **Creating a Character**
```ruby
# Tactical side (combat)
character = Character.create!(
  name: "Aldric",
  kin: thrynn,
  culture: yeokin,
  job: bastion
)

# Narrative side (character development)
character_bond = CharacterBond.create!(
  character: character,
  bond: pathfinder,
  chapter: 1
)

# Set initial action ratings
character_bond.set_action_rating("Traverse", 2)
character_bond.set_action_rating("Sense", 1)
character_bond.set_action_rating("Study", 0)
```

### **Using Bond Powers**
```ruby
# Check if character can use a power
if character.can_use_bond_power?("Saddleborn")
  puts "Character can ride animals and vehicles"
end

# Get available powers for current chapter
available_powers = character.available_bond_powers
```

### **Character Advancement**
```ruby
# Gain XP and check for advancement
character_bond.gain_xp(2)

if character_bond.can_advance_chapter?
  character_bond.advance_chapter!
  puts "Advanced to Chapter #{character_bond.chapter}!"
end
```

## Conclusion

The ICON RPG Bond System provides a rich, narrative-focused character development framework that operates completely independently from the tactical combat system. This design allows players to develop complex, interesting characters while maintaining the mechanical purity of both systems.

The separation ensures that:
- **Combat remains tactical and balanced**
- **Character development is meaningful and engaging**
- **No system interferes with the other**
- **Players can focus on the mode that fits their current needs**

This is a masterclass in RPG design - two distinct systems that complement each other perfectly without ever conflicting.

