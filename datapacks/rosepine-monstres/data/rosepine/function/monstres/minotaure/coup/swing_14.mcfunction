# Minotaure. Action « swing », tick 14.
tag @s add moteur.frappeur
execute positioned ^ ^1.2 ^2 as @e[type=#moteur:cibles,distance=..2.5] run function moteur:frapper {degats:0.9,magie:50,element:"nether",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
particle minecraft:sweep_attack ^ ^1.3 ^2.2 .8 .1 .4 0 3 normal @a[distance=..64]
