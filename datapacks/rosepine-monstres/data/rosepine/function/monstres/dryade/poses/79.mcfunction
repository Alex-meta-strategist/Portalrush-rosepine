# Dryade, animation « racines », pose 17
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1375f,-1.4835f,0.077f],left_rotation:[-0.21f,0f,0f,0.9777f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1375f,-2.1154f,0.0875f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
