# Ronce, animation « death », pose 15
scoreboard players set @s moteur.pose 16
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0951f,-1.74894f,0.9853f],left_rotation:[0.6359f,-0.0264f,-0.0745f,0.7677f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
