# Ronce, animation « walk », pose 11
scoreboard players set @s moteur.pose 121
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.0818f,-0.64778f,0.41f],left_rotation:[0.7681f,-0.07f,-0.0502f,0.6345f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
