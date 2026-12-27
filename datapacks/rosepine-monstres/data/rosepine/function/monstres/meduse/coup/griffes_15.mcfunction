# Méduse. Action « griffes », tick 15.
tag @s add moteur.frappeur
execute positioned ^ ^1.4 ^3 as @e[type=#moteur:cibles,distance=..2.8] run damage @s 12 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
particle minecraft:sweep_attack ^ ^1.6 ^3 .8 .3 .4 0 3 normal @a[distance=..64]
