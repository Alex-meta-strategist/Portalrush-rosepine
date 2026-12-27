# Minotaure, animation « death », pose 20
scoreboard players set @s moteur.pose 86
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0016f,-2.63224f,0.3409f],left_rotation:[0.6012f,-0.0263f,-0.0348f,0.7979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0054f,-2.44754f,1.3547f],left_rotation:[0.6796f,-0.0596f,-0.0498f,0.7294f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.7087f,-2.60904f,1.6761f],left_rotation:[-0.6126f,-0.3102f,-0.3208f,0.6523f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0035f,-2.54774f,-0.0919f],left_rotation:[0.484f,-0.0201f,-0.0402f,0.8739f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.309 ~ #minecraft:air run tp @s ~ ~-0.5 ~
