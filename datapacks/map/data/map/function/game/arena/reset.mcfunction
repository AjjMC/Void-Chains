execute at @e[type=minecraft:marker,tag=map.anchor] run fill ~ ~1 ~ ~ ~65 ~ minecraft:air

fill ~-37 ~ ~-37 ~37 ~ ~37 minecraft:air

kill @e[type=minecraft:block_display,tag=map.anchor_display]
kill @e[type=minecraft:marker,tag=map.anchor]