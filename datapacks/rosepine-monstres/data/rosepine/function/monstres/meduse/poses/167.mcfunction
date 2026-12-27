# Méduse, animation « regard », pose 17
scoreboard players set @s moteur.pose 168
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0098f,0.52849f,0.2754f],left_rotation:[0.2208f,-0.0503f,-0.0552f,0.9725f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2727f,0.13009f,-0.4664f],left_rotation:[-0.5949f,0.1568f,-0.2386f,0.7514f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_30
