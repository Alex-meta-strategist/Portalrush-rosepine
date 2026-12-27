# Minotaure, animation « idle », pose 4
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.9088f,-1.68806f,0.585f],left_rotation:[-0.3088f,0.0418f,-0.0713f,0.9475f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
