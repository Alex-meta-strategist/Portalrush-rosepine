# Ronce, animation « idle », pose 10
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.1139f,-1.21962f,-0.061f],left_rotation:[0.1633f,0.0161f,0.0705f,0.9839f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
