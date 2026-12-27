# Méduse. Action « appel », tick 22.
function rosepine:monstres/meduse/pouvoir/ronces
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 1 0.8
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ^ ^.2 ^2.4 1.2 .1 1.2 0.2 70 normal @a[distance=..64]
