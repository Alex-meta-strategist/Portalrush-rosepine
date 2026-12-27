# Arc de Méduse : la flèche touche au loin, la cible se fige deux secondes.
execute unless entity @n[type=#rosepine:armes/ennemis,nbt={HurtTime:10s},distance=..80] run return 0
effect give @n[type=#rosepine:armes/ennemis,nbt={HurtTime:10s},distance=..80] minecraft:slowness 2 5 true
execute at @n[type=#rosepine:armes/ennemis,nbt={HurtTime:10s},distance=..80] run particle minecraft:block{block_state:"minecraft:stone"} ~ ~1 ~ .3 .6 .3 0.1 40 normal @a[distance=..64]
execute at @n[type=#rosepine:armes/ennemis,nbt={HurtTime:10s},distance=..80] run playsound minecraft:block.stone.place player @a[distance=..48] ~ ~ ~ 1.6 0.6
