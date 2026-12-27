# Un bouclier levé lui renvoie son propre regard : 45 dégâts, et trois secondes à découvert.
particle minecraft:end_rod ~ ~1.4 ~ .4 .4 .4 0.2 30 normal @a[distance=..64]
playsound minecraft:block.beacon.deactivate hostile @a[distance=..48] ~ ~ ~ 2 1.8
playsound minecraft:item.shield.block hostile @a[distance=..48] ~ ~ ~ 2 1.3
title @s actionbar {text:"Ton bouclier lui renvoie son regard !",color:"gold"}
execute as @n[tag=rosepine.monstres.vise,distance=..48] run damage @s 45 minecraft:magic by @p[tag=moteur.proie]
execute as @n[tag=rosepine.monstres.vise,distance=..48] on passengers if entity @s[tag=moteur.racine] at @s run function rosepine:monstres/meduse/action/aveuglee
tag @e[tag=rosepine.monstres.vise] remove rosepine.monstres.vise
