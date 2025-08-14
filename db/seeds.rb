require 'json'

puts "Seeding ICON RPG Groups and Jobs data..."

puts "Creating ICON RPG Cultures..."

yeokin = Culture.find_or_create_by!(name: "Yeokin") do |culture|
  culture.description = "The vast majority of people in Arden Eld live in the Green, the swathes of peaceful farmland, villages, townships, and trading posts in between the arkenruins. Life in the villages is hard work but generally pleasant, and organized around the yearly harvests. Neighboring villages tend to depend on each other for trade, safety, and information, and come together for festivals (of which there are many, especially in the summer months). The villages typically are run by a city elder, or a council of elders and have a strong connection to nature and its cycles. Faithful villagers tend to pay their respects to the local nature spirits or the Titans at shrines or holy sites such as pools or groves. Villagers tend to be proud of their local traditions, festivals, and gods. Most villages have a regional cooking or craft specialty, and people will often visit from many towns over just to sample them. One village might specialize in iron and smithing work, another might be known for the quality of its steamed buns and its pork, and another might have miles of beautiful grazing pastures and be known for the quality of its milk and dairy products. Regional village councils sometimes will gather a militia to defend against a surfacing ruin or a blight, and those towns very close to the ruins typically have a wall to keep out roaming monsters. Many villages, especially those deep in the wilderness, will train some or most of their members in old martial arts techniques unique to each village that can be used to defend the village in times of crisis, recording these techniques on scrolls that are closely kept secrets."
end

islander = Culture.find_or_create_by!(name: "Islander") do |culture|
  culture.description = "The islands around Arden Eld are an oddity, in that most of the arkenruins out there are sunken beneath the ocean. Unfortunately, this has only made them more active. The island chains are beautiful, sun-soaked places that seem paradise-like to many Kin, but the people that live there are tough and disciplined, having to constantly defend their idyllic-seeming homes from horrors that rise unendingly from the sea. The weather in between the islands can range from merely stormy to apocalyptic, making travel incredibly difficult. Islanders are prolific sailors, strong drinkers, and prodigious fighters. They tend to have a dark sense of humor and more than a touch of bravado. Most of their living is made through fishing, carpentry, mercenary work, and through trade and commerce with the mainland. Islanders have strong taboos about going back on promises, and value someone's word very strongly."
  culture.strong_values = ["respect_for_strength", "healthy_sense_of_humor", "reliability", "independence"]
end

leggio = Culture.find_or_create_by!(name: "Leggio") do |culture|
  culture.description = "The villages of the Green rely on a healthy network of trade caravans, peddlers, crafts-kin, menders, and healers of all kinds. Parts of these networks are made up of local farmers and traders, but over time some of the caravans have grown into permanent residences and a quasi-religious way of life for the people that crew them, who have come to be known as the Leggio. Their massive, colorful caravans make seasonal rotations around Arden Eld, stopping in the cities to resupply, and are broadly welcome wherever they show up, since it means a chance to buy, repair, and indulge in all the necessities and luxuries so sorely missed. The Leggio always eat well and trade fairly with the towns, and will often take on travelers who are seeking safe passage to the next village, post, or city. Nearly all Leggio have some sort of family trade or skill they are specialized in (sometimes multiple), and many famous or legendary artisans, smiths, and weapon makers come from old Leggio families. Leggio Grand Caravans can be two (or sometimes three!) stories high and are carved with family histories. They are pulled by draft beasts and sometimes captive monsters, who are kept docile by Leggio beast tamers. Leggio are nearly all armed and trained in fighting since they were young as they often have to pass through dangerous or blighted areas in order to reach a town in need. They regard their duty to keep towns supplied as sacred and pray to the Titan of chance to give them safe passage."
  culture.strong_values = ["craft", "sociability", "discipline", "hospitality"]
end

churner = Culture.find_or_create_by!(name: "Churner") do |culture|
  culture.description = "A sporadic, nomadic culture, churners live a dangerous and daring existence, especially compared to most people of Arden Eld. In their caravans and camps, they follow around Arkenruins as they surface, and make their living off them in whatever way they can. Sometimes this involves venturing into the ruins themselves (though never too far for most Churners, they leave that up to the adventurers and the foolhardy), and scraping Dust from the ruins, or searching the surface levels for fragments of Arkentech. Most of the time this involves directly servicing the adventurers themselves who venture into the ruins by supplying them with necessary food, supplies, arms and armor, and elixirs. When a new ruin is discovered or surfaces from deep beneath the earth, it is not uncommon for a Churner camp to appear at the edge shortly after, like a spray of brightly blossoming flowers over a grave. Especially brave Churners will sometimes set up shop within the surface levels of a dungeon, sometimes maintaining large crops of herbs, fungi, or other staples that will only grow in the dust-soaked environment of the arkenruins. The more daring of them will hire themselves out as guides, tinkers, or hirelings for wealthier adventurers. Due to their unique living circumstances, most Churners tend to know more about monsters than any other culture, mostly their spoor, habits, and how to avoid them. Churners are a highly itinerant culture, and while some travel together, they tend to congregate only when a new dungeon surfaces and the old sites dry up. Many of them are former adventurers who have settled out of obligation or necessity and seek a slightly more respectable existence, but others are skilled merchants, crafts-kin, cooks, smiths, and suppliers that come from old families of Churners and run their tents and wagons with a high respect of the Churner Code (honesty, safety, convenience). Recently, due to the increasing ruin activity, the number of Churners has been rapidly increasing, and a lot of the old and more respectable families complain of grifters, swindlers, and ill-intentioned shady merchants sullying their reputation."
  culture.strong_values = ["dependability", "hustle", "professionalism", "caution"]
