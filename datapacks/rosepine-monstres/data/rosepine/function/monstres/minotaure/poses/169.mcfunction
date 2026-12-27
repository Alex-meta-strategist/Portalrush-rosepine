# Minotaure, animation « walk », pose 14
scoreboard players set @s moteur.pose 157
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0627f,-2.28849f,0.6908f],left_rotation:[-0.3463f,-0.0277f,-0.0159f,0.9376f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
