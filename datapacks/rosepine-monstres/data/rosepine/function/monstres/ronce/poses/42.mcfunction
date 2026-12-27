# Ronce, animation « idle », pose 5
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0598f,-1.22247f,-0.2018f],left_rotation:[0.0797f,-0.0008f,-0.0223f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.2012f,-0.90537f,-0.1325f],left_rotation:[0.322f,-0.0015f,-0.1648f,0.9323f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