end

chronicler = Culture.find_or_create_by!(name: "Chronicler") do |culture|
  culture.description = "The ancient monasteries of the Chroniclers dot Arden Eld, overlooking its deep valleys from mountain perches, or buried deep in the rifts of its canyons. Within is buried ancient knowledge - and sometimes dangerous secrets. Chroniclers are a unique, isolated culture - a quasi-religious society of monks and acolytes built around the Chambers - the great monasteries of the continent, whose building predates the Arken and survived their fall. There are twelve of these ancient edifices, and they are typically located in extreme or hard to reach locales, requiring them to be self sufficient. Small monastery towns and trading posts grew up around them over time, forming a tight-knit communities that revolved around and intermeshed with monastery life - moving with their festivals, rituals, and traditions. The Chambers are part temple, part archive, and part prison. As legend goes, they were built to protect the great secrets of the making of the world. Some of their inner vaults now lie empty, and three of the Chambers are broken and hollow ruins, whatever was contained within long disgorged into the world. The inner passages and halls of the Chambers are rumored to be full of all kinds of secret knowledge, ancient weaponry, and old and powerful evils - though none can say for sure. As for the Chroniclers themselves, they live in a strict, hierarchical, and somewhat spartan society, but one which values justice, education, equality, and honesty. Ascending up the ranks of the priesthood takes a long time and a lot of ceremony, and only the most senior monks are allowed into the central halls of a Chamber. It is not uncommon at all for monks to dip and out of the priesthood in order to have families, explore the world, or go on missions of utmost import for the monastery. Junior temple acolytes wishing to become higher members of a Chronicler order are often required to leave the temple for a while to find purpose in the greater world. Chroniclers highly value knowledge of all kinds, and tend to be highly educated. This drive often pushes traveling chroniclers to explore ruins, challenge authorities, or pry where they don't belong, often getting them into danger."
  culture.strong_values = ["truth", "justice", "discovery", "tradition"]
end

guilder = Culture.find_or_create_by!(name: "Guilder") do |culture|
  culture.description = "There are no nations in Arden Eld, but its cities are growing in both size and influence. Their cobbled streets and teetering towers are expanding and stretching to the sky, and the fires of industry and arkentech burn deep in their bellies. Those that live in the cities are known as Guilders, and often belong to one of the great Trade Guilds, loose and oligarchical organizations that regulate the trade and production of certain items between cities and act as informal government associations of sorts. Cities are often ruled by the guilds or their proxies and to most people of Arden Eld are chaotic, overcrowded, wondrous, and very smelly places where the food is greasy, the markets are bright and burgeoning, and the sights are as incredible as they are strange. Cities are the centers of technology and magic in Arden Eld and are the chief drivers of the hunger for Dust and arkentech, which the technomagical institutes and Guilds use to produce mechanical and magical wonders. Citizens of the great cities of Arden Eld are the most diverse in background and profession, and tend to enjoy a higher standard of living than those in the Green, with access to many conveniences such as rail and airship travel, running water, and arkenlamp lighting. However, they also are the most unequal, with many Kin languishing crammed into hot and overcrowded residences in the increasingly mazelike city depths, while the Guild Barons at the top scrape most of the benefits off for themselves while claiming to be acting for the benefit of all. Some predict the coming of the Churning Age will extend this way of life even out to the Green, and fear what that portends. Guilders tend to be more educated, more knowledgeable about Aetheric principles and more connected to magic and science than other Kin, who they may see as backwards. They also tend to be very tolerant and welcoming, and the most worldly of Kin."
  culture.strong_values = ["tolerance", "patience", "drive", "friendliness"]
end

puts "Created #{Culture.count} Cultures: #{Culture.pluck(:name).join(', ')}"

puts "Creating ICON RPG Kins..."

thrynn = Kin.find_or_create_by!(name: "Thrynn") do |kin|
  kin.description = "The Aethrynn, or Thrynn (most commonly) are found everywhere across Arden Eld. They are an adaptable, diverse people with a strong sensitivity to Aether and a strong connection to arkentech, some say because they are direct descendants of the Arken that survived or fled the Doom and the dark age that followed. They make up a large part of airship crews and captains in the great Guilds due to their potential for aether sensitivity making them excellent pilots. Thrynn are made up of a dazzling swathe of backgrounds that span the continent. They tend to live in clans that cluster into villages, towns, and city associations. Symbology and culture of the ancient Thrynn clans, called the Seven Families, are present in many modern cultures of Arden Eld, and some draw strength and purpose from their ancient texts and teachings. Some Thrynn will occasionally have small glowing 'star-marks' on their body, especially when attuned to or channeling strong sources of Aether. These can form constellations of stars or twisting branch-like patterns under their skin. Occasionally these marks are strong enough that even being near to a strong source of Aether is enough to light them up. Very rarely, Thrynn are born with delicate vestigial insect-like wings, not capable of flight. Children born this way are given special attention, having been divinely marked, and often have roles in the community leadership or priesthood prepared for them. They may grow into these roles or eventually reject them."
