# Minotaure. Action « cornes », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^1.1 ^1.8 as @e[type=#moteur:cibles,distance=..2.1] run damage @s 7 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
function rosepine:monstres/minotaure/pouvoir/soulever
playsound minecraft:entity.goat.ram_impact hostile @a[distance=..48] ~ ~ ~ 1.3 0.6
