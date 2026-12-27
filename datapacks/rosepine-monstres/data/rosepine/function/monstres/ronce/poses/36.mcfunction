# Ronce, animation « fouet », pose 14
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6298f,-2.14493f,-0.1176f],left_rotation:[-0.1331f,-0.0407f,0.2895f,0.947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9834f,-1.49023f,-0.1642f],left_rotation:[0.0955f,-0.0165f,0.1803f,0.9788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.1663f,-0.93703f,0.1848f],left_rotation:[0.4767f,0.0242f,0.0734f,0.8756f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.175f,-0.83773f,0.7834f],left_rotation:[0.8021f,0.0529f,0.0563f,0.5921f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
