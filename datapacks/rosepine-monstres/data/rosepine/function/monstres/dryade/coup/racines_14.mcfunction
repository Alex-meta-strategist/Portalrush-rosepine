# Dryade. Action « racines », tick 14.
playsound minecraft:block.rooted_dirt.break hostile @a[distance=..48] ~ ~ ~ 1.3 0.6
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ^ ^.1 ^.8 .5 .1 .5 0.1 24 normal @a[distance=..64]
execute at @n[tag=moteur.proie,distance=..20] run function rosepine:monstres/dryade/pouvoir/racines_marquer