end

trogg = Kin.find_or_create_by!(name: "Trogg") do |kin|
  kin.description = "Troggs, also called Ogres, are horned demi-giants that are few in number but outsize in stature. Legend has it that the Troggs descend from the Titans who originally kept the four pillars of the world stable before they were slain by the Arken, or at least have some titan blood running through their veins. Adult Troggs typically stand anywhere between six and eight feet tall, and never stop growing throughout their very long lifetimes, sometimes living four or five hundred years and growing to truly enormous stature. All have horns of various size and shapes, and some are born with tails. The Troggs reproduce slowly, have few children, and treasure them greatly. Trogg children spend a long time maturing and only reach adulthood around forty years old. Like other Kin, Troggs are hugely diverse in their backgrounds and cultures but due to their small number tend to be loners or outsiders to the communities they join. In legends, they are supernaturally tolerant of heat and can handle even molten metal with their bare hands, though how much this holds up in real life varies from Trogg to Trogg. Very traditional Troggs worship the Elden Flame, the primal force of creation, and give themselves over to the study of smithing or the etherial arts. Since Trogg artisans live a long time, they can accumulate several lifetimes of knowledge that Kin from a similar background could accumulate."
end

beastfolk = Kin.find_or_create_by!(name: "Beastfolk") do |kin|
  kin.description = "The variety of animal-like Kin found across Arden Eld can be broadly called Beastfolk. They are the most common Kin and the most diverse physically. There are many clans of beast folk, including: The Lopen are cat or rabbit-like folk originally from the great plains. The Garou are wolf or dog-like folk from the deep forest and islands. The Goblins or Vodya are amphibious river-dwelling kin. The Lorito are feathered, birdlike kin originally hailing from the high steppe. There are many other beast folk clans, such as the fishlike Pelagia and reptilian Kuroki from the eastern mountains, and probably still many more that are hidden and spread across the surface of Arden Eld. Beastfolk tend to be shorter in stature than Thrynn, though some are taller and hardier. They live around the same time as Thrynn and culturally tend have large families. Beast folk are present in every culture, from desert dwelling nomads, to pastoral farmers, to city guilds. Traditional Beastfolk have a strong connection to the earth and the forest. They are strong woodsfolk, hearty eaters, and excellent hunters. They have better senses than other Kin and are sensitive to the changes in wind, moisture, and earth that signal the weather, the crops, or the changing of the seasons. Their excellent sense of taste and smell lead a lot of beastfolk to become excellent cooks (or picky eaters)."
end

xixo = Kin.find_or_create_by!(name: "Xixo") do |kin|
  kin.description = "The insectile or crustacean-like Xixo (ZIK-zo) are a group of water-dwelling kin that can traditionally be found as traders up and down the waterways of Arden Eld. Xixo are excellent swimmers and can hold their breath for very long periods of time. They vary widely in physiology, though they are unique in that during spawning season they can change sex, and many Xixo swap around throughout their lives. Though they can have weak eyesight, they are highly sensitive to smell and chemical signals and Xixo can communicate simply emotions or moods to each other through pheromonal markers, leading to the stereotype that they can read each other's minds. Though individual Xixo live much shorter lives than other Kin, maturing at around 8 and typically living until their mid 40s, they have perfect memories, able to recall everything in their lives with absolute clarity. A common understanding among the Xixo is that other Kin are terribly cursed - living twice as long as the Xixo, but eventually forgetting a large part of their lives."
end

puts "Created #{Kin.count} Kins: #{Kin.pluck(:name).join(', ')}"



