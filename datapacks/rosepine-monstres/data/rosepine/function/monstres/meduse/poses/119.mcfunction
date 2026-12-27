# Méduse, animation « idle », pose 20
scoreboard players set @s moteur.pose 120
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.5544f,-0.33079f,-0.0396f],left_rotation:[-0.0742f,-0.0642f,0.6708f,0.7351f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
