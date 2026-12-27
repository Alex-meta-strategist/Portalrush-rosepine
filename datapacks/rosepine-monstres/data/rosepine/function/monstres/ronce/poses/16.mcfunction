# Ronce, animation « death », pose 16
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1399f,-1.76693f,1.726f],left_rotation:[0.3891f,-0.0637f,-0.1644f,0.9042f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0289f,-2.02783f,2.2704f],left_rotation:[0.4508f,-0.0749f,-0.1596f,0.8751f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2268f,-2.09173f,2.1168f],left_rotation:[0.2819f,-0.2832f,0.544f,0.7379f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1778f,-2.24133f,2.1113f],left_rotation:[0.3556f,0.1772f,-0.7697f,0.4997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
