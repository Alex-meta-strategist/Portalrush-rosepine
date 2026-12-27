# Dryade, animation « idle », pose 7
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5815f,-1.27514f,0.2498f],left_rotation:[-0.2901f,-0.0285f,0.1327f,0.9473f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
