# Méduse, animation « walk », pose 7
scoreboard players set @s moteur.pose 213
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2092f,0.44375f,0.7927f],left_rotation:[-0.2294f,-0.0037f,-0.1019f,0.968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.452f,0.37885f,0.4182f],left_rotation:[-0.3568f,-0.0286f,0.2572f,0.8976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7931f,-0.21895f,0.2616f],left_rotation:[-0.251f,-0.3792f,0.504f,0.7343f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
