# À chaque tick, exécutée par la marque : un cercle de mousse au sol, puis les racines.
execute if score @s rosepine.monstres.fin <= #t moteur.var run return run function rosepine:monstres/dryade/pouvoir/racines_jaillir
execute if score #q moteur.var matches 1 run return 0
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~45 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~90 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~135 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~180 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~225 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~270 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
execute rotated ~315 0 run particle minecraft:block{block_state:"minecraft:moss_block"} ^ ^.08 ^1.5 .05 0 .05 0 2 force @a[distance=..64]
