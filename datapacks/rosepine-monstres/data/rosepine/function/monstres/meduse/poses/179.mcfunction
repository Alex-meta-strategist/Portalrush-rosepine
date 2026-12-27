# Méduse, animation « regard », pose 29
scoreboard players set @s moteur.pose 180
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0181f,0.48572f,0.289f],left_rotation:[0.2842f,0.0404f,-0.0092f,0.9579f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.7488f,0.19172f,-0.4211f],left_rotation:[-0.6242f,0.3922f,-0.4392f,0.5135f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2287f,0.12162f,-0.4969f],left_rotation:[-0.487f,0.2452f,-0.3179f,0.7757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_54
