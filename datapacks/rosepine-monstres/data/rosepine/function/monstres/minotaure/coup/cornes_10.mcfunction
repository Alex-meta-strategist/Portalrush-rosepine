# Minotaure. Action « cornes », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^1.1 ^1.8 as @e[type=#moteur:cibles,distance=..2.1] run function moteur:frapper {degats:0.7,magie:50,element:"nether",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
function rosepine:monstres/minotaure/pouvoir/soulever
playsound minecraft:entity.goat.ram_impact hostile @a[distance=..48] ~ ~ ~ 1.3 0.6
