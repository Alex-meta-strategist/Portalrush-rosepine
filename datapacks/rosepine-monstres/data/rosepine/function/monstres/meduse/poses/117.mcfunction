# Méduse, animation « idle », pose 18
scoreboard players set @s moteur.pose 118
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.4571f,-0.21531f,-0.5693f],left_rotation:[-0.8164f,-0.366f,0.1867f,0.4058f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.6989f,-1.85891f,0.6411f],left_rotation:[-0.5223f,-0.0511f,0.1201f,0.8427f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os34] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[1.923f,-4.01751f,0.3212f],left_rotation:[0f,0.9975f,0f,0.0713f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
