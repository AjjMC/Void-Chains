summon minecraft:block_display ~ ~ ~ {block_state:"minecraft:blue_concrete",glow_color_override:16711680,Tags:["map.anchor_display"]}
data merge entity @n[type=minecraft:block_display,tag=map.anchor_display] {transformation:{translation:[-1.425f,0.025f,-1.425f],scale:[2.85f,0.95f,2.85f]}}

fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:blue_concrete

execute if predicate map:general/probability_10 run return run fill ~ ~1 ~ ~ ~65 ~ minecraft:waxed_oxidized_copper_chain
fill ~ ~1 ~ ~ ~65 ~ minecraft:iron_chain