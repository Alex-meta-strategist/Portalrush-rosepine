# Méduse, animation « idle », pose 14
scoreboard players set @s moteur.pose 114
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0104f,-0.37495f,-0.6271f],left_rotation:[-0.9243f,0.3674f,0.0795f,0.0664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
