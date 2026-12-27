# Ronce, animation « death », pose 19
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0952f,-1.7485f,0.9849f],left_rotation:[0.6352f,-0.0263f,-0.0745f,0.7683f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
