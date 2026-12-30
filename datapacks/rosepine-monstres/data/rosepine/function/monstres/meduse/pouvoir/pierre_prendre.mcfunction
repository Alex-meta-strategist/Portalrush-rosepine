# Pétrifié : 14 dégâts et deux secondes et demie sans pouvoir bouger.
scoreboard players set @s rosepine.monstres.pierre 0
scoreboard players operation @s rosepine.monstres.libre = #t moteur.var
scoreboard players add @s rosepine.monstres.libre 50
function moteur:frapper {degats:3.1,magie:100,element:"end",par:"@n[tag=rosepine.monstres.vise]"}
attribute @s minecraft:movement_speed modifier add rosepine:pierre -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add rosepine:pierre -1 add_multiplied_total
effect give @s minecraft:mining_fatigue 3 3 true
title @s actionbar {text:"Pétrifié",color:"white",bold:true}
summon minecraft:item_display ~ ~ ~ {Tags:["moteur.ephemere","moteur.neuf"],view_range:2f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/gangue"}},transformation:{translation:[0f,0.957f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] Rotation[0] set from entity @s Rotation[0]
scoreboard players operation @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] moteur.fin = @s rosepine.monstres.libre
scoreboard players operation #eph moteur.var > @s rosepine.monstres.libre
scoreboard players add #eph moteur.var 4
tag @e[type=minecraft:item_display,tag=moteur.ephemere] remove moteur.neuf
playsound minecraft:block.stone.break hostile @a[distance=..48] ~ ~ ~ 2 0.5
playsound minecraft:block.deepslate.place hostile @a[distance=..48] ~ ~ ~ 2 0.5
particle minecraft:block{block_state:"minecraft:stone"} ~ ~1 ~ .4 .7 .4 0.1 70 normal @a[distance=..64]
