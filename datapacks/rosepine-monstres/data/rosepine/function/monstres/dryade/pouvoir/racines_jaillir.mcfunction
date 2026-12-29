# Les racines sortent de terre et se referment : dégâts, et la proie est retenue deux secondes.
summon minecraft:item_display ~ ~-1 ~ {Tags:["moteur.ephemere","moteur.neuf"],teleport_duration:3,view_range:2f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:monstres/dryade/racines_sol"}},transformation:{translation:[0f,0.4f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] moteur.fin = #t moteur.var
scoreboard players add @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] moteur.fin 36
scoreboard players operation #ros_eph moteur.var = #t moteur.var
scoreboard players add #ros_eph moteur.var 50
scoreboard players operation #eph moteur.var > #ros_eph moteur.var
execute as @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] at @s run tp @s ~ ~1 ~
tag @e[type=minecraft:item_display,tag=moteur.ephemere] remove moteur.neuf
execute positioned ~ ~.4 ~ run effect give @a[tag=moteur.proie,distance=..1.7] minecraft:slowness 2 5
execute positioned ~ ~.4 ~ as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:1.2,magie:100,element:"sift",par:""}
playsound minecraft:block.roots.break hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 0.9 0.6
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~.3 ~ .7 .3 .7 0.15 40 normal @a[distance=..64]
kill @s
