# Méduse. La queue fauche au ras du sol, tout autour : on l'évite en sautant.
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=..6.4] if predicate moteur:au_sol run function moteur:frapper {degats:2.9,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 2 0.6
playsound minecraft:block.calcite.break hostile @a[distance=..48] ~ ~ ~ 1.8 0.6
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~24 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~48 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~72 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~96 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~120 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~144 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~168 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~192 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~216 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~240 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~264 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~288 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~312 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
execute rotated ~336 0 run particle minecraft:block{block_state:"minecraft:calcite"} ^ ^.15 ^4.4 .3 .1 .3 0.1 6 normal @a[distance=..64]
