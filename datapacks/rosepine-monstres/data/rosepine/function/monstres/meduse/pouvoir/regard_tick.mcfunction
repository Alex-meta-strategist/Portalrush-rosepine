# Méduse regarde, toutes les 2 ticks pendant presque deux secondes.
tag @s add rosepine.monstres.vise
execute as @a[tag=moteur.proie,distance=..32] at @s run function rosepine:monstres/meduse/pouvoir/regard_juger
tag @s remove rosepine.monstres.vise
execute anchored eyes positioned ^ ^0.5 ^1 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:1.8} ~ ~ ~ 0.12 0.12 0.12 0 4 normal @a[distance=..64]
execute anchored eyes positioned ^ ^0.3 ^3 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.0} ~ ~ ~ 0.4 0.4 0.4 0 5 normal @a[distance=..64]
execute anchored eyes positioned ^ ^0 ^6 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.2} ~ ~ ~ 1.0 1.0 1.0 0 6 normal @a[distance=..64]
execute anchored eyes positioned ^ ^-0.4 ^10 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.4} ~ ~ ~ 1.8 1.8 1.8 0 7 normal @a[distance=..64]
