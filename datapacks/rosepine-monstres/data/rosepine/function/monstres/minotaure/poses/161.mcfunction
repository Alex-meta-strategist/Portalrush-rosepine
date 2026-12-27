# Minotaure, animation « walk », pose 6
scoreboard players set @s moteur.pose 162
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.019f,-1.88377f,0.0281f],left_rotation:[0.0001f,0.032f,-0.0064f,0.9995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8569f,-1.57427f,1.0012f],left_rotation:[-0.4965f,-0.109f,0.0548f,0.8594f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3154f,-2.76357f,0.5299f],left_rotation:[-0.0494f,-0.0008f,0.0001f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.048f,-2.47737f,-0.3057f],left_rotation:[0.0001f,0.032f,-0.0064f,0.9995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0113f,-2.25837f,-0.1265f],left_rotation:[-0.1884f,0.0403f,0.0436f,0.9803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
