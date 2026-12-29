# Ronce. Action « tournoiement », tick 15.
tag @s add moteur.frappeur
execute positioned ~ ~1 ~ as @e[type=#moteur:cibles,distance=..3.7] run function moteur:frapper {degats:1.3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
particle minecraft:sweep_attack ~ ~1 ~ 1.8 .1 1.8 0 8 normal @a[distance=..64]
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 1.3 0.9
