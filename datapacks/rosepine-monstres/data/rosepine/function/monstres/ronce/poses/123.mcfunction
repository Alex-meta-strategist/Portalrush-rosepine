# Ronce, animation « walk », pose 14
scoreboard players set @s moteur.pose 124
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.9728f,-1.02195f,1.0916f],left_rotation:[0.791f,-0.0387f,0.1033f,0.6017f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
