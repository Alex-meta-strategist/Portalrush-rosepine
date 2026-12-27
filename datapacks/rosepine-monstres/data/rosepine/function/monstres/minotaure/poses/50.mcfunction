# Minotaure, animation « cleave », pose 12
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3166f,-2.03739f,0.1275f],left_rotation:[-0.2281f,-0.01f,-0.0063f,0.9736f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
