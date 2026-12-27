# Méduse, animation « tir », pose 4
scoreboard players set @s moteur.pose 191
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4063f,-1.19467f,-0.5184f],left_rotation:[-0.505f,-0.5206f,-0.4879f,0.4858f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1312f,-1.12807f,-0.0127f],left_rotation:[-0.6768f,-0.3304f,-0.4005f,0.522f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os25] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0389f,-1.16697f,0.5841f],left_rotation:[-0.6194f,-0.322f,-0.4112f,0.5862f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6485f,-1.10967f,0.9422f],left_rotation:[-0.6037f,-0.3293f,-0.4049f,0.6026f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7049f,-1.09647f,0.9717f],left_rotation:[0.0198f,-0.5194f,-0.0448f,0.8531f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/tir_6
