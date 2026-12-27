# Ronce, animation « idle », pose 24
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0303f,-0.93798f,0.2884f],left_rotation:[0.4752f,0.0014f,-0.0031f,0.8799f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0396f,-0.74578f,0.9011f],left_rotation:[0.6989f,-0.0074f,0.0327f,0.7144f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