stalwart = Group.find_or_create_by!(name: "STALWART") do |group|
  group.description = "Weapon master and unparalleled soldier. Tough and vigorous warriors, with heavy armor and abilities that let them stand their ground, protect their allies, and control space. They largely eschew the use of ranged attacks but are mythic soldiers and gods of the battlefield, able to perform incredible feats of physical prowess and resilience."
  group.complexity = "Low"
  group.strengths_description = "Tough, good at punishing foes, protecting allies, and controlling the battlefield. Strong against skirmisher foes."
  group.weaknesses_description = "Lower mobility and weak to ranged attackers. Weaker against artillery foes."
  group.strengths = ["skirmisher"]
  group.weaknesses = ["artillery"]
  group.special_mechanics = ["Heroics"]
  group.gambit_description = "If you take a Stalwart ability as a non-Stalwart class, you get Heroics, and the ability to trigger a Heroic ability for free once a combat."
  
  group.vit = 10
  group.hp = 40
  group.defense = 6
  group.speed = 4
  group.dash = 2
  group.fray_damage = 4
  group.damage_die = "D6"
  group.basic_attack_range = 3
  
  group.class_traits = {
    "Armor 2" => "Reduce all damage taken by 2",
    "FORTIFY" => "Spaces adjacent to you have Rampart. Gain Vigilance +1 at the end of your turn.",
    "Rush X" => "Stalwarts can rush as part of their abilities. When you rush, you move X spaces and are unstoppable and immune to all damage during that move."
  }
  

  group.keywords = ["Slashed", "Weakened", "Rampart", "Vigilance", "Sturdy", "Shove"]
  group.core_abilities = ["FORTIFY", "Rush X"]
  

  group.status_specializations = ["Slashed", "Weakened", "Stunned"]
  group.status_rules = {
    "Slashed" => "Take 4 damage after you or an ally uses an ability that moves you, but no more than once a turn. Slash causes damage to characters that move a lot, making them choose between staying close to you, or taking a lot of damage.",
    "Weakened" => "All damage dealt reduced by 2. Weak is very potent against characters that like to deal lots of small hits, and stacks with armor to make it very hard to hurt you.",
    "Stunned" => "Can't take interrupts. Your next ability used ends your turn, then end this status. Stunned is very potent because it reduces a character's options. Consequently, it always clears after it triggers (it can also be saved against normally)."
  }
  

  group.other_effects = ["Rampart", "Rush", "Vigilance", "Shove", "Sturdy", "True Strike"]
  group.effect_rules = {
    "Rampart" => "Foes cannot enter or exit any space affected by a character's Rampart by dashing, flying, or teleporting. Rampart is like a super-engagement. Foes can't use any special movement in adjacent spaces to you, so good positioning will let you slow them down.",
    "Rush X" => "Move X spaces. You are unstoppable and immune to all damage while moving. Rush is like an armored dash. You ignore engagement, and can't be damaged by effects like Vigilance or interrupts while moving. It allows to you maneuver around other red characters.",
    "Vigilance" => "Vigilance X - A special effect with X charges, each represented by a d6. Like a triggered effect, can only be activated once per trigger. Vigilance charges stack up to 6, and last until the end of combat. A character can spend any number of charges of Vigilance for one of the following effects, rolling 1d6 per charge spent and picking the highest result: • When an ally in range 2 is damaged by a foe's ability, reduce the damage by the amount rolled as if with armor • When a foe breaks adjacency with you, deal that much damage to them. Vigilance allows you to control space very well. You can protect allies that stick close to you, or damage foes who attempt to pass by you to get at your weaker allies. Good positioning will get you the most out of it.",
    "Shove X" => "Move a character involuntarily X spaces in a straight line away from you. If they would move into another character's space, an object, or into a higher elevation space, they Collide and stop moving. Shove allows you to move foes around against their will. Use it to put them in tough situations - inside pits, terrain effects, or next to allies - or alternately slam them into walls.",
    "Sturdy" => "When moved or removed and placed by a foe, can only be moved max 1 space a turn. Sturdy allows you to hold your ground and stops you from getting shoved around by foes and pushed away from allies or objectives.",
    "True Strike" => "Ignores dodge, evasion, blind, and stealth. These effects are all common ways for foes to avoid damage. True strike avoids all of this and allows to you to hit when you need to. It's especially good against Skirmisher foes who often rely on dodge, stealth, and evasion to avoid damage."
  }
end


demon_slayer_group = Group.find_or_create_by!(name: "DEMON SLAYER_GROUP") do |group|
  group.description = "Placeholder group for Demon Slayer job"
  group.complexity = "Medium"
  group.strengths_description = "Specialized in fighting large monsters and demons"
  group.weaknesses_description = "Requires careful timing and positioning"
  group.strengths = ["large_monsters", "demons"]
  group.weaknesses = ["swarm_tactics"]
  group.special_mechanics = ["Power Dice", "Charge", "Delay"]
  group.gambit_description = "Demon Slayers can use forbidden techniques and arcane arts."
  
  group.vit = 12
  group.hp = 35
  group.defense = 5
  group.speed = 5
  group.dash = 3
  group.fray_damage = 5
  group.damage_die = "D8"
  group.basic_attack_range = 2
  
  group.class_traits = {}
  group.keywords = ["True Strike", "Charge", "Delay", "Power Die", "Exceed"]
  group.core_abilities = []
  group.status_specializations = []
  group.status_rules = {}
  group.other_effects = []
  group.effect_rules = {}
end


