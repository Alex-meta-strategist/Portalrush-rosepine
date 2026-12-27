# Dryade, animation « racines », pose 14
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.45203f,0.2077f],left_rotation:[-0.0789f,0f,0f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
