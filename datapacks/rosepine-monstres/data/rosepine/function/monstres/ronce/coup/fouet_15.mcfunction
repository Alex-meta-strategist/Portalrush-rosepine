# Ronce. Action « fouet », tick 15.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^2.2 as @e[type=#moteur:cibles,distance=..1.4] run function moteur:frapper {degats:1.3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^1 ^4.2 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:1.3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
function rosepine:monstres/ronce/pouvoir/retenir
particle minecraft:crit ^ ^.8 ^3.4 .3 .2 1 0.2 16 normal @a[distance=..64]