bastion = Job.find_or_create_by!(name: "BASTION") do |job|
  job.group = stalwart
  job.subtitle = "Unbreakable Knight"
  job.description = "The Bastions are the shield lords of Arden Eld, larger than life figures that tread the ancient imperial roads with their heads held high and armor gleaming. From town to town they act as errant knights and mercenaries, protecting the weak and vulnerable, and driving back the Blights with hammer-like blows from their greatshields, which they throw like a discus with incredible force. The imperious and mighty presence of a Bastion in town is a stabilizing force and can become an event for a whole village. All Bastions follow an ancient and long-forgotten hero's code, an old oath to stand against chaos in all its forms."
  job.chapter = 1
  job.playstyle_description = "Bastions are powerful knights and tacticians and focus on shoving their enemies and moving their allies into position with their Press the Advantage trait. Almost everything they do changes the shape of the battlefield in some way, and they get extra benefits for smashing foes into obstacles or other characters with collide. They benefit from good positioning, since shoves typically have to be away from you. Bastions also have a fair number of interrupts and can react off their turn to enemy actions, and also benefit from auras. Their Limit Break, Helion, is relatively cheap, but can rearrange everyone's position and can potentially stun and daze a huge number of foes."
  job.relevant_rules = "Shove X, Collide, Aura X, End turn, Hatred of X, Mark, Rebound, Stance"
  
  job.limit_break_name = "HELION"
  job.limit_break_description = "Your shield becomes the sun: a discus of light and motion, shattering enemy ranks and spurring allies forth."
  job.limit_break_effect = "You hurl your shield, and every character on the battlefield is shoved 1 space in a direction of your choice. You may shove in any order, and may choose different directions for each character. Bloodied foes are weakened. Foes at 25% hp or lower are stunned."
  job.ultimate_name = "PERFECT HELION"
  job.ultimate_description = "You can repeat this effect once on either allies or enemies."
  job.ultimate_effect = "Repeat the Helion effect once on either allies or enemies."
  
end


demon_slayer = Job.find_or_create_by!(name: "DEMON SLAYER") do |job|
  job.group = demon_slayer_group
  job.subtitle = "Master of the Forbidden Arts"
  job.description = "Warriors of impossible strength and insane bravado, demon slayers are warriors that specialize in fighting the largest and most dangerous monsters to crawl out of the pits that riddle the land. They relish in fighting against impossible odds, training themselves in forbidden techniques, arcane arts, and oversized weaponry that normal Kin would quake at wielding. They organize themselves into loose orders and train and hunt together, sharing tales and trophies of the colossal horrors they have slain. Some say in order to fight their quarries, the slayers must ingest demon blood to gain their strength, giving them dark and forbidden power that makes other Kin fear and respect them in equal measure."
  job.chapter = 1
  job.playstyle_description = "Demon slayers are mobile, heavy hitting stalwarts that use their powerful traits to get a lot out of slow turns and charge effects. Their Hissatsu trait powers up Demon Slayers when spending a turn not attacking and focusing their strength, like a quick-draw samurai or someone winding up a huge blow with an oversized weapon. Therefore they benefit from attacking every other turn, and waiting to strike, giving them a slow but reliable tempo. While waiting to act, they automatically become sturdy, making them very hard to displace. Their limit break, Split Heaven and Hell, is a very powerful AoE slice that is relatively easy to avoid for foes without assistance from your allies, but can be held and even canceled."
  job.relevant_rules = "Charge, Delay, End turn, Exceed, Rampart, Slow Turn, Power Die, Stance"
  
  job.limit_break_name = "SPLIT HEAVEN AND HELL"
  job.limit_break_description = "Sever Divinity and cut through the threads of possibility. Pour all your rage into one blow and topple the Gods."
  job.limit_break_effect = "End your turn, and start charging up a god cutting blow. Delay: Your next turn must be slow. At the start of that turn, you may take one of the following options: • Sever Divine Thread: Swing your weapon in a line 5 area effect drawn from your position. This counts as using an attack this turn. Characters in the line take damage depending on their distance on the line from you. • 1 space: 100% of max hp • 2-4 spaces: 50% of max hp • 5+ spaces: 25% of max hp • Divine Cancel: You may cancel this ability, refunding the resolve cost, and rush 1. You can limit break again this combat, but not this turn. • Divine Delay: You continue to hold this ability. Your next turn must be slow and repeat this delay effect. Each time you do this, increase the width of the line by 1 space, to a maximum of 3 width, and its length by 3 spaces. You cannot attack while holding Divine Delay. Legend characters always take 25% of max hp from this ability instead of other effects."
  job.ultimate_name = "GOD WASTER"
  job.ultimate_description = "While holding a God Cutting Blow, you can rush 2 at the start or end of any other turn than yours, but no more than twice a round."
  job.ultimate_effect = "While holding a God Cutting Blow, you can rush 2 at the start or end of any other turn than yours, but no more than twice a round."
  
end


strive_trait = Trait.find_or_create_by!(name: "Strive") do |trait|
  trait.trait_type = "conditional"
  trait.description = "You may cause any ability to trigger its heroic effects when you use it, and increase the distance of any shoves by +1. If you do, after that ability resolves, you can't use heroics until the end of your next turn, and deal half damage during that turn."
  trait.activation_condition = "When using any ability"
  trait.benefit_description = "Trigger heroic effects and increase shove distance by +1"
  trait.effects = ["heroic", "shove_boost"]
end

