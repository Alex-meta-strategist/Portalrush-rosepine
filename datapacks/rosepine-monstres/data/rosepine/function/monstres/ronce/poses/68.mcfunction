# Ronce, animation « morsure », pose 5
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.04131f,-0.2063f],left_rotation:[-0.1434f,0f,0f,0.9897f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.26491f,-0.4603f],left_rotation:[-0.1751f,0f,0f,0.9846f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0206f,-0.56331f,-0.4794f],left_rotation:[-0.1171f,0f,0f,0.9931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.50811f,-0.1777f],left_rotation:[-0.1171f,0f,0f,0.9931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.12829f,-0.1555f],left_rotation:[-0.6196f,0f,0f,0.785f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6136f,-0.46861f,-0.0129f],left_rotation:[-0.4381f,-0.2969f,0.6417f,0.5551f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.06541f,0.1298f],left_rotation:[0f,0.4199f,-0.9075f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6136f,-0.46861f,-0.0129f],left_rotation:[-0.4381f,0.2969f,-0.6417f,0.5551f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
