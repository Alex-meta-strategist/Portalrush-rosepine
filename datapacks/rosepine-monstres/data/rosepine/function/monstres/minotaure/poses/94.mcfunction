# Minotaure, animation « idle », pose 6
scoreboard players set @s moteur.pose 95
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.9009f,-1.75164f,1.1768f],left_rotation:[-0.2615f,0.0349f,-0.0717f,0.9619f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
