# Minotaure, animation « sonne », pose 24
scoreboard players set @s moteur.pose 137
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-2.35922f,-0.3062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0053f,-2.15142f,-0.1507f],left_rotation:[-0.162f,0.0009f,0.0051f,0.9868f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
