# Minotaure, animation « swing », pose 4
scoreboard players set @s moteur.pose 144
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6586f,-0.64035f,-0.8534f],left_rotation:[-0.0421f,-0.3626f,-0.7537f,0.5465f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.5607f,-0.39625f,-1.1273f],left_rotation:[-0.2017f,-0.1588f,-0.814f,0.521f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.8588f,-0.02315f,-0.7625f],left_rotation:[-0.1741f,-0.2011f,-0.8046f,0.5309f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1291f,-0.76445f,0.7677f],left_rotation:[-0.14f,-0.5484f,-0.2256f,0.793f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8971f,-1.36925f,0.8332f],left_rotation:[-0.475f,-0.3941f,-0.4312f,0.6581f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