press_advantage_trait = Trait.find_or_create_by!(name: "Press the Advantage") do |trait|
  trait.trait_type = "reactive"
  trait.description = "Once a round, when you shove a character, you and an ally of your choice anywhere can each rush 1."
  trait.activation_condition = "Once a round when shoving a character"
  trait.benefit_description = "You and an ally can each rush 1"
  trait.effects = ["movement", "ally_boost"]
end

bulls_strength_trait = Trait.find_or_create_by!(name: "Bull's Strength") do |trait|
  trait.trait_type = "passive"
  trait.description = "All your abilities gain collide: deal 2 damage. Characters can't take this damage more than once a turn."
  trait.activation_condition = "Always active"
  trait.benefit_description = "All abilities gain collide damage"
  trait.effects = ["collide", "damage"]
end

shieldmaster_trait = Trait.find_or_create_by!(name: "Shieldmaster") do |trait|
  trait.trait_type = "conditional"
  trait.description = "You have aura 1. If you end your turn with an ally in the aura, gain vigilance +1 and become sturdy until the start of your turn."
  trait.activation_condition = "End turn with ally in aura"
  trait.benefit_description = "Gain vigilance +1 and become sturdy"
  trait.effects = ["aura", "vigilance", "sturdy"]
end


demon_edge_trait = Trait.find_or_create_by!(name: "Demon Edge") do |trait|
  trait.trait_type = "conditional"
  trait.description = "If you elect to take a slow turn or use a delay effect, gain vigilance +1, and all your abilities deal bonus damage and gain true strike until the end of your next turn."
  trait.activation_condition = "When taking a slow turn or using a delay effect"
  trait.benefit_description = "Gain vigilance +1, bonus damage, and true strike"
  trait.effects = ["vigilance", "damage_boost", "true_strike"]
end

demon_strength_trait = Trait.find_or_create_by!(name: "Demon Strength") do |trait|
  trait.trait_type = "conditional"
  trait.description = "You can make any ability Heroic when you use it. If you do, you can't attack or use Heroics until the end of your following turn."
  trait.activation_condition = "When using any ability"
  trait.benefit_description = "Make any ability Heroic"
  trait.effects = ["heroic", "restriction"]
end

hissatsu_trait = Trait.find_or_create_by!(name: "Hissatsu") do |trait|
  trait.trait_type = "conditional"
  trait.description = "If you don't attack during your turn, your next attack ability gains +1 boon, true strike, and upgrades its damage die to d10. This effect ends after you hit with an attack."
  trait.activation_condition = "When not attacking during your turn"
  trait.benefit_description = "Next attack gains +1 boon, true strike, and d10 damage die"
  trait.effects = ["boon", "true_strike", "damage_upgrade"]
end

true_horn_trait = Trait.find_or_create_by!(name: "True Horn") do |trait|
  trait.trait_type = "passive"
  trait.description = "You are sturdy from the start of each round until the start of your turn."
  trait.activation_condition = "Always active at start of round"
  trait.benefit_description = "Become sturdy until start of turn"
  trait.effects = ["sturdy", "defense"]
end


heracule_ability = Ability.find_or_create_by!(name: "HERACULE") do |ability|
  ability.action_cost = 1
  ability.chapter = 1
  ability.description = "Hurl your shield or weapon as a discus with irrepressible force."
  ability.ability_type = "Attack"
  ability.keywords = ["True Strike"]
  ability.range = 3
  ability.damage_formula = "[D] + fray"
  ability.attack_effect = "Attack target is weakened and shoved 1. A different foe in range 3 from your target is shoved 1 away from your main target."
  ability.miss_effect = "fray"
  ability.collide_effect = "Repeat the above effect"
  ability.heroic_effect = "Repeat the above effect"
  ability.talent_1 = "Heracule's shoves can be in any direction."
  ability.talent_2 = "Heracule's second effect triggers +1 more time."
  ability.mastery_name = "PERFECT HERACULE"
  ability.mastery_effect = "Heracule gains rebound, and its second effect triggers +1 more time."
end

battering_ram_ability = Ability.find_or_create_by!(name: "BATTERING RAM") do |ability|
  ability.action_cost = 1
  ability.chapter = 1
  ability.description = "Use your shield, weapon, or armored fist and send your target flying."
  ability.ability_type = "Effect"
  ability.effect = "An adjacent character is shoved 2 spaces"
  ability.collide_effect = "Foe is slashed, and refund the action cost of this ability."
  ability.heroic_effect = "Foe is slashed, and refund the action cost of this ability."
  ability.talent_1 = "You may rush 1 before using Battering Ram."
  ability.talent_2 = "You can also shove objects with Battering Ram. The object triggers collide effects on the first character it collides with."
  ability.mastery_name = "GATE SMASHER"
  ability.mastery_effect = "Once a turn, if you trigger Battering Ram's Collide or Heroic effect, the ability can be used one more time this turn."
end


