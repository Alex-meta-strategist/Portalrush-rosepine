# Méduse, animation « idle », pose 6
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0622f,0.05507f,0.3362f],left_rotation:[0.2817f,-0.0138f,-0.0164f,0.9593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.3048f,-0.10273f,0.2846f],left_rotation:[0.1208f,0.0334f,0.3116f,0.9419f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.3433f,-0.31533f,-0.427f],left_rotation:[-0.4885f,0.1319f,-0.267f,0.8202f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
