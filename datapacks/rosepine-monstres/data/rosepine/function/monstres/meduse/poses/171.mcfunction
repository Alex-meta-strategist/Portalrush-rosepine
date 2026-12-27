# Méduse, animation « regard », pose 21
scoreboard players set @s moteur.pose 172
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0183f,0.53743f,0.2456f],left_rotation:[0.1397f,-0.0369f,-0.0642f,0.9874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2792f,0.14483f,-0.4599f],left_rotation:[-0.5373f,0.173f,-0.2756f,0.7781f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_38