demon_cutter_ability = Ability.find_or_create_by!(name: "DEMON CUTTER") do |ability|
  ability.action_cost = 1
  ability.chapter = 1
  ability.description = "You slash your weapon in a deadly swing sending cutting shockwaves out that rip through enemy defenses."
  ability.ability_type = "Attack"
  ability.keywords = ["True Strike"]
  ability.range = 3
  ability.area_effect = "Line"
  ability.area_size = 3
  ability.damage_formula = "[D] + fray"
  ability.attack_effect = "Attack target is slashed. Area effect: Fray"
  ability.miss_effect = "fray"
  ability.collide_effect = "Gains range 2, and repeat the area effect in a new line 3 area in range. The areas cannot overlap."
  ability.heroic_effect = "Gains range 2, and repeat the area effect in a new line 3 area in range. The areas cannot overlap."
  ability.talent_1 = "Exceed: Gain 6 vigor."
  ability.talent_2 = "Your can rush 1 before using Demon Cutter. Charge: Rush 3 instead."
  ability.mastery_name = "BLOOD DRINKING DEVIL BLADE"
  ability.mastery_effect = "After this ability resolves, gain 2 vigor for every foe damaged."
end

comet_ability = Ability.find_or_create_by!(name: "COMET") do |ability|
  ability.action_cost = 1
  ability.chapter = 1
  ability.description = "Your weapon becomes like a meteor, burning through the air as you hurl at at your foes and smash it into the earth"
  ability.ability_type = "Effect"
  ability.range = 3
  ability.area_effect = "Medium Blast"
  ability.area_size = 2
  ability.effect = "After throwing your weapon, it becomes an object placed in the center space of the area, or as close as possible. Thrown Weapon Height 1 Object: Space adjacent to it have rampart. While this object is active, you cannot attack. You can pick your weapon up if you enter or exit any space adjacent to it or start your turn there, ending this effect and removing the object. You also pick it up if it's removed for any other reason."
  ability.collide_effect = "Rush 3 after throwing your weapon."
  ability.heroic_effect = "Rush 3 after throwing your weapon."
  ability.talent_1 = "If you end your turn adjacent to your thrown weapon, gain vigilance +1"
  ability.talent_2 = "Yourself and allies that end their turn adjacent to your weapon gain 2 vigor."
  ability.mastery_name = "EXALTED BLOSSOMS DEVIL BLADE"
  ability.mastery_effect = "Effect: You may teleport to any space adjacent to your weapon at the start and end of your turn."
end


JobTrait.find_or_create_by!(job: bastion, trait: strive_trait)
JobTrait.find_or_create_by!(job: bastion, trait: press_advantage_trait)
JobTrait.find_or_create_by!(job: bastion, trait: bulls_strength_trait)
JobTrait.find_or_create_by!(job: bastion, trait: shieldmaster_trait)


JobTrait.find_or_create_by!(job: demon_slayer, trait: demon_edge_trait)
JobTrait.find_or_create_by!(job: demon_slayer, trait: demon_strength_trait)
JobTrait.find_or_create_by!(job: demon_slayer, trait: hissatsu_trait)
JobTrait.find_or_create_by!(job: demon_slayer, trait: true_horn_trait)


JobAbility.find_or_create_by!(job: bastion, ability: heracule_ability)
JobAbility.find_or_create_by!(job: bastion, ability: battering_ram_ability)


JobAbility.find_or_create_by!(job: demon_slayer, ability: demon_cutter_ability)
JobAbility.find_or_create_by!(job: demon_slayer, ability: comet_ability)


puts "Creating ICON RPG Characters..."


thrynn_bastion = Character.find_or_create_by!(name: "Aldric the Shield") do |character|
  character.kin = thrynn
  character.culture = yeokin
  character.job = bastion
  character.notes = "Example character demonstrating Thrynn + Yeokin + Bastion combination"
end

trogg_demon_slayer = Character.find_or_create_by!(name: "Grimtooth the Sea Hunter") do |character|
  character.kin = trogg
  character.culture = islander
  character.job = demon_slayer
  character.notes = "Example character demonstrating Trogg + Islander + Demon Slayer combination"
end

beastfolk_leggio = Character.find_or_create_by!(name: "Swiftpaw the Caravan Master") do |character|
  character.kin = beastfolk
  character.culture = leggio
  character.job = bastion
  character.notes = "Example character demonstrating Beastfolk + Leggio + Bastion combination"
end

puts "Created #{Character.count} Example Characters: #{Character.pluck(:name).join(', ')}"


