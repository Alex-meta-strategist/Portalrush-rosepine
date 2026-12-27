# Sceptre de Sève : soigne les joueurs à moins de 7 blocs, toutes les 12 secondes.
execute if score @s rosepine.armes.seve > #t rosepine.armes.var run return run title @s actionbar {text:"La sève remonte encore...",color:"gray"}
scoreboard players operation @s rosepine.armes.seve = #t rosepine.armes.var
scoreboard players add @s rosepine.armes.seve 240
effect give @a[distance=..7,gamemode=!spectator] minecraft:instant_health 1 1 true
effect give @a[distance=..7,gamemode=!spectator] minecraft:regeneration 6 1 true
execute at @a[distance=..7,gamemode=!spectator] run particle minecraft:happy_villager ~ ~1 ~ .5 .7 .5 0.1 24 normal @a[distance=..64]
playsound minecraft:block.beacon.power_select player @a[distance=..48] ~ ~ ~ 0.8 1.7
playsound minecraft:block.azalea_leaves.place player @a[distance=..48] ~ ~ ~ 1.4 0.8
