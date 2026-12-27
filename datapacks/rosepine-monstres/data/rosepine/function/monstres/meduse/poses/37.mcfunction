# Méduse, animation « aveuglee », pose 16
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.9404f,-1.34942f,1.0292f],left_rotation:[-0.9419f,0.3142f,0.1111f,-0.0424f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0284f,-1.30252f,1.1675f],left_rotation:[-0.8456f,0.3327f,-0.0649f,0.4124f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
