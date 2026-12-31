# 1 Advent

## 1.1 Subcaps
- acolyte 
  - refill antimatter - FIXED (priority) - prioritize capitals, ignore crippled    TODO - do not target other acolytes (AM research can break threshold)
- guardian
  - shield projection - WONTFIX (no issues)
  - renew - prioritization - WONTFIX (no issues)
- subjugator 
  - suppression - FIXED (priority, filter) - prioritize cruisers, don't target carriers, don't target ships without weapons
  - nullify - FIXED (priority, filter) - use only on capitals, don't target ships below 70 antimatter, ignore crippled
- crusader
  - ruthlessness - WONTFIX (aoe) - can't check if there are ships around current weapon target 

## 1.2 Caps
- radiance
  - detonate antimatter - FIXED (filter, overlap) - target only capitals, ignore crippled, ignore ships below burnable antimatter, ignore already affected ships
  - animosity - FIXED (overlap, priority, trigger) - does not cast if another animosity active in area, do not cast if low on shields or hull
  - cleansing brilliance - FIXED (aoe, priority) - prioritize capitals with frigates in radius, then just caps, ignore frigates, stacks - no overlap check required
- progenitor
  - shield regeneration - WONTFIX (no issues)
  - resurrection - WONTFIX (no issues)
- halcyon
  - telekinetic - WONTFIX (overlap) - preventing overlap might not be beneficial as there is a direct damage component and cooldown is short
  - anima tempest - WONTFIX (no issues) 
  - shield blessing - FIXED (overlap) 
- revelation
  - reverie - FIXED (priority) - prioritize capitals, ignore if no shields, ignore structures (you have quell), ignore noncombat and carriers
    - TODO consider casting only if above 75 antimatter not to prevent casting of quell 
  - guidance - FIXED (priority) - ignore subcaps, ignore crippled, ignore ships with less than 20% antimatter
  - quell - WONTFIX (no issues) - TODO : consider overlap prevention
  - provoke hysteria - WONTFIX (no issues) , stacks - no overlap check needed
- rapture
  - vertigo - FIXED (aoe) - at least 5 targets, ignore ships without weapons
  - vengeance - FIXED (priority, overlap) 
    - don't overwrite existing buff
    - prioritize radiance with animosity
    - then caps and structures with 20% missing shields
    - then cruisers and frigates with below 50% shields and no damaged hull
  - domination - FIXED (prio) - prioritize combat cruisers, don't use if target hull damaged
  - malice - FIXED (aoe, overlap) - cast only if at least 5 targets would be hit
- oblivia
  - psikinetic blast - WONTFIX (no issues)
  - subsume energy - WONTFIX (no issues)
    - TODO - consider checking if target has sufficient antimatter to steal? or if they have energy weapons specifically?
    - TODO - consider aoe targeting - minimum number of targets
  - stasis beam - WONTFIX (no issues)
- justicia
  - judgement - prio
  - reinvigorate - overlap?
  - flare
- eradica
  - chastic burst - prio
  - purification - prio / thresholds
- coronata
  - unity mass - FIXED (filter, priority) - do not target subcaps, prioritize titans, supercaps, starbases, then caps, then defensive structures
    - TODO check if formation is not broken
    - TODO - titan ignores enemy supercaps or titans, even for unity mass prioritization, unit targeting priorities and "attack_target_type_group.uniforms" may need reviewing
  - subjugation - WONTFIX (no issues)
  - repossession - WONTFIX (no issues)

## 1.3 Structures
- transcencia
  - meteor storm
  - psionic shield
- deliverance engine
  - culture deliverance - autocast default?
  - dominating deliverance 
  - resurrecting deliverance
- temple of renewal
  - recharge antimatter
  - recharge shields
- factory
  - repair
- laser defense platform
  - psionic burst

## 1.4 Items
- plasma nova - overlap - FIXED
- antimatter pod - dont use too soon
- shield booster
- harmony circuit - filter - FIXED, target advent ships only
- structural force fields
- votary siphon
- consecration inducer



