# Dryade, animation « idle », pose 12
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0033f,-0.10409f,0.08f],left_rotation:[0.0097f,-0.0564f,-0.0025f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
