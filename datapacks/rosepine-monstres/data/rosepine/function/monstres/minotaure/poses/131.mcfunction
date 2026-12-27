# Minotaure, animation « sonne », pose 19
scoreboard players set @s moteur.pose 132
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3f,-2.17627f,0.039f],left_rotation:[-0.318f,0.0148f,-0.044f,0.947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3586f,-2.88057f,-0.0509f],left_rotation:[-0.0016f,0.0004f,-0.0009f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3554f,-2.88057f,0.1848f],left_rotation:[-0.0008f,0.0002f,-0.0001f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