# 2 TEC

## 2.1 Subcaps
- kalev
  - coil shock - FIXED (priority, aoe) - prioritize capitals, have at least 3 chain targets
- hoshiko
  - repair droids - WONTFIX (no issues)
  - recharger droid - FIXED (filter) - ignore subcaps, ignore crippled , use only if above 50 antimatter (prioritize using repair if low AM)  
    - TODO : add subcaps as low priority if there is nothing to repair or no caps to recharge? (ensure not to recharge other hoshikos...) 
- javelis
  - breaker missile - WONTFIX (no issues)
- ogrov
  - torpedo targeting override - WONTFIX (no issues)

## 2.2 Caps
- kol
  - beam - WONTFIX (no issues)
  - fusillade - FIXED (trigger) - only trigger if threats are around (ignore e.g. scouts)
  - force field - FIXED (trigger) - trigger only if at least 10% shields lost and recently damaged
  - finest hour - FIXED (trigger) - only trigger if threats are around (ignore e.g. scouts)
    - TODO: consider limiting other abilities to minimum 100 antimatter, so that kol can use finest hour as a priority?
- sova
  - missile battery - FIXED (filter) - target on itself  , avoid targeting on e.g. scouts
  - mass production - FIXED (overlap, filter) - don't overlap casts, fix trigger on starbase/takadaran/sova building
    - TODO bug - unit_factory ASSERT(!_this_unit->is_structure())
  - rapid manufacturing - FIXED (trigger) - avoid targeting on e.g. scouts
- akkan
  - inspiring broadcast - WONTFIX (no issues)
  - armistice - WONTFIX (no issues)  
    - TODO consider also triggering when allied capital is crippled or if many allied ships have hull damage
- dunov
  - energy transfer - WONTFIX (no issues)
  - emp - FIXED (filter) - only target capitals, check if target has sufficient antimatter, ignore crippled
  - magnetic singluarity - FIXED (filter) - prioritize swarms of corvettes, strike craft, torpedoes
  - overcharge - FIXED (filter) - don't trigger if low on antimatter, trigger if threats nearby or damaged
- marza
  - concussion charge - FIXED (aoe, priority, trigger) - trigger only if weapon has target, prioritize caps with frigates/corvettes around, then just caps, then clumps of corvettes/frigates
  - precision targeting - WONTFIX - ability currently does not work
  - raze planet - WONTFIX (no issues)
  - missile barrage - FIXED (aoe) - minimum of 10 targets
- takadaran
  - coordinate attack
  - hold the line
  - magnetic overshield
  - tactical reserve fleet
- khevarkov
  - tactical assault
  - modular overdrive
  - nav computer - condition
  - ion pulse wave
- akylon
  - disruption matrix
  - furious defence
  - shield surge
  - invulnerability field - no autocast
- ragnarov
  - piercing shot - prio
  - explosive shot
  - novalith

## 2.3 Structures
- argonev
  - safety override
  - docking boons - prio, condition
  - flak field
  - ion torpedo barrage
- novalith
  - fire novalith
- repair platform
  - repair
- autocannon defense platform
  - flechette burst
- gauss defense platform
  - meson bolt
- hangar
  - enhanced production

## 2.4 Items
- rad bomb 
  - WONTFIX (aoe) - can't be fixed on position targeted abilities
  - FIXED (trigger) - only use if weapon has target (avoid breaking formation)
- flak - FIXED (overlap)
- autorepair
- autoloader
- hull repair
- volatile accelerants
- pirate base



# 3 Vasari

## 3.1 Subcaps
- kanrak assailant
  - charged phase missile - WONTFIX (no issues)
- overseer
  - intimidating presence - WONTFIX (no issues)

## 3.2 Caps
- kortul devastator
  - power surge - FIXED (trigger) - only trigger if threats are around (ignore e.g. scouts)
  - jam weapons - WONTFIX (no issues)
  - volatile nanites - FIXED (aoe, overlap, trigger) - don't overlap casts, use only if weapon has target (don't break formation), have at least 10 targets
