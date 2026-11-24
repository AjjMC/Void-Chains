execute as @e[type=minecraft:marker,tag=map.cage,distance=..0.1] run function map:game/anchor/remove_cage

fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:blue_wool
fill ~ ~1 ~ ~ ~65 ~ minecraft:air destroy

particle minecraft:dust_pillar{block_state:{id:"minecraft:blue_concrete"}} ~ ~ ~ 1 0 1 0 100 force
playsound minecraft:block.respawn_anchor.deplete master @a

kill @n[type=minecraft:block_display,tag=map.anchor_display]
kill @s

schedule function map:game/anchor/stability/main 1t