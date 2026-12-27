# Ronce, animation « morsure », pose 4
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.04462f,-0.541f],left_rotation:[-0.6097f,0f,0f,0.7926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6113f,-0.63652f,-0.3841f],left_rotation:[-0.4344f,-0.2622f,0.6509f,0.5647f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.22852f,-0.2271f],left_rotation:[0f,0.3737f,-0.9276f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6113f,-0.63652f,-0.3841f],left_rotation:[-0.4344f,0.2622f,-0.6509f,0.5647f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/ronce/coup/morsure_6
