# ICON RPG Groups Database Schema

This document outlines the database schema design for ICON RPG character groups (classes) based on actual game content from the book.

## Overview

The schema is designed to handle ICON RPG character groups with their specific mechanics, statistics, and abilities as described in the game book, including detailed status rules and effect mechanics.

## Database Table

### Groups Table
Represents character groups (classes) in ICON RPG.

**Fields:**
- `name` (string, required, unique) - The name of the group (e.g., "STALWART")
- `description` (text) - Detailed description of the group
- `complexity` (string, required) - Complexity level: Low, Medium, or High
- `strengths_description` (text) - Text description of group strengths
- `weaknesses_description` (text) - Text description of group weaknesses
- `strengths` (string array) - Array of foe types this group is strong against
- `weaknesses` (string array) - Array of foe types this group is weak against
- `special_mechanics` (string array) - Array of special game mechanics
- `gambit_description` (text) - Description of the group's gambit ability

**Class Statistics:**
- `vit` (integer) - Vitality stat
- `hp` (integer) - Hit Points
- `defense` (integer) - Defense value
- `speed` (integer) - Base movement speed
- `dash` (integer) - Dash movement bonus
- `fray_damage` (integer) - Damage in fray
- `damage_die` (string) - Damage die (e.g., "D6")
- `basic_attack_range` (integer) - Range of basic attack

**Game Mechanics:**
- `class_traits` (jsonb) - Flexible storage for class-specific traits
- `keywords` (string array) - Array of ability keywords
- `core_abilities` (string array) - Array of core ability names

**Status and Effect Systems:**
- `status_specializations` (string array) - Array of status types this group specializes in
- `status_rules` (jsonb) - Detailed rules for each status effect
- `other_effects` (string array) - Array of other effects this group uses
- `effect_rules` (jsonb) - Detailed rules for each effect

## Example: STALWART Group

Based on the actual ICON RPG book description:

```ruby
{
  name: "STALWART",
  description: "Weapon master and unparalleled soldier...",
  complexity: "Low",
  strengths: ["skirmisher"],
  weaknesses: ["artillery"],
  special_mechanics: ["Heroics"],
  vit: 10,
  hp: 40,
  defense: 6,
  speed: 4,
  dash: 2,
  fray_damage: 4,
  damage_die: "D6",
  basic_attack_range: 3,
  keywords: ["Slashed", "Weakened", "Rampart", "Vigilance", "Sturdy", "Shove"],
  core_abilities: ["FORTIFY", "Rush X"],
  status_specializations: ["Slashed", "Weakened", "Stunned"],
  other_effects: ["Rampart", "Rush", "Vigilance", "Shove", "Sturdy", "True Strike"]
}
```

## Status Rules Example

The schema captures detailed status mechanics from the book:

```ruby
stalwart = Group.find_by(name: "STALWART")

# Status rules
slashed_rule = stalwart.status_rule("Slashed")
# Returns: "Take 4 damage after you or an ally uses an ability that moves you..."

weakened_rule = stalwart.status_rule("Weakened") 
# Returns: "All damage dealt reduced by 2. Weak is very potent against characters..."
```

## Effect Rules Example

Detailed effect mechanics are also captured:

```ruby
# Effect rules
rampart_rule = stalwart.effect_rule("Rampart")
# Returns: "Foes cannot enter or exit any space affected by a character's Rampart..."

vigilance_rule = stalwart.effect_rule("Vigilance")
# Returns: "Vigilance X - A special effect with X charges, each represented by a d6..."
```

## Key Features

### 1. ICON-Specific Mechanics
- **Complexity Levels**: Low, Medium, High as used in the game
- **Foe Type Relationships**: Strengths and weaknesses against specific enemy types
- **Special Mechanics**: Game-specific systems like Heroics
- **Gambit System**: Cross-class ability mechanics

### 2. Comprehensive Status System
- **Status Specializations**: Groups that specialize in specific status effects
- **Detailed Status Rules**: Complete rule text for each status from the book
- **Status Keywords**: Easy lookup of status-related abilities

### 3. Effect Mechanics
- **Other Effects**: Non-status effects like Rampart, Rush, Vigilance
- **Detailed Effect Rules**: Complete rule text for each effect
- **Effect Keywords**: Easy lookup of effect-related abilities

### 4. Flexible Trait Storage
- JSONB fields for complex rule storage
- Array fields for keywords and abilities
- Structured statistics for game balance

## Usage Examples

### Finding Groups by Status Specialization
```ruby
# Find all groups that specialize in Slashed status
slashed_specialists = Group.specializing_in_status("Slashed")

# Find groups with specific effects
rampart_users = Group.with_effect("Rampart")
```

### Accessing Status and Effect Rules
```ruby
stalwart = Group.find_by(name: "STALWART")

# Check status specializations
has_slashed = stalwart.specializes_in_status?("Slashed")
slashed_rule = stalwart.status_rule("Slashed")

# Check effects
has_rampart = stalwart.has_effect?("Rampart")
rampart_rule = stalwart.effect_rule("Rampart")
```

### Finding Groups by Complexity
```ruby
# Find all low complexity groups
low_complexity_groups = Group.low_complexity

# Find groups strong against specific foes
anti_skirmisher_groups = Group.strong_against("skirmisher")
```

## Database Setup

1. Run the migration:
   ```bash
   rails db:migrate
   ```

2. Seed the database with STALWART data:
   ```bash
   rails db:seed
   ```

3. Verify the setup:
   ```bash
   rails console
   > Group.count
   > Group.first.name
   > Group.first.status_specializations
   > Group.first.effect_rules.keys
   ```

## Future Enhancements

This focused schema can be extended with:
- **Additional Groups**: Add more groups from the ICON book
- **Ability System**: Detailed ability mechanics and effects
- **Trait System**: Expand trait definitions and interactions
- **Character Creation**: Link groups to actual player characters
- **Status Interactions**: How different statuses affect each other
- **Effect Combinations**: How effects work together

This schema provides a solid foundation for ICON RPG group management while maintaining the specific game mechanics, status rules, and terminology from the book.
