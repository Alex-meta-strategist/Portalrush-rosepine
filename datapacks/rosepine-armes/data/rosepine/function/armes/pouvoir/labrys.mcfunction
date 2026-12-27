# Labrys : au troisième coup porté, la hache fait un tour complet.
scoreboard players add @s rosepine.armes.coups 1
execute if score @s rosepine.armes.coups matches ..2 run return 0
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players set @s rosepine.armes.coups 0
tag @s add rosepine.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add rosepine.armes.source
execute as @e[type=#rosepine:armes/ennemis,tag=!rosepine.armes.source,distance=..4.5] run damage @s 12 minecraft:player_attack by @p[tag=rosepine.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=rosepine.armes.source,distance=..8] run damage @s 26 minecraft:mob_attack by @p[tag=rosepine.armes.porteur]
tag @e[tag=rosepine.armes.source,distance=..12] remove rosepine.armes.source
tag @s remove rosepine.armes.porteur
particle minecraft:sweep_attack ~ ~1 ~ 1.8 .1 1.8 0 10 normal @a[distance=..64]
playsound minecraft:entity.player.attack.sweep player @a[distance=..48] ~ ~ ~ 1.4 0.5
playsound minecraft:entity.ravager.attack player @a[distance=..48] ~ ~ ~ 0.8 0.9
