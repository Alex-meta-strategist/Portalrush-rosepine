# Dryade, animation « seve », pose 12
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0016f,-1.14018f,-0.024f],left_rotation:[-0.299f,0.0007f,-0.014f,0.9542f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
