# Méduse, animation « regard », pose 34
scoreboard players set @s moteur.pose 185
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.58063f,0.4185f],left_rotation:[0.0175f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
