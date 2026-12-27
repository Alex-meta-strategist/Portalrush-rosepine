# Minotaure, animation « death », pose 12
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0622f,-1.83482f,1.1344f],left_rotation:[0.4327f,0.0035f,0.0235f,0.9012f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.309 ~ #minecraft:air run tp @s ~ ~-0.5 ~
