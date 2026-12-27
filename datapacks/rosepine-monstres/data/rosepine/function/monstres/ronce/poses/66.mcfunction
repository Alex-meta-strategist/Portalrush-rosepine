# Ronce, animation « morsure », pose 3
scoreboard players set @s moteur.pose 67
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.08113f,-0.2621f],left_rotation:[-0.2242f,0f,0f,0.9745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.39683f,-0.6826f],left_rotation:[-0.3236f,0f,0f,0.9462f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0206f,-0.76253f,-0.8748f],left_rotation:[-0.1287f,0f,0f,0.9917f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.70023f,-0.5739f],left_rotation:[-0.1287f,0f,0f,0.9917f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.27063f,-0.2411f],left_rotation:[-0.2477f,0f,0f,0.9688f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3858f,-0.65233f,-0.1842f],left_rotation:[-0.1752f,-0.0722f,0.7034f,0.6851f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.03403f,-0.1274f],left_rotation:[0f,0.1022f,-0.9948f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3858f,-0.65233f,-0.1842f],left_rotation:[-0.1752f,0.0722f,-0.7034f,0.6851f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
