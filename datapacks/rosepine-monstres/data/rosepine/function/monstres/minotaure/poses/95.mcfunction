# Minotaure, animation « idle », pose 7
scoreboard players set @s moteur.pose 96
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8794f,-1.68663f,1.2423f],left_rotation:[-0.2851f,0.0495f,-0.077f,0.9541f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.9777f,-1.58903f,0.5812f],left_rotation:[-0.3821f,-0.039f,0.0925f,0.9186f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
