# Méduse, animation « idle », pose 8
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.0371f,0.46869f,0.4616f],left_rotation:[-0.1831f,0.0535f,0.0526f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.8675f,-0.35541f,-0.2941f],left_rotation:[-0.4147f,0.5594f,-0.49f,0.5244f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.2508f,0.43989f,-0.3356f],left_rotation:[-0.5931f,-0.0443f,0.1109f,0.7962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.4398f,-0.30111f,-0.066f],left_rotation:[-0.0613f,-0.0513f,0.6358f,0.7677f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.7467f,-2.11681f,0.6322f],left_rotation:[-0.002f,-0.0087f,0.1123f,0.9936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
