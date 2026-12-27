# Minotaure, animation « cleave », pose 6
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3961f,0.40455f,-1.15f],left_rotation:[-0.8142f,0.0928f,-0.2976f,-0.4898f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.104f,0.14905f,-1.4952f],left_rotation:[-0.7463f,0.129f,-0.2837f,-0.5881f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2674f,-1.92135f,0.1261f],left_rotation:[-0.5228f,-0.1413f,0.0026f,0.8407f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2701f,-2.36815f,0.4141f],left_rotation:[0.0771f,-0.1149f,0.0863f,0.9866f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3124f,-2.64715f,0.4645f],left_rotation:[-0.1263f,0.0005f,-0.0003f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.184f,-2.18615f,0.5468f],left_rotation:[-0.3957f,-0.1141f,-0.0491f,0.9099f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
