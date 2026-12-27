# Exécutée par le corps de chaque blessé : +16 points de vie, sans dépasser son maximum.
execute store result score #pv moteur.var run data get entity @s Health 1
execute store result score #max moteur.var run attribute @s minecraft:max_health get
scoreboard players add #pv moteur.var 16
execute if score #pv moteur.var > #max moteur.var run scoreboard players operation #pv moteur.var = #max moteur.var
execute store result storage rosepine:tmp pv float 1 run scoreboard players get #pv moteur.var
data modify entity @s Health set from storage rosepine:tmp pv
execute store result score #pv moteur.var run data get entity @s Health 100
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation @s moteur.vie = #pv moteur.var
particle minecraft:heart ~ ~2 ~ .4 .4 .4 0 5 normal @a[distance=..64]
