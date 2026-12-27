# Méduse, animation « regard », pose 10
scoreboard players set @s moteur.pose 161
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9927f,-1.26538f,0.9832f],left_rotation:[-0.862f,0.3043f,0.0484f,0.4025f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
