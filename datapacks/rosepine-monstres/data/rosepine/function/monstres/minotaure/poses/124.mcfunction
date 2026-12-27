# Minotaure, animation « sonne », pose 12
scoreboard players set @s moteur.pose 125
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0171f,-1.00154f,0.056f],left_rotation:[0.1518f,-0.1137f,-0.0344f,0.9812f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8483f,-0.93234f,-0.0498f],left_rotation:[0.1208f,-0.0671f,-0.2404f,0.9608f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.3085f,-1.82114f,-0.1061f],left_rotation:[-0.0503f,-0.0089f,-0.2406f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.5071f,-2.16424f,0.3817f],left_rotation:[0.0342f,-0.0278f,-0.2419f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
