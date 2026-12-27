# Méduse, animation « aveuglee », pose 15
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1759f,-0.90953f,2.0007f],left_rotation:[0.3048f,0.0037f,-0.1125f,0.9457f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
