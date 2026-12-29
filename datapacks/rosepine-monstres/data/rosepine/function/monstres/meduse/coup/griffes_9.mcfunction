# Méduse. Action « griffes », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^1.4 ^2.4 as @e[type=#moteur:cibles,distance=..2.6] run function moteur:frapper {degats:2.3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