- jarrasul evacuator
  - gravity warhead - FIXED (prio) - don't target subcaps, prioritize affected by rupture
  - subspace rupture 
    - aoe - WONTFIX, can't be fixed on position targeted abilities
    - prio - FIXED - prioritizes targets with gravity warhead
  - drain planet - WONTFIX (no issues)
- skirantra carrier
  - nanite armor - WONTFIX (no issues)
  - repair cloud - WONTFIX (no issues)
  - replicate forces - FIXED (priority, filter) - doesn't target non-combatants
- antorak marauder
  - phase out hull - FIXED (filter, priority) - updated 1.6 vanilla logic - target own recently damaged ships below 50% hull without phase restoration, targets enemy caps over level 5 or channeling, not under fire or crippled, same behavior for AI
  - sabotage - FIXED (overlap) - exclude already affected entities
  - phase restoration - WONTFIX (no issues)
- vulkoras desolator
  - phase missile swarm - WONTFIX (no issues)
  - deploy siege platform - WONTFIX (no issues)
  - disintegration beam - FIXED (filter, priority) - use only if weapon has target (don't break formation), don't use on subcaps, use on targets without shields
- sularkon tyrant
  - nano culling - prio
  - terrorize - prio
  - subversion grid - overlap
- anarkrul wanderer
  - countermeasure pulse
  - phase escape
  - nano devourer plague
- kultorask
  - nano leech
  - nano remit
  - gravity pulse - combine with nano leech
  - dissever - combine with nano leech
- vorastra
  - micro phase jump
  - the maw

## 3.3 Structures
- orkulus
  - debris reintegration - FIXED (autocast) - casts if missing armor and was damaged recently
  - unstable wave cannons
  - charged phase missile salvo
- regeneration bay
  - repair
- pulse gun defense
  - phasic trap


## 3.4 Items
- repair nanites
- recharger nanites
- attack nanites
- regenerative armor
- phase shield
- inertial anchor
- dark fleet beacon



# 4 Eidolon

## 4.1 Subcaps
- kaziel shade
  - shadow bolt
- nethril husk
  - defiance
- azgerin suppressor
  - defiance
- akeniel geist
  - splicing
- anzarien corruptor
  - inflict corruption
  - purge corruption
- nalazhin defiler
  - accelerate entropy
  - calcify
- israthil silencer
  - immolate

## 4.2 Caps
- thalkerin revenant
  - dark shell
  - predator instinct
  - devour energy
- izharien demiurge
  - absolution
  - vile presence
  - corruption bomb
- lakhaziel archon
  - vortex missile salvo
  - neural overcharge
  - splice amalgams
  - awaken amalgams
- sazhirel annihilator
  - infusion strike
  - corruption shield
  - hateful onslaught
- kalizaeth profaner
  - particle decay
  - spatial lensing
  - mirror field
  - confusion bolt
- anrakhazh scion
  - entropic beam
  - phasic wave
  - continuity field
- zhaltharien anathema
  - overpower
  - oblation
  - phasic breach
  - madness shroud

## 4.3 Structures
- support defense platform
    - revivify
- shock cannon defense platform
    - maddening pulse
- iskazhral epitaph
    - consumption matrix

## 4.4 Items
- amalgam penitents
- safeguard device
- stigmata projector
- dissipation field
- celerity catalyzer



# 5 Other / Neutral
- cielo command cruiser
  - embolden
  - designate target
- kodiak medium cruiser
  - intercept
- pirate galleon
  - pillage
  - twin ion bolt
  - redline navigation - WONTFIX (no autocast)
  - mag blast torpedo salvo
- ancient starbase
  - shield leech
  - antimatter pulse wave
  - singularity portal
- boarding crew - FIXED (prio, filter) - prioritize combat cruisers, don't use if target hull damaged
- frenzy circuit
- weapon symbiote