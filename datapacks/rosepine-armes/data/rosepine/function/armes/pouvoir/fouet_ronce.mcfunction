# Fouet de Ronce : les épines s'accrochent, la cible est ralentie.
effect give @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] minecraft:slowness 3 2 true
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run particle minecraft:block{block_state:"minecraft:sweet_berry_bush"} ~ ~1 ~ .3 .5 .3 0.1 18 normal @a[distance=..64]
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run playsound minecraft:block.vine.place player @a[distance=..48] ~ ~ ~ 1 0.8
