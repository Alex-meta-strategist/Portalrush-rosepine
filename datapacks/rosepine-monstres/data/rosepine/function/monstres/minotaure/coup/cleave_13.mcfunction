# Minotaure. Action « cleave », tick 13.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^2.3 as @e[type=#moteur:cibles,distance=..2.1] run damage @s 9 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 0.4 0.6
particle minecraft:block{block_state:"minecraft:stone"} ^ ^.1 ^2.5 .7 .1 .7 0.15 30 normal @a[distance=..64]
