# Méduse. Action « griffes », tick 15.
tag @s add moteur.frappeur
execute positioned ^ ^1.4 ^3 as @e[type=#moteur:cibles,distance=..2.8] run function moteur:frapper {degats:2.5,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
particle minecraft:sweep_attack ^ ^1.6 ^3 .8 .3 .4 0 3 normal @a[distance=..64]
