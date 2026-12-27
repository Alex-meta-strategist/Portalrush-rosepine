# Ronce, animation « spawn », pose 13
scoreboard players set @s moteur.pose 89
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.27941f,0.8867f],left_rotation:[-0.0821f,0f,0f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.98401f,0.8059f],left_rotation:[0f,0.1392f,-0.9903f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
