# Ronce, animation « death », pose 17
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0344f,-2.07922f,0.2566f],left_rotation:[0.4299f,-0.0225f,-0.0472f,0.9013f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0402f,-1.98712f,1.9303f],left_rotation:[0.3883f,-0.0638f,-0.1644f,0.9045f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0782f,-2.30822f,1.958f],left_rotation:[0.052f,0.3259f,-0.9288f,-0.1684f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
