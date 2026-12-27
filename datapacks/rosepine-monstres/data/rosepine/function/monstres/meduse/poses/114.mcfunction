# Méduse, animation « idle », pose 15
scoreboard players set @s moteur.pose 115
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.5619f,0.16136f,0.5876f],left_rotation:[-0.3074f,-0.0805f,0.3216f,0.8919f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.2906f,0.38936f,-0.2535f],left_rotation:[-0.6813f,0.1725f,-0.1053f,0.7035f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
