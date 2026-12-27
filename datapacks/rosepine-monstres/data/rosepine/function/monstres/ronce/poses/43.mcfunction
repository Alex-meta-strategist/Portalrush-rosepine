# Ronce, animation « idle », pose 6
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-1.0249f,-1.51936f,-0.2436f],left_rotation:[0.0177f,-0.0281f,0.2166f,0.9757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
