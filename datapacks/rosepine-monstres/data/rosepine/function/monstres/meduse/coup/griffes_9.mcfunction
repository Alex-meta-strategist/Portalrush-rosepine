# Méduse. Action « griffes », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^1.4 ^2.4 as @e[type=#moteur:cibles,distance=..2.6] run damage @s 11 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
