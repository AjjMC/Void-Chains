bossbar set map:timer players @a

function map:game/timer/main

execute if score #game_minutes map.global = #game_duration map.global run return run function map:game/outcome/draw
execute unless entity @a[team=!map.no] run return run function map:game/outcome/draw

execute unless entity @e[type=minecraft:marker,tag=map.red_anchor] unless entity @a[team=map.red,tag=!map.dead] run return run function map:game/outcome/blue_team_win
execute unless entity @e[type=minecraft:marker,tag=map.blue_anchor] unless entity @a[team=map.blue,tag=!map.dead] run return run function map:game/outcome/red_team_win

execute if score #sandbox map.global matches 0 if entity @e[type=minecraft:marker,tag=map.red_anchor] if entity @a[team=map.blue] unless entity @a[team=map.red] run return run function map:game/outcome/blue_team_win
execute if score #sandbox map.global matches 0 if entity @e[type=minecraft:marker,tag=map.blue_anchor] if entity @a[team=map.red] unless entity @a[team=map.blue] run return run function map:game/outcome/red_team_win

execute as @e[type=minecraft:arrow] at @s run function map:game/entity/arrow
execute as @e[type=minecraft:block_display,tag=map.anchor_display] at @s run function map:game/entity/anchor_display
execute as @e[type=minecraft:creeper] at @s run function map:game/entity/creeper
execute as @e[type=minecraft:endermite] at @s run function map:game/entity/endermite
execute as @e[type=minecraft:item,tag=map.powerup] at @s run function map:game/entity/powerup
execute as @e[type=minecraft:mannequin,tag=map.corpse] at @s run function map:game/entity/corpse
execute as @e[type=minecraft:marker] at @s run function map:game/entity/marker
execute as @e[type=minecraft:wolf] at @s run function map:game/entity/wolf

execute as @a at @s run function map:game/entity/player