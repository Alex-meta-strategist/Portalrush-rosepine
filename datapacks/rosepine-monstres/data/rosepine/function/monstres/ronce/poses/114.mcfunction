# Ronce, animation « walk », pose 5
scoreboard players set @s moteur.pose 115
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.4123f,-1.01074f,0.5669f],left_rotation:[0.8385f,-0.1769f,-0.1952f,0.477f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
