# À chaque tick, pour un joueur pétrifié : la pierre tient, puis cède.
execute if score @s rosepine.monstres.libre > #t moteur.var run return 0
scoreboard players set @s rosepine.monstres.libre 0
attribute @s minecraft:movement_speed modifier remove rosepine:pierre
attribute @s minecraft:jump_strength modifier remove rosepine:pierre
playsound minecraft:block.stone.break hostile @a[distance=..48] ~ ~ ~ 1.6 1
particle minecraft:block{block_state:"minecraft:stone"} ~ ~1 ~ .4 .7 .4 0.15 60 normal @a[distance=..64]
