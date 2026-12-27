# Méduse, animation « tir », pose 8
scoreboard players set @s moteur.pose 195
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.6179f,0.33687f,-0.4875f],left_rotation:[-0.6341f,0.0054f,-0.2286f,0.7387f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1954f,0.36107f,-0.505f],left_rotation:[-0.7362f,-0.0389f,0.1502f,0.6587f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7228f,-0.13593f,-0.2932f],left_rotation:[-0.3346f,-0.3036f,0.5024f,0.7372f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0675f,-0.33603f,-0.9088f],left_rotation:[-0.9215f,-0.3272f,0.0527f,0.2026f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/tir_14
