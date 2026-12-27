# Harpè : une cible ralentie (fouet, arc, tête) prend un second coup.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s,active_effects:[{id:"minecraft:slowness"}]},distance=..8] run return 0
tag @s add rosepine.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s,active_effects:[{id:"minecraft:slowness"}]},distance=..8] add rosepine.armes.source
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=rosepine.armes.source,distance=..8] run damage @s 30 minecraft:magic by @p[tag=rosepine.armes.porteur]
execute at @n[tag=rosepine.armes.source,distance=..8] run particle minecraft:crit ~ ~1.2 ~ .4 .5 .4 0.4 30 normal @a[distance=..64]
execute at @n[tag=rosepine.armes.source,distance=..8] run playsound minecraft:entity.player.attack.crit player @a[distance=..48] ~ ~ ~ 1.2 0.7
tag @e[tag=rosepine.armes.source,distance=..12] remove rosepine.armes.source
tag @s remove rosepine.armes.porteur
