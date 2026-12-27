# Dryade, animation « racines », pose 6
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.11811f,-0.1985f],left_rotation:[-0.1681f,0f,0f,0.9858f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.22601f,-0.1972f],left_rotation:[-0.201f,0f,0f,0.9796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3127f,-0.44271f,0.0175f],left_rotation:[-0.9469f,0.1014f,-0.0455f,0.3016f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2087f,0.12919f,0.2434f],left_rotation:[-0.9884f,0.1084f,-0.0241f,0.1036f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3127f,-0.44271f,0.0175f],left_rotation:[-0.9469f,-0.1014f,0.0455f,0.3016f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2088f,0.12899f,0.2456f],left_rotation:[-0.9881f,-0.1083f,0.0244f,0.1065f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
