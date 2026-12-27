# Ronce, animation « walk », pose 3
scoreboard players set @s moteur.pose 113
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1501f,-0.56676f,0.0492f],left_rotation:[-0.0153f,-0.0081f,-0.0106f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1276f,-0.23196f,0.6417f],left_rotation:[-0.1157f,-0.0075f,-0.011f,0.9932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4635f,-0.57246f,0.6592f],left_rotation:[-0.0844f,0.0646f,-0.7118f,0.6944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.4216f,-0.75816f,0.8905f],left_rotation:[0.644f,0.1249f,0.1849f,0.7318f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.4243f,-0.55396f,0.2226f],left_rotation:[0.5978f,-0.0643f,-0.2569f,0.7567f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
