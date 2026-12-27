# Méduse, animation « aveuglee », pose 19
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0132f,-0.48259f,1.7518f],left_rotation:[0.0449f,-0.0264f,-0.1222f,0.9911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7548f,-0.50599f,0.7978f],left_rotation:[-0.2059f,0.5168f,-0.3276f,0.7637f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.8548f,-1.04909f,0.7184f],left_rotation:[-0.9423f,0.2246f,0.2022f,-0.1444f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
