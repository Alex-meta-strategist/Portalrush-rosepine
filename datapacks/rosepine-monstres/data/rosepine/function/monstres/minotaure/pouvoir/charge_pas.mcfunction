# Minotaure. Un pas de charge, à chaque tick, tout droit. Un mur devant : il s'assomme.
execute positioned ^ ^1.1 ^1.4 unless block ~ ~ ~ #rosepine:transparent unless block ~ ~1 ~ #rosepine:transparent run return run function rosepine:monstres/minotaure/pouvoir/charge_mur
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^.74 {Tags:["moteur.vecteur"]}
data modify entity @s Motion[0] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[0]
data modify entity @s Motion[2] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[2]
kill @e[type=minecraft:marker,tag=moteur.vecteur]
tag @s add moteur.frappeur
execute positioned ^ ^1 ^1.1 as @e[type=#moteur:cibles,tag=!rosepine.monstres.renverse,distance=..1.9] run function rosepine:monstres/minotaure/pouvoir/charge_toucher
tag @s remove moteur.frappeur
execute if score #q moteur.var matches 0 run playsound minecraft:entity.ravager.step hostile @a[distance=..48] ~ ~ ~ 1.6 0.6
particle minecraft:block{block_state:"minecraft:dirt"} ~ ~.1 ~ .4 .05 .4 0.1 6 normal @a[distance=..64]
