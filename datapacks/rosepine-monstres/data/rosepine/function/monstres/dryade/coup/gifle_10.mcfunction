# Dryade. Action « gifle », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^1.6 as @e[type=#moteur:cibles,distance=..2] run damage @s 7 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
particle minecraft:block{block_state:"minecraft:azalea_leaves"} ^ ^1 ^1.6 .5 .3 .5 0.1 14 normal @a[distance=..64]
