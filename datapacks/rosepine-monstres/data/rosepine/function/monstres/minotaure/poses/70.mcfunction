# Minotaure, animation « death », pose 5
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0181f,-0.45549f,0.5879f],left_rotation:[-0.1824f,-0.0147f,0.0016f,0.9831f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0709f,-1.36099f,0.752f],left_rotation:[-0.5226f,0.1767f,-0.1933f,0.8113f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9067f,-1.16849f,1.299f],left_rotation:[-0.4794f,0.1664f,-0.2023f,0.8376f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8516f,-0.66839f,-0.2819f],left_rotation:[-0.2898f,-0.0295f,0.3328f,0.8969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3216f,-1.20929f,0.5105f],left_rotation:[-0.5394f,-0.1255f,0.3097f,0.7729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.309 ~ #minecraft:air run tp @s ~ ~-0.5 ~
