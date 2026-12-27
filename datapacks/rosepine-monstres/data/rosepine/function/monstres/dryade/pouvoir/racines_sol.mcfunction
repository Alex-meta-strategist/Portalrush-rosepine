# Descend jusqu'au sol : si la proie saute, les racines partent quand même de la terre.
scoreboard players add #pas moteur.var 1
execute if score #pas moteur.var matches 16.. run return 0
execute if block ~ ~-1 ~ #rosepine:transparent positioned ~ ~-1 ~ run return run function rosepine:monstres/dryade/pouvoir/racines_sol
summon minecraft:marker ~ ~ ~ {Tags:["rosepine.monstres.racines","moteur.neuf"]}
execute as @n[type=minecraft:marker,tag=rosepine.monstres.racines,tag=moteur.neuf] run scoreboard players operation @s rosepine.monstres.fin = #t moteur.var
execute as @n[type=minecraft:marker,tag=rosepine.monstres.racines,tag=moteur.neuf] run scoreboard players add @s rosepine.monstres.fin 16
tag @e[type=minecraft:marker,tag=rosepine.monstres.racines] remove moteur.neuf
scoreboard players operation #ros_racine moteur.var = #t moteur.var
scoreboard players add #ros_racine moteur.var 30
playsound minecraft:block.roots.place hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
