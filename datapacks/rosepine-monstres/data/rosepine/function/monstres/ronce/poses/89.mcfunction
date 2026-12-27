# Ronce, animation « spawn », pose 14
scoreboard players set @s moteur.pose 90
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.31529f,0.8528f],left_rotation:[-0.0698f,0f,0f,0.9976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3356f,-0.65009f,0.8293f],left_rotation:[-0.0493f,-0.0984f,0.7002f,0.7054f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3356f,-0.65009f,0.8293f],left_rotation:[-0.0493f,0.0984f,-0.7002f,0.7054f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6298f,-2.14529f,-0.1176f],left_rotation:[-0.1331f,-0.0407f,0.2895f,0.947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.6117f,-2.14359f,-0.1399f],left_rotation:[-0.1651f,0.0537f,-0.3043f,0.9366f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
