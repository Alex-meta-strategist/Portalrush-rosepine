# Méduse, animation « regard », pose 6
scoreboard players set @s moteur.pose 157
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.9952f,-1.26672f,0.9832f],left_rotation:[-0.8615f,0.3056f,0.0483f,0.4026f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
