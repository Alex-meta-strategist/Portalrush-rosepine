# Ronce. Action « morsure », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^2 as @e[type=#moteur:cibles,distance=..1.8] run function moteur:frapper {degats:1.9,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.2 0.7
