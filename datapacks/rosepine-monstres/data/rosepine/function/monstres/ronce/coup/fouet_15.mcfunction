# Ronce. Action « fouet », tick 15.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^2.2 as @e[type=#moteur:cibles,distance=..1.4] run damage @s 6 minecraft:mob_attack by @n[tag=moteur.frappeur]
execute positioned ^ ^1 ^4.2 as @e[type=#moteur:cibles,distance=..1.5] run damage @s 6 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
function rosepine:monstres/ronce/pouvoir/retenir
particle minecraft:crit ^ ^.8 ^3.4 .3 .2 1 0.2 16 normal @a[distance=..64]
