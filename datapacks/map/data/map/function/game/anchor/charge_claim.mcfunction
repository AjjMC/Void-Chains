tag @s remove map.generating_anchor
tag @s add map.claiming_anchor

execute unless entity @s[tag=map.active_powerup] run title @s actionbar {text:"Claiming Anchor..."}

data modify entity @n[type=minecraft:block_display,tag=map.anchor_display] Glowing set value 1b

scoreboard players add @s map.charge_ticks 1

execute if score @s map.charge_ticks = #anchor_claiming_duration map.global at @s run function map:game/anchor/charge

execute if score @s map.charge_seconds matches 20 at @n[type=minecraft:marker,tag=map.anchor] run function map:game/anchor/claim