puts "ICON RPG Groups and Jobs data seeding completed!"
puts "Created:"
puts "  - #{Group.count} Groups"
puts "  - #{Job.count} Jobs"
puts "  - #{Trait.count} Traits"
puts "  - #{Ability.count} Abilities"
puts "  - #{Kin.count} Kins"
puts "  - #{Culture.count} Cultures"
puts "  - #{Character.count} Characters"
puts ""
puts "ICON RPG Cultures:"
puts "  - Yeokin: #{yeokin.strong_values.join(', ')}"
puts "  - Islander: #{islander.strong_values.join(', ')}"
puts "  - Leggio: #{leggio.strong_values.join(', ')}"
puts "  - Churner: #{churner.strong_values.join(', ')}"
puts "  - Chronicler: #{chronicler.strong_values.join(', ')}"
puts "  - Guilder: #{guilder.strong_values.join(', ')}"
puts ""
puts "ICON RPG Kins:"
puts "  - Thrynn: #{thrynn.description[0..100]}..."
puts "  - Trogg: #{trogg.description[0..100]}..."
puts "  - Beastfolk: #{beastfolk.description[0..100]}..."
puts "  - Xixo: #{xixo.description[0..100]}..."
puts ""
puts "Example Characters:"
puts "  - #{thrynn_bastion.name}: #{thrynn_bastion.kin.name} #{thrynn_bastion.culture.name} #{thrynn_bastion.job.name}"
puts "  - #{trogg_demon_slayer.name}: #{trogg_demon_slayer.kin.name} #{trogg_demon_slayer.culture.name} #{trogg_demon_slayer.job.name}"
puts "  - #{beastfolk_leggio.name}: #{beastfolk_leggio.kin.name} #{beastfolk_leggio.culture.name} #{beastfolk_leggio.job.name}"
puts ""
puts "STALWART Group details:"
puts "  - Complexity: #{stalwart.complexity}"
puts "  - HP: #{stalwart.hp}"
puts "  - Defense: #{stalwart.defense}"
puts "  - Speed: #{stalwart.speed} (Dash #{stalwart.dash})"
puts "  - Damage: #{stalwart.damage_die}"
puts "  - Keywords: #{stalwart.keywords.join(', ')}"
puts "  - Special Mechanic: #{stalwart.special_mechanics.join(', ')}"
puts "  - Status Specializations: #{stalwart.status_specializations.join(', ')}"
puts "  - Other Effects: #{stalwart.other_effects.join(', ')}"
puts ""
puts "BASTION Job details:"
puts "  - Group: #{bastion.group.name}"
puts "  - Subtitle: #{bastion.subtitle}"
puts "  - Chapter: #{bastion.chapter_name}"
puts "  - Limit Break: #{bastion.limit_break_name}"
puts "  - Ultimate: #{bastion.ultimate_name}"
puts "  - Traits: #{bastion.traits.pluck(:name).join(', ')}"
puts "  - Abilities: #{bastion.abilities.pluck(:name).join(', ')}"
puts ""
puts "DEMON SLAYER Job details:"
puts "  - Group: #{demon_slayer.group.name}"
puts "  - Subtitle: #{demon_slayer.subtitle}"
puts "  - Chapter: #{demon_slayer.chapter_name}"
puts "  - Limit Break: #{demon_slayer.limit_break_name}"
puts "  - Ultimate: #{demon_slayer.ultimate_name}"
puts "  - Traits: #{demon_slayer.traits.pluck(:name).join(', ')}"
puts "  - Abilities: #{demon_slayer.abilities.pluck(:name).join(', ')}"
puts ""
puts "Status Rules Examples:"
puts "  - Slashed: #{stalwart.status_rule('Slashed')}"
puts "  - Weakened: #{stalwart.status_rule('Weakened')}"
puts ""
puts "Effect Rules Examples:"
puts "  - Rampart: #{stalwart.effect_rule('Rampart')}"
puts "  - Vigilance: #{stalwart.effect_rule('Vigilance')}"
puts ""
puts "Kin Details Examples:"
puts "  - Thrynn: #{thrynn.description[0..100]}..."
puts "  - Trogg: #{trogg.description[0..100]}..."
puts "  - Beastfolk: #{beastfolk.description[0..100]}..."
puts "  - Xixo: #{xixo.description[0..100]}..."
puts ""
puts "Culture Details Examples:"
puts "  - Yeokin: #{yeokin.description[0..100]}..."
puts "  - Islander: #{islander.description[0..100]}..."
puts "  - Leggio: #{leggio.description[0..100]}..."
puts "  - Churner: #{churner.description[0..100]}..."
puts "  - Chronicler: #{chronicler.description[0..100]}..."
puts "  - Guilder: #{guilder.description[0..100]}..."
puts ""
puts "Character Details Examples:"
puts "  - #{thrynn_bastion.name}: #{thrynn_bastion.kin.name} #{thrynn_bastion.culture.name} #{thrynn_bastion.job.name}"
puts "  - #{trogg_demon_slayer.name}: #{trogg_demon_slayer.kin.name} #{trogg_demon_slayer.culture.name} #{trogg_demon_slayer.job.name}"
puts "  - #{beastfolk_leggio.name}: #{beastfolk_leggio.kin.name} #{beastfolk_leggio.culture.name} #{beastfolk_leggio.job.name}"
puts ""
puts "Character Building Examples:"
puts "  - #{thrynn_bastion.name} Summary: #{thrynn_bastion.build_character_summary.slice(:kin, :culture, :job, :group, :chapter)}"
puts "  - #{trogg_demon_slayer.name} Summary: #{trogg_demon_slayer.build_character_summary.slice(:kin, :culture, :job, :group, :chapter)}"
puts "  - #{beastfolk_leggio.name} Summary: #{beastfolk_leggio.build_character_summary.slice(:kin, :culture, :job, :group, :chapter)}"
