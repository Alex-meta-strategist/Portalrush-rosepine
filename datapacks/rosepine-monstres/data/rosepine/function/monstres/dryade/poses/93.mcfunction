# Dryade, animation « seve », pose 5
scoreboard players set @s moteur.pose 94
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2899f,-0.95075f,0.661f],left_rotation:[-0.7993f,-0.1889f,0.0838f,0.5643f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2904f,-0.94615f,0.6627f],left_rotation:[-0.8022f,0.1898f,-0.0838f,0.5599f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